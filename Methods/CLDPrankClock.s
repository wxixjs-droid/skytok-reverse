// @function 1dfd14 CLDPrankClock +lag: v24@0:8@16
CLDPrankClock_class_lag__1dfd14:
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
	sub	sp, sp, #464
	mov	x0, x2
	adrp	x8, #2019328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2396160
	ldr	x0, [x8, #2568]
	adrp	x8, #2371584
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2158592  // str "fun.lags"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L1dfe20
	adrp	x28, #4624384
	ldr	x8, [x28, #2792]
	cbnz	x8, L1dfe4c
	adrp	x8, #2396160
	ldr	x0, [x8, #2992]
	adrp	x8, #2375680
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	cbnz	x0, L1dfdf4
	adrp	x8, #4624384
	ldrb	w8, [x8, #2768]
	tbnz	w8, #0, L1dfdf4
	bl	sub_1e18e8
	tbz	w0, #0, L1dfe9c
L1dfdf4:
	mov	x0, x20
	bl	imp_objc_release
L1dfdfc:
	adrp	x8, #4624384
	ldr	x8, [x8, #2784]
	cbnz	x8, L1dfe18
	adrp	x8, #4624384
	ldr	d0, [x8, #2800]
	fcmp	d0, #0.0
	b.eq	L1dfe4c
L1dfe18:
	bl	sub_1e1850
	b	L1dfe4c
L1dfe20:
	adrp	x8, #4624384
	ldr	x8, [x8, #2784]
	cbnz	x8, L1dfe48
	adrp	x8, #4624384
	ldr	x8, [x8, #2792]
	cbnz	x8, L1dfe48
	adrp	x8, #4624384
	ldr	d0, [x8, #2800]
	fcmp	d0, #0.0
	b.eq	L1dfe4c
L1dfe48:
	bl	sub_1e1850
L1dfe4c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #2019328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e1148
	add	sp, sp, #464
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
L1dfe9c:
	bl	imp_CACurrentMediaTime
	adrp	x8, #4624384
	ldr	d1, [x8, #2824]
	fsub	d1, d0, d1
	fmov	d2, #0.50000000
	fcmp	d1, d2
	b.pl	L1dfed0
	adrp	x8, #4624384
	ldrb	w21, [x8, #2832]
	mov	x0, x20
	bl	imp_objc_release
	cbnz	w21, L1e01e0
	b	L1dfdfc
L1dfed0:
	str	d0, [x8, #2824]
	adrp	x0, #4624384
	add	x0, x0, #2776
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #2416]  // sel isViewLoaded
	bl	imp_objc_msgSend
	cbz	w0, L1e01c0
	adrp	x8, #2371584
	ldr	x22, [x8, #3176]  // sel view
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2375680
	ldr	x24, [x8, #1280]  // sel window
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1e01a4
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #1464]  // sel isHidden
	str	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w26, #0, L1e01c0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #3008]  // sel bounds
	str	x1, [sp, #200]
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x25
	str	x1, [sp, #192]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIntersectsRect
	tbz	w0, #0, L1e01b0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	nop
	ldr	d0, #525720
	fmul	d9, d2, d0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d8, d9
	b.mi	L1e01c0
	adrp	x8, #2367488
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbnz	x24, L1e01c0
	adrp	x1, #2240512  // str "currentTabNameForSharePlayEntrance"
	add	x1, x1, #1184
	mov	x0, x21
	bl	sub_1e1b24
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	adrp	x1, #2240512  // str "currentFeedTabItemChannelID"
	add	x1, x1, #1216
	mov	x0, x21
	bl	sub_1e1b24
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	adrp	x8, #4620288
	ldr	w9, [x8, #2836]
	cmp	w9, #3
	b.gt	L1e0180
	add	w9, w9, #1
	str	w9, [x8, #2836]
	adrp	x8, #2392064
	ldr	x24, [x8, #2560]
	adrp	x1, #2240512  // str "currentTabItemType"
	add	x1, x1, #1280
	mov	x0, x21
	bl	sub_1e1b24
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x8, [sp, #136]
	stp	x8, x0, [sp, #8]
	ldr	x8, [sp, #144]
	str	x8, [sp]
	adrp	x2, #2240512  // str "lags: feed tab name=%@ channel=%@ type=%@"
	add	x2, x2, #1248
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L1e0180:
	sub	x8, x29, #240
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8]
	ldr	x8, [sp, #144]
	cbz	x8, L1e0a0c
	mov	w23, #0
	ldr	x24, [sp, #144]
	b	L1e0a30
L1e01a4:
	mov	x0, x23
L1e01a8:
	bl	imp_objc_release
	b	L1e01c4
L1e01b0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1e01c0:
	mov	w25, #0
L1e01c4:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4620288
	strb	w25, [x8, #2832]
	mov	x0, x20
	bl	imp_objc_release
	tbz	w25, #0, L1dfdfc
L1e01e0:
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x26, #4620288
	ldr	d0, [x26, #2800]
	fcmp	d0, #0.0
	b.eq	L1e0214
	adrp	x8, #4620288
	ldr	d1, [x8, #2808]
	fcmp	d8, d1
	b.ge	L1e025c
	fcmp	d8, d0
	b.mi	L1dfe4c
	b	L1e0364
L1e0214:
	nop
	ldr	d0, #525376
	fadd	d0, d8, d0
	str	d0, [x26, #2800]
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #820484
	fdiv	d0, d0, d1
	fmov	d1, #2.50000000
	fmul	d0, d0, d1
	fmov	d1, #4.50000000
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	adrp	x8, #4620288
	str	d0, [x8, #2808]
	b	L1dfe4c
L1e025c:
	adrp	x8, #4620288
	ldr	x8, [x8, #2784]
	cbz	x8, L1e0360
	bl	sub_1de5b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2367488
	ldr	x21, [x8, #3816]  // sel presentedViewController
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1e07d8
	adrp	x8, #2371584
	ldr	x22, [x8, #1296]  // sel isBeingDismissed
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
L1e02e4:
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L1e07e0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x23
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1e07d8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L1e02e4
L1e0360:
	str	d8, [x26, #2800]
L1e0364:
	adrp	x8, #4620288
	ldrb	w8, [x8, #2816]
	cmp	w8, #1
	b.ne	L1e03d8
	adrp	x20, #4620288
	ldr	x0, [x20, #2784]
	adrp	x8, #2371584
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2784]
	str	xzr, [x20, #2784]
	bl	imp_objc_release
	adrp	x8, #4620288
	strb	wzr, [x8, #2816]
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #820108
	fdiv	d0, d0, d1
	nop
	ldr	d1, #526408
	fmul	d0, d0, d1
	nop
	ldr	d1, #524964
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	str	d0, [x26, #2800]
	b	L1dfe4c
L1e03d8:
	bl	sub_1de5b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #1208]  // sel snapshotViewAfterScreenUpdates:
	mov	w2, #0
	bl	imp_objc_msgSend
	str	x0, [sp, #208]
	mov	x29, x29
	ldr	x0, [sp, #208]
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1e09e8
	adrp	x8, #2367488
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	w0, #100
	bl	imp_arc4random_uniform
	cmp	w0, #54
	b.hi	L1e074c
	mov	w0, #10000
	bl	imp_arc4random_uniform
	mov	x23, x0
	mov	w0, #10000
	bl	imp_arc4random_uniform
	mov	x24, x0
	mov	w0, #100
	bl	imp_arc4random_uniform
	nop
	ldr	d10, #819884
	fmov	d9, xzr
	adrp	x25, #524288
	cmp	w0, #29
	b.hi	L1e04c4
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d10
	ldr	d1, [x25, #3048]
	fmul	d0, d0, d1
	adrp	x8, #1236992
	ldr	d1, [x8, #856]
	fadd	d9, d0, d1
L1e04c4:
	ucvtf	d0, w23
	fdiv	d0, d0, d10
	mov	x8, #4629700416936869888
	fmov	d1, x8
	fmul	d0, d0, d1
	fmov	d1, #-16.00000000
	fadd	d11, d0, d1
	ucvtf	d0, w24
	fdiv	d0, d0, d10
	mov	x8, #4631389266797133824
	fmov	d1, x8
	fmul	d0, d0, d1
	fmov	d1, #-22.00000000
	fadd	d10, d0, d1
	adrp	x8, #2392064
	ldr	x22, [x8, #2744]
	adrp	x8, #2015232
	ldr	x8, [x8, #768]
	str	x8, [sp, #240]
	nop
	ldr	d0, #524588
	str	d0, [sp, #248]
	adr	x8, #5540
	nop
	adrp	x9, #2101248
	add	x9, x9, #3200
	stp	x8, x9, [sp, #256]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #192]
	str	x0, [sp, #272]
	stp	d11, d10, [sp, #280]
	str	d9, [sp, #296]
	adrp	x8, #2371584
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	ldr	d0, [x25, #3048]
	add	x2, sp, #240
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2392064
	ldr	x0, [x8, #3384]
	adrp	x8, #2371584
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2174976  // str "position.x"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x22, #2392064
	ldr	x0, [x22, #2576]
	adrp	x8, #2367488
	ldr	x28, [x8, #2736]  // sel numberWithInt:
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	stur	x0, [x29, #-240]
	ldr	x0, [x22, #2576]
	mov	x1, x28
	mov	w2, #-5
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	str	x0, [sp, #184]
	stur	x0, [x29, #-232]
	ldr	x0, [x22, #2576]
	mov	x1, x28
	mov	w2, #4
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x27, x0
	stur	x0, [x29, #-224]
	ldr	x0, [x22, #2576]
	mov	x1, x28
	mov	w2, #-3
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	stur	x0, [x29, #-216]
	ldr	x0, [x22, #2576]
	mov	x1, x28
	mov	w2, #2
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	stur	x0, [x29, #-208]
	ldr	x0, [x22, #2576]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x28, x0
	stur	x0, [x29, #-200]
	adrp	x8, #2392064
	ldr	x0, [x8, #2592]
	adrp	x8, #2367488
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2375680
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	adrp	x8, #2383872
	ldr	x1, [x8, #24]  // sel setAdditive:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #525684
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	nop
	ldr	d1, #524232
	fadd	d0, d0, d1
	adrp	x8, #2371584
	ldr	x1, [x8, #2040]  // sel setBeginTime:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2367488
	ldr	x1, [x8, #2984]  // sel layer
	ldr	x0, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2240512  // str "cld.lagShake"
	add	x3, x3, #1120
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
L1e074c:
	adrp	x0, #4620288
	add	x0, x0, #2784
	ldr	x1, [sp, #208]
	bl	imp_objc_storeStrong
	mov	w8, #1
	adrp	x9, #4620288
	strb	w8, [x9, #2816]
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #819136
	fdiv	d0, d0, d1
	nop
	ldr	d1, #523972
	fmul	d0, d0, d1
	nop
	ldr	d1, #523984
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	str	d0, [x26, #2800]
	adrp	x8, #4620288
	ldr	w9, [x8, #2820]
	add	w10, w9, #1
	str	w10, [x8, #2820]
	cmp	w9, #1
	b.gt	L1e09f8
	adrp	x8, #2392064
	ldr	x0, [x8, #2560]
	adrp	x8, #2367488
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2240512  // str "lags: frozen over For You"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	b	L1e09f8
L1e07d8:
	mov	x0, x23
	bl	imp_objc_release
L1e07e0:
	mov	x0, x20
	bl	imp_objc_autorelease
	cbz	x20, L1dfe4c
	ldr	x8, [x28, #2792]
	cbnz	x8, L1dfe4c
	adrp	x8, #2396160
	ldr	x21, [x8, #24]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2240512  // str "TikTok \u043d\u0435 \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442"
	add	x0, x0, #1728
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2240512  // str "\u041f\u043e\u0434\u043e\u0436\u0434\u0430\u0442\u044c, \u043f\u043e\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043e\u0447\u043d\u0451\u0442\u0441\u044f, \u0438\u043b\u0438 \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0435\u0433\u043e?"
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x26, #2396160
	ldr	x23, [x26, #32]
	adrp	x0, #2129920  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2383872
	ldr	x22, [x8, #896]  // sel actionWithTitle:style:handler:
	adrp	x4, #2101248
	add	x4, x4, #3312
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2383872
	ldr	x23, [x8, #904]  // sel addAction:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x25, [x26, #32]
	adrp	x0, #2240512  // str "\u041f\u043e\u0434\u043e\u0436\u0434\u0430\u0442\u044c"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x4, #2101248
	add	x4, x4, #3376
	mov	x0, x25
	mov	x1, x22
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x25, [x26, #32]
	adrp	x0, #2240512  // str "\u0418\u0441\u043f\u0440\u0430\u0432\u0438\u0442\u044c"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x4, #2101248
	add	x4, x4, #3408
	mov	x0, x25
	mov	x1, x22
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x22, [x28, #2792]
	str	x21, [x28, #2792]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2367488
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x20
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L1e09f8
L1e09e8:
	nop
	ldr	d0, #523628
	fadd	d0, d8, d0
	str	d0, [x26, #2800]
L1e09f8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L1dfe4c
L1e0a0c:
	adrp	x8, #2392064
	ldr	x0, [x8, #3320]
	adrp	x8, #2371584
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w23, #1
L1e0a30:
	str	x24, [sp, #224]
	ldr	x8, [sp, #136]
	cbz	x8, L1e0a48
	mov	w26, #0
	ldr	x25, [sp, #136]
	b	L1e0a6c
L1e0a48:
	adrp	x8, #2392064
	ldr	x0, [x8, #3320]
	adrp	x8, #2371584
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w26, #1
L1e0a6c:
	str	x25, [sp, #232]
	adrp	x8, #2392064
	ldr	x0, [x8, #2592]
	adrp	x8, #2367488
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #224
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	cbz	w26, L1e0aa4
	mov	x0, x25
	bl	imp_objc_release
L1e0aa4:
	cbz	w23, L1e0ab0
	mov	x0, x24
	bl	imp_objc_release
L1e0ab0:
	adrp	x8, #2367488
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	sub	x2, x29, #240
	add	x3, sp, #240
	ldr	x0, [sp, #160]
	str	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e0d00
	adrp	x9, #2367488
	adrp	x10, #2367488
	ldur	x8, [x29, #-224]
	adrp	x11, #2367488
	adrp	x12, #2371584
	ldr	x8, [x8]
	str	x8, [sp, #168]
	adrp	x8, #2371584
L1e0af4:
	mov	x23, #0
	ldr	x13, [x9, #2928]
	ldr	x9, [x10, #2936]
	stp	x9, x13, [sp, #176]
	ldr	x10, [x11, #2944]
	ldr	x9, [x12, #608]
	stp	x9, x10, [sp, #120]
	cmp	x0, #1
	csinc	x9, x0, xzr, hi
	str	x9, [sp, #152]
	ldr	x24, [x8, #616]
L1e0b20:
	ldur	x8, [x29, #-224]
	ldr	x8, [x8]
	ldr	x9, [sp, #168]
	cmp	x8, x9
	b.eq	L1e0b3c
	ldr	x0, [sp, #160]
	bl	imp_objc_enumerationMutation
L1e0b3c:
	ldur	x8, [x29, #-232]
	ldr	x27, [x8, x23, lsl #3]
	adrp	x8, #2392064
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cbz	w0, L1e0cc0
	mov	x0, x27
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbz	x0, L1e0cc0
	mov	x0, x27
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	adrp	x2, #2240512  // str "hot"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10c0
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2240512  // str "foryou"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10c0
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2240512  // str "for_you"
	add	x2, x2, #1376
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10c0
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2232320  // str "recommend"
	add	x2, x2, #1568
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10c0
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2117632  // str "follow"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2183168  // str "friend"
	add	x2, x2, #3328
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2240512  // str "stem"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2183168  // str "explore"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2183168  // str "shop"
	add	x2, x2, #3552
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2162688  // str "live"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2240512  // str "near"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	cbnz	w0, L1e10b8
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2240512  // str "local"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	mov	x26, x0
	eor	w8, w0, #0x1
	and	w25, w25, w8
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w26, #0, L1e1130
L1e0cc0:
	add	x23, x23, #1
	ldr	x8, [sp, #152]
	cmp	x8, x23
	b.ne	L1e0b20
	sub	x2, x29, #240
	add	x3, sp, #240
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2367488
	adrp	x10, #2367488
	adrp	x11, #2367488
	adrp	x12, #2371584
	adrp	x8, #2371584
	cbnz	x0, L1e0af4
L1e0d00:
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #2392064
	ldr	x0, [x8, #2784]
	adrp	x8, #2371584
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2367488
	ldr	x1, [x8, #3520]  // sel count
	str	x0, [sp, #104]
	str	x1, [sp, #184]
	bl	imp_objc_msgSend
	cbz	x0, L1e10d0
	mov	w23, #0
	adrp	x8, #2367488
	ldr	x8, [x8, #3560]  // sel firstObject
	str	x8, [sp, #176]
	adrp	x8, #2371584
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	xzr, x8, [sp, #160]
	adrp	x8, #2371584
	ldr	x8, [x8, #1472]  // sel alpha
	str	x8, [sp, #152]
	adrp	x8, #2367488
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #112]
	adrp	x8, #2371584
	ldr	x9, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #80]
	adrp	x8, #2367488
	ldr	x9, [x8, #3600]  // sel text
	adrp	x8, #2371584
	ldr	x8, [x8, #608]  // sel lowercaseString
	stp	x8, x9, [sp, #64]
	adrp	x8, #2371584
	ldr	x9, [x8, #2472]  // sel whitespaceCharacterSet
	adrp	x8, #2367488
	ldr	x8, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	stp	x8, x9, [sp, #48]
	adrp	x8, #2367488
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #96]
	adrp	x8, #2371584
	ldr	x8, [x8, #1648]  // sel textColor
	str	x8, [sp, #32]
	adrp	x8, #2371584
	fmov	d14, #-1.00000000
	nop
	ldr	d12, #522360
	nop
	ldr	d13, #525352
	ldr	x8, [x8, #1800]
	str	x8, [sp, #24]
	ldr	x25, [sp, #104]
L1e0e10:
	mov	x0, x25
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #168]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e1090
	mov	x0, x22
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L1e1090
	adrp	x8, #2392064
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cbz	w0, L1e1060
	mov	x0, x22
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #192]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x22
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2392064
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	ldr	x1, [sp, #48]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	mov	x24, x25
	ldr	x25, [sp, #104]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	x0, L1e1088
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cmp	x0, #23
	b.hi	L1e1088
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	str	x24, [sp, #40]
	fcmp	d0, d13
	b.pl	L1e1054
	mov	x8, #4607182418800017408
	str	x8, [sp, #216]
	mov	x0, x22
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x3, sp, #216
	ldr	x1, [sp, #24]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	mov	x27, x0
	cbz	x0, L1e1020
	ldr	x8, [sp, #128]
	cmp	x8, x27
	b.eq	L1e1020
	adrp	x8, #2371584
	ldr	x26, [x8, #1408]  // sel superview
L1e0fd0:
	mov	x0, x27
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #216]
	fmul	d0, d0, d1
	str	d0, [sp, #216]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x24, L1e101c
	mov	x27, x24
	ldr	x8, [sp, #128]
	cmp	x24, x8
	b.ne	L1e0fd0
L1e101c:
	mov	x27, x24
L1e1020:
	mov	x0, x27
	bl	imp_objc_release
	ldr	d8, [sp, #216]
	fadd	d0, d14, d12
	fcmp	d8, d0
	b.le	L1e1054
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x24, x0
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	str	x24, [sp, #160]
	mov	v14.16b, v8.16b
L1e1054:
	ldr	x24, [sp, #40]
	ldr	x25, [sp, #104]
	b	L1e1088
L1e1060:
	mov	x0, x22
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
L1e1088:
	mov	x0, x24
	bl	imp_objc_release
L1e1090:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cmp	w23, #598
	b.hi	L1e10d8
	add	w23, w23, #1
	cbnz	x0, L1e0e10
	b	L1e10d8
L1e10b8:
	mov	w25, #0
	b	L1e10c4
L1e10c0:
	mov	w25, #1
L1e10c4:
	mov	x0, x27
	bl	imp_objc_release
	b	L1e1130
L1e10d0:
	str	xzr, [sp, #160]
	ldr	x25, [sp, #104]
L1e10d8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x22, [sp, #128]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #160]
	cbz	x8, L1e112c
	adrp	x8, #4616192
	ldr	x8, [x8, #2848]
	cmn	x8, #1
	b.ne	L1e114c
L1e110c:
	adrp	x8, #4616192
	ldr	x0, [x8, #2840]
	adrp	x8, #2363392
	ldr	x1, [x8, #3928]  // sel containsObject:
	ldr	x2, [sp, #160]
	bl	imp_objc_msgSend
	mov	x25, x0
	b	L1e1130
L1e112c:
	mov	w25, #0
L1e1130:
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	b	L1e01a8
L1e1148:
	bl	imp___stack_chk_fail
L1e114c:
	adrp	x0, #4616192
	add	x0, x0, #2848
	adrp	x1, #2097152
	add	x1, x1, #3248
	bl	imp_dispatch_once
	b	L1e110c
	b	L1e1178
	b	L1e1178
	b	L1e1178
	b	L1e1178
	b	L1e1178
L1e1178:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1dfe4c

// @function 1e1184 CLDPrankClock +scream: v24@0:8@16
CLDPrankClock_class_scream__1e1184:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2387968
	ldr	x0, [x23, #2568]
	adrp	x8, #2363392
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2150400  // str "fun.screamer"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1e1238
	adrp	x8, #2387968
	ldr	x0, [x8, #2992]
	adrp	x8, #2367488
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	cbnz	x0, L1e122c
	adrp	x8, #4616192
	ldrb	w8, [x8, #2768]
	tbz	w8, #0, L1e1318
L1e122c:
	mov	x0, x21
	bl	imp_objc_release
	b	L1e1240
L1e1238:
	adrp	x8, #4616192
	str	xzr, [x8, #2856]
L1e1240:
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2150400  // str "fun.avariyka"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L1e12f4
	adrp	x8, #2387968
	ldr	x0, [x8, #2992]
	adrp	x8, #2367488
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	cbnz	x0, L1e12b8
	adrp	x8, #4616192
	ldrb	w8, [x8, #2768]
	tbz	w8, #0, L1e138c
L1e12b8:
	mov	x0, x20
	bl	imp_objc_release
L1e12c0:
	adrp	x20, #4616192
	ldr	d8, [x20, #2864]
	fcmp	d8, #0.0
	b.eq	L1e12fc
	bl	imp_CFAbsoluteTimeGetCurrent
	fsub	d0, d8, d0
	fmov	d8, #20.00000000
	fcmp	d0, d8
	b.pl	L1e12fc
	bl	imp_CFAbsoluteTimeGetCurrent
	fadd	d0, d0, d8
L1e12ec:
	str	d0, [x20, #2864]
	b	L1e12fc
L1e12f4:
	adrp	x8, #4616192
	str	xzr, [x8, #2864]
L1e12fc:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
L1e1318:
	bl	sub_1e18e8
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L1e1240
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	adrp	x21, #4616192
	ldr	d0, [x21, #2856]
	fcmp	d0, #0.0
	b.eq	L1e1418
	fcmp	d8, d0
	b.mi	L1e1240
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #816092
	fdiv	d0, d0, d1
	nop
	ldr	d1, #523968
	fmul	d0, d0, d1
	nop
	ldr	d1, #523500
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	str	d0, [x21, #2856]
	bl	sub_1dda98
	b	L1e1240
L1e138c:
	bl	sub_1e18e8
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w21, #0, L1e12c0
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	adrp	x20, #4616192
	ldr	d0, [x20, #2864]
	fcmp	d0, #0.0
	b.eq	L1e1454
	fcmp	d8, d0
	b.mi	L1e12fc
	adrp	x8, #4616192
	ldr	x8, [x8, #2736]
	cbnz	x8, L1e12fc
	adrp	x8, #4616192
	ldr	x8, [x8, #2720]
	cbnz	x8, L1e12fc
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #815952
	fdiv	d0, d0, d1
	adrp	x8, #1232896
	ldr	d1, [x8, #864]
	fmul	d0, d0, d1
	nop
	ldr	d1, #523064
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	str	d0, [x20, #2864]
	bl	sub_1dea40
	b	L1e12fc
L1e1418:
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #815888
	fdiv	d0, d0, d1
	nop
	ldr	d1, #523764
	fmul	d0, d0, d1
	nop
	ldr	d1, #523296
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	str	d0, [x21, #2856]
	b	L1e1240
L1e1454:
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #815828
	fdiv	d0, d0, d1
	nop
	ldr	d1, #522952
	fmul	d0, d0, d1
	fmov	d1, #25.00000000
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	b	L1e12ec
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1e1240
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1e12fc
