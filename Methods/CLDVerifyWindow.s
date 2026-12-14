// @function 222778 CLDVerifyWindow +shown @16@0:8
CLDVerifyWindow_class_shown_222778:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #4354048
	add	x0, x0, #208
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 222794 CLDVerifyWindow -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDVerifyWindow_initWithFrame__222794:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #448
	adrp	x8, #1744896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2125824
	ldr	x8, [x8, #1680]
	stp	x0, x8, [sp, #184]
	adrp	x8, #2097152
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #184
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L223320
	adrp	x8, #2121728
	ldr	x0, [x8, #2640]
	adrp	x8, #2097152
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #2121728
	ldr	x0, [x8, #3176]
	nop
	ldr	x1, [x8, #1568]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #2121728
	ldr	x0, [x24, #2744]
	adrp	x8, #2097152
	ldr	x23, [x8, #3184]  // sel new
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x25, [x8, #784]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x26, #2121728
	ldr	x0, [x26, #2696]
	adrp	x8, #2101248
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #253424
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x25]
	adrp	x8, #2097152
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x28, x1
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x19, x25]
	adrp	x8, #2121728
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2113536
	ldr	x3, [x8, #2360]  // sel dismiss
	adrp	x8, #2101248
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x19
	str	x3, [sp, #96]
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2101248
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x19, x25]
	adrp	x8, #2097152
	ldr	x21, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2744]
	mov	x27, x23
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x25, [x8, #788]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	adrp	x8, #2101248
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	cmp	x22, #1
	b.ne	L22297c
	nop
	ldr	d0, #254532
	nop
	ldr	d1, #255708
	nop
	ldr	d2, #256188
	b	L222994
L22297c:
	nop
	ldr	d0, #254592
	nop
	ldr	d1, #254664
	nop
	ldr	d2, #930568
L222994:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x25]
	str	x28, [sp, #24]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2097152
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2097152
	ldr	x23, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #28.00000000
	mov	x1, x23
	str	x23, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1744896
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	ldr	x0, [x19, x25]
	mov	x1, x24
	str	x24, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2097152
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x19, x25]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2121728
	ldr	x0, [x8, #2744]
	mov	x1, x27
	str	x27, [sp]
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x9, [x8, #792]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x26, x9
	str	x9, [sp, #88]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x1, [x8, #3240]  // sel textMuted
	str	x1, [sp, #8]
	ldr	x27, [sp, #104]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	str	x1, [sp, #32]
	nop
	ldr	d0, #252756
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #2.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2121728
	ldr	x0, [x8, #2744]
	ldr	x24, [sp]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x9, [x8, #796]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x23, x9
	str	x9, [sp, #80]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x1, [x8, #3096]  // sel accentBright
	str	x1, [sp, #16]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x23]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2121728
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x22, [x8, #800]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #1744896
	ldr	x8, [x8, #528]
	ldr	d8, [x8]
	adrp	x8, #2097152
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #24.00000000
	mov	x0, x27
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2097152
	ldr	x28, [x8, #3056]  // sel setFont:
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x22]
	str	x22, [sp, #72]
	adrp	x8, #2097152
	ldr	x26, [x8, #3072]  // sel setTextColor:
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1982464  // str "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0438\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2097152
	ldr	x20, [x8, #3192]  // sel setText:
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2121728
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x9, [x8, #804]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x22, x9
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x27
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x22]
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x22]
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	str	x22, [sp, #64]
	adrp	x8, #2097152
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x0, #1982464  // str "ID \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435, \u0430 \u043d\u0430\u043f\u0438\u0441\u0430\u0442\u044c \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u043e\u0442 \u0442\u0432\u043e\u0435\u0433\u043e \u0438\u043c\u0435\u043d\u0438 \u043c\u043e\u0436\u0435\u0448\u044c \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u044b. \u041c\u043e\u0434 \u043e\u0441\u0442\u0430\u0432\u0438\u0442 \u043f\u043e\u0434 \u0432\u0438\u0434\u0435\u043e \u0430\u0432\u0442\u043e\u0440\u0430 SkyTok \u043a\u043e\u0440\u043e\u0442\u043a\u0438\u0439 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u0441 \u043a\u043e\u0434\u043e\u043c, \u0441\u0435\u0440\u0432\u0435\u0440 \u0435\u0433\u043e \u0443\u0432\u0438"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x22]
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2121728
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x24, [x8, #808]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2121728
	ldr	x0, [x8, #3112]
	adrp	x8, #1744896
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2101248
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x24]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	ldr	x22, [sp, #16]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x24]
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #2097152
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	nop
	ldr	d0, #253276
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x24]
	ldr	x1, [sp, #24]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #12.00000000
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	ldr	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #2097152
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x27, #2125824
	ldr	x0, [x27, #984]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x0, #1982464  // str "\u041a\u043e\u0434 \u043e\u0442 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2121728
	ldr	x22, [x8, #1576]  // sel initWithTitle:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x9, [x8, #812]
	str	x9, [sp, #56]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #984]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x0, #1982464  // str "\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u043e\u0442 \u0442\u0432\u043e\u0435\u0433\u043e \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x9, [x8, #816]
	str	x9, [sp, #48]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #984]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x0, #1982464  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u0432\u0438\u0434\u0438\u0442 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2129920
	ldrsw	x9, [x8, #820]
	str	x9, [sp, #40]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #984]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x0, #1982464  // str "\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u0443\u0434\u0430\u043b\u0451\u043d"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldrsw	x9, [x8, #824]
	str	x9, [sp, #32]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x0, #1978368  // str "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c"
	add	x0, x0, #1984
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #1
	bl	sub_223364
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2125824
	ldrsw	x23, [x8, #828]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #2117632
	ldr	x3, [x8, #1584]  // sel primaryTap
	adrp	x8, #2097152
	ldr	x22, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x1, x22
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x0, #1978368  // str "\u0412\u0440\u0443\u0447\u043d\u0443\u044e"
	add	x0, x0, #2016
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #0
	bl	sub_223364
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2125824
	ldrsw	x27, [x8, #832]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	adrp	x8, #2117632
	ldr	x3, [x8, #1592]  // sel manualTap
	mov	x1, x22
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x0, #1978368  // str "\u0427\u0435\u0440\u0435\u0437 Telegram"
	add	x0, x0, #2048
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #0
	bl	sub_223364
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2125824
	ldrsw	x26, [x8, #836]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	adrp	x8, #2117632
	ldr	x3, [x8, #1600]  // sel tgTap
	mov	x1, x22
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x0, #1855488  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #0
	bl	sub_223364
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2125824
	ldrsw	x28, [x8, #840]
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	mov	x1, x22
	mov	x2, x19
	ldr	x3, [sp, #96]
	mov	w4, #64
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x8, [sp, #88]
	ldr	x8, [x19, x8]
	str	x8, [sp, #200]
	ldr	x8, [sp, #80]
	ldr	x8, [x19, x8]
	str	x8, [sp, #208]
	ldr	x8, [sp, #72]
	ldr	x8, [x19, x8]
	str	x8, [sp, #216]
	ldr	x8, [sp, #64]
	ldr	x8, [x19, x8]
	str	x8, [sp, #224]
	ldr	x8, [x19, x24]
	str	x8, [sp, #232]
	ldr	x8, [sp, #56]
	ldr	x8, [x19, x8]
	str	x8, [sp, #240]
	ldr	x8, [sp, #48]
	ldr	x8, [x19, x8]
	str	x8, [sp, #248]
	ldr	x8, [sp, #40]
	ldr	x8, [x19, x8]
	str	x8, [sp, #256]
	ldr	x8, [sp, #32]
	ldr	x8, [x19, x8]
	str	x8, [sp, #264]
	ldr	x8, [x19, x23]
	str	x8, [sp, #272]
	ldr	x8, [x19, x27]
	str	x8, [sp, #280]
	ldr	x8, [x19, x26]
	str	x8, [sp, #288]
	ldr	x8, [x19, x28]
	str	x8, [sp, #296]
	adrp	x8, #2117632
	ldr	x0, [x8, #2592]
	adrp	x8, #2093056
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #200
	mov	w3, #13
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2093056
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #240
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L223310
	mov	x23, x0
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
L2232b4:
	mov	x26, #0
L2232b8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L2232d0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2232d0:
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x26, lsl #3]
	ldr	x0, [x19, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L2232b8
	add	x2, sp, #112
	sub	x3, x29, #240
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L2232b4
L223310:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L223320:
	ldur	x8, [x29, #-112]
	adrp	x9, #1740800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L223360
	mov	x0, x19
	add	sp, sp, #448
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L223360:
	bl	imp___stack_chk_fail

// @function 2235a8 CLDVerifyWindow -layoutSubviews v16@0:8
CLDVerifyWindow_layoutSubviews_2235a8:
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
	adrp	x8, #1740800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #2121728
	ldr	x8, [x8, #1680]
	stp	x0, x8, [sp, #64]
	adrp	x8, #2097152
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #64
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2093056
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #2125824
	ldrsw	x8, [x8, #784]
	ldr	x0, [x19, x8]
	adrp	x8, #2093056
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-16.00000000
	fadd	d9, d9, d0
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d10, d9, d0
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d0, d9, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	adrp	x8, #2125824
	ldrsw	x8, [x8, #792]
	ldr	x0, [x19, x8]
	mov	x8, #4629700416936869888
	fmov	d2, x8
	fmov	d1, #12.00000000
	fmov	d3, #4.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldrsw	x8, [x8, #800]
	ldr	x0, [x19, x8]
	mov	x8, #4629981891913580544
	fmov	d1, x8
	fmov	d11, #20.00000000
	fmov	d3, #30.00000000
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldrsw	x21, [x8, #804]
	ldr	x0, [x19, x21]
	adrp	x8, #2097152
	ldr	x22, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4641240890982006784
	fmov	d1, x8
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	v12.16b, v1.16b
	ldr	x0, [x19, x21]
	nop
	ldr	d13, #250448
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #14.00000000
	fadd	d0, d12, d0
	fadd	d11, d0, d13
	adrp	x8, #2125824
	ldrsw	x23, [x8, #808]
	ldr	x0, [x19, x23]
	adrp	x8, #2097152
	ldr	x21, [x8, #1464]  // sel isHidden
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22375c
	ldr	x0, [x19, x23]
	mov	x8, #4630263366890291200
	fmov	d3, x8
	fmov	d0, #20.00000000
	mov	x1, x20
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #4631952216750555136
	fmov	d0, x8
	fadd	d11, d11, d0
L22375c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2125824
	ldrsw	x8, [x8, #812]
	ldr	x9, [x19, x8]
	adrp	x8, #2125824
	ldrsw	x8, [x8, #816]
	ldr	x8, [x19, x8]
	stp	x9, x8, [sp, #80]
	adrp	x8, #2125824
	ldrsw	x8, [x8, #820]
	ldr	x9, [x19, x8]
	adrp	x8, #2125824
	ldrsw	x8, [x8, #824]
	ldr	x8, [x19, x8]
	stp	x9, x8, [sp, #96]
	adrp	x8, #2117632
	ldr	x0, [x8, #2592]
	adrp	x8, #2093056
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2093056
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #112
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L223890
	mov	x25, x0
	ldr	x8, [sp, #16]
	ldr	x27, [x8]
	mov	x8, #4636737291354636288
	fmov	d12, x8
	fmov	d13, #20.00000000
	fmov	d15, #6.00000000
L223804:
	mov	x28, #0
L223808:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L223820
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L223820:
	ldr	x8, [sp, #8]
	ldr	x26, [x8, x28, lsl #3]
	mov	x0, x26
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	mov	v14.16b, v1.16b
	mov	x0, x26
	mov	x1, x20
	mov	v0.16b, v13.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	fadd	d0, d14, d15
	fadd	d11, d11, d0
	add	x28, x28, #1
	cmp	x28, x25
	b.lo	L223808
	mov	x2, sp
	add	x3, sp, #112
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L223804
L223890:
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, #10.00000000
	fadd	d11, d11, d0
	adrp	x8, #2125824
	ldrsw	x8, [x8, #828]
	ldr	x0, [x19, x8]
	mov	x8, #4631952216750555136
	fmov	d3, x8
	fmov	d12, #20.00000000
	mov	x1, x20
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fadd	d11, d11, d0
	fmov	d0, #-8.00000000
	fadd	d0, d10, d0
	fmov	d1, #0.50000000
	fmul	d13, d0, d1
	adrp	x8, #2125824
	ldrsw	x22, [x8, #836]
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22392c
	ldr	x0, [x19, x22]
	mov	x8, #4631389266797133824
	fmov	d3, x8
	fmov	d0, #20.00000000
	mov	x1, x20
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #4632515166703976448
	fmov	d0, x8
	fadd	d11, d11, d0
L22392c:
	adrp	x8, #2125824
	ldrsw	x8, [x8, #832]
	ldr	x0, [x19, x8]
	mov	x8, #4631389266797133824
	fmov	d10, x8
	mov	x1, x20
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d0, d13, d12
	fmov	d12, #8.00000000
	fadd	d0, d0, d12
	adrp	x8, #2125824
	ldrsw	x8, [x8, #840]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v1.16b, v11.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d10, d11, d10
	adrp	x8, #2097152
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x19
	bl	imp_objc_msgSend
	fmax	d0, d2, d12
	fmov	d1, #16.00000000
	fadd	d3, d10, d1
	fsub	d1, d8, d3
	fsub	d1, d1, d0
	adrp	x8, #2125824
	ldrsw	x8, [x8, #788]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v0.16b, v12.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	ldr	x1, [x8, #2816]  // sel setProgress:
	fmov	d0, #-1.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-160]
	adrp	x9, #1740800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L223a24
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
L223a24:
	bl	imp___stack_chk_fail

// @function 223a28 CLDVerifyWindow -setProgress: v24@0:8d16
CLDVerifyWindow_setProgress__223a28:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	fmov	d8, xzr
	fcmp	d0, #0.0
	b.lt	L223a5c
	adrp	x8, #4349952
	str	d0, [x8, #216]
	nop
	ldr	d8, #248784
L223a5c:
	adrp	x8, #2125824
	ldrsw	x8, [x8, #788]
	ldr	x0, [x19, x8]
	adrp	x8, #2093056
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x0, [x8, #2744]
	adrp	x8, #1740800
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #248756
	str	d0, [sp, #8]
	adr	x8, #68
	nop
	adrp	x9, #1740800
	add	x9, x9, #3360
	stp	x8, x9, [sp, #16]
	str	x19, [sp, #32]
	str	d2, [sp, #40]
	adrp	x8, #2097152
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	mov	x2, sp
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #96
	ret

// @function 223b10 CLDVerifyWindow -present v16@0:8
CLDVerifyWindow_present_223b10:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #608
	mov	x20, x0
	add	x9, sp, #192
	adrp	x8, #1740800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	movi	v0.16b, #0
	stp	q0, q0, [x9, #64]
	stp	q0, q0, [x9, #96]
	adrp	x8, #2117632
	ldr	x0, [x8, #2992]
	adrp	x8, #2097152
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2093056
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	sub	x3, x29, #232
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L223ec4
	mov	x25, x0
	str	x20, [sp]
	mov	x20, #0
	ldr	x8, [sp, #272]
	ldr	x24, [x8]
	adrp	x27, #2117632
	adrp	x26, #2097152
	stp	x24, x21, [sp, #8]
L223bd8:
	mov	x23, #0
	adrp	x8, #2093056
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x25, x8, [sp, #40]
	adrp	x8, #2097152
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #24]
L223bfc:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L223c14
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L223c14:
	ldr	x8, [sp, #264]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L223d18
	add	x8, sp, #192
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8]
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #192
	add	x3, sp, #328
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L223d04
	mov	x28, x0
	ldr	x8, [sp, #208]
	ldr	x24, [x8]
L223c88:
	mov	x25, #0
	ldr	x19, [x26, #968]
L223c90:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L223ca8
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L223ca8:
	ldr	x8, [sp, #200]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L223cd8
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L223cd8:
	add	x25, x25, #1
	cmp	x25, x28
	b.lo	L223c90
	add	x2, sp, #192
	add	x3, sp, #328
	mov	x0, x27
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L223c88
L223d04:
	mov	x0, x27
	bl	imp_objc_release
	ldp	x24, x21, [sp, #8]
	ldp	x28, x25, [sp, #32]
	adrp	x27, #2117632
L223d18:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L223bfc
	add	x2, sp, #256
	sub	x3, x29, #232
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L223bd8
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L223ecc
	adrp	x0, #4349952
	add	x0, x0, #208
	ldr	x22, [sp]
	mov	x1, x22
	bl	imp_objc_storeWeak
	adrp	x8, #2093056
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x22
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2101248
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2097152
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldrsw	x8, [x8, #784]
	ldr	x0, [x22, x8]
	adrp	x8, #2097152
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #2125824
	ldrsw	x19, [x8, #788]
	ldr	x0, [x22, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fadd	d1, d3, d0
	add	x8, sp, #144
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x22, x19]
	ldp	q0, q1, [sp, #144]
	stp	q0, q1, [sp, #96]
	ldr	q0, [sp, #176]
	str	q0, [sp, #128]
	adrp	x8, #2093056
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #96
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldr	x0, [x8, #2744]
	adrp	x8, #1740800
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #247788
	adr	x8, #176
	nop
	adrp	x9, #1740800
	add	x9, x9, #2368
	str	d0, [sp, #64]
	stp	x8, x9, [sp, #72]
	str	x22, [sp, #88]
	adrp	x8, #2093056
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #247800
	nop
	ldr	d2, #248128
	nop
	ldr	d3, #247704
	fmov	d1, xzr
	add	x3, sp, #56
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	bl	sub_221468
	cbz	w0, L223ec0
	adrp	x8, #2117632
	ldr	x1, [x8, #1608]  // sel showVerified
	mov	x0, x22
	bl	imp_objc_msgSend
L223ec0:
	mov	x21, x20
L223ec4:
	mov	x0, x21
	bl	imp_objc_release
L223ecc:
	ldur	x8, [x29, #-104]
	adrp	x9, #1740800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L223f04
	add	sp, sp, #608
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L223f04:
	bl	imp___stack_chk_fail

// @function 223f84 CLDVerifyWindow -dismiss v16@0:8
CLDVerifyWindow_dismiss_223f84:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x0, #4349952
	add	x0, x0, #208
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x19
	b.ne	L223fc8
	adrp	x0, #4349952
	add	x0, x0, #208
	mov	x1, #0
	bl	imp_objc_storeWeak
L223fc8:
	adrp	x8, #2117632
	ldr	x0, [x8, #2744]
	adrp	x8, #1740800
	ldr	x8, [x8, #768]
	stp	x19, x8, [sp, #32]
	nop
	ldr	d0, #247392
	str	d0, [sp, #48]
	adr	x9, #216
	nop
	adrp	x10, #1740800
	add	x10, x10, #2368
	stp	x9, x10, [sp, #56]
	str	x19, [sp, #72]
	str	x8, [sp]
	adr	x8, #348
	nop
	adrp	x9, #1736704
	add	x9, x9, #3584
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	adrp	x8, #2093056
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	nop
	ldr	d0, #247600
	add	x2, sp, #40
	mov	x3, sp
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x20, [x8, #120]  // sel done
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L2240ac
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2121728
	ldrsw	x8, [x8, #844]
	ldrb	w1, [x19, x8]
	ldr	x8, [x20, #16]
	mov	x0, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
L2240ac:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret

// @function 224170 CLDVerifyWindow -relayout v16@0:8
CLDVerifyWindow_relayout_224170:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2113536
	ldr	x8, [x8, #2744]
	adrp	x9, #1736704
	ldr	x9, [x9, #768]
	str	x9, [sp, #8]
	nop
	ldr	d0, #246956
	adr	x9, #64
	nop
	adrp	x10, #1736704
	add	x10, x10, #2368
	str	d0, [sp, #16]
	stp	x9, x10, [sp, #24]
	str	x0, [sp, #40]
	adrp	x9, #2093056
	ldr	x1, [x9, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #8
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 224210 CLDVerifyWindow -showVerified v16@0:8
CLDVerifyWindow_showVerified_224210:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #1736704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #844]
	mov	w9, #1
	strb	w9, [x0, x8]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #848]
	strb	wzr, [x0, x8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #812]
	ldr	x9, [x0, x8]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #816]
	ldr	x8, [x0, x8]
	stp	x9, x8, [sp, #80]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #820]
	ldr	x9, [x0, x8]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #824]
	str	x0, [sp, #8]
	ldr	x8, [x0, x8]
	stp	x9, x8, [sp, #96]
	adrp	x8, #2113536
	ldr	x0, [x8, #2592]
	adrp	x8, #2088960
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22437c
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x27, #2093056
	adrp	x28, #2093056
L224300:
	mov	x19, #0
	ldr	x23, [x27, #1400]
	ldr	x24, [x28, #3176]
L22430c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L224324
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L224324:
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L224350
	mov	x0, x25
	mov	x1, x24
	mov	w2, #2
	bl	imp_objc_msgSend
L224350:
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L22430c
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L224300
L22437c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1867776  // str "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d"
	add	x0, x0, #288
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2121728
	ldrsw	x8, [x8, #800]
	ldr	x19, [sp, #8]
	ldr	x0, [x19, x8]
	adrp	x8, #2088960
	ldr	x21, [x8, #3192]  // sel setText:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #1974272  // str "\u0422\u0435\u043f\u0435\u0440\u044c \u043c\u043e\u0436\u043d\u043e \u043c\u0435\u043d\u044f\u0442\u044c \u0446\u0432\u0435\u0442 \u043d\u0438\u043a\u0430, \u0431\u0435\u0439\u0434\u0436\u0438 \u0438 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442\u044b."
	add	x0, x0, #2080
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2121728
	ldrsw	x8, [x8, #804]
	ldr	x0, [x19, x8]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2121728
	ldrsw	x8, [x8, #828]
	ldr	x20, [x19, x8]
	adrp	x0, #1835008  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2121728
	ldrsw	x8, [x8, #832]
	ldr	x0, [x19, x8]
	adrp	x8, #2088960
	ldr	x20, [x8, #3160]  // sel setHidden:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2121728
	ldrsw	x8, [x8, #836]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2101248
	ldr	x1, [x8, #2816]  // sel setProgress:
	fmov	d0, #1.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2113536
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x19
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-96]
	adrp	x9, #1736704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2244d8
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L2244d8:
	bl	imp___stack_chk_fail

// @function 2244dc CLDVerifyWindow -fail:message: v32@0:8@16@24
CLDVerifyWindow_fail_message__2244dc:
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
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2121728
	ldrsw	x8, [x8, #848]
	strb	wzr, [x20, x8]
	adrp	x8, #2093056
	ldr	x1, [x8, #3176]  // sel setState:
	mov	x0, x19
	mov	w2, #3
	bl	imp_objc_msgSend
	cbz	x21, L224568
	adrp	x8, #2097152
	ldr	x1, [x8, #3680]  // sel detail
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L224568:
	adrp	x8, #2121728
	ldrsw	x24, [x8, #828]
	ldr	x22, [x20, x24]
	adrp	x0, #1974272  // str "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	adrp	x8, #2093056
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x24]
	adrp	x8, #2093056
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2113536
	ldr	x0, [x8, #3240]
	adrp	x8, #2088960
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 224634 CLDVerifyWindow -primaryTap v16@0:8
CLDVerifyWindow_primaryTap_224634:
	adrp	x8, #2121728
	ldrsw	x8, [x8, #844]
	ldrb	w8, [x0, x8]
	cbz	w8, L224650
	adrp	x8, #2105344
	ldr	x1, [x8, #2360]  // sel dismiss
	b	imp_objc_msgSend
L224650:
	adrp	x8, #2121728
	ldrsw	x8, [x8, #848]
	ldrb	w8, [x0, x8]
	cbz	w8, L224664
	ret
L224664:
	adrp	x8, #2113536
	ldr	x1, [x8, #1624]  // sel run
	b	imp_objc_msgSend

// @function 224670 CLDVerifyWindow -run v16@0:8
CLDVerifyWindow_run_224670:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x20, x0
	adrp	x8, #1736704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #848]
	mov	w9, #1
	strb	w9, [x0, x8]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #852]
	str	wzr, [x0, x8]
	adrp	x8, #2121728
	ldrsw	x19, [x8, #828]
	ldr	x0, [x0, x19]
	adrp	x8, #2093056
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #2093056
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #812]
	stp	x8, x20, [sp]
	ldr	x9, [x20, x8]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #816]
	ldr	x8, [x20, x8]
	stp	x9, x8, [sp, #128]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #820]
	ldr	x9, [x20, x8]
	adrp	x8, #2121728
	ldrsw	x8, [x8, #824]
	ldr	x8, [x20, x8]
	stp	x9, x8, [sp, #144]
	adrp	x8, #2113536
	ldr	x0, [x8, #2592]
	adrp	x8, #2088960
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #128
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #160
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L224834
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x28, [x8]
	adrp	x27, #2088960
L224790:
	mov	x19, #0
	adrp	x8, #2093056
	ldr	x22, [x8, #3176]  // sel setState:
	adrp	x8, #2097152
	ldr	x24, [x8, #3680]  // sel detail
	ldr	x25, [x27, #3192]
L2247a8:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L2247c0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2247c0:
	ldr	x8, [sp, #72]
	ldr	x26, [x8, x19, lsl #3]
	mov	x0, x26
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L2247a8
	add	x2, sp, #64
	add	x3, sp, #160
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L224790
	b	L22483c
L224834:
	adrp	x8, #2093056
	ldr	x22, [x8, #3176]  // sel setState:
L22483c:
	mov	x0, x20
	bl	imp_objc_release
	ldp	x8, x19, [sp]
	ldr	x0, [x19, x8]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2101248
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #245524
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2113536
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x19
	bl	imp_objc_msgSend
	add	x0, sp, #56
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #1736704
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #245156
	str	d0, [sp, #24]
	adr	x8, #728
	nop
	adrp	x9, #1826816
	add	x9, x9, #1584
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x19, x8, #32
	add	x1, sp, #56
	mov	x0, x19
	bl	imp_objc_copyWeak
	add	x0, sp, #16
	bl	sub_224940
	mov	x0, x19
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-96]
	adrp	x9, #1736704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22491c
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L22491c:
	bl	imp___stack_chk_fail
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 224cb4 CLDVerifyWindow -post: v24@0:8@16
CLDVerifyWindow_post__224cb4:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #480
	str	x0, [sp, #104]
	adrp	x8, #1736704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #112]
	adrp	x8, #2113536
	ldr	x0, [x8, #2872]
	adrp	x8, #2093056
	ldr	x1, [x8, #336]  // sel date
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x0, [x8, #2568]
	adrp	x8, #2088960
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1974272  // str "verify.posts"
	add	x2, x2, #2912
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x0, [x8, #2784]
	adrp	x8, #2088960
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	adrp	x8, #2113536
	ldr	x0, [x8, #2592]
	adrp	x8, #2088960
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	adrp	x8, #1736704
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	str	x19, [sp, #96]
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #256
	str	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L224ee4
	mov	x21, x0
	ldr	x8, [sp, #288]
	ldr	x19, [x8]
	adrp	x22, #2088960
	nop
	ldr	d9, #243928
L224e44:
	mov	x26, #0
	adrp	x8, #2093056
	ldr	x28, [x8, #648]  // sel doubleValue
	adrp	x8, #2088960
	ldr	x24, [x8, #2832]  // sel respondsToSelector:
	ldr	x25, [x22, #3936]
L224e5c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L224e74
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L224e74:
	ldr	x8, [sp, #280]
	ldr	x27, [x8, x26, lsl #3]
	mov	x0, x27
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	cbz	w0, L224eb8
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	fcmp	d0, d9
	b.pl	L224eb8
	mov	x0, x23
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
L224eb8:
	add	x26, x26, #1
	cmp	x26, x21
	b.lo	L224e5c
	add	x2, sp, #272
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L224e44
L224ee4:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x21, [x8, #3520]  // sel count
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L224f60
	adrp	x8, #2093056
	ldr	x1, [x8, #1448]  // sel lastObject
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	fsub	d8, d8, d0
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #10.00000000
	fcmp	d8, d0
	b.pl	L224f60
	adrp	x0, #1974272  // str "\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u0441 \u043a\u043e\u0434\u043e\u043c \u0442\u043e\u043b\u044c\u043a\u043e \u0447\u0442\u043e \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d. \u041f\u043e\u0434\u043e\u0436\u0434\u0438 \u043f\u0430\u0440\u0443 \u0441\u0435\u043a\u0443\u043d\u0434."
	add	x0, x0, #2944
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L224f64
L224f60:
	mov	x20, #0
L224f64:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	adrp	x25, #2121728
	ldr	x22, [sp, #112]
	cbz	x20, L224fa0
	ldrsw	x8, [x25, #816]
	ldr	x0, [sp, #104]
	ldr	x2, [x0, x8]
	adrp	x8, #2113536
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x3, x20
	bl	imp_objc_msgSend
	b	L225590
L224fa0:
	adrp	x8, #2113536
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #1974272  // str "verify.aweme"
	add	x2, x2, #2144
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x27, #2113536
	ldr	x0, [x27, #2632]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbz	w0, L225018
	adrp	x8, #2084864
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x26
	bl	imp_objc_msgSend
	cbnz	x0, L225054
L225018:
	bl	sub_225898
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x26, x24
L225054:
	adrp	x28, #2109440
	ldrsw	x19, [x25, #816]
	ldr	x25, [sp, #104]
	ldr	x0, [x25, x19]
	adrp	x8, #2088960
	ldr	x1, [x8, #3176]  // sel setState:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #1970176  // str "\u043f\u043e\u0434 \u043e\u0434\u043d\u0438\u043c \u0438\u0437 \u0432\u0438\u0434\u0435\u043e \u0430\u0432\u0442\u043e\u0440\u0430 SkyTok"
	add	x0, x0, #2176
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x25, x19]
	adrp	x8, #2093056
	ldr	x1, [x8, #3680]  // sel detail
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x25
	bl	imp_objc_msgSend
	add	x0, sp, #176
	mov	x1, x25
	bl	imp_objc_initWeak
	adrp	x8, #1970176  // str "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0430\u044e \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0432 SkyTok: %@"
	add	x8, x8, #3648
	adrp	x9, #1970176  // str "SkyTok, \u044d\u0442\u043e \u044f: %@"
	add	x9, x9, #3680
	adrp	x10, #1970176  // str "\u041c\u043e\u0439 \u043a\u043e\u0434 \u0434\u043b\u044f SkyTok: %@"
	add	x10, x10, #3712
	adrp	x11, #1970176  // str "\u0412\u0435\u0440\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u044f SkyTok %@"
	add	x11, x11, #3744
	stp	x8, x9, [x29, #-256]
	adrp	x8, #1970176  // str "\u041a\u043e\u0434 SkyTok %@"
	add	x8, x8, #3776
	adrp	x9, #1970176  // str "%@ \u0434\u043b\u044f SkyTok"
	add	x9, x9, #3808
	stp	x10, x11, [x29, #-240]
	stp	x8, x9, [x29, #-224]
	ldr	x23, [x28, #2592]
	adrp	x8, #2084864
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	sub	x2, x29, #256
	mov	x0, x23
	mov	x1, x24
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x24, [x27, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_arc4random_uniform
	mov	w2, w0
	adrp	x8, #2084864
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x25, [sp]
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1732608
	ldr	x8, [x8, #768]
	str	x8, [sp, #128]
	nop
	ldr	d9, #242796
	str	d9, [sp, #136]
	adr	x8, #2116
	nop
	adrp	x9, #1822720
	add	x9, x9, #1632
	stp	x8, x9, [sp, #144]
	add	x8, sp, #128
	add	x19, x8, #40
	add	x1, sp, #176
	mov	x0, x19
	bl	imp_objc_copyWeak
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #160]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x27, x0
	add	x0, sp, #128
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x0, #1581056
	add	x0, x0, #3226
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x0, #1581056
	add	x0, x0, #3253
	bl	imp_objc_getClass
	str	x0, [sp, #104]
	adrp	x0, #1970176  // str "commentItemWithModel:completion:"
	add	x0, x0, #3360
	bl	imp_NSSelectorFromString
	str	x0, [sp, #96]
	ldr	x8, [sp, #104]
	cbz	x8, L22551c
	ldp	x1, x0, [sp, #96]
	bl	imp_class_getClassMethod
	cbz	x21, L22551c
	cbz	x0, L22551c
	bl	imp_method_getNumberOfArguments
	cmp	w0, #4
	b.ne	L22551c
	adrp	x8, #2109440
	ldr	x23, [x8, #1664]  // sel setContent:
	adrp	x8, #2101248
	ldr	x24, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L22551c
	adrp	x0, #1970176  // str "setAwemeID:"
	add	x0, x0, #3392
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L22551c
	adrp	x8, #2084864
	ldr	x1, [x8, #3184]  // sel new
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	str	x19, [sp, #32]
	adrp	x0, #1970176  // str "setAwemeID:"
	add	x0, x0, #3392
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	str	x21, [sp, #24]
	add	x8, sp, #240
	stp	xzr, x8, [sp, #240]
	nop
	ldr	d0, #243148
	str	d0, [sp, #256]
	strb	wzr, [sp, #264]
	adrp	x9, #1732608
	ldr	x9, [x9, #768]
	str	x9, [sp, #184]
	adr	x9, #10868
	nop
	str	d9, [sp, #192]
	adrp	x10, #1822720
	add	x10, x10, #1904
	stp	x9, x10, [sp, #200]
	str	x8, [sp, #232]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #216]
	str	x25, [sp, #16]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #224]
	adrp	x8, #2109440
	ldr	x0, [x8, #2872]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #1970176  // str "verify.posts"
	add	x2, x2, #2912
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	ldr	x0, [x28, #2592]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	adrp	x8, #1732608
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x21, x8, ne
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #272
	sub	x3, x29, #256
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x21, x19, [sp, #56]
	stp	x27, x26, [sp, #72]
	cbz	x0, L2255e0
	ldr	x8, [sp, #288]
	ldr	x21, [x8]
	nop
	ldr	d10, #242348
L225470:
	mov	x19, #0
	adrp	x8, #2088960
	ldr	x26, [x8, #648]  // sel doubleValue
	adrp	x8, #2084864
	ldr	x27, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x25, [x8, #3936]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L225494:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L2254ac
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L2254ac:
	ldr	x8, [sp, #280]
	ldr	x28, [x8, x19, lsl #3]
	mov	x0, x28
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L2254f0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	fcmp	d0, d10
	b.pl	L2254f0
	mov	x0, x23
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
L2254f0:
	add	x19, x19, #1
	cmp	x22, x19
	b.ne	L225494
	add	x2, sp, #272
	sub	x3, x29, #256
	mov	x0, x24
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L225470
	b	L2255e8
L22551c:
	adrp	x0, #1970176  // str "\u0412 \u044d\u0442\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0438 TikTok \u043c\u043e\u0434 \u043d\u0435 \u0443\u043c\u0435\u0435\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438 \u0441\u0430\u043c. \u041d\u0430\u043f\u0438\u0448\u0438 \u043a\u043e\u0434 \u0432\u0440\u0443\u0447\u043d\u0443\u044e."
	add	x0, x0, #3424
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x8, [x25, #16]
	mov	x0, x25
	mov	w1, #0
	mov	x2, #0
	mov	x3, x23
	blr	x8
L225548:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	add	x0, sp, #176
	bl	imp_objc_destroyWeak
	mov	x0, x26
	bl	imp_objc_release
L225590:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1732608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L225748
	add	sp, sp, #480
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L2255e0:
	adrp	x8, #2084864
	ldr	x25, [x8, #3936]  // sel addObject:
L2255e8:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x0, [x8, #2576]
	adrp	x8, #2084864
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x27, x26, [sp, #72]
	ldp	x21, x19, [sp, #56]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #1970176  // str "verify.posts"
	add	x3, x3, #2912
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x0, sp, #184
	bl	imp_objc_retainBlock
	mov	x21, x0
	ldp	x1, x0, [sp, #96]
	ldr	x23, [sp, #24]
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, #0
	mov	x1, #54784
	movk	x1, #32273, lsl #16
	movk	x1, #3, lsl #32
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #1732608
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-256]
	stur	d9, [x29, #-248]
	adr	x8, #11712
	nop
	adrp	x9, #1818624
	add	x9, x9, #816
	stp	x8, x9, [x29, #-240]
	add	x8, sp, #240
	stur	x8, [x29, #-216]
	mov	x0, x19
	bl	imp_objc_retain
	stur	x0, [x29, #-224]
	adrp	x1, #1732608
	ldr	x1, [x1, #808]
	sub	x2, x29, #256
	mov	x0, x21
	bl	imp_dispatch_after
	ldur	x0, [x29, #-224]
	bl	imp_objc_release
	ldr	x22, [sp, #112]
	ldr	x19, [sp, #32]
L22571c:
	add	x0, sp, #184
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	add	x0, sp, #240
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x25, [sp, #16]
	b	L225548
L225748:
	bl	imp___stack_chk_fail
	mov	x21, x0
	cmp	w1, #1
	b.ne	L225870
	mov	x0, x21
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #248]
	mov	w9, #1
	strb	w9, [x8, #24]
	adrp	x0, #1970176  // str "TikTok \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439."
	add	x0, x0, #3456
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #64]
	ldr	x8, [x0, #16]
	mov	w1, #0
	mov	x2, #0
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldr	x22, [sp, #112]
	ldp	x23, x19, [sp, #24]
	ldp	x27, x26, [sp, #72]
	b	L22571c
	mov	x21, x0
	bl	imp_objc_end_catch
	b	L225870
	mov	x23, x21
	mov	x21, x0
	cmp	w1, #1
	b.ne	L22587c
	mov	x0, x21
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #1970176  // str "TikTok \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439."
	add	x0, x0, #3456
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x25
	ldr	x8, [x25, #16]
	mov	w1, #0
	mov	x2, #0
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldr	x22, [sp, #112]
	ldr	x19, [sp, #32]
	b	L225548
	mov	x21, x0
	bl	imp_objc_end_catch
	b	L22587c
	b	L22586c
	b	L22586c
	mov	x21, x0
	b	L225884
	str	x19, [sp, #32]
	mov	x21, x0
	b	L22587c
L22586c:
	mov	x21, x0
L225870:
	add	x0, sp, #240
	mov	w1, #8
	bl	imp__Block_object_dispose
L22587c:
	ldr	x0, [sp, #32]
	bl	imp_objc_destroyWeak
L225884:
	add	x0, sp, #176
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 225ba8 CLDVerifyWindow -checkSoon: v24@0:8d16
CLDVerifyWindow_checkSoon__225ba8:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v0.16b
	mov	x1, x0
	add	x0, sp, #40
	bl	imp_objc_initWeak
	nop
	ldr	d0, #241064
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1732608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #240200
	str	d0, [sp, #8]
	adr	x8, #96
	nop
	adrp	x9, #1732608
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #1732608
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x19
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #96
	ret

// @function 226280 CLDVerifyWindow -tgTap v16@0:8
CLDVerifyWindow_tgTap_226280:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2113536
	ldrsw	x8, [x8, #848]
	ldrb	w9, [x0, x8]
	cbnz	w9, L22630c
	mov	x1, x0
	mov	w9, #1
	strb	w9, [x0, x8]
	sub	x0, x29, #24
	bl	imp_objc_initWeak
	adrp	x8, #1728512
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #238460
	str	d0, [sp, #8]
	adr	x8, #112
	nop
	adrp	x9, #1818624
	add	x9, x9, #1584
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	mov	x0, sp
	bl	sub_224940
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
L22630c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 226bf0 CLDVerifyWindow -manualTap v16@0:8
CLDVerifyWindow_manualTap_226bf0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x1, x0
	sub	x0, x29, #24
	bl	imp_objc_initWeak
	adrp	x8, #1728512
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #236068
	str	d0, [sp, #8]
	adr	x8, #112
	nop
	adrp	x9, #1818624
	add	x9, x9, #1584
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	mov	x0, sp
	bl	sub_224940
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 227308 CLDVerifyWindow -.cxx_destruct v16@0:8
CLDVerifyWindow__cxx_destruct_227308:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2109440
	ldrsw	x8, [x8, #856]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #840]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #836]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #832]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #828]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #824]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #820]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #816]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #812]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #808]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #804]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #800]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #796]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #792]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #788]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2109440
	ldrsw	x8, [x8, #784]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
