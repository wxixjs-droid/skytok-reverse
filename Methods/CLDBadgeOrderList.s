// @function 68b1c CLDBadgeOrderList -initWithDefs: @24@0:8@16
CLDBadgeOrderList_initWithDefs__68b1c:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x0
	adrp	x8, #3555328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3936256
	ldr	x8, [x8, #1392]
	stp	x20, x8, [sp, #96]
	adrp	x8, #3907584
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3555328
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #96
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L68d40
	adrp	x8, #3911680
	ldr	x1, [x8, #680]  // sel mutableCopy
	str	x19, [sp, #16]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3936256
	ldrsw	x21, [x8, #2492]
	ldr	x8, [x20, x21]
	str	x0, [x20, x21]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x0, [x8, #2784]
	adrp	x8, #3907584
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3936256
	ldrsw	x19, [x8, #2496]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	str	x21, [sp, #8]
	ldr	x0, [x20, x21]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #112
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L68ce0
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
L68c38:
	mov	x22, #0
	adrp	x8, #3915776
	ldr	x24, [x8, #2800]  // sel lineFor:
	adrp	x8, #3907584
	ldr	x25, [x8, #3032]  // sel addSubview:
	nop
	ldr	x26, [x8, #3936]
L68c54:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L68c6c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L68c6c:
	ldr	x8, [sp, #40]
	ldr	x2, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L68c54
	add	x2, sp, #32
	add	x3, sp, #112
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L68c38
L68ce0:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	ldr	x0, [x20, x8]
	adrp	x8, #3907584
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	mov	x8, #4632515166703976448
	fmov	d1, x8
	fmul	d3, d0, d1
	adrp	x8, #3915776
	ldr	x1, [x8, #1168]  // sel setBounds:
	mov	x8, #4644337115725824000
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3915776
	ldr	x1, [x8, #2808]  // sel refreshArrows
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x19, [sp, #16]
L68d40:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3555328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L68d84
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L68d84:
	bl	imp___stack_chk_fail

// @function 68d88 CLDBadgeOrderList -arrow:up: @28@0:8@16B24
CLDBadgeOrderList_arrow_up__68d88:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x3
	mov	x19, x0
	adrp	x8, #3932160
	ldr	x20, [x8, #2848]
	adrp	x8, #3911680
	ldr	x22, [x8, #48]  // sel buttonWithType:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	w25, #1
	mov	x0, x20
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3932160
	ldr	x22, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #3911680
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #15.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3911680
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x0, [x8, #2640]
	adrp	x8, #3907584
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	w21, #0
	cinc	x2, x25, eq
	adrp	x8, #3907584
	ldr	x1, [x8, #4000]  // sel setTag:
	adrp	x8, #3674112  // str "\u041d\u0438\u0436\u0435"
	add	x8, x8, #3168
	adrp	x9, #3674112  // str "\u0412\u044b\u0448\u0435"
	add	x9, x9, #3136
	csel	x21, x9, x8, ne
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3915776
	ldr	x3, [x8, #2816]  // sel moveTapped:
	adrp	x8, #3911680
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 68f5c CLDBadgeOrderList -lineFor: @24@0:8@16
CLDBadgeOrderList_lineFor__68f5c:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	str	x0, [sp, #16]
	adrp	x8, #3555328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3932160
	ldr	x0, [x8, #2640]
	adrp	x8, #3907584
	ldr	x28, [x8, #2720]  // sel shared
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3932160
	ldr	x0, [x8, #2744]
	adrp	x8, #3907584
	ldr	x26, [x8, #3184]  // sel new
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3932160
	ldr	x0, [x8, #3288]
	bl	imp_objc_alloc
	adrp	x8, #3907584
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	fmov	d2, #28.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x24, x0
	stur	x19, [x29, #-104]
	adrp	x8, #3928064
	ldr	x0, [x8, #2592]
	adrp	x8, #3903488
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #8]
	sub	x2, x29, #104
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #3464]  // sel applyBadges:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3907584
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3903488
	ldr	x27, [x8, #4000]  // sel setTag:
	mov	x0, x24
	mov	x1, x27
	mov	w2, #10
	bl	imp_objc_msgSend
	adrp	x8, #3928064
	ldr	x0, [x8, #2656]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3907584
	ldr	x25, [x8, #2504]  // sel title
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3903488
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #3903488
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3903488
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3903488
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3903488
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3903488
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #3903488
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3903488
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	adrp	x8, #2060288
	ldr	d0, [x8, #1568]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	mov	w2, #11
	bl	imp_objc_msgSend
	adrp	x8, #3928064
	ldr	x0, [x8, #3232]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #3928064
	ldr	x0, [x8, #2928]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #2464]  // sel bid
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #2712]  // sel isBadgeHidden:
	mov	x0, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #3907584
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3903488
	ldr	x1, [x8, #3096]  // sel accentBright
	str	x22, [sp, #32]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x0, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	str	x19, [sp, #40]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3903488
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x27
	mov	w2, #14
	bl	imp_objc_msgSend
	adrp	x8, #3911680
	ldr	x3, [x8, #2824]  // sel switched:
	adrp	x8, #3907584
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x26
	ldr	x19, [sp, #16]
	mov	x2, x19
	mov	w4, #4096
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	str	x24, [sp, #24]
	stp	x24, x23, [sp, #112]
	adrp	x8, #3911680
	ldr	x21, [x8, #2832]  // sel arrow:up:
	adrp	x2, #3670016  // str "chevron.up"
	add	x2, x2, #3104
	mov	x0, x19
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #128]
	adrp	x2, #3670016  // str "chevron.down"
	add	x2, x2, #1600
	mov	x0, x19
	mov	x1, x21
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x0, x26, [sp, #136]
	adrp	x8, #3928064
	ldr	x0, [x8, #2592]
	add	x2, sp, #112
	ldr	x1, [sp, #8]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3903488
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #152
	mov	x0, x24
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L69400
	mov	x27, x0
	ldr	x8, [sp, #64]
	ldr	x21, [x8]
	adrp	x19, #3903488
L693a0:
	mov	x22, #0
	ldr	x28, [x19, #3032]
L693a8:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L693c0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L693c0:
	ldr	x8, [sp, #56]
	ldr	x2, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x22, x27
	b.lo	L693a8
	add	x2, sp, #48
	add	x3, sp, #152
	mov	x0, x24
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L693a0
L69400:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3551232
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L6946c
	mov	x0, x20
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	b	imp_objc_autoreleaseReturnValue
L6946c:
	bl	imp___stack_chk_fail

// @function 69470 CLDBadgeOrderList -layoutLine:width: v32@0:8@16d24
CLDBadgeOrderList_layoutLine_width__69470:
	stp	d13, d12, [sp, #-128]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v0.16b
	mov	x23, x2
	adrp	x8, #3907584
	ldr	x25, [x8, #152]  // sel viewWithTag:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x23
	mov	x1, x25
	mov	w2, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x25
	mov	w2, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x25
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x25
	mov	w2, #14
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3911680
	ldr	x1, [x8, #2840]  // sel widthForHeight:
	fmov	d10, #28.00000000
	mov	x0, x19
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x8, #4634204016564240384
	fmov	d1, x8
	fmin	d0, d0, d1
	fmaxnm	d2, d0, d10
	adrp	x8, #3903488
	ldr	x24, [x8, #3120]  // sel setFrame:
	fmov	d9, #14.00000000
	fmov	d1, #12.00000000
	mov	x0, x19
	mov	x1, x24
	mov	v0.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3907584
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	adrp	x8, #3551232
	ldr	x8, [x8, #176]
	ldp	d0, d1, [x8]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v2.16b, v0.16b
	mov	v3.16b, v1.16b
	fmov	d0, #-14.00000000
	fadd	d0, d8, d0
	fsub	d0, d0, d2
	mov	x8, #4632515166703976448
	fmov	d8, x8
	fsub	d1, d8, d1
	fmov	d4, #0.50000000
	fmul	d1, d1, d4
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3907584
	ldr	x25, [x8, #160]  // sel frame
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fmov	d1, #-8.00000000
	fadd	d0, d0, d1
	mov	x8, #-4592545720011063296
	fmov	d13, x8
	fadd	d0, d0, d13
	mov	x8, #4630826316843712512
	fmov	d10, x8
	mov	x8, #4631389266797133824
	fmov	d11, x8
	fmov	d12, #4.00000000
	mov	x0, x22
	mov	x1, x24
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fadd	d0, d0, d13
	mov	x0, x21
	mov	x1, x24
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fadd	d9, d0, d9
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fmov	d1, #-4.00000000
	fadd	d0, d0, d1
	fsub	d0, d0, d9
	fmaxnm	d2, d0, d10
	fmov	d1, xzr
	mov	x0, x20
	mov	x1, x24
	mov	v0.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #128
	b	imp_objc_release

// @function 696f8 CLDBadgeOrderList -layoutSubviews v16@0:8
CLDBadgeOrderList_layoutSubviews_696f8:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3932160
	ldr	x8, [x8, #1392]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #3907584
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3903488
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2496]
	ldr	x0, [x19, x8]
	adrp	x8, #3551232
	ldr	x8, [x8, #760]
	str	x8, [sp]
	adrp	x8, #2060288
	ldr	d0, [x8, #1776]
	str	d0, [sp, #8]
	adr	x8, #60
	nop
	adrp	x9, #3616768
	add	x9, x9, #2848
	stp	x8, x9, [sp, #16]
	str	d2, [sp, #40]
	str	x19, [sp, #32]
	adrp	x8, #3911680
	ldr	x1, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 69830 CLDBadgeOrderList -refreshArrows v16@0:8
CLDBadgeOrderList_refreshArrows_69830:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2496]
	ldr	x8, [x0, x8]
	adrp	x9, #3551232
	ldr	x9, [x9, #760]
	str	x9, [sp, #8]
	adrp	x9, #2060288
	ldr	d0, [x9, #1776]
	adr	x9, #60
	nop
	adrp	x10, #3616768
	add	x10, x10, #2880
	str	d0, [sp, #16]
	stp	x9, x10, [sp, #24]
	str	x0, [sp, #40]
	adrp	x9, #3911680
	ldr	x1, [x9, #2120]  // sel enumerateObjectsUsingBlock:
	add	x2, sp, #8
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 699e8 CLDBadgeOrderList -order @16@0:8
CLDBadgeOrderList_order_699e8:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x0
	adrp	x8, #3551232
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3928064
	ldr	x0, [x8, #2784]
	adrp	x8, #3903488
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2492]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3903488
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L69b14
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x28, #3903488
L69a8c:
	mov	x27, #0
	adrp	x8, #3907584
	ldr	x23, [x8, #2464]  // sel bid
	ldr	x24, [x28, #3936]
L69a9c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L69ab4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L69ab4:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L69a9c
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L69a8c
L69b14:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3551232
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L69b58
	mov	x0, x19
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L69b58:
	bl	imp___stack_chk_fail

// @function 69b5c CLDBadgeOrderList -moveTapped: v24@0:8@16
CLDBadgeOrderList_moveTapped__69b5c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3932160
	ldrsw	x23, [x8, #2496]
	ldr	x21, [x20, x23]
	adrp	x8, #3907584
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x21, x8
	b.eq	L69d64
	adrp	x8, #3907584
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x8, #-1
	cneg	x8, x8, ne
	add	x22, x8, x21
	ldr	x0, [x20, x23]
	adrp	x8, #3903488
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hs	L69d64
	ldr	x0, [x20, x23]
	adrp	x8, #3911680
	ldr	x23, [x8, #2736]  // sel exchangeObjectAtIndex:withObjectAtIndex:
	mov	x1, x23
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2492]
	ldr	x0, [x20, x8]
	mov	x1, x23
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	adrp	x8, #3928064
	ldr	x0, [x8, #2720]
	adrp	x8, #3903488
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3903488
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3928064
	ldr	x0, [x8, #2744]
	adrp	x8, #3551232
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2060288
	ldr	d0, [x8, #1600]
	adr	x8, #248
	nop
	adrp	x9, #3551232
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #3903488
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2060288
	ldr	d0, [x8, #1880]
	nop
	ldr	d2, [x8, #1992]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	adrp	x8, #3911680
	ldr	x1, [x8, #2808]  // sel refreshArrows
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3911680
	ldr	x21, [x8, #2856]  // sel onChange
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L69d64
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #2864]  // sel order
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L69d64:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 69d94 CLDBadgeOrderList -switched: v24@0:8@16
CLDBadgeOrderList_switched__69d94:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2496]
	ldr	x21, [x20, x8]
	adrp	x8, #3907584
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x21, x8
	b.eq	L69f24
	adrp	x8, #3928064
	ldr	x0, [x8, #2928]
	adrp	x8, #3903488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2492]
	ldr	x0, [x20, x8]
	adrp	x8, #3903488
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w3, w0, #0x1
	adrp	x8, #3911680
	ldr	x1, [x8, #2744]  // sel setBadge:hidden:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3911680
	ldr	x21, [x8, #2856]  // sel onChange
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L69f24
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3911680
	ldr	x1, [x8, #2864]  // sel order
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L69f24:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 69f58 CLDBadgeOrderList -.cxx_destruct v16@0:8
CLDBadgeOrderList__cxx_destruct_69f58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2500]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2496]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3932160
	ldrsw	x8, [x8, #2492]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
