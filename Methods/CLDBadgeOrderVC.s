// @function 21d7fc CLDBadgeOrderVC -viewDidLoad v16@0:8
CLDBadgeOrderVC_viewDidLoad_21d7fc:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1264
	mov	x26, x0
	adrp	x8, #1765376
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
	adrp	x8, #2146304
	ldr	x8, [x8, #1664]
	str	x0, [sp, #752]
	str	x8, [sp, #760]
	adrp	x8, #2117632
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #752
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2142208
	ldr	x0, [x8, #2640]
	adrp	x8, #2117632
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2142208
	ldr	x0, [x8, #2912]
	adrp	x8, #2121728
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2150400
	ldrsw	x9, [x8, #744]
	ldr	x8, [x26, x9]
	str	x0, [x26, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #3112]  // sel bg
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2117632
	ldr	x28, [x8, #3176]  // sel view
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #512]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x23, #2142208
	ldr	x0, [x23, #2656]
	adrp	x8, #2117632
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #1892352  // str "\u041f\u043e\u0440\u044f\u0434\u043e\u043a \u0431\u0435\u0439\u0434\u0436\u0435\u0439"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x22, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x1, x22
	str	x22, [sp, #464]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1765376
	ldr	x8, [x8, #496]
	ldr	d10, [x8]
	adrp	x8, #2117632
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	str	x1, [sp, #504]
	fmov	d8, #24.00000000
	mov	x0, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x20, [x8, #3056]  // sel setFont:
	mov	x0, x19
	str	x19, [sp, #536]
	mov	x1, x20
	str	x20, [sp, #552]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #3064]  // sel textPrimary
	str	x1, [sp, #472]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x27, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x1, x27
	str	x27, [sp, #456]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #2002944  // str "\u0417\u0430\u0436\u043c\u0438 \u0431\u0435\u0439\u0434\u0436 \u0438 \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438: \u0442\u0430\u043a \u0438\u0445 \u0443\u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435"
	add	x0, x0, #960
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	str	x19, [sp, #528]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1765376
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2117632
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	str	x1, [sp, #496]
	fmov	d0, #14.00000000
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #512]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	str	x19, [sp, #544]
	mov	x1, x20
	str	x20, [sp, #480]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #488]
	fmov	d0, #22.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1765376
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x23, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x20, #2142208
	ldr	x0, [x20, #2928]
	ldr	x22, [sp, #520]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, #2928]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2632]  // sel nameForUID:
	mov	x0, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #1867776  // str "skytok"
	add	x8, x8, #2496
	cmp	x0, #0
	str	x20, [sp, #24]
	csel	x2, x8, x20, eq
	adrp	x8, #2117632
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1867776  // str "@"
	add	x0, x0, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #464]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	fmov	d9, #17.00000000
	mov	x0, x25
	ldr	x1, [sp, #504]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #552]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #472]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #456]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x1, [x8, #576]  // sel setContentCompressionResistancePriority:forAxis:
	mov	w8, #1148846080
	fmov	s0, w8
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x20, #2142208
	ldr	x0, [x20, #3040]
	mov	x27, x24
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldrsw	x24, [x8, #748]
	ldr	x8, [x26, x24]
	str	x0, [x26, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x26, x24]
	adrp	x8, #2121728
	ldr	x22, [x8, #1152]  // sel setSpacing:
	fmov	d0, #4.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x26, x24]
	adrp	x8, #2121728
	ldr	x21, [x8, #1160]  // sel setAlignment:
	mov	x1, x21
	mov	w2, #3
	bl	imp_objc_msgSend
	ldr	x0, [x20, #3040]
	bl	imp_objc_alloc
	mov	x23, x0
	str	x19, [sp, #32]
	ldr	x8, [x26, x24]
	stp	x19, x8, [x29, #-152]
	adrp	x8, #2142208
	ldr	x0, [x8, #2592]
	adrp	x8, #2117632
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #520]
	sub	x2, x29, #152
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	fmov	d10, #8.00000000
	mov	x0, x19
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x22, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x19
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x23, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #544]
	mov	x1, x23
	str	x19, [sp, #504]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #2680]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2138112
	ldr	x1, [x8, #4008]  // sel setItemSize:
	mov	x8, #4635329916471083008
	fmov	d0, x8
	mov	x8, #4636737291354636288
	fmov	d1, x8
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x1, [x8, #3248]  // sel setMinimumInteritemSpacing:
	fmov	d0, #6.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x1, [x8, #3256]  // sel setMinimumLineSpacing:
	fmov	d0, #12.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x1, [x8, #3264]  // sel setSectionInset:
	fmov	d1, #16.00000000
	mov	x0, x19
	mov	v0.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #2688]
	bl	imp_objc_alloc
	adrp	x8, #2117632
	ldr	x1, [x8, #3272]  // sel initWithFrame:collectionViewLayout:
	adrp	x8, #1765376
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	str	x19, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2150400
	ldrsw	x24, [x8, #752]
	ldr	x8, [x26, x24]
	str	x0, [x26, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x0, [x8, #2696]
	adrp	x8, #2117632
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x26, x24]
	ldr	x27, [sp, #512]
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x26, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3288]  // sel setDataSource:
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x0, [x26, x24]
	adrp	x8, #2117632
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x19, [x26, x24]
	adrp	x8, #2146304
	ldr	x0, [x8, #960]
	adrp	x8, #2117632
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #3304]  // sel registerClass:forCellWithReuseIdentifier:
	adrp	x3, #1916928  // str "c"
	add	x3, x3, #4032
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	adrp	x8, #2142208
	ldr	x3, [x8, #1440]  // sel dragged:
	adrp	x8, #2121728
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #3888]  // sel setMinimumPressDuration:
	nop
	ldr	d0, #272232
	bl	imp_objc_msgSend
	ldr	x0, [x26, x24]
	adrp	x8, #2121728
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	str	x19, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	x0, [x8, #2848]
	adrp	x8, #2121728
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #1859584  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x20
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #1176]  // sel accentPillFg
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1761280
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	mov	x0, x25
	ldr	x1, [sp, #496]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2117632
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #552]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x1, [x8, #3096]  // sel accentBright
	str	x25, [sp, #40]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #480]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #26.00000000
	ldr	x1, [sp, #488]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x3, [x8, #1448]  // sel finish
	adrp	x8, #2117632
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x2, x26
	mov	w4, #64
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	add	x8, sp, #688
	stp	q0, q0, [x8, #32]
	str	q0, [x8, #16]
	str	q0, [sp, #688]
	ldr	x8, [sp, #536]
	str	x8, [sp, #1056]
	ldr	x8, [sp, #528]
	str	x8, [sp, #1064]
	ldr	x8, [sp, #544]
	str	x8, [sp, #1072]
	str	x26, [sp, #560]
	str	x24, [sp, #488]
	ldr	x8, [x26, x24]
	str	x8, [sp, #1080]
	str	x20, [sp, #512]
	str	x20, [sp, #1088]
	adrp	x8, #2138112
	ldr	x0, [x8, #2592]
	add	x2, sp, #1056
	ldr	x1, [sp, #520]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2113536
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #688
	add	x3, sp, #1096
	str	x1, [sp, #552]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21e284
	mov	x21, x0
	ldr	x8, [sp, #704]
	ldr	x20, [x8]
L21e1f8:
	mov	x24, #0
L21e1fc:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L21e214
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L21e214:
	ldr	x8, [sp, #696]
	ldr	x25, [x8, x24, lsl #3]
	mov	x0, x25
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #560]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x24, x21
	b.lo	L21e1fc
	add	x2, sp, #688
	add	x3, sp, #1096
	mov	x0, x19
	ldr	x1, [sp, #552]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L21e1f8
L21e284:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2113536
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x8, [x8, #2712]
	str	x8, [sp, #376]
	adrp	x8, #2113536
	ldr	x25, [x8, #3328]  // sel topAnchor
	ldr	x22, [sp, #536]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #480]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #472]
	adrp	x8, #2113536
	ldr	x21, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #22.00000000
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]
	str	x0, [sp, #896]
	adrp	x8, #2113536
	ldr	x19, [x8, #3344]  // sel leadingAnchor
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #456]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #448]
	fmov	d8, #20.00000000
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]
	str	x0, [sp, #904]
	ldr	x24, [sp, #528]
	mov	x0, x24
	mov	x1, x25
	str	x25, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #432]
	adrp	x8, #2113536
	ldr	x27, [x8, #3352]  // sel bottomAnchor
	mov	x0, x22
	mov	x1, x27
	str	x27, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #424]
	fmov	d0, #4.00000000
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]
	str	x0, [sp, #912]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #408]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #400]
	adrp	x8, #2113536
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	str	x1, [sp, #96]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]
	str	x0, [sp, #920]
	adrp	x8, #2113536
	ldr	x23, [x8, #3360]  // sel trailingAnchor
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #384]
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #368]
	fmov	d9, #-20.00000000
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	str	x0, [sp, #928]
	ldr	x20, [sp, #544]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #352]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #344]
	fmov	d10, #16.00000000
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x0, [sp, #936]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #328]
	str	x26, [sp, #496]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #320]
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]
	str	x0, [sp, #944]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #304]
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #296]
	fmov	d0, #-16.00000000
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	str	x0, [sp, #952]
	adrp	x8, #2113536
	ldr	x1, [x8, #3368]  // sel heightAnchor
	str	x1, [sp, #192]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	adrp	x8, #2113536
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	str	x1, [sp, #184]
	mov	x8, #4633641066610819072
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	str	x0, [sp, #960]
	adrp	x8, #2113536
	ldr	x22, [x8, #3408]  // sel centerYAnchor
	ldr	x24, [sp, #504]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #264]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #256]
	mov	x0, x25
	ldr	x26, [sp, #96]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	str	x0, [sp, #968]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #240]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #232]
	fmov	d0, #18.00000000
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	str	x0, [sp, #976]
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #216]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #208]
	adrp	x8, #2121728
	ldr	x1, [x8, #1936]  // sel constraintLessThanOrEqualToAnchor:constant:
	fmov	d10, #-12.00000000
	mov	x0, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	str	x0, [sp, #984]
	ldr	x24, [sp, #560]
	ldr	x22, [sp, #488]
	ldr	x0, [x24, x22]
	ldr	x27, [sp, #88]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #176]
	mov	x0, x20
	ldr	x20, [sp, #80]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #168]
	fmov	d0, #10.00000000
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #992]
	ldr	x0, [x24, x22]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #144]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #136]
	mov	x0, x25
	mov	x25, x26
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	str	x0, [sp, #1000]
	ldr	x0, [x24, x22]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #112]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #104]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #1008]
	ldr	x0, [x24, x22]
	mov	x1, x20
	mov	x22, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #488]
	ldr	x20, [sp, #512]
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #88]
	fmov	d0, #-8.00000000
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #1016]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #64]
	ldr	x25, [sp, #496]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #1024]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x27, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x21
	mov	x2, x23
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #1032]
	mov	x0, x20
	mov	x19, x22
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x27
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #1040]
	mov	x0, x20
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4632515166703976448
	fmov	d0, x8
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #1048]
	adrp	x8, #2138112
	ldr	x0, [x8, #2592]
	add	x2, sp, #896
	ldr	x1, [sp, #520]
	mov	w3, #20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2113536
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #376]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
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
	ldr	x0, [sp, #488]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	ldr	x0, [sp, #472]
	bl	imp_objc_release
	ldr	x0, [sp, #480]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #656]
	stp	q0, q0, [sp, #624]
	adrp	x8, #2138112
	ldr	x1, [x8, #1456]  // sel defs
	ldr	x0, [sp, #560]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #624
	add	x3, sp, #768
	ldr	x1, [sp, #552]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21edd4
	ldr	x8, [sp, #640]
	ldr	x28, [x8]
	add	x8, sp, #568
	add	x21, x8, #40
	nop
	ldr	d8, #268712
L21ec9c:
	mov	x20, #0
	adrp	x8, #2117632
	ldr	x22, [x8, #2712]  // sel imageURL
	nop
	ldr	x23, [x8, #2464]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L21ecb8:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L21ecd0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L21ecd0:
	ldr	x8, [sp, #632]
	ldr	x25, [x8, x20, lsl #3]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, L21edac
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x0, sp, #616
	ldr	x1, [sp, #560]
	bl	imp_objc_initWeak
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1761280
	ldr	x8, [x8, #768]
	str	x8, [sp, #568]
	str	d8, [sp, #576]
	adr	x8, #364
	nop
	str	x8, [sp, #584]
	adrp	x8, #1761280
	add	x8, x8, #2272
	str	x8, [sp, #592]
	add	x1, sp, #616
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x0, x26
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #600]
	add	x1, sp, #568
	mov	x0, x27
	bl	sub_13ca54
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #600]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #616
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_release
L21edac:
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	L21ecb8
	add	x2, sp, #624
	add	x3, sp, #768
	mov	x0, x19
	ldr	x1, [sp, #552]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L21ec9c
L21edd4:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x1, [x8, #1472]  // sel refreshLine
	ldr	x0, [sp, #560]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #496]
	bl	imp_objc_release
	ldr	x0, [sp, #512]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	ldr	x0, [sp, #528]
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-136]
	adrp	x9, #1761280
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21ee84
	add	sp, sp, #1264
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L21ee84:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L21ee9c
	mov	x19, x0
L21ee9c:
	add	x0, sp, #616
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 21ef18 CLDBadgeOrderVC -picture:for: v32@0:8@16@24
CLDBadgeOrderVC_picture_for__21ef18:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2146304
	ldrsw	x8, [x8, #744]
	ldr	x0, [x0, x8]
	adrp	x8, #2117632
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	bl	imp_objc_msgSend
	adrp	x8, #2146304
	ldrsw	x8, [x8, #752]
	ldr	x0, [x19, x8]
	adrp	x8, #2113536
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	adrp	x8, #2138112
	ldr	x1, [x8, #1472]  // sel refreshLine
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 21ef70 CLDBadgeOrderVC -refreshLine v16@0:8
CLDBadgeOrderVC_refreshLine_21ef70:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #576
	mov	x19, x0
	adrp	x8, #1761280
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2146304
	ldrsw	x25, [x8, #748]
	ldr	x0, [x0, x25]
	adrp	x8, #2121728
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2113536
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	sub	x3, x29, #256
	str	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21f084
	mov	x21, x0
	ldr	x8, [sp, #256]
	ldr	x26, [x8]
	adrp	x28, #2113536
L21f00c:
	mov	x27, #0
	adrp	x8, #2121728
	ldr	x22, [x8, #512]  // sel removeArrangedSubview:
	ldr	x23, [x28, #1248]
L21f01c:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L21f034
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L21f034:
	ldr	x8, [sp, #248]
	ldr	x24, [x8, x27, lsl #3]
	ldr	x0, [x19, x25]
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L21f01c
	add	x2, sp, #240
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L21f00c
L21f084:
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	adrp	x8, #2134016
	ldr	x1, [x8, #1456]  // sel defs
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #176
	add	x3, sp, #304
	str	x0, [sp, #24]
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21f42c
	str	xzr, [sp, #8]
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	str	x8, [sp, #152]
	fmov	d8, #16.00000000
	fmov	d9, #20.00000000
	fmov	d10, #5.00000000
L21f0e8:
	mov	x24, #0
	adrp	x8, #2109440
	ldr	x9, [x8, #3184]  // sel new
	nop
	ldr	x8, [x8, #3016]
	stp	x8, x9, [sp, #136]
	adrp	x8, #2113536
	ldr	x9, [x8, #2464]  // sel bid
	nop
	ldr	x8, [x8, #456]
	stp	x8, x9, [sp, #120]
	adrp	x8, #2109440
	ldr	x9, [x8, #3536]  // sel setImage:
	adrp	x8, #2121728
	ldr	x8, [x8, #2432]  // sel imageWithRenderingMode:
	str	x8, [sp, #16]
	adrp	x8, #2113536
	ldr	x8, [x8, #2672]  // sel c1
	stp	x8, x9, [sp, #104]
	adrp	x8, #2113536
	ldr	x9, [x8, #2680]  // sel colorFromHex:
	adrp	x8, #2109440
	ldr	x8, [x8, #3104]  // sel setTintColor:
	stp	x8, x9, [sp, #88]
	adrp	x8, #2109440
	ldr	x9, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #2992]
	stp	x8, x9, [sp, #40]
	adrp	x8, #2109440
	ldr	x8, [x8, #4016]  // sel setClipsToBounds:
	str	x8, [sp, #32]
	adrp	x8, #2109440
	ldr	x10, [x8, #3400]  // sel widthAnchor
	nop
	ldr	x22, [x8, #3376]
	adrp	x8, #2113536
	ldr	x23, [x8, #1184]  // sel setActive:
	ldr	x8, [sp, #8]
	mov	w9, #8
	subs	x8, x9, x8
	adrp	x9, #2109440
	ldr	x9, [x9, #3368]  // sel heightAnchor
	stp	x9, x10, [sp, #72]
	csel	x8, xzr, x8, lo
	str	x8, [sp, #160]
	cmp	x0, #1
	csinc	x9, x0, xzr, hi
	adrp	x8, #2117632
	ldr	x8, [x8, #2112]  // sel addArrangedSubview:
	stp	x8, x9, [sp, #56]
L21f1b4:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	ldr	x9, [sp, #152]
	cmp	x8, x9
	b.eq	L21f1d0
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L21f1d0:
	ldr	x8, [sp, #160]
	cmp	x8, x24
	b.eq	L21f42c
	ldr	x8, [sp, #184]
	ldr	x27, [x8, x24, lsl #3]
	adrp	x8, #2134016
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x1, [sp, #136]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldrsw	x8, [x8, #744]
	ldr	x28, [x19, x8]
	mov	x0, x27
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	ldr	x1, [sp, #120]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x28, L21f264
	mov	x0, x26
	ldr	x1, [sp, #112]
	mov	x2, x28
	bl	imp_objc_msgSend
	b	L21f2b4
L21f264:
	mov	x0, x27
	mov	v0.16b, v8.16b
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #16]
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #112]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L21f2b4:
	adrp	x8, #2134016
	ldr	x20, [x8, #2640]
	mov	x0, x27
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #88]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	x28, L21f33c
	mov	x0, x26
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
L21f33c:
	mov	x0, x26
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	ldr	x1, [sp, #56]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x24, x24, #1
	ldr	x8, [sp, #64]
	cmp	x8, x24
	b.ne	L21f1b4
	add	x2, sp, #176
	add	x3, sp, #304
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x8, [sp, #8]
	add	x8, x8, x24
	str	x8, [sp, #8]
	cbnz	x0, L21f0e8
L21f42c:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1757184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21f474
	add	sp, sp, #576
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L21f474:
	bl	imp___stack_chk_fail

// @function 21f478 CLDBadgeOrderVC -collectionView:numberOfItemsInSection: q32@0:8@16q24
CLDBadgeOrderVC_collectionView_numberOfItemsInSection__21f478:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2134016
	ldr	x1, [x8, #1456]  // sel defs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 21f4c4 CLDBadgeOrderVC -collectionView:cellForItemAtIndexPath: @32@0:8@16@24
CLDBadgeOrderVC_collectionView_cellForItemAtIndexPath__21f4c4:
	sub	sp, sp, #160
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x3
	mov	x19, x2
	mov	x22, x0
	adrp	x8, #1757184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #2109440
	ldr	x21, [x8, #3576]  // sel dequeueReusableCellWithReuseIdentifier:forIndexPath:
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x2, #1908736  // str "c"
	add	x2, x2, #4032
	mov	x0, x19
	mov	x1, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2134016
	ldr	x1, [x8, #1456]  // sel defs
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3584]  // sel item
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x21, [x8, #2464]  // sel bid
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #1960]  // sel setBid:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x28, #2134016
	ldr	x0, [x28, #2856]
	adrp	x8, #2113536
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x28, #2856]
	adrp	x8, #2113536
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x27, #2134016
	ldr	x23, [x27, #2640]
	adrp	x8, #2113536
	ldr	x25, [x8, #2672]  // sel c1
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2113536
	ldr	x24, [x8, #2680]  // sel colorFromHex:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #2109440
	ldr	x26, [x8, #3136]  // sel CGColor
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x27, [x27, #2640]
	adrp	x8, #2121728
	ldr	x1, [x8, #1800]  // sel c2
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	cbnz	w0, L21f688
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
L21f688:
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #2134016
	ldr	x0, [x8, #2592]
	adrp	x8, #2109440
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2125824
	ldr	x1, [x8, #440]  // sel grad
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #2856]
	adrp	x8, #2113536
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldrsw	x8, [x8, #744]
	ldr	x22, [x22, x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2113536
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L21f790
	mov	w26, #0
	mov	x24, x22
	b	L21f7d0
L21f790:
	fmov	d0, #26.00000000
	mov	x0, x20
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	w26, #1
L21f7d0:
	adrp	x8, #2125824
	ldr	x23, [x8, #1064]  // sel icon
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L21f814
	mov	x0, x24
	bl	imp_objc_release
L21f814:
	adrp	x8, #2134016
	ldr	x1, [x8, #1480]  // sel disc
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	cbz	x22, L21f85c
	mov	w26, #0
	mov	w25, #1
	b	L21f890
L21f85c:
	fmov	d4, #14.00000000
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	w25, #0
	mov	w26, #1
L21f890:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w26, L21f8d8
	mov	x0, x24
	bl	imp_objc_release
L21f8d8:
	cbz	w25, L21f8e4
	mov	x0, x24
	bl	imp_objc_release
L21f8e4:
	adrp	x8, #2113536
	ldr	x23, [x8, #2504]  // sel title
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L21f914
	mov	w26, #0
	mov	x21, x24
	b	L21f930
L21f914:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w26, #1
L21f930:
	adrp	x8, #2113536
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L21f970
	mov	x0, x21
	bl	imp_objc_release
L21f970:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #1757184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21fa00
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue
L21fa00:
	bl	imp___stack_chk_fail

// @function 21fa0c CLDBadgeOrderVC -collectionView:moveItemAtIndexPath:toIndexPath: v40@0:8@16@24@32
CLDBadgeOrderVC_collectionView_moveItemAtIndexPath_toIndexPath__21fa0c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x4
	mov	x25, x3
	mov	x19, x0
	adrp	x8, #2134016
	ldr	x23, [x8, #1456]  // sel defs
	mov	x0, x4
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2109440
	ldr	x24, [x8, #3584]  // sel item
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2117632
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	mov	x0, x23
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2134016
	ldr	x0, [x8, #2720]
	adrp	x8, #2109440
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2134016
	ldr	x1, [x8, #1472]  // sel refreshLine
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 21fba0 CLDBadgeOrderVC -dragged: v24@0:8@16
CLDBadgeOrderVC_dragged__21fba0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2142208
	ldrsw	x24, [x8, #752]
	ldr	x21, [x0, x24]
	adrp	x8, #2113536
	ldr	x22, [x8, #1368]  // sel locationInView:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x8, #2113536
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x20, #3
	b.eq	L21fd50
	cmp	x20, #2
	b.eq	L21fd60
	cmp	x20, #1
	b.ne	L21fd90
	ldr	x0, [x19, x24]
	adrp	x8, #2134016
	ldr	x1, [x8, #1488]  // sel indexPathForItemAtPoint:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L21fdc8
	adrp	x8, #2134016
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2113536
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2113536
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #2134016
	ldr	x1, [x8, #1496]  // sel beginInteractiveMovementForItemAtIndexPath:
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #2129920
	ldr	x1, [x8, #184]  // sel cellForItemAtIndexPath:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2134016
	ldr	x19, [x8, #2744]
	adrp	x8, #1757184
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #264556
	adr	x8, #272
	nop
	adrp	x9, #1757184
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #2113536
	ldr	x21, [x8, #1216]  // sel animateWithDuration:animations:
	bl	imp_objc_retain
	mov	x22, x0
	nop
	ldr	d0, #264696
	add	x2, sp, #8
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	ret
L21fd50:
	ldr	x0, [x19, x24]
	adrp	x8, #2134016
	ldr	x1, [x8, #1512]  // sel endInteractiveMovement
	b	L21fd9c
L21fd60:
	ldr	x0, [x19, x24]
	adrp	x8, #2134016
	ldr	x1, [x8, #1504]  // sel updateInteractiveMovementTargetPosition:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_msgSend
L21fd90:
	ldr	x0, [x19, x24]
	adrp	x8, #2134016
	ldr	x1, [x8, #1528]  // sel cancelInteractiveMovement
L21fd9c:
	bl	imp_objc_msgSend
	adrp	x8, #2134016
	ldr	x1, [x8, #1520]  // sel settle
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_msgSend
L21fdc8:
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_release

// @function 21fe44 CLDBadgeOrderVC -settle v16@0:8
CLDBadgeOrderVC_settle_21fe44:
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
	adrp	x8, #1757184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2142208
	ldrsw	x8, [x8, #752]
	ldr	x0, [x0, x8]
	adrp	x8, #2113536
	ldr	x1, [x8, #1872]  // sel visibleCells
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2109440
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21ff9c
	mov	x21, x0
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
	adrp	x25, #2134016
	adrp	x26, #1757184
	ldr	x26, [x26, #768]
	nop
	ldr	d10, #264024
	adr	x27, #252
	nop
	adrp	x28, #1757184
	add	x28, x28, #2368
	nop
	ldr	d8, #264280
	nop
	ldr	d9, #264016
L21ff0c:
	mov	x24, #0
	adrp	x8, #2109440
	ldr	x22, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
L21ff18:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L21ff30
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L21ff30:
	ldr	x8, [sp, #56]
	ldr	x8, [x8, x24, lsl #3]
	ldr	x0, [x25, #2744]
	str	x26, [sp, #8]
	str	d10, [sp, #16]
	stp	x27, x28, [sp, #24]
	str	x8, [sp, #40]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	x1, x22
	mov	v0.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x21
	b.lo	L21ff18
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L21ff0c
L21ff9c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1757184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L21ffe4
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
L21ffe4:
	bl	imp___stack_chk_fail

// @function 22002c CLDBadgeOrderVC -finish v16@0:8
CLDBadgeOrderVC_finish_22002c:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x19, x0
	adrp	x8, #1753088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2129920
	ldr	x0, [x8, #2784]
	adrp	x8, #2105344
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2129920
	ldr	x1, [x8, #1456]  // sel defs
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2105344
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L220164
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x27, [x8]
	adrp	x19, #2105344
L2200dc:
	mov	x28, #0
	adrp	x8, #2109440
	ldr	x24, [x8, #2464]  // sel bid
	ldr	x25, [x19, #3936]
L2200ec:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L220104
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L220104:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L2200ec
	add	x2, sp, #64
	add	x3, sp, #128
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L2200dc
L220164:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x1, [x8, #120]  // sel done
	ldr	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1753088
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #263332
	str	d0, [sp, #24]
	adr	x8, #168
	nop
	adrp	x9, #1753088
	add	x9, x9, #2560
	stp	x8, x9, [sp, #32]
	stp	x0, x20, [sp, #48]
	adrp	x8, #2109440
	ldr	x22, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x3, sp, #16
	mov	x0, x19
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1753088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L220248
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L220248:
	bl	imp___stack_chk_fail

// @function 2202a8 CLDBadgeOrderVC -.cxx_destruct v16@0:8
CLDBadgeOrderVC__cxx_destruct_2202a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2138112
	ldrsw	x8, [x8, #760]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2138112
	ldrsw	x8, [x8, #756]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2138112
	ldrsw	x8, [x8, #744]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2138112
	ldrsw	x8, [x8, #748]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2138112
	ldrsw	x8, [x8, #752]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
