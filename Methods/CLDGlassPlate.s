// @function 48efc CLDGlassPlate -initWithGroup: @24@0:8@16
CLDGlassPlate_initWithGroup__48efc:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x0
	adrp	x8, #3686400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #4067328
	ldr	x8, [x8, #1264]
	stp	x20, x8, [sp, #8]
	adrp	x8, #4038656
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3686400
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #8
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L495d8
	adrp	x8, #4042752
	ldr	x22, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x20
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4038656
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3686400
	ldr	x8, [x8, #840]
	ldr	x23, [x8]
	adrp	x8, #4038656
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4038656
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4067328
	ldrsw	x8, [x8, #1988]
	mov	x9, #5911
	movk	x9, #5911, lsl #16
	movk	x9, #5911, lsl #32
	movk	x9, #16327, lsl #48
	str	x9, [x20, x8]
	adrp	x8, #4059136
	ldr	x0, [x8, #3504]
	adrp	x8, #4034560
	ldr	x23, [x8, #3184]  // sel new
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldrsw	x19, [x8, #1992]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #3801088  // str "CABackdropLayer"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	mov	x26, x0
	adrp	x0, #3801088  // str "CAFilter"
	add	x0, x0, #1248
	bl	imp_NSClassFromString
	mov	x24, x0
	adrp	x0, #3801088  // str "filterWithType:"
	add	x0, x0, #1280
	bl	imp_NSSelectorFromString
	cbz	x26, L492ac
	cbz	x24, L492ac
	mov	x25, x0
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L492a4
	adrp	x8, #4034560
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	w26, L492ac
	str	x28, [sp]
	adrp	x2, #3801088  // str "gaussianBlur"
	add	x2, x2, #1312
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4059136
	ldr	x0, [x8, #2576]
	adrp	x8, #4034560
	ldr	x26, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #2191360
	ldr	d0, [x8, #4056]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4042752
	ldr	x25, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3801088  // str "inputRadius"
	add	x3, x3, #1344
	mov	x0, x24
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4059136
	ldr	x0, [x8, #2576]
	adrp	x8, #4034560
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x3, #3801088  // str "inputNormalizeEdges"
	add	x3, x3, #1376
	mov	x0, x24
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	cbz	x24, L491ec
	str	x24, [sp, #48]
	adrp	x8, #4059136
	ldr	x0, [x8, #2592]
	adrp	x8, #4034560
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4042752
	ldr	x1, [x8, #968]  // sel setFilters:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L491ec:
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4059136
	ldr	x0, [x8, #2576]
	fmov	d0, #0.25000000
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x3, #3801088  // str "scale"
	add	x3, x3, #1408
	mov	x0, x27
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4034560
	ldr	x1, [x8, #2944]  // sel length
	ldr	x0, [sp]
	bl	imp_objc_msgSend
	cbz	x0, L49294
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x3, #3801088  // str "groupName"
	add	x3, x3, #1440
	mov	x1, x25
	ldr	x2, [sp]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L49294:
	mov	x0, x24
	bl	imp_objc_release
L4929c:
	ldr	x28, [sp]
	b	L492ac
L492a4:
	mov	x0, x27
	bl	imp_objc_release
L492ac:
	ldr	x2, [x20, x19]
	adrp	x8, #4034560
	ldr	x24, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x0, [x8, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldrsw	x19, [x8, #1996]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x20, x19]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x0, [x8, #2832]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4063232
	ldrsw	x19, [x8, #2000]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #4034560
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #4034560
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x27, #4059136
	ldr	x0, [x27, #2696]
	adrp	x8, #4038656
	ldr	x25, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2191360
	ldr	d1, [x8, #1792]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #4034560
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	ldr	x0, [x27, #2696]
	adrp	x8, #2191360
	ldr	d1, [x8, #4064]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	ldr	x0, [x27, #2696]
	adrp	x8, #2191360
	ldr	d1, [x8, #1912]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	adrp	x8, #4059136
	ldr	x0, [x8, #2592]
	adrp	x8, #4034560
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x20, x19]
	adrp	x8, #4034560
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4059136
	ldr	x0, [x8, #3376]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4063232
	ldrsw	x24, [x8, #2004]
	ldr	x8, [x20, x24]
	str	x0, [x20, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #4034560
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x24]
	adrp	x8, #4042752
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #4034560
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x24]
	adrp	x8, #4042752
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	adrp	x8, #4038656
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	adrp	x8, #4059136
	ldr	x0, [x8, #2640]
	adrp	x8, #4042752
	ldr	x1, [x8, #976]  // sel hasNativeGlass
	bl	imp_objc_msgSend
	cbz	w0, L49584
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2008]
	mov	w9, #1
	strb	w9, [x20, x8]
	ldr	x0, [x20, x19]
	adrp	x8, #4034560
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
L49584:
	ldr	x2, [x20, x24]
	ldr	x0, [x20, x19]
	adrp	x8, #4038656
	ldr	x1, [x8, #4064]  // sel setMask:
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x20, x19]
	adrp	x8, #4038656
	ldr	x1, [x8]  // sel addSublayer:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4042752
	ldr	x1, [x8, #984]  // sel paintTint
	mov	x0, x20
	bl	imp_objc_msgSend
L495d8:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3682304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L49620
	mov	x0, x20
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #176
	ret
L49620:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L49638
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L4929c
L49638:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 49640 CLDGlassPlate -paintTint v16@0:8
CLDGlassPlate_paintTint_49640:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2012]
	ldrb	w8, [x0, x8]
	adrp	x9, #4059136
	ldr	x0, [x9, #2696]
	adrp	x9, #4038656
	ldr	x1, [x9, #24]  // sel colorWithWhite:alpha:
	cbz	w8, L49698
	adrp	x8, #2191360
	ldr	d0, [x8, #4072]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w23, #0
	mov	w22, #1
	b	L496b4
L49698:
	adrp	x8, #2191360
	ldr	d0, [x8, #3048]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w22, #0
	mov	w23, #1
L496b4:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1988]
	ldr	d0, [x19, x8]
	adrp	x8, #4034560
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1996]
	ldr	x0, [x19, x8]
	adrp	x8, #4034560
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L49710
	mov	x0, x20
	bl	imp_objc_release
L49710:
	cbz	w22, L4972c
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L4972c:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 49740 CLDGlassPlate -setTintAlpha: v24@0:8d16
CLDGlassPlate_setTintAlpha__49740:
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1988]
	str	d0, [x0, x8]
	adrp	x8, #4042752
	ldr	x1, [x8, #984]  // sel paintTint
	b	imp_objc_msgSend

// @function 49758 CLDGlassPlate -setLightUI: v20@0:8B16
CLDGlassPlate_setLightUI__49758:
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2012]
	strb	w2, [x0, x8]
	adrp	x8, #4042752
	ldr	x1, [x8, #984]  // sel paintTint
	b	imp_objc_msgSend

// @function 49770 CLDGlassPlate -setRimOff: v20@0:8B16
CLDGlassPlate_setRimOff__49770:
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2008]
	strb	w2, [x0, x8]
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2000]
	ldr	x0, [x0, x8]
	adrp	x8, #4034560
	ldr	x1, [x8, #3160]  // sel setHidden:
	b	imp_objc_msgSend

// @function 49794 CLDGlassPlate -setRadius: v24@0:8d16
CLDGlassPlate_setRadius__49794:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2016]
	str	d0, [x0, x8]
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2020]
	ldr	x8, [x0, x8]
	cbnz	x8, L497fc
	mov	v8.16b, v0.16b
	adrp	x8, #4034560
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L497fc:
	adrp	x8, #4042752
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 49818 CLDGlassPlate -setShape: v24@0:8@16
CLDGlassPlate_setShape__49818:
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
	adrp	x8, #4063232
	ldrsw	x21, [x8, #2020]
	ldr	x2, [x20, x21]
	cmp	x2, x0
	b.eq	L499b4
	adrp	x8, #4038656
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L499b4
	adrp	x8, #4034560
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, x21]
	str	x0, [x20, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x23, [x20, x21]
	adrp	x8, #4034560
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x23, L49934
	adrp	x8, #4034560
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, xzr
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4063232
	ldrsw	x23, [x8, #2024]
	ldr	x22, [x20, x23]
	cbnz	x22, L49908
	adrp	x8, #4059136
	ldr	x0, [x8, #3376]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x22, [x20, x23]
L49908:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4038656
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L49984
L49934:
	adrp	x8, #4038656
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2016]
	ldr	d8, [x20, x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
L49984:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4063232
	adrp	x9, #3682304
	ldr	x9, [x9, #176]
	ldrsw	x8, [x8, #2028]
	ldr	q0, [x9]
	str	q0, [x20, x8]
	adrp	x8, #4042752
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x20
	bl	imp_objc_msgSend
L499b4:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 499d0 CLDGlassPlate -layoutSubviews v16@0:8
CLDGlassPlate_layoutSubviews_499d0:
	sub	sp, sp, #128
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #4063232
	ldr	x8, [x8, #1264]
	stp	x0, x8, [sp]
	adrp	x8, #4038656
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4034560
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2028]
	add	x8, x19, x8
	ldp	d0, d1, [x8]
	fcmp	d2, d0
	fccmp	d3, d1, #0, eq
	adrp	x10, #4063232
	adrp	x9, #4063232
	b.eq	L49a6c
	adrp	x11, #4063232
	ldrsw	x21, [x11, #2016]
	nop
	ldrsw	x11, [x11, #2032]
	b	L49ab0
L49a6c:
	adrp	x11, #4063232
	ldrsw	x11, [x11, #2032]
	ldr	d0, [x19, x11]
	adrp	x12, #4063232
	ldrsw	x21, [x12, #2016]
	ldr	d1, [x19, x21]
	fabd	d0, d0, d1
	adrp	x12, #2191360
	ldr	d1, [x12, #1856]
	fcmp	d0, d1
	b.pl	L49ab0
	ldrsw	x12, [x9, #2036]
	ldr	x12, [x19, x12]
	ldrsw	x13, [x10, #2020]
	ldr	x13, [x19, x13]
	cmp	x12, x13
	b.eq	L49cdc
L49ab0:
	str	d9, [x8]
	str	d8, [x8, #8]
	ldr	x8, [x19, x21]
	str	x8, [x19, x11]
	ldrsw	x24, [x10, #2020]
	ldr	x1, [x19, x24]
	ldrsw	x8, [x9, #2036]
	add	x0, x19, x8
	bl	imp_objc_storeStrong
	adrp	x22, #4059136
	ldr	x0, [x22, #2856]
	adrp	x8, #4038656
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #4038656
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1992]
	ldr	x0, [x19, x8]
	adrp	x8, #4034560
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1996]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2000]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4063232
	ldrsw	x23, [x8, #2004]
	ldr	x0, [x19, x23]
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [x19, x24]
	cbz	x8, L49c14
	adrp	x8, #4063232
	ldrsw	x21, [x8, #2024]
	ldr	x0, [x19, x21]
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #4038656
	ldr	x20, [x8, #4048]  // sel CGPath
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x21]
	adrp	x8, #4038656
	ldr	x21, [x8, #4056]  // sel setPath:
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	d0, [x8, #4080]
	b	L49cbc
L49c14:
	ldr	d0, [x19, x21]
	fcmp	d9, d8
	fcsel	d1, d9, d8, mi
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fcmp	d0, d1
	fcsel	d12, d0, d1, mi
	adrp	x8, #4059136
	ldr	x20, [x8, #3200]
	adrp	x8, #2191360
	ldr	d4, [x8, #1576]
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #2191360
	ldr	d4, [x8, #4088]
	fadd	d4, d12, d4
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	adrp	x8, #4042752
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #4038656
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	adrp	x8, #4038656
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2191360
	ldr	d0, [x8, #1568]
L49cbc:
	ldr	x0, [x19, x23]
	adrp	x8, #4038656
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #4038656
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
L49cdc:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #128
	ret

// @function 49d50 CLDGlassPlate -.cxx_destruct v16@0:8
CLDGlassPlate__cxx_destruct_49d50:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2020]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2036]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2024]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2004]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4063232
	ldrsw	x8, [x8, #2000]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1996]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4063232
	ldrsw	x8, [x8, #1992]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
