// @function 53e50 CLDPhoneArt +art @16@0:8
CLDPhoneArt_class_art_53e50:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_alloc
	adrp	x8, #3993600
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2150400
	ldr	d2, [x8, #1832]
	adrp	x8, #2154496
	ldr	d3, [x8, #216]
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #4001792
	ldr	x1, [x8, #1552]  // sel readSettings:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 53ea8 CLDPhoneArt -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDPhoneArt_initWithFrame__53ea8:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4022272
	ldr	x8, [x8, #1312]
	stp	x0, x8, [sp]
	adrp	x8, #3993600
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L53fd8
	adrp	x8, #3997696
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x0, [x8, #2696]
	adrp	x8, #3993600
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3993600
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x19
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldr	x1, [x8, #1560]  // sel setIsAccessibilityElement:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #3760128  // str "\u041a\u0430\u043a \u0432\u044b\u0433\u043b\u044f\u0434\u0438\u0442 \u043b\u0435\u043d\u0442\u0430"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3993600
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4018176
	ldr	x0, [x8, #2616]
	adrp	x8, #3993600
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4001792
	ldr	x3, [x8, #1568]  // sel changed:
	adrp	x8, #3706880
	nop
	ldr	x4, [x8, #160]
	adrp	x8, #4001792
	ldr	x1, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x2, x19
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L53fd8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 53fec CLDPhoneArt -dealloc v16@0:8
CLDPhoneArt_dealloc_53fec:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4014080
	ldr	x0, [x8, #2616]
	adrp	x8, #3989504
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #880]  // sel removeObserver:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2296]
	ldr	x0, [x19, x8]
	adrp	x8, #3993600
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x8, [x8, #1312]
	stp	x19, x8, [sp]
	adrp	x8, #3997696
	ldr	x1, [x8, #888]  // sel dealloc
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 5407c CLDPhoneArt -didMoveToWindow v16@0:8
CLDPhoneArt_didMoveToWindow_5407c:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4018176
	ldr	x8, [x8, #1312]
	stp	x0, x8, [sp]
	adrp	x8, #3993600
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3993600
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L54108
	adrp	x8, #4018176
	ldrsw	x20, [x8, #2296]
	ldr	x0, [x19, x20]
	adrp	x8, #3993600
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x1, [x8, #1552]  // sel readSettings:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
L54108:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 54118 CLDPhoneArt -changed: v24@0:8@16
CLDPhoneArt_changed__54118:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3637248
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2146304
	ldr	d0, [x8, #1600]
	adr	x8, #56
	nop
	str	d0, [sp, #16]
	adrp	x9, #3637248
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x0, #3637248
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 541c4 CLDPhoneArt -readSettings: v20@0:8B16
CLDPhoneArt_readSettings__541c4:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x2
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #4014080
	ldr	x0, [x8, #2568]
	adrp	x8, #3989504
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3989504
	ldr	x22, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3731456  // str "video.ambient"
	add	x2, x2, #640
	mov	x1, x22
	bl	imp_objc_msgSend
	ucvtf	d0, w0
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2300]
	add	x23, x20, x8
	str	d0, [x23, #8]
	adrp	x2, #3731456  // str "like.accent"
	add	x2, x2, #2272
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	ucvtf	d0, w0
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2304]
	add	x24, x20, x8
	str	d0, [x24, #8]
	adrp	x2, #3731456  // str "feature.videoMeta"
	add	x2, x2, #1696
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	ucvtf	d0, w0
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2308]
	add	x25, x20, x8
	str	d0, [x25, #8]
	adrp	x2, #3731456  // str "feature.descInfo"
	add	x2, x2, #2688
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	ucvtf	d0, w0
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2312]
	add	x26, x20, x8
	str	d0, [x26, #8]
	adrp	x2, #3731456  // str "feature.m3TabBar"
	add	x2, x2, #2880
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x9, #0
	mov	w8, #0
	ucvtf	d0, w0
	adrp	x10, #4018176
	ldrsw	x10, [x10, #2316]
	add	x10, x20, x10
	str	d0, [x10, #8]
	stp	x23, x24, [sp]
	stp	x25, x26, [sp, #16]
	str	x10, [sp, #32]
	mov	x10, sp
	adrp	x11, #2146304
	ldr	d0, [x11, #1696]
L54304:
	ldr	x11, [x10, x9]
	ldp	d2, d1, [x11]
	fabd	d1, d1, d2
	fcmp	d1, d0
	cset	w11, gt
	orr	w8, w8, w11
	add	x9, x9, #8
	cmp	x9, #40
	b.ne	L54304
	tbz	w21, #0, L54404
	tbz	w8, #0, L54434
	adrp	x8, #4018176
	ldrsw	x22, [x8, #2296]
	ldr	x8, [x20, x22]
	cbnz	x8, L54434
	adrp	x8, #4014080
	ldr	x0, [x8, #3568]
	adrp	x8, #3989504
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #1576]  // sel setView:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4014080
	ldr	x0, [x8, #3576]
	adrp	x8, #3997696
	ldr	x3, [x8, #1584]  // sel tick:
	nop
	ldr	x1, [x8, #1592]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2320]
	str	xzr, [x20, x8]
	ldr	x20, [x20, x22]
	adrp	x8, #4014080
	ldr	x0, [x8, #3584]
	adrp	x8, #3997696
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3637248
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3997696
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L54434
L54404:
	mov	x8, #0
	mov	x9, sp
L5440c:
	ldr	x10, [x9, x8]
	ldr	x11, [x10, #8]
	str	x11, [x10]
	add	x8, x8, #8
	cmp	x8, #40
	b.ne	L5440c
	adrp	x8, #3997696
	ldr	x1, [x8, #896]  // sel setNeedsDisplay
	mov	x0, x20
	bl	imp_objc_msgSend
L54434:
	ldr	x8, [sp, #40]
	adrp	x9, #3637248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L5446c
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_release
L5446c:
	bl	imp___stack_chk_fail

// @function 54470 CLDPhoneArt -step: v24@0:8@16
CLDPhoneArt_step__54470:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4018176
	ldrsw	x22, [x8, #2320]
	ldr	d0, [x20, x22]
	adrp	x8, #3997696
	ldr	x21, [x8, #184]  // sel timestamp
	fcmp	d0, #0.0
	b.le	L544dc
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x20, x22]
	fsub	d8, d0, d1
	b	L544e4
L544dc:
	adrp	x8, #2150400
	ldr	d8, [x8, #224]
L544e4:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d0, [x20, x22]
	adrp	x8, #2146304
	ldr	d0, [x8, #1912]
	fminnm	d0, d8, d0
	adrp	x8, #2150400
	ldr	d1, [x8, #232]
	fdiv	d0, d0, d1
	bl	imp_exp
	mov	x8, #0
	mov	w21, #0
	fmov	d1, #1.00000000
	fsub	d0, d1, d0
	adrp	x9, #4018176
	ldrsw	x9, [x9, #2300]
	add	x9, x20, x9
	adrp	x10, #4018176
	ldrsw	x10, [x10, #2304]
	add	x10, x20, x10
	stp	x9, x10, [sp]
	adrp	x9, #4018176
	ldrsw	x9, [x9, #2308]
	add	x9, x20, x9
	adrp	x10, #4018176
	ldrsw	x10, [x10, #2312]
	add	x10, x20, x10
	stp	x9, x10, [sp, #16]
	adrp	x9, #4018176
	ldrsw	x9, [x9, #2316]
	add	x9, x20, x9
	str	x9, [sp, #32]
	adrp	x9, #2146304
	ldr	d1, [x9, #1952]
	mov	x9, sp
L54574:
	ldr	x10, [x9, x8]
	ldp	d3, d2, [x10]
	fsub	d4, d2, d3
	fmul	d4, d0, d4
	fadd	d3, d3, d4
	fabd	d4, d2, d3
	fcmp	d4, d1
	cset	w11, pl
	fcsel	d2, d2, d3, mi
	orr	w21, w21, w11
	str	d2, [x10]
	add	x8, x8, #8
	cmp	x8, #40
	b.ne	L54574
	adrp	x8, #3997696
	ldr	x1, [x8, #896]  // sel setNeedsDisplay
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w21, #0, L545e4
	adrp	x8, #4018176
	ldrsw	x21, [x8, #2296]
	ldr	x0, [x20, x21]
	adrp	x8, #3993600
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x20, x21]
	str	xzr, [x20, x21]
	bl	imp_objc_release
L545e4:
	ldr	x8, [sp, #40]
	adrp	x9, #3637248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L54618
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_release
L54618:
	bl	imp___stack_chk_fail

// @function 5461c CLDPhoneArt -words:at:size:alpha:bold:align: v68@0:8@16{CGPoint=dd}24d40d48B56q60
CLDPhoneArt_words_at_size_alpha_bold_align__5461c:
	sub	sp, sp, #160
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	v9.16b, v0.16b
	adrp	x8, #3637248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2146304
	ldr	d0, [x8, #1856]
	fcmp	d3, d0
	b.ls	L547bc
	mov	x20, x4
	mov	v10.16b, v3.16b
	mov	v11.16b, v2.16b
	mov	v8.16b, v1.16b
	mov	x19, x2
	adrp	x8, #3637248
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #4014080
	adrp	x9, #3637248
	ldr	x9, [x9, #536]
	adrp	x10, #3637248
	ldr	x10, [x10, #528]
	ldr	x22, [x8, #3112]
	cmp	w3, #0
	csel	x8, x9, x10, ne
	ldr	d12, [x8]
	adrp	x8, #3993600
	ldr	x23, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	mov	x1, x23
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #24]
	adrp	x8, #3637248
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	adrp	x8, #4014080
	ldr	x0, [x8, #2696]
	adrp	x8, #3993600
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d0, #1.00000000
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
	adrp	x8, #4014080
	ldr	x0, [x8, #2584]
	adrp	x8, #3989504
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	fsub	d2, d9, d0
	cmp	x20, #2
	fcsel	d2, d2, d9, eq
	fmov	d3, #-0.50000000
	fmul	d0, d0, d3
	fadd	d0, d9, d0
	cmp	x20, #1
	fcsel	d0, d2, d0, ne
	fmul	d1, d1, d3
	fadd	d1, d8, d1
	adrp	x8, #3993600
	ldr	x1, [x8, #3696]  // sel drawAtPoint:withAttributes:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L547bc:
	ldr	x8, [sp, #40]
	adrp	x9, #3637248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L547f8
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	add	sp, sp, #160
	ret
L547f8:
	bl	imp___stack_chk_fail

// @function 547fc CLDPhoneArt -widthOf:size:bold: d36@0:8@16d24B32
CLDPhoneArt_widthOf_size_bold__547fc:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v0.16b
	mov	x19, x2
	adrp	x8, #3637248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3637248
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #4014080
	adrp	x9, #3637248
	ldr	x9, [x9, #536]
	adrp	x10, #3637248
	ldr	x10, [x10, #528]
	ldr	x20, [x8, #3112]
	cmp	w3, #0
	csel	x8, x9, x10, ne
	ldr	d9, [x8]
	adrp	x8, #3993600
	ldr	x21, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x8, #4014080
	ldr	x0, [x8, #2584]
	adrp	x8, #3989504
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3993600
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3637248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L54928
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #96
	ret
L54928:
	bl	imp___stack_chk_fail

// @function 5492c CLDPhoneArt -drawRect: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDPhoneArt_drawRect__5492c:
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
	mov	x20, x0
	bl	imp_UIGraphicsGetCurrentContext
	mov	x19, x0
	adrp	x28, #4014080
	ldr	x0, [x28, #2640]
	adrp	x8, #3989504
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3989504
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d0, #-20.00000000
	fadd	d9, d3, d0
	adrp	x8, #2150400
	ldr	d0, [x8, #240]
	fmul	d8, d9, d0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	ldr	x0, [x28, #2640]
	adrp	x8, #3993600
	ldr	x25, [x8, #2680]  // sel colorFromHex:
	mov	x1, x25
	mov	w2, #11312
	movk	w2, #44, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3993600
	ldr	x22, [x8, #2256]  // sel setFill
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x27, #4014080
	ldr	x0, [x27, #3200]
	fadd	d0, d8, d10
	fmov	d1, #-1.00000000
	fadd	d14, d0, d1
	adrp	x8, #2146304
	ldr	d0, [x8, #1792]
	fmul	d0, d9, d0
	fmov	d11, #10.00000000
	fadd	d1, d0, d11
	nop
	ldr	d0, [x8, #1912]
	fmul	d3, d9, d0
	adrp	x8, #3997696
	ldr	x24, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	adrp	x8, #2146304
	ldr	d13, [x8, #3616]
	fmov	d12, #1.00000000
	mov	x1, x24
	mov	v0.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v4.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3993600
	ldr	x26, [x8, #2264]  // sel fill
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #2150400
	ldr	d0, [x8, #248]
	fmul	d0, d9, d0
	fadd	d1, d0, d11
	adrp	x8, #2146304
	ldr	d15, [x8, #3152]
	fmul	d3, d9, d15
	mov	x1, x24
	mov	v0.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v4.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	adrp	x8, #2150400
	ldr	d0, [x8, #256]
	fadd	d0, d10, d0
	adrp	x8, #2146304
	ldr	d1, [x8, #3040]
	fmul	d1, d9, d1
	fadd	d1, d1, d11
	nop
	ldr	d2, [x8, #1712]
	fmul	d3, d9, d2
	mov	x1, x24
	mov	v2.16b, v13.16b
	mov	v4.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	fmul	d4, d8, d15
	mov	x1, x24
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x28, #2640]
	mov	x1, x25
	mov	w2, #6943
	movk	w2, #27, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #3989504
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3989504
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2146304
	ldr	d0, [x8, #1888]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3993600
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	x0, x23
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2146304
	ldr	d4, [x8, #3440]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v3.16b
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fdiv	d0, d2, d0
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2324]
	str	d0, [x20, x8]
	mov	x0, x19
	bl	imp_CGContextSaveGState
	ldr	x0, [x27, #3200]
	adrp	x8, #2146304
	ldr	d0, [x8, #3056]
	fmul	d4, d8, d0
	mov	x1, x24
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #1616]  // sel addClip
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	bl	imp_CGContextTranslateCTM
	adrp	x8, #4014080
	ldr	x0, [x8, #2696]
	adrp	x8, #3989504
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_UIRectFill
	adrp	x8, #3997696
	ldr	x1, [x8, #1624]  // sel video:w:h:
	mov	x0, x20
	mov	x2, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #1632]  // sel top:
	mov	x0, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #1640]  // sel rail:h:
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #1648]  // sel caption:h:
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #1656]  // sel nav:h:
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #1664]  // sel status:h:
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_CGContextRestoreGState
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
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
	b	imp_objc_release

// @function 54dcc CLDPhoneArt -video:w:h: v40@0:8^{CGContext=}16d24d32
CLDPhoneArt_video_w_h__54dcc:
	sub	sp, sp, #320
	stp	d15, d14, [sp, #160]
	stp	d13, d12, [sp, #176]
	stp	d11, d10, [sp, #192]
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	v11.16b, v1.16b
	mov	v8.16b, v0.16b
	mov	x26, x2
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #144]
	adrp	x27, #4014080
	ldr	x0, [x27, #2640]
	adrp	x8, #3989504
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3989504
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #9.00000000
	fmul	d0, d8, d0
	mov	x8, #4589168020290535424
	fmov	d1, x8
	fmul	d9, d0, d1
	adrp	x8, #2146304
	ldr	d0, [x8, #3456]
	fmul	d0, d11, d0
	fmov	d1, #-0.50000000
	fmul	d1, d9, d1
	fadd	d10, d0, d1
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	adrp	x8, #4014080
	ldr	x0, [x8, #2696]
	adrp	x8, #3993600
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2146304
	ldr	d0, [x8, #1792]
	str	x22, [sp, #40]
	mov	x0, x22
	mov	x1, x23
	bl	sub_556bc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #2640]
	adrp	x8, #3993600
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	str	x1, [sp, #24]
	mov	w2, #51670
	movk	w2, #37, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4018176
	ldrsw	x8, [x8, #2300]
	ldr	d12, [x20, x8]
	adrp	x8, #2146304
	ldr	d0, [x8, #1856]
	fcmp	d12, d0
	adrp	x19, #3989504
	adrp	x28, #4014080
	fmov	d15, #0.50000000
	str	x24, [sp, #32]
	str	x0, [sp, #16]
	b.le	L55320
	mov	x25, x0
	mov	x0, x26
	bl	imp_CGContextSaveGState
	adrp	x22, #4014080
	ldr	x0, [x22, #3200]
	adrp	x8, #3997696
	ldr	x20, [x8, #1672]  // sel bezierPathWithRect:
	fmov	d13, xzr
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x20
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #8]
	ldr	x0, [x22, #3200]
	fmov	d0, xzr
	mov	x1, x20
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x1, [x8, #1680]  // sel setUsesEvenOddFillRule:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #1616]  // sel addClip
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2146304
	ldr	d0, [x8, #1904]
	fmul	d0, d12, d0
	adrp	x8, #3989504
	ldr	x20, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	ldr	x28, [x19, #3136]
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #128]
	fmov	d0, xzr
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #136]
	adrp	x8, #4009984
	ldr	x0, [x8, #2592]
	adrp	x8, #3985408
	mov	x23, x26
	ldr	x26, [x8, #2768]
	add	x2, sp, #128
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	fmul	d0, d12, d15
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	fmov	d0, xzr
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #120]
	adrp	x8, #4009984
	ldr	x0, [x8, #2592]
	add	x2, sp, #112
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x24
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x27, x0
	adrp	x8, #2142208
	ldr	d0, [x8, #1880]
	fmul	d12, d8, d0
	nop
	ldr	d0, [x8, #1864]
	fmul	d5, d8, d0
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x22
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	mov	v3.16b, v12.16b
	mov	v4.16b, v10.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	adrp	x8, #2146304
	ldr	d0, [x8, #88]
	fmul	d0, d8, d0
	fadd	d14, d9, d10
	adrp	x8, #2142208
	ldr	d1, [x8, #1608]
	fmul	d5, d8, d1
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x27
	mov	v1.16b, v14.16b
	mov	v3.16b, v0.16b
	mov	v4.16b, v14.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	mov	x0, x22
	bl	imp_CGGradientRelease
	mov	x0, x27
	bl	imp_CGGradientRelease
	adrp	x24, #4009984
	ldr	x0, [x24, #2696]
	adrp	x8, #3989504
	ldr	x22, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d1, #0.75000000
	fmov	d0, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	ldr	x0, [x24, #2696]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x0, [sp, #104]
	adrp	x8, #4009984
	ldr	x0, [x8, #2592]
	add	x2, sp, #96
	mov	x25, x26
	mov	x1, x26
	mov	x26, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	adrp	x27, #4009984
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x22, x0
	adrp	x8, #2142208
	ldr	d0, [x8, #1672]
	fmul	d3, d10, d0
	fmov	d0, xzr
	fmov	d1, xzr
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x22
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	fsub	d0, d11, d10
	fsub	d0, d0, d9
	adrp	x8, #2142208
	ldr	d1, [x8, #1912]
	fmul	d0, d0, d1
	fadd	d3, d14, d0
	fmov	d0, xzr
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x22
	mov	v1.16b, v11.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x22
	bl	imp_CGGradientRelease
	mov	x0, x23
	bl	imp_CGContextRestoreGState
	mov	x0, x28
	adrp	x28, #4009984
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L5533c
L55320:
	adrp	x8, #3985408
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	fmov	d13, xzr
	fadd	d14, d9, d10
	adrp	x8, #2142208
	ldr	d0, [x8, #1880]
	fmul	d12, d8, d0
L5533c:
	mov	x0, x26
	bl	imp_CGContextSaveGState
	mov	v0.16b, v13.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_UIRectClip
	ldr	x0, [x27, #2640]
	ldr	x24, [sp, #24]
	mov	x1, x24
	mov	w2, #5424
	movk	w2, #27, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #0.25000000
	ldr	x1, [sp, #40]
	bl	sub_556bc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x23, x26
	ldr	x26, [x19, #3136]
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	ldr	x0, [x27, #2640]
	mov	x1, x24
	mov	w2, #5144
	movk	w2, #11, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #88]
	ldr	x0, [x28, #2592]
	add	x2, sp, #80
	mov	x19, x25
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x25
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x20, x0
	fmov	d0, xzr
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x20
	mov	v1.16b, v10.16b
	mov	v3.16b, v14.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x20
	bl	imp_CGGradientRelease
	adrp	x8, #3985408
	ldr	x27, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2142208
	ldr	d0, [x8, #1656]
	ldr	x20, [sp, #32]
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	fmov	d0, xzr
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x28
	mov	x28, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	ldr	x0, [x24, #2592]
	add	x2, sp, #64
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	d0, [x8, #1632]
	ldr	x28, [sp, #16]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	fmov	d0, xzr
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	ldr	x0, [x24, #2592]
	add	x2, sp, #48
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x22, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x26, x0
	adrp	x8, #2142208
	ldr	d0, [x8, #1576]
	fmul	d0, d9, d0
	fadd	d1, d0, d10
	fmul	d5, d8, d15
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x22
	mov	v0.16b, v12.16b
	mov	v3.16b, v12.16b
	mov	v4.16b, v1.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	adrp	x8, #2146304
	ldr	d0, [x8, #264]
	fmul	d0, d8, d0
	nop
	ldr	d1, [x8, #272]
	fmul	d1, d9, d1
	fadd	d1, d1, d10
	adrp	x8, #2142208
	ldr	d2, [x8, #3448]
	fmul	d5, d8, d2
	fmov	d2, xzr
	mov	x0, x23
	mov	x1, x26
	mov	v3.16b, v0.16b
	mov	v4.16b, v1.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	mov	x0, x22
	bl	imp_CGGradientRelease
	mov	x0, x26
	bl	imp_CGGradientRelease
	mov	x0, x23
	bl	imp_CGContextRestoreGState
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x8, [sp, #144]
	adrp	x9, #3633152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L556b8
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	ldp	d11, d10, [sp, #192]
	ldp	d13, d12, [sp, #176]
	ldp	d15, d14, [sp, #160]
	add	sp, sp, #320
	ret
L556b8:
	bl	imp___stack_chk_fail

// @function 557d4 CLDPhoneArt -top: v24@0:8d16
CLDPhoneArt_top__557d4:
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
	mov	x20, x0
	adrp	x8, #4014080
	ldrsw	x27, [x8, #2324]
	ldr	d4, [x0, x27]
	fmov	d0, #17.00000000
	fmul	d8, d4, d0
	adrp	x8, #4009984
	ldr	x0, [x8, #3200]
	fmov	d0, #5.00000000
	fmul	d0, d4, d0
	fmov	d11, #4.00000000
	fmul	d1, d4, d11
	fsub	d1, d8, d1
	fmov	d2, #12.00000000
	fmul	d2, d4, d2
	fmov	d12, #8.00000000
	fmul	d3, d4, d12
	fadd	d4, d4, d4
	adrp	x8, #3993600
	ldr	x24, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	d0, [x20, x27]
	adrp	x8, #2142208
	ldr	d1, [x8, #2016]
	fmul	d0, d0, d1
	adrp	x8, #3989504
	ldr	x21, [x8, #2288]  // sel setLineWidth:
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x28, #4009984
	ldr	x0, [x28, #2696]
	adrp	x8, #3989504
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2142208
	ldr	d10, [x8, #1672]
	fmov	d9, #1.00000000
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3989504
	ldr	x22, [x8, #2272]  // sel setStroke
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3989504
	ldr	x23, [x8, #2296]  // sel stroke
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	d1, [x20, x27]
	fmov	d0, #11.00000000
	fmul	d0, d1, d0
	adrp	x8, #2146304
	ldr	d2, [x8, #280]
	fmul	d2, d1, d2
	adrp	x8, #3993600
	ldr	x25, [x8, #1688]  // sel words:at:size:alpha:bold:align:
	adrp	x2, #3751936  // str "LIVE"
	add	x2, x2, #1856
	mov	x0, x20
	mov	x1, x25
	mov	v1.16b, v8.16b
	mov	v3.16b, v10.16b
	mov	w3, #1
	mov	w4, #1
	bl	imp_objc_msgSend
	adrp	x0, #3751936  // str "\u041f\u043e\u0434\u043f\u0438\u0441\u043a\u0438"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	d1, [x20, x27]
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fmul	d0, d1, d0
	adrp	x8, #2146304
	ldr	d10, [x8, #288]
	fmul	d2, d1, d10
	adrp	x8, #2142208
	ldr	d3, [x8, #1904]
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	mov	v1.16b, v8.16b
	mov	w3, #0
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x0, #3751936  // str "\u0414\u043b\u044f \u0432\u0430\u0441"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	d1, [x20, x27]
	adrp	x8, #2146304
	ldr	d0, [x8, #296]
	fmul	d0, d1, d0
	fmul	d2, d1, d10
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	mov	v1.16b, v8.16b
	mov	v3.16b, v9.16b
	mov	w3, #1
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x28, #2696]
	adrp	x8, #3989504
	ldr	x25, [x8, #104]  // sel whiteColor
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3989504
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x26, #4009984
	ldr	x0, [x26, #3200]
	ldr	d3, [x20, x27]
	mov	x8, #4633922541587529728
	fmov	d0, x8
	fmul	d0, d3, d0
	adrp	x8, #2146304
	ldr	d1, [x8, #304]
	fmul	d1, d3, d1
	fadd	d1, d8, d1
	fmul	d2, d3, d12
	fmov	d4, #0.50000000
	fmul	d4, d3, d4
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3989504
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #3200]
	ldr	d2, [x20, x27]
	adrp	x8, #2146304
	ldr	d0, [x8, #312]
	fmul	d0, d2, d0
	nop
	ldr	d1, [x8, #320]
	fmul	d1, d2, d1
	fadd	d1, d8, d1
	nop
	ldr	d3, [x8, #328]
	fmul	d2, d2, d3
	adrp	x8, #3989504
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	d1, [x20, x27]
	adrp	x8, #2146304
	ldr	d0, [x8, #336]
	fmul	d0, d1, d0
	nop
	ldr	d2, [x8, #344]
	fmul	d1, d1, d2
	fadd	d1, d8, d1
	adrp	x8, #3989504
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	bl	imp_objc_msgSend
	ldr	d1, [x20, x27]
	adrp	x8, #2146304
	ldr	d0, [x8, #352]
	fmul	d0, d1, d0
	fmul	d1, d1, d11
	fadd	d1, d8, d1
	adrp	x8, #3989504
	ldr	x1, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	d0, [x20, x27]
	adrp	x8, #2146304
	ldr	d1, [x8, #360]
	fmul	d0, d0, d1
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x28, #2696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	b	imp_objc_release

// @function 55b8c CLDPhoneArt -heartAt:r: @40@0:8{CGPoint=dd}16d32
CLDPhoneArt_heartAt_r__55b8c:
	stp	d15, d14, [sp, #-96]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v0.16b
	adrp	x8, #4009984
	ldr	x0, [x8, #3200]
	adrp	x8, #3989504
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fadd	d11, d9, d8
	adrp	x8, #3989504
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #2146304
	ldr	d0, [x8, #368]
	fmul	d0, d8, d0
	fadd	d1, d9, d0
	nop
	ldr	d0, [x8, #344]
	fmul	d13, d8, d0
	fsub	d2, d10, d13
	nop
	ldr	d0, [x8, #376]
	fmul	d0, d8, d0
	fadd	d12, d9, d0
	adrp	x8, #2142208
	ldr	d0, [x8, #2008]
	fmul	d14, d8, d0
	fsub	d4, d10, d14
	fmov	d0, #-1.50000000
	fmul	d0, d8, d0
	fadd	d8, d9, d0
	adrp	x8, #3989504
	ldr	x20, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v3.16b, v12.16b
	mov	v5.16b, v8.16b
	bl	imp_objc_msgSend
	fadd	d2, d10, d14
	fadd	d4, d10, d13
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v3.16b, v8.16b
	mov	v5.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 55cac CLDPhoneArt -bubbleAt:r: @40@0:8{CGPoint=dd}16d32
CLDPhoneArt_bubbleAt_r__55cac:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v9.16b, v2.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v0.16b
	adrp	x20, #4009984
	ldr	x0, [x20, #3200]
	adrp	x8, #2146304
	ldr	d0, [x8, #384]
	fmul	d0, d2, d0
	fadd	d0, d10, d0
	fsub	d1, d1, d2
	adrp	x8, #2142208
	ldr	d2, [x8, #3944]
	fmul	d2, d9, d2
	adrp	x8, #2146304
	ldr	d3, [x8, #392]
	fmul	d3, d9, d3
	adrp	x8, #3989504
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, #3200]
	adrp	x8, #3989504
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #0.50000000
	fmul	d1, d9, d0
	fsub	d0, d10, d1
	fadd	d1, d8, d1
	adrp	x8, #3989504
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	bl	imp_objc_msgSend
	adrp	x8, #2146304
	ldr	d0, [x8, #400]
	fmul	d0, d9, d0
	fadd	d0, d10, d0
	fmov	d1, #1.25000000
	fmul	d1, d9, d1
	fadd	d1, d8, d1
	adrp	x8, #3989504
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	d0, [x8, #1912]
	fmul	d0, d9, d0
	fadd	d0, d10, d0
	nop
	ldr	d1, [x8, #2008]
	fmul	d1, d9, d1
	fadd	d1, d8, d1
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 55df8 CLDPhoneArt -bookmarkAt:r: @40@0:8{CGPoint=dd}16d32
CLDPhoneArt_bookmarkAt_r__55df8:
	stp	d13, d12, [sp, #-80]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v0.16b
	adrp	x8, #4009984
	ldr	x0, [x8, #3200]
	adrp	x8, #3989504
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2142208
	ldr	d0, [x8, #1608]
	fmul	d13, d8, d0
	fsub	d11, d10, d13
	fsub	d12, d9, d8
	adrp	x8, #3989504
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	fadd	d13, d10, d13
	adrp	x8, #3989504
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	fadd	d12, d9, d8
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	d0, [x8, #1656]
	fmul	d0, d8, d0
	fadd	d1, d9, d0
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 55efc CLDPhoneArt -shareAt:r: @40@0:8{CGPoint=dd}16d32
CLDPhoneArt_shareAt_r__55efc:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v9.16b, v2.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v0.16b
	adrp	x8, #4009984
	ldr	x0, [x8, #3200]
	adrp	x8, #3989504
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fadd	d0, d10, d9
	adrp	x8, #2146304
	ldr	d1, [x8, #408]
	fmul	d1, d9, d1
	fadd	d1, d8, d1
	adrp	x8, #3989504
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	bl	imp_objc_msgSend
	adrp	x8, #2142208
	ldr	d0, [x8, #1648]
	fmul	d0, d9, d0
	fadd	d11, d10, d0
	fsub	d1, d8, d9
	adrp	x8, #3989504
	ldr	x20, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d0, #-0.50000000
	fmul	d0, d9, d0
	fadd	d1, d8, d0
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	fsub	d0, d10, d9
	fadd	d1, d8, d9
	adrp	x8, #2146304
	ldr	d2, [x8, #400]
	fmul	d2, d9, d2
	fadd	d2, d10, d2
	adrp	x8, #2142208
	ldr	d3, [x8, #1576]
	fmul	d5, d9, d3
	fsub	d3, d8, d5
	adrp	x8, #2146304
	ldr	d4, [x8, #416]
	fmul	d4, d9, d4
	fadd	d4, d10, d4
	fadd	d5, d8, d5
	adrp	x8, #3989504
	ldr	x21, [x8, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #0.25000000
	fmul	d0, d9, d0
	fadd	d1, d8, d0
	adrp	x8, #2142208
	ldr	d0, [x8, #64]
	fmul	d0, d9, d0
	fadd	d2, d10, d0
	adrp	x8, #2138112
	ldr	d0, [x8, #1792]
	fmul	d0, d9, d0
	fadd	d3, d8, d0
	fsub	d4, d10, d0
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v11.16b
	mov	v5.16b, v1.16b
	bl	imp_objc_msgSend
	adrp	x8, #2138112
	ldr	d0, [x8, #1568]
	fmul	d0, d9, d0
	fadd	d1, d8, d0
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3989504
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 56088 CLDPhoneArt -rail:h: v32@0:8d16d24
CLDPhoneArt_rail_h__56088:
	sub	sp, sp, #320
	stp	d15, d14, [sp, #160]
	stp	d13, d12, [sp, #176]
	stp	d11, d10, [sp, #192]
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #3629056
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #144]
	adrp	x8, #4009984
	ldrsw	x8, [x8, #2324]
	str	x8, [sp, #80]
	ldr	d0, [x0, x8]
	adrp	x8, #2142208
	ldr	d2, [x8, #424]
	fmul	d8, d0, d2
	fmov	d2, #0.50000000
	str	d1, [sp, #16]
	fmul	d9, d1, d2
	fmov	d1, #14.50000000
	fmul	d14, d0, d1
	nop
	ldr	d1, [x8, #432]
	fmul	d12, d0, d1
	fsub	d15, d8, d12
	fsub	d0, d9, d14
	str	d0, [sp, #96]
	fsub	d10, d0, d12
	fadd	d11, d12, d12
	bl	imp_UIGraphicsGetCurrentContext
	mov	x22, x0
	bl	imp_CGContextSaveGState
	adrp	x27, #4005888
	ldr	x0, [x27, #3200]
	adrp	x8, #3985408
	ldr	x26, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x1, x26
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3989504
	ldr	x1, [x8, #1616]  // sel addClip
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3989504
	ldr	x20, [x8, #1696]  // sel avatar
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	adrp	x23, #4005888
	cbz	x21, L562a0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	str	d12, [sp, #88]
	mov	v12.16b, v1.16b
	str	d1, [sp, #104]
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #1.00000000
	fmaxnm	d1, d13, d0
	fdiv	d1, d11, d1
	fmaxnm	d0, d12, d0
	fdiv	d0, d11, d0
	fcmp	d1, d0
	fcsel	d12, d0, d1, mi
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	fmul	d13, d13, d12
	fmov	d1, #0.50000000
	fmul	d1, d13, d1
	fsub	d0, d0, d1
	str	d0, [sp, #72]
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #104]
	fmul	d3, d1, d12
	ldr	d12, [sp, #88]
	fmov	d1, #0.50000000
	fmul	d1, d3, d1
	fsub	d1, d0, d1
	adrp	x8, #3985408
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x0, x20
	ldr	d0, [sp, #72]
	mov	v2.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3981312
	ldr	x24, [x8, #2720]  // sel shared
	nop
	ldr	x28, [x8, #3096]
	adrp	x8, #3985408
	ldr	x8, [x8, #2256]  // sel setFill
	str	x8, [sp, #104]
	b	L56340
L562a0:
	ldr	x0, [x23, #2640]
	adrp	x8, #3981312
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3981312
	ldr	x28, [x8, #3096]  // sel accentBright
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2138112
	ldr	d0, [x8, #1624]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2256]  // sel setFill
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x24, x21
	bl	imp_objc_release
	mov	x0, x23
	adrp	x23, #4005888
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_UIRectFill
L56340:
	mov	x0, x22
	bl	imp_CGContextRestoreGState
	ldr	x0, [x27, #3200]
	mov	x1, x26
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x25, [sp, #80]
	ldr	d0, [x19, x25]
	adrp	x8, #2138112
	ldr	d1, [x8, #1568]
	fmul	d0, d0, d1
	adrp	x8, #3985408
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x0, [x8, #2696]
	adrp	x8, #3985408
	ldr	x1, [x8, #104]  // sel whiteColor
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3985408
	ldr	x1, [x8, #2296]  // sel stroke
	str	x21, [sp, #8]
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2640]
	str	x24, [sp, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	ldr	d2, [x19, x25]
	adrp	x8, #2138112
	ldr	d0, [x8, #1688]
	fmul	d1, d2, d0
	fsub	d0, d8, d1
	ldr	d3, [sp, #96]
	fadd	d3, d12, d3
	fsub	d1, d3, d1
	adrp	x8, #2142208
	ldr	d3, [x8, #304]
	fmul	d2, d2, d3
	str	x26, [sp, #24]
	mov	x1, x26
	mov	x26, x25
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3985408
	ldr	x27, [x8, #2264]  // sel fill
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3747840  // str "12K"
	add	x8, x8, #1952
	adrp	x9, #3747840  // str "345"
	add	x9, x9, #1984
	stp	x8, x9, [sp, #112]
	adrp	x8, #3747840  // str "1K"
	add	x8, x8, #2016
	adrp	x9, #3747840  // str "89"
	add	x9, x9, #2048
	stp	x8, x9, [sp, #128]
	adrp	x8, #4005888
	ldr	x0, [x8, #2592]
	adrp	x8, #3981312
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #112
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x23, #2640]
	adrp	x8, #3985408
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	w2, #11349
	movk	w2, #254, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x22, #0
	adrp	x8, #3989504
	ldr	x10, [x8, #1720]  // sel bookmarkAt:r:
	nop
	ldr	x8, [x8, #1712]
	stp	x8, x10, [sp, #48]
	adrp	x8, #3989504
	ldr	x8, [x8, #1704]  // sel heartAt:r:
	str	x8, [sp, #40]
	adrp	x8, #3989504
	ldr	x23, [x8, #1728]  // sel shareAt:r:
	adrp	x8, #3981312
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3989504
	adrp	x9, #2142208
	ldr	d13, [x9, #440]
	adrp	x9, #2138112
	ldr	d15, [x9, #3616]
	fmov	d10, #1.00000000
	ldr	x8, [x8, #1688]
	str	x8, [sp, #96]
	mov	x21, x28
	str	x24, [sp, #32]
L5655c:
	scvtf	d0, w22
	fmul	d0, d14, d0
	fadd	d11, d9, d0
	ldr	d0, [x19, x26]
	fmul	d12, d0, d13
	cbz	w22, L565dc
	cmp	w22, #1
	b.eq	L56590
	mov	x1, x23
	cmp	w22, #2
	b.ne	L56594
	ldr	x1, [sp, #56]
	b	L56594
L56590:
	ldr	x1, [sp, #48]
L56594:
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4005888
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	b	L56694
L565dc:
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	v0.16b, v8.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4005888
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x23
	mov	x23, x25
	mov	x25, x27
	mov	x27, x21
	mov	x21, x0
	adrp	x8, #4009984
	ldrsw	x8, [x8, #2304]
	ldr	d0, [x19, x8]
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	sub_556bc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x26, [sp, #80]
	bl	imp_objc_release
	mov	x0, x21
	mov	x21, x27
	mov	x27, x25
	mov	x25, x23
	mov	x23, x24
	ldr	x24, [sp, #32]
	bl	imp_objc_release
L56694:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fadd	d0, d11, d12
	ldr	d2, [x19, x26]
	fmul	d1, d2, d15
	fadd	d1, d0, d1
	fmul	d2, d2, d13
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	x2, x20
	mov	v0.16b, v8.16b
	mov	v3.16b, v10.16b
	mov	w3, #1
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, #4
	b.ne	L5655c
	adrp	x8, #2142208
	ldr	d0, [x8, #448]
	ldr	d1, [sp, #16]
	fmul	d10, d1, d0
	mov	x28, x25
	mov	x25, x26
	adrp	x26, #4005888
	ldr	x0, [x26, #2696]
	adrp	x8, #3985408
	ldr	x20, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2138112
	ldr	d0, [x8, #3152]
	fmov	d9, #1.00000000
	mov	x1, x20
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x24, [sp, #104]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x23, #4005888
	ldr	x0, [x23, #3200]
	ldr	d2, [x19, x25]
	adrp	x8, #2142208
	ldr	d0, [x8, #456]
	fmul	d1, d2, d0
	fsub	d0, d8, d1
	fsub	d1, d10, d1
	nop
	ldr	d3, [x8, #464]
	fmul	d2, d2, d3
	ldr	x21, [sp, #24]
	mov	x1, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	adrp	x8, #2138112
	ldr	d0, [x8, #2304]
	mov	x1, x20
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, #3200]
	ldr	d2, [x19, x25]
	adrp	x8, #2142208
	ldr	d0, [x8, #392]
	fmul	d1, d2, d0
	fsub	d0, d8, d1
	fsub	d1, d10, d1
	fmul	d2, d2, d13
	mov	x1, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x8, [sp, #144]
	adrp	x9, #3629056
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L568a8
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	ldp	d11, d10, [sp, #192]
	ldp	d13, d12, [sp, #176]
	ldp	d15, d14, [sp, #160]
	add	sp, sp, #320
	ret
L568a8:
	bl	imp___stack_chk_fail

// @function 568ac CLDPhoneArt -caption:h: v32@0:8d16d24
CLDPhoneArt_caption_h__568ac:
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
	mov	x19, x0
	adrp	x8, #2142208
	ldr	d0, [x8, #472]
	fmul	d8, d1, d0
	adrp	x8, #4009984
	ldrsw	x24, [x8, #2324]
	ldr	d0, [x0, x24]
	fmov	d12, #5.00000000
	fmul	d0, d0, d12
	adrp	x8, #3989504
	ldr	x21, [x8, #1736]  // sel widthOf:size:bold:
	adrp	x22, #3747840  // str "@nebeesny"
	add	x22, x22, #2080
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	ldr	d0, [x19, x24]
	fmul	d0, d0, d12
	adrp	x8, #3989504
	ldr	x20, [x8, #1688]  // sel words:at:size:alpha:bold:align:
	fmov	d9, #1.00000000
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	mov	v1.16b, v8.16b
	mov	v2.16b, v0.16b
	mov	v3.16b, v9.16b
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	d0, [x19, x24]
	fmul	d0, d0, d12
	fadd	d10, d10, d0
	adrp	x8, #4009984
	ldrsw	x25, [x8, #2308]
	ldr	d0, [x19, x25]
	adrp	x8, #2138112
	ldr	d13, [x8, #1856]
	fcmp	d0, d13
	b.le	L56a30
	adrp	x0, #3747840  // str "21 \u0447\u0430\u0441"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3735552  // str " \u00b7 "
	add	x0, x0, #2880
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	d0, [x19, x24]
	adrp	x8, #2142208
	ldr	d11, [x8, #280]
	fmul	d2, d0, d11
	ldr	d0, [x19, x25]
	adrp	x8, #2138112
	ldr	d1, [x8, #1568]
	fmul	d3, d0, d1
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	w3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	d0, [x19, x24]
	fmul	d0, d0, d11
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	mov	w3, #0
	bl	imp_objc_msgSend
	ldr	d1, [x19, x25]
	fmul	d0, d0, d1
	fadd	d10, d10, d0
	mov	x0, x23
	bl	imp_objc_release
L56a30:
	adrp	x8, #4009984
	ldrsw	x28, [x8, #2312]
	ldr	d11, [x19, x28]
	fcmp	d11, d13
	adrp	x26, #4005888
	adrp	x27, #4005888
	adrp	x25, #2138112
	adrp	x23, #3985408
	b.le	L56b4c
	ldr	d0, [x19, x24]
	adrp	x8, #2142208
	ldr	d1, [x8, #304]
	fmul	d1, d0, d1
	fadd	d10, d10, d1
	adrp	x8, #2138112
	ldr	d1, [x8, #3944]
	fmul	d2, d0, d1
	ldr	x0, [x26, #3200]
	fsub	d0, d10, d2
	fsub	d1, d8, d2
	fadd	d2, d2, d2
	adrp	x8, #3985408
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	d0, [x19, x24]
	adrp	x8, #2138112
	ldr	d1, [x8, #1624]
	fmul	d0, d0, d1
	adrp	x8, #3985408
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	bl	imp_objc_msgSend
	ldr	x0, [x27, #2696]
	ldr	d0, [x25, #1672]
	fmul	d11, d11, d0
	ldr	x1, [x23, #24]
	fmov	d0, #1.00000000
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3985408
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, x24]
	adrp	x8, #2138112
	ldr	d1, [x8, #3672]
	fmul	d2, d0, d1
	adrp	x2, #3747840  // str "i"
	add	x2, x2, #2144
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v3.16b, v11.16b
	mov	w3, #1
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	d11, [x19, x28]
L56b4c:
	fsub	d0, d9, d11
	ldr	d2, [x19, x24]
	fcmp	d0, d13
	b.le	L56c60
	adrp	x8, #2138112
	ldr	d1, [x8, #1688]
	fmul	d9, d2, d1
	ldr	x0, [x27, #2696]
	nop
	ldr	d1, [x8, #3016]
	fmul	d1, d0, d1
	ldr	x1, [x23, #24]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	d2, [x19, x24]
	ldr	x0, [x26, #3200]
	fmul	d0, d2, d12
	fmov	d1, #4.00000000
	fmul	d1, d2, d1
	fadd	d1, d8, d1
	mov	x8, #4633922541587529728
	fmov	d3, x8
	fmul	d2, d2, d3
	fmov	d3, #0.50000000
	fmul	d10, d9, d3
	adrp	x8, #3989504
	ldr	x21, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x1, x21
	mov	v3.16b, v9.16b
	mov	v4.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3985408
	ldr	x23, [x8, #2264]  // sel fill
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #3200]
	ldr	d2, [x19, x24]
	fmul	d0, d2, d12
	fmov	d1, #8.00000000
	fmul	d1, d2, d1
	fadd	d1, d8, d1
	mov	x8, #4631670741773844480
	fmov	d3, x8
	fmul	d2, d2, d3
	mov	x1, x21
	mov	v3.16b, v9.16b
	mov	v4.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	d2, [x19, x24]
L56c60:
	fmul	d0, d2, d12
	adrp	x8, #2142208
	ldr	d1, [x8, #480]
	fmul	d1, d2, d1
	fadd	d1, d8, d1
	nop
	ldr	d3, [x8, #440]
	fmul	d2, d2, d3
	adrp	x2, #3747840  // str "\u266b  SkyTok \u00b7 original sound"
	add	x2, x2, #2176
	ldr	d3, [x25, #1672]
	mov	x0, x19
	mov	x1, x20
	mov	w3, #0
	mov	x4, #0
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	b	imp_objc_msgSend

// @function 56cc4 CLDPhoneArt -nav:h: v32@0:8d16d24
CLDPhoneArt_nav_h__56cc4:
	sub	sp, sp, #384
	stp	d15, d14, [sp, #224]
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
	mov	x26, x0
	adrp	x8, #4009984
	ldrsw	x8, [x8, #2316]
	ldr	d8, [x0, x8]
	adrp	x8, #4009984
	ldrsw	x19, [x8, #2324]
	ldr	d2, [x0, x19]
	fmov	d3, #-16.00000000
	fmul	d3, d2, d3
	fadd	d3, d1, d3
	fmov	d4, #-2.50000000
	fmul	d4, d2, d4
	fmul	d4, d8, d4
	fadd	d11, d3, d4
	fmov	d3, #7.00000000
	fmul	d3, d2, d3
	fmul	d10, d8, d3
	fmov	d3, #-14.00000000
	fmul	d3, d2, d3
	fmul	d3, d8, d3
	fadd	d13, d0, d3
	fmov	d0, #-3.00000000
	fmul	d0, d2, d0
	fmul	d0, d8, d0
	fadd	d0, d1, d0
	fsub	d12, d0, d11
	adrp	x27, #4005888
	ldr	x0, [x27, #2696]
	adrp	x8, #3981312
	ldr	x1, [x8, #4008]  // sel blackColor
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x27, #2696]
	adrp	x8, #3985408
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #2138112
	ldr	d0, [x8, #3136]
	nop
	ldr	d3, [x8, #2304]
	fmov	d2, #0.12500000
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	sub_556bc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2256]  // sel setFill
	stur	x1, [x29, #-160]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4005888
	ldr	d0, [x26, x19]
	ldr	x0, [x8, #3200]
	fmov	d9, #6.50000000
	fmul	d0, d0, d9
	fmul	d4, d8, d0
	adrp	x8, #3989504
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	str	x1, [sp, #112]
	stp	d13, d10, [x29, #-176]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2264]  // sel fill
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	d0, [x8, #1856]
	str	d8, [sp, #104]
	fcmp	d8, d0
	adrp	x20, #3985408
	b.le	L56f2c
	adrp	x8, #4005888
	ldr	x24, [x8, #3200]
	ldr	d0, [x26, x19]
	fmov	d1, #0.25000000
	fmul	d4, d0, d1
	ldp	d2, d0, [x29, #-176]
	mov	v1.16b, v11.16b
	mov	v3.16b, v12.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	ldr	d4, [x26, x19]
	fmul	d4, d4, d9
	ldr	d8, [sp, #104]
	fmul	d4, d8, d4
	mov	x0, x24
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	d0, [x26, x19]
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	adrp	x8, #3985408
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	bl	imp_objc_msgSend
	ldr	x0, [x27, #2696]
	adrp	x8, #2138112
	ldr	d0, [x8, #3152]
	fmul	d1, d8, d0
	ldr	x1, [x20, #24]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3985408
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L56f2c:
	ldr	d0, [x26, x19]
	fmov	d1, #6.00000000
	fmul	d0, d0, d1
	fadd	d8, d11, d0
	adrp	x8, #4005888
	ldr	x0, [x8, #2640]
	adrp	x8, #3981312
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	mov	x0, x25
	bl	imp_objc_release
	ldr	x9, [x20, #24]
	adrp	x8, #3985408
	ldr	x8, [x8, #3680]  // sel bezierPathWithOvalInRect:
	stp	x8, x9, [sp, #152]
	adrp	x8, #3985408
	ldr	x9, [x8, #2680]  // sel colorFromHex:
	nop
	ldr	x8, [x8, #104]
	stp	x8, x9, [sp, #80]
	fmov	d13, xzr
	mov	w25, #2
	adrp	x8, #2138112
	ldr	d0, [x8, #1792]
	str	d0, [sp, #184]
	nop
	ldr	d0, [x8, #1912]
	str	d0, [sp, #176]
	adrp	x8, #2142208
	ldr	d0, [x8, #496]
	str	d0, [sp, #72]
	nop
	ldr	d0, [x8, #440]
	str	d0, [sp, #64]
	adrp	x8, #2138112
	ldr	d0, [x8, #4000]
	str	d0, [sp, #56]
	nop
	ldr	d0, [x8, #4080]
	str	d0, [sp, #48]
	nop
	ldr	d0, [x8, #1984]
	str	d0, [sp, #40]
	adrp	x8, #2142208
	ldr	d0, [x8, #504]
	str	d0, [sp, #32]
	adrp	x8, #2134016
	ldr	d0, [x8, #3944]
	str	d0, [sp, #24]
	nop
	ldr	d0, [x8, #1656]
	str	d0, [sp, #16]
	adrp	x8, #2138112
	ldr	d0, [x8, #456]
	str	d0, [sp, #8]
	adrp	x8, #2134016
	ldr	d0, [x8, #1672]
	str	d0, [sp]
	fmov	d10, #1.00000000
	adrp	x8, #2138112
	ldr	d0, [x8, #272]
	str	d0, [sp, #144]
	adrp	x8, #2134016
	ldr	d0, [x8, #4056]
	str	d0, [sp, #136]
	adrp	x8, #2138112
	ldr	d0, [x8, #488]
	str	d0, [sp, #128]
	ldur	x23, [x29, #-160]
	adrp	x24, #4001792
	ldr	d15, [sp, #56]
	ldr	x21, [sp, #168]
L57070:
	ldp	d1, d0, [sp, #176]
	fmul	d0, d13, d0
	fadd	d0, d0, d1
	ldur	d1, [x29, #-176]
	fmul	d0, d1, d0
	ldur	d1, [x29, #-168]
	fadd	d9, d1, d0
	cbz	w25, L57114
	ldr	x0, [x27, #2696]
	cmp	w25, #2
	ldr	d0, [sp, #144]
	fcsel	d1, d10, d0, eq
	ldr	x1, [sp, #160]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4001792
	ldr	x0, [x8, #3200]
	ldr	d2, [x26, x19]
	ldp	d3, d0, [sp, #128]
	fmul	d1, d2, d0
	fsub	d0, d9, d1
	fsub	d1, d8, d1
	fmul	d2, d2, d3
	ldr	x1, [sp, #152]
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L5739c
L57114:
	adrp	x22, #4001792
	ldr	x0, [x22, #2640]
	ldr	x27, [sp, #88]
	mov	x1, x27
	mov	w2, #62702
	movk	w2, #37, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x22, x26
	ldr	x26, [sp, #120]
	mov	x1, x26
	ldr	d12, [sp, #104]
	mov	v0.16b, v12.16b
	bl	sub_556bc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #3200]
	ldr	d4, [x22, x19]
	ldp	d10, d0, [sp, #64]
	fmul	d0, d4, d0
	fadd	d0, d9, d0
	fmul	d1, d4, d10
	fsub	d1, d8, d1
	fmov	d14, #11.00000000
	fmul	d2, d4, d14
	fmul	d3, d4, d15
	ldr	d11, [sp, #48]
	fmul	d5, d4, d11
	mov	v14.16b, v8.16b
	ldr	d8, [sp, #40]
	fmul	d4, d4, d8
	fmul	d4, d12, d4
	fadd	d4, d5, d4
	ldr	x23, [sp, #112]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4001792
	ldr	x0, [x8, #2640]
	mov	x1, x27
	mov	w2, #11349
	movk	w2, #254, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x26
	mov	x26, x22
	mov	v0.16b, v12.16b
	bl	sub_556bc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldur	x1, [x29, #-160]
	bl	imp_objc_msgSend
	mov	x0, x28
	adrp	x27, #4001792
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #3200]
	ldr	d4, [x22, x19]
	ldr	d0, [sp, #32]
	fmul	d0, d4, d0
	fadd	d0, d9, d0
	fmul	d1, d4, d10
	fsub	d1, d14, d1
	fmov	d2, #11.00000000
	fmul	d2, d4, d2
	fmul	d3, d4, d15
	fmul	d5, d4, d11
	fmul	d4, d4, d8
	fmul	d4, d12, d4
	fadd	d4, d5, d4
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldur	x1, [x29, #-160]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #3200]
	ldr	d4, [x22, x19]
	fmov	d0, #-5.50000000
	fmul	d0, d4, d0
	fadd	d0, d9, d0
	fmul	d1, d4, d10
	fsub	d1, d14, d1
	fmov	d2, #11.00000000
	fmul	d2, d4, d2
	fmul	d3, d4, d15
	fmul	d5, d4, d11
	fmul	d4, d4, d8
	mov	v8.16b, v14.16b
	fmul	d4, d12, d4
	fadd	d4, d5, d4
	mov	x1, x23
	ldur	x23, [x29, #-160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	d3, [x22, x19]
	ldp	d11, d10, [sp, #16]
	fmul	d0, d3, d10
	fsub	d0, d9, d0
	fmul	d1, d3, d11
	fsub	d1, d14, d1
	ldp	d14, d12, [sp]
	fmul	d2, d3, d12
	fmul	d3, d3, d14
	bl	imp_UIRectFill
	ldr	d3, [x22, x19]
	fmul	d0, d3, d11
	fsub	d0, d9, d0
	fmul	d1, d3, d10
	fmov	d10, #1.00000000
	fsub	d1, d8, d1
	fmul	d2, d3, d14
	fmul	d3, d3, d12
	bl	imp_UIRectFill
L5739c:
	fadd	d13, d13, d10
	sub	w25, w25, #1
	cmn	w25, #3
	b.ne	L57070
	ldr	x0, [sp, #120]
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	ldp	d9, d8, [sp, #272]
	ldp	d11, d10, [sp, #256]
	ldp	d13, d12, [sp, #240]
	ldp	d15, d14, [sp, #224]
	add	sp, sp, #384
	b	imp_objc_release

// @function 573e0 CLDPhoneArt -status:h: v32@0:8d16d24
CLDPhoneArt_status_h__573e0:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #16]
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
	str	d1, [sp, #8]
	mov	v9.16b, v0.16b
	mov	x19, x0
	adrp	x8, #4005888
	ldrsw	x25, [x8, #2324]
	ldr	d2, [x0, x25]
	fmov	d0, #8.00000000
	fmul	d0, d2, d0
	adrp	x8, #2138112
	ldr	d1, [x8, #512]
	fmul	d1, d2, d1
	fmov	d3, #4.00000000
	fmul	d2, d2, d3
	adrp	x8, #3985408
	ldr	x1, [x8, #1688]  // sel words:at:size:alpha:bold:align:
	adrp	x2, #3743744  // str "12:00"
	add	x2, x2, #2208
	fmov	d10, #1.00000000
	mov	v3.16b, v10.16b
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	adrp	x26, #4001792
	ldr	x0, [x26, #2696]
	adrp	x8, #3977216
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3981312
	ldr	x20, [x8, #2256]  // sel setFill
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #4001792
	ldr	x0, [x27, #3200]
	fmov	d0, #0.50000000
	fmul	d1, d9, d0
	ldr	d4, [x19, x25]
	fmov	d0, #-13.00000000
	fmul	d0, d4, d0
	str	d1, [sp]
	fadd	d0, d1, d0
	adrp	x8, #2134016
	ldr	d1, [x8, #1688]
	fmul	d1, d4, d1
	fmov	d2, #26.00000000
	fmul	d2, d4, d2
	adrp	x8, #2138112
	ldr	d14, [x8, #328]
	fmul	d3, d4, d14
	adrp	x8, #2134016
	ldr	d5, [x8, #3616]
	fmul	d4, d4, d5
	adrp	x8, #3985408
	ldr	x21, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3981312
	ldr	x22, [x8, #2264]  // sel fill
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	adrp	x8, #3981312
	ldr	x24, [x8, #104]  // sel whiteColor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fmov	d15, xzr
	mov	w23, #4
	fmov	d8, #-22.00000000
	adrp	x8, #2134016
	ldr	d13, [x8, #4080]
	nop
	ldr	d11, [x8, #1672]
	nop
	ldr	d12, [x8, #1984]
L57578:
	ldr	d2, [x19, x25]
	fmul	d0, d2, d8
	fadd	d0, d9, d0
	fmul	d1, d15, d13
	fmul	d1, d1, d2
	fadd	d0, d1, d0
	fmul	d1, d15, d11
	fadd	d1, d1, d12
	fmul	d3, d1, d2
	fmul	d1, d2, d14
	fsub	d1, d1, d3
	bl	imp_UIRectFill
	fadd	d15, d15, d10
	subs	w23, w23, #1
	b.ne	L57578
	ldr	x0, [x27, #3200]
	ldr	d4, [x19, x25]
	fmov	d0, #-14.00000000
	fmul	d0, d4, d0
	fadd	d0, d9, d0
	adrp	x8, #2138112
	ldr	d1, [x8, #440]
	fmul	d1, d4, d1
	fmov	d2, #6.50000000
	fmul	d2, d4, d2
	fmov	d3, #3.00000000
	fmul	d3, d4, d3
	adrp	x8, #2134016
	ldr	d10, [x8, #1568]
	fmul	d4, d4, d10
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	d0, [x19, x25]
	fmov	d8, #0.50000000
	fmul	d0, d0, d8
	adrp	x8, #3981312
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3981312
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	d3, [x19, x25]
	adrp	x8, #2138112
	ldr	d0, [x8, #520]
	fmul	d0, d3, d0
	fadd	d0, d9, d0
	nop
	ldr	d1, [x8, #528]
	fmul	d1, d3, d1
	adrp	x8, #2134016
	ldr	d2, [x8, #3928]
	fmul	d2, d3, d2
	fmul	d3, d3, d13
	bl	imp_UIRectFill
	ldr	d3, [x19, x25]
	adrp	x8, #2138112
	ldr	d0, [x8, #536]
	fmul	d0, d3, d0
	fadd	d0, d9, d0
	nop
	ldr	d1, [x8, #488]
	fmul	d1, d3, d1
	adrp	x8, #2134016
	ldr	d2, [x8, #1624]
	fmul	d2, d3, d2
	bl	imp_UIRectFill
	ldr	x0, [x26, #2696]
	adrp	x8, #3981312
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d0, #1.00000000
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #3200]
	ldr	d3, [x19, x25]
	fmov	d0, #-15.00000000
	fmul	d0, d3, d0
	ldp	d1, d2, [sp]
	fadd	d0, d1, d0
	adrp	x8, #2138112
	ldr	d1, [x8, #544]
	fmul	d1, d3, d1
	fadd	d1, d2, d1
	fmov	d2, #30.00000000
	fmul	d2, d3, d2
	fmul	d4, d3, d8
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #176
	b	imp_objc_release

// @function 577a0 CLDPhoneArt -.cxx_destruct v16@0:8
CLDPhoneArt__cxx_destruct_577a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4005888
	ldrsw	x8, [x8, #2328]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4005888
	ldrsw	x8, [x8, #2296]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
