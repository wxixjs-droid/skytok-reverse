// @function 1332bc   
sub_1332bc:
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
	mov	x19, x2
	mov	x21, x0
	adrp	x8, #2723840
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	stp	x20, x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	str	x21, [sp, #8]
	ldr	x0, [x21, #32]
	adrp	x8, #3080192
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, #3100672
	ldr	x0, [x24, #2584]
	adrp	x8, #3076096
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3076096
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x26, #2723840
	ldr	x26, [x26, #784]
	ldr	x8, [x26]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x2, #2899968  // str "grants"
	add	x2, x2, #32
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x24, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x26]
	cmp	w0, #0
	csel	x0, x25, x8, ne
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #32]  // sel allValues
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3076096
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #256
	stp	x1, x24, [sp, #32]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	fmov	d9, xzr
	fmov	d10, xzr
	cbz	x0, L133544
	mov	x28, x0
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
	fmov	d10, xzr
	adrp	x19, #2822144  // str "at"
	add	x19, x19, #2720
L133460:
	mov	x27, #0
	adrp	x8, #3080192
	ldr	x20, [x8, #648]  // sel doubleValue
L13346c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L133484
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L133484:
	ldr	x8, [sp, #120]
	ldr	x0, [x8, x27, lsl #3]
	adrp	x8, #3100672
	ldr	x25, [x8, #2584]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2723840
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x26, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	fcmp	d10, d8
	fcsel	d10, d8, d10, mi
	add	x27, x27, #1
	cmp	x27, x28
	b.lo	L13346c
	add	x2, sp, #112
	sub	x3, x29, #256
	ldp	x1, x0, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L133460
L133544:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #32]
	mov	x1, x21
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, #3100672
	ldr	x0, [x24, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x25, #2723840
	ldr	x25, [x25, #784]
	ldr	x8, [x25]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x2, #2899968  // str "grants"
	add	x2, x2, #32
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x24, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x25]
	cmp	w0, #0
	csel	x0, x26, x8, ne
	bl	imp_objc_retain
	mov	x27, x0
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #48
	add	x3, sp, #176
	str	x24, [sp, #40]
	mov	x0, x24
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L133750
	mov	x26, x0
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
	fmov	d9, xzr
	adrp	x19, #2822144  // str "at"
	add	x19, x19, #2720
L13366c:
	mov	x25, #0
	adrp	x8, #3080192
	ldr	x20, [x8, #648]  // sel doubleValue
L133678:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L133690
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L133690:
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x25, lsl #3]
	adrp	x8, #3100672
	ldr	x27, [x8, #2584]
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2723840
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x28, x8, ne
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d9, d8
	fcsel	d9, d8, d9, mi
	add	x25, x25, #1
	cmp	x25, x26
	b.lo	L133678
	add	x2, sp, #48
	add	x3, sp, #176
	ldp	x1, x0, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L13366c
L133750:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	fcmp	d10, d9
	b.eq	L133770
	mov	x8, #-1
	csinc	x19, x8, xzr, gt
	ldp	x20, x21, [sp, #16]
	b	L13378c
L133770:
	adrp	x8, #3080192
	ldr	x1, [x8, #504]  // sel compare:
	ldp	x20, x21, [sp, #16]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x19, x0
L13378c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2723840
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1337e0
	mov	x0, x19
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
L1337e0:
	bl	imp___stack_chk_fail

// @function 133ae0   
sub_133ae0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x21, #32]
	adrp	x8, #3080192
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L133b70
	ldr	x0, [x21, #40]
	adrp	x8, #3080192
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L133b70:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 13646c   
sub_13646c:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2711552
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1220608
	ldr	d0, [x8, #1600]
	adr	x8, #112
	nop
	str	d0, [sp, #16]
	adrp	x9, #2789376
	add	x9, x9, #344
	stp	x8, x9, [sp, #24]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	strb	w19, [sp, #56]
	stp	x0, x21, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2711552
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 136518   
sub_136518:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L136534
	ldrb	w1, [x8, #48]
	ldr	x2, [x8, #40]
	ldr	x3, [x0, #16]
	br	x3
L136534:
	ret

// @function 136538   
sub_136538:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3088384
	ldr	x0, [x8, #2808]
	adrp	x8, #3063808
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L136650
	adrp	x8, #3063808
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.ne	L1366e4
	adrp	x8, #2711552
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1220608
	ldr	d0, [x8, #1600]
	adr	x8, #368
	nop
	adrp	x9, #2789376
	add	x9, x9, #440
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #64
	add	x1, x20, #64
	mov	x0, x21
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	ldr	x0, [x20, #56]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	adrp	x0, #2711552
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L1366c4
L136650:
	mov	x21, #0
	ldr	x20, [x20, #32]
L136658:
	add	x24, x20, #16
	adrp	x8, #3088384
	ldr	x22, [x8, #2632]
	adrp	x0, #2887680  // str "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b %ld"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x21, [sp]
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x24]
	mov	x0, x20
	mov	w1, #0
	mov	x2, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
L1366c0:
	bl	imp_objc_release
L1366c4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret
L1366e4:
	mov	x21, x0
	ldr	x20, [x20, #32]
	cmp	x0, #401
	b.ne	L136658
	adrp	x0, #2887680  // str "\u0442\u043e\u043a\u0435\u043d \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442"
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	w1, #0
	mov	x2, x21
	blr	x8
	mov	x0, x21
	b	L1366c0

// @function 136728   
sub_136728:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x0
	add	x0, x0, #64
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L136a24
	adrp	x8, #3080192
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3067904
	ldr	x24, [x8, #680]  // sel mutableCopy
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x21, #32]
	adrp	x8, #3067904
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	str	x20, [sp, #8]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3088384
	ldr	x0, [x8, #2584]
	adrp	x8, #3063808
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3063808
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x22, #2711552
	ldr	x22, [x22, #784]
	ldr	x8, [x22]
	cmp	w0, #0
	csel	x0, x23, x8, ne
	bl	imp_objc_retain
	mov	x28, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x2, #2830336  // str "custom"
	add	x2, x2, #3968
	str	x20, [sp]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3088384
	ldr	x0, [x8, #2584]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x8, [x22]
	cmp	w0, #0
	csel	x0, x28, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x2, [x21, #40]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3088384
	ldr	x0, [x8, #2584]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x8, [x22]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L1369c8
	ldr	x2, [x21, #56]
	adrp	x8, #3067904
	ldr	x20, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2822144  // str "img"
	add	x3, x3, #1664
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x3, [x21, #40]
	mov	x0, x23
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x3, #2830336  // str "custom"
	add	x3, x3, #3968
	ldr	x22, [sp]
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x3, [x21, #32]
	ldr	x25, [sp, #8]
	mov	x0, x25
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3080192
	ldr	x1, [x8, #2160]  // sel saveMap:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x20, [x21, #48]
	adrp	x0, #2887680  // str "\u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430"
	add	x0, x0, #1216
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	w1, #1
	mov	x2, x21
	blr	x8
	b	L1369fc
L1369c8:
	ldr	x20, [x21, #48]
	adrp	x0, #2887680  // str "\u0431\u0435\u0439\u0434\u0436 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	w1, #0
	mov	x2, x21
	blr	x8
	ldp	x22, x25, [sp]
L1369fc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L136a24:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 136a48   
sub_136a48:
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
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 136a98   
sub_136a98:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 137230   
sub_137230:
	b	sub_21864c

// @function 137234   
sub_137234:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x21, x3
	mov	x20, x2
	mov	x26, x1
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
	adrp	x8, #3084288
	ldr	x0, [x8, #2808]
	adrp	x8, #3059712
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L137318
	adrp	x8, #3059712
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x23, #0
	cbz	x19, L137320
	cmp	x27, #200
	b.ne	L137320
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_sync_enter
	ldr	x8, [x22, #32]
	ldr	x2, [x8, #56]
	adrp	x8, #3076096
	ldr	x1, [x8, #2176]  // sel isEqualToData:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L1374ec
	mov	x0, x23
	bl	imp_objc_sync_exit
	b	L1374ac
L137318:
	mov	x23, #0
	mov	x27, #0
L137320:
	adrp	x8, #3084288
	ldr	x0, [x8, #2584]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L13748c
	adrp	x8, #3084288
	ldr	x0, [x8, #2912]
	adrp	x8, #3063808
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2707456
	ldr	x8, [x8, #760]
	str	x8, [sp, #72]
	adrp	x8, #1216512
	ldr	d0, [x8, #1776]
	str	d0, [sp, #80]
	adr	x8, #480
	nop
	adrp	x9, #2785280
	add	x9, x9, #280
	stp	x8, x9, [sp, #88]
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #104]
	adrp	x8, #3076096
	ldr	x1, [x8, #2040]  // sel enumerateKeysAndObjectsUsingBlock:
	add	x2, sp, #72
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	ldr	x25, [x8, #2928]
	adrp	x8, #3063808
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2883584  // str "_owner"
	add	x2, x2, #1248
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2707456
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #1216512
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #592
	nop
	adrp	x9, #2777088
	add	x9, x9, #560
	stp	x8, x9, [sp, #32]
	ldr	x8, [x22, #32]
	stp	x25, x8, [sp, #48]
	str	x24, [sp, #64]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x0, #2707456
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L1374ac
L13748c:
	adrp	x8, #3084288
	ldr	x0, [x8, #2560]
	adrp	x8, #3059712
	ldr	x1, [x8, #2712]  // sel log:
	stp	x27, x21, [sp]
	adrp	x2, #2883584  // str "registry: shared list not loaded (%ld %@)"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
L1374ac:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L1374ec:
	ldr	x8, [x22, #32]
	add	x0, x8, #56
	mov	x1, x26
	bl	imp_objc_storeStrong
	mov	x0, x23
	bl	imp_objc_sync_exit
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x0, [x8, #2960]
	adrp	x8, #3067904
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w27, #200
	b	L137320
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 137558   
sub_137558:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3084288
	ldr	x0, [x8, #2632]
	adrp	x8, #3059712
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L137648
	adrp	x8, #3063808
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2805760  // str "_"
	add	x2, x2, #416
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L137648
	adrp	x8, #3084288
	ldr	x0, [x8, #2928]
	adrp	x8, #3063808
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L137640
	adrp	x8, #3084288
	ldr	x0, [x8, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L137640
	ldr	x0, [x21, #32]
	adrp	x8, #3063808
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	mov	x3, x24
	bl	imp_objc_msgSend
L137640:
	mov	x0, x24
	bl	imp_objc_release
L137648:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 137668   
sub_137668:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x2, [x0, #32]
	cbz	x2, L1376ac
	ldr	x8, [x19, #40]
	ldr	x0, [x8, #8]
	adrp	x8, #3059712
	ldr	x20, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2879488  // str "badges.sharedOwner"
	add	x3, x3, #1728
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L1376b4
L1376ac:
	adrp	x8, #3059712
	ldr	x20, [x8, #2848]  // sel setObject:forKey:
L1376b4:
	adrp	x8, #3084288
	ldr	x0, [x8, #2568]
	adrp	x8, #3059712
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, #48]
	adrp	x3, #2879488  // str "badges.shared"
	add	x3, x3, #1696
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldp	x0, x2, [x19, #40]
	adrp	x8, #3076096
	ldr	x1, [x8, #2184]  // sel indexNamesFrom:
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	ldr	x20, [x8, #2560]
	ldr	x0, [x19, #48]
	adrp	x8, #3059712
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2883584  // str "registry: shared list %lu users"
	add	x2, x2, #1376
	mov	x0, x20
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 137c40   
sub_137c40:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3084288
	ldr	x20, [x8, #2736]
	adrp	x8, #3059712
	ldr	x21, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	csel	x0, x19, xzr, hi
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 138184   
sub_138184:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3125248
	ldrb	w9, [x8, #512]
	tbz	w9, #0, L1381a0
	ldp	x29, x30, [sp], #16
	ret
L1381a0:
	mov	w9, #1
	strb	w9, [x8, #512]
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2703360
	ldr	x1, [x1, #808]
	adrp	x2, #2781184
	add	x2, x2, #672
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 13880c   
sub_13880c:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #3072000
	ldr	x1, [x9, #2216]  // sel indexHandlesFrom:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 1391ec   
sub_1391ec:
	ldr	x8, [x0, #32]
	strb	wzr, [x8, #32]
	ldr	x0, [x0, #32]
	adrp	x8, #3055616
	ldr	x1, [x8, #3592]  // sel publishNow
	b	imp_objc_msgSend

// @function 139578   
sub_139578:
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3076096
	ldr	x0, [x8, #2808]
	adrp	x8, #3051520
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3051520
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L139630
	adrp	x8, #3051520
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x19, L139638
L139600:
	adrp	x8, #3076096
	ldr	x0, [x8, #2960]
	adrp	x8, #3059712
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L13963c
L139630:
	mov	x23, #0
	cbnz	x19, L139600
L139638:
	mov	x22, #0
L13963c:
	cmp	x23, #200
	b.eq	L139724
	cmp	x23, #401
	b.eq	L139738
	cmp	x23, #403
	b.ne	L1396d4
	adrp	x8, #3076096
	ldr	x0, [x8, #2584]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1396d4
	adrp	x8, #3055616
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2797568  // str "error"
	add	x2, x2, #1568
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #904]  // sel isEqual:
	adrp	x2, #2809856  // str "owner_only"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbz	w25, #0, L1396d4
	adrp	x0, #2875392  // str "\u044d\u0442\u043e\u0442 \u0437\u043d\u0430\u0447\u043e\u043a \u0432\u044b\u0434\u0430\u0451\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0432\u043b\u0430\u0434\u0435\u043b\u0435\u0446: \u0432\u043e\u0437\u044c\u043c\u0438 \u0442\u043e\u043a\u0435\u043d \u0432 \u0431\u043e\u0442\u0435 (\u00ab\u0442\u043e\u043a\u0435\u043d \u0430\u0434\u043c\u0438\u043d\u043a\u0438\u00bb)"
	add	x0, x0, #1664
	bl	sub_38ac0
	mov	x29, x29
	b	L139748
L1396d4:
	adrp	x8, #3076096
	ldr	x24, [x8, #2632]
	adrp	x0, #2875392  // str "\u043e\u0448\u0438\u0431\u043a\u0430 %ld"
	add	x0, x0, #1728
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x23, [sp]
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L139750
L139724:
	adrp	x0, #2875392  // str "\u043e\u043f\u0443\u0431\u043b\u0438\u043a\u043e\u0432\u0430\u043d\u043e"
	add	x0, x0, #1632
	bl	sub_38ac0
	mov	x29, x29
	b	L139748
L139738:
	adrp	x0, #2875392  // str "\u043e\u0448\u0438\u0431\u043a\u0430: \u0442\u043e\u043a\u0435\u043d \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442"
	add	x0, x0, #1696
	bl	sub_38ac0
	mov	x29, x29
L139748:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L139750:
	adrp	x8, #2699264
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1208320
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	adrp	x9, #2777088
	add	x9, x9, #576
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x25, x8, #48
	add	x1, x21, #40
	mov	x0, x25
	bl	imp_objc_copyWeak
	str	x24, [sp, #40]
	ldr	x8, [x21, #48]
	stp	x23, x8, [sp, #64]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #2699264
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x22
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

// @function 139818   
sub_139818:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L139954
	ldr	x1, [x20, #32]
	add	x0, x19, #24
	bl	imp_objc_storeStrong
	adrp	x8, #3076096
	ldr	x0, [x8, #2560]
	ldr	x8, [x20, #32]
	adrp	x9, #3051520
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2875392  // str "registry: publish %@"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	ldr	x8, [x20, #56]
	cmp	x8, #200
	b.ne	L139910
	ldr	x8, [x19, #64]
	ldr	x9, [x20, #64]
	cmp	x8, x9
	b.ne	L139910
	adrp	x8, #3076096
	ldr	x0, [x8, #2568]
	adrp	x8, #3051520
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x20, #40]
	adrp	x8, #3051520
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2871296  // str "badges.shared"
	add	x3, x3, #1696
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #8]
	adrp	x8, #3055616
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2871296  // str "badges.byUID"
	add	x2, x2, #1632
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_sync_enter
	ldr	x0, [x20, #56]
	str	xzr, [x20, #56]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_sync_exit
	mov	x0, x20
	bl	imp_objc_release
L139910:
	adrp	x8, #3076096
	ldr	x0, [x8, #2616]
	adrp	x8, #3051520
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2764800
	nop
	ldr	x2, [x8, #160]
	adrp	x8, #3059712
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L139954:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 13c76c   
sub_13c76c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	x22, [x0, #32]
	adrp	x8, #3043328
	ldr	x23, [x8, #2464]  // sel bid
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3043328
	ldr	x25, [x8, #3840]  // sel indexOfObject:
	mov	x0, x22
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x21, #32]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x22, x20
	mov	x8, #-1
	cneg	x8, x8, hs
	csel	x0, xzr, x8, eq
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 13c8cc   
sub_13c8cc:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3063808
	ldr	x20, [x8, #2560]
	ldp	x22, x21, [x21, #32]
	nop
	ldr	x0, [x8, #2808]
	adrp	x8, #3039232
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L13c93c
	adrp	x8, #3039232
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L13c940
L13c93c:
	mov	x0, #0
L13c940:
	adrp	x8, #3039232
	ldr	x1, [x8, #2712]  // sel log:
	stp	x21, x0, [sp, #8]
	str	x22, [sp]
	adrp	x2, #2863104  // str "registry: grantlog %@ %@ \u2192 %ld"
	add	x2, x2, #2048
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_release

// @function 13c978   
sub_13c978:
	mov	x8, #4636455816377925632
	fmov	d0, x8
	ldp	d1, d2, [x0, #40]
	fdiv	d3, d0, d1
	ldr	x8, [x0, #32]
	fsub	d0, d2, d1
	fmov	d4, #-0.50000000
	fmul	d0, d0, d4
	fmul	d0, d3, d0
	ldr	d5, [x0, #56]
	fsub	d1, d5, d1
	fmul	d1, d1, d4
	fmul	d1, d3, d1
	fmul	d2, d3, d2
	fmul	d3, d3, d5
	adrp	x9, #3043328
	ldr	x1, [x9, #736]  // sel drawInRect:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 13c9c4   
sub_13c9c4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3108864
	strb	wzr, [x8, #512]
	adrp	x8, #3063808
	ldr	x0, [x8, #2928]
	adrp	x8, #3039232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #1952]  // sel snapshotNames
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x0, [x8, #2616]
	adrp	x8, #3039232
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #2863104  // str "CLDRegistryNamesChanged"
	add	x2, x2, #1408
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 13ca54   
sub_13ca54:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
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
	adrp	x8, #3108864
	ldr	x8, [x8, #536]
	cmn	x8, #1
	b.ne	L13ce88
L13ca9c:
	adrp	x8, #3039232
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L13ce58
	adrp	x28, #3108864
	ldr	x0, [x28, #520]
	adrp	x8, #3039232
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L13caec
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, x21
	blr	x8
	b	L13ce50
L13caec:
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3039232
	ldr	x23, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #2863104  // str "skytok-badges"
	add	x2, x2, #2080
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x0, [x8, #2736]
	adrp	x8, #3039232
	ldr	x1, [x8, #3880]  // sel alphanumericCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2785280  // str "_"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x0, [x8, #2664]
	adrp	x8, #3039232
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L13cc5c
	ldr	x0, [x28, #520]
	adrp	x8, #3039232
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x24
	mov	x3, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, x24
	blr	x8
	b	L13ce38
L13cc5c:
	adrp	x27, #3108864
	ldr	x0, [x27, #528]
	adrp	x8, #3043328
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, L13cce0
	ldr	x0, [x27, #528]
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	b	L13ce34
L13cce0:
	adrp	x8, #3063808
	ldr	x25, [x8, #2784]
	adrp	x8, #3039232
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #3043328
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x27, #528]
	adrp	x8, #3043328
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x25
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x0, [x8, #2800]
	adrp	x8, #3039232
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3063808
	ldr	x0, [x8, #2792]
	adrp	x8, #3039232
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2686976
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1196032
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #356
	nop
	adrp	x9, #2764800
	add	x9, x9, #736
	stp	x8, x9, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x8, #3039232
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #8
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
L13ce34:
	bl	imp_objc_release
L13ce38:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L13ce50:
	mov	x0, x21
	bl	imp_objc_release
L13ce58:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L13ce88:
	adrp	x0, #3108864
	add	x0, x0, #536
	adrp	x1, #2764800
	add	x1, x1, #704
	bl	imp_dispatch_once
	b	L13ca9c

// @function 13cea0   
sub_13cea0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3063808
	ldr	x0, [x8, #2768]
	adrp	x8, #3039232
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3108864
	ldr	x8, [x9, #520]
	str	x0, [x9, #520]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x0, [x8, #2912]
	adrp	x8, #3043328
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3108864
	ldr	x8, [x9, #528]
	str	x0, [x9, #528]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 13cf04   
sub_13cf04:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L13cfdc
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	lsr	x8, x0, #19
	cbnz	x8, L13cfdc
	adrp	x8, #3063808
	ldr	x0, [x8, #2664]
	adrp	x8, #3039232
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L13d06c
	adrp	x8, #3063808
	ldr	x0, [x8, #2776]
	adrp	x8, #3039232
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x20, #32]
	adrp	x8, #3039232
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x20, #40]
	adrp	x8, #3039232
	ldr	x1, [x8, #3848]  // sel writeToFile:atomically:
	mov	x0, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x22, x21
	b	L13cfe4
L13cfdc:
	mov	x22, #0
	mov	x21, #0
L13cfe4:
	adrp	x8, #2686976
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1196032
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	str	d0, [sp, #8]
	adrp	x9, #2682880
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	stp	x0, x22, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2682880
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
L13d06c:
	mov	x22, #0
	b	L13cfe4

// @function 13d074   
sub_13d074:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #2682880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x21, #3104768
	ldr	x0, [x21, #528]
	ldr	x2, [x19, #32]
	adrp	x8, #3039232
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #528]
	ldr	x2, [x19, #32]
	adrp	x8, #3039232
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	bl	imp_objc_msgSend
	ldr	x2, [x19, #40]
	cbz	x2, L13d1a4
	adrp	x8, #3104768
	ldr	x0, [x8, #520]
	ldr	x3, [x19, #32]
	adrp	x8, #3035136
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3035136
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13d19c
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L13d140:
	mov	x24, #0
L13d144:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L13d15c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L13d15c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	ldr	x1, [x19, #40]
	ldr	x8, [x0, #16]
	blr	x8
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L13d144
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L13d140
L13d19c:
	mov	x0, x20
	bl	imp_objc_release
L13d1a4:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2682880
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L13d1e0
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
L13d1e0:
	bl	imp___stack_chk_fail

// @function 13d1e4   
sub_13d1e4:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	v8.16b, v0.16b
	adrp	x8, #3047424
	ldr	x1, [x8, #768]  // sel symbol
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2785280  // str "seal.fill"
	add	x8, x8, #3520
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3035136
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2854912  // str "cld:helper"
	add	x2, x2, #3488
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13d2c0
	adrp	x2, #2859008  // str "cld:custom"
	add	x2, x2, #96
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13d2c0
	adrp	x2, #2854912  // str "cld:net"
	add	x2, x2, #2080
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13d2c0
	adrp	x2, #2859008  // str "cld:net2"
	add	x2, x2, #256
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13d2c0
	adrp	x2, #2854912  // str "cld:poop"
	add	x2, x2, #2912
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L13d4ac
L13d2c0:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x8, [x8, #568]
	cmn	x8, #1
	b.ne	L13d600
L13d2dc:
	adrp	x8, #3059712
	ldr	x0, [x8, #2632]
	adrp	x8, #3039232
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d8, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2859008  // str "%@|%.0f"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x26, #3104768
	ldr	x0, [x26, #560]
	adrp	x8, #3035136
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L13d344
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	b	L13d460
L13d344:
	adrp	x8, #1486848
	ldr	d0, [x8, #1688]
	fmul	d8, d8, d0
	adrp	x8, #3059712
	ldr	x0, [x8, #2936]
	adrp	x8, #3039232
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3039232
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2682880
	ldr	x8, [x8, #760]
	str	x8, [sp, #64]
	adrp	x8, #1191936
	ldr	d0, [x8, #1776]
	adr	x8, #30008
	nop
	str	d0, [sp, #72]
	adrp	x9, #2682880
	add	x9, x9, #2992
	stp	x8, x9, [sp, #80]
	str	d8, [sp, #104]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #96]
	adrp	x8, #3039232
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #64
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3047424
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x25
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x24, L13d450
	ldr	x0, [x26, #560]
	adrp	x8, #3035136
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x24
	mov	x3, x21
	bl	imp_objc_msgSend
L13d450:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L13d460:
	mov	x0, x22
	bl	imp_objc_release
L13d468:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L13d478:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_autorelease
	mov	x0, x24
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #208
	ret
L13d4ac:
	adrp	x2, #2854912  // str "cld:tester"
	add	x2, x2, #3296
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L13d584
	adrp	x8, #3104768
	ldr	x8, [x8, #552]
	cmn	x8, #1
	b.ne	L13d618
L13d4d4:
	adrp	x8, #3104768
	ldr	x0, [x8, #544]
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fcmp	d8, d0
	b.ge	L13d5f4
	cbz	x0, L13d5f4
	adrp	x8, #1486848
	ldr	d0, [x8, #1688]
	fmul	d8, d8, d0
	adrp	x8, #3059712
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3039232
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2682880
	ldr	x8, [x8, #760]
	str	x8, [sp, #24]
	adrp	x8, #1191936
	ldr	d0, [x8, #1776]
	adr	x8, #504
	nop
	adrp	x9, #2752512
	add	x9, x9, #4032
	str	d0, [sp, #32]
	stp	x8, x9, [sp, #40]
	str	d8, [sp, #56]
	adrp	x8, #3039232
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L13d5e8
L13d584:
	adrp	x8, #3059712
	ldr	x0, [x8, #2840]
	adrp	x8, #3039232
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	mov	v0.16b, v8.16b
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3059712
	ldr	x0, [x8, #2664]
	adrp	x8, #3039232
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
L13d5e8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L13d468
L13d5f4:
	bl	imp_objc_retain
	mov	x24, x0
	b	L13d478
L13d600:
	adrp	x0, #3104768
	add	x0, x0, #568
	adrp	x1, #2760704
	add	x1, x1, #848
	bl	imp_dispatch_once
	b	L13d2dc
L13d618:
	adrp	x0, #3104768
	add	x0, x0, #552
	adrp	x1, #2760704
	add	x1, x1, #784
	bl	imp_dispatch_once
	b	L13d4d4

// @function 13d630   
sub_13d630:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #3059712
	ldr	x19, [x21, #2664]
	adrp	x8, #3059712
	ldr	x0, [x8, #2888]
	adrp	x8, #3043328
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x2, #1568768
	add	x2, x2, #2064
	mov	w3, #3309
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3035136
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x21, #2664]
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3051520
	ldr	x1, [x8, #408]  // sel imageWithCGImage:scale:orientation:
	fmov	d0, #2.00000000
	mov	x0, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3104768
	ldr	x8, [x9, #544]
	str	x0, [x9, #544]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 13d72c   
sub_13d72c:
	adrp	x8, #3104768
	ldr	x8, [x8, #544]
	ldr	d2, [x0, #32]
	adrp	x9, #3039232
	ldr	x1, [x9, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x8
	mov	v3.16b, v2.16b
	b	imp_objc_msgSend

// @function 13e374   
sub_13e374:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x8, #4631952216750555136
	fmov	d0, x8
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3031040
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3031040
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3035136
	ldr	x21, [x8, #2712]  // sel imageURL
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L13e4d8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3035136
	ldr	x1, [x8, #3328]  // sel setAccessibilityIdentifier:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	sub	x0, x29, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2678784
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1187840
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #29796
	nop
	adrp	x9, #2678784
	add	x9, x9, #2224
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #48
	sub	x1, x29, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x1, sp
	mov	x0, x22
	bl	sub_13ca54
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
L13e4d8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 13f78c   
sub_13f78c:
	ldr	x0, [x0, #32]
	adrp	x8, #3031040
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	b	imp_objc_msgSend
