// @function 1c005c   
sub_1c005c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	sub_3df60
	tbz	w0, #0, L1c0094
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L1c0094:
	adrp	x0, #1974272
	add	x0, x0, #854
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #376
	nop
	adrp	x3, #4751360
	add	x3, x3, #2304
	bl	imp_MSHookMessageEx
	adrp	x8, #2502656
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #412
	nop
	adrp	x3, #4751360
	add	x3, x3, #2312
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1986560
	add	x0, x0, #3818
	bl	imp_objc_getClass
	adrp	x8, #2502656
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #432
	nop
	adrp	x3, #4751360
	add	x3, x3, #2320
	bl	imp_MSHookMessageEx
	adrp	x25, #2523136
	ldr	x0, [x25, #2616]
	adrp	x8, #2498560
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2150400
	nop
	ldr	x21, [x8, #1680]
	adrp	x26, #2523136
	ldr	x0, [x26, #2984]
	adrp	x8, #2502656
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2498560
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2232320
	add	x5, x5, #1856
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2211840
	nop
	ldr	x20, [x8, #160]
	ldr	x0, [x26, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #2232320
	add	x5, x5, #1888
	mov	x0, x19
	mov	x1, x24
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1c0224   
sub_1c0224:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4751360
	ldr	x8, [x8, #2304]
	blr	x8
	mov	x0, x19
	bl	sub_1c0f84
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1c0264   
sub_1c0264:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4751360
	ldr	x8, [x8, #2312]
	blr	x8
	mov	x0, x19
	bl	sub_1c0f84
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1c02a4   
sub_1c02a4:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4751360
	ldr	x8, [x8, #2320]
	blr	x8
	bl	sub_1c0764
	cbz	x0, L1c0394
	adrp	x8, #2502656
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1c0394
	adrp	x8, #2502656
	ldr	x21, [x8, #1592]  // sel nextResponder
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c0394
	mov	x20, x0
	adrp	x8, #2498560
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #3512]
	adrp	x24, #2338816  // str "TTKCommentPanelViewController"
	add	x24, x24, #3392
L1c0334:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbnz	w26, L1c03ac
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x25
	cbnz	x25, L1c0334
L1c0394:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L1c03ac:
	adrp	x8, #2498560
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	mov	w1, #4
	mov	w2, #1
	bl	sub_1c1680
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
	b	L1c0418
	b	L1c0418
L1c0418:
	cmp	w1, #1
	b.ne	L1c043c
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_end_catch
L1c043c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1c0444   
sub_1c0444:
	sub	sp, sp, #448
	stp	d9, d8, [sp, #336]
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	adrp	x8, #2146304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #4751360
	ldr	x0, [x8, #2328]
	adrp	x8, #2502656
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2498560
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	add	x3, sp, #192
	str	x0, [sp, #64]
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c071c
	mov	x21, x0
	ldr	x8, [sp, #144]
	ldr	x27, [x8]
	nop
	nop
	ldr	d8, #656560
	adrp	x23, #2543616
	nop
	ldr	d9, #655708
L1c04e8:
	mov	x19, #0
	adrp	x8, #2506752
	ldr	x22, [x8, #2416]  // sel isViewLoaded
	adrp	x8, #2498560
	ldr	x26, [x8, #3176]  // sel view
	adrp	x8, #2502656
	ldr	x9, [x8, #1280]  // sel window
	adrp	x8, #2498560
	ldr	x10, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x10, [sp, #32]
	adrp	x8, #2506752
	ldr	x10, [x8, #560]  // sel traitCollection
	nop
	ldr	x8, [x8, #568]
	stp	x8, x10, [sp, #16]
	adrp	x8, #2502656
	ldr	x8, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	str	x8, [sp, #8]
	adrp	x8, #2506752
	ldr	x8, [x8, #848]  // sel setNeedsLayout
	stp	x8, x9, [sp, #48]
L1c0544:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1c055c
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L1c055c:
	ldr	x8, [sp, #136]
	ldr	x20, [x8, x19, lsl #3]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1c06f0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbz	x28, L1c06f0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [x23, #3832]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1c0764
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.eq	L1c06d4
	mov	x25, x0
	cmp	x0, #1
	mov	x24, x26
	cset	w26, ne
	adrp	x8, #2523136
	ldr	x0, [x8, #3520]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	eor	w8, w26, w0
	mov	x26, x24
	tbz	w8, #0, L1c06d4
	mov	x0, x28
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x23, x27
	cset	w27, eq
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2523136
	ldr	x26, [x8, #2744]
	adrp	x8, #2146304
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	str	d9, [sp, #80]
	adr	x9, #364
	nop
	adrp	x8, #2211840
	add	x8, x8, #1104
	stp	x9, x8, [sp, #88]
	mov	x0, x20
	bl	imp_objc_retain
	stp	x0, x25, [sp, #104]
	strb	w27, [sp, #120]
	mov	x27, x23
	adrp	x23, #2543616
	fmov	d1, xzr
	add	x3, sp, #72
	mov	x0, x26
	mov	x26, x24
	ldr	x1, [sp, #8]
	mov	v0.16b, v8.16b
	mov	w2, #6
	movk	w2, #2, lsl #16
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	b	L1c06e0
L1c06d4:
	mov	x0, x28
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
L1c06e0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1c06f0:
	add	x19, x19, #1
	cmp	x19, x21
	b.lo	L1c0544
	add	x2, sp, #128
	add	x3, sp, #192
	ldr	x0, [sp, #64]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1c04e8
L1c071c:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2146304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c0760
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	ldp	d9, d8, [sp, #336]
	add	sp, sp, #448
	ret
L1c0760:
	bl	imp___stack_chk_fail

// @function 1c0764   
sub_1c0764:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2523136
	ldr	x0, [x8, #2640]
	adrp	x8, #2498560
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #1
	b.ne	L1c07b8
	mov	w0, #1
	b	L1c07d4
L1c07b8:
	bl	sub_3841c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w19, ne
	bl	imp_objc_release
	lsl	x0, x19, #1
L1c07d4:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1c07e0   
sub_1c07e0:
	ldp	x8, x1, [x0, #32]
	ldrb	w2, [x0, #48]
	mov	x0, x8
	b	sub_1c07f0

// @function 1c07f0   
sub_1c07f0:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x20, #1
	b.eq	L1c089c
	cmp	x20, #2
	b.ne	L1c0aa4
	bl	sub_3841c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1c0908
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #2498560
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2523136
	ldr	x0, [x8, #2696]
	ldp	d1, d0, [sp, #16]
	tbz	w21, #0, L1c0910
	nop
	ldr	d2, #655068
	fmul	d1, d1, d2
	nop
	ldr	d2, #656328
	fmin	d1, d1, d2
	nop
	ldr	d2, #657820
	b	L1c092c
L1c089c:
	adrp	x8, #2523136
	ldr	x0, [x8, #3520]
	adrp	x8, #2498560
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1c0aa4
	bl	sub_3841c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1c0970
	cmp	w21, #0
	nop
	ldr	d0, #654964
	nop
	ldr	d1, #656220
	fcsel	d0, d1, d0, ne
	adrp	x8, #2498560
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1c09a0
L1c0908:
	mov	x21, #0
	b	L1c0948
L1c0910:
	fmov	d2, #0.75000000
	fmul	d1, d1, d2
	nop
	ldr	d2, #654652
	fmin	d1, d1, d2
	nop
	ldr	d2, #654904
L1c092c:
	adrp	x8, #2498560
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L1c0948:
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L1c0968
	adrp	x8, #2498560
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L1c0968:
	mov	x0, x21
	b	L1c0aa0
L1c0970:
	adrp	x8, #2523136
	ldr	x0, [x8, #2696]
	ucvtf	d0, w21
	cmp	w21, #0
	nop
	ldr	d1, #657604
	nop
	ldr	d2, #654548
	fcsel	d1, d2, d1, ne
	adrp	x8, #2502656
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	bl	imp_objc_msgSend
L1c09a0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x24, #2523136
	ldr	x0, [x24, #2640]
	adrp	x8, #2506752
	ldr	x1, [x8, #976]  // sel hasNativeGlass
	bl	imp_objc_msgSend
	cbz	w0, L1c0a00
	ldr	x0, [x24, #2640]
	adrp	x8, #2506752
	ldr	x1, [x8, #1048]  // sel glassEffectTint:clear:interactive:
	mov	x2, x22
	mov	w3, #0
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2506752
	ldr	x1, [x8, #1072]  // sel setEffect:
	b	L1c0a78
L1c0a00:
	cbz	x20, L1c0a34
	cmp	w21, #0
	nop
	ldr	d0, #655084
	nop
	ldr	d1, #654660
	fcsel	d0, d1, d0, ne
	adrp	x8, #2498560
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1c0a68
L1c0a34:
	adrp	x8, #2523136
	ldr	x0, [x8, #2696]
	ucvtf	d0, w21
	cmp	w21, #0
	nop
	ldr	d1, #654360
	nop
	ldr	d2, #654376
	fcsel	d1, d2, d1, ne
	adrp	x8, #2502656
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
L1c0a68:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
L1c0a78:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
L1c0aa0:
	bl	imp_objc_release
L1c0aa4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret

// @function 1c0ac4   
sub_1c0ac4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #576
	adrp	x8, #2146304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2523136
	ldr	x0, [x8, #2992]
	adrp	x8, #2502656
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	sub	x3, x29, #224
	str	x20, [sp, #40]
	mov	x0, x20
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c0f40
	mov	x20, x0
	ldr	x8, [sp, #256]
	adrp	x21, #2523136
	ldr	x22, [x8]
	str	x22, [sp, #8]
L1c0b7c:
	mov	x23, #0
	adrp	x8, #2498560
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #152]
	adrp	x8, #2498560
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #2502656
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x24, [sp, #16]
	str	x20, [sp, #32]
L1c0ba4:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1c0bbc
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L1c0bbc:
	ldr	x8, [sp, #248]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x21, #3000]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1c0f14
	str	x23, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #176
	add	x3, sp, #304
	str	x0, [sp, #72]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #120]
	cbz	x0, L1c0efc
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	str	x8, [sp, #80]
L1c0c34:
	mov	x19, #0
	adrp	x8, #2502656
	ldr	x9, [x8, #976]  // sel rootViewController
	adrp	x8, #2498560
	ldr	x20, [x8, #3816]  // sel presentedViewController
	nop
	ldr	x8, [x8, #3184]
	str	x8, [sp, #64]
	adrp	x8, #2502656
	ldr	x10, [x8, #1440]  // sel arrayWithObject:
	adrp	x8, #2498560
	ldr	x8, [x8, #3520]  // sel count
	stp	x8, x10, [sp, #88]
	adrp	x8, #2498560
	ldr	x8, [x8, #3560]  // sel firstObject
	str	x8, [sp, #160]
	stp	x20, x9, [sp, #104]
L1c0c78:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	ldr	x9, [sp, #80]
	cmp	x8, x9
	b.eq	L1c0c94
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L1c0c94:
	ldr	x8, [sp, #184]
	str	x19, [sp, #128]
	ldr	x0, [x8, x19, lsl #3]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L1c0d20
	adrp	x8, #2498560
	ldr	x19, [x8, #3816]  // sel presentedViewController
	mov	x1, x20
L1c0cdc:
	mov	x20, x25
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x1, x19
	cbnz	x20, L1c0cdc
L1c0d20:
	adrp	x8, #2523136
	ldr	x19, [x8, #2784]
	cbz	x25, L1c0d4c
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	L1c0d84
L1c0d4c:
	adrp	x8, #2523136
	ldr	x0, [x8, #3104]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
L1c0d84:
	mov	x0, x26
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cbz	x0, L1c0eb8
	mov	w28, #0
	adrp	x8, #2502656
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	str	x8, [sp, #168]
	adrp	x8, #2498560
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x9, [x8, #3176]
	adrp	x8, #2506752
	ldr	x8, [x8, #848]  // sel setNeedsLayout
	stp	x8, x9, [sp, #136]
	adrp	x8, #2514944
	ldr	x19, [x8, #1800]  // sel childViewControllers
	adrp	x8, #2502656
	ldr	x22, [x8, #1504]  // sel addObjectsFromArray:
	adrp	x8, #2498560
	ldr	x23, [x8, #3520]  // sel count
L1c0dd8:
	mov	x0, x26
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #168]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	adrp	x2, #2338816  // str "TTKCommentPanelViewController"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w27, L1c0e64
	mov	x0, x20
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1c0e64:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w28, #58
	b.hi	L1c0eb8
	add	w28, w28, #1
	cbnz	x0, L1c0dd8
L1c0eb8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldp	x8, x19, [sp, #120]
	add	x19, x19, #1
	cmp	x19, x8
	ldr	x20, [sp, #104]
	b.lo	L1c0c78
	add	x2, sp, #176
	add	x3, sp, #304
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #120]
	cbnz	x0, L1c0c34
L1c0efc:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldp	x24, x20, [sp, #24]
	adrp	x21, #2523136
	ldr	x22, [sp, #8]
	ldr	x23, [sp, #48]
L1c0f14:
	add	x23, x23, #1
	cmp	x23, x20
	b.lo	L1c0ba4
	add	x2, sp, #240
	sub	x3, x29, #224
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L1c0b7c
L1c0f40:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2146304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c0f80
	add	sp, sp, #576
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1c0f80:
	bl	imp___stack_chk_fail

// @function 1c0f84   
sub_1c0f84:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2506752
	ldr	x1, [x8, #2416]  // sel isViewLoaded
	bl	imp_objc_msgSend
	cbz	w0, L1c1658
	adrp	x8, #2498560
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1c1004
	bl	sub_1c0764
	mov	x28, x0
	b	L1c1008
L1c1004:
	mov	x28, #0
L1c1008:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2539520
	ldr	x1, [x20, #3832]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c10c0
	mov	x22, x0
	cbz	x28, L1c1094
	cmp	x28, #1
	cset	w19, ne
	adrp	x8, #2519040
	ldr	x0, [x8, #3520]
	adrp	x8, #2494464
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	eor	w8, w19, w0
	tbz	w8, #0, L1c1094
	adrp	x8, #2498560
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w20, #0
	cbnz	x21, L1c124c
	b	L1c1640
L1c1094:
	adrp	x8, #2498560
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x1, [x20, #3832]
	mov	x0, x27
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
L1c10c0:
	cbz	x28, L1c11e0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #2519040
	ldr	x0, [x8, #2784]
	adrp	x8, #2498560
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x2, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2494464
	ldr	x25, [x8, #3520]  // sel count
	mov	x1, x25
	bl	imp_objc_msgSend
	stp	x27, x26, [sp, #8]
	str	x28, [sp]
	cbz	x0, L1c1224
	mov	w22, #0
	adrp	x8, #2494464
	ldr	x26, [x8, #3560]  // sel firstObject
	adrp	x8, #2498560
	ldr	x27, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #2494464
	ldr	x28, [x8, #3008]  // sel bounds
	adrp	x8, #2498560
	ldr	x23, [x8, #1304]  // sel subviews
	nop
	ldr	x20, [x8, #1504]
L1c113c:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #24]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	mov	x0, x21
	bl	sub_1c1930
	tbnz	w0, #0, L1c1228
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x21, #0
	cmp	w22, #78
	b.hi	L1c1228
	add	w22, w22, #1
	cbnz	x0, L1c113c
	b	L1c1228
L1c11e0:
	adrp	x8, #2494464
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	mov	x0, x27
	mov	w1, #9
	mov	w2, #0
	bl	sub_1c1680
	adrp	x8, #4747264
	ldr	x0, [x8, #2328]
	adrp	x8, #2498560
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x26
	bl	imp_objc_msgSend
	b	L1c1650
L1c1224:
	mov	x21, #0
L1c1228:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x22, #0
	mov	w20, #1
	ldp	x27, x26, [sp, #8]
	ldr	x28, [sp]
	cbz	x21, L1c1640
L1c124c:
	adrp	x8, #2502656
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x25, #2494464
	cbz	w20, L1c1334
	cmp	x28, #1
	b.ne	L1c1350
	adrp	x8, #2519040
	ldr	x0, [x8, #3520]
	bl	imp_objc_alloc
	mov	x19, x0
	cmp	x24, #1
	cset	w8, eq
	adrp	x9, #2519040
	ldr	x22, [x9, #2640]
	nop
	ldr	x0, [x9, #2696]
	fmov	d0, xzr
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, eq
	adrp	x9, #1327104
	add	x9, x9, #3264
	ldr	d1, [x9, w8, uxtw #3]
	adrp	x8, #2498560
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #1048]  // sel glassEffectTint:clear:interactive:
	mov	x0, x22
	mov	x2, x20
	mov	w3, #0
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #1056]  // sel initWithEffect:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	b	L1c1390
L1c1334:
	cmp	x28, #2
	b.ne	L1c1434
	cmp	x24, #1
	cset	w2, eq
	mov	x0, x22
	mov	w1, #2
	b	L1c1430
L1c1350:
	adrp	x8, #2519040
	ldr	x0, [x8, #2744]
	adrp	x8, #2494464
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x1, [x25, #2984]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2363392  // str "cld.commentTint"
	add	x2, x2, #224
	bl	imp_objc_msgSend
L1c1390:
	cmp	x24, #1
	cset	w19, eq
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2494464
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x24, #2539520
	ldr	x20, [x24, #3832]
	adrp	x8, #2519040
	ldr	x0, [x8, #2576]
	adrp	x8, #2494464
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x24, #3832]
	mov	x0, x27
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	mov	x1, x28
	mov	x2, x19
L1c1430:
	bl	sub_1c07f0
L1c1434:
	adrp	x8, #2498560
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x21
	b.eq	L1c1478
	adrp	x8, #2502656
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L1c14d4
L1c1478:
	adrp	x8, #2498560
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x22, x20
	b.eq	L1c14d4
	adrp	x8, #2502656
	ldr	x1, [x8, #1112]  // sel sendSubviewToBack:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L1c14d4:
	adrp	x8, #2494464
	ldr	x23, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2494464
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x20, [x25, #2984]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #14.00000000
	fmax	d8, d8, d0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2142208
	ldr	x8, [x8, #840]
	ldr	x19, [x8]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #1080]  // sel setMaskedCorners:
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	mov	x0, x21
	mov	w1, #9
	mov	w2, #1
	bl	sub_1c1680
	adrp	x19, #4747264
	ldr	x0, [x19, #2328]
	cbnz	x0, L1c1630
	adrp	x8, #2519040
	ldr	x0, [x8, #3640]
	adrp	x8, #2502656
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #2328]
	str	x0, [x19, #2328]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2328]
L1c1630:
	adrp	x8, #2494464
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x26
	bl	imp_objc_msgSend
L1c1640:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1c1650:
	mov	x0, x27
	bl	imp_objc_release
L1c1658:
	mov	x0, x26
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	b	imp_objc_release

// @function 1c1680   
sub_1c1680:
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	str	w2, [sp, #28]
	mov	x22, x1
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	adrp	x8, #2142208
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L1c18e8
	tbnz	w22, #31, L1c18e8
	adrp	x19, #2539520
	ldr	x1, [x19, #3840]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	w8, [sp, #28]
	cbz	w8, L1c178c
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	sub_1c1930
	cbz	w0, L1c17b8
	cbnz	x21, L1c174c
	ldr	x23, [x19, #3840]
	adrp	x8, #2498560
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
L1c174c:
	adrp	x8, #2519040
	ldr	x0, [x8, #2696]
	adrp	x8, #2494464
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L1c17b8
L1c178c:
	cbz	x21, L1c17b8
	adrp	x8, #2494464
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x1, [x19, #3840]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1c17b8:
	stp	x21, x20, [sp]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2498560
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c18d4
	mov	x25, x0
	ldr	x8, [sp, #48]
	sub	w22, w22, #1
	ldr	x19, [x8]
	adrp	x24, #2519040
L1c1818:
	mov	x20, #0
	adrp	x8, #2494464
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
L1c182c:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1c1844
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1c1844:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	ldr	x0, [x24, #3520]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1c1890
	adrp	x8, #2539520
	ldr	x1, [x8, #3832]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L1c18a8
L1c1890:
	mov	x0, x28
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x1, x22
	ldr	w2, [sp, #28]
	bl	sub_1c1680
L1c18a8:
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	L1c182c
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1c1818
L1c18d4:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L1c18e8:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2142208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c192c
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	add	sp, sp, #352
	ret
L1c192c:
	bl	imp___stack_chk_fail

// @function 1c1930   
sub_1c1930:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #3832]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1c1a34
	adrp	x8, #2519040
	ldr	x0, [x8, #2656]
	adrp	x8, #2494464
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2494464
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c1a34
	adrp	x8, #2519040
	ldr	x0, [x8, #2648]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c1a34
	adrp	x8, #2519040
	ldr	x0, [x8, #3056]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c1a34
	adrp	x8, #2519040
	ldr	x0, [x8, #3520]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c1a34
	adrp	x8, #2519040
	ldr	x0, [x8, #3080]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1c1a58
L1c1a34:
	mov	w21, #0
L1c1a38:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
L1c1a58:
	adrp	x8, #2498560
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1c1aa0
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	adrp	x8, #2494464
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	nop
	ldr	d9, #650228
	fcmp	d0, d9
	b.pl	L1c1aa8
L1c1aa0:
	mov	w21, #0
	b	L1c1ad8
L1c1aa8:
	adrp	x8, #2494464
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fmul	d0, d8, d9
	fcmp	d2, d0
	cset	w8, ge
	mov	x9, #4630826316843712512
	fmov	d0, x9
	fcmp	d3, d0
	cset	w9, ge
	and	w21, w8, w9
L1c1ad8:
	mov	x0, x20
	bl	imp_objc_release
	b	L1c1a38

// @function 1c1ae4   
sub_1c1ae4:
	adrp	x8, #4747264
	ldrb	w0, [x8, #2336]
	ret

// @function 1c1af0   
sub_1c1af0:
	mov	w0, #0
	ret

// @function 1c1af8   
sub_1c1af8:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	sub_3df60
	tbnz	w0, #0, L1c1d80
	adrp	x8, #2519040
	ldr	x0, [x8, #2568]
	adrp	x8, #2494464
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2236416  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2519040
	ldr	x0, [x8, #2896]
	adrp	x8, #2498560
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #3880]  // sel isOperatingSystemAtLeastVersion:
	mov	w8, #26
	stp	xzr, xzr, [sp, #16]
	str	x8, [sp, #8]
	add	x2, sp, #8
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #1
	cset	w8, eq
	adrp	x9, #4747264
	ands	w8, w8, w21
	strb	w8, [x9, #2336]
	b.eq	L1c1d80
	adrp	x8, #2519040
	ldr	x0, [x8, #2560]
	adrp	x8, #2494464
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2363392  // str "glass: TikTok's glass sheets and menus"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	adrp	x0, #1982464
	add	x0, x0, #3889
	bl	imp_objc_getClass
	cbz	x0, L1c1d6c
	adrp	x0, #1982464
	add	x0, x0, #3889
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2514944
	ldr	x1, [x8, #2496]  // sel isLiquidGlassButtonEnabled
	adr	x2, #412
	nop
	adrp	x3, #4747264
	add	x3, x3, #2344
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2504]  // sel isLiquidGlassMenuEnabled
	adr	x2, #392
	nop
	adrp	x3, #4747264
	add	x3, x3, #2352
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2512]  // sel isLiquidGlassIntroPanelEnabled
	adr	x2, #368
	nop
	adrp	x3, #4747264
	add	x3, x3, #2360
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2520]  // sel isLiquidGlassToastEnabled
	adr	x2, #344
	nop
	adrp	x3, #4747264
	add	x3, x3, #2368
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2528]  // sel isLiquidGlassCenterToastEnabled
	adr	x2, #320
	nop
	adrp	x3, #4747264
	add	x3, x3, #2376
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2536]  // sel isLiquidGlassBottomToastEnabled
	adr	x2, #296
	nop
	adrp	x3, #4747264
	add	x3, x3, #2384
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2544]  // sel isLiquidGlassFloatingNoticeEnabled
	adr	x2, #272
	nop
	adrp	x3, #4747264
	add	x3, x3, #2392
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2552]  // sel isLiquidGlassInAppPushEnabled
	adr	x2, #248
	nop
	adrp	x3, #4747264
	add	x3, x3, #2400
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2560]  // sel isLiquidGlassModalEnabled
	adr	x2, #224
	nop
	adrp	x3, #4747264
	add	x3, x3, #2408
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2568]  // sel isLiquidGlassPopoverEnabled
	adr	x2, #200
	nop
	adrp	x3, #4747264
	add	x3, x3, #2416
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2576]  // sel isLiquidGlassSheetEnabled
	adr	x2, #176
	nop
	adrp	x3, #4747264
	add	x3, x3, #2424
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2514944
	ldr	x1, [x8, #2584]  // sel isLiquidGlassDialogEnabled
	adr	x2, #152
	nop
	adrp	x3, #4747264
	add	x3, x3, #2432
	mov	x0, x19
	bl	imp_MSHookMessageEx
L1c1d6c:
	adrp	x0, #2142208
	ldr	x0, [x0, #808]
	adrp	x1, #2228224
	add	x1, x1, #1920
	bl	imp_dispatch_async
L1c1d80:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 1c1d94   
sub_1c1d94:
	mov	w0, #1
	ret

// @function 1c1d9c   
sub_1c1d9c:
	mov	w0, #1
	ret

// @function 1c1da4   
sub_1c1da4:
	mov	w0, #1
	ret

// @function 1c1dac   
sub_1c1dac:
	mov	w0, #1
	ret

// @function 1c1db4   
sub_1c1db4:
	mov	w0, #1
	ret

// @function 1c1dbc   
sub_1c1dbc:
	mov	w0, #1
	ret

// @function 1c1dc4   
sub_1c1dc4:
	mov	w0, #1
	ret

// @function 1c1dcc   
sub_1c1dcc:
	mov	w0, #1
	ret

// @function 1c1dd4   
sub_1c1dd4:
	mov	w0, #1
	ret

// @function 1c1ddc   
sub_1c1ddc:
	mov	w0, #1
	ret

// @function 1c1de4   
sub_1c1de4:
	mov	w0, #1
	ret

// @function 1c1dec   
sub_1c1dec:
	mov	w0, #1
	ret

// @function 1c1df4   
sub_1c1df4:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x0, #1982464
	add	x0, x0, #3889
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x0, #1941504
	add	x0, x0, #1123
	bl	imp_sel_registerName
	cbz	x20, L1c1f08
	mov	x19, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L1c1f08
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c1f08
	mov	x19, x0
	str	wzr, [sp, #12]
	add	x1, sp, #12
	mov	x0, x20
	bl	imp_class_copyIvarList
	mov	x20, x0
	ldr	w8, [sp, #12]
	cbz	w8, L1c1ed4
	mov	x23, #0
	mov	w22, #0
	mov	w24, #1
	adrp	x21, #1982464
	add	x21, x21, #3924
L1c1e94:
	ldr	x0, [x20, x23, lsl #3]
	bl	imp_ivar_getName
	cbz	x0, L1c1ec0
	mov	x1, x21
	mov	w2, #14
	bl	imp_strncmp
	cbnz	w0, L1c1ec0
	ldr	x0, [x20, x23, lsl #3]
	bl	imp_ivar_getOffset
	strb	w24, [x19, x0]
	add	w22, w22, #1
L1c1ec0:
	add	x23, x23, #1
	ldr	w8, [sp, #12]
	cmp	x23, x8
	b.lo	L1c1e94
	b	L1c1ed8
L1c1ed4:
	mov	w22, #0
L1c1ed8:
	mov	x0, x20
	bl	imp_free
	adrp	x8, #2519040
	ldr	x0, [x8, #2560]
	adrp	x8, #2494464
	ldr	x1, [x8, #2712]  // sel log:
	str	x22, [sp]
	adrp	x2, #2363392  // str "glass: %d TUX glass switches on"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L1c1f08:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret
	cmp	w1, #1
	b.ne	L1c1f44
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_end_catch
L1c1f44:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1c1fc8   
sub_1c1fc8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #32]
	adrp	x8, #2494464
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4747264
	ldr	x8, [x9, #2440]
	str	x0, [x9, #2440]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 1c3034   
sub_1c3034:
	mov	v3.16b, v0.16b
	fmul	d0, d0, d0
	fmul	d4, d1, d1
	fadd	d0, d0, d4
	fmul	d4, d2, d2
	fadd	d0, d4, d0
	fsqrt	d6, d0
	fmov	d0, xzr
	nop
	ldr	d4, #1021544
	fcmp	d6, d4
	fmov	d4, xzr
	fmov	d5, xzr
	b.le	L1c3078
	fdiv	d0, d3, d6
	fdiv	d4, d1, d6
	fdiv	d5, d2, d6
L1c3078:
	mov	v1.16b, v4.16b
	mov	v2.16b, v5.16b
	ret

// @function 1c3194   
sub_1c3194:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L1c31ac
	ldp	x29, x30, [sp], #16
	ret
L1c31ac:
	adrp	x0, #2134016
	ldr	x0, [x0, #808]
	adrp	x1, #2220032
	add	x1, x1, #1952
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_async

// @function 1c31c4   
sub_1c31c4:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #2134016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2514944
	ldr	x0, [x8, #528]
	adrp	x8, #2486272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2506752
	ldr	x1, [x8, #2624]  // sel sync
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2199552
	nop
	adrp	x9, #2134016
	ldr	x9, [x9, #384]
	ldr	x8, [x8, #160]
	ldr	x9, [x9]
	stp	x8, x9, [sp, #88]
	adrp	x8, #2134016
	ldr	x8, [x8, #392]
	ldr	x8, [x8]
	str	x8, [sp, #104]
	adrp	x8, #2510848
	ldr	x0, [x8, #2592]
	adrp	x8, #2486272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2486272
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #112
	stp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c3388
	mov	x21, x0
	ldr	x8, [sp, #32]
	ldr	x20, [x8]
	adrp	x22, #2220032
	add	x22, x22, #1984
L1c32b8:
	mov	x19, #0
	adrp	x8, #2486272
	ldr	x23, [x8, #2888]  // sel defaultCenter
	adrp	x8, #2490368
	ldr	x24, [x8, #848]  // sel mainQueue
	adrp	x8, #2486272
	ldr	x25, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
L1c32d4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1c32ec
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L1c32ec:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x19, lsl #3]
	adrp	x8, #2510848
	ldr	x0, [x8, #2616]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2510848
	ldr	x0, [x8, #2984]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x25
	mov	x2, x26
	mov	x3, #0
	mov	x4, x28
	mov	x5, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x21
	b.lo	L1c32d4
	add	x2, sp, #16
	add	x3, sp, #112
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1c32b8
L1c3388:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2134016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c33c8
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L1c33c8:
	bl	imp___stack_chk_fail

// @function 1c33cc   
sub_1c33cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2514944
	ldr	x0, [x8, #528]
	adrp	x8, #2486272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2506752
	ldr	x1, [x8, #2624]  // sel sync
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1c3414   
sub_1c3414:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #2134016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2531328
	ldr	x1, [x24, #3848]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2486272
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c34fc
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2490368
L1c34a0:
	mov	x27, #0
	ldr	x23, [x26, #1248]
L1c34a8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1c34c0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1c34c0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L1c34a8
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1c34a0
L1c34fc:
	ldr	x1, [x24, #3848]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2134016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c3558
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1c3558:
	bl	imp___stack_chk_fail

// @function 1c3684   
sub_1c3684:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #2134016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	cbz	w0, L1c3748
	adrp	x23, #2510848
	ldr	x0, [x23, #2568]
	adrp	x8, #2486272
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2228224  // str "feature.autoScroll"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L1c373c
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2228224  // str "feature.autoScroll"
	add	x3, x3, #1312
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1c373c:
	adrp	x20, #2232320  // str "on"
	add	x20, x20, #3168
	b	L1c3750
L1c3748:
	adrp	x20, #2293760  // str "off"
	add	x20, x20, #3296
L1c3750:
	adrp	x8, #4739072
	strb	w19, [x8, #2464]
	adrp	x0, #4739072
	add	x0, x0, #2472
	mov	x1, #0
	bl	imp_objc_storeWeak
	adrp	x8, #4743168
	str	xzr, [x8, #1128]
	adrp	x8, #2510848
	ldr	x0, [x8, #2560]
	adrp	x8, #2486272
	ldr	x1, [x8, #2712]  // sel log:
	str	x20, [sp]
	adrp	x2, #2355200  // str "autoscroll: %@"
	add	x2, x2, #352
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4739072
	ldr	x0, [x8, #2456]
	adrp	x8, #2490368
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2486272
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c3868
	mov	x21, x0
	ldr	x8, [sp, #32]
	ldr	x25, [x8]
	adrp	x26, #2490368
L1c37ec:
	mov	x27, #0
	ldr	x22, [x26, #1280]
L1c37f4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1c380c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1c380c:
	ldr	x8, [sp, #24]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L1c383c
	mov	x0, x23
	bl	sub_1c3414
L1c383c:
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L1c37f4
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1c37ec
L1c3868:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2134016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c38a8
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L1c38a8:
	bl	imp___stack_chk_fail

// @function 1c39d4   
sub_1c39d4:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	nop
	ldr	d0, #645420
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2486272
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1c3a30   
sub_1c3a30:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2510848
	adrp	x9, #2134016
	ldr	x9, [x9, #768]
	ldr	x19, [x8, #2744]
	str	x9, [sp, #8]
	nop
	ldr	d0, #642024
	adr	x8, #116
	nop
	str	d0, [sp, #16]
	adrp	x9, #2134016
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2486272
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #641948
	nop
	ldr	d2, #641980
	nop
	ldr	d3, #641924
	fmov	d1, xzr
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

// @function 1c3ad0   
sub_1c3ad0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #2134016
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2486272
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1c3b14   
sub_1c3b14:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L1c3b2c
	ldp	x29, x30, [sp], #16
	ret
L1c3b2c:
	bl	imp_CACurrentMediaTime
	adrp	x0, #1941504
	add	x0, x0, #3193
	bl	imp_objc_getClass
	adrp	x8, #2490368
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #44
	nop
	adrp	x3, #4739072
	add	x3, x3, #2480
	bl	imp_MSHookMessageEx
	adrp	x0, #2134016
	ldr	x0, [x0, #808]
	adrp	x1, #2220032
	add	x1, x1, #2016
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_async

// @function 1c3b70   
sub_1c3b70:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4739072
	ldr	x8, [x8, #2480]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #4739072
	ldr	x0, [x20, #2456]
	cbnz	x0, L1c3bd4
	adrp	x8, #2510848
	ldr	x0, [x8, #3640]
	adrp	x8, #2494464
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #2456]
	str	x0, [x20, #2456]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2456]
L1c3bd4:
	adrp	x8, #2486272
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	sub_1c3414
	adrp	x8, #2531328
	ldr	x1, [x8, #3856]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2490368
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1c3c1c:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1c3c40
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1c3c1c
L1c3c40:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1c3c48   
sub_1c3c48:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #4739072
	ldrb	w9, [x8, #2488]
	tbnz	w9, #0, L1c3c74
	mov	w9, #1
	strb	w9, [x8, #2488]
L1c3c74:
	bl	sub_1c3f68
	adrp	x25, #2510848
	ldr	x0, [x25, #2616]
	adrp	x8, #2486272
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2199552
	nop
	ldr	x21, [x8, #160]
	adrp	x26, #2510848
	ldr	x0, [x26, #2984]
	adrp	x8, #2490368
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2486272
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2220032
	add	x5, x5, #2048
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2134016
	ldr	x8, [x8, #704]
	ldr	x20, [x8]
	ldr	x0, [x26, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #2220032
	add	x5, x5, #2080
	mov	x0, x19
	mov	x1, x24
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2510848
	ldr	x0, [x8, #2976]
	adrp	x8, #2490368
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #2220032
	add	x3, x3, #2112
	fmov	d0, #0.25000000
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2490368
	ldr	x1, [x8, #840]  // sel setTolerance:
	nop
	ldr	d0, #642524
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1c3de0   
sub_1c3de0:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x0, x1
	adrp	x8, #2134016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4739072
	ldrb	w9, [x8, #2488]
	tbnz	w9, #0, L1c3e30
	mov	w9, #1
	strb	w9, [x8, #2488]
L1c3e30:
	bl	sub_1c3f68
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #4739072
	ldr	x0, [x8, #2456]
	adrp	x8, #2490368
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2486272
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c3f18
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2490368
	adrp	x27, #2531328
L1c3e94:
	mov	x28, #0
	ldr	x23, [x26, #1248]
L1c3e9c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1c3eb4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1c3eb4:
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x28, lsl #3]
	mov	x0, x24
	bl	sub_1c3414
	ldr	x1, [x27, #3856]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L1c3e9c
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1c3e94
L1c3f18:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2134016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c3f60
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1c3f60:
	bl	imp___stack_chk_fail

// @function 1c3f64   
sub_1c3f64:
	ret

// @function 1c3f68   
sub_1c3f68:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #480
	adrp	x8, #2134016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	adrp	x8, #2510848
	ldr	x0, [x8, #2992]
	adrp	x8, #2490368
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2490368
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2486272
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	sub	x3, x29, #240
	str	x20, [sp, #32]
	mov	x0, x20
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c4278
	mov	x20, x0
	ldr	x8, [sp, #160]
	ldr	x21, [x8]
	adrp	x22, #2506752
	fmov	s8, #1.00000000
	str	x21, [sp]
L1c4028:
	mov	x23, #0
	adrp	x8, #2482176
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #2486272
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x24, [sp, #8]
	str	x20, [sp, #24]
L1c404c:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1c4064
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L1c4064:
	ldr	x8, [sp, #152]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x22, #3000]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1c424c
	str	x23, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x19
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #80
	add	x3, sp, #208
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x20, #2232320  // str "CLD"
	add	x20, x20, #768
	cbz	x0, L1c4234
	mov	x19, x0
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
L1c40e0:
	mov	x22, #0
	adrp	x8, #2486272
	ldr	x27, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x21, [x8, #616]
	adrp	x8, #2482176
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #2494464
	ldr	x8, [x8, #3240]  // sel speed
	stp	x8, x9, [sp, #64]
	adrp	x8, #2502656
	ldr	x8, [x8, #2744]  // sel setSpeed:
	str	x8, [sp, #56]
L1c4114:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1c412c
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1c412c:
	ldr	x8, [sp, #88]
	ldr	x23, [x8, x22, lsl #3]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c4200
	mov	x0, x24
	mov	x1, x21
	adrp	x2, #2232320  // str "Keyboard"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c4200
	mov	x0, x24
	mov	x1, x21
	adrp	x2, #2232320  // str "TextEffects"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c4200
	mov	x0, x23
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x20
	adrp	x20, #2232320  // str "CLD"
	add	x20, x20, #768
	bl	imp_objc_release
	fcmp	s9, s8
	b.eq	L1c4200
	mov	x0, x23
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	adrp	x20, #2232320  // str "CLD"
	add	x20, x20, #768
	bl	imp_objc_release
L1c4200:
	mov	x0, x24
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x19
	b.lo	L1c4114
	add	x2, sp, #80
	add	x3, sp, #208
	mov	x0, x28
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L1c40e0
L1c4234:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x24, x20, [sp, #16]
	ldr	x21, [sp]
	adrp	x22, #2506752
	ldr	x23, [sp, #40]
L1c424c:
	add	x23, x23, #1
	cmp	x23, x20
	b.lo	L1c404c
	add	x2, sp, #144
	sub	x3, x29, #240
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L1c4028
L1c4278:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2129920
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c42bc
	add	sp, sp, #480
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1c42bc:
	bl	imp___stack_chk_fail

// @function 1c42c0   
sub_1c42c0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CACurrentMediaTime
	adrp	x8, #4734976
	ldrb	w9, [x8, #2504]
	tbz	w9, #0, L1c42e0
	ldp	x29, x30, [sp], #16
	ret
L1c42e0:
	mov	w9, #1
	strb	w9, [x8, #2504]
	adrp	x0, #4734976
	add	x0, x0, #2496
	mov	x1, #0
	ldp	x29, x30, [sp], #16
	b	imp_objc_storeWeak

// @function 1c42fc   
sub_1c42fc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2506752
	ldr	x19, [x8, #2568]
	adrp	x8, #2482176
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2506752
	ldr	x0, [x8, #2632]
	adrp	x8, #2482176
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1c4464
	adrp	x8, #2482176
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1c4464
	adrp	x0, #2232320  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2506752
	ldr	x0, [x8, #2776]
	adrp	x8, #2482176
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #2008]  // sel fileExistsAtPath:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x21, xzr, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L1c4468
L1c4464:
	mov	x20, #0
L1c4468:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1c4488   
sub_1c4488:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2506752
	ldr	x19, [x8, #2664]
	nop
	ldr	x0, [x8, #2888]
	adrp	x8, #2490368
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x2, #1314816
	add	x2, x2, #3642
	mov	w3, #12492
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2784]  // sel imageWithData:scale:
	fmov	d0, #3.00000000
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1c4508   
sub_1c4508:
	adrp	x8, #2506752
	ldr	x0, [x8, #2888]
	adrp	x8, #2490368
	adrp	x2, #1327104
	add	x2, x2, #3846
	ldr	x1, [x8, #3352]
	mov	w3, #21358
	mov	w4, #0
	b	imp_objc_msgSend

// @function 1c452c   
sub_1c452c:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	sub_1c47fc
	mov	v8.16b, v0.16b
	fcvt	d0, s0
	nop
	ldr	d1, #639308
	fcmp	d0, d1
	b.ls	L1c47cc
	adrp	x8, #2506752
	ldr	x0, [x8, #3744]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x0, #2224128  // str "konata.sound"
	add	x0, x0, #2784
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x22, #2506752
	cbz	x0, L1c45b4
	ldr	x0, [x22, #2888]
	adrp	x8, #2490368
	ldr	x1, [x8, #352]  // sel dataWithContentsOfURL:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L1c45e0
L1c45b4:
	ldr	x0, [x22, #2888]
	adrp	x8, #2490368
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x2, #1327104
	add	x2, x2, #3846
	mov	w3, #21358
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L1c45e0:
	mov	x0, x20
	bl	imp_objc_release
	str	xzr, [sp, #56]
	adrp	x8, #2490368
	ldr	x1, [x8, #3384]  // sel initWithData:error:
	add	x3, sp, #56
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x19, L1c4774
	adrp	x8, #2490368
	ldr	x1, [x8, #3392]  // sel setVolume:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2502656
	ldr	x1, [x8, #2792]  // sel prepareToPlay
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2490368
	ldr	x1, [x8, #3400]  // sel play
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x21, #4734976
	ldr	x0, [x21, #2512]
	cbnz	x0, L1c4690
	adrp	x8, #2506752
	ldr	x0, [x8, #2784]
	adrp	x8, #2482176
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #2512]
	str	x0, [x21, #2512]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #2512]
L1c4690:
	adrp	x8, #2482176
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2512]
	adrp	x8, #2482176
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.lo	L1c46cc
	ldr	x0, [x21, #2512]
	adrp	x8, #2486272
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x2, #0
	bl	imp_objc_msgSend
L1c46cc:
	add	x0, sp, #48
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2490368
	ldr	x1, [x8, #720]  // sel duration
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d1, #0.50000000
	fadd	d0, d0, d1
	nop
	ldr	d1, #639620
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #2129920
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #638756
	str	d0, [sp, #16]
	adr	x8, #404
	nop
	adrp	x9, #2129920
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	add	x1, sp, #48
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #2129920
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	b	L1c47bc
L1c4774:
	adrp	x8, #2506752
	ldr	x21, [x8, #2560]
	adrp	x8, #2486272
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2351104  // str "konata: sound not playable (%@)"
	add	x2, x2, #384
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1c47bc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1c47cc:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	ret
	mov	x19, x0
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1c47fc   
sub_1c47fc:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2506752
	ldr	x0, [x8, #2568]
	adrp	x8, #2482176
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2224128  // str "konata.volume"
	add	x2, x2, #2080
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2490368
	ldr	x20, [x8, #2872]  // sel floatValue
	adrp	x8, #2482176
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1c4894
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	s1, wzr
	fmaxnm	s0, s0, s1
	fmov	s1, #1.00000000
	fmin	s8, s0, s1
	b	L1c489c
L1c4894:
	nop
	ldr	s8, #933420
L1c489c:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1c48b8   
sub_1c48b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1c48ec
	adrp	x8, #4734976
	ldr	x0, [x8, #2512]
	adrp	x8, #2486272
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
L1c48ec:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1c4dcc   
sub_1c4dcc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2506752
	ldr	x0, [x8, #2568]
	adrp	x8, #2482176
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2224128  // str "konata.touch"
	add	x2, x2, #2752
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x20, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1c4e60
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bic	x8, x0, x0, asr #63
	cmp	x8, #3
	mov	w9, #3
	csel	x20, x8, x9, lt
	b	L1c4e64
L1c4e60:
	mov	x20, #0
L1c4e64:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1c4f84   
sub_1c4f84:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2510848
	ldr	x0, [x8, #576]
	adrp	x8, #2482176
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4734976
	ldr	x8, [x9, #2520]
	str	x0, [x9, #2520]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 1c5378   
sub_1c5378:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2502656
	ldr	x0, [x8, #2568]
	adrp	x8, #2478080
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2220032  // str "konata.count"
	add	x2, x2, #2112
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x20, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1c5410
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	csinc	x8, x0, xzr, gt
	cmp	x8, #10
	mov	w9, #10
	csel	x20, x8, x9, lt
	b	L1c5414
L1c5410:
	mov	w20, #3
L1c5414:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1c542c   
sub_1c542c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2502656
	ldr	x0, [x8, #2568]
	adrp	x8, #2478080
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2220032  // str "konata.size"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #2478080
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1c54cc
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d1, #635300
	fmaxnm	d0, d0, d1
	nop
	ldr	d1, #638152
	fmin	d8, d0, d1
	b	L1c54d0
L1c54cc:
	fmov	d8, #1.00000000
L1c54d0:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1c5ae4   
sub_1c5ae4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4730880
	ldr	x0, [x8, #2552]
	cbz	x0, L1c5b0c
	bl	imp_objc_retain
	mov	x20, x0
	b	L1c5c04
L1c5b0c:
	adrp	x0, #2220032  // str "konata.image"
	add	x0, x0, #2816
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, #2502656
	cbz	x0, L1c5b7c
	ldr	x20, [x22, #2664]
	adrp	x8, #2482176
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x20, L1c5bec
	b	L1c5b80
L1c5b7c:
	mov	x20, #0
L1c5b80:
	ldr	x21, [x22, #2664]
	adrp	x8, #2502656
	ldr	x0, [x8, #2888]
	adrp	x8, #2486272
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x2, #1310720
	add	x2, x2, #3642
	mov	w3, #12492
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #2784]  // sel imageWithData:scale:
	fmov	d0, #3.00000000
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x20, x21
L1c5bec:
	adrp	x0, #4730880
	add	x0, x0, #2552
	mov	x1, x20
	bl	imp_objc_storeStrong
	mov	x0, x19
	bl	imp_objc_release
L1c5c04:
	mov	x0, x20
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1c5c84   
sub_1c5c84:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	v8.16b, v0.16b
	mov	x21, x0
	adrp	x8, #2125824
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_1d6190
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1c5dec
	str	wzr, [sp, #12]
	adrp	x8, #2502656
	ldr	x22, [x8, #3448]
	adrp	x8, #2482176
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #584]  // sel scanHexInt:
	add	x2, sp, #12
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	w8, [sp, #12]
	dup	v0.2s, w8
	nop
	ldr	d1, #1013684
	neg	v1.2s, v1.2s
	ushl	v0.2s, v0.2s, v1.2s
	movi	d1, #0x0000ff000000ff
	and	v0.8b, v0.8b, v1.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	mov	x9, #246290604621824
	movk	x9, #16495, lsl #48
	dup	v1.2d, x9
	fdiv	v0.2d, v0.2d, v1.2d
	str	q0, [sp, #16]
	and	w8, w8, #0xff
	ucvtf	d0, w8
	nop
	ldr	d1, #634584
	fdiv	d0, d0, d1
	nop
	ldr	d1, #633292
	fadd	d1, d8, d1
	fmov	d2, #1.00000000
	fmin	d1, d1, d2
	stp	d0, d1, [sp, #32]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	add	x1, sp, #16
	bl	imp_CGColorCreate
	mov	x23, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_CGColorRelease
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	b	L1c5e84
L1c5dec:
	adrp	x8, #2502656
	ldr	x0, [x8, #2640]
	adrp	x8, #2478080
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #2478080
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1c5e84:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #2125824
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c5ec0
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #144
	ret
L1c5ec0:
	bl	imp___stack_chk_fail

// @function 1c7524   
sub_1c7524:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2494464
	ldr	x0, [x8, #2568]
	adrp	x8, #2469888
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2469888
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2211840  // str "konata.offset"
	add	x2, x2, #2144
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2473984
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #2469888
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	fmov	d8, xzr
	cbz	w0, L1c75c4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1302528
	ldr	d1, [x8, #3368]
	fmaxnm	d0, d0, d1
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fmin	d8, d0, d1
L1c75c4:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1c78a8   
sub_1c78a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #32]
	adrp	x8, #2490368
	ldr	x1, [x8, #2840]  // sel stage
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1c78f0   
sub_1c78f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #32]
	adrp	x8, #2490368
	ldr	x1, [x8, #2840]  // sel stage
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2473984
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1c83f4   
sub_1c83f4:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #2113536
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2465792
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c84c4
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #2473984
L1c8468:
	mov	x25, #0
	ldr	x22, [x24, #192]
L1c8470:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1c8488
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1c8488:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x22
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L1c8470
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1c8468
L1c84c4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2113536
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c8500
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L1c8500:
	bl	imp___stack_chk_fail

// @function 1c9abc   
sub_1c9abc:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2482176
	ldr	x1, [x8, #3160]  // sel vx
	bl	imp_objc_msgSend
	fabs	d0, d0
	mov	x8, #4638144666238189568
	fmov	d1, x8
	fcmp	d0, d1
	b.mi	L1c9b2c
	nop
	ldr	d1, #617632
	fdiv	d0, d0, d1
	fmov	d1, #6.50000000
	fmin	d8, d0, d1
	adrp	x8, #2482176
	ldr	x1, [x8, #3216]  // sel wqv
	mov	x0, x19
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	adrp	x8, #2482176
	ldr	x1, [x8, #3224]  // sel setWqv:
	mov	x0, x19
	bl	imp_objc_msgSend
L1c9b2c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_release

// @function 1ca804   
sub_1ca804:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2482176
	ldr	x0, [x8, #2568]
	adrp	x8, #2457600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2326528  // str "konata.phraseChance"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2457600
	ldr	x20, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1ca898
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #100
	mov	w8, #100
	csel	x8, x0, x8, lt
	bic	x20, x8, x8, asr #63
	b	L1ca89c
L1ca898:
	mov	w20, #100
L1ca89c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1ca8b4   
sub_1ca8b4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	bl	sub_1c5ae4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1cb890   
sub_1cb890:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #2101248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2478080
	ldr	x0, [x8, #2568]
	adrp	x8, #2453504
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2322432  // str "konata.phrases"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2478080
	ldr	x0, [x8, #2784]
	adrp	x8, #2453504
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #2478080
	ldr	x0, [x26, #2592]
	adrp	x8, #2453504
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2453504
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1cba60
	str	x20, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1cba4c
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x24, #2478080
L1cb9ac:
	mov	x20, #0
	adrp	x8, #2453504
	ldr	x26, [x8, #2944]  // sel length
	nop
	ldr	x27, [x8, #3936]
L1cb9c0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1cb9d8
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1cb9d8:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	ldr	x0, [x24, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1cba20
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L1cba20
	ldr	x0, [sp, #24]
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
L1cba20:
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	L1cb9c0
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1cb9ac
L1cba4c:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x19, [sp, #8]
	ldr	x20, [sp, #24]
	adrp	x26, #2478080
L1cba60:
	adrp	x8, #2453504
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1cba84
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L1cbb38
L1cba84:
	adrp	x0, #2322432  // str "\u043c\u0443\u0440"
	add	x0, x0, #4032
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-128]
	adrp	x0, #2322432  // str "\u043d\u044f\u043c!"
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-120]
	adrp	x0, #2326528  // str "\u043d\u044f~"
	add	x0, x0, #0
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-112]
	adrp	x0, #2326528  // str "\u043c\u0443\u0440-\u043c\u0443\u0440"
	add	x0, x0, #32
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-104]
	ldr	x0, [x26, #2592]
	adrp	x8, #2453504
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1cbb38:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2101248
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1cbb84
	mov	x0, x22
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L1cbb84:
	bl	imp___stack_chk_fail

// @function 1cbb88   
sub_1cbb88:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2101248
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2457600
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1cbbec   
sub_1cbbec:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2457600
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	fmov	d1, #-10.00000000
	add	x8, sp, #48
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1cbc58   
sub_1cbc58:
	ldr	x0, [x0, #32]
	adrp	x8, #2457600
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 1cc2b0   
sub_1cc2b0:
	ldr	x0, [x0, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 1cc2c4   
sub_1cc2c4:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2457600
	ldr	x20, [x8, #56]  // sel center
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fadd	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	d0, [x19, #48]
	fsub	d1, d1, d0
	ldr	x0, [x19, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	nop
	ldr	d0, #607388
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2449408
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1cc36c   
sub_1cc36c:
	ldr	x0, [x0, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 1cc380   
sub_1cc380:
	ldr	x0, [x0, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 1cd8a0   
sub_1cd8a0:
	sub	sp, sp, #240
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2473984
	ldr	x22, [x8, #712]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_alloc
	adrp	x8, #2093056
	ldr	x8, [x8]
	ldr	x3, [x8]
	adrp	x8, #2465792
	ldr	x1, [x8, #3920]  // sel initWithAsset:presetName:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x20, L1cdab0
	adrp	x8, #2469888
	ldr	x22, [x8, #2792]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2469888
	ldr	x24, [x8, #2632]
	bl	imp_arc4random
	adrp	x8, #2449408
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2318336  // str "konata-%u.m4a"
	add	x2, x2, #64
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2457600
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2465792
	ldr	x1, [x8, #3928]  // sel setOutputURL:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x8, [x8, #8]
	ldr	x2, [x8]
	adrp	x8, #2465792
	ldr	x1, [x8, #3936]  // sel setOutputFileType:
	mov	x0, x20
	bl	imp_objc_msgSend
	ldp	q0, q1, [x21]
	ldr	q2, [x21, #32]
	stp	q1, q2, [sp, #128]
	str	q0, [sp, #112]
	adrp	x8, #2465792
	ldr	x1, [x8, #3944]  // sel setTimeRange:
	add	x2, sp, #112
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #601120
	str	d0, [sp, #16]
	adr	x8, #54392
	nop
	adrp	x9, #2179072
	add	x9, x9, #2784
	stp	x8, x9, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	stp	x0, x22, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	ldp	q1, q0, [x21, #16]
	ldr	q2, [x21]
	stp	q2, q1, [sp, #64]
	stur	q0, [sp, #96]
	adrp	x8, #2465792
	ldr	x21, [x8, #3960]  // sel exportAsynchronouslyWithCompletionHandler:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #8
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L1cdac4
L1cdab0:
	ldr	x8, [x19, #16]
	fmov	d0, xzr
	mov	x0, x19
	mov	w1, #0
	blr	x8
L1cdac4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	add	sp, sp, #240
	ret

// @function 1cdaf0   
sub_1cdaf0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v0.16b
	mov	x19, x1
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #120]  // sel done
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2093056
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #600832
	str	d0, [sp, #16]
	adr	x8, #116
	nop
	adrp	x9, #2179072
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	strb	w19, [sp, #56]
	str	d8, [sp, #48]
	adrp	x8, #2449408
	ldr	x19, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	bl	imp_objc_retain
	mov	x21, x0
	add	x3, sp, #8
	mov	x0, x20
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	ret

// @function 1cdbbc   
sub_1cdbbc:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x19, [x0, #32]
	cbz	x19, L1cdc48
	mov	x21, x0
	ldrb	w8, [x0, #48]
	cbz	w8, L1cdc5c
	adrp	x8, #2469888
	ldr	x22, [x8, #2632]
	adrp	x0, #2314240  // str "\u0421\u0432\u043e\u0439 \u0437\u0432\u0443\u043a: %.1f \u0441"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	d0, [x21, #40]
	adrp	x8, #2449408
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
	b	L1cdc84
L1cdc48:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret
L1cdc5c:
	adrp	x0, #2244608  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0437\u0432\u0443\u043a"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
L1cdc84:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 1cde7c   
sub_1cde7c:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L1cde94
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L1cde94:
	ret

// @function 1ce50c   
sub_1ce50c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2465792
	ldr	x0, [x8, #3984]
	ldp	x20, x2, [x19, #32]
	adrp	x8, #2453504
	ldr	x1, [x8, #2896]  // sel URLAssetWithURL:options:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, #48]
	mov	x0, x20
	mov	x1, x21
	bl	sub_1ce56c
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1ce56c   
sub_1ce56c:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2088960
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2277376  // str "duration"
	add	x8, x8, #1312
	adrp	x9, #2314240  // str "tracks"
	add	x9, x9, #160
	stp	x8, x9, [sp, #56]
	adrp	x8, #2465792
	ldr	x0, [x8, #2592]
	adrp	x8, #2441216
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #56
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #598072
	str	d0, [sp, #8]
	adr	x8, #52020
	nop
	adrp	x9, #2174976
	add	x9, x9, #2880
	stp	x8, x9, [sp, #16]
	stp	x20, x19, [sp, #32]
	str	x21, [sp, #48]
	adrp	x8, #2461696
	ldr	x23, [x8, #3984]  // sel loadValuesAsynchronouslyForKeys:completionHandler:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x3, sp
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-56]
	adrp	x9, #2088960
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ce6d0
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret
L1ce6d0:
	bl	imp___stack_chk_fail

// @function 1ce6d4   
sub_1ce6d4:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2088960
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2465792
	ldr	x0, [x8, #2776]
	adrp	x8, #2441216
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x0, #2191360  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	str	x20, [sp, #8]
	mov	x0, x20
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2088960
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ce8c4
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x24, [x8]
L1ce7f4:
	mov	x20, #0
	adrp	x8, #2445312
	ldr	x25, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x26, [x8, #1960]
	nop
	ldr	x27, [x8, #2328]
L1ce810:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1ce828
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1ce828:
	ldr	x8, [sp, #24]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L1ce898
	adrp	x0, #2191360  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #8]
	mov	x1, x27
	mov	x2, x28
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1ce898:
	add	x20, x20, #1
	cmp	x20, x23
	b.lo	L1ce810
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1ce7f4
L1ce8c4:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2088960
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ce914
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L1ce914:
	bl	imp___stack_chk_fail

// @function 1ce98c   
sub_1ce98c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2088960
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #2469888
	ldr	x20, [x8, #608]
	adrp	x8, #2441216
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x23, #4694016
	ldr	x8, [x23, #2560]
	str	x0, [x23, #2560]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #2560]
	adrp	x8, #2449408
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2560]
	adrp	x8, #2461696
	ldr	x1, [x8, #3408]  // sel setHost:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x0, [x8, #3880]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x8, [x8, #728]
	ldr	x8, [x8]
	str	x8, [sp]
	adrp	x8, #2465792
	ldr	x0, [x8, #2592]
	adrp	x8, #2441216
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #1496]  // sel initForOpeningContentTypes:asCopy:
	mov	x0, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x23, #2560]
	adrp	x8, #2441216
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2453504
	ldr	x1, [x8, #1504]  // sel setAllowsMultipleSelection:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x0, [x8, #3728]
	adrp	x8, #2449408
	ldr	x1, [x8, #3200]  // sel present:from:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #2088960
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ceb20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret
L1ceb20:
	bl	imp___stack_chk_fail

// @function 1cf058   
sub_1cf058:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x20, #32]
	adrp	x8, #2441216
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x20, #40]
	adrp	x8, #2437120
	ldr	x1, [x8, #3584]  // sel item
	bl	imp_objc_msgSend
	cbz	x19, L1cf0bc
	cmp	x21, x0
	b.ne	L1cf0bc
	ldr	x0, [x20, #48]
	adrp	x8, #2437120
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
L1cf0bc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1cf570   
sub_1cf570:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #594076
	adr	x8, #120
	nop
	adrp	x9, #2088960
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #40
	add	x1, x19, #32
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x20, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2084864
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1cf620   
sub_1cf620:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1cf72c
	adrp	x8, #2457600
	ldr	x1, [x8, #3440]  // sel setLoading:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2449408
	ldr	x1, [x8, #2352]  // sel host
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #120]  // sel done
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #593820
	adr	x8, #160
	nop
	str	d0, [sp, #16]
	adrp	x9, #2084864
	add	x9, x9, #2416
	stp	x8, x9, [sp, #24]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	stp	x0, x21, [sp, #40]
	str	x22, [sp, #56]
	adrp	x8, #2441216
	ldr	x20, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1cf72c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 1cf748   
sub_1cf748:
	ldr	x1, [x0, #32]
	cbz	x1, L1cf75c
	ldp	x8, x2, [x0, #40]
	mov	x0, x8
	b	sub_1ce56c
L1cf75c:
	ldr	x0, [x0, #48]
	cbz	x0, L1cf774
	ldr	x2, [x0, #16]
	adrp	x1, #2306048  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0432\u0438\u0434\u0435\u043e"
	add	x1, x1, #1056
	br	x2
L1cf774:
	ret

// @function 1cf778   
sub_1cf778:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x4
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x19, L1cf95c
	adrp	x8, #2461696
	ldr	x0, [x8, #2664]
	adrp	x8, #2437120
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1cf960
	adrp	x8, #2441216
	ldr	x24, [x8, #696]  // sel size
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	mov	x8, #4652218415073722368
	fmov	d1, x8
	fcmp	d0, d1
	b.le	L1cf960
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	mov	x8, #4652218415073722368
	fmov	d1, x8
	adrp	x8, #2461696
	ldr	x0, [x8, #2936]
	adrp	x8, #2445312
	ldr	x1, [x8, #616]  // sel defaultFormat
	fdiv	d9, d1, d0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x26, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #2441216
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x26
	mov	v0.16b, v8.16b
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #760]
	str	x8, [sp, #48]
	nop
	ldr	d0, #593392
	str	d0, [sp, #56]
	adr	x8, #264
	nop
	adrp	x9, #2084864
	add	x9, x9, #2992
	stp	x8, x9, [sp, #64]
	str	x23, [sp, #80]
	str	d9, [sp, #88]
	adrp	x8, #2441216
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L1cf960
L1cf95c:
	mov	x23, #0
L1cf960:
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #593104
	adr	x8, #276
	nop
	adrp	x9, #2088960
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #40
	add	x1, x22, #32
	mov	x0, x24
	bl	imp_objc_copyWeak
	str	x23, [sp, #32]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #2084864
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #192
	ret

// @function 1cfa10   
sub_1cfa10:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #2441216
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fmul	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d3, d1, d0
	adrp	x8, #2441216
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 1cfa88   
sub_1cfa88:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1cfbdc
	adrp	x8, #2437120
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1cfbd4
	mov	x22, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2920]  // sel navigationController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #1296]  // sel isBeingDismissed
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w24, #0, L1cfbdc
	adrp	x8, #2457600
	ldr	x1, [x8, #3440]  // sel setLoading:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x1, [x8, #3480]  // sel onImage
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #592588
	adr	x8, #132
	nop
	str	d0, [sp, #8]
	adrp	x9, #2158592
	add	x9, x9, #272
	stp	x8, x9, [sp, #16]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	stp	x0, x21, [sp, #32]
	adrp	x8, #2441216
	ldr	x20, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x3, sp
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L1cfbd4:
	mov	x0, x21
	bl	imp_objc_release
L1cfbdc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 1cfbfc   
sub_1cfbfc:
	ldr	x1, [x0, #32]
	cbz	x1, L1cfc10
	ldr	x0, [x0, #40]
	ldr	x2, [x0, #16]
	br	x2
L1cfc10:
	ret

// @function 1cfc14   
sub_1cfc14:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x4
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x19, L1cfe04
	adrp	x8, #2461696
	ldr	x0, [x8, #2664]
	adrp	x8, #2437120
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1cfe08
	adrp	x8, #2441216
	ldr	x25, [x8, #696]  // sel size
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	nop
	ldr	d9, #592456
	fcmp	d0, d9
	b.le	L1cfe08
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	adrp	x8, #2461696
	ldr	x0, [x8, #2936]
	adrp	x8, #2445312
	ldr	x1, [x8, #616]  // sel defaultFormat
	fdiv	d9, d9, d0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2461696
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x23, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #2441216
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x23
	mov	v0.16b, v8.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2084864
	ldr	x8, [x8, #760]
	str	x8, [sp, #48]
	nop
	ldr	d0, #592208
	str	d0, [sp, #56]
	adr	x8, #272
	nop
	adrp	x9, #2084864
	add	x9, x9, #2992
	stp	x8, x9, [sp, #64]
	str	x26, [sp, #80]
	str	d9, [sp, #88]
	adrp	x8, #2441216
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L1cfe08
L1cfe04:
	mov	x23, #0
L1cfe08:
	adrp	x8, #2084864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #591912
	adr	x8, #276
	nop
	adrp	x9, #2088960
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #40
	add	x1, x22, #32
	mov	x0, x24
	bl	imp_objc_copyWeak
	str	x23, [sp, #32]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #2084864
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #192
	ret

// @function 1cfeb8   
sub_1cfeb8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #2441216
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fmul	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d3, d1, d0
	adrp	x8, #2441216
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 1cff30   
sub_1cff30:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1d0278
	adrp	x8, #2437120
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1d0270
	mov	x22, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2920]  // sel navigationController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #1296]  // sel isBeingDismissed
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w24, #0, L1d0278
	adrp	x8, #2457600
	ldr	x1, [x8, #3440]  // sel setLoading:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x20, [x8, #3480]  // sel onImage
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1d00a4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2080768
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	nop
	ldr	d0, #591360
	str	d0, [sp, #56]
	adr	x8, #592
	nop
	adrp	x9, #2080768
	add	x9, x9, #2560
	stp	x8, x9, [sp, #64]
	str	x0, [sp, #80]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #2437120
	ldr	x21, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x3, sp, #48
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	b	L1d026c
L1d00a4:
	adrp	x0, #2183168  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #32]
	cbz	x0, L1d00d8
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L1d00dc
L1d00d8:
	mov	x21, #0
L1d00dc:
	adrp	x8, #2433024
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L1d020c
	adrp	x8, #2457600
	ldr	x0, [x8, #2776]
	adrp	x8, #2433024
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	tbz	w0, #0, L1d0204
	adrp	x8, #2437120
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #2301952  // str "image.png"
	add	x2, x2, #1120
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L1d020c
	adrp	x8, #2457600
	ldr	x0, [x8, #2568]
	adrp	x8, #2433024
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2301952  // str "image.png"
	add	x2, x2, #1120
	adrp	x3, #2174976  // str "konata.image"
	add	x3, x3, #2816
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2461696
	ldr	x0, [x8, #576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3504]  // sel reloadImages
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	w22, #1
	b	L1d0210
L1d0204:
	mov	x0, x22
	bl	imp_objc_release
L1d020c:
	mov	w22, #0
L1d0210:
	adrp	x8, #2080768
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #590880
	str	d0, [sp, #8]
	adr	x8, #128
	nop
	adrp	x9, #2080768
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w22, [sp, #40]
	adrp	x8, #2437120
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x3, sp
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
L1d026c:
	bl	imp_objc_release
L1d0270:
	mov	x0, x20
	bl	imp_objc_release
L1d0278:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret
