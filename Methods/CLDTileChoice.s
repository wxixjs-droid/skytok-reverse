// @function 52d60 CLDTileChoice -initWithImages:labels:chosen:tile: @56@0:8@16@24q32{CGSize=dd}40
CLDTileChoice_initWithImages_labels_chosen_tile__52d60:
	sub	sp, sp, #272
	stp	d9, d8, [sp, #160]
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x4
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #128]
	adrp	x8, #4026368
	ldr	x8, [x8, #1304]
	stp	x21, x8, [x29, #-120]
	adrp	x8, #3997696
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2154496
	ldr	d2, [x8, #1832]
	sub	x0, x29, #120
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x21, x0
	cbz	x0, L531a4
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2272]
	str	x19, [x21, x8]
	adrp	x8, #4026368
	ldrsw	x8, [x8, #2276]
	add	x8, x21, x8
	str	d9, [x8]
	str	d8, [x8, #8]
	adrp	x8, #4001792
	ldr	x1, [x8, #3320]  // sel setShowsHorizontalScrollIndicator:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x1, [x8, #1512]  // sel setAlwaysBounceHorizontal:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4005888
	ldr	x1, [x8, #1520]  // sel setContentInset:
	fmov	d1, #2.00000000
	fmov	d0, xzr
	fmov	d2, xzr
	mov	x0, x21
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x0, [x8, #2784]
	adrp	x8, #3997696
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4026368
	ldrsw	x9, [x8, #2280]
	ldr	x8, [x21, x9]
	str	x9, [sp, #120]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [sp, #128]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	csel	x8, x0, x19, lo
	str	x8, [sp, #112]
	cbz	x8, L531a4
	mov	x23, #0
	adrp	x8, #3997696
	ldr	x24, [x8, #3184]  // sel new
	nop
	ldr	x25, [x8, #4000]
	nop
	ldr	x9, [x8, #3088]
	nop
	ldr	x8, [x8, #3632]
	stp	x8, x9, [sp, #8]
	adrp	x8, #3997696
	ldr	x9, [x8, #3016]  // sel setContentMode:
	nop
	ldr	x26, [x8, #3032]
	nop
	ldr	x8, [x8, #3192]
	str	x8, [sp]
	adrp	x8, #3997696
	ldr	x8, [x8, #3040]  // sel setTextAlignment:
	stp	x8, x9, [sp, #88]
	adrp	x8, #3997696
	ldr	x9, [x8, #3312]  // sel setNumberOfLines:
	adrp	x8, #4005888
	ldr	x8, [x8, #1528]  // sel setLineBreakMode:
	stp	x8, x9, [sp, #72]
	adrp	x8, #3997696
	ldr	x9, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	nop
	ldr	x8, [x8, #3224]
	stp	x8, x9, [sp, #56]
	adrp	x8, #4005888
	ldr	x9, [x8, #1536]  // sel tapped:
	adrp	x8, #4001792
	ldr	x8, [x8, #3880]  // sel initWithTarget:action:
	stp	x8, x9, [sp, #40]
	adrp	x8, #4001792
	adrp	x9, #3997696
	ldr	x8, [x8, #3896]
	str	x8, [sp, #32]
	adrp	x8, #2154496
	ldr	d8, [x8, #1608]
	ldr	x8, [x9, #3936]
	str	x8, [sp, #24]
	str	x28, [sp, #104]
L52f80:
	adrp	x8, #4022272
	ldr	x0, [x8, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x19, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L53000
	mov	x0, x28
	ldr	x1, [sp, #8]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L53014
L53000:
	mov	x0, x19
	ldr	x1, [sp, #16]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x19, x0
L53014:
	ldr	x28, [sp, #128]
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	mov	w2, #29153
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x1, x25
	mov	w2, #29154
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L530b4
	mov	x0, x28
	ldr	x1, [sp, #8]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	ldr	x1, [sp]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	b	L530c4
L530b4:
	mov	x0, x20
	ldr	x1, [sp]
	mov	x2, #0
	bl	imp_objc_msgSend
L530c4:
	mov	x0, x20
	ldr	x1, [sp, #88]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #80]
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #64]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	ldp	x1, x3, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	ldr	x1, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x8, [sp, #120]
	ldr	x0, [x21, x8]
	ldr	x1, [sp, #24]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x23, x23, #1
	ldp	x28, x8, [sp, #104]
	cmp	x8, x23
	b.ne	L52f80
L531a4:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	d9, d8, [sp, #160]
	add	sp, sp, #272
	ret

// @function 531dc CLDTileChoice -layoutSubviews v16@0:8
CLDTileChoice_layoutSubviews_531dc:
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
	mov	x28, x0
	adrp	x8, #3641344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #4022272
	ldr	x8, [x8, #1304]
	stp	x0, x8, [sp, #368]
	adrp	x8, #3997696
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #368
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4018176
	ldr	x0, [x8, #2640]
	adrp	x8, #3993600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	adrp	x8, #3993600
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x28
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	adrp	x8, #4022272
	ldrsw	x8, [x8, #2280]
	ldr	x0, [x28, x8]
	bl	imp_objc_retain
	adrp	x8, #3993600
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	add	x3, sp, #384
	str	x0, [sp, #120]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #272]
	cbz	x0, L53998
	adrp	x8, #4022272
	ldrsw	x9, [x8, #2284]
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	stp	x8, x9, [sp, #168]
	adrp	x8, #3641344
	ldr	x8, [x8, #840]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2154496
	ldr	d0, [x8, #120]
	fadd	d0, d8, d0
	str	d0, [sp, #32]
	adrp	x8, #3641344
	ldr	x8, [x8, #536]
	ldr	d0, [x8]
	str	d0, [sp, #24]
	adrp	x8, #3641344
	ldr	x8, [x8, #528]
	ldr	d0, [x8]
	str	d0, [sp, #16]
	adrp	x8, #4022272
	ldrsw	x8, [x8, #2272]
	str	x8, [sp, #160]
	adrp	x8, #4022272
	ldrsw	x26, [x8, #2276]
	adrp	x8, #2150400
	fmov	d11, #2.00000000
	fmov	d9, #-16.00000000
	fmov	d13, #6.00000000
	ldr	d15, [x8, #2968]
	fmov	d12, xzr
L53338:
	mov	x27, #0
	adrp	x8, #3997696
	ldr	x9, [x8, #256]  // sel tag
	adrp	x8, #3993600
	ldr	x24, [x8, #3120]  // sel setFrame:
	adrp	x8, #3997696
	ldr	x8, [x8, #152]  // sel viewWithTag:
	str	x8, [sp, #216]
	adrp	x8, #3993600
	ldr	x10, [x8, #3280]  // sel clearColor
	nop
	ldr	x8, [x8, #2976]
	stp	x8, x9, [sp, #256]
	adrp	x8, #3993600
	ldr	x9, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #2992]
	stp	x8, x9, [sp, #240]
	adrp	x8, #3993600
	ldr	x8, [x8, #4016]  // sel setClipsToBounds:
	stp	x8, x10, [sp, #128]
	adrp	x8, #3993600
	ldr	x9, [x8, #3128]  // sel setBorderWidth:
	nop
	ldr	x8, [x8, #3064]
	stp	x8, x9, [sp, #224]
	adrp	x8, #3993600
	ldr	x9, [x8, #3136]  // sel CGColor
	nop
	ldr	x8, [x8, #3144]
	stp	x8, x9, [sp, #200]
	adrp	x8, #3993600
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #192]
	adrp	x8, #3993600
	ldr	x9, [x8, #3208]  // sel surface
	nop
	ldr	x8, [x8, #3000]
	stp	x8, x9, [sp, #104]
	adrp	x8, #3993600
	ldr	x9, [x8, #3096]  // sel accentBright
	nop
	ldr	x8, [x8, #3600]
	stp	x8, x9, [sp, #88]
	adrp	x8, #3993600
	ldr	x9, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3232]
	stp	x8, x9, [sp, #72]
	adrp	x8, #3993600
	ldr	x9, [x8, #3056]  // sel setFont:
	nop
	ldr	x8, [x8, #3240]
	stp	x8, x9, [sp, #56]
	adrp	x8, #3993600
	ldr	x8, [x8, #3072]  // sel setTextColor:
	str	x8, [sp, #48]
	str	x24, [sp, #280]
L53420:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	ldr	x9, [sp, #168]
	cmp	x8, x9
	b.eq	L5343c
	ldr	x0, [sp, #120]
	bl	imp_objc_enumerationMutation
L5343c:
	ldr	x8, [sp, #312]
	ldr	x21, [x8, x27, lsl #3]
	mov	x0, x21
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #160]
	ldr	x8, [x28, x8]
	stp	x8, x0, [sp, #288]
	ldr	d2, [x28, x26]
	fmov	d1, xzr
	mov	x0, x21
	mov	x1, x24
	mov	v0.16b, v12.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x22, [sp, #216]
	mov	x1, x22
	mov	w2, #29153
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	mov	w2, #29154
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #176]
	ldrb	w8, [x28, x8]
	mov	x25, x26
	cbz	w8, L53670
	mov	x20, x22
	mov	x26, x25
	adrp	x8, #4018176
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x1, [sp, #256]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	ldp	x23, x22, [sp, #288]
	cmp	x22, x23
	fmov	d4, #5.00000000
	fcsel	d4, d4, d11, eq
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v14.16b, v11.16b
	fmov	d10, #10.00000000
	cmp	x22, x23
	b.eq	L53558
	mov	x0, x19
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d10, d2, d0
	fmov	d14, xzr
L53558:
	mov	x0, x19
	mov	x22, x19
	ldr	x19, [sp, #248]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x24, [sp, #240]
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x25, x22
	mov	x0, x22
	ldr	x1, [sp, #128]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #232]
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #200]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x22, x20
	mov	x0, x20
	ldr	x1, [sp, #192]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L53940
L53670:
	ldr	x26, [sp, #184]
	mov	x0, x26
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	str	x19, [sp, #144]
	ldr	x19, [sp, #224]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x20
	mov	v0.16b, v15.16b
	bl	sub_4fa4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x22
	mov	x22, x28
	mov	x28, x0
	mov	x0, x21
	ldr	x1, [sp, #256]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x28, x22
	mov	x22, x24
	mov	x24, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	ldr	x26, [sp, #248]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #240]
	fmov	d0, #20.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #104]
	ldr	x2, [sp, #40]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldp	x9, x8, [sp, #288]
	cmp	x8, x9
	fmov	d0, xzr
	fcsel	d0, d11, d0, eq
	ldp	d2, d1, [sp, #16]
	fcsel	d14, d1, d2, eq
	ldr	x8, [sp, #56]
	csel	x8, x19, x8, eq
	str	x8, [sp, #296]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #200]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x19, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x21, [sp, #80]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fcsel	d0, d9, d0, eq
	fadd	d10, d8, d0
	mov	x0, x20
	bl	imp_objc_release
	ldr	d0, [x28, x25]
	fadd	d2, d0, d9
	mov	x26, x25
	ldr	x0, [sp, #144]
	mov	x25, x0
	ldr	x20, [sp, #280]
	mov	x1, x20
	fmov	d0, #8.00000000
	mov	v1.16b, v13.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	d0, [x28, x26]
	fmov	d1, #-6.00000000
	fadd	d2, d0, d1
	mov	x0, x22
	mov	x1, x20
	fmov	d0, #3.00000000
	ldr	d1, [sp, #32]
	fmov	d3, #30.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #72]
	fmov	d0, #11.00000000
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, eq
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L53940:
	ldr	d0, [x28, x26]
	fadd	d0, d0, d13
	fadd	d12, d12, d0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x27, x27, #1
	ldp	x8, x24, [sp, #272]
	cmp	x27, x8
	b.lo	L53420
	add	x2, sp, #304
	add	x3, sp, #384
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #272]
	cbnz	x0, L53338
	fmov	d0, #-6.00000000
	fadd	d9, d12, d0
	b	L5399c
L53998:
	fmov	d9, #-6.00000000
L5399c:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	fmov	d0, xzr
	fmaxnm	d0, d9, d0
	adrp	x8, #3997696
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	x0, x28
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3641344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L53a10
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
L53a10:
	bl	imp___stack_chk_fail

// @function 53a14 CLDTileChoice -didMoveToWindow v16@0:8
CLDTileChoice_didMoveToWindow_53a14:
	sub	sp, sp, #128
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #4022272
	ldr	x8, [x8, #1304]
	stp	x0, x8, [sp]
	adrp	x8, #3997696
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3997696
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L53b90
	adrp	x8, #4022272
	ldrsw	x22, [x8, #2272]
	ldr	x24, [x19, x22]
	tbnz	x24, #63, L53b90
	adrp	x8, #4022272
	ldrsw	x23, [x8, #2280]
	ldr	x0, [x19, x23]
	adrp	x8, #3993600
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x24, x21
	b.ge	L53b98
	adrp	x8, #3997696
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	ldr	x2, [x19, x22]
	adrp	x8, #3993600
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3997696
	ldr	x1, [x8, #168]  // sel contentSize
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	adrp	x8, #3993600
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d12, d2
	fmov	d12, xzr
	fmaxnm	d13, d0, d12
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-0.50000000
	fmul	d0, d2, d0
	fadd	d0, d8, d0
	fmaxnm	d0, d0, d12
	fcmp	d13, d0
	fcsel	d0, d13, d0, mi
	adrp	x8, #3997696
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	fmov	d1, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L53b98
L53b90:
	mov	x0, x20
	bl	imp_objc_release
L53b98:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #128
	ret

// @function 53bbc CLDTileChoice -tapped: v24@0:8@16
CLDTileChoice_tapped__53bbc:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3993600
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3997696
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4018176
	ldr	x0, [x8, #2720]
	adrp	x8, #3993600
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3993600
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4022272
	ldrsw	x8, [x8, #2272]
	str	x20, [x19, x8]
	adrp	x8, #4018176
	ldr	x0, [x8, #2744]
	adrp	x8, #3641344
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2150400
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	adrp	x9, #3641344
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #3993600
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2150400
	ldr	d2, [x8, #1568]
	nop
	ldr	d0, [x8, #1880]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	v3.16b, v0.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldr	x21, [x8, #1504]  // sel onPick
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L53cfc
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x0, #16]
	mov	x1, x20
	blr	x8
	mov	x0, x19
	bl	imp_objc_release
L53cfc:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 53d5c CLDTileChoice -.cxx_destruct v16@0:8
CLDTileChoice__cxx_destruct_53d5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4022272
	ldrsw	x8, [x8, #2288]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4022272
	ldrsw	x8, [x8, #2280]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
