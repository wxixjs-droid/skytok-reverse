// @function 1dc1f4 CLDMotionClock +tick: v24@0:8@16
CLDMotionClock_class_tick__1dc1f4:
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
	sub	sp, sp, #512
	mov	x0, x2
	adrp	x8, #2031616
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	str	x0, [sp, #8]
	bl	imp_CACurrentMediaTime
	str	d0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	adrp	x8, #4636672
	ldr	x0, [x8, #2680]
	adrp	x8, #2387968
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	add	x3, sp, #368
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1dca04
	mov	x22, x0
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	str	x8, [sp, #296]
	nop
	ldr	d15, #541568
	nop
	ldr	d0, #544168
	str	d0, [sp, #32]
	nop
	ldr	d8, #541596
	nop
	ldr	d0, #541844
	str	d0, [sp, #24]
	adrp	x21, #4636672
	str	x26, [sp, #248]
L1dc2d4:
	mov	x24, #0
	adrp	x8, #2400256
	ldr	x23, [x8, #1512]  // sel source
	adrp	x8, #2387968
	ldr	x9, [x8, #1280]  // sel window
	nop
	ldr	x8, [x8, #1408]
	stp	x8, x9, [sp, #280]
	adrp	x8, #2387968
	ldr	x9, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #464]
	stp	x8, x9, [sp, #264]
	adrp	x8, #2400256
	ldr	x8, [x8, #2456]  // sel isLowPowerModeEnabled
	str	x8, [sp, #256]
	adrp	x8, #2383872
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #2392064
	ldr	x8, [x8, #1384]  // sel presentationLayer
	stp	x8, x9, [sp, #232]
	adrp	x8, #2383872
	ldr	x9, [x8, #3008]  // sel bounds
	adrp	x8, #2387968
	ldr	x10, [x8, #232]  // sel contentOffset
	adrp	x8, #2404352
	ldr	x8, [x8, #4072]  // sel known
	stp	x8, x9, [sp, #208]
	adrp	x8, #2404352
	ldr	x9, [x8, #3040]  // sel setLast:
	nop
	ldr	x8, [x8, #4080]
	stp	x8, x10, [sp, #160]
	adrp	x8, #2404352
	ldr	x10, [x8, #3080]  // sel last
	adrp	x8, #2400256
	ldr	x8, [x8, #712]  // sel isTracking
	stp	x8, x10, [sp, #144]
	adrp	x8, #2400256
	ldr	x10, [x8, #1808]  // sel isDragging
	nop
	ldr	x8, [x8, #1816]
	str	x8, [sp, #64]
	adrp	x8, #2404352
	ldr	x8, [x8, #4088]  // sel blurX
	stp	x8, x9, [sp, #192]
	adrp	x8, #2408448
	ldr	x9, [x8]  // sel setBlurX:
	nop
	ldr	x8, [x8, #8]
	str	x8, [sp, #224]
	adrp	x8, #2408448
	ldr	x8, [x8, #16]  // sel setBlurY:
	stp	x8, x9, [sp, #176]
	adrp	x8, #2400256
	ldr	x8, [x8, #1192]  // sel insertSubview:aboveSubview:
	stp	x10, x8, [sp, #80]
	adrp	x8, #2400256
	ldr	x9, [x8, #4032]  // sel shown
	adrp	x8, #2408448
	ldr	x8, [x8, #24]  // sel vertical
	str	x8, [sp, #72]
	adrp	x8, #2392064
	ldr	x10, [x8, #56]  // sel center
	adrp	x8, #2387968
	ldr	x8, [x8, #160]  // sel frame
	stp	x8, x10, [sp, #48]
	adrp	x8, #2400256
	ldr	x8, [x8, #4024]  // sel setShown:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2408448
	ldr	x9, [x8, #32]  // sel setVertical:
	nop
	ldr	x8, [x8, #40]
	stp	x8, x9, [sp, #112]
	adrp	x8, #2408448
	ldr	x20, [x8, #56]  // sel idleSince
	nop
	ldr	x8, [x8, #48]
	str	x8, [sp, #96]
L1dc414:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	ldr	x9, [sp, #296]
	cmp	x8, x9
	b.eq	L1dc430
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1dc430:
	ldr	x8, [sp, #312]
	ldr	x28, [x8, x24, lsl #3]
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldrb	w8, [x21, #2688]
	cmp	x0, #0
	ccmp	w8, #0, #4, ne
	b.eq	L1dc4bc
	mov	x0, x27
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1dc4bc
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1dc4a8
	mov	x0, x27
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	cbz	w0, L1dc4dc
L1dc4a8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #4636672
L1dc4bc:
	mov	x0, x28
	bl	sub_1dca9c
L1dc4c4:
	mov	x0, x27
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L1dc414
	b	L1dc9e4
L1dc4dc:
	adrp	x8, #2408448
	ldr	x0, [x8, #2896]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	ldr	x26, [sp, #248]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #4636672
	cbnz	w25, L1dc4bc
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x19, L1dc578
	mov	x0, x19
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	b	L1dc584
L1dc578:
	mov	x0, x21
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
L1dc584:
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1dc658
	mov	x0, x28
	ldr	x19, [sp, #152]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v12.16b, v1.16b
	mov	x0, x28
	ldr	x1, [sp, #200]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	str	x19, [sp, #104]
	cbz	x19, L1dc684
	mov	x0, x19
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	x0, x21
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	fcmp	d13, d0
	cset	w8, ne
	fcmp	d14, d1
	cset	w9, ne
	orr	w25, w8, w9
	b	L1dc688
L1dc658:
	mov	x0, x28
	ldr	x1, [sp, #200]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #160]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x21, #4636672
	b	L1dc4c4
L1dc684:
	mov	w25, #0
L1dc688:
	ldr	x26, [sp, #280]
	mov	x0, x21
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1dc6c8
	mov	x0, x21
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1dc6c8
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	orr	w8, w25, w0
	fmov	d13, xzr
	cmp	w8, #1
	b.ne	L1dc708
L1dc6c8:
	fabd	d11, d9, d11
	fabd	d9, d10, d12
	mov	x0, x21
	ldr	x19, [sp, #216]
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d0, d2, d15
	fcmp	d11, d0
	fmov	d0, xzr
	fcsel	d13, d0, d11, gt
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d0, d3, d15
	fcmp	d9, d0
	b.le	L1dc70c
L1dc708:
	fmov	d9, xzr
L1dc70c:
	adrp	x8, #4636672
	ldrb	w8, [x8, #2689]
	cmp	w8, #0
	fmov	d0, #14.00000000
	fmov	d1, #28.00000000
	fcsel	d10, d1, d0, eq
	fmov	d14, #0.37500000
	fmul	d0, d13, d14
	fcmp	d10, d0
	fcsel	d11, d10, d0, mi
	mov	x0, x28
	ldr	x19, [sp, #192]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	d12, [sp, #32]
	fmul	d0, d0, d12
	fcmp	d11, d0
	fcsel	d0, d0, d11, mi
	mov	x0, x28
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	fmul	d0, d9, d14
	fcmp	d10, d0
	fcsel	d9, d10, d0, mi
	mov	x0, x28
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	fmul	d0, d0, d12
	fcmp	d9, d0
	fcsel	d0, d0, d9, mi
	mov	x0, x28
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.pl	L1dc7b4
	fmov	d0, xzr
	mov	x0, x28
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
L1dc7b4:
	mov	x0, x28
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.pl	L1dc7d8
	fmov	d0, xzr
	mov	x0, x28
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
L1dc7d8:
	mov	x0, x28
	ldr	x25, [sp, #224]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x28
	ldr	x19, [sp, #192]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d9, d0
	fcsel	d9, d0, d9, mi
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x26
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cmp	x25, x26
	b.eq	L1dc89c
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #88]
	mov	x2, x28
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L1dc89c:
	mov	x0, x28
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	fabd	d0, d9, d0
	ldr	d1, [sp, #24]
	fcmp	d0, d1
	ldr	x26, [sp, #248]
	b.ge	L1dc8d8
	fcmp	d10, d11
	cset	w25, ge
	mov	x0, x28
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	eor	w8, w25, w0
	tbz	w8, #0, L1dc978
L1dc8d8:
	fcmp	d10, d11
	cset	w25, ge
	mov	x0, x28
	ldr	x1, [sp, #128]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #120]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #112]
	mov	x2, x21
	mov	v0.16b, v9.16b
	mov	x3, x25
	bl	imp_objc_msgSend
L1dc918:
	fcmp	d9, #0.0
	b.le	L1dc938
	fmov	d0, xzr
	mov	x0, x28
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	adrp	x21, #4636672
	b	L1dc9d8
L1dc938:
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	adrp	x21, #4636672
	b.eq	L1dc9c8
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	d1, [sp, #16]
	fsub	d0, d1, d0
	fcmp	d0, d15
	b.le	L1dc9d8
	mov	x0, x28
	bl	sub_1dca9c
	b	L1dc9d8
L1dc978:
	mov	x0, x28
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	x0, x21
	ldr	x19, [sp, #48]
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v14.16b, v0.16b
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	fcmp	d13, d14
	b.ne	L1dc8d8
	fcmp	d12, d0
	b.eq	L1dc918
	b	L1dc8d8
L1dc9c8:
	mov	x0, x28
	ldr	x1, [sp, #96]
	ldr	d0, [sp, #16]
	bl	imp_objc_msgSend
L1dc9d8:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	b	L1dc4c4
L1dc9e4:
	add	x2, sp, #304
	add	x3, sp, #368
	mov	x0, x26
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1dc2d4
L1dca04:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4636672
	ldr	x0, [x8, #2680]
	adrp	x8, #2383872
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	ldr	x19, [sp, #8]
	cbnz	x0, L1dca48
	adrp	x8, #2387968
	ldr	x1, [x8, #1208]  // sel invalidate
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4636672
	ldr	x0, [x8, #2696]
	str	xzr, [x8, #2696]
	bl	imp_objc_release
L1dca48:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2031616
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dca98
	add	sp, sp, #512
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
L1dca98:
	bl	imp___stack_chk_fail
