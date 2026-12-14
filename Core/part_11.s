// @function 111c10   
sub_111c10:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3215360
	ldr	x22, [x8, #3176]  // sel view
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L111c98
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x2, x20
	bl	imp_objc_msgSend
	eor	w22, w0, #0x1
	mov	x0, x23
	bl	imp_objc_release
	b	L111c9c
L111c98:
	mov	w22, #1
L111c9c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 113158   
sub_113158:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3235840
	ldr	x0, [x8, #120]
	adrp	x8, #3207168
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3207168
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1131cc
	adrp	x8, #3219456
	ldr	x1, [x8, #2496]  // sel delegate
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1131d0
L1131cc:
	mov	x20, #0
L1131d0:
	adrp	x26, #3231744
	ldr	x0, [x26, #3016]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L113204
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	b	L1132e8
L113204:
	adrp	x8, #3211264
	ldr	x23, [x8, #1592]  // sel nextResponder
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L113270
	mov	x24, x0
L113228:
	ldr	x0, [x26, #3016]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1132d4
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x25
	cbnz	x25, L113228
L113270:
	adrp	x8, #3211264
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x26, #3016]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x24, xzr, ne
	b	L1132d8
L1132d4:
	mov	x0, x24
L1132d8:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
L1132e8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 113314   
sub_113314:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #416
	adrp	x8, #2854912
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3211264
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3022848  // str "\u0433\u043b\u0430\u0432"
	add	x8, x8, #3232
	adrp	x9, #3022848  // str "home"
	add	x9, x9, #3264
	stp	x8, x9, [x29, #-160]
	adrp	x27, #3231744
	ldr	x0, [x27, #2592]
	adrp	x8, #3207168
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #160
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3022848  // str "\u0434\u0440\u0443\u0437"
	add	x8, x8, #3296
	stur	x0, [x29, #-144]
	adrp	x9, #3022848  // str "friend"
	add	x9, x9, #3328
	adrp	x10, #3022848  // str "\u043f\u043e\u0434\u043f\u0438\u0441"
	add	x10, x10, #3360
	stp	x8, x9, [x29, #-192]
	adrp	x8, #2957312  // str "follow"
	add	x8, x8, #1728
	stp	x10, x8, [x29, #-176]
	ldr	x0, [x27, #2592]
	sub	x2, x29, #192
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3022848  // str "\u0432\u0445\u043e\u0434"
	add	x8, x8, #3392
	stur	x0, [x29, #-136]
	adrp	x9, #3022848  // str "inbox"
	add	x9, x9, #3424
	stp	x8, x9, [x29, #-208]
	ldr	x0, [x27, #2592]
	sub	x2, x29, #208
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-128]
	adrp	x8, #3022848  // str "\u043f\u0440\u043e\u0444"
	add	x8, x8, #3456
	adrp	x9, #2998272  // str "profile"
	add	x9, x9, #896
	stp	x8, x9, [x29, #-232]
	adrp	x8, #3022848  // str "\u044f"
	add	x8, x8, #3488
	stur	x8, [x29, #-216]
	ldr	x0, [x27, #2592]
	sub	x2, x29, #232
	mov	x1, x20
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3022848  // str "\u043c\u0430\u0433\u0430\u0437"
	add	x8, x8, #3520
	stur	x0, [x29, #-120]
	adrp	x9, #3022848  // str "shop"
	add	x9, x9, #3552
	stp	x8, x9, [sp, #248]
	ldr	x0, [x27, #2592]
	add	x2, sp, #248
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-112]
	adrp	x8, #3022848  // str "\u0438\u043d\u0442\u0435\u0440\u0435\u0441"
	add	x8, x8, #3584
	adrp	x9, #3022848  // str "explore"
	add	x9, x9, #3616
	stp	x8, x9, [sp, #224]
	adrp	x8, #3022848  // str "\u043e\u0431\u0437\u043e\u0440"
	add	x8, x8, #3648
	str	x8, [sp, #240]
	ldr	x0, [x27, #2592]
	add	x2, sp, #224
	mov	x1, x20
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-104]
	ldr	x0, [x27, #2592]
	sub	x2, x29, #144
	mov	x1, x20
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x20, #3207168
	ldr	x1, [x20, #3520]  // sel count
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	x0, L113690
	mov	x21, #0
	adrp	x8, #3207168
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x23, [x8, #2776]
	ldr	x8, [x20, #3520]
	stp	x8, x1, [sp]
	movi	v0.16b, #0
	adrp	x20, #3207168
	adrp	x24, #3207168
	adrp	x28, #3211264
	stp	x23, x27, [sp, #16]
L113578:
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L113664
	ldr	x8, [sp, #48]
	ldr	x22, [x8]
L1135b8:
	mov	x23, #0
	ldr	x26, [x20, #3512]
	ldr	x27, [x24, #2944]
	ldr	x28, [x28, #520]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1135d0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1135e8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1135e8:
	ldr	x8, [sp, #40]
	ldr	x24, [x8, x23, lsl #3]
	mov	x0, x19
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L113698
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L11362c
	mov	x0, x19
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L113698
L11362c:
	add	x23, x23, #1
	cmp	x20, x23
	b.ne	L1135d0
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x25
	ldr	x23, [sp, #16]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x20, #3207168
	adrp	x24, #3207168
	adrp	x28, #3211264
	cbnz	x0, L1135b8
L113664:
	mov	x0, x25
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	x27, [sp, #24]
	mov	x0, x27
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	cmp	x21, x0
	ldr	x1, [sp, #8]
	movi	v0.16b, #0
	b.lo	L113578
L113690:
	mov	x21, #-1
	b	L1136a4
L113698:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x27, [sp, #24]
L1136a4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2854912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1136f0
	mov	x0, x21
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1136f0:
	bl	imp___stack_chk_fail

// @function 113ad8   
sub_113ad8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3223552
	ldr	x1, [x8, #1336]  // sel worthTick:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1163b4   
sub_1163b4:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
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
	cbz	x0, L116540
	adrp	x8, #3198976
	ldr	x21, [x8, #160]  // sel frame
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L116464
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3194880
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x19
	bl	imp_objc_msgSend
L116464:
	adrp	x8, #3194880
	ldr	x22, [x8, #3600]  // sel text
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x21, x0
	b.eq	L116548
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w26, #0, L116558
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L116550
L116540:
	mov	w2, #1
	b	L116898
L116548:
	mov	x0, x23
	bl	imp_objc_release
L116550:
	mov	x0, x21
	bl	imp_objc_release
L116558:
	adrp	x8, #3198976
	ldr	x22, [x8, #1608]  // sel font
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3198976
	ldr	x21, [x8, #904]  // sel isEqual:
	mov	x0, x23
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w25, #0, L1165f4
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1165f4:
	adrp	x8, #3198976
	ldr	x22, [x8, #1648]  // sel textColor
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w25, #0, L116688
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L116688:
	adrp	x8, #3198976
	ldr	x23, [x8, #1536]  // sel backgroundColor
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x22, x0
	b.eq	L116760
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w21, #0, L116770
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L116768
L116760:
	mov	x0, x24
	bl	imp_objc_release
L116768:
	mov	x0, x22
	bl	imp_objc_release
L116770:
	adrp	x8, #3211264
	ldr	x1, [x8, #1760]  // sel textAlignment
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3211264
	ldr	x1, [x8, #1768]  // sel adjustsFontSizeToFitWidth
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3211264
	ldr	x1, [x8, #1776]  // sel minimumScaleFactor
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3194880
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3194880
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3203072
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3198976
	ldr	x1, [x8, #1496]  // sel clipsToBounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
L116898:
	adrp	x8, #3194880
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function 1188fc   
sub_1188fc:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #1720320
	ldr	d0, [x8, #1592]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3186688
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 118958   
sub_118958:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3211264
	adrp	x9, #2834432
	ldr	x9, [x9, #768]
	ldr	x19, [x8, #2744]
	str	x9, [sp, #8]
	adrp	x8, #1343488
	ldr	d0, [x8, #1600]
	adr	x8, #112
	nop
	str	d0, [sp, #16]
	adrp	x9, #2834432
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3186688
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1343488
	ldr	d0, [x8, #1664]
	nop
	ldr	d2, [x8, #1672]
	fmov	d1, xzr
	fmov	d3, xzr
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

// @function 1189f4   
sub_1189f4:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #2834432
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3186688
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 118a38   
sub_118a38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3002368  // str "onTouchUpInside:"
	add	x0, x0, #3744
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L118a84
	mov	x0, x19
	mov	x1, x20
	mov	x2, x19
	b	L118ac0
L118a84:
	adrp	x8, #3211264
	ldr	x0, [x8, #3056]
	adrp	x8, #3186688
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L118ac4
	adrp	x8, #3190784
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	x0, x19
	mov	w2, #64
L118ac0:
	bl	imp_objc_msgSend
L118ac4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 118ad4   
sub_118ad4:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #640
	adrp	x8, #2834432
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x1, #3002368  // str "buttons"
	add	x1, x1, #3776
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3211264
	ldr	x0, [x8, #2784]
	adrp	x8, #3186688
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3211264
	ldr	x0, [x8, #2592]
	adrp	x8, #3186688
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3186688
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	str	x19, [sp, #24]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x20, [sp, #16]
	cbz	w0, L118c60
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #240
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L118c54
	mov	x19, x0
	ldr	x8, [sp, #192]
	ldr	x21, [x8]
	adrp	x28, #3211264
L118bcc:
	mov	x27, #0
	adrp	x8, #3186688
	ldr	x26, [x8, #3936]  // sel addObject:
L118bd8:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L118bf0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L118bf0:
	ldr	x8, [sp, #184]
	ldr	x20, [x8, x27, lsl #3]
	ldr	x0, [x28, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L118c28
	mov	x0, x25
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
L118c28:
	add	x27, x27, #1
	cmp	x27, x19
	b.lo	L118bd8
	add	x2, sp, #176
	sub	x3, x29, #240
	mov	x0, x24
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L118bcc
L118c54:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x20, [sp, #16]
L118c60:
	adrp	x8, #3186688
	ldr	x19, [x8, #3520]  // sel count
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L118ddc
	stp	x19, x25, [sp]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x25
	bl	imp_objc_retain
	adrp	x8, #3186688
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #368
	mov	x21, x0
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L118dbc
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	mov	x8, #-4503599627370497
	fmov	d8, x8
	adrp	x26, #3231744
	fmov	d9, #-0.50000000
L118cd0:
	mov	x24, #0
	adrp	x8, #3190784
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #40]
	adrp	x8, #3190784
	ldr	x28, [x8, #160]  // sel frame
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L118cf0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L118d08
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L118d08:
	ldr	x8, [sp, #120]
	ldr	x19, [x8, x24, lsl #3]
	ldr	x1, [x26, #2704]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L118d30
	bl	imp_objc_release
	b	L118d94
L118d30:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	adrp	x2, #3002368  // str "Plus"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w23, #0, L118d94
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	fadd	d1, d8, d9
	fcmp	d0, d1
	b.mi	L118dcc
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
L118d94:
	add	x24, x24, #1
	cmp	x27, x24
	b.ne	L118cf0
	add	x2, sp, #112
	add	x3, sp, #368
	mov	x0, x21
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L118cd0
L118dbc:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x25, x20, [sp, #8]
	b	L118f28
L118dcc:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x19, x25, [sp]
	ldr	x20, [sp, #16]
L118ddc:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cbnz	x0, L118f10
	mov	x23, x25
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3190784
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3186688
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #240
	stp	x1, x0, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L118f00
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x27, [x8]
	adrp	x26, #3002368  // str "TabBarButton"
	add	x26, x26, #3840
L118e48:
	mov	x21, #0
	adrp	x8, #3190784
	ldr	x28, [x8, #616]  // sel containsString:
	adrp	x8, #3186688
	ldr	x19, [x8, #3936]  // sel addObject:
L118e5c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L118e74
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L118e74:
	ldr	x8, [sp, #56]
	ldr	x20, [x8, x21, lsl #3]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L118ec0
	mov	x0, x24
	mov	x1, x28
	adrp	x2, #3002368  // str "TabBarPlusButton"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	cbz	w0, L118ed0
L118ec0:
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L118ed0:
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x25
	b.lo	L118e5c
	add	x2, sp, #48
	add	x3, sp, #240
	ldp	x1, x0, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L118e48
L118f00:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x20, [sp, #16]
	mov	x25, x23
L118f10:
	adrp	x8, #3190784
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #2908160
	add	x2, x2, #3880
	mov	x0, x25
	bl	imp_objc_msgSend
L118f28:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2834432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L118f78
	mov	x0, x25
	add	sp, sp, #640
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
L118f78:
	bl	imp___stack_chk_fail

// @function 118f7c   
sub_118f7c:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #2834432
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3211264
	ldr	x0, [x8, #3056]
	adrp	x8, #3186688
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x23, xzr, ne
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3256320
	ldr	w9, [x8, #320]
	add	w10, w9, #1
	str	w10, [x8, #320]
	cmp	w9, #3
	b.ge	L119254
	str	x23, [sp, #40]
	adrp	x8, #3207168
	ldr	x0, [x8, #2784]
	adrp	x8, #3182592
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #3198976
	ldr	x1, [x8, #1784]  // sel allTargets
	mov	x0, x22
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3182592
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	stp	x1, x0, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x22, [sp, #80]
	cbz	x0, L1191b0
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	str	x8, [sp, #64]
L119088:
	mov	x23, #0
	adrp	x8, #3198976
	ldr	x21, [x8, #1792]  // sel actionsForTarget:forControlEvent:
	adrp	x8, #3182592
	ldr	x19, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x8, #3186688
	ldr	x25, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #3182592
	ldr	x20, [x8, #3936]  // sel addObject:
L1190ac:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L1190c8
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L1190c8:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x23, lsl #3]
	adrp	x8, #3207168
	ldr	x27, [x8, #2632]
	mov	x0, x24
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x24
	mov	w3, #64
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	adrp	x2, #2985984  // str ","
	add	x2, x2, #352
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stp	x28, x0, [sp]
	mov	x0, x27
	mov	x1, x25
	adrp	x2, #2998272  // str "%@:%@"
	add	x2, x2, #3904
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #72]
	mov	x1, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	ldr	x22, [sp, #80]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x26
	b.lo	L1190ac
	add	x2, sp, #96
	add	x3, sp, #160
	ldp	x1, x0, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L119088
L1191b0:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #3207168
	ldr	x20, [x8, #2560]
	ldr	x23, [sp, #40]
	mov	x0, x23
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #1384]  // sel gestureRecognizers
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3182592
	ldr	x19, [x8, #3520]  // sel count
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3182592
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x24, [sp, #72]
	stp	x24, x0, [sp, #8]
	str	x21, [sp]
	adrp	x2, #2998272  // str "m3 tabbar: plus tap %@ actions=%@ gestures=%lu"
	add	x2, x2, #3936
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x22, [sp, #80]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x1, [sp, #32]
	b	L119264
L119254:
	adrp	x8, #3198976
	ldr	x1, [x8, #1784]  // sel allTargets
	adrp	x8, #3182592
	ldr	x19, [x8, #3520]  // sel count
L119264:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1192a4
	adrp	x8, #3186688
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	x0, x22
	mov	w2, #64
	b	L119344
L1192a4:
	adrp	x0, #2998272  // str "specialPlusButtonClicked"
	add	x0, x0, #3968
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x0, #2998272  // str "isSpecialPlusBtn"
	add	x0, x0, #4000
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #3182592
	ldr	x20, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L119314
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L119314
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L119314
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	b	L119348
L119314:
	adrp	x0, #2998272  // str "onTouchUpInside:"
	add	x0, x0, #3744
	bl	imp_NSSelectorFromString
	mov	x19, x0
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L119348
	mov	x0, x23
	mov	x1, x19
	mov	x2, x23
L119344:
	bl	imp_objc_msgSend
L119348:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2830336
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L119390
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L119390:
	bl	imp___stack_chk_fail

// @function 119394   
sub_119394:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1193cc   
sub_1193cc:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	d0, [x0, #40]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3182592
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 119424   
sub_119424:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	ldr	x8, [x0, #40]
	adrp	x9, #3207168
	ldr	x19, [x9, #2744]
	cmp	x8, #2
	b.ne	L1194b8
	adrp	x8, #2830336
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #1339392
	ldr	d0, [x8, #1600]
	adr	x8, #264
	nop
	adrp	x9, #2830336
	add	x9, x9, #2368
	str	d0, [sp, #48]
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x20, x8, #32
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #3186688
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #1339392
	ldr	d0, [x8, #1840]
	fmov	d1, xzr
	add	x3, sp, #40
	mov	x0, x19
	mov	w2, #131072
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L11954c
L1194b8:
	cmp	x8, #1
	cset	w8, eq
	adrp	x9, #1716224
	add	x9, x9, #1808
	ldr	d8, [x9, w8, uxtw #3]
	adrp	x8, #1339392
	ldr	d0, [x8, #1616]
	fmov	d1, #0.50000000
	fcsel	d9, d1, d0, eq
	adrp	x8, #2830336
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1339392
	ldr	d0, [x8, #1600]
	adr	x8, #188
	nop
	adrp	x9, #2830336
	add	x9, x9, #2368
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #3182592
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1339392
	ldr	d3, [x8, #1624]
	fmov	d1, xzr
	mov	x3, sp
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
L11954c:
	ldr	x0, [x20]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #128
	ret

// @function 119568   
sub_119568:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #2830336
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3182592
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1195ac   
sub_1195ac:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #2830336
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3182592
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1195f0   
sub_1195f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 119cb8   
sub_119cb8:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L119e3c
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3252]
	strb	wzr, [x19, x8]
	adrp	x8, #3186688
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_118ad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3198976
	ldr	x1, [x8, #1552]  // sel selectionIn:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	x0, #63, L119e34
	mov	x21, x0
	adrp	x8, #3211264
	ldrsw	x23, [x8, #3100]
	ldr	x8, [x19, x23]
	cmp	x0, x8
	b.eq	L119e34
	bl	imp_CACurrentMediaTime
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3248]
	ldr	d1, [x19, x8]
	fsub	d0, d0, d1
	adrp	x8, #1339392
	ldr	d1, [x8, #1568]
	fcmp	d0, d1
	b.pl	L119dfc
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #63616
	movk	w1, #12969, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1339392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #176
	nop
	adrp	x9, #2830336
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #2830336
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	b	L119e34
L119dfc:
	ldr	x22, [x19, x23]
	str	x21, [x19, x23]
	adrp	x8, #3227648
	str	x21, [x8, #2688]
	adrp	x8, #3198976
	ldr	x1, [x8, #1520]  // sel fill:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1528]  // sel switchFrom:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
L119e34:
	mov	x0, x20
	bl	imp_objc_release
L119e3c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 119e5c   
sub_119e5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 119e94   
sub_119e94:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3198976
	ldr	x1, [x8, #1560]  // sel layoutItems
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3198976
	ldr	x1, [x8, #1568]  // sel showSelection
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 11db9c   
sub_11db9c:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #3190784
	ldr	x0, [x8, #2640]
	adrp	x8, #3166208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3190784
	ldr	x0, [x8, #2696]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #1323008
	ldr	d2, [x8, #1712]
	fcmp	d1, d2
	fmov	d1, xzr
	fcsel	d1, d1, d9, mi
	adrp	x8, #3166208
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 11dc78   
sub_11dc78:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #2977792  // str "contentView"
	add	x1, x1, #768
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x1, #2985984  // str "textLabel"
	add	x1, x1, #160
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3190784
	ldr	x0, [x8, #2656]
	adrp	x8, #3166208
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3166208
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L11dd20
	adrp	x8, #3166208
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L11dd24
L11dd20:
	mov	x21, #0
L11dd24:
	adrp	x8, #3166208
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbnz	x0, L11dda4
	adrp	x8, #3190784
	ldr	x0, [x8, #2848]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L11dda4
	adrp	x8, #3170304
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x21, x23
L11dda4:
	adrp	x8, #3190784
	ldr	x0, [x8, #2736]
	adrp	x8, #3166208
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2908160  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x24, x0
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
	mov	x0, x24
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 11de3c   
sub_11de3c:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	bl	sub_3841c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L11dedc
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #3166208
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3190784
	ldr	x0, [x8, #2696]
	ldp	d1, d0, [sp, #16]
	adrp	x8, #1323008
	ldr	d2, [x8, #1608]
	fmul	d1, d1, d2
	fmov	d2, #1.00000000
	fmin	d1, d1, d2
	adrp	x8, #3166208
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L11dee0
L11dedc:
	mov	x20, #0
L11dee0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 11df00   
sub_11df00:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #3190784
	ldr	x0, [x8, #2640]
	adrp	x8, #3166208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	d0, [sp, #24]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret

// @function 11df94   
sub_11df94:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	mov	v8.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #3235840
	ldr	x8, [x23, #328]
	cbnz	x8, L11dff8
	adrp	x8, #3190784
	ldr	x0, [x8, #2912]
	adrp	x8, #3170304
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #328]
	str	x0, [x23, #328]
	mov	x0, x8
	bl	imp_objc_release
L11dff8:
	adrp	x8, #3190784
	ldr	x0, [x8, #2632]
	adrp	x8, #3166208
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x20, [sp, #16]
	str	d8, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2981888  // str "%@|%.0f|%ld"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, #328]
	adrp	x8, #3166208
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, L11e0c8
	adrp	x8, #3186688
	ldr	x22, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #3166208
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	mov	v0.16b, v8.16b
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, L11e0c8
	ldr	x0, [x23, #328]
	adrp	x8, #3166208
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
L11e0c8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 11e0f8   
sub_11e0f8:
	ldr	x0, [x0, #32]
	adrp	x8, #3178496
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #0
	b	imp_objc_msgSend

// @function 11e5a4   
sub_11e5a4:
	ldr	x0, [x0, #32]
	adrp	x8, #3178496
	ldr	x1, [x8, #1560]  // sel layoutItems
	b	imp_objc_msgSend

// @function 11e5b4   
sub_11e5b4:
	ldr	x8, [x0, #32]
	adrp	x9, #3190784
	ldrsw	x9, [x9, #3256]
	strb	wzr, [x8, x9]
	ldr	x0, [x0, #32]
	adrp	x8, #3170304
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	b	imp_objc_msgSend

// @function 11e5d4   
sub_11e5d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3178496
	ldr	x1, [x8, #1448]  // sel pill
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3166208
	ldr	x21, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3170304
	ldr	x1, [x8, #2312]  // sel label
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, xzr
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 11e65c   
sub_11e65c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #32]
	adrp	x8, #3170304
	ldr	x1, [x8, #2312]  // sel label
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 11ed88   
sub_11ed88:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x20, #3186688
	ldr	x0, [x20, #2856]
	adrp	x8, #3166208
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3166208
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3178496
	ldr	x1, [x8, #1640]  // sel layoutGlassItemsNow
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3166208
	ldr	x1, [x8, #248]  // sel commit
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 11f7e0   
sub_11f7e0:
	stp	d15, d14, [sp, #-128]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3203072
	ldr	x1, [x24, #2728]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L11f898
	adrp	x8, #3162112
	ldr	x1, [x8, #4008]  // sel CGRectValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	adrp	x8, #3162112
	ldr	x21, [x8, #160]  // sel frame
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectEqualToRect
	tbz	w0, #0, L11f8a0
	b	L11f8f4
L11f898:
	adrp	x8, #3162112
	ldr	x21, [x8, #160]  // sel frame
L11f8a0:
	adrp	x8, #3203072
	ldr	x22, [x8, #2720]
	adrp	x8, #3182592
	ldr	x23, [x8, #2576]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3158016
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
L11f8f4:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v11.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v9.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L11f938
	adrp	x8, #3158016
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
L11f938:
	ldr	x21, [x24, #2728]
	adrp	x8, #3182592
	ldr	x0, [x8, #3360]
	adrp	x8, #3162112
	ldr	x1, [x8, #3952]  // sel valueWithCGRect:
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #128
	b	imp_objc_release
