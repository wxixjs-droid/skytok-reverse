// @function 32cc8 CLDTileGrid +editingNow B16@0:8
CLDTileGrid_class_editingNow_32cc8:
	adrp	x8, #4190208
	ldrb	w0, [x8, #3480]
	ret

// @function 32cd4 CLDTileGrid +resetEditing v16@0:8
CLDTileGrid_class_resetEditing_32cd4:
	adrp	x8, #4190208
	strb	wzr, [x8, #3480]
	ret

// @function 32ce0 CLDTileGrid +orderedKeys: @24@0:8@16
CLDTileGrid_class_orderedKeys__32ce0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x0, [x8, #2568]
	adrp	x8, #4128768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3887104  // str "menu.order"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4153344
	ldr	x0, [x8, #2592]
	adrp	x8, #4128768
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L32e64
	adrp	x8, #4128768
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #3887104  // str "\u0421\u043c\u0438\u0444\u043d\u043e"
	add	x2, x2, #2560
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L32de0
	adrp	x8, #4132864
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	adrp	x2, #3887104  // str "\u0421\u043c\u0438\u0444\u043d\u043e"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #4132864
	ldr	x1, [x8, #3848]  // sel setObject:atIndexedSubscript:
	adrp	x2, #3887104  // str "\u0421\u043c\u0438\u0444\u043d\u044f\u0444\u043a\u0438"
	add	x2, x2, #2592
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L32de0:
	adrp	x8, #3776512
	ldr	x8, [x8, #760]
	str	x8, [sp]
	adrp	x8, #2285568
	ldr	d0, [x8, #1776]
	str	d0, [sp, #8]
	adr	x8, #140
	nop
	adrp	x9, #3780608
	add	x9, x9, #1344
	stp	x8, x9, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	stp	x0, x19, [sp, #32]
	adrp	x8, #4132864
	ldr	x21, [x8, #3856]  // sel sortedArrayWithOptions:usingComparator:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	mov	x3, sp
	mov	x1, x21
	mov	w2, #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L32e64:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 32fcc CLDTileGrid -initWithKeys: @24@0:8@16
CLDTileGrid_initWithKeys__32fcc:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #1232]
	stp	x20, x8, [sp]
	adrp	x8, #4124672
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3772416
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L332a8
	adrp	x8, #4149248
	ldr	x0, [x8, #3336]
	adrp	x8, #4128768
	ldr	x1, [x8, #3864]  // sel orderedKeys:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4128768
	ldr	x22, [x8, #680]  // sel mutableCopy
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4153344
	ldrsw	x9, [x8, #1916]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x25, #4149248
	ldr	x0, [x25, #2912]
	adrp	x8, #4128768
	ldr	x23, [x8, #632]  // sel dictionary
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4153344
	ldrsw	x9, [x8, #1920]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, #2912]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4153344
	ldrsw	x9, [x8, #1924]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x0, [x8, #2568]
	adrp	x8, #4124672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3883008  // str "menu.sizes"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x0, [x8, #2584]
	adrp	x8, #4124672
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L33174
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w24, #0
	mov	w23, #1
	b	L33194
L33174:
	ldr	x0, [x25, #2912]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w23, #0
	mov	w24, #1
L33194:
	adrp	x8, #4153344
	ldrsw	x8, [x8, #1928]
	add	x0, x20, x8
	mov	x1, x22
	bl	imp_objc_storeStrong
	cbz	w24, L331b4
	mov	x0, x22
	bl	imp_objc_release
L331b4:
	cbz	w23, L331c0
	mov	x0, x22
	bl	imp_objc_release
L331c0:
	adrp	x23, #4186112
	ldrb	w8, [x23, #3480]
	adrp	x9, #4153344
	ldrsw	x9, [x9, #1932]
	strb	w8, [x20, x9]
	adrp	x8, #4149248
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	adrp	x8, #4128768
	ldr	x3, [x8, #3872]  // sel pressed:
	nop
	ldr	x22, [x8, #3880]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4153344
	ldrsw	x24, [x8, #1936]
	ldr	x8, [x20, x24]
	str	x0, [x20, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldrb	w8, [x23, #3480]
	cmp	w8, #0
	cset	w8, eq
	adrp	x9, #2281472
	add	x9, x9, #2400
	ldr	d0, [x9, w8, uxtw #3]
	ldr	x0, [x20, x24]
	adrp	x8, #4128768
	ldr	x1, [x8, #3888]  // sel setMinimumPressDuration:
	bl	imp_objc_msgSend
	ldr	x2, [x20, x24]
	adrp	x8, #4128768
	ldr	x23, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4149248
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #4128768
	ldr	x3, [x8, #3904]  // sel backgroundTap:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #3912]  // sel setCancelsTouchesInView:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L332a8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret

// @function 332d0 CLDTileGrid -sizeOfKey: q24@0:8@16
CLDTileGrid_sizeOfKey__332d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4153344
	ldrsw	x8, [x8, #1928]
	ldr	x0, [x0, x8]
	adrp	x8, #4128768
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4124672
	ldr	x20, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L33338
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	mov	w8, #2
	csel	x20, x0, x8, lo
	b	L3333c
L33338:
	mov	w20, #2
L3333c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 33354 CLDTileGrid -tileFor: @24@0:8@16
CLDTileGrid_tileFor__33354:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4153344
	ldrsw	x24, [x8, #1920]
	ldr	x0, [x20, x24]
	adrp	x8, #4128768
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L33460
	adrp	x8, #4128768
	ldr	x22, [x8, #3920]  // sel makeTile
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L33460
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #3928]  // sel sizeOfKey:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x8, [x22, #16]
	mov	x0, x22
	mov	x1, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4124672
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x24]
	adrp	x8, #4128768
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	adrp	x8, #4124672
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L33460:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 33480 CLDTileGrid -sizeButtonFor: @24@0:8@16
CLDTileGrid_sizeButtonFor__33480:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4153344
	ldrsw	x26, [x8, #1924]
	ldr	x0, [x21, x26]
	adrp	x8, #4128768
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, L33730
	adrp	x8, #4149248
	ldr	x0, [x8, #2848]
	adrp	x8, #4128768
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #3328]  // sel setAccessibilityIdentifier:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x25, #4149248
	ldr	x0, [x25, #2640]
	adrp	x8, #4124672
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #88]  // sel controlOn
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2640]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #96]  // sel controlOnFg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4124672
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x0, [x8, #2696]
	adrp	x8, #4124672
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #2281472
	ldr	s0, [x8, #2416]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #3.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #1.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4128768
	ldr	x3, [x8, #3936]  // sel sizeTapped:
	nop
	ldr	x1, [x8, #80]
	mov	x0, x20
	mov	x2, x21
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x21, x26]
	adrp	x8, #4128768
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L33730:
	adrp	x8, #4128768
	ldr	x1, [x8, #3928]  // sel sizeOfKey:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3883008  // str "arrow.up.left.and.arrow.down.right"
	add	x8, x8, #2656
	adrp	x9, #3883008  // str "arrow.down.right.and.arrow.up.left"
	add	x9, x9, #2624
	cmp	x0, #2
	csel	x0, x9, x8, eq
	adrp	x8, #4149248
	ldr	x22, [x8, #2664]
	nop
	ldr	x23, [x8, #2840]
	adrp	x8, #4128768
	ldr	x24, [x8, #8]  // sel configurationWithPointSize:weight:
	bl	imp_objc_retain
	mov	x25, x0
	fmov	d0, #11.00000000
	mov	x0, x23
	mov	x1, x24
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4128768
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x22
	mov	x2, x25
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4128768
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3883008  // str "L"
	add	x8, x8, #2752
	adrp	x9, #3883008  // str "M"
	add	x9, x9, #2720
	cmp	x21, #1
	csel	x8, x9, x8, eq
	adrp	x9, #3883008  // str "S"
	add	x9, x9, #2688
	cmp	x21, #0
	csel	x2, x9, x8, eq
	adrp	x8, #4124672
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 33850 CLDTileGrid -framesForWidth:height: @32@0:8d16^d24
CLDTileGrid_framesForWidth_height__33850:
	adrp	x8, #4128768
	ldr	x1, [x8, #3944]  // sel framesForWidth:height:rows:
	mov	x3, #0
	b	imp_objc_msgSend

// @function 33860 CLDTileGrid -framesForWidth:height:rows: @40@0:8d16^d24@32
CLDTileGrid_framesForWidth_height_rows__33860:
	sub	sp, sp, #480
	stp	d9, d8, [sp, #368]
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	mov	x24, x2
	mov	v8.16b, v0.16b
	mov	x20, x0
	adrp	x8, #3772416
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #4149248
	ldr	x0, [x8, #2912]
	adrp	x8, #4128768
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x19, sp, #192
	stp	xzr, x19, [sp, #192]
	adrp	x8, #2281472
	ldr	d0, [x8, #2280]
	str	d0, [sp, #208]
	str	xzr, [sp, #216]
	adrp	x8, #4149248
	ldr	x0, [x8, #2784]
	adrp	x8, #4124672
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	fadd	d0, d8, d0
	fmov	d1, #6.00000000
	fdiv	d8, d0, d1
	bl	imp_objc_retain
	adrp	x8, #3772416
	ldr	x8, [x8, #768]
	str	x8, [sp, #112]
	adrp	x8, #2281472
	ldr	d0, [x8, #1600]
	str	d0, [sp, #120]
	adr	x8, #608
	nop
	adrp	x9, #3776512
	add	x9, x9, #1376
	stp	x8, x9, [sp, #128]
	bl	imp_objc_retain
	mov	x21, x0
	stp	x0, x20, [sp, #144]
	str	d8, [sp, #184]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #160]
	str	x19, [sp, #176]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #168]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #4153344
	ldrsw	x8, [x8, #1916]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	adrp	x8, #4124672
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #224
	stp	x1, x0, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L33a88
	stp	x23, x22, [sp, #8]
	str	x24, [sp, #24]
	mov	x25, #0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
L339bc:
	mov	x19, #0
	adrp	x8, #4128768
	ldr	x26, [x8, #3928]  // sel sizeOfKey:
	adrp	x8, #4124672
	ldr	x27, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L339d8:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L339f0
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L339f0:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x19, lsl #3]
	mov	x0, x20
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	cmp	x0, #2
	mov	w8, #3
	mov	w9, #6
	csel	x8, x9, x8, eq
	cmp	x0, #0
	mov	w9, #2
	csel	x24, x9, x8, eq
	add	x8, x24, x25
	cmp	x8, #7
	b.lt	L33a40
	ldr	x8, [sp, #128]
	add	x0, sp, #112
	blr	x8
	mov	x25, #0
L33a40:
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	add	x25, x25, x24
	add	x19, x19, #1
	cmp	x23, x19
	b.ne	L339d8
	add	x2, sp, #48
	add	x3, sp, #224
	ldp	x1, x0, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L339bc
	add	x20, sp, #112
	ldp	x22, x24, [sp, #16]
	ldr	x23, [sp, #8]
	b	L33a8c
L33a88:
	add	x20, sp, #112
L33a8c:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x8, [x20, #16]
	mov	x0, x20
	blr	x8
	cbz	x24, L33ac0
	ldr	x8, [sp, #200]
	ldr	d0, [x8, #24]
	fmov	d1, #-3.00000000
	fadd	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	str	d0, [x24]
L33ac0:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x0, sp, #192
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3772416
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L33b50
	mov	x0, x19
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	ldp	d9, d8, [sp, #368]
	add	sp, sp, #480
	b	imp_objc_autoreleaseReturnValue
L33b50:
	bl	imp___stack_chk_fail
	b	L33b68
	b	L33b68
	b	L33b68
	b	L33b68
	b	L33b68
L33b68:
	mov	x19, x0
	add	x0, sp, #192
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 33f44 CLDTileGrid -intrinsicContentSize {CGSize=dd}16@0:8
CLDTileGrid_intrinsicContentSize_33f44:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4124672
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #10.00000000
	fcmp	d2, d0
	b.le	L33f90
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	b	L33fcc
L33f90:
	adrp	x8, #4149248
	ldr	x0, [x8, #3368]
	adrp	x8, #4128768
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d8, d2, d0
	mov	x0, x21
	bl	imp_objc_release
L33fcc:
	str	xzr, [sp, #8]
	adrp	x8, #4128768
	ldr	x1, [x8, #3968]  // sel framesForWidth:height:
	add	x2, sp, #8
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x8, #3772416
	ldr	x8, [x8, #688]
	ldr	d0, [x8]
	ldr	d1, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	ret

// @function 34018 CLDTileGrid -layoutSubviews v16@0:8
CLDTileGrid_layoutSubviews_34018:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4149248
	ldr	x8, [x8, #1232]
	stp	x0, x8, [sp]
	adrp	x8, #4124672
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4124672
	ldr	x1, [x8, #3976]  // sel place:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 3406c CLDTileGrid -place: v20@0:8B16
CLDTileGrid_place__3406c:
	sub	sp, sp, #464
	stp	d9, d8, [sp, #352]
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3768320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4120576
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #10.00000000
	fcmp	d2, d0
	b.mi	L34430
	mov	v8.16b, v2.16b
	str	xzr, [sp, #200]
	adrp	x8, #4145152
	ldr	x0, [x8, #2784]
	adrp	x8, #4120576
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #3944]  // sel framesForWidth:height:rows:
	add	x2, sp, #200
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	d0, [sp, #200]
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1940]
	ldr	d1, [x19, x8]
	fabd	d1, d0, d1
	fmov	d2, #0.50000000
	fcmp	d1, d2
	b.le	L34144
	str	d0, [x19, x8]
	adrp	x8, #4124672
	ldr	x1, [x8, #3984]  // sel invalidateIntrinsicContentSize
	mov	x0, x19
	bl	imp_objc_msgSend
L34144:
	adrp	x8, #4124672
	ldr	x1, [x8, #3992]  // sel shapeTiles:rows:
	mov	x0, x19
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	adrp	x8, #3768320
	ldr	x8, [x8, #768]
	str	x8, [sp, #152]
	adrp	x8, #2277376
	ldr	d0, [x8, #1600]
	adr	x8, #768
	nop
	str	d0, [sp, #160]
	adrp	x9, #3768320
	add	x9, x9, #2944
	stp	x8, x9, [sp, #168]
	str	x19, [sp, #184]
	mov	x0, x21
	bl	imp_objc_retain
	stp	x0, x22, [sp]
	str	x0, [sp, #192]
	cbz	w20, L341e0
	adrp	x8, #4145152
	ldr	x0, [x8, #2744]
	adrp	x8, #4120576
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2277376
	ldr	d0, [x8, #2296]
	nop
	ldr	d2, [x8, #2304]
	nop
	ldr	d3, [x8, #1880]
	fmov	d1, xzr
	add	x3, sp, #152
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L341e8
L341e0:
	add	x0, sp, #152
	bl	sub_34470
L341e8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1916]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	adrp	x8, #4120576
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #208
	str	x0, [sp, #40]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L343c0
	mov	x24, x0
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	adrp	x8, #4149248
	ldrsw	x23, [x8, #1932]
L34240:
	mov	x28, #0
	adrp	x8, #4124672
	ldr	x25, [x8, #4016]  // sel sizeButtonFor:
	nop
	ldr	x9, [x8, #1408]
	adrp	x8, #4120576
	ldr	x10, [x8, #3032]  // sel addSubview:
	adrp	x8, #4124672
	ldr	x8, [x8, #1848]  // sel bringSubviewToFront:
	stp	x8, x9, [sp, #56]
	adrp	x8, #4124672
	ldr	x8, [x8, #1248]  // sel removeFromSuperview
	stp	x8, x10, [sp, #24]
	adrp	x8, #4124672
	ldr	x20, [x8, #4000]  // sel tileFor:
	adrp	x8, #4120576
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #48]
	adrp	x8, #4124672
	ldr	x22, [x8, #4024]  // sel jiggle:on:
L34290:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	L342ac
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L342ac:
	ldr	x8, [sp, #88]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldrb	w8, [x19, x23]
	cbz	w8, L34320
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cmp	x26, x19
	b.eq	L3430c
	mov	x0, x19
	ldr	x1, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
L3430c:
	mov	x0, x19
	ldr	x1, [sp, #56]
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L3432c
L34320:
	mov	x0, x21
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
L3432c:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldrb	w8, [x19, x23]
	cbz	w8, L34370
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1944]
	ldr	x2, [x19, x8]
	mov	x0, x27
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	eor	w3, w0, #0x1
	b	L34374
L34370:
	mov	w3, #0
L34374:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L34290
	add	x2, sp, #80
	add	x3, sp, #208
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L34240
L343c0:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1944]
	ldr	x2, [x19, x8]
	cbz	x2, L34410
	adrp	x8, #4124672
	ldr	x1, [x8, #4000]  // sel tileFor:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L34410:
	add	x0, sp, #152
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L34430:
	ldur	x8, [x29, #-112]
	adrp	x9, #3768320
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3446c
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	add	sp, sp, #464
	ret
L3446c:
	bl	imp___stack_chk_fail

// @function 3472c CLDTileGrid -shapeTiles:rows: v32@0:8@16@24
CLDTileGrid_shapeTiles_rows__3472c:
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
	mov	x19, x3
	str	x0, [sp, #248]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3768320
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-200]
	adrp	x8, #2277376
	ldr	d0, [x8, #1600]
	stur	d0, [x29, #-192]
	adr	x8, #2248
	nop
	adrp	x9, #3772416
	add	x9, x9, #1424
	stp	x8, x9, [x29, #-184]
	bl	imp_objc_retain
	mov	x21, x0
	stur	x0, [x29, #-168]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #80]
	stur	x0, [x29, #-160]
	adrp	x19, #4120576
	ldr	x26, [x19, #3520]  // sel count
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #0
	b.le	L35000
	mov	x22, #0
	adrp	x8, #4120576
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #216]
	ldr	x8, [x19, #3520]
	str	x8, [sp]
	adrp	x8, #2277376
	ldr	d0, [x8, #1704]
	str	d0, [sp, #72]
	nop
	ldr	d0, [x8, #2312]
	str	d0, [sp, #64]
	nop
	ldr	d0, [x8, #2032]
	str	d0, [sp, #56]
	nop
	ldr	d0, [x8, #2320]
	str	d0, [sp, #48]
	str	x21, [sp, #24]
L34828:
	mov	x0, x21
	ldr	x1, [sp, #216]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L34fd8
	mov	x28, #0
	adrp	x8, #4124672
	ldr	x9, [x8, #4000]  // sel tileFor:
	nop
	ldr	x8, [x8, #456]
	stp	x8, x9, [sp, #192]
	adrp	x8, #4124672
	ldr	x8, [x8, #4008]  // sel CGRectValue
	str	x8, [sp, #184]
	adrp	x8, #4120576
	ldr	x9, [x8, #2720]  // sel shared
	adrp	x8, #4124672
	ldr	x8, [x8, #4032]  // sel design
	stp	x8, x9, [sp, #232]
	adrp	x8, #4120576
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	stp	x8, x22, [sp, #32]
	sub	x9, x22, #1
	add	x8, x22, #1
	stp	x9, x8, [sp, #8]
	adrp	x8, #4120576
	ldr	x27, [x8, #2984]  // sel layer
	adrp	x8, #4124672
	ldr	x8, [x8, #4040]  // sel mask
	stur	x8, [x29, #-240]
	adrp	x8, #4120576
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #168]
	adrp	x8, #4120576
	ldr	x9, [x8, #3120]  // sel setFrame:
	adrp	x8, #4124672
	ldr	x8, [x8, #160]  // sel frame
	stp	x8, x9, [sp, #152]
	adrp	x8, #4124672
	ldr	x9, [x8, #2232]  // sel bezierPath
	nop
	ldr	x8, [x8, #2240]
	stp	x8, x9, [sp, #136]
	adrp	x8, #4124672
	ldr	x9, [x8, #2280]  // sel addLineToPoint:
	adrp	x8, #4128768
	ldr	x8, [x8, #80]  // sel addArcWithCenter:radius:startAngle:endAngle:clockwise:
	stp	x8, x9, [sp, #120]
	adrp	x8, #4128768
	ldr	x9, [x8, #88]  // sel closePath
	adrp	x8, #4124672
	ldr	x8, [x8, #4048]  // sel CGPath
	stp	x8, x9, [sp, #104]
	adrp	x8, #4124672
	ldr	x9, [x8, #4056]  // sel setPath:
	nop
	ldr	x8, [x8, #4064]
	stp	x8, x9, [sp, #88]
	str	x24, [sp, #208]
	stur	x27, [x29, #-232]
L34934:
	mov	x0, x24
	ldr	x1, [sp, #216]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x20, [sp, #248]
	mov	x0, x20
	ldr	x1, [sp, #200]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #192]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	stur	d0, [x29, #-224]
	str	d1, [sp, #224]
	stp	d2, d3, [x29, #-216]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x25, #4145152
	ldr	x0, [x25, #2640]
	ldr	x27, [sp, #240]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x19, [sp, #232]
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	fmov	d8, #7.00000000
	fmov	d10, #24.00000000
	fcsel	d14, d10, d8, eq
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2640]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	fcsel	d13, d10, d8, eq
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2640]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	fcsel	d9, d10, d8, eq
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2640]
	mov	x1, x27
	ldur	x27, [x29, #-232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	fcsel	d11, d10, d8, eq
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1932]
	ldrb	w8, [x20, x8]
	fmov	d15, #22.00000000
	mov	v8.16b, v15.16b
	mov	v12.16b, v15.16b
	mov	v10.16b, v15.16b
	cbnz	w8, L34c88
	adrp	x8, #4149248
	ldrsw	x8, [x8, #1944]
	ldr	x9, [sp, #248]
	ldr	x2, [x9, x8]
	mov	x0, x23
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	fmov	d15, #22.00000000
	mov	v8.16b, v15.16b
	mov	v12.16b, v15.16b
	mov	v10.16b, v15.16b
	tbnz	w0, #0, L34c88
	sub	x24, x24, #1
	ldr	x22, [sp, #40]
	orr	x8, x28, x22
	cbnz	x8, L34b34
	adrp	x8, #4145152
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fmov	d1, #26.00000000
	fcsel	d14, d0, d1, eq
	mov	x0, x22
	ldr	x22, [sp, #40]
	bl	imp_objc_release
L34b34:
	cmp	x28, x24
	b.ne	L34c50
	cbz	x22, L34b74
	ldur	x8, [x29, #-184]
	sub	x0, x29, #200
	ldr	x1, [sp, #8]
	blr	x8
	mov	v8.16b, v0.16b
	ldp	d0, d2, [x29, #-224]
	ldr	d1, [sp, #224]
	ldur	d3, [x29, #-208]
	bl	imp_CGRectGetMaxX
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
	fcmp	d8, d0
	b.pl	L34bb8
L34b74:
	adrp	x8, #4145152
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fmov	d1, #26.00000000
	fcsel	d13, d0, d1, eq
	mov	x0, x22
	ldr	x22, [sp, #40]
	bl	imp_objc_release
L34bb8:
	ldr	x24, [sp, #24]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x22, x8
	b.eq	L34c08
	ldur	x8, [x29, #-184]
	sub	x0, x29, #200
	ldr	x1, [sp, #16]
	blr	x8
	mov	v8.16b, v0.16b
	ldp	d0, d2, [x29, #-224]
	ldr	d1, [sp, #224]
	ldur	d3, [x29, #-208]
	bl	imp_CGRectGetMaxX
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
	fcmp	d8, d0
	b.pl	L34c5c
L34c08:
	adrp	x8, #4145152
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fmov	d1, #26.00000000
	fcsel	d12, d0, d1, eq
	mov	x0, x22
	ldr	x22, [sp, #40]
	bl	imp_objc_release
	b	L34c60
L34c50:
	mov	v12.16b, v9.16b
	ldr	x24, [sp, #24]
	b	L34c60
L34c5c:
	mov	v12.16b, v9.16b
L34c60:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x22, x8
	b.ne	L34c7c
	cbz	x28, L34f8c
L34c7c:
	mov	v8.16b, v11.16b
L34c80:
	mov	v10.16b, v13.16b
	mov	v15.16b, v14.16b
L34c88:
	mov	x25, x26
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldur	x1, [x29, #-240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x24, #4145152
	ldr	x0, [x24, #3376]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	stur	d12, [x29, #-224]
	tbz	w0, #0, L34d1c
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldur	x1, [x29, #-240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	ldur	x27, [x29, #-232]
	bl	imp_objc_release
	b	L34d34
L34d1c:
	ldr	x0, [x24, #3376]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L34d34:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x24
	ldr	x1, [sp, #160]
	ldp	d2, d3, [x29, #-216]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v9.16b, v3.16b
	fcmp	d2, d3
	fcsel	d0, d2, d3, mi
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fcmp	d0, d15
	fcsel	d12, d15, d0, gt
	stur	d12, [x29, #-216]
	fcmp	d0, d10
	fcsel	d10, d10, d0, gt
	ldur	d1, [x29, #-224]
	fcmp	d0, d1
	fcsel	d15, d1, d0, gt
	fcmp	d0, d8
	fcsel	d8, d8, d0, gt
	adrp	x8, #4145152
	ldr	x0, [x8, #3200]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fadd	d0, d13, d12
	stur	d0, [x29, #-208]
	ldr	x1, [sp, #136]
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	fadd	d11, d13, d11
	fsub	d12, d11, d10
	mov	x0, x26
	ldr	x19, [sp, #128]
	mov	x1, x19
	mov	v0.16b, v12.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	fadd	d1, d14, d10
	fmov	d4, xzr
	mov	x0, x26
	ldr	x20, [sp, #120]
	mov	x1, x20
	mov	v0.16b, v12.16b
	mov	v2.16b, v10.16b
	ldr	d3, [sp, #72]
	mov	w2, #1
	bl	imp_objc_msgSend
	fadd	d9, d14, d9
	fsub	d10, d9, d15
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	fsub	d0, d11, d15
	fmov	d3, xzr
	mov	x0, x26
	mov	x1, x20
	mov	v1.16b, v10.16b
	mov	v2.16b, v15.16b
	ldr	d11, [sp, #64]
	mov	v4.16b, v11.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	fadd	d10, d13, d8
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	fsub	d1, d9, d8
	mov	x0, x26
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	ldr	d9, [sp, #56]
	mov	v4.16b, v9.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	ldur	d10, [x29, #-216]
	fadd	d8, d14, d10
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v13.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x20
	ldur	d0, [x29, #-208]
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	ldr	d4, [sp, #48]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #88]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x28, x28, #1
	ldr	x24, [sp, #208]
	mov	x0, x24
	mov	x26, x25
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x28, x0
	b.lo	L34934
	b	L34fd0
L34f8c:
	adrp	x8, #4145152
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fmov	d1, #26.00000000
	fcsel	d8, d0, d1, eq
	mov	x0, x22
	bl	imp_objc_release
	b	L34c80
L34fd0:
	ldp	x23, x21, [sp, #16]
	b	L34fdc
L34fd8:
	add	x23, x22, #1
L34fdc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	ldr	x26, [sp]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x23
	cmp	x23, x0
	b.lt	L34828
L35000:
	sub	x0, x29, #200
	bl	imp_objc_release
	ldur	x0, [x29, #-160]
	bl	imp_objc_release
	ldur	x0, [x29, #-168]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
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

// @function 35134 CLDTileGrid -jiggle:on: v28@0:8@16B24
CLDTileGrid_jiggle_on__35134:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x3
	mov	x0, x2
	adrp	x8, #3764224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4116480
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	tbz	w22, #0, L35378
	adrp	x8, #4120576
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #3874816  // str "cld.jiggle"
	add	x2, x2, #2784
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x22, L35398
	adrp	x8, #4141056
	ldr	x0, [x8, #3384]
	adrp	x8, #4120576
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3874816  // str "transform.rotation.z"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #4141056
	ldr	x0, [x25, #2576]
	adrp	x8, #4116480
	ldr	x23, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #2273280
	ldr	d8, [x8, #2328]
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp]
	ldr	x0, [x25, #2576]
	adrp	x8, #2273280
	ldr	d0, [x8, #2336]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #8]
	ldr	x0, [x25, #2576]
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]
	adrp	x8, #4141056
	ldr	x0, [x8, #2592]
	adrp	x8, #4116480
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4124672
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	w0, #60
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	adrp	x8, #2273280
	ldr	d9, [x8, #2344]
	fdiv	d0, d0, d9
	nop
	ldr	d1, [x8, #2352]
	fadd	d0, d0, d1
	adrp	x8, #4124672
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4124672
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x21
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	mov	w0, #100
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d9
	fadd	d0, d8, d0
	adrp	x8, #4120576
	ldr	x1, [x8, #2040]  // sel setBeginTime:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4124672
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3874816  // str "cld.jiggle"
	add	x3, x3, #2784
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L35390
L35378:
	adrp	x8, #4120576
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #3874816  // str "cld.jiggle"
	add	x2, x2, #2784
	mov	x0, x21
	bl	imp_objc_msgSend
L35390:
	mov	x0, x21
	bl	imp_objc_release
L35398:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3764224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L353d8
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #128
	ret
L353d8:
	bl	imp___stack_chk_fail

// @function 353dc CLDTileGrid -setEditing:animated: v24@0:8B16B20
CLDTileGrid_setEditing_animated__353dc:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	sub	sp, sp, #576
	adrp	x8, #3764224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1932]
	ldrb	w9, [x0, x8]
	cmp	w9, w2
	b.eq	L357b0
	mov	x19, x2
	mov	x20, x0
	str	w3, [sp]
	add	x22, sp, #160
	strb	w2, [x0, x8]
	adrp	x8, #4177920
	strb	w2, [x8, #3480]
	cmp	w2, #0
	adrp	x8, #2273280
	ldr	d0, [x8, #1576]
	nop
	ldr	d1, [x8, #1888]
	fcsel	d0, d1, d0, ne
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1936]
	ldr	x0, [x0, x8]
	adrp	x8, #4120576
	ldr	x1, [x8, #3888]  // sel setMinimumPressDuration:
	bl	imp_objc_msgSend
	str	w19, [sp, #4]
	cbz	w19, L354b4
	adrp	x8, #4141056
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #4120576
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4120576
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L354b4:
	movi	v0.16b, #0
	stp	q0, q0, [x22, #96]
	stp	q0, q0, [x22, #64]
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1916]
	str	x20, [sp, #16]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #224
	add	x3, sp, #424
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L355c8
	mov	x24, x0
	ldr	x8, [sp, #240]
	ldr	x21, [x8]
	adrp	x19, #4141056
L35508:
	mov	x20, #0
	adrp	x8, #4120576
	ldr	x25, [x8, #4000]  // sel tileFor:
	adrp	x8, #4116480
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #4120576
	ldr	x28, [x8, #2744]  // sel setEnabled:
L3552c:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L35544
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L35544:
	ldr	x8, [sp, #232]
	ldr	x2, [x8, x20, lsl #3]
	ldr	x0, [sp, #16]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #3056]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L35594
	mov	x0, x22
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
L35594:
	mov	x0, x22
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x24
	b.lo	L3552c
	add	x2, sp, #224
	add	x3, sp, #424
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L35508
L355c8:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4120576
	ldr	x1, [x8, #3976]  // sel place:
	ldr	x19, [sp, #16]
	mov	x0, x19
	ldr	w2, [sp]
	bl	imp_objc_msgSend
	add	x8, sp, #160
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8]
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1924]
	ldr	x0, [x19, x8]
	adrp	x8, #4124672
	ldr	x1, [x8, #32]  // sel allValues
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #160
	add	x3, sp, #296
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	w20, [sp, #4]
	cbz	x0, L35750
	mov	x23, x0
	ldr	x8, [sp, #176]
	ldr	x27, [x8]
	adrp	x8, #2273280
	ldr	d8, [x8, #1792]
	nop
	adr	x28, #424
	nop
	adrp	x21, #3764224
	add	x21, x21, #2368
	ldr	d12, [x8, #1600]
	nop
	ldr	d9, [x8, #1880]
	nop
	ldr	d10, [x8, #1624]
	fmov	d11, #0.50000000
L35678:
	mov	x19, #0
	adrp	x8, #4116480
	ldr	x24, [x8, #3712]  // sel setTransform:
	nop
	ldr	x25, [x8, #3728]
L3568c:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L356a4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L356a4:
	cbz	w20, L35724
	ldr	x8, [sp, #168]
	ldr	x26, [x8, x19, lsl #3]
	add	x8, sp, #112
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_CGAffineTransformMakeScale
	ldp	q0, q1, [sp, #112]
	stp	q0, q1, [sp, #64]
	ldr	q0, [sp, #144]
	str	q0, [sp, #96]
	add	x2, sp, #64
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4141056
	ldr	x0, [x8, #2744]
	adrp	x8, #3764224
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	str	d12, [sp, #32]
	stp	x28, x21, [sp, #40]
	str	x26, [sp, #56]
	fmov	d1, xzr
	add	x3, sp, #24
	mov	x1, x25
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
L35724:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L3568c
	add	x2, sp, #160
	add	x3, sp, #296
	mov	x0, x22
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L35678
L35750:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4124672
	ldr	x21, [x8, #40]  // sel onEditing
	ldr	x19, [sp, #16]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L357b0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x1, x20
	mov	x20, x0
	ldr	x8, [x0, #16]
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
L357b0:
	ldur	x8, [x29, #-152]
	adrp	x9, #3764224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L357f4
	add	sp, sp, #576
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	ret
L357f4:
	bl	imp___stack_chk_fail

// @function 3583c CLDTileGrid -backgroundTap: v24@0:8@16
CLDTileGrid_backgroundTap__3583c:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x0
	adrp	x8, #3764224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1932]
	ldrb	w8, [x20, x8]
	cbz	w8, L359c8
	adrp	x8, #4120576
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1916]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L3599c
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x8, #4120576
	adrp	x9, #4120576
L358fc:
	mov	x28, #0
	ldr	x23, [x8, #4000]
	ldr	x24, [x9, #160]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L35910:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L35928
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L35928:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	bl	imp_CGRectContainsPoint
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L359c0
	add	x28, x28, #1
	cmp	x22, x28
	b.ne	L35910
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	adrp	x9, #4120576
	cbnz	x0, L358fc
L3599c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4120576
	ldr	x1, [x8, #3128]  // sel setEditing:animated:
	mov	x0, x20
	mov	w2, #0
	mov	w3, #1
	bl	imp_objc_msgSend
	b	L359c8
L359c0:
	mov	x0, x21
	bl	imp_objc_release
L359c8:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3764224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L35a0c
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L35a0c:
	bl	imp___stack_chk_fail

// @function 35a10 CLDTileGrid -sizeTapped: v24@0:8@16
CLDTileGrid_sizeTapped__35a10:
	sub	sp, sp, #144
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #4120576
	ldr	x1, [x8, #1864]  // sel accessibilityIdentifier
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L35c9c
	adrp	x8, #4120576
	ldr	x1, [x8, #3928]  // sel sizeOfKey:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	add	x8, x0, #1
	mov	x9, #6148914691236517205
	movk	x9, #21846
	smulh	x9, x8, x9
	add	x9, x9, x9, lsr #63
	add	x9, x9, x9, lsl #1
	sub	x2, x8, x9
	adrp	x8, #4141056
	ldr	x0, [x8, #2576]
	adrp	x8, #4120576
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4145152
	ldrsw	x22, [x8, #1928]
	ldr	x0, [x20, x22]
	adrp	x8, #4120576
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x0, [x8, #2568]
	adrp	x8, #4116480
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, x22]
	adrp	x8, #4116480
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3874816  // str "menu.sizes"
	add	x3, x3, #2528
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x0, [x8, #2720]
	adrp	x8, #4116480
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4145152
	ldrsw	x22, [x8, #1920]
	ldr	x0, [x20, x22]
	adrp	x8, #4120576
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4120576
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #4120576
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, x22]
	adrp	x8, #4120576
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	ldr	x1, [x8, #4000]  // sel tileFor:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #4141056
	ldr	x23, [x8, #2744]
	adrp	x8, #3764224
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2273280
	ldr	d0, [x8, #1600]
	adr	x8, #152
	nop
	adrp	x9, #3764224
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x22, [sp, #40]
	adrp	x8, #4120576
	ldr	x24, [x8, #1216]  // sel animateWithDuration:animations:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	fmov	d0, #0.25000000
	add	x2, sp, #8
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	ldr	x1, [x8, #3976]  // sel place:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L35c9c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	add	sp, sp, #144
	ret

// @function 35cd8 CLDTileGrid -keyAt: @32@0:8{CGPoint=dd}16
CLDTileGrid_keyAt__35cd8:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x20, x0
	adrp	x8, #3764224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1916]
	ldr	x0, [x0, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L35e0c
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x8, #4120576
	adrp	x9, #4120576
L35d68:
	mov	x28, #0
	ldr	x22, [x8, #4000]
	ldr	x23, [x9, #160]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L35d7c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L35d94
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L35d94:
	ldr	x8, [sp, #24]
	ldr	x24, [x8, x28, lsl #3]
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v4.16b, v9.16b
	mov	v5.16b, v8.16b
	bl	imp_CGRectContainsPoint
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L35e14
	add	x28, x28, #1
	cmp	x21, x28
	b.ne	L35d7c
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	adrp	x9, #4120576
	cbnz	x0, L35d68
L35e0c:
	mov	x20, #0
	b	L35e20
L35e14:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
L35e20:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3764224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L35e68
	mov	x0, x20
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L35e68:
	bl	imp___stack_chk_fail

// @function 35e6c CLDTileGrid -pressed: v24@0:8@16
CLDTileGrid_pressed__35e6c:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	sub	sp, sp, #480
	mov	x26, x0
	adrp	x8, #3764224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #4120576
	ldr	x21, [x8, #1368]  // sel locationInView:
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x8, #4120576
	ldr	x22, [x8, #1408]  // sel superview
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x26, [sp, #80]
	cbz	x0, L35f5c
	adrp	x8, #4116480
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x25, [x8, #2936]
	adrp	x19, #4141056
L35f10:
	ldr	x0, [x19, #2824]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbnz	w0, L35f58
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x26
	cbnz	x26, L35f10
L35f58:
	ldr	x26, [sp, #80]
L35f5c:
	adrp	x8, #4120576
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x27
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L36294
	cmp	x0, #1
	b.ne	L36494
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1932]
	ldrb	w8, [x26, x8]
	cbnz	w8, L35fa4
	adrp	x8, #4120576
	ldr	x1, [x8, #3128]  // sel setEditing:animated:
	mov	x0, x26
	mov	w2, #1
	mov	w3, #1
	bl	imp_objc_msgSend
L35fa4:
	adrp	x8, #4124672
	ldr	x1, [x8, #48]  // sel keyAt:
	mov	x0, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L36940
	adrp	x8, #4145152
	ldrsw	x8, [x8, #1944]
	ldr	x23, [x26, x8]
	str	x0, [x26, x8]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4120576
	ldr	x1, [x8, #4000]  // sel tileFor:
	mov	x0, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1948]
	mov	x21, x26
	add	x19, x26, x8
	adrp	x8, #4120576
	ldr	x23, [x8, #56]  // sel center
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d9, d0, d9
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d1, d8
	stp	d9, d0, [x19]
	adrp	x8, #4112384
	ldr	x24, [x8, #2984]  // sel layer
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #3870720  // str "cld.jiggle"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x23, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x26
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	ldr	x1, [x8, #64]  // sel setScrollEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4136960
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #4116480
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4136960
	ldr	x26, [x8, #2744]
	adrp	x8, #3760128
	ldr	x8, [x8, #768]
	str	x8, [sp, #288]
	adrp	x8, #2269184
	ldr	d0, [x8, #1600]
	adr	x8, #2212
	nop
	adrp	x9, #3760128
	add	x9, x9, #2368
	str	d0, [sp, #296]
	stp	x8, x9, [sp, #304]
	str	x25, [sp, #320]
	adrp	x8, #4116480
	mov	x19, x27
	ldr	x27, [x8, #1216]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2269184
	ldr	d0, [x8, #1792]
	add	x2, sp, #288
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4136960
	ldr	x0, [x8, #2696]
	adrp	x8, #4112384
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x27
	mov	x27, x19
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #2269184
	ldr	s0, [x8, #2420]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #8.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x1, [x8, #4016]  // sel sizeButtonFor:
	mov	x0, x21
	mov	x2, x22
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
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	mov	x0, x25
	b	L366d4
L36294:
	adrp	x8, #4141056
	ldrsw	x25, [x8, #1944]
	ldr	x2, [x26, x25]
	cbz	x2, L36944
	str	x21, [sp, #24]
	str	x27, [sp, #48]
	add	x19, sp, #224
	adrp	x8, #4116480
	ldr	x1, [x8, #4000]  // sel tileFor:
	ldr	x0, [sp, #80]
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1948]
	ldr	x9, [sp, #80]
	add	x8, x9, x8
	ldp	d0, d1, [x8]
	str	x8, [sp, #8]
	fadd	d0, d9, d0
	fadd	d1, d8, d1
	adrp	x8, #4116480
	ldr	x22, [x8, #200]  // sel setCenter:
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x8, [sp, #80]
	ldr	x2, [x8, x25]
	adrp	x8, #4116480
	ldr	x1, [x8, #4016]  // sel sizeButtonFor:
	ldr	x0, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4116480
	ldr	x24, [x8, #160]  // sel frame
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #-9.00000000
	fadd	d10, d0, d1
	str	x21, [sp, #40]
	mov	x0, x21
	str	x24, [sp, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fmov	d1, #7.00000000
	fadd	d1, d0, d1
	str	x23, [sp, #32]
	mov	x0, x23
	str	x22, [sp]
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [x19, #32]
	stp	q0, q0, [x19]
	ldr	x19, [sp, #80]
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1916]
	str	x8, [sp, #16]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #224
	add	x3, sp, #328
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L36484
	ldr	x8, [sp, #240]
	ldr	x26, [x8]
	adrp	x8, #4112384
L363d0:
	mov	x21, #0
	ldr	x24, [x8, #3512]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L363e0:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L363f8
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L363f8:
	ldr	x8, [sp, #232]
	ldr	x22, [x8, x21, lsl #3]
	ldr	x2, [x19, x25]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L36458
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	v4.16b, v9.16b
	mov	v5.16b, v8.16b
	bl	imp_CGRectContainsPoint
	mov	x23, x0
	mov	x0, x19
	ldr	x19, [sp, #80]
	bl	imp_objc_release
	tbnz	w23, #0, L366e0
L36458:
	add	x21, x21, #1
	cmp	x27, x21
	b.ne	L363e0
	add	x2, sp, #224
	add	x3, sp, #328
	mov	x0, x28
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4112384
	cbnz	x0, L363d0
L36484:
	mov	x0, x28
	bl	imp_objc_release
	mov	x26, #0
	b	L367c4
L36494:
	adrp	x8, #4141056
	ldrsw	x21, [x8, #1944]
	ldr	x24, [x26, x21]
	cbz	x24, L36944
	adrp	x8, #4116480
	ldr	x19, [x8, #4000]  // sel tileFor:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x26
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x26, x21]
	str	xzr, [x26, x21]
	bl	imp_objc_release
	adrp	x8, #4120576
	ldr	x1, [x8, #64]  // sel setScrollEnabled:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4136960
	ldr	x0, [x8, #2568]
	adrp	x8, #4112384
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1916]
	ldr	x0, [x26, x8]
	adrp	x8, #4112384
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3870720  // str "menu.order"
	add	x3, x3, #2496
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	xzr, [sp, #216]
	adrp	x8, #4112384
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	adrp	x8, #4116480
	ldr	x1, [x8, #3968]  // sel framesForWidth:height:
	add	x2, sp, #216
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4116480
	ldr	x1, [x8, #4008]  // sel CGRectValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x1, [x8, #4016]  // sel sizeButtonFor:
	mov	x0, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4136960
	ldr	x24, [x8, #2744]
	adrp	x21, #3760128
	ldr	x21, [x21, #768]
	str	x21, [sp, #136]
	adrp	x8, #2269184
	ldr	d12, [x8, #1600]
	str	d12, [sp, #144]
	adr	x8, #1012
	nop
	adrp	x9, #3764224
	add	x9, x9, #1472
	stp	x8, x9, [sp, #152]
	mov	x0, x23
	bl	imp_objc_retain
	stp	d8, d9, [sp, #184]
	stp	d10, d11, [sp, #200]
	stp	x0, x19, [sp, #168]
	str	x21, [sp, #88]
	str	d12, [sp, #96]
	adr	x8, #1164
	nop
	adrp	x9, #3764224
	add	x9, x9, #1520
	stp	x8, x9, [sp, #104]
	stp	x0, x26, [sp, #120]
	adrp	x8, #4112384
	ldr	x21, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2269184
	ldr	d0, [x8, #1664]
	nop
	ldr	d3, [x8, #1880]
	fmov	d2, #0.75000000
	fmov	d1, xzr
	add	x3, sp, #136
	add	x4, sp, #88
	mov	x0, x24
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
L366d4:
	bl	imp_objc_release
	mov	x0, x22
	b	L36940
L366e0:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x26, L367c4
	ldr	x28, [sp, #16]
	ldr	x0, [x19, x28]
	ldr	x2, [x19, x25]
	adrp	x8, #4116480
	mov	x21, x19
	ldr	x19, [x8, #3840]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x0, [x21, x28]
	mov	x1, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	cmp	x24, x0
	mov	x8, #9223372036854775807
	ccmp	x24, x8, #4, ne
	ccmp	x0, x8, #4, ne
	ldp	x23, x27, [sp, #40]
	ldr	x19, [sp, #32]
	b.eq	L367cc
	mov	x22, x0
	ldr	x0, [x21, x28]
	adrp	x8, #4116480
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x0, [x21, x28]
	ldr	x2, [x21, x25]
	adrp	x8, #4120576
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	mov	x3, x22
	bl	imp_objc_msgSend
	adrp	x8, #4136960
	ldr	x0, [x8, #2720]
	adrp	x8, #4112384
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x19
	mov	x19, x0
	adrp	x8, #4112384
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x19, x22
	bl	imp_objc_release
	adrp	x8, #4116480
	ldr	x1, [x8, #3976]  // sel place:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L367cc
L367c4:
	ldp	x23, x27, [sp, #40]
	ldr	x19, [sp, #32]
L367cc:
	cbz	x20, L3692c
	mov	x0, x27
	ldr	x1, [sp, #24]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	adrp	x8, #4116480
	ldr	x1, [x8, #232]  // sel contentOffset
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	adrp	x8, #4112384
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2269184
	ldr	d0, [x8, #2360]
	fadd	d0, d8, d0
	fcmp	d9, d0
	b.pl	L3682c
	mov	x22, x19
	fmov	d10, #-10.00000000
	b	L3684c
L3682c:
	fadd	d0, d8, d3
	adrp	x8, #2269184
	ldr	d1, [x8, #2368]
	fadd	d0, d0, d1
	fcmp	d9, d0
	b.le	L3692c
	mov	x22, x19
	fmov	d10, #10.00000000
L3684c:
	adrp	x8, #4116480
	ldr	x1, [x8, #168]  // sel contentSize
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d9, d9, d3
	adrp	x8, #4116480
	ldr	x19, [x8, #3360]  // sel adjustedContentInset
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fadd	d0, d9, d2
	fmov	d11, xzr
	fmaxnm	d9, d0, d11
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fneg	d0, d0
	fadd	d1, d8, d10
	fcmp	d1, d0
	fcsel	d0, d1, d0, gt
	fcmp	d9, d0
	fcsel	d9, d9, d0, mi
	fcmp	d9, d8
	mov	x19, x22
	b.eq	L3692c
	adrp	x8, #4116480
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	fmov	d0, xzr
	mov	x0, x20
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #4120576
	mov	x21, x19
	ldr	x19, [x8, #56]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x23
	mov	x1, x19
	mov	x19, x21
	bl	imp_objc_msgSend
	fsub	d0, d9, d8
	fadd	d1, d0, d1
	mov	x0, x23
	ldr	x1, [sp]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x8, [sp, #8]
	ldr	d0, [x8, #8]
	fadd	d0, d0, d11
	str	d0, [x8, #8]
L3692c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
L36940:
	bl	imp_objc_release
L36944:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-152]
	adrp	x9, #3760128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L36998
	add	sp, sp, #480
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	ret
L36998:
	bl	imp___stack_chk_fail

// @function 36b80 CLDTileGrid -.cxx_destruct v16@0:8
CLDTileGrid__cxx_destruct_36b80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1956]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1952]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1936]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1944]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1928]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1924]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1920]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4141056
	ldrsw	x8, [x8, #1916]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
