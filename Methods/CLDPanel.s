// @function 1eed78 CLDPanel +withTitle: @24@0:8@16
CLDPanel_class_withTitle__1eed78:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x2
	adrp	x8, #2338816
	ldr	x19, [x8, #368]
	adrp	x8, #2310144
	ldr	x20, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #416]  // sel build:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1eede0 CLDPanel -build: v24@0:8@16
CLDPanel_build__1eede0:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #16]
	adrp	x8, #2334720
	ldr	x0, [x8, #2640]
	adrp	x8, #2310144
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2334720
	ldr	x0, [x8, #3368]
	adrp	x8, #2314240
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #560]  // sel traitCollection
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x19, #2334720
	ldr	x0, [x19, #2696]
	adrp	x8, #2314240
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	cmp	x24, #1
	b.ne	L1eeed4
	nop
	ldr	d0, #466176
	nop
	ldr	d1, #467352
	nop
	ldr	d2, #467832
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w20, #0
	mov	w23, #1
	b	L1eef00
L1eeed4:
	nop
	ldr	d0, #466216
	nop
	ldr	d1, #466288
	adrp	x8, #1142784
	ldr	d2, [x8, #3224]
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w23, #0
	mov	w20, #1
L1eef00:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x0, x21, #96
	mov	x1, x22
	bl	imp_objc_storeStrong
	cbz	w23, L1eef20
	mov	x0, x22
	bl	imp_objc_release
L1eef20:
	cbz	w20, L1eef2c
	mov	x0, x22
	bl	imp_objc_release
L1eef2c:
	ldr	x23, [x21, #96]
	adrp	x8, #2310144
	ldr	x22, [x8, #3064]  // sel textPrimary
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	nop
	ldr	d0, #465988
	mov	x0, x23
	mov	x1, x24
	bl	sub_1eeb3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #104]
	str	x0, [x21, #104]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2338816
	ldr	x0, [x8, #832]
	adrp	x8, #2310144
	ldr	x23, [x8, #3184]  // sel new
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #16]
	str	x0, [x21, #16]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x20, #2334720
	ldr	x0, [x20, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #24]
	str	x0, [x21, #24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2696]
	adrp	x8, #2314240
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #464540
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x21, #24]
	adrp	x8, #2310144
	str	x25, [sp, #24]
	ldr	x25, [x8, #2976]
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [x21, #24]
	adrp	x8, #2330624
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2314240
	ldr	x3, [x8, #448]  // sel close
	adrp	x8, #2310144
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldp	x0, x2, [x21, #16]
	adrp	x8, #2306048
	ldr	x24, [x8, #3032]  // sel addSubview:
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #32]
	str	x0, [x21, #32]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x21, #96]
	ldr	x0, [x21, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x0, [x21, #32]
	adrp	x8, #2306048
	ldr	x26, [x8, #2984]  // sel layer
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2306048
	ldr	x27, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #28.00000000
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #1953792
	ldr	x8, [x8, #840]
	ldr	x28, [x8]
	ldr	x0, [x21, #32]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, #32]
	adrp	x8, #2306048
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, #16]
	ldr	x2, [x21, #32]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #40]
	str	x0, [x21, #40]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	str	x22, [sp, #8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #464040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x21, #40]
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, #40]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #2.00000000
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x0, x2, [x21, #32]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x21, #40]
	adrp	x8, #2306048
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2330624
	ldr	x0, [x8, #2824]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #48]
	str	x0, [x21, #48]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #48]
	adrp	x8, #2314240
	ldr	x1, [x8, #1904]  // sel setAlwaysBounceVertical:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x21, #48]
	adrp	x8, #2310144
	ldr	x1, [x8, #2448]  // sel setKeyboardDismissMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x21, #32]
	ldr	x2, [x21, #48]
	mov	x1, x24
	bl	imp_objc_msgSend
	nop
	ldr	x0, [x20, #3040]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #56]
	str	x0, [x21, #56]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #56]
	adrp	x8, #2310144
	ldr	x19, [x8, #1144]  // sel setAxis:
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, #56]
	adrp	x8, #2310144
	ldr	x25, [x8, #1152]  // sel setSpacing:
	fmov	d0, xzr
	mov	x1, x25
	bl	imp_objc_msgSend
	ldp	x0, x2, [x21, #48]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, #3040]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x21, #72]
	str	x0, [x21, #72]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #72]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, #72]
	fmov	d0, #8.00000000
	mov	x1, x25
	ldr	x23, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2306048
	ldr	x1, [x8, #2944]  // sel length
	ldr	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1ef3f0
	mov	x0, x23
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #424]  // sel label:size:color:
	fmov	d8, #24.00000000
	mov	x0, x21
	mov	x2, x20
	mov	v0.16b, v8.16b
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1953792
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2306048
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x21, #56]
	adrp	x8, #2330624
	ldr	x1, [x8, #432]  // sel padded:top:bottom:
	fmov	d0, #4.00000000
	fmov	d1, #12.00000000
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1ef3f0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	b	imp_objc_release

// @function 1ef420 CLDPanel -label:size:color: @40@0:8@16d24@32
CLDPanel_label_size_color__1ef420:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x3
	mov	v8.16b, v0.16b
	mov	x20, x2
	adrp	x8, #2330624
	ldr	x21, [x8, #2656]
	adrp	x8, #2306048
	ldr	x22, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2306048
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2330624
	ldr	x0, [x8, #2640]
	adrp	x8, #2306048
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1953792
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2306048
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2306048
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 1ef548 CLDPanel -padded:top:bottom: @40@0:8@16d24d32
CLDPanel_padded_top_bottom__1ef548:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x26, x2
	adrp	x8, #1953792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	adrp	x8, #2330624
	ldr	x19, [x8, #2744]
	adrp	x8, #2306048
	ldr	x20, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2306048
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2330624
	ldr	x8, [x8, #2712]
	str	x8, [sp, #8]
	adrp	x8, #2306048
	ldr	x20, [x8, #3344]  // sel leadingAnchor
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #32]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	adrp	x8, #2306048
	ldr	x23, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #8.00000000
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #40]
	adrp	x8, #2306048
	ldr	x20, [x8, #3360]  // sel trailingAnchor
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, #-8.00000000
	mov	x0, x21
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #48]
	adrp	x8, #2306048
	ldr	x21, [x8, #3328]  // sel topAnchor
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #56]
	adrp	x8, #2306048
	ldr	x24, [x8, #3352]  // sel bottomAnchor
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fneg	d0, d8
	mov	x0, x26
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
	adrp	x8, #2330624
	ldr	x0, [x8, #2592]
	adrp	x8, #2306048
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #8]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #1953792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ef854
	mov	x0, x19
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #192
	b	imp_objc_autoreleaseReturnValue
L1ef854:
	bl	imp___stack_chk_fail

// @function 1ef858 CLDPanel -endGroup v16@0:8
CLDPanel_endGroup_1ef858:
	ldr	x8, [x0, #64]
	str	xzr, [x0, #64]
	mov	x0, x8
	b	imp_objc_release

// @function 1ef868 CLDPanel -subtitle: @24@0:8@16
CLDPanel_subtitle__1ef868:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2330624
	ldr	x20, [x8, #440]  // sel endGroup
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x21, [x19, #56]
	adrp	x8, #2330624
	ldr	x0, [x8, #2640]
	adrp	x8, #2306048
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #424]  // sel label:size:color:
	fmov	d0, #14.00000000
	mov	x0, x19
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x1, [x8, #432]  // sel padded:top:bottom:
	fmov	d1, #12.00000000
	fmov	d0, xzr
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1ef980 CLDPanel -text: @24@0:8@16
CLDPanel_text__1ef980:
	adrp	x8, #2326528
	ldr	x1, [x8, #128]  // sel subtitle:
	b	imp_objc_msgSend

// @function 1ef98c CLDPanel -rowIn @16@0:8
CLDPanel_rowIn_1ef98c:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x22, x0
	adrp	x8, #1953792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	ldr	x8, [x0, #64]
	adrp	x9, #2306048
	str	x0, [sp, #48]
	cbz	x8, L1ef9e0
	adrp	x8, #2314240
	ldr	x21, [x8, #2112]  // sel addArrangedSubview:
	b	L1efcc8
L1ef9e0:
	adrp	x8, #2330624
	ldr	x0, [x8, #3040]
	ldr	x20, [x9, #3184]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x22, #64]
	str	x0, [x22, #64]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #64]
	adrp	x8, #2310144
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x22, #64]
	adrp	x8, #2310144
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2330624
	ldr	x0, [x8, #2744]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x22, #64]
	adrp	x8, #2306048
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x22, #64]
	adrp	x8, #2306048
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2330624
	ldr	x8, [x8, #2712]
	str	x8, [sp, #24]
	ldr	x0, [x22, #64]
	adrp	x8, #2306048
	ldr	x21, [x8, #3344]  // sel leadingAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #40]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	adrp	x8, #2306048
	ldr	x21, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #56]
	ldr	x0, [x22, #64]
	adrp	x8, #2306048
	ldr	x22, [x8, #3360]  // sel trailingAnchor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #8]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	mov	x19, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #64]
	ldr	x8, [sp, #48]
	ldr	x0, [x8, #64]
	adrp	x8, #2306048
	ldr	x21, [x8, #3328]  // sel topAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2306048
	ldr	x23, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #4.00000000
	mov	x0, x28
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #72]
	ldr	x8, [sp, #48]
	ldr	x0, [x8, #64]
	adrp	x8, #2306048
	ldr	x25, [x8, #3352]  // sel bottomAnchor
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	fmov	d0, #-8.00000000
	mov	x0, x22
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #80]
	adrp	x8, #2330624
	ldr	x0, [x8, #2592]
	adrp	x8, #2306048
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #56
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	ldr	x22, [sp, #48]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [x22, #56]
	adrp	x8, #2314240
	ldr	x21, [x8, #2112]  // sel addArrangedSubview:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x9, #2306048
L1efcc8:
	adrp	x8, #2334720
	ldr	x0, [x8, #840]
	ldr	x1, [x9, #3184]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x2, [x22, #104]
	adrp	x8, #2330624
	ldr	x1, [x8, #448]  // sel setFill:
	bl	imp_objc_msgSend
	ldr	x0, [x22, #64]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x22, #64]
	adrp	x8, #2314240
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x19, #2306048
	ldr	x27, [x19, #3520]  // sel count
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1efdd8
	mov	x22, #0
	adrp	x8, #2306048
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2330624
	ldr	x24, [x8, #456]  // sel setTop:
	nop
	ldr	x25, [x8, #464]
	adrp	x8, #2314240
	ldr	x26, [x8, #848]  // sel setNeedsLayout
	fmov	d8, #4.00000000
	fmov	d9, #16.00000000
	ldr	x28, [x19, #3520]
L1efd5c:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x22, #0
	fcsel	d0, d9, d8, eq
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x22, x22, #1
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x22, x0
	fcsel	d0, d9, d8, eq
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x27, x28
	cmp	x22, x0
	b.lo	L1efd5c
L1efdd8:
	adrp	x8, #2330624
	ldr	x3, [x8, #472]  // sel rowTapped:
	adrp	x8, #2310144
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	ldr	x2, [sp, #48]
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	adrp	x9, #1953792
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1efe40
	mov	x0, x20
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	b	imp_objc_autoreleaseReturnValue
L1efe40:
	bl	imp___stack_chk_fail

// @function 1efe44 CLDPanel -rowTapped: v24@0:8@16
CLDPanel_rowTapped__1efe44:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2330624
	ldr	x20, [x8, #2720]
	adrp	x8, #2306048
	ldr	x22, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x1, [x8, #64]  // sel tap
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #480]  // sel stay
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w21, L1efef0
	cbz	x20, L1eff04
	ldr	x8, [x20, #16]
	mov	x0, x20
	blr	x8
	b	L1eff04
L1efef0:
	adrp	x8, #2314240
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L1eff04:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1eff1c CLDPanel -fillRow:lead:title:detail:color: v56@0:8@16@24@32@40@48
CLDPanel_fillRow_lead_title_detail_color__1eff1c:
	sub	sp, sp, #448
	stp	d9, d8, [sp, #336]
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x20, x6
	mov	x21, x4
	mov	x28, x3
	mov	x23, x2
	mov	x19, x0
	adrp	x8, #1953792
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x5
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2330624
	ldr	x22, [x8, #2640]
	adrp	x8, #2306048
	ldr	x24, [x8, #2720]  // sel shared
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #152]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #192]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2330624
	ldr	x20, [x8, #424]  // sel label:size:color:
	fmov	d0, #16.00000000
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x25, #2326528
	adrp	x27, #2301952
	stp	x22, x26, [sp, #200]
	str	x24, [sp, #176]
	cbz	x0, L1f00b4
	adrp	x8, #2301952
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #14.00000000
	mov	x0, x19
	mov	x1, x20
	mov	x2, x26
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x19, x0
	cbz	x20, L1f00c8
	stp	x24, x20, [x29, #-128]
	ldr	x0, [x25, #2592]
	ldr	x1, [x27, #2768]
	sub	x2, x29, #128
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x20, [sp, #184]
	mov	x20, x0
	mov	x8, #4634766966517661696
	b	L1f00f4
L1f00b4:
	adrp	x8, #2326528
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x19, x0
	mov	x20, #0
L1f00c8:
	str	x20, [sp, #184]
	stur	x24, [x29, #-136]
	ldr	x0, [x25, #2592]
	ldr	x1, [x27, #2768]
	sub	x2, x29, #136
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x8, #4633078116657397760
L1f00f4:
	fmov	d8, x8
	adrp	x8, #2306048
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2306048
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2306048
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #2.00000000
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2306048
	ldr	x19, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x25
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2301952
	ldr	x19, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x28
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2301952
	ldr	x19, [x8, #3032]  // sel addSubview:
	mov	x0, x23
	mov	x1, x19
	ldr	x24, [sp, #152]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x8, [x8, #2712]
	str	x8, [sp, #120]
	adrp	x8, #2301952
	ldr	x19, [x8, #3368]  // sel heightAnchor
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	adrp	x8, #2310144
	ldr	x1, [x8, #1816]  // sel constraintGreaterThanOrEqualToConstant:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #216]
	adrp	x8, #2301952
	ldr	x20, [x8, #3344]  // sel leadingAnchor
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #136]
	adrp	x8, #2301952
	ldr	x22, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #16.00000000
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	str	x0, [sp, #224]
	adrp	x8, #2301952
	ldr	x26, [x8, #3408]  // sel centerYAnchor
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #112]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #104]
	adrp	x8, #2301952
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	str	x1, [sp, #56]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #232]
	adrp	x8, #2301952
	ldr	x1, [x8, #3400]  // sel widthAnchor
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #2301952
	ldr	x21, [x8, #3376]  // sel constraintEqualToConstant:
	fmov	d8, #24.00000000
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #240]
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #248]
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #48]
	adrp	x8, #2301952
	ldr	x19, [x8, #3360]  // sel trailingAnchor
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #40]
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, #12.00000000
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #256]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #32]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	fmov	d0, #-16.00000000
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #264]
	adrp	x8, #2301952
	ldr	x20, [x8, #3328]  // sel topAnchor
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #8]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #1920]  // sel constraintGreaterThanOrEqualToAnchor:constant:
	fmov	d0, #10.00000000
	mov	x0, x19
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #272]
	adrp	x8, #2301952
	ldr	x20, [x8, #3352]  // sel bottomAnchor
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #1936]  // sel constraintLessThanOrEqualToAnchor:constant:
	fmov	d0, #-10.00000000
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #280]
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #56]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #288]
	adrp	x8, #2326528
	ldr	x0, [x8, #2592]
	adrp	x8, #2301952
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #216
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #120]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1949696
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f06ac
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	ldp	d9, d8, [sp, #336]
	add	sp, sp, #448
	ret
L1f06ac:
	bl	imp___stack_chk_fail

// @function 1f06b0 CLDPanel -option:chosen:stay:tap: @40@0:8@16B24B28@?32
CLDPanel_option_chosen_stay_tap__1f06b0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x23, x4
	mov	x24, x3
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2326528
	ldr	x22, [x8, #2640]
	adrp	x8, #2301952
	ldr	x25, [x8, #2720]  // sel shared
	mov	x0, x5
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #488]  // sel rowIn
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #496]  // sel setTap:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #504]  // sel setStay:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x0, [x8, #2656]
	adrp	x8, #2301952
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x0, [x8, #3112]
	adrp	x8, #1949696
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #2306048
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x25, [x8, #2984]  // sel layer
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	tbz	w24, #0, L1f08f4
	adrp	x8, #2301952
	ldr	x24, [x8, #3096]  // sel accentBright
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #3192]  // sel setText:
	adrp	x2, #2162688  // str "\u2713"
	add	x2, x2, #2240
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_1f0a10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1f09a0
L1f08f4:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
L1f09a0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #512]  // sel fillRow:lead:title:detail:color:
	mov	x0, x19
	mov	x2, x22
	mov	x3, x23
	mov	x4, x21
	mov	x5, #0
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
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
	ret

// @function 1f0aec CLDPanel -glyph:color: @32@0:8@16@24
CLDPanel_glyph_color__1f0aec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x3
	mov	x20, x2
	adrp	x8, #2326528
	ldr	x21, [x8, #2648]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #2326528
	ldr	x22, [x8, #2664]
	adrp	x8, #2068480  // str "circle"
	add	x8, x8, #864
	cmp	x20, #0
	csel	x23, x8, x20, eq
	adrp	x8, #2326528
	ldr	x0, [x8, #2840]
	adrp	x8, #2306048
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #19.00000000
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x8, #2301952
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1f0c0c CLDPanel -item:title:detail:tap: @48@0:8@16@24@32@?40
CLDPanel_item_title_detail_tap__1f0c0c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x4
	mov	x22, x3
	mov	x23, x2
	mov	x19, x0
	adrp	x8, #2326528
	ldr	x25, [x8, #2640]
	adrp	x8, #2301952
	ldr	x26, [x8, #2720]  // sel shared
	mov	x0, x5
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #488]  // sel rowIn
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #496]  // sel setTap:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x26, [x19, #104]
	adrp	x8, #2301952
	ldr	x27, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	nop
	ldr	d0, #457748
	mov	x0, x26
	mov	x1, x25
	bl	sub_1eeb3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #520]  // sel glyph:color:
	mov	x0, x19
	mov	x2, x24
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #512]  // sel fillRow:lead:title:detail:color:
	mov	x0, x19
	mov	x2, x23
	mov	x3, x28
	mov	x4, x22
	mov	x5, x21
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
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

// @function 1f0dd0 CLDPanel -danger:title:detail:tap: @48@0:8@16@24@32@?40
CLDPanel_danger_title_detail_tap__1f0dd0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x19, x0
	adrp	x8, #2326528
	ldr	x24, [x8, #2696]
	adrp	x8, #2306048
	ldr	x25, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	mov	x0, x5
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #1171456
	ldr	d0, [x8, #1088]
	nop
	ldr	d1, [x8, #1096]
	nop
	ldr	d2, [x8, #1104]
	fmov	d3, #1.00000000
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #488]  // sel rowIn
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #496]  // sel setTap:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #520]  // sel glyph:color:
	mov	x0, x19
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #512]  // sel fillRow:lead:title:detail:color:
	mov	x0, x19
	mov	x2, x24
	mov	x3, x25
	mov	x4, x21
	mov	x5, x20
	mov	x6, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 1f0f34 CLDPanel -field:text: @32@0:8@16@24
CLDPanel_field_text__1f0f34:
	sub	sp, sp, #352
	stp	d11, d10, [sp, #224]
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x2
	mov	x27, x0
	adrp	x8, #1949696
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #2326528
	ldr	x21, [x8, #440]  // sel endGroup
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x0, [x8, #2640]
	adrp	x8, #2301952
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2326528
	ldr	x0, [x8, #3088]
	adrp	x8, #2301952
	ldr	x22, [x8, #3184]  // sel new
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2301952
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1945600
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2297856
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d8, #16.00000000
	mov	x0, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2297856
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x0, [x8, #3120]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2039808  // str ""
	add	x8, x8, #2368
	cmp	x20, #0
	csel	x24, x8, x20, eq
	adrp	x8, #1945600
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #2297856
	ldr	x23, [x8, #3240]  // sel textMuted
	mov	x0, x28
	str	x28, [sp, #128]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-136]
	adrp	x8, #2322432
	ldr	x0, [x8, #2584]
	adrp	x8, #2297856
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #136
	sub	x3, x29, #144
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #2240]  // sel initWithString:attributes:
	mov	x0, x19
	mov	x2, x24
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2306048
	ldr	x1, [x8, #2248]  // sel setAttributedPlaceholder:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2297856
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d9, #4.00000000
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d10, #1.00000000
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x23, #2322432
	ldr	x0, [x23, #2744]
	bl	imp_objc_alloc
	adrp	x8, #2297856
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	fmov	d3, #10.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #2256]  // sel setLeftView:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2306048
	ldr	x1, [x8, #2264]  // sel setLeftViewMode:
	mov	x0, x21
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #2306048
	ldr	x1, [x8, #2272]  // sel setClearButtonMode:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2306048
	ldr	x1, [x8, #2280]  // sel setReturnKeyType:
	mov	x0, x21
	mov	w2, #9
	bl	imp_objc_msgSend
	adrp	x8, #2297856
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4633078116657397760
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2297856
	ldr	x20, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2297856
	ldr	x23, [x8, #3032]  // sel addSubview:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2322432
	ldr	x0, [x8, #2696]
	adrp	x8, #2301952
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1167360
	ldr	d0, [x8, #1088]
	nop
	ldr	d1, [x8, #1096]
	nop
	ldr	d2, [x8, #1104]
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #424]  // sel label:size:color:
	fmov	d0, #12.00000000
	mov	x0, x27
	mov	x2, #0
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x27, #80]
	str	x0, [x27, #80]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, #80]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x27, #80]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2322432
	ldr	x8, [x8, #2712]
	str	x8, [sp, #80]
	adrp	x8, #2297856
	ldr	x23, [x8, #3344]  // sel leadingAnchor
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #120]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]
	adrp	x8, #2297856
	ldr	x19, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #136]
	adrp	x8, #2297856
	ldr	x24, [x8, #3360]  // sel trailingAnchor
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #96]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #88]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #144]
	adrp	x8, #2297856
	ldr	x25, [x8, #3328]  // sel topAnchor
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #64]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	adrp	x8, #2297856
	ldr	x20, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #152]
	ldr	x0, [x27, #80]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #40]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #160]
	ldr	x0, [x27, #80]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #16]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp]
	fmov	d0, #-16.00000000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #168]
	ldr	x0, [x27, #80]
	mov	x19, x27
	str	x27, [sp, #8]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2297856
	ldr	x28, [x8, #3352]  // sel bottomAnchor
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #176]
	ldr	x0, [x19, #80]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	fmov	d0, #-8.00000000
	mov	x0, x19
	mov	x1, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #184]
	adrp	x8, #2322432
	ldr	x0, [x8, #2592]
	adrp	x8, #2297856
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #136
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #80]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x19, [sp, #8]
	ldr	x0, [x19, #56]
	adrp	x8, #2306048
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x22
	bl	imp_objc_msgSend
	add	x0, x19, #88
	mov	x1, x21
	bl	imp_objc_storeStrong
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1945600
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f17ec
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	ldp	d11, d10, [sp, #224]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L1f17ec:
	bl	imp___stack_chk_fail

// @function 1f17f0 CLDPanel -setError: v24@0:8@16
CLDPanel_setError__1f17f0:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x19, #80]
	adrp	x8, #2297856
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2297856
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1f186c
	ldr	x0, [x19, #80]
	adrp	x8, #2301952
	ldr	x1, [x8, #1648]  // sel textColor
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w28, #0
	mov	w27, #1
	b	L1f18a4
L1f186c:
	adrp	x8, #2322432
	ldr	x0, [x8, #2640]
	adrp	x8, #2297856
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w27, #0
	mov	w28, #1
L1f18a4:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #2297856
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x0, [x19, #88]
	adrp	x8, #2297856
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	cbz	w28, L1f190c
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1f190c:
	cbz	w27, L1f1918
	mov	x0, x22
	bl	imp_objc_release
L1f1918:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	fmov	d0, #2.00000000
	fmov	d1, #1.00000000
	fcsel	d8, d1, d0, eq
	ldr	x0, [x19, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x0, [x8, #3240]
	adrp	x8, #2297856
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x1, [x8, #528]  // sel layout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_release

// @function 1f19c8 CLDPanel -button:filled: @28@0:8@16B24
CLDPanel_button_filled__1f19c8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x3
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x20, [x8, #2640]
	adrp	x8, #2297856
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2322432
	ldr	x0, [x8, #2848]
	adrp	x8, #2301952
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1945600
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #2297856
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbz	w22, #0, L1f1b4c
	adrp	x8, #2297856
	ldr	x22, [x8, #3096]  // sel accentBright
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_1f0a10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x21
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L1f1be0
L1f1b4c:
	adrp	x8, #2297856
	ldr	x22, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #453432
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
L1f1be0:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2297856
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #20.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1945600
	ldr	x8, [x8, #840]
	ldr	x23, [x8]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2297856
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4631952216750555136
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #72]
	adrp	x8, #2306048
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1f1cec CLDPanel -primary:keepOpen:tap: @36@0:8@16B24@?28
CLDPanel_primary_keepOpen_tap__1f1cec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x4
	mov	x22, x3
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x23, [x8, #536]  // sel button:filled:
	mov	x0, x4
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x23, [x8, #3904]
	mov	x0, x21
	bl	imp_objc_retainBlock
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x21, [x8, #3912]
	adrp	x8, #2322432
	ldr	x0, [x8, #2576]
	adrp	x8, #2297856
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x3, [x8, #544]  // sel buttonTapped:
	adrp	x8, #2301952
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1f1e04 CLDPanel -quiet:tap: @32@0:8@16@?24
CLDPanel_quiet_tap__1f1e04:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x22, [x8, #536]  // sel button:filled:
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2342912
	ldr	x22, [x8, #3904]
	mov	x0, x20
	bl	imp_objc_retainBlock
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x3, [x8, #544]  // sel buttonTapped:
	adrp	x8, #2301952
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x21
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1f1ed0 CLDPanel -buttonTapped: v24@0:8@16
CLDPanel_buttonTapped__1f1ed0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x20, [x8, #3152]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_alloc
	adrp	x8, #2301952
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x1, [x8, #3904]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #3912]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2301952
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1f1fa0
	cbz	x20, L1f1fb4
	ldr	x8, [x20, #16]
	mov	x0, x20
	blr	x8
	b	L1f1fb4
L1f1fa0:
	adrp	x8, #2306048
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L1f1fb4:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f1fc8 CLDPanel -layout v16@0:8
CLDPanel_layout_1f1fc8:
	sub	sp, sp, #272
	stp	d15, d14, [sp, #112]
	stp	d13, d12, [sp, #128]
	stp	d11, d10, [sp, #144]
	stp	d9, d8, [sp, #160]
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #96]
	ldr	x0, [x0, #16]
	adrp	x8, #2297856
	ldr	x22, [x8, #1408]  // sel superview
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1f24d0
	adrp	x8, #2293760
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v3.16b
	adrp	x8, #2297856
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v2.16b
	ldr	x0, [x19, #16]
	adrp	x8, #2293760
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, #24]
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #-4591419820104220672
	fmov	d0, x8
	fadd	d1, d9, d0
	nop
	ldr	d2, #454584
	fminnm	d13, d1, d2
	fadd	d8, d13, d0
	ldr	x0, [x19, #72]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x19, #56]
	fmov	d15, #8.00000000
	cmp	x0, x8
	b.eq	L1f23ac
	ldr	x0, [x19, #72]
	adrp	x8, #2301952
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2293760
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L1f23b4
	adrp	x8, #2318336
	ldr	x0, [x8, #2744]
	adrp	x8, #2293760
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x0, [x19, #72]
	adrp	x8, #2293760
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #72]
	adrp	x8, #2293760
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2318336
	ldr	x8, [x8, #2712]
	str	x8, [sp, #32]
	ldr	x0, [x19, #72]
	adrp	x8, #2293760
	ldr	x23, [x8, #3344]  // sel leadingAnchor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #56]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #48]
	adrp	x8, #2293760
	ldr	x23, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #64]
	ldr	x0, [x19, #72]
	adrp	x8, #2293760
	ldr	x24, [x8, #3360]  // sel trailingAnchor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #24]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #16]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	str	x0, [sp, #72]
	ldr	x0, [x19, #72]
	adrp	x8, #2293760
	ldr	x25, [x8, #3328]  // sel topAnchor
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2293760
	ldr	x1, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #8.00000000
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #80]
	ldr	x0, [x19, #72]
	adrp	x8, #2293760
	ldr	x26, [x8, #3352]  // sel bottomAnchor
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #88]
	adrp	x8, #2318336
	ldr	x0, [x8, #2592]
	adrp	x8, #2293760
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2293760
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #32]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #56]
	adrp	x8, #2301952
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x22
	bl	imp_objc_msgSend
L1f23ac:
	mov	x0, x22
	bl	imp_objc_release
L1f23b4:
	ldr	x0, [x19, #56]
	adrp	x8, #1941504
	ldr	x8, [x8, #624]
	ldr	d1, [x8, #8]
	adrp	x8, #2297856
	ldr	x1, [x8, #1200]  // sel systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:
	mov	w8, #1148846080
	fmov	s2, w8
	mov	w8, #1112014848
	fmov	s3, w8
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v14.16b, v1.16b
	fmax	d0, d12, d15
	fadd	d0, d0, d15
	ldr	d1, [x19, #120]
	fadd	d0, d0, d1
	fmov	d1, #16.00000000
	fadd	d12, d11, d1
	fsub	d0, d10, d0
	nop
	ldr	d1, #451096
	fmul	d1, d10, d1
	fsub	d15, d0, d12
	fcmp	d1, d15
	fcsel	d0, d1, d15, mi
	fmov	d10, #24.00000000
	fadd	d1, d14, d10
	fmov	d2, #20.00000000
	fadd	d1, d1, d2
	fcmp	d0, d1
	fcsel	d11, d0, d1, mi
	ldr	x0, [x19, #32]
	adrp	x8, #2301952
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v13.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d1, #0.50000000
	fmul	d0, d9, d1
	fmul	d1, d15, d1
	fadd	d1, d12, d1
	ldr	x0, [x19, #32]
	adrp	x8, #2297856
	ldr	x1, [x8, #200]  // sel setCenter:
	bl	imp_objc_msgSend
	fmov	d0, #-24.00000000
	fadd	d0, d11, d0
	fmov	d1, #-20.00000000
	fadd	d3, d0, d1
	ldr	x0, [x19, #48]
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, #56]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x21
	mov	v2.16b, v8.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, #48]
	adrp	x8, #2297856
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	v0.16b, v8.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
L1f24d0:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #96]
	adrp	x9, #1941504
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f2520
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	d9, d8, [sp, #160]
	ldp	d11, d10, [sp, #144]
	ldp	d13, d12, [sp, #128]
	ldp	d15, d14, [sp, #112]
	add	sp, sp, #272
	ret
L1f2520:
	bl	imp___stack_chk_fail

// @function 1f2524 CLDPanel -show v16@0:8
CLDPanel_show_1f2524:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #704
	mov	x20, x0
	add	x9, sp, #192
	adrp	x8, #1941504
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	movi	v0.16b, #0
	stp	q0, q0, [x9, #160]
	stp	q0, q0, [x9, #192]
	adrp	x8, #2318336
	ldr	x0, [x8, #2992]
	adrp	x8, #2297856
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2293760
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #352
	sub	x3, x29, #248
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f292c
	mov	x24, x0
	str	x20, [sp, #8]
	mov	x20, #0
	ldr	x8, [sp, #368]
	ldr	x25, [x8]
	adrp	x27, #2318336
	adrp	x26, #2297856
	stp	x25, x21, [sp, #16]
L1f25f0:
	mov	x23, #0
	adrp	x8, #2293760
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x9, [x8, #2936]
	adrp	x8, #2297856
	ldr	x8, [x8, #1520]  // sel activationState
	stp	x8, x9, [sp, #56]
	adrp	x8, #2297856
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #32]
	str	x24, [sp, #48]
L1f2620:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1f2638
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f2638:
	ldr	x8, [sp, #360]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	w0, L1f274c
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbnz	x0, L1f274c
	add	x8, sp, #192
	movi	v0.16b, #0
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #96]
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #288
	add	x3, sp, #424
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f2738
	mov	x19, x0
	ldr	x8, [sp, #304]
	ldr	x24, [x8]
L1f26bc:
	mov	x25, #0
	ldr	x27, [x26, #968]
L1f26c4:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1f26dc
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1f26dc:
	ldr	x8, [sp, #296]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1f270c
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L1f270c:
	add	x25, x25, #1
	cmp	x25, x19
	b.lo	L1f26c4
	add	x2, sp, #288
	add	x3, sp, #424
	mov	x0, x28
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L1f26bc
L1f2738:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x25, x21, [sp, #16]
	ldp	x28, x24, [sp, #40]
	adrp	x27, #2318336
L1f274c:
	add	x23, x23, #1
	cmp	x23, x24
	b.lo	L1f2620
	add	x2, sp, #352
	sub	x3, x29, #248
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1f25f0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L1f2934
	ldr	x23, [sp, #8]
	add	x0, x23, #128
	mov	x1, x23
	bl	imp_objc_storeStrong
	ldr	x2, [x23, #16]
	adrp	x8, #2293760
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2318336
	ldr	x1, [x8, #528]  // sel layout
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2318336
	ldr	x0, [x8, #2616]
	adrp	x8, #2293760
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2318336
	ldr	x3, [x8, #552]  // sel keyboard:
	adrp	x8, #1941504
	ldr	x8, [x8, #600]
	ldr	x4, [x8]
	adrp	x8, #2301952
	ldr	x1, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x2, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #24]
	adrp	x8, #2297856
	ldr	x19, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x0, [x23, #32]
	fmov	d0, xzr
	mov	x1, x19
	bl	imp_objc_msgSend
	nop
	ldr	d0, #450132
	add	x8, sp, #240
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x23, #32]
	add	x8, sp, #192
	ldp	q0, q1, [x8, #48]
	str	q0, [sp, #192]
	ldr	q0, [x8, #80]
	stp	q1, q0, [x8, #16]
	adrp	x8, #2293760
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #192
	bl	imp_objc_msgSend
	adrp	x19, #2318336
	ldr	x0, [x19, #2744]
	adrp	x21, #1941504
	ldr	x21, [x21, #768]
	str	x21, [sp, #152]
	nop
	ldr	d8, #449980
	adr	x8, #236
	nop
	adrp	x22, #1941504
	add	x22, x22, #2368
	str	d8, [sp, #160]
	stp	x8, x22, [sp, #168]
	str	x23, [sp, #184]
	adrp	x8, #2297856
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #451480
	add	x2, sp, #152
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2744]
	stp	x23, x21, [sp, #104]
	str	d8, [sp, #120]
	adr	x8, #256
	nop
	stp	x8, x22, [sp, #128]
	str	x23, [sp, #144]
	str	x21, [sp, #72]
	adr	x8, #308
	nop
	adrp	x9, #1941504
	add	x9, x9, #3584
	str	d8, [sp, #80]
	stp	x8, x9, [sp, #88]
	adrp	x8, #2293760
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #450552
	nop
	ldr	d2, #451264
	nop
	ldr	d3, #450120
	fmov	d1, xzr
	add	x3, sp, #112
	add	x4, sp, #72
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x20
L1f292c:
	mov	x0, x21
	bl	imp_objc_release
L1f2934:
	ldur	x8, [x29, #-120]
	adrp	x9, #1941504
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f2970
	add	sp, sp, #704
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1f2970:
	bl	imp___stack_chk_fail

// @function 1f2a2c CLDPanel -keyboard: v24@0:8@16
CLDPanel_keyboard__1f2a2c:
	sub	sp, sp, #160
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2301952
	ldr	x22, [x8, #2000]  // sel userInfo
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1941504
	ldr	x8, [x8, #592]
	ldr	x2, [x8]
	adrp	x8, #2297856
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #4008]  // sel CGRectValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, #16]
	adrp	x8, #2297856
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1f2c34
	adrp	x8, #2301952
	ldr	x1, [x8, #2008]  // sel convertRect:fromView:
	mov	x0, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #2293760
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	fsub	d8, d12, d0
	fmov	d0, xzr
	fcmp	d8, #0.0
	b.le	L1f2b84
	adrp	x8, #2297856
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fmax	d0, d2, d0
	fsub	d0, d8, d0
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
L1f2b84:
	str	d0, [x20, #120]
	adrp	x8, #2318336
	ldr	x24, [x8, #2744]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1941504
	ldr	x8, [x8, #560]
	ldr	x2, [x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fmov	d1, #0.25000000
	fcsel	d0, d0, d1, ne
	adrp	x8, #1941504
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d1, #449104
	adr	x8, #116
	nop
	adrp	x9, #1941504
	add	x9, x9, #2368
	str	d1, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #2297856
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	add	x2, sp, #8
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1f2c34:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	add	sp, sp, #160
	ret

// @function 1f2c78 CLDPanel -drag: v24@0:8@16
CLDPanel_drag__1f2c78:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x2, [x20, #16]
	adrp	x8, #2301952
	ldr	x1, [x8, #2072]  // sel translationInView:
	bl	imp_objc_msgSend
	fmov	d0, xzr
	fmaxnm	d8, d1, d0
	adrp	x8, #2297856
	ldr	x21, [x8, #1400]  // sel state
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1f2d0c
	add	x8, sp, #96
	fmov	d0, xzr
	mov	v1.16b, v8.16b
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x20, #32]
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #128]
	str	q0, [sp, #80]
	adrp	x8, #2293760
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	b	L1f2de4
L1f2d0c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L1f2d34
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L1f2de4
L1f2d34:
	nop
	ldr	d0, #451368
	fcmp	d8, d0
	b.gt	L1f2d68
	ldr	x2, [x20, #16]
	adrp	x8, #2301952
	ldr	x1, [x8, #2080]  // sel velocityInView:
	mov	x0, x19
	bl	imp_objc_msgSend
	nop
	ldr	d0, #450092
	fcmp	d1, d0
	b.le	L1f2d7c
L1f2d68:
	adrp	x8, #2301952
	ldr	x1, [x8, #448]  // sel close
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1f2de4
L1f2d7c:
	adrp	x8, #2318336
	ldr	x0, [x8, #2744]
	adrp	x8, #1941504
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #448684
	adr	x8, #108
	nop
	adrp	x9, #1941504
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #2293760
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #448920
	nop
	ldr	d2, #448640
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
L1f2de4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #208
	ret

// @function 1f2e4c CLDPanel -close v16@0:8
CLDPanel_close_1f2e4c:
	adrp	x8, #2301952
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, #0
	b	imp_objc_msgSend

// @function 1f2e5c CLDPanel -closeThen: v24@0:8@?16
CLDPanel_closeThen__1f2e5c:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	ldrb	w8, [x20, #112]
	cbnz	w8, L1f2f70
	mov	w8, #1
	strb	w8, [x20, #112]
	ldr	x0, [x20, #16]
	adrp	x8, #2301952
	ldr	x1, [x8, #2040]  // sel endEditing:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2318336
	ldr	x0, [x8, #2616]
	adrp	x8, #2293760
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2301952
	ldr	x1, [x8, #880]  // sel removeObserver:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2318336
	ldr	x21, [x8, #2744]
	adrp	x8, #1941504
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #448332
	str	d0, [sp, #64]
	adr	x9, #144
	nop
	adrp	x10, #1941504
	add	x10, x10, #2368
	stp	x9, x10, [sp, #72]
	str	x20, [sp, #88]
	str	x8, [sp, #8]
	adr	x8, #260
	nop
	str	d0, [sp, #16]
	adrp	x9, #2007040
	add	x9, x9, #1248
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #2297856
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	nop
	ldr	d0, #448484
	fmov	d1, xzr
	add	x3, sp, #56
	add	x4, sp, #8
	mov	x0, x21
	mov	w2, #65536
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L1f2f70:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1f3068 CLDPanel -.cxx_destruct v16@0:8
CLDPanel__cxx_destruct_1f3068:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #128
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #104
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #96
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #88
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #80
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #72
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #64
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #56
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #48
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #32
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
