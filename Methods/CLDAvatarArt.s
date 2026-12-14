// @function 577e0 CLDAvatarArt +art @16@0:8
CLDAvatarArt_class_art_577e0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_alloc
	adrp	x8, #3977216
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2134016
	ldr	d2, [x8, #1832]
	adrp	x8, #2138112
	ldr	d3, [x8, #552]
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 57818 CLDAvatarArt -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDAvatarArt_initWithFrame__57818:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #4005888
	ldr	x8, [x8, #1320]
	stp	x0, x8, [sp]
	adrp	x8, #3977216
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L57a7c
	adrp	x8, #4001792
	ldr	x0, [x8, #2696]
	adrp	x8, #3977216
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3985408
	ldr	x1, [x8, #1560]  // sel setIsAccessibilityElement:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #3743744  // str "\u041a\u0430\u043a \u0432\u044b\u0433\u043b\u044f\u0434\u0438\u0442 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0430"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x23, #4001792
	ldr	x0, [x23, #3496]
	adrp	x8, #3977216
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4005888
	ldrsw	x22, [x8, #2332]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3624960
	ldr	x8, [x8, #944]
	ldr	x2, [x8]
	ldr	x0, [x19, x22]
	adrp	x8, #3985408
	ldr	x21, [x8, #1744]  // sel setContentsGravity:
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x23, #3496]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4005888
	ldrsw	x23, [x8, #2336]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3624960
	ldr	x8, [x8, #952]
	ldr	x2, [x8]
	ldr	x0, [x19, x23]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3985408
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4005888
	ldrsw	x21, [x8, #2340]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x19, x21]
	ldr	x0, [x19, x23]
	adrp	x8, #3981312
	ldr	x1, [x8, #4064]  // sel setMask:
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, x22]
	adrp	x8, #3981312
	ldr	x22, [x8]  // sel addSublayer:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x23]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4001792
	ldr	x0, [x8, #2616]
	adrp	x8, #3977216
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3985408
	ldr	x3, [x8, #1568]  // sel changed:
	adrp	x8, #3690496
	nop
	ldr	x4, [x8, #160]
	adrp	x8, #3985408
	ldr	x1, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x2, x19
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L57a7c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 57a98 CLDAvatarArt -dealloc v16@0:8
CLDAvatarArt_dealloc_57a98:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4001792
	ldr	x0, [x8, #2616]
	adrp	x8, #3977216
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #880]  // sel removeObserver:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4005888
	ldr	x8, [x8, #1320]
	stp	x19, x8, [sp]
	adrp	x8, #3985408
	ldr	x1, [x8, #888]  // sel dealloc
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 57b10 CLDAvatarArt -changed: v24@0:8@16
CLDAvatarArt_changed__57b10:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3624960
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2134016
	ldr	d0, [x8, #1600]
	adr	x8, #56
	nop
	str	d0, [sp, #16]
	adrp	x9, #3624960
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x0, #3624960
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 57b78 CLDAvatarArt -setPicture: v24@0:8@16
CLDAvatarArt_setPicture__57b78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4005888
	ldrsw	x8, [x8, #2344]
	add	x0, x0, x8
	mov	x1, x2
	bl	imp_objc_storeStrong
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3985408
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 57bcc CLDAvatarArt -setFramed: v20@0:8B16
CLDAvatarArt_setFramed__57bcc:
	adrp	x8, #4005888
	ldrsw	x8, [x8, #2348]
	strb	w2, [x0, x8]
	adrp	x8, #3985408
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	b	imp_objc_msgSend

// @function 57be4 CLDAvatarArt -setFrameID: v24@0:8@16
CLDAvatarArt_setFrameID__57be4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x2
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldrsw	x9, [x8, #2352]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3985408
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 57c34 CLDAvatarArt -layoutSubviews v16@0:8
CLDAvatarArt_layoutSubviews_57c34:
	sub	sp, sp, #192
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x8, #4005888
	ldr	x8, [x8, #1320]
	stp	x0, x8, [sp, #32]
	adrp	x8, #3981312
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4001792
	ldr	x0, [x8, #2568]
	adrp	x8, #3977216
	ldr	x26, [x8, #2720]  // sel shared
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3977216
	ldr	x21, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3719168  // str "feature.avatarShape"
	add	x2, x2, #3168
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L57d14
	adrp	x8, #3977216
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3719168  // str "avatar.shape"
	add	x2, x2, #3200
	mov	x0, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	cbz	x0, L57d14
	adrp	x2, #3719168  // str "feature.avatarShape"
	add	x2, x2, #3168
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L57d18
	adrp	x2, #3719168  // str "avatar.spin"
	add	x2, x2, #2624
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	str	w0, [sp, #20]
	b	L57d1c
L57d14:
	str	xzr, [sp, #8]
L57d18:
	str	wzr, [sp, #20]
L57d1c:
	adrp	x8, #3977216
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3719168  // str "avatar.spinSpeed"
	add	x2, x2, #2720
	str	x20, [sp]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, #30.00000000
	fcmp	d8, d0
	fmov	d12, #1.00000000
	fccmp	d8, d12, #8, ls
	fmov	d0, #8.00000000
	fcsel	d8, d8, d0, ge
	adrp	x8, #3977216
	ldr	x27, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fmov	d0, #-24.00000000
	fadd	d0, d3, d0
	mov	x8, #4636455816377925632
	fmov	d1, x8
	fmin	d9, d0, d1
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fsub	d0, d2, d9
	fmov	d11, #0.50000000
	fmul	d10, d0, d11
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fsub	d0, d3, d9
	fmul	d11, d0, d11
	adrp	x20, #4001792
	ldr	x0, [x20, #2856]
	adrp	x8, #3981312
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3981312
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldrsw	x21, [x8, #2336]
	ldr	x0, [x19, x21]
	adrp	x8, #3977216
	ldr	x23, [x8, #3120]  // sel setFrame:
	mov	x1, x23
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3985408
	ldr	x28, [x8, #1760]  // sel picture
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #3981312
	ldr	x24, [x8, #2136]  // sel CGImage
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x21]
	adrp	x8, #3981312
	ldr	x25, [x8, #2144]  // sel setContents:
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L57ea4
	ldr	x0, [x19, x21]
	adrp	x8, #3977216
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L57f30
L57ea4:
	adrp	x8, #4001792
	ldr	x0, [x8, #2640]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x21]
	adrp	x8, #3977216
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L57f30:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldrsw	x28, [x8, #2340]
	ldr	x0, [x19, x28]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldr	x0, [x8, #3488]
	ldr	w8, [sp, #20]
	cbz	w8, L57f94
	adrp	x8, #3985408
	ldr	x1, [x8, #1768]  // sel spinPathForShape:inRect:
	ldr	x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	w22, #0
	mov	w20, #1
	b	L57fb0
L57f94:
	adrp	x8, #3985408
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
	ldr	x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	w20, #0
	mov	w22, #1
L57fb0:
	mov	x0, x26
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #3981312
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x28]
	adrp	x8, #3981312
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	cbz	w22, L57fe8
	mov	x0, x26
	bl	imp_objc_release
L57fe8:
	cbz	w20, L57ff4
	mov	x0, x26
	bl	imp_objc_release
L57ff4:
	adrp	x8, #3985408
	ldr	x1, [x8, #1776]  // sel frameID
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbnz	x0, L58034
	adrp	x20, #3739648  // str "rays"
	add	x20, x20, #2272
	adrp	x8, #3981312
	ldr	x1, [x8, #1784]  // sel framed
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
L58034:
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x8, #4611686018427387904
	str	x8, [sp, #24]
	cbz	x26, L580bc
	adrp	x8, #3981312
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w3, eq
	add	x4, sp, #24
	mov	x0, x26
	ldr	x1, [sp, #8]
	ldr	w27, [sp, #20]
	mov	x2, x27
	bl	sub_dcedc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	d0, [sp, #24]
	fmov	d1, #-1.00000000
	fadd	d12, d0, d1
	b	L580c4
L580bc:
	mov	x22, #0
	ldr	w27, [sp, #20]
L580c4:
	fmul	d0, d12, d9
	fmov	d1, #-0.50000000
	fmul	d4, d0, d1
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4001792
	ldrsw	x20, [x8, #2332]
	ldr	x0, [x19, x20]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3620864
	ldr	x8, [x8, #944]
	ldr	x2, [x8]
	ldr	x0, [x19, x20]
	adrp	x8, #3981312
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	bl	imp_objc_msgSend
	adrp	x8, #3973120
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3739648  // str "rays"
	add	x2, x2, #2272
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	fmov	d0, #5.00000000
	fmov	d1, xzr
	fcsel	d0, d1, d0, ne
	ldr	x0, [x19, x20]
	adrp	x8, #3977216
	ldr	x1, [x8, #240]  // sel setZPosition:
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x0, [x8, #2856]
	adrp	x8, #3977216
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x24, [x8, #3488]
	ldr	x25, [x19, x20]
	cbz	w27, L581bc
	adrp	x2, #3739648  // str "rays"
	add	x2, x2, #2272
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L581c4
	mov	w3, #1
	b	L581dc
L581bc:
	mov	w3, #0
	b	L581dc
L581c4:
	adrp	x2, #3731456  // str "lace"
	add	x2, x2, #1280
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x3, x0
L581dc:
	ldr	x20, [sp]
	adrp	x8, #3981312
	ldr	x1, [x8, #1792]  // sel spinLayer:seconds:on:
	mov	x0, x24
	mov	x2, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x0, [x8, #3488]
	ldr	x2, [x19, x28]
	ldr	x4, [x19, x21]
	adrp	x8, #3981312
	ldr	x1, [x8, #704]  // sel spinLayer:seconds:on:base:
	mov	v0.16b, v8.16b
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	add	sp, sp, #192
	ret

// @function 58290 CLDAvatarArt -.cxx_destruct v16@0:8
CLDAvatarArt__cxx_destruct_58290:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2352]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2344]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2340]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2332]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2336]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
