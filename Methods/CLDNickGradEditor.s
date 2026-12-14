// @function 1e8e40 CLDNickGradEditor -initWithNick:gradient: @32@0:8@16@24
CLDNickGradEditor_initWithNick_gradient__1e8e40:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #416
	mov	x19, x3
	mov	x20, x0
	adrp	x8, #1982464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2363392
	ldr	x8, [x8, #1632]
	stp	x20, x8, [sp, #192]
	adrp	x8, #2334720
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4644337115725824000
	fmov	d2, x8
	nop
	ldr	d3, #489604
	add	x0, sp, #192
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSendSuper2
	mov	x21, x0
	cbz	x0, L1ea054
	adrp	x8, #2359296
	ldr	x0, [x8, #2640]
	adrp	x8, #2334720
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	adrp	x8, #2334720
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2084864  // str "skytok"
	add	x8, x8, #2496
	cmp	x0, #0
	str	x22, [sp, #40]
	csel	x1, x8, x22, eq
	adrp	x8, #2367488
	ldrsw	x8, [x8, #488]
	add	x0, x21, x8
	str	x0, [sp, #88]
	bl	imp_objc_storeStrong
	adrp	x8, #2359296
	ldr	x0, [x8, #2784]
	adrp	x8, #2334720
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2367488
	ldrsw	x25, [x8, #492]
	ldr	x8, [x21, x25]
	str	x0, [x21, x25]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2338816
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2134016  // str "c"
	add	x2, x2, #4032
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2359296
	ldr	x0, [x8, #2592]
	adrp	x8, #2334720
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	str	x19, [sp, #48]
	str	x20, [sp, #112]
	tbz	w0, #0, L1e8fe8
	adrp	x2, #2134016  // str "c"
	add	x2, x2, #4032
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1e8ff8
L1e8fe8:
	adrp	x8, #1982464
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
L1e8ff8:
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #240
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e90b8
	mov	x23, x0
	ldr	x8, [sp, #144]
	ldr	x24, [x8]
L1e9034:
	mov	x19, #0
	adrp	x8, #2330624
	ldr	x26, [x8, #3936]  // sel addObject:
L1e9040:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1e9058
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1e9058:
	ldr	x8, [sp, #136]
	ldr	x0, [x8, x19, lsl #3]
	ldr	x27, [x21, x25]
	bl	sub_1ea0b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L1e9040
	add	x2, sp, #128
	sub	x3, x29, #240
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1e9034
L1e90b8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, x25]
	adrp	x8, #2330624
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x19, #2330624
	cmp	x0, #1
	b.hi	L1e9170
	adrp	x0, #2203648  // str "#7DD3FC"
	add	x0, x0, #2336
	bl	sub_1ea0b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #256]
	adrp	x0, #2203648  // str "#C084FC"
	add	x0, x0, #2368
	bl	sub_1ea0b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #264]
	adrp	x8, #2355200
	ldr	x0, [x8, #2592]
	ldr	x1, [x19, #2768]
	add	x2, sp, #256
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	ldr	x8, [x21, x25]
	str	x0, [x21, x25]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1e9170:
	ldr	x0, [x21, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #4
	ldr	x19, [sp, #48]
	b.lo	L1e91b0
	adrp	x8, #2334720
	ldr	x22, [x8, #1456]  // sel removeLastObject
L1e9190:
	ldr	x0, [x21, x25]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x21, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.hi	L1e9190
L1e91b0:
	adrp	x2, #2076672  // str "s"
	add	x2, x2, #64
	mov	x0, x19
	ldr	x23, [sp, #112]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2334720
	ldr	x22, [x8, #648]  // sel doubleValue
	adrp	x8, #2330624
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L1e9238
	adrp	x2, #2076672  // str "s"
	add	x2, x2, #64
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldrsw	x8, [x8, #496]
	add	x8, x21, x8
	str	x8, [sp, #32]
	str	d0, [x8]
	mov	x0, x19
	bl	imp_objc_release
	b	L1e9250
L1e9238:
	adrp	x8, #2363392
	ldrsw	x8, [x8, #496]
	add	x9, x21, x8
	mov	x8, #4613937818241073152
	str	x9, [sp, #32]
	str	x8, [x9]
L1e9250:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x0, [x8, #2744]
	adrp	x8, #2330624
	ldr	x19, [x8, #3184]  // sel new
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldrsw	x25, [x8, #500]
	ldr	x8, [x21, x25]
	str	x0, [x21, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x1, [x8, #3064]  // sel textPrimary
	ldr	x0, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #488384
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x21, x25]
	adrp	x8, #2330624
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #16]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, x25]
	adrp	x8, #2330624
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #16.00000000
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1978368
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	ldr	x0, [x21, x25]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, x25]
	adrp	x8, #2330624
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x21, x25]
	adrp	x8, #2330624
	ldr	x27, [x8, #3032]  // sel addSubview:
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2355200
	ldr	x0, [x8, #3496]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x23, [x8, #504]
	ldr	x8, [x21, x23]
	str	x0, [x21, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, x23]
	adrp	x8, #2338816
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, x25]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x21, x23]
	adrp	x8, #2334720
	ldr	x20, [x8]  // sel addSublayer:
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x0, [x8, #2832]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x22, [x8, #508]
	ldr	x8, [x21, x22]
	str	x0, [x21, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, x22]
	adrp	x8, #2330624
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2203648  // str "cld.nickPreview"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #2330624
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d8, #0.50000000
	fmov	d0, xzr
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #2330624
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d0, #1.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x21, x23]
	ldr	x2, [x21, x22]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	x0, [x8, #824]
	str	x24, [sp, #104]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x22, [x8, #512]
	ldr	x8, [x21, x22]
	str	x0, [x21, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	ldr	x2, [x8]
	adrp	x8, #2330624
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2080768  // str "@"
	add	x0, x0, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, x22]
	adrp	x8, #2334720
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x0, [x8, #3112]
	adrp	x8, #1978368
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #2334720
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d8, #24.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [x21, x22]
	adrp	x8, #2330624
	ldr	x1, [x8, #3056]  // sel setFont:
	str	x2, [sp, #24]
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #2355200
	ldr	x1, [x8, #216]  // sel setFontSize:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #1978368
	ldr	x8, [x8, #824]
	ldr	x2, [x8]
	ldr	x0, [x21, x22]
	adrp	x8, #2355200
	ldr	x1, [x8, #224]  // sel setAlignmentMode:
	bl	imp_objc_msgSend
	adrp	x8, #2355200
	ldr	x0, [x8, #3368]
	adrp	x8, #2334720
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #2334720
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x0, [x8, #2696]
	adrp	x8, #2330624
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x21, x22]
	adrp	x8, #2355200
	ldr	x1, [x8, #232]  // sel setForegroundColor:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1978368
	ldr	x8, [x8, #1008]
	ldr	x2, [x8]
	ldr	x0, [x21, x22]
	adrp	x8, #2355200
	ldr	x1, [x8, #240]  // sel setTruncationMode:
	bl	imp_objc_msgSend
	ldr	x2, [x21, x22]
	ldr	x0, [x21, x23]
	adrp	x8, #2334720
	ldr	x1, [x8, #4064]  // sel setMask:
	bl	imp_objc_msgSend
	adrp	x0, #2203648  // str "\u041f\u0440\u0435\u0441\u0435\u0442\u044b"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2351104
	ldr	x22, [x8, #3336]  // sel caption:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #516]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x0, [x8, #2824]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldrsw	x19, [x8, #520]
	ldr	x8, [x21, x19]
	str	x0, [x21, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, x19]
	adrp	x8, #2334720
	ldr	x1, [x8, #3320]  // sel setShowsHorizontalScrollIndicator:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x21, x19]
	adrp	x8, #2338816
	ldr	x1, [x8, #1512]  // sel setAlwaysBounceHorizontal:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x21, x19]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x0, #2203648  // str "\u0426\u0432\u0435\u0442\u0430 \u00b7 \u043d\u0430\u0436\u043c\u0438, \u0447\u0442\u043e\u0431\u044b \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c, \u0443\u0434\u0435\u0440\u0436\u0438, \u0447\u0442\u043e\u0431\u044b \u0443\u0431\u0440\u0430\u0442\u044c"
	add	x0, x0, #2464
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	str	x22, [sp, #8]
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #524]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #528]
	ldr	x8, [x21, x9]
	str	x9, [sp, #64]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x26, #0
	adrp	x8, #2355200
	ldr	x0, [x8, #2848]
	adrp	x8, #2334720
	ldr	x9, [x8, #48]  // sel buttonWithType:
	adrp	x8, #2330624
	ldr	x24, [x8, #4000]  // sel setTag:
	nop
	ldr	x23, [x8, #3128]
	adrp	x8, #2355200
	ldr	x28, [x8, #248]  // sel wellTapped:
	adrp	x8, #2334720
	ldr	x8, [x8, #80]  // sel addTarget:action:forControlEvents:
	stp	x27, x8, [sp, #112]
	adrp	x8, #2355200
	ldr	x25, [x8, #256]  // sel wellHeld:
	adrp	x8, #2334720
	ldr	x8, [x8, #3880]  // sel initWithTarget:action:
	stp	x9, x8, [sp, #72]
	adrp	x8, #2334720
	ldr	x8, [x8, #3896]  // sel addGestureRecognizer:
	str	x8, [sp, #88]
	fmov	d8, #20.00000000
	fmov	d9, #3.00000000
	adrp	x8, #2330624
	ldr	x20, [x8, #3936]  // sel addObject:
	ldr	x19, [sp, #104]
L1e97f0:
	ldr	x1, [sp, #72]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #96]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #120]
	mov	x2, x21
	mov	x3, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2355200
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	ldr	x1, [sp, #80]
	mov	x2, x21
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #88]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x27, [sp, #112]
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x8, [sp, #64]
	ldr	x0, [x21, x8]
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	add	x26, x26, #1
	adrp	x8, #2355200
	ldr	x0, [x8, #2848]
	cmp	x26, #3
	b.ne	L1e97f0
	ldr	x1, [sp, #72]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x23, [x8, #532]
	ldr	x8, [x21, x23]
	str	x0, [x21, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x21, x23]
	adrp	x8, #2355200
	ldr	x20, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #2334720
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #16.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #2146304  // str "plus"
	add	x2, x2, #2912
	mov	x0, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x1, [x8, #1176]  // sel accentPillFg
	str	x1, [sp, #72]
	ldr	x28, [sp, #56]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, x23]
	adrp	x8, #2330624
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x26, [x8, #1088]  // sel accentPillBg
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, x23]
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, x23]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #20.00000000
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2203648  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0446\u0432\u0435\u0442"
	add	x0, x0, #2496
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, x23]
	adrp	x8, #2330624
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, x23]
	adrp	x8, #2355200
	ldr	x3, [x8, #264]  // sel addTapped
	ldr	x1, [sp, #120]
	mov	x2, x21
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x2, [x21, x23]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2355200
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #272]  // sel wheelImage:
	nop
	ldr	d0, #487992
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldrsw	x24, [x8, #536]
	ldr	x8, [x21, x24]
	str	x0, [x21, x24]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, x24]
	adrp	x8, #2334720
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x20, [x21, x24]
	adrp	x8, #2355200
	ldr	x0, [x8, #3616]
	bl	imp_objc_alloc
	adrp	x8, #2355200
	ldr	x22, [x8, #280]  // sel wheelMoved:
	ldr	x19, [sp, #80]
	mov	x1, x19
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	ldr	x25, [sp, #88]
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x20, [x21, x24]
	adrp	x8, #2355200
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	mov	x1, x19
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x21, x24]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldrsw	x8, [x8, #540]
	add	x2, x21, x8
	adrp	x8, #2355200
	ldr	x1, [x8, #288]  // sel strip:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #544]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2355200
	ldr	x20, [x8, #296]  // sel mark
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #548]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #552]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x0, #2203648  // str "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u043f\u0435\u0440\u0435\u043b\u0438\u0432\u0430"
	add	x0, x0, #2528
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #556]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2359296
	ldr	x0, [x8, #464]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x0, #2203648  // str "\u0421\u0442\u043e\u0438\u0442"
	add	x0, x0, #2560
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #224]
	adrp	x0, #2203648  // str "\u041c\u0435\u0434\u043b\u0435\u043d\u043d\u043e"
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #232]
	adrp	x0, #2203648  // str "\u0421\u0440\u0435\u0434\u043d\u0435"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #240]
	adrp	x0, #2084864  // str "\u0411\u044b\u0441\u0442\u0440\u043e"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #248]
	adrp	x8, #2355200
	ldr	x0, [x8, #2592]
	adrp	x8, #2330624
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #224
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #1472]  // sel initWithItems:
	mov	x0, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldrsw	x23, [x8, #560]
	ldr	x8, [x21, x23]
	str	x0, [x21, x23]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, x23]
	adrp	x8, #2351104
	ldr	x1, [x8, #3664]  // sel setSelectedSegmentTintColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x21, x23]
	adrp	x8, #1978368
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	str	x8, [sp, #208]
	mov	x0, x28
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #216]
	adrp	x8, #2355200
	ldr	x0, [x8, #2584]
	adrp	x8, #2330624
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #216
	add	x3, sp, #208
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #3672]  // sel setTitleTextAttributes:forState:
	mov	x0, x20
	mov	x2, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #0
	ldr	x22, [sp, #32]
	ldr	d0, [x22]
	mov	w19, #2
	adrp	x20, #1200128
	add	x20, x20, #1056
	nop
	ldr	d1, #485588
L1e9e88:
	ldr	d2, [x20, x8, lsl #3]
	fabd	d2, d2, d0
	fcmp	d2, d1
	csel	x19, x8, x19, mi
	add	x8, x8, #1
	cmp	x8, #4
	b.ne	L1e9e88
	ldr	x0, [x21, x23]
	adrp	x8, #2351104
	ldr	x1, [x8, #1480]  // sel setSelectedSegmentIndex:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, x19, lsl #3]
	str	x8, [x22]
	ldr	x0, [x21, x23]
	adrp	x8, #2355200
	ldr	x3, [x8, #304]  // sel speedChanged
	ldr	x1, [sp, #120]
	mov	x2, x21
	mov	w4, #4096
	bl	imp_objc_msgSend
	ldr	x2, [x21, x23]
	mov	x0, x21
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x0, #2170880  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2355200
	ldr	x4, [x8, #312]  // sel saveTapped
	nop
	ldr	x19, [x8, #320]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #564]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2203648  // str "\u0412 \u043f\u0440\u0435\u0441\u0435\u0442\u044b"
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2355200
	ldr	x4, [x8, #328]  // sel keepTapped
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #568]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2203648  // str "\u041a\u0430\u043a \u0443 \u0437\u043d\u0430\u0447\u043a\u0430"
	add	x0, x0, #2688
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2355200
	ldr	x4, [x8, #336]  // sel resetTapped
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2363392
	ldrsw	x9, [x8, #572]
	ldr	x8, [x21, x9]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x1, [x8, #344]  // sel pickHueFromWell
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldr	x1, [x8, #352]  // sel buildPresets
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldp	x22, x19, [sp, #40]
L1ea054:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1974272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ea0ac
	mov	x0, x21
	add	sp, sp, #416
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1ea0ac:
	bl	imp___stack_chk_fail

// @function 1ea1cc CLDNickGradEditor -caption: @24@0:8@16
CLDNickGradEditor_caption__1ea1cc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x20, [x8, #2656]
	adrp	x8, #2326528
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x24, #2351104
	ldr	x0, [x24, #2640]
	adrp	x8, #2326528
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1974272
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #2326528
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2640]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	nop
	ldr	d0, #484116
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1ea344 CLDNickGradEditor -strip: @24@0:8^@16
CLDNickGradEditor_strip__1ea344:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x21, x0
	adrp	x8, #2351104
	ldr	x0, [x8, #2744]
	adrp	x8, #2326528
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2326528
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldr	x0, [x8, #2832]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2199552  // str "cld.strip"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d8, #0.50000000
	fmov	d0, xzr
	mov	x0, x22
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d0, #1.00000000
	mov	x0, x22
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2330624
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x0, [x8, #3616]
	bl	imp_objc_alloc
	adrp	x8, #2351104
	ldr	x23, [x8, #360]  // sel stripMoved:
	adrp	x8, #2330624
	ldr	x24, [x8, #3880]  // sel initWithTarget:action:
	mov	x1, x24
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2330624
	ldr	x26, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	mov	x1, x24
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19]
	str	x22, [x19]
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 1ea524 CLDNickGradEditor -mark @16@0:8
CLDNickGradEditor_mark_1ea524:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x0, [x8, #2744]
	adrp	x8, #2326528
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2334720
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d2, #22.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #11.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #3.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x26, #2351104
	ldr	x0, [x26, #2696]
	adrp	x8, #2330624
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	adrp	x8, #2326528
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	nop
	ldr	s0, #859988
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1974272
	ldr	x8, [x8, #176]
	ldp	d8, d9, [x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 1ea7a0 CLDNickGradEditor -pill:filled:action: @36@0:8@16B24:28
CLDNickGradEditor_pill_filled_action__1ea7a0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x4
	mov	x23, x3
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x21, [x8, #2640]
	adrp	x8, #2326528
	ldr	x22, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2351104
	ldr	x0, [x8, #2848]
	adrp	x8, #2330624
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1974272
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2326528
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2330624
	ldr	x25, [x8, #64]  // sel titleLabel
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	nop
	ldr	d0, #482600
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2330624
	add	x8, x8, #96
	adrp	x9, #2330624
	add	x9, x9, #1176
	cmp	w23, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	adrp	x8, #2330624
	add	x8, x8, #88
	adrp	x9, #2330624
	add	x9, x9, #1088
	csel	x24, x8, x9, ne
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x24]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #20.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2326528
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 1eaa28 CLDNickGradEditor -swatchFor: @24@0:8@16
CLDNickGradEditor_swatchFor__1eaa28:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2330624
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	x8, #4631389266797133824
	fmov	d0, x8
	fmov	d1, #24.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #1974272
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #482416
	str	d0, [sp, #16]
	adr	x8, #132
	nop
	adrp	x9, #1974272
	add	x9, x9, #3984
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #1196032
	ldr	q0, [x8, #1040]
	stur	q0, [sp, #48]
	adrp	x8, #2330624
	ldr	x21, [x8, #744]  // sel imageWithActions:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 1ead40 CLDNickGradEditor -buildPresets v16@0:8
CLDNickGradEditor_buildPresets_1ead40:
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
	sub	sp, sp, #528
	adrp	x8, #1974272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	adrp	x8, #2359296
	ldrsw	x8, [x8, #520]
	stp	x8, x0, [sp, #256]
	ldr	x0, [x0, x8]
	adrp	x8, #2330624
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2326528
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	add	x3, sp, #384
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x21, #2351104
	cbz	x0, L1eae78
	mov	x19, x0
	ldr	x8, [sp, #336]
	ldr	x27, [x8]
L1eade4:
	mov	x28, #0
	adrp	x8, #2326528
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x8, #2330624
	ldr	x24, [x8, #1248]  // sel removeFromSuperview
L1eae00:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1eae18
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1eae18:
	ldr	x8, [sp, #328]
	ldr	x25, [x8, x28, lsl #3]
	ldr	x0, [x21, #2848]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1eae4c
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
L1eae4c:
	add	x28, x28, #1
	cmp	x28, x19
	b.lo	L1eae00
	add	x2, sp, #320
	add	x3, sp, #384
	mov	x0, x20
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L1eade4
L1eae78:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x0, [x8, #2640]
	adrp	x8, #2326528
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1eb548
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_1eb5f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2330624
	ldr	x1, [x8, #2512]  // sel arrayByAddingObjectsFromArray:
	str	x22, [sp, #248]
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x19, #2326528
	ldr	x23, [x19, #3520]  // sel count
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1eb4b8
	adrp	x8, #2326528
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2330624
	ldr	x8, [x8, #48]  // sel buttonWithType:
	stp	x8, x9, [sp, #216]
	adrp	x8, #2326528
	ldr	x9, [x8, #4000]  // sel setTag:
	nop
	ldr	x8, [x8, #3064]
	str	x8, [sp, #304]
	adrp	x8, #2326528
	ldr	x8, [x8, #4024]  // sel colorWithAlphaComponent:
	stp	x8, x9, [sp, #200]
	adrp	x8, #2326528
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x9, [sp, #184]
	adrp	x8, #2326528
	ldr	x9, [x8, #2992]  // sel setCornerRadius:
	adrp	x8, #2330624
	ldr	x8, [x8, #456]  // sel objectForKeyedSubscript:
	stp	x8, x9, [sp, #168]
	adrp	x8, #2351104
	ldr	x9, [x8, #368]  // sel swatchFor:
	adrp	x8, #2326528
	ldr	x8, [x8, #3088]  // sel initWithImage:
	stp	x8, x9, [sp, #152]
	adrp	x8, #2326528
	ldr	x8, [x8, #3120]  // sel setFrame:
	str	x8, [sp, #296]
	adrp	x8, #2330624
	ldr	x9, [x8, #40]  // sel setUserInteractionEnabled:
	adrp	x8, #2326528
	ldr	x8, [x8, #3032]  // sel addSubview:
	str	x8, [sp, #312]
	adrp	x8, #2326528
	ldr	x8, [x8, #3184]  // sel new
	stp	x8, x9, [sp, #136]
	adrp	x8, #2326528
	ldr	x11, [x8, #2928]  // sel class
	adrp	x8, #2330624
	adrp	x9, #2326528
	adrp	x10, #2326528
	ldr	x10, [x10, #2936]  // sel isKindOfClass:
	stp	x10, x11, [sp, #120]
	ldr	x8, [x8, #352]
	str	x8, [sp, #40]
	adrp	x8, #1974272
	ldr	x8, [x8, #520]
	ldr	d8, [x8]
	adrp	x8, #2326528
	adrp	x10, #2326528
	adrp	x11, #2326528
	adrp	x12, #2330624
	adrp	x13, #2326528
	adrp	x14, #2347008
	adrp	x15, #2330624
	adrp	x16, #2347008
	nop
	ldr	d9, #482212
	adrp	x17, #2330624
	ldr	x9, [x9, #3192]
	ldr	x8, [x8, #3232]
	stp	x8, x9, [sp, #104]
	ldr	x9, [x10, #3056]
	ldr	x8, [x11, #3072]
	stp	x8, x9, [sp, #88]
	fmov	d10, xzr
	fmov	d12, #6.00000000
	fmov	d14, #13.00000000
	fmov	d13, #8.00000000
	ldr	x9, [x12, #3336]
	ldr	x8, [x13, #3008]
	stp	x8, x9, [sp, #72]
	ldr	x9, [x14, #3616]
	ldr	x8, [x15, #80]
	stp	x8, x9, [sp, #56]
	ldr	x9, [x16, #3624]
	ldr	x8, [x17, #3880]
	stp	x8, x9, [sp, #24]
	adrp	x8, #2326528
	ldr	x8, [x8, #3896]  // sel addGestureRecognizer:
	str	x8, [sp, #16]
	ldr	x8, [x19, #3520]
	str	x8, [sp, #48]
	mov	w25, #1
	ldr	x28, [sp, #264]
	stp	x22, x20, [sp, #232]
L1eb068:
	str	x23, [sp, #288]
	sub	x19, x25, #1
	mov	x0, x22
	ldr	x1, [sp, #224]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x21, #2848]
	ldr	x1, [sp, #216]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #208]
	str	x19, [sp, #272]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #200]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #192]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #176]
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2347008
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x19, x0
	mov	x0, x24
	ldr	x22, [sp, #312]
	mov	x23, x28
	ldr	x28, [sp, #168]
	mov	x1, x28
	adrp	x2, #2121728  // str "c"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x23, x24
	ldr	x1, [sp, #160]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #152]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x20, x28
	bl	imp_objc_release
	mov	x8, #4631389266797133824
	fmov	d2, x8
	mov	x0, x27
	ldr	x1, [sp, #296]
	mov	v0.16b, v12.16b
	mov	v1.16b, v12.16b
	fmov	d3, #24.00000000
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #144]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	mov	x1, x28
	adrp	x22, #2068480  // str "n"
	add	x22, x22, #2944
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x28, #2347008
	ldr	x0, [x28, #2632]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	str	x23, [sp, #280]
	tbz	w0, #0, L1eb28c
	mov	x0, x23
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x28, [sp, #264]
	b	L1eb2e4
L1eb28c:
	ldr	x28, [x28, #2632]
	adrp	x0, #2195456  // str "\u041c\u043e\u0439 %lu"
	add	x0, x0, #2752
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x25, [sp]
	mov	x0, x28
	ldr	x1, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x28, [sp, #264]
	bl	imp_objc_release
L1eb2e4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x20, [sp, #240]
	mov	x0, x20
	ldr	x1, [sp, #104]
	mov	v0.16b, v14.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #88]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x23, [sp, #72]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x8, #4633078116657397760
	fmov	d15, x8
	mov	x8, #4630263366890291200
	fmov	d11, x8
	fmov	d1, xzr
	mov	x0, x24
	ldr	x19, [sp, #296]
	mov	x1, x19
	mov	v0.16b, v15.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #312]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	fadd	d0, d2, d15
	fmov	d1, #12.00000000
	fadd	d15, d0, d1
	fmov	d1, xzr
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v10.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	ldp	x1, x3, [sp, #56]
	mov	x2, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #272]
	cmp	x8, x0
	b.hs	L1eb44c
	adrp	x8, #2347008
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	ldp	x1, x3, [sp, #24]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L1eb44c:
	ldr	x8, [sp, #256]
	ldr	x0, [x28, x8]
	ldr	x1, [sp, #312]
	mov	x2, x26
	bl	imp_objc_msgSend
	fadd	d0, d15, d13
	fadd	d10, d10, d0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x22, [sp, #232]
	mov	x0, x22
	ldr	x23, [sp, #48]
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x8, x25, #1
	cmp	x25, x0
	mov	x25, x8
	b.lo	L1eb068
	fmov	d0, #-8.00000000
	fadd	d0, d10, d0
	b	L1eb4c0
L1eb4b8:
	fmov	d0, #-8.00000000
	ldr	x28, [sp, #264]
L1eb4c0:
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	ldr	x8, [sp, #256]
	ldr	x0, [x28, x8]
	adrp	x8, #2326528
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	x8, #4630263366890291200
	fmov	d1, x8
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1970176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1eb544
	add	sp, sp, #528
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
L1eb544:
	bl	imp___stack_chk_fail

// @function 1ebcac CLDNickGradEditor -presetAt: @24@0:8q16
CLDNickGradEditor_presetAt__1ebcac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	bl	sub_1eb548
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_1eb5f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #2512]  // sel arrayByAddingObjectsFromArray:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	x19, #63, L1ebd50
	adrp	x8, #2322432
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, x19
	b.le	L1ebd50
	adrp	x8, #2322432
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L1ebd54
L1ebd50:
	mov	x19, #0
L1ebd54:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1ebd70 CLDNickGradEditor -presetTapped: v24@0:8@16
CLDNickGradEditor_presetTapped__1ebd70:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x0
	adrp	x8, #1970176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2326528
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2347008
	ldr	x1, [x8, #376]  // sel presetAt:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1ebfec
	adrp	x8, #2347008
	ldr	x0, [x8, #2720]
	adrp	x8, #2322432
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2347008
	ldr	x0, [x8, #2784]
	adrp	x8, #2322432
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2355200
	ldrsw	x28, [x8, #492]
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2326528
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2121728  // str "c"
	add	x2, x2, #4032
	stp	x1, x22, [sp]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2322432
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ebf20
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x21, [x8]
L1ebe9c:
	mov	x20, #0
	adrp	x8, #2322432
	ldr	x25, [x8, #3936]  // sel addObject:
L1ebea8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1ebec0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1ebec0:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x20, lsl #3]
	ldr	x26, [x19, x28]
	bl	sub_1ea0b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x24
	b.lo	L1ebea8
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1ebe9c
L1ebf20:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2355200
	ldrsw	x8, [x8, #576]
	str	xzr, [x19, x8]
	adrp	x2, #2068480  // str "s"
	add	x2, x2, #64
	ldp	x1, x22, [sp]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #0
	mov	w21, #2
	adrp	x20, #1191936
	add	x20, x20, #1056
	nop
	ldr	d0, #477144
L1ebf84:
	ldr	d1, [x20, x8, lsl #3]
	fabd	d1, d1, d8
	fcmp	d1, d0
	csel	x21, x8, x21, mi
	add	x8, x8, #1
	cmp	x8, #4
	b.ne	L1ebf84
	adrp	x8, #2355200
	ldrsw	x8, [x8, #560]
	ldr	x0, [x19, x8]
	adrp	x8, #2342912
	ldr	x1, [x8, #1480]  // sel setSelectedSegmentIndex:
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x8, [x20, x21, lsl #3]
	adrp	x9, #2355200
	ldrsw	x9, [x9, #496]
	str	x8, [x19, x9]
	adrp	x8, #2347008
	ldr	x1, [x8, #344]  // sel pickHueFromWell
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2322432
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x19
	bl	imp_objc_msgSend
L1ebfec:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1970176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ec030
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L1ec030:
	bl	imp___stack_chk_fail

// @function 1ec034 CLDNickGradEditor -presetHeld: v24@0:8@16
CLDNickGradEditor_presetHeld__1ec034:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #1400]  // sel state
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1ec184
	bl	sub_1eb548
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2318336
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	x22, #63, L1ec17c
	adrp	x8, #2318336
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ge	L1ec17c
	adrp	x8, #2342912
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2322432
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2342912
	ldr	x0, [x8, #2568]
	adrp	x8, #2318336
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #2191360  // str "nick.gradPresets"
	add	x3, x3, #2784
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x1, [x8, #352]  // sel buildPresets
	mov	x0, x20
	bl	imp_objc_msgSend
L1ec17c:
	mov	x0, x21
	bl	imp_objc_release
L1ec184:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1ec19c CLDNickGradEditor -keepTapped v16@0:8
CLDNickGradEditor_keepTapped_1ec19c:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #464
	mov	x21, x0
	adrp	x8, #1966080
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	sub_1eb548
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x0, [x8, #2784]
	adrp	x8, #2318336
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2351104
	ldrsw	x8, [x8, #492]
	str	x21, [sp, #24]
	ldr	x0, [x21, x8]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2318336
	ldr	x28, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #240
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ec2ec
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x21, [x8]
	adrp	x26, #2318336
L1ec270:
	mov	x27, #0
	ldr	x25, [x26, #3936]
L1ec278:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1ec290
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1ec290:
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x27, lsl #3]
	bl	sub_1ec630
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x24
	b.lo	L1ec278
	add	x2, sp, #96
	sub	x3, x29, #240
	mov	x0, x22
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1ec270
L1ec2ec:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2117632  // str "c"
	add	x8, x8, #4032
	stur	x20, [x29, #-256]
	adrp	x9, #2064384  // str "s"
	add	x9, x9, #64
	stp	x8, x9, [sp, #288]
	adrp	x8, #2342912
	ldr	x0, [x8, #2576]
	adrp	x8, #2351104
	ldrsw	x9, [x8, #496]
	ldr	x8, [sp, #24]
	str	x9, [sp, #16]
	ldr	d0, [x8, x9]
	adrp	x8, #2318336
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-248]
	adrp	x8, #2342912
	ldr	x0, [x8, #2584]
	adrp	x8, #2318336
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #256
	add	x3, sp, #288
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ec4b4
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
	adrp	x8, #2322432
	adrp	x9, #2322432
	adrp	x10, #2322432
	str	x28, [sp]
L1ec3c0:
	mov	x25, #0
	ldr	x26, [x8, #456]
	ldr	x27, [x9, #904]
	ldr	x28, [x10, #648]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L1ec3d8:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1ec3f0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1ec3f0:
	ldr	x8, [sp, #40]
	ldr	x19, [x8, x25, lsl #3]
	mov	x0, x19
	mov	x1, x26
	adrp	x2, #2117632  // str "c"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1ec478
	mov	x0, x19
	mov	x1, x26
	adrp	x2, #2064384  // str "s"
	add	x2, x2, #64
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldp	x9, x8, [sp, #16]
	ldr	d9, [x8, x9]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d9
	b.ne	L1ec480
	b	L1ec5cc
L1ec478:
	mov	x0, x22
	bl	imp_objc_release
L1ec480:
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	L1ec3d8
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x24
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2322432
	adrp	x9, #2322432
	adrp	x10, #2322432
	cbnz	x0, L1ec3c0
L1ec4b4:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2326528
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	mov	x0, x24
	ldr	x22, [sp, #8]
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x21, #2318336
	ldr	x1, [x21, #3520]  // sel count
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	x0, #13
	b.lo	L1ec51c
	adrp	x8, #2322432
	ldr	x19, [x8, #1456]  // sel removeLastObject
	ldr	x21, [x21, #3520]
L1ec4fc:
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.hi	L1ec4fc
L1ec51c:
	adrp	x8, #2342912
	ldr	x0, [x8, #2568]
	adrp	x8, #2318336
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #2191360  // str "nick.gradPresets"
	add	x3, x3, #2784
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x0, [x8, #3240]
	adrp	x8, #2318336
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2342912
	ldr	x1, [x8, #352]  // sel buildPresets
	ldr	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldrsw	x8, [x8, #520]
	ldr	x0, [x19, x8]
	adrp	x8, #2322432
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	adrp	x8, #1966080
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1ec5d8
L1ec5cc:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x22, [sp, #8]
L1ec5d8:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1966080
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ec62c
	add	sp, sp, #464
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1ec62c:
	bl	imp___stack_chk_fail

// @function 1ec6e8 CLDNickGradEditor -pickHueFromWell v16@0:8
CLDNickGradEditor_pickHueFromWell_1ec6e8:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2351104
	ldrsw	x21, [x8, #576]
	ldr	x22, [x0, x21]
	nop
	ldrsw	x20, [x8, #492]
	ldr	x0, [x0, x20]
	adrp	x8, #2318336
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ge	L1ec734
	ldr	x2, [x19, x21]
	b	L1ec73c
L1ec734:
	mov	x2, #0
	str	xzr, [x19, x21]
L1ec73c:
	stp	xzr, xzr, [sp, #16]
	str	xzr, [sp, #8]
	ldr	x0, [x19, x20]
	adrp	x8, #2318336
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	d0, [sp, #16]
	nop
	ldr	d1, #769956
	fcmp	d0, d1
	b.le	L1ec7a8
	ldr	x8, [sp, #24]
	adrp	x9, #2351104
	ldrsw	x9, [x9, #580]
	str	x8, [x19, x9]
L1ec7a8:
	adrp	x8, #2351104
	ldrsw	x8, [x8, #584]
	str	d0, [x19, x8]
	ldr	x8, [sp, #8]
	adrp	x9, #2351104
	ldrsw	x9, [x9, #588]
	str	x8, [x19, x9]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 1ec7d8 CLDNickGradEditor -wheelImage: @24@0:8d16
CLDNickGradEditor_wheelImage__1ec7d8:
	sub	sp, sp, #208
	stp	d15, d14, [sp, #48]
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	v9.16b, v0.16b
	adrp	x8, #2342912
	ldr	x0, [x8, #3368]
	adrp	x8, #2322432
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fmul	d0, d8, d9
	fcvtzu	x20, d0
	mul	x0, x20, x20
	mov	w1, #4
	bl	imp_calloc
	cbz	x0, L1eca40
	str	d8, [sp]
	str	x0, [sp, #8]
	lsl	x21, x20, #2
	cbz	x20, L1ec9c8
	mov	x25, #0
	ucvtf	d0, x20
	fmov	d1, #0.50000000
	fmul	d11, d0, d1
	fmov	d0, #-1.00000000
	fadd	d0, d11, d0
	fmov	d9, #1.00000000
	str	d0, [sp, #16]
	fadd	d13, d0, d9
	ldr	x8, [sp, #8]
	add	x28, x8, #3
	nop
	ldr	d14, #476324
	nop
	ldr	d15, #476092
	adrp	x19, #2342912
L1ec8ac:
	mov	x27, #0
	ucvtf	d0, x25
	fsub	d10, d0, d11
	fmul	d8, d10, d10
	adrp	x8, #2318336
	ldr	x22, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #2322432
	ldr	x23, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x26, x28
L1ec8d0:
	ucvtf	d0, x27
	fsub	d1, d0, d11
	fmul	d0, d1, d1
	fadd	d0, d8, d0
	fsqrt	d12, d0
	fcmp	d12, d13
	b.gt	L1ec9a8
	mov	v0.16b, v10.16b
	bl	imp_atan2
	fdiv	d0, d0, d14
	fadd	d1, d0, d9
	fcmp	d0, #0.0
	fcsel	d0, d1, d0, mi
	ldr	d1, [sp, #16]
	fdiv	d1, d12, d1
	fmin	d1, d1, d9
	ldr	x0, [x19, #2696]
	mov	x1, x22
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #40
	add	x3, sp, #32
	add	x4, sp, #24
	mov	x1, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	fsub	d0, d13, d12
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fmin	d0, d0, d9
	ldr	d1, [sp, #40]
	fmul	d1, d1, d15
	fmul	d1, d0, d1
	fcvtzs	w8, d1
	ldr	d1, [sp, #32]
	fmul	d1, d1, d15
	fmul	d1, d0, d1
	fcvtzs	w9, d1
	sturb	w8, [x26, #-3]
	ldr	d1, [sp, #24]
	fmul	d1, d1, d15
	fmul	d1, d0, d1
	fcvtzs	w8, d1
	sturb	w9, [x26, #-2]
	sturb	w8, [x26, #-1]
	fmul	d0, d0, d15
	fcvtzs	w8, d0
	strb	w8, [x26]
	mov	x0, x24
	bl	imp_objc_release
L1ec9a8:
	add	x27, x27, #1
	add	x26, x26, #4
	cmp	x20, x27
	b.ne	L1ec8d0
	add	x25, x25, #1
	add	x28, x28, x21
	cmp	x25, x20
	b.ne	L1ec8ac
L1ec9c8:
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	ldr	x19, [sp, #8]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x20
	mov	w3, #8
	mov	x4, x21
	mov	x5, x22
	mov	w6, #16385
	bl	imp_CGBitmapContextCreate
	cbz	x0, L1eca48
	mov	x20, x0
	bl	imp_CGBitmapContextCreateImage
	cbz	x0, L1eca50
	mov	x23, x0
	adrp	x8, #2342912
	ldr	x0, [x8, #2664]
	adrp	x8, #2334720
	ldr	x1, [x8, #408]  // sel imageWithCGImage:scale:orientation:
	mov	x2, x23
	ldr	d0, [sp]
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_CGImageRelease
	b	L1eca54
L1eca40:
	mov	x21, #0
	b	L1eca6c
L1eca48:
	mov	x21, #0
	b	L1eca5c
L1eca50:
	mov	x21, #0
L1eca54:
	mov	x0, x20
	bl	imp_CGContextRelease
L1eca5c:
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	mov	x0, x19
	bl	imp_free
L1eca6c:
	mov	x0, x21
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #208
	b	imp_objc_autoreleaseReturnValue

// @function 1ecaa0 CLDNickGradEditor -wheelMoved: v24@0:8@16
CLDNickGradEditor_wheelMoved__1ecaa0:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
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
	adrp	x8, #2351104
	ldrsw	x21, [x8, #536]
	ldr	x2, [x19, x21]
	adrp	x8, #2322432
	ldr	x1, [x8, #1368]  // sel locationInView:
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	ldr	x0, [x19, x21]
	adrp	x8, #2318336
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d10, d2, d0
	fsub	d8, d8, d10
	fsub	d9, d9, d10
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_atan2
	nop
	ldr	d1, #475680
	fdiv	d0, d0, d1
	fmov	d1, #1.00000000
	fadd	d2, d0, d1
	fcmp	d0, #0.0
	fcsel	d0, d2, d0, mi
	adrp	x8, #2351104
	ldrsw	x21, [x8, #580]
	str	d0, [x19, x21]
	fmul	d0, d8, d8
	fmul	d2, d9, d9
	fadd	d0, d0, d2
	fsqrt	d0, d0
	fmaxnm	d2, d10, d1
	fdiv	d0, d0, d2
	fmin	d0, d0, d1
	nop
	ldrsw	x23, [x8, #584]
	str	d0, [x19, x23]
	nop
	ldrsw	x24, [x8, #588]
	ldr	d0, [x19, x24]
	nop
	ldr	d1, #474084
	fcmp	d0, d1
	b.pl	L1ecb90
	mov	x8, #4607182418800017408
	str	x8, [x19, x24]
L1ecb90:
	adrp	x8, #2351104
	ldrsw	x22, [x8, #576]
	ldr	x26, [x19, x22]
	nop
	ldrsw	x25, [x8, #492]
	ldr	x0, [x19, x25]
	adrp	x8, #2318336
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.lt	L1ecbc0
	str	xzr, [x19, x22]
L1ecbc0:
	adrp	x8, #2342912
	ldr	x0, [x8, #2696]
	ldr	d0, [x19, x21]
	ldr	d1, [x19, x23]
	ldr	d2, [x19, x24]
	adrp	x8, #2318336
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x25]
	ldr	x3, [x19, x22]
	adrp	x8, #2322432
	ldr	x1, [x8, #3848]  // sel setObject:atIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.eq	L1ecc54
	adrp	x8, #2342912
	ldr	x0, [x8, #3352]
	adrp	x8, #2318336
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1ecc80
L1ecc54:
	adrp	x8, #2342912
	ldr	x0, [x8, #2720]
	adrp	x8, #2318336
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1ecc80:
	adrp	x8, #2318336
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function 1eccb4 CLDNickGradEditor -stripMoved: v24@0:8@16
CLDNickGradEditor_stripMoved__1eccb4:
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
	adrp	x8, #2318336
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2318336
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fmaxnm	d1, d2, d0
	fdiv	d1, d8, d1
	fmov	d2, xzr
	fmaxnm	d1, d1, d2
	fmin	d8, d1, d0
	adrp	x8, #2351104
	ldrsw	x23, [x8, #576]
	ldr	x22, [x20, x23]
	nop
	ldrsw	x24, [x8, #492]
	ldr	x0, [x20, x24]
	adrp	x8, #2318336
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lt	L1ecd64
	str	xzr, [x20, x23]
L1ecd64:
	nop
	ldr	d0, #473352
	fmaxnm	d2, d8, d0
	adrp	x8, #2351104
	ldrsw	x8, [x8, #588]
	str	d2, [x20, x8]
	adrp	x8, #2342912
	ldr	x0, [x8, #2696]
	adrp	x8, #2351104
	ldrsw	x8, [x8, #580]
	ldr	d0, [x20, x8]
	adrp	x8, #2351104
	ldrsw	x8, [x8, #584]
	ldr	d1, [x20, x8]
	adrp	x8, #2318336
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x24]
	ldr	x3, [x20, x23]
	adrp	x8, #2322432
	ldr	x1, [x8, #3848]  // sel setObject:atIndexedSubscript:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2322432
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.eq	L1ece1c
	adrp	x8, #2342912
	ldr	x0, [x8, #3352]
	adrp	x8, #2318336
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1ece48
L1ece1c:
	adrp	x8, #2342912
	ldr	x0, [x8, #2720]
	adrp	x8, #2318336
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1ece48:
	adrp	x8, #2318336
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 1ece7c CLDNickGradEditor -wellTapped: v24@0:8@16
CLDNickGradEditor_wellTapped__1ece7c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x2
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldrsw	x8, [x8, #576]
	str	x0, [x19, x8]
	adrp	x8, #2342912
	ldr	x1, [x8, #344]  // sel pickHueFromWell
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2342912
	ldr	x0, [x8, #2720]
	adrp	x8, #2318336
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2318336
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1ecefc CLDNickGradEditor -wellHeld: v24@0:8@16
CLDNickGradEditor_wellHeld__1ecefc:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #1400]  // sel state
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1ed038
	adrp	x8, #2351104
	ldrsw	x25, [x8, #492]
	ldr	x0, [x20, x25]
	adrp	x8, #2318336
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L1ed038
	adrp	x8, #2342912
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2322432
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [x20, x25]
	adrp	x8, #2318336
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x24, x8
	csel	x2, x24, x8, lt
	adrp	x8, #2322432
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2351104
	ldrsw	x22, [x8, #576]
	ldr	x23, [x20, x22]
	ldr	x0, [x20, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x23, x8
	csel	x8, x23, x8, lt
	str	x8, [x20, x22]
	adrp	x8, #2338816
	ldr	x1, [x8, #344]  // sel pickHueFromWell
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2314240
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x20
	bl	imp_objc_msgSend
L1ed038:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1ed054 CLDNickGradEditor -addTapped v16@0:8
CLDNickGradEditor_addTapped_1ed054:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2347008
	ldrsw	x23, [x8, #492]
	ldr	x0, [x0, x23]
	adrp	x8, #2314240
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ls	L1ed0ac
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret
L1ed0ac:
	ldr	x21, [x19, x23]
	adrp	x8, #2338816
	ldr	x22, [x8, #2696]
	adrp	x8, #2347008
	ldrsw	x8, [x8, #580]
	ldr	d0, [x19, x8]
	nop
	ldr	d1, #472728
	fadd	d0, d0, d1
	fmov	d8, #1.00000000
	mov	v1.16b, v8.16b
	bl	imp_fmod
	adrp	x8, #2314240
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	nop
	ldr	d1, #472816
	mov	x0, x22
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	mov	x1, x20
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	adrp	x9, #2347008
	ldrsw	x9, [x9, #576]
	str	x8, [x19, x9]
	adrp	x8, #2338816
	ldr	x1, [x8, #344]  // sel pickHueFromWell
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2338816
	ldr	x0, [x8, #2720]
	adrp	x8, #2314240
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2314240
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_msgSend

// @function 1ed1a0 CLDNickGradEditor -speedChanged v16@0:8
CLDNickGradEditor_speedChanged_1ed1a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2347008
	ldrsw	x8, [x8, #560]
	ldr	x0, [x0, x8]
	adrp	x8, #2334720
	ldr	x1, [x8, #1528]  // sel selectedSegmentIndex
	bl	imp_objc_msgSend
	cmp	x0, #3
	mov	w8, #3
	csel	x8, x0, x8, lt
	bic	x8, x8, x8, asr #63
	adrp	x9, #1183744
	add	x9, x9, #1056
	ldr	x8, [x9, x8, lsl #3]
	adrp	x9, #2347008
	ldrsw	x9, [x9, #496]
	str	x8, [x19, x9]
	adrp	x8, #2314240
	ldr	x1, [x8, #2872]  // sel refresh
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1ed208 CLDNickGradEditor -layoutSubviews v16@0:8
CLDNickGradEditor_layoutSubviews_1ed208:
	sub	sp, sp, #176
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	adrp	x8, #2342912
	ldr	x8, [x8, #1632]
	stp	x0, x8, [sp, #16]
	adrp	x8, #2318336
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #16
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2314240
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #2347008
	ldrsw	x8, [x8, #500]
	ldr	x0, [x19, x8]
	adrp	x8, #2314240
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x8, #4634204016564240384
	fmov	d3, x8
	fmov	d10, xzr
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-4.00000000
	fadd	d9, d8, d0
	adrp	x8, #2347008
	ldrsw	x8, [x8, #516]
	ldr	x0, [x19, x8]
	mov	x8, #4635048441494372352
	fmov	d1, x8
	fmov	d11, #2.00000000
	fmov	d12, #16.00000000
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x8, [x8, #520]
	ldr	x0, [x19, x8]
	mov	x8, #4636455816377925632
	fmov	d1, x8
	mov	x8, #4630263366890291200
	fmov	d3, x8
	fmov	d0, xzr
	mov	x1, x20
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x8, [x8, #524]
	ldr	x0, [x19, x8]
	mov	x8, #4639270566145032192
	fmov	d1, x8
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x23, #0
	adrp	x8, #2347008
	ldrsw	x28, [x8, #528]
	adrp	x8, #2314240
	ldr	x25, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x24, [x8, #3520]
	nop
	ldr	x22, [x8, #3160]
	adrp	x8, #2318336
	ldr	x26, [x8, #1464]  // sel isHidden
	adrp	x8, #2347008
	adrp	x9, #1183744
	ldr	d12, [x9, #984]
	ldrsw	x21, [x8, #492]
L1ed364:
	ldr	x0, [x19, x28]
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x19, x21]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x23, x0
	cset	w2, hs
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1ed3dc
	mov	x8, #4630826316843712512
	fmov	d2, x8
	mov	x0, x27
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v12.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x8, #4632233691727265792
	fmov	d0, x8
	fadd	d10, d10, d0
L1ed3dc:
	mov	x0, x27
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, #3
	b.ne	L1ed364
	ldr	x0, [x19, x21]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w2, hi
	adrp	x8, #2347008
	ldrsw	x21, [x8, #532]
	ldr	x0, [x19, x21]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	mov	x8, #4630826316843712512
	fmov	d11, x8
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #1183744
	ldr	d0, [x8, #992]
	fadd	d0, d8, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	adrp	x8, #2347008
	ldrsw	x8, [x8, #536]
	ldr	x0, [x19, x8]
	adrp	x8, #1183744
	ldr	d1, [x8, #1000]
	nop
	ldr	d2, #473248
	mov	x1, x20
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x21, [x8, #544]
	ldr	x0, [x19, x21]
	adrp	x8, #1183744
	ldr	d1, [x8, #1008]
	fmov	d3, #28.00000000
	fmov	d0, xzr
	mov	x1, x20
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x8, [x8, #540]
	ldr	x0, [x19, x8]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x8, [x8, #556]
	ldr	x0, [x19, x8]
	nop
	ldr	d1, #767288
	fmov	d0, #2.00000000
	fmov	d3, #16.00000000
	mov	x1, x20
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x8, [x8, #560]
	ldr	x0, [x19, x8]
	adrp	x8, #1183744
	ldr	d1, [x8, #1016]
	mov	x8, #4629700416936869888
	fmov	d3, x8
	fmov	d0, xzr
	mov	x1, x20
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	fmov	d0, #-16.00000000
	fadd	d0, d8, d0
	fmov	d1, #3.00000000
	adrp	x8, #2347008
	ldrsw	x8, [x8, #564]
	ldr	x0, [x19, x8]
	fdiv	d8, d0, d1
	adrp	x8, #1183744
	ldr	d9, [x8, #1024]
	fmov	d0, xzr
	mov	x1, x20
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fadd	d10, d8, d0
	adrp	x8, #2347008
	ldrsw	x8, [x8, #568]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fadd	d0, d10, d10
	adrp	x8, #2347008
	ldrsw	x8, [x8, #572]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #2338816
	ldr	x1, [x8, #176]  // sel placeMarks
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2338816
	ldr	x1, [x8, #384]  // sel placeBand
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	add	sp, sp, #176
	ret

// @function 1ed5ec CLDNickGradEditor -placeMarks v16@0:8
CLDNickGradEditor_placeMarks_1ed5ec:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #2347008
	ldrsw	x20, [x8, #576]
	ldr	x22, [x0, x20]
	nop
	ldrsw	x21, [x8, #492]
	ldr	x0, [x0, x21]
	adrp	x8, #2314240
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ge	L1ed81c
	ldr	x0, [x19, x21]
	ldr	x2, [x19, x20]
	adrp	x8, #2314240
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2347008
	ldrsw	x23, [x8, #536]
	ldr	x0, [x19, x23]
	adrp	x8, #2314240
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d10, d2, d0
	ldr	x0, [x19, x23]
	adrp	x8, #2318336
	ldr	x22, [x8, #160]  // sel frame
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	adrp	x8, #2347008
	ldrsw	x24, [x8, #580]
	ldr	d0, [x19, x24]
	fadd	d0, d0, d0
	nop
	ldr	d11, #471356
	fmul	d0, d0, d11
	bl	imp_cos
	adrp	x8, #2347008
	ldrsw	x25, [x8, #584]
	ldr	d1, [x19, x25]
	fmul	d0, d1, d0
	fmul	d0, d10, d0
	fadd	d8, d8, d0
	ldr	x0, [x19, x23]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v9.16b, v0.16b
	ldr	d0, [x19, x24]
	fadd	d0, d0, d0
	fmul	d0, d0, d11
	bl	imp_sin
	ldr	d1, [x19, x25]
	fmul	d0, d1, d0
	fmul	d0, d10, d0
	fadd	d1, d9, d0
	adrp	x8, #2347008
	ldrsw	x26, [x8, #548]
	ldr	x0, [x19, x26]
	adrp	x8, #2318336
	ldr	x23, [x8, #200]  // sel setCenter:
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x27, [x8, #544]
	ldr	x0, [x19, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	adrp	x8, #2347008
	ldrsw	x8, [x8, #588]
	ldr	d9, [x19, x8]
	ldr	x0, [x19, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d9, d2
	fadd	d8, d8, d0
	ldr	x0, [x19, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2347008
	ldrsw	x27, [x8, #552]
	ldr	x0, [x19, x27]
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2338816
	ldr	x0, [x8, #2696]
	ldr	d0, [x19, x24]
	ldr	d1, [x19, x25]
	adrp	x8, #2314240
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d2, #1.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x26]
	adrp	x8, #2314240
	ldr	x22, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	b	imp_objc_release
L1ed81c:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret

// @function 1ed840 CLDNickGradEditor -placeBand v16@0:8
CLDNickGradEditor_placeBand_1ed840:
	sub	sp, sp, #384
	stp	d13, d12, [sp, #240]
	stp	d11, d10, [sp, #256]
	stp	d9, d8, [sp, #272]
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x21, x0
	adrp	x8, #1961984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #2347008
	ldrsw	x19, [x8, #500]
	ldr	x0, [x0, x19]
	adrp	x8, #2314240
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [x21, x19]
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.mi	L1edd40
	mov	v9.16b, v3.16b
	adrp	x22, #2338816
	ldr	x0, [x22, #2856]
	adrp	x8, #2318336
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #2318336
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, x19]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldrsw	x8, [x8, #504]
	ldr	x0, [x21, x8]
	adrp	x8, #2314240
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-30.00000000
	fadd	d0, d9, d0
	fmov	d10, #0.50000000
	fmul	d1, d0, d10
	fmov	d0, #-16.00000000
	fadd	d2, d8, d0
	adrp	x8, #2347008
	ldrsw	x8, [x8, #512]
	ldr	x0, [x21, x8]
	fmov	d0, #8.00000000
	fmov	d3, #30.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #470292
	fmul	d11, d8, d0
	mov	x8, #4635329916471083008
	fmov	d12, x8
	adrp	x8, #2338816
	ldr	x0, [x8, #2784]
	adrp	x8, #2314240
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #2347008
	ldrsw	x8, [x8, #492]
	str	x21, [sp, #24]
	ldr	x0, [x21, x8]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2314240
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #2314240
	cbz	x0, L1eda44
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x27, [x8]
	adrp	x21, #2314240
L1ed9d0:
	mov	x19, #0
	ldr	x25, [x21, #3136]
	ldr	x26, [x28, #3936]
L1ed9dc:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1ed9f4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1ed9f4:
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x19, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L1ed9dc
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1ed9d0
L1eda44:
	fmaxnm	d11, d11, d12
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2338816
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2318336
	ldr	x22, [x8, #1504]  // sel addObjectsFromArray:
	mov	w19, #3
L1eda78:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	subs	w19, w19, #1
	b.ne	L1eda78
	adrp	x8, #2314240
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x28, #3936]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2347008
	ldrsw	x25, [x8, #508]
	ldr	x27, [sp, #24]
	ldr	x0, [x27, x25]
	adrp	x8, #2314240
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x27, x25]
	adrp	x8, #2330624
	ldr	x1, [x8, #400]  // sel setAnchorPoint:
	fmov	d0, xzr
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d0, d11, d11
	fadd	d2, d8, d0
	ldr	x0, [x27, x25]
	adrp	x8, #2322432
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	fneg	d11, d11
	fmul	d1, d9, d10
	ldr	x0, [x27, x25]
	adrp	x8, #2326528
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #2338816
	ldr	x0, [x8, #2856]
	adrp	x8, #2318336
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2338816
	ldr	x0, [x8, #2632]
	adrp	x8, #2347008
	ldrsw	x26, [x8, #496]
	ldr	d0, [x27, x26]
	adrp	x8, #2318336
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	d8, d0, [sp]
	adrp	x2, #2187264  // str "%.0f|%.1f"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x27, x25]
	adrp	x8, #2318336
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2121728  // str "cldSig"
	add	x2, x2, #2592
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2318336
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L1edbec
	ldr	x0, [x27, x25]
	adrp	x8, #2318336
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #2187264  // str "flow"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1edd84
	bl	imp_objc_release
	b	L1edd20
L1edbec:
	mov	x0, x23
	bl	imp_objc_release
L1edbf4:
	ldr	x0, [x27, x25]
	adrp	x8, #2322432
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2121728  // str "cldSig"
	add	x3, x3, #2592
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x0, [x27, x25]
	adrp	x8, #2318336
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #2187264  // str "flow"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	ldr	d0, [x27, x26]
	fcmp	d0, #0.0
	b.le	L1edd28
	adrp	x8, #2338816
	ldr	x0, [x8, #3480]
	adrp	x8, #2318336
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2121728  // str "position.x"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x19, #2338816
	ldr	x0, [x19, #2576]
	adrp	x8, #2314240
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	adrp	x8, #2314240
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	d0, [x27, x26]
	adrp	x8, #2322432
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2322432
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x0, [x27, x25]
	adrp	x8, #2322432
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2187264  // str "flow"
	add	x3, x3, #2848
	mov	x2, x23
	bl	imp_objc_msgSend
L1edd20:
	mov	x0, x23
	bl	imp_objc_release
L1edd28:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1edd40:
	ldur	x8, [x29, #-144]
	adrp	x9, #1961984
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1edd9c
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	ldp	d9, d8, [sp, #272]
	ldp	d11, d10, [sp, #256]
	ldp	d13, d12, [sp, #240]
	add	sp, sp, #384
	ret
L1edd84:
	ldr	d8, [x27, x26]
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.hi	L1edbf4
	b	L1edd28
L1edd9c:
	bl	imp___stack_chk_fail

// @function 1edda0 CLDNickGradEditor -refresh v16@0:8
CLDNickGradEditor_refresh_1edda0:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	adrp	x8, #1961984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, #2338816
	ldr	x0, [x8, #2640]
	adrp	x8, #2314240
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	adrp	x8, #2347008
	ldrsw	x26, [x8, #528]
	ldr	x0, [x19, x26]
	adrp	x20, #2314240
	ldr	x24, [x20, #3520]  // sel count
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1edfdc
	mov	x22, #0
	adrp	x8, #2314240
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #96]
	adrp	x8, #2314240
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	nop
	ldr	x10, [x8, #3064]
	nop
	ldr	x8, [x8, #4024]
	stp	x8, x9, [sp, #8]
	adrp	x8, #2314240
	ldr	x28, [x8, #3136]  // sel CGColor
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x10, [sp, #64]
	adrp	x8, #2314240
	ldr	x8, [x8, #3144]  // sel setBorderColor:
	str	x8, [sp, #56]
	ldr	x27, [x20, #3520]
	adrp	x8, #2347008
	ldrsw	x8, [x8, #492]
	str	x8, [sp, #88]
	adrp	x8, #2347008
	nop
	ldr	d8, #470308
	ldrsw	x8, [x8, #576]
	str	x8, [sp, #48]
L1ede88:
	ldr	x0, [x19, x26]
	ldr	x1, [sp, #96]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x8, [sp, #88]
	ldr	x0, [x19, x8]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hs	L1edef0
	ldp	x8, x1, [sp, #88]
	ldr	x0, [x19, x8]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #16]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1edef0:
	ldr	x8, [sp, #48]
	ldr	x21, [x19, x8]
	ldp	x1, x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x22, x21
	b.ne	L1edf24
	mov	w21, #0
	mov	w23, #1
	str	x24, [sp, #40]
	b	L1edf4c
L1edf24:
	mov	x0, x24
	ldr	x1, [sp, #8]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w23, #0
	stp	x24, x0, [sp, #24]
	mov	w21, #1
	mov	x24, x0
L1edf4c:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x20, x28
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w21, L1edfa4
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L1edfa4:
	cbz	w23, L1edfb0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L1edfb0:
	mov	x0, x25
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x0, [x19, x26]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x27
	cmp	x22, x0
	mov	x28, x20
	b.lo	L1ede88
	b	L1edfe4
L1edfdc:
	adrp	x8, #2314240
	ldr	x28, [x8, #3136]  // sel CGColor
L1edfe4:
	adrp	x21, #2338816
	ldr	x0, [x21, #2696]
	adrp	x8, #2314240
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #104]
	ldr	x0, [x21, #2696]
	adrp	x8, #2342912
	ldrsw	x8, [x8, #580]
	ldr	d0, [x19, x8]
	adrp	x8, #2342912
	ldrsw	x8, [x8, #584]
	ldr	d1, [x19, x8]
	adrp	x8, #2310144
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d2, #1.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	adrp	x8, #2334720
	ldr	x0, [x8, #2592]
	adrp	x8, #2310144
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2334720
	ldr	x0, [x20, #2856]
	adrp	x8, #2314240
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #2314240
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2342912
	ldrsw	x8, [x8, #540]
	ldr	x0, [x19, x8]
	adrp	x8, #2310144
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #2314240
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2318336
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #1957888
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ee160
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	ret
L1ee160:
	bl	imp___stack_chk_fail

// @function 1ee164 CLDNickGradEditor -saveTapped v16@0:8
CLDNickGradEditor_saveTapped_1ee164:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x0
	adrp	x8, #1957888
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2334720
	ldr	x0, [x8, #3240]
	adrp	x8, #2310144
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2314240
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x0, [x8, #2784]
	adrp	x8, #2310144
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2342912
	ldrsw	x8, [x8, #492]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2310144
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #96
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ee2b4
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x27, #2310144
L1ee238:
	mov	x28, #0
	ldr	x24, [x27, #3936]
L1ee240:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1ee258
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1ee258:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	sub_1ec630
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L1ee240
	mov	x2, sp
	add	x3, sp, #96
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1ee238
L1ee2b4:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x21, [x8, #392]  // sel onSave
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1ee398
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2109440  // str "c"
	add	x8, x8, #4032
	adrp	x9, #2056192  // str "s"
	add	x9, x9, #64
	str	x8, [sp, #64]
	stp	x9, x19, [sp, #72]
	adrp	x8, #2334720
	ldr	x0, [x8, #2576]
	adrp	x8, #2342912
	ldrsw	x8, [x8, #496]
	ldr	d0, [x20, x8]
	adrp	x8, #2310144
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #88]
	adrp	x8, #2334720
	ldr	x0, [x8, #2584]
	adrp	x8, #2310144
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #80
	add	x3, sp, #64
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1ee398:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1957888
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ee3d8
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L1ee3d8:
	bl	imp___stack_chk_fail

// @function 1ee3dc CLDNickGradEditor -resetTapped v16@0:8
CLDNickGradEditor_resetTapped_1ee3dc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x0, [x8, #2720]
	adrp	x8, #2310144
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2310144
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x20, [x8, #392]  // sel onSave
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1ee47c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x0, #16]
	mov	x1, #0
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1ee47c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1ee4a8 CLDNickGradEditor -.cxx_destruct v16@0:8
CLDNickGradEditor__cxx_destruct_1ee4a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2342912
	ldrsw	x8, [x8, #592]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #556]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #524]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #516]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #568]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #572]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #564]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #560]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #552]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #548]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #540]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #596]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #544]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #600]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #532]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #528]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #520]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #512]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #508]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #504]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #500]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #536]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #492]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2342912
	ldrsw	x8, [x8, #488]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
