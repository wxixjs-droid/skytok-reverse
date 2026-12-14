// @function 18375c CLDAmbientGlow -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDAmbientGlow_initWithFrame__18375c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #2396160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2777088
	ldr	x8, [x8, #1536]
	stp	x0, x8, [sp, #8]
	adrp	x8, #2748416
	ldr	x21, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #8
	mov	x1, x21
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L183ad0
	adrp	x8, #2752512
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x24, #2772992
	ldr	x0, [x24, #2696]
	adrp	x8, #2748416
	ldr	x20, [x8, #4008]  // sel blackColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2748416
	ldr	x22, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2748416
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2772992
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2777088
	ldrsw	x21, [x8, #3716]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #2748416
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2696]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #2752512
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x2, [x19, x21]
	adrp	x8, #2748416
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2772992
	ldr	x0, [x8, #2832]
	adrp	x8, #2748416
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2777088
	ldrsw	x25, [x8, #3720]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x8, [x8, #920]
	ldr	x2, [x8]
	ldr	x0, [x19, x25]
	adrp	x8, #2764800
	ldr	x1, [x8, #1240]  // sel setType:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #2748416
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, #0.50000000
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #2748416
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	adrp	x8, #1200128
	ldr	d0, [x8, #1688]
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2696]
	adrp	x8, #2752512
	ldr	x22, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #905788
	fmov	d0, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #2748416
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	ldr	x0, [x24, #2696]
	nop
	ldr	d1, #904656
	fmov	d0, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	adrp	x8, #2772992
	ldr	x0, [x8, #2592]
	adrp	x8, #2748416
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x25]
	adrp	x8, #2748416
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, x25]
	adrp	x8, #2752512
	ldr	x1, [x8]  // sel addSublayer:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2772992
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2777088
	ldrsw	x21, [x8, #3724]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x8, [x8, #912]
	ldr	x2, [x8]
	ldr	x0, [x19, x21]
	adrp	x8, #2760704
	ldr	x1, [x8, #3000]  // sel setFillRule:
	bl	imp_objc_msgSend
	ldr	x21, [x19, x21]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L183ad0:
	ldr	x8, [sp, #40]
	adrp	x9, #2396160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L183b08
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
L183b08:
	bl	imp___stack_chk_fail

// @function 183b0c CLDAmbientGlow -layoutSubviews v16@0:8
CLDAmbientGlow_layoutSubviews_183b0c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2777088
	ldr	x8, [x8, #1536]
	stp	x0, x8, [sp]
	adrp	x8, #2752512
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x22, #2772992
	ldr	x0, [x22, #2856]
	adrp	x8, #2752512
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #2752512
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2748416
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2777088
	ldrsw	x8, [x8, #3720]
	ldr	x0, [x19, x8]
	adrp	x8, #2748416
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2777088
	ldrsw	x8, [x8, #3724]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2856]
	adrp	x8, #2752512
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 183bdc CLDAmbientGlow -setBand: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDAmbientGlow_setBand__183bdc:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x19, x0
	adrp	x22, #2772992
	ldr	x20, [x22, #3200]
	adrp	x8, #2748416
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2756608
	ldr	x21, [x8, #1672]  // sel bezierPathWithRect:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x22, [x22, #3200]
	fmov	d4, #0.50000000
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #2772992
	ldr	x0, [x21, #2856]
	adrp	x8, #2752512
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2752512
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2777088
	ldrsw	x8, [x8, #3724]
	ldr	x0, [x19, x8]
	adrp	x8, #2752512
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2752512
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_release

// @function 183d18 CLDAmbientGlow -flowTo:duration: v32@0:8@16d24
CLDAmbientGlow_flowTo_duration__183d18:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v0.16b
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2768896
	ldr	x1, [x8, #248]  // sel setCurrent:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2768896
	ldr	x1, [x8, #256]  // sel setCandidate:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2768896
	ldr	x1, [x8, #264]  // sel setCandidateHits:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2772992
	ldr	x21, [x8, #2744]
	adrp	x8, #2396160
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #903336
	str	d0, [sp, #8]
	adr	x8, #116
	nop
	adrp	x9, #2396160
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	stp	x19, x20, [sp, #32]
	adrp	x8, #2752512
	ldr	x19, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	fmov	d1, xzr
	mov	x3, sp
	mov	x0, x21
	mov	x1, x19
	mov	v0.16b, v8.16b
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	ret

// @function 183e9c CLDAmbientGlow -offer:engine: v32@0:8@16@24
CLDAmbientGlow_offer_engine__183e9c:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L183ffc
	adrp	x8, #2768896
	ldr	x22, [x8, #272]  // sel current
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L183f98
	adrp	x8, #2768896
	ldr	x1, [x8, #280]  // sel engine
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x20
	b.ne	L183fa0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x22
	bl	sub_184138
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	nop
	ldr	d0, #903192
	fcmp	d8, d0
	b.pl	L184020
	adrp	x8, #2768896
	ldr	x1, [x8, #256]  // sel setCandidate:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2768896
	ldr	x1, [x8, #264]  // sel setCandidateHits:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	b	L183ffc
L183f98:
	mov	x0, x23
	bl	imp_objc_release
L183fa0:
	adrp	x8, #2768896
	ldr	x1, [x8, #288]  // sel setEngine:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	cset	w8, eq
	adrp	x9, #1581056
	add	x9, x9, #3120
	ldr	d0, [x9, w8, uxtw #3]
	adrp	x8, #2768896
	ldr	x1, [x8, #296]  // sel flowTo:duration:
	mov	x0, x21
	mov	x2, x19
L183ff0:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L183ffc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
L184020:
	adrp	x8, #2764800
	ldr	x22, [x8, #304]  // sel candidate
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1840b8
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x24
	bl	sub_184138
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	nop
	ldr	d0, #902704
	fcmp	d8, d0
	b.pl	L1840c0
	adrp	x8, #2764800
	ldr	x23, [x8, #312]  // sel candidateHits
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	add	w2, w0, #1
	adrp	x8, #2764800
	ldr	x1, [x8, #264]  // sel setCandidateHits:
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L1840f0
L1840b8:
	mov	x0, x23
	bl	imp_objc_release
L1840c0:
	adrp	x8, #2764800
	ldr	x1, [x8, #256]  // sel setCandidate:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2764800
	ldr	x1, [x8, #264]  // sel setCandidateHits:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2764800
	ldr	x23, [x8, #312]  // sel candidateHits
L1840f0:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #2
	b.lt	L183ffc
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #296]  // sel flowTo:duration:
	nop
	ldr	d0, #904904
	mov	x0, x21
	mov	x2, x22
	b	L183ff0

// @function 1842f8 CLDAmbientGlow -engine @16@0:8
CLDAmbientGlow_engine_1842f8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3740]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 184318 CLDAmbientGlow -setEngine: v24@0:8@16
CLDAmbientGlow_setEngine__184318:
	mov	x1, x2
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3740]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 18432c CLDAmbientGlow -.cxx_destruct v16@0:8
CLDAmbientGlow__cxx_destruct_18432c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3740]
	add	x0, x0, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3732]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3728]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3724]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3720]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2772992
	ldrsw	x8, [x8, #3716]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
