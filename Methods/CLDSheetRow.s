// @function 583b4 CLDSheetRow -initWithTitle:lead:trailing: @40@0:8@16@24@32
CLDSheetRow_initWithTitle_lead_trailing__583b4:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x4
	mov	x20, x3
	mov	x21, x0
	adrp	x8, #3620864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4001792
	ldr	x8, [x8, #1328]
	stp	x21, x8, [sp, #200]
	adrp	x8, #3973120
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3620864
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #200
	bl	imp_objc_msgSendSuper2
	mov	x22, x0
	cbz	x0, L58c10
	str	x20, [sp, #192]
	adrp	x8, #3997696
	ldr	x0, [x8, #2640]
	adrp	x8, #3973120
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3997696
	ldr	x0, [x8, #2744]
	adrp	x8, #3973120
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldrsw	x26, [x8, #2360]
	ldr	x8, [x22, x26]
	str	x0, [x22, x26]
	mov	x0, x8
	bl	imp_objc_release
	bl	sub_58c6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3973120
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3620864
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	ldr	x0, [x22, x26]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3973120
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, x26]
	adrp	x8, #3977216
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	str	x1, [sp, #160]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	ldr	x21, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x22, x26]
	adrp	x8, #3973120
	ldr	x20, [x8, #3032]  // sel addSubview:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldrsw	x27, [x8, #2364]
	ldr	x8, [x22, x27]
	str	x0, [x22, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, x27]
	adrp	x8, #3973120
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3620864
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #3973120
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x22, x27]
	adrp	x8, #3973120
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3973120
	ldr	x1, [x8, #3064]  // sel textPrimary
	str	x23, [sp, #168]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x22, x27]
	adrp	x8, #3973120
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x22, x27]
	adrp	x8, #3973120
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2368]
	add	x0, x22, x8
	mov	x1, x19
	bl	imp_objc_storeStrong
	adrp	x8, #3997696
	ldr	x0, [x8, #2784]
	adrp	x8, #3973120
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3973120
	ldr	x19, [x8, #3936]  // sel addObject:
	cbz	x25, L586ac
	mov	x0, x23
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
L586ac:
	stp	x25, x28, [sp, #176]
	ldr	x2, [x22, x27]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x2, [sp, #192]
	cbz	x2, L586d4
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
L586d4:
	adrp	x8, #3997696
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	adrp	x8, #3977216
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #1160]  // sel setAlignment:
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #3977216
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d8, #12.00000000
	mov	x0, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #160]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x0, [x22, x27]
	adrp	x8, #3981312
	ldr	x1, [x8, #1808]  // sel setContentHuggingPriority:forAxis:
	mov	w8, #1132068864
	fmov	s0, w8
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldr	x8, [x8, #2712]
	str	x8, [sp, #104]
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	ldr	x19, [x8, #3344]  // sel leadingAnchor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #160]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #152]
	adrp	x8, #3973120
	ldr	x21, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	stur	x0, [x29, #-184]
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	ldr	x27, [x8, #3360]  // sel trailingAnchor
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #128]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #120]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	stur	x0, [x29, #-176]
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	str	x23, [sp, #144]
	ldr	x23, [x8, #3328]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #96]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #88]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	stur	x0, [x29, #-168]
	ldr	x0, [x22, x26]
	adrp	x8, #3973120
	ldr	x20, [x8, #3352]  // sel bottomAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #72]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #64]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	stur	x0, [x29, #-160]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #48]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #40]
	adrp	x8, #3973120
	ldr	x26, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #16.00000000
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	stur	x0, [x29, #-152]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #24]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #16]
	fmov	d0, #-14.00000000
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	stur	x0, [x29, #-144]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x26
	mov	x2, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-136]
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #-12.00000000
	mov	x0, x24
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-128]
	adrp	x8, #3973120
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3981312
	ldr	x1, [x8, #1816]  // sel constraintGreaterThanOrEqualToConstant:
	mov	x8, #4632515166703976448
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-120]
	adrp	x8, #3997696
	ldr	x0, [x8, #2592]
	adrp	x8, #3973120
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #184
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3973120
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #104]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	ldr	x20, [sp, #192]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	adrp	x8, #3981312
	ldr	x1, [x8, #1560]  // sel setIsAccessibilityElement:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3973120
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x22
	ldr	x28, [sp, #184]
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3620864
	ldr	x8, [x8, #352]
	ldr	x2, [x8]
	adrp	x8, #3981312
	ldr	x1, [x8, #1824]  // sel setAccessibilityTraits:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x25, [sp, #176]
L58c10:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3620864
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L58c68
	mov	x0, x22
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
L58c68:
	bl	imp___stack_chk_fail

// @function 58cfc CLDSheetRow -setHighlighted: v20@0:8B16
CLDSheetRow_setHighlighted__58cfc:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4001792
	ldr	x8, [x8, #1328]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #3977216
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3997696
	ldr	x0, [x8, #2744]
	cmp	w19, #0
	adrp	x8, #2129920
	ldr	d0, [x8, #1880]
	nop
	ldr	d1, [x8, #2976]
	fcsel	d0, d1, d0, ne
	adrp	x8, #3620864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2129920
	ldr	d1, [x8, #1600]
	str	d1, [sp, #8]
	adr	x8, #84
	nop
	adrp	x9, #3620864
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #3973120
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2129920
	ldr	d2, [x8, #2008]
	fmov	d1, xzr
	fmov	d3, xzr
	mov	x3, sp
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 58ea8 CLDSheetRow -.cxx_destruct v16@0:8
CLDSheetRow__cxx_destruct_58ea8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2368]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2364]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4001792
	ldrsw	x8, [x8, #2360]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
