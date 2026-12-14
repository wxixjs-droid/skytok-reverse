// @function 1419ec CLDBadgeListView -initWithDefs:frame: @56@0:8@16{CGRect={CGPoint=dd}{CGSize=dd}}24
CLDBadgeListView_initWithDefs_frame__1419ec:
	sub	sp, sp, #416
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2666496
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3047424
	ldr	x8, [x8, #1512]
	stp	x19, x8, [sp, #168]
	adrp	x8, #3018752
	ldr	x19, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #168
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L142744
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3528]
	add	x0, x20, x8
	mov	x1, x21
	bl	imp_objc_storeStrong
	adrp	x8, #3043328
	ldr	x0, [x8, #2640]
	adrp	x8, #3018752
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3018752
	ldr	x21, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x20
	mov	x1, x21
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x23, #3043328
	ldr	x0, [x23, #2744]
	bl	imp_objc_alloc
	str	x22, [sp, #152]
	mov	x22, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x22, [x8, #3532]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3043328
	ldr	x0, [x8, #2696]
	adrp	x8, #3022848
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1175552
	ldr	d1, [x8, #1656]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x22]
	adrp	x8, #3018752
	ldr	x24, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x24
	str	x24, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x20, x22]
	adrp	x8, #3043328
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #3026944
	ldr	x3, [x8, #448]  // sel close
	str	x3, [sp, #120]
	adrp	x8, #3022848
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x20, x22]
	adrp	x8, #3018752
	ldr	x22, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x1, x22
	str	x22, [sp, #112]
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2744]
	adrp	x8, #3018752
	ldr	x19, [x8, #3184]  // sel new
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x9, [x8, #3536]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x23, x9
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3018752
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, x23]
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, x23]
	adrp	x8, #3018752
	ldr	x25, [x8, #2984]  // sel layer
	mov	x1, x25
	str	x25, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #96]
	fmov	d0, #28.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2666496
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	str	x24, [sp, #88]
	ldr	x0, [x20, x23]
	str	x23, [sp, #104]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	str	x1, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x20, x23]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x24, #3043328
	ldr	x0, [x24, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x0, #2777088  // str "\u0417\u043d\u0430\u0447\u043a\u0438"
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2666496
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #3018752
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d8, #24.00000000
	mov	x0, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x28, [x8, #3056]  // sel setFont:
	mov	x0, x22
	str	x22, [sp, #144]
	mov	x1, x28
	str	x28, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3018752
	ldr	x1, [x8, #3064]  // sel textPrimary
	str	x1, [sp, #136]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3018752
	ldr	x21, [x8, #3072]  // sel setTextColor:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3043328
	ldr	x0, [x8, #3040]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x23, [x8, #3540]
	str	x23, [sp, #48]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x23]
	adrp	x8, #3022848
	ldr	x1, [x8, #1144]  // sel setAxis:
	str	x1, [sp, #64]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x27, [x8, #3544]
	ldr	x8, [x20, x27]
	str	x0, [x20, x27]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2666496
	ldr	x8, [x8, #520]
	ldr	d10, [x8]
	adrp	x8, #3018752
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	str	x1, [sp, #32]
	fmov	d9, #14.00000000
	mov	x22, x26
	mov	x0, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x27]
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3018752
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x26
	str	x26, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x27]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, x27]
	adrp	x8, #3018752
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3043328
	ldr	x0, [x8, #2848]
	mov	x19, x8
	adrp	x8, #3022848
	ldr	x21, [x8, #48]  // sel buttonWithType:
	mov	x1, x21
	str	x21, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3047424
	ldrsw	x28, [x8, #3548]
	ldr	x8, [x20, x28]
	str	x0, [x20, x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2848]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3047424
	ldrsw	x24, [x8, #3552]
	ldr	x8, [x20, x24]
	str	x0, [x20, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x21, [x20, x28]
	adrp	x19, #3043328
	ldr	x0, [x19, #2664]
	adrp	x8, #3018752
	ldr	x23, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #2809856  // str "chevron.left"
	add	x2, x2, #1920
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3022848
	ldr	x26, [x8, #1688]  // sel setImage:forState:
	mov	x0, x21
	mov	x1, x26
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x21, [x20, x24]
	ldr	x0, [x19, #2664]
	adrp	x2, #2785280  // str "chevron.right"
	add	x2, x2, #1536
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, x24]
	adrp	x8, #3018752
	ldr	x22, [x8, #3104]  // sel setTintColor:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, x28]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #2789376  // str "\u041d\u0430\u0437\u0430\u0434"
	add	x0, x0, #2848
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, x28]
	adrp	x8, #3014656
	ldr	x22, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #2838528  // str "\u0414\u0430\u043b\u044c\u0448\u0435"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, x24]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, x28]
	adrp	x8, #3031040
	ldr	x3, [x8, #2384]  // sel prevPage
	adrp	x8, #3018752
	ldr	x25, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x1, x25
	mov	x2, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x20, x24]
	adrp	x8, #3031040
	ldr	x3, [x8, #2392]  // sel nextPage
	mov	x1, x25
	mov	x2, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #3039232
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x21, x0
	ldr	x8, [x20, x28]
	stur	x8, [x29, #-152]
	ldr	x8, [x20, x27]
	stur	x8, [x29, #-144]
	ldr	x8, [x20, x24]
	stur	x8, [x29, #-136]
	adrp	x8, #3039232
	ldr	x0, [x8, #2592]
	adrp	x8, #3014656
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #136]
	sub	x2, x29, #152
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	str	x1, [sp, #24]
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3022848
	ldr	x1, [x8, #2184]  // sel setDistribution:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x26, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3014656
	ldr	x28, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4631389266797133824
	fmov	d0, x8
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3018752
	ldr	x23, [x8, #1184]  // sel setActive:
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3014656
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #152]
	bl	imp_objc_msgSend
	cmp	x0, #6
	cset	w2, lo
	adrp	x8, #3014656
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x22
	str	x22, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #3039232
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2768896  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #15.00000000
	ldr	x24, [sp, #128]
	mov	x0, x24
	ldr	x1, [sp, #32]
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3014656
	ldr	x21, [x8, #3096]  // sel accentBright
	mov	x27, x24
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #56]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	str	xzr, [sp, #160]
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #1800]  // sel getWhite:alpha:
	add	x2, sp, #160
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	d0, [sp, #160]
	adrp	x8, #3014656
	add	x8, x8, #4008
	adrp	x9, #3018752
	add	x9, x9, #104
	adrp	x10, #3039232
	ldr	x0, [x10, #2696]
	adrp	x10, #1171456
	ldr	d1, [x10, #1624]
	fcmp	d0, d1
	csel	x8, x8, x9, gt
	ldr	x1, [x8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldr	x24, [sp, #72]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #22.00000000
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x1, x2, [sp, #80]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x8, #4631952216750555136
	fmov	d0, x8
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	mov	x2, x20
	ldr	x3, [sp, #120]
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #3039232
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x21, x0
	ldp	x1, x8, [sp, #136]
	stur	x8, [x29, #-184]
	ldr	x8, [sp, #48]
	ldr	x8, [x20, x8]
	stp	x8, x22, [x29, #-176]
	stur	x19, [x29, #-160]
	adrp	x8, #3039232
	ldr	x0, [x8, #2592]
	sub	x2, x29, #184
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #64]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x1, [x8, #1152]  // sel setSpacing:
	mov	x0, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldp	x27, x1, [sp, #104]
	ldr	x0, [x20, x27]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3039232
	ldr	x8, [x8, #2712]
	str	x8, [sp, #88]
	adrp	x8, #3014656
	ldr	x21, [x8, #3328]  // sel topAnchor
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #120]
	ldr	x0, [x20, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]
	adrp	x8, #3014656
	ldr	x26, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	mov	x0, x23
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #184]
	adrp	x8, #3014656
	ldr	x21, [x8, #3344]  // sel leadingAnchor
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #80]
	ldr	x0, [x20, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #72]
	mov	x0, x23
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #192]
	adrp	x8, #3014656
	ldr	x24, [x8, #3360]  // sel trailingAnchor
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, x27]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, #-24.00000000
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #200]
	adrp	x8, #3014656
	ldr	x21, [x8, #3352]  // sel bottomAnchor
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x20, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #-20.00000000
	mov	x0, x28
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #208]
	adrp	x8, #3039232
	ldr	x0, [x8, #2592]
	add	x2, sp, #184
	ldr	x1, [sp, #136]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #88]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	adrp	x8, #3031040
	ldr	x1, [x8, #2400]  // sel fillPage
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x22, [sp, #152]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
L142744:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2662400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L142790
	mov	x0, x20
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	add	sp, sp, #416
	ret
L142790:
	bl	imp___stack_chk_fail

// @function 142794 CLDBadgeListView -fillPage v16@0:8
CLDBadgeListView_fillPage_142794:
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
	sub	sp, sp, #736
	mov	x19, x0
	adrp	x8, #2662400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3039232
	ldr	x0, [x8, #2640]
	adrp	x8, #3014656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x0, x19, [sp, #400]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #448]
	adrp	x8, #3043328
	ldrsw	x8, [x8, #3540]
	str	x8, [sp, #312]
	ldr	x0, [x19, x8]
	adrp	x8, #3022848
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3014656
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #416
	add	x3, sp, #592
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1428b8
	mov	x23, x0
	ldr	x8, [sp, #432]
	ldr	x19, [x8]
	adrp	x20, #3018752
L14285c:
	mov	x25, #0
	ldr	x24, [x20, #1248]
L142864:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L14287c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L14287c:
	ldr	x8, [sp, #424]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L142864
	add	x2, sp, #416
	add	x3, sp, #592
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L14285c
L1428b8:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3043328
	ldrsw	x22, [x8, #3528]
	ldr	x24, [sp, #408]
	ldr	x0, [x24, x22]
	adrp	x8, #3014656
	ldr	x23, [x8, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x8, x0, #4
	mov	x9, #-3689348814741910324
	movk	x9, #52429
	umulh	x8, x8, x9
	lsr	x8, x8, #2
	cmp	x8, #1
	csinc	x20, x8, xzr, hi
	adrp	x8, #3043328
	ldrsw	x21, [x8, #3556]
	ldr	x8, [x24, x21]
	sub	x9, x20, #1
	cmp	x8, x9
	csel	x8, x8, x9, lo
	str	x8, [x24, x21]
	add	x19, x8, x8, lsl #2
	str	x22, [sp, #320]
	ldr	x0, [x24, x22]
	str	x23, [sp, #376]
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x21, [sp, #384]
	ldr	x8, [x24, x21]
	add	x8, x8, #1
	add	x9, x8, x8, lsl #2
	cmp	x0, x9
	csel	x9, x0, x9, lo
	cmp	x19, x9
	b.hs	L1432b4
	str	x20, [sp, #24]
	adrp	x8, #3014656
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #3184]
	str	x8, [sp, #392]
	adrp	x8, #3014656
	ldr	x8, [x8, #3592]  // sel image
	stp	x8, x9, [sp, #248]
	adrp	x8, #3018752
	ldr	x8, [x8, #256]  // sel tag
	str	x8, [sp, #112]
	adrp	x8, #3018752
	ldr	x9, [x8, #2672]  // sel c1
	nop
	ldr	x8, [x8, #2680]
	stp	x8, x9, [sp, #80]
	adrp	x8, #3026944
	ldr	x9, [x8, #1800]  // sel c2
	adrp	x8, #3018752
	ldr	x8, [x8, #3672]  // sel initWithSize:
	stp	x8, x9, [sp, #64]
	adrp	x8, #3018752
	ldr	x8, [x8, #744]  // sel imageWithActions:
	str	x8, [sp, #56]
	adrp	x8, #3026944
	ldr	x9, [x8, #2432]  // sel imageWithRenderingMode:
	adrp	x8, #3014656
	ldr	x8, [x8, #3088]  // sel initWithImage:
	stp	x8, x9, [sp, #232]
	adrp	x8, #3014656
	ldr	x9, [x8, #3016]  // sel setContentMode:
	nop
	ldr	x8, [x8, #3400]
	stp	x8, x9, [sp, #216]
	adrp	x8, #3014656
	ldr	x9, [x8, #3376]  // sel constraintEqualToConstant:
	adrp	x8, #3018752
	ldr	x8, [x8, #1184]  // sel setActive:
	stp	x8, x9, [sp, #296]
	adrp	x8, #3014656
	ldr	x8, [x8, #3368]  // sel heightAnchor
	str	x8, [sp, #288]
	adrp	x8, #3018752
	ldr	x8, [x8, #2504]  // sel title
	str	x8, [sp, #208]
	adrp	x8, #3014656
	ldr	x8, [x8, #3192]  // sel setText:
	str	x8, [sp, #264]
	adrp	x8, #2662400
	ldr	x8, [x8, #496]
	ldr	d8, [x8]
	adrp	x8, #3014656
	ldr	x9, [x8, #3232]  // sel bodyFontOfSize:weight:
	nop
	ldr	x8, [x8, #3056]
	stp	x8, x9, [sp, #360]
	adrp	x8, #3014656
	ldr	x8, [x8, #3064]  // sel textPrimary
	str	x8, [sp, #280]
	adrp	x8, #3014656
	ldr	x8, [x8, #3072]  // sel setTextColor:
	str	x8, [sp, #352]
	adrp	x8, #3018752
	adrp	x9, #3014656
	adrp	x10, #2662400
	ldr	x10, [x10, #528]
	ldr	d9, [x10]
	adrp	x10, #3014656
	adrp	x12, #3014656
	adrp	x11, #3014656
	adrp	x13, #1171456
	ldr	d10, [x13, #1912]
	nop
	ldr	d0, [x13, #1776]
	str	d0, [sp, #48]
	adrp	x13, #3018752
	ldr	x14, [x8, #2664]
	ldr	x8, [x9, #2944]
	stp	x8, x14, [sp, #192]
	ldr	x9, [x10, #3240]
	ldr	x8, [x12, #3312]
	stp	x8, x9, [sp, #176]
	add	x19, x19, #1
	fmov	d12, #13.00000000
	fmov	d13, #2.00000000
	fmov	d14, #14.00000000
	fmov	d15, #10.00000000
	ldr	x9, [x11, #2768]
	ldr	x8, [x13, #1136]
	stp	x8, x9, [sp, #160]
	adrp	x8, #3018752
	ldr	x9, [x8, #1144]  // sel setAxis:
	nop
	ldr	x8, [x8, #1152]
	stp	x8, x9, [sp, #144]
	adrp	x8, #3018752
	ldr	x9, [x8, #1160]  // sel setAlignment:
	adrp	x8, #3031040
	ldr	x8, [x8, #2408]  // sel setLayoutMargins:
	stp	x8, x9, [sp, #128]
	adrp	x8, #3022848
	ldr	x8, [x8, #2192]  // sel setLayoutMarginsRelativeArrangement:
	str	x8, [sp, #120]
	adrp	x8, #3022848
	ldr	x8, [x8, #2112]  // sel addArrangedSubview:
	str	x8, [sp, #272]
	adrp	x8, #3014656
	ldr	x9, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	x8, [x8, #2976]
	stp	x8, x9, [sp, #96]
	mov	x8, #4630826316843712512
	dup	v0.2d, x8
	str	q0, [sp, #32]
	ldr	x20, [sp, #320]
L142b20:
	sub	x2, x19, #1
	ldr	x8, [sp, #408]
	ldr	x0, [x8, x20]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x20, #3039232
	ldr	x0, [x20, #2648]
	bl	imp_objc_alloc
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x0, [x20, #2648]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x1, x25
	bl	sub_13e374
	mov	x0, x22
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L142ba4
	mov	x0, x22
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L142bc4
L142ba4:
	mov	x0, x24
	ldr	x1, [sp, #240]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L142d54
L142bc4:
	mov	x8, #4630826316843712512
	fmov	d11, x8
	mov	x0, x25
	mov	v0.16b, v11.16b
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x0, #0
	csel	x0, x24, x0, eq
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x20, #3039232
	ldr	x24, [x20, #2640]
	mov	x0, x25
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x23, [sp, #80]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x24, [x20, #2640]
	mov	x0, x25
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3039232
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	ldr	x1, [sp, #64]
	mov	v0.16b, v11.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2662400
	ldr	x8, [x8, #760]
	str	x8, [sp, #488]
	ldr	d0, [sp, #48]
	str	d0, [sp, #496]
	adr	x9, #12516
	nop
	adrp	x8, #2740224
	add	x8, x8, #816
	stp	x9, x8, [sp, #504]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x24, x0
	ldr	q0, [sp, #32]
	add	x8, sp, #289
	stur	q0, [x8, #255]
	str	x0, [sp, #520]
	str	x28, [sp, #528]
	str	x23, [sp, #536]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #488
	mov	x0, x26
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #240]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #528]
	bl	imp_objc_release
	ldr	x0, [sp, #520]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L142d54:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #232]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #224]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x8, #4630826316843712512
	fmov	d11, x8
	ldr	x22, [sp, #304]
	mov	x1, x22
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x23, [sp, #296]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	str	x24, [sp, #328]
	mov	x0, x24
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #3039232
	ldr	x0, [x24, #2656]
	ldr	x23, [sp, #392]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	ldr	x27, [sp, #264]
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x22, [sp, #400]
	mov	x0, x22
	ldr	x1, [sp, #368]
	fmov	d0, #16.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #360]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #352]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #2656]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x25
	ldr	x20, [sp, #200]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	stp	x25, x19, [sp, #336]
	cbz	x0, L142f48
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L142f54
L142f48:
	adrp	x0, #2838528  // str "\u041a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436 SkyTok."
	add	x0, x0, #2336
	bl	sub_38ac0
L142f54:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x23, [sp, #400]
	mov	x0, x23
	ldr	x1, [sp, #368]
	mov	v0.16b, v12.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #360]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #352]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #176]
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x25, #3039232
	ldr	x0, [x25, #3040]
	bl	imp_objc_alloc
	mov	x20, x0
	str	x21, [sp, #576]
	str	x22, [sp, #584]
	adrp	x26, #3035136
	ldr	x0, [x26, #2592]
	add	x2, sp, #576
	ldr	x24, [sp, #168]
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	ldr	x28, [sp, #160]
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #152]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x19, [sp, #144]
	mov	x1, x19
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	ldr	x0, [x25, #3040]
	bl	imp_objc_alloc
	mov	x20, x0
	ldr	x25, [sp, #328]
	str	x25, [sp, #560]
	str	x27, [sp, #568]
	ldr	x0, [x26, #2592]
	add	x2, sp, #560
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x19
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #136]
	mov	w2, #3
	bl	imp_objc_msgSend
	fmov	d1, xzr
	fmov	d3, xzr
	mov	x0, x24
	ldr	x1, [sp, #128]
	mov	v0.16b, v15.16b
	mov	v2.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #120]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x8, [sp, #312]
	ldr	x23, [sp, #408]
	ldr	x0, [x23, x8]
	ldr	x1, [sp, #272]
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x20, [sp, #320]
	ldr	x0, [x23, x20]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #384]
	ldr	x8, [x23, x8]
	add	x8, x8, x8, lsl #2
	add	x8, x8, #5
	cmp	x0, x8
	csel	x8, x0, x8, lo
	ldr	x19, [sp, #344]
	cmp	x19, x8
	b.hs	L143240
	adrp	x8, #3035136
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x0, [sp, #400]
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #104]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	ldr	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #304]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #296]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	ldr	x20, [sp, #320]
	bl	imp_objc_release
	ldr	x8, [sp, #408]
	ldr	x9, [sp, #312]
	ldr	x0, [x8, x9]
	ldr	x1, [sp, #272]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
L143240:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x21, [sp, #408]
	ldr	x0, [x21, x20]
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #384]
	ldr	x8, [x21, x8]
	add	x8, x8, #1
	add	x9, x8, x8, lsl #2
	cmp	x0, x9
	csel	x9, x0, x9, lo
	add	x10, x19, #1
	cmp	x19, x9
	mov	x19, x10
	b.lo	L142b20
	ldr	x20, [sp, #24]
	ldr	x19, [sp, #264]
	b	L1432bc
L1432b4:
	adrp	x9, #3010560
	ldr	x19, [x9, #3192]  // sel setText:
L1432bc:
	adrp	x9, #3035136
	ldr	x0, [x9, #2632]
	adrp	x9, #3014656
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x8, x20, [sp]
	adrp	x2, #2834432  // str "%lu / %lu"
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3544]
	ldr	x23, [sp, #408]
	ldr	x0, [x23, x8]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x22, [sp, #384]
	ldr	x8, [x23, x22]
	cmp	x8, #0
	cset	w2, ne
	adrp	x8, #3039232
	ldrsw	x19, [x8, #3548]
	ldr	x0, [x23, x19]
	adrp	x8, #3014656
	ldr	x21, [x8, #2744]  // sel setEnabled:
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x8, [x23, x22]
	add	x8, x8, #1
	cmp	x8, x20
	cset	w2, lo
	adrp	x8, #3039232
	ldrsw	x20, [x8, #3552]
	ldr	x0, [x23, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x23, x19]
	adrp	x8, #3014656
	ldr	x21, [x8, #1392]  // sel isEnabled
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #1167360
	ldr	d8, [x8, #1632]
	fmov	d9, #1.00000000
	fcsel	d0, d9, d8, ne
	ldr	x0, [x23, x19]
	adrp	x8, #3014656
	ldr	x22, [x8, #32]  // sel setAlpha:
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x23, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	fcsel	d0, d9, d8, ne
	ldr	x0, [x23, x20]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2658304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L143418
	add	sp, sp, #736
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
L143418:
	bl	imp___stack_chk_fail

// @function 14341c CLDBadgeListView -prevPage v16@0:8
CLDBadgeListView_prevPage_14341c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3556]
	ldr	x9, [x0, x8]
	cbz	x9, L143488
	mov	x19, x0
	sub	x9, x9, #1
	str	x9, [x0, x8]
	adrp	x8, #3035136
	ldr	x0, [x8, #2720]
	adrp	x8, #3010560
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #2400]  // sel fillPage
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L143488:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 143494 CLDBadgeListView -nextPage v16@0:8
CLDBadgeListView_nextPage_143494:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3556]
	ldr	x9, [x0, x8]
	add	x9, x9, #1
	str	x9, [x0, x8]
	adrp	x8, #3035136
	ldr	x0, [x8, #2720]
	adrp	x8, #3010560
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #2400]  // sel fillPage
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1434fc CLDBadgeListView -layoutSubviews v16@0:8
CLDBadgeListView_layoutSubviews_1434fc:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #1512]
	stp	x0, x8, [sp]
	adrp	x8, #3014656
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3010560
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4591419820104220672
	fmov	d0, x8
	fadd	d0, d2, d0
	adrp	x8, #1171456
	ldr	d1, [x8, #112]
	adrp	x8, #3039232
	ldrsw	x21, [x8, #3536]
	ldr	x0, [x19, x21]
	fminnm	d8, d0, d1
	adrp	x8, #2658304
	ldr	x8, [x8, #624]
	ldr	d1, [x8, #8]
	adrp	x8, #3014656
	ldr	x1, [x8, #1200]  // sel systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:
	mov	w8, #1148846080
	fmov	s2, w8
	mov	w8, #1112014848
	fmov	s3, w8
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4588042120383692800
	fmov	d0, x8
	fadd	d0, d3, d0
	fcmp	d9, d0
	fcsel	d3, d9, d0, mi
	ldr	x0, [x19, x21]
	adrp	x8, #3018752
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	ldr	x0, [x19, x21]
	adrp	x8, #3014656
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	ret

// @function 14362c CLDBadgeListView -present v16@0:8
CLDBadgeListView_present_14362c:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3532]
	ldr	x0, [x0, x8]
	adrp	x8, #3014656
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3039232
	ldrsw	x21, [x8, #3536]
	ldr	x0, [x19, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1167360
	ldr	d0, [x8, #1672]
	sub	x8, x29, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, x21]
	ldp	q0, q1, [x29, #-96]
	stp	q0, q1, [sp, #80]
	ldur	q0, [x29, #-64]
	str	q0, [sp, #112]
	adrp	x8, #3010560
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #80
	bl	imp_objc_msgSend
	adrp	x20, #3035136
	ldr	x0, [x20, #2744]
	adrp	x21, #2658304
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	adrp	x8, #1167360
	ldr	d8, [x8, #1600]
	adr	x8, #156
	nop
	adrp	x22, #2658304
	add	x22, x22, #2368
	str	d8, [sp, #48]
	stp	x8, x22, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #3014656
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #1167360
	ldr	d0, [x8, #3144]
	add	x2, sp, #40
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	str	x21, [sp]
	adr	x8, #196
	nop
	str	d8, [sp, #8]
	stp	x8, x22, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #3010560
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1167360
	ldr	d0, [x8, #2296]
	nop
	ldr	d2, [x8, #3016]
	nop
	ldr	d3, [x8, #1880]
	fmov	d1, xzr
	mov	x3, sp
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #240
	ret

// @function 143824 CLDBadgeListView -close v16@0:8
CLDBadgeListView_close_143824:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3035136
	ldr	x8, [x8, #2744]
	adrp	x9, #2658304
	ldr	x9, [x9, #768]
	stp	x0, x9, [sp, #32]
	adrp	x10, #1167360
	ldr	d0, [x10, #1600]
	str	d0, [sp, #48]
	adr	x10, #96
	nop
	adrp	x11, #2658304
	add	x11, x11, #2368
	stp	x10, x11, [sp, #56]
	str	x0, [sp, #72]
	str	x9, [sp]
	adr	x9, #236
	nop
	adrp	x10, #2658304
	add	x10, x10, #3584
	str	d0, [sp, #8]
	stp	x9, x10, [sp, #16]
	adrp	x9, #3014656
	ldr	x1, [x9, #1256]  // sel animateWithDuration:animations:completion:
	adrp	x9, #1167360
	ldr	d0, [x9, #1840]
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

// @function 143968 CLDBadgeListView -accessibilityPerformEscape B16@0:8
CLDBadgeListView_accessibilityPerformEscape_143968:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3018752
	ldr	x1, [x8, #448]  // sel close
	bl	imp_objc_msgSend
	mov	w0, #1
	ldp	x29, x30, [sp], #16
	ret

// @function 143988 CLDBadgeListView -.cxx_destruct v16@0:8
CLDBadgeListView__cxx_destruct_143988:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3552]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3548]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3544]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3540]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3536]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3532]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3039232
	ldrsw	x8, [x8, #3528]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
