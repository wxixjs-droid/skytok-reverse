// @function 1ad968 CLDEntryBanner -init @16@0:8
CLDEntryBanner_init_1ad968:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #784
	adrp	x8, #2224128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2605056
	ldr	x8, [x8, #1560]
	stp	x0, x8, [sp, #448]
	adrp	x8, #2576384
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2224128
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #448
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1ae8f0
	adrp	x8, #2600960
	ldr	x0, [x8, #2640]
	adrp	x8, #2576384
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x0, [x8, #2744]
	adrp	x8, #2576384
	ldr	x26, [x8, #3184]  // sel new
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldrsw	x28, [x8, #3972]
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	adrp	x8, #2580480
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	adrp	x8, #2576384
	ldr	x24, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	adrp	x8, #2576384
	ldr	x27, [x8, #2984]  // sel layer
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #24.00000000
	str	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2224128
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	ldr	x0, [x19, x28]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x19, x28]
	adrp	x8, #2576384
	ldr	x20, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2600960
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #2600960
	ldr	x0, [x8, #2664]
	adrp	x8, #2580480
	ldr	x1, [x8, #1096]  // sel imageNamed:
	adrp	x2, #2322432  // str "cld_logo"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x21
	str	x1, [sp, #312]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldrsw	x23, [x8, #3976]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #2576384
	ldr	x1, [x8, #3016]  // sel setContentMode:
	str	x1, [sp, #320]
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	str	x24, [sp, #352]
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2600960
	ldr	x0, [x8, #3376]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2605056
	ldrsw	x21, [x8, #3980]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x21, [x19, x21]
	str	x23, [sp, #360]
	ldr	x0, [x19, x23]
	str	x27, [sp, #336]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x23, #2600960
	ldr	x0, [x23, #2656]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldrsw	x24, [x8, #3984]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x0, #2342912  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x24]
	adrp	x8, #2576384
	ldr	x21, [x8, #3192]  // sel setText:
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2224128
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2576384
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #17.00000000
	str	x25, [sp, #376]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x24]
	adrp	x8, #2576384
	ldr	x1, [x8, #3056]  // sel setFont:
	str	x1, [sp, #368]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2656]
	str	x26, [sp, #344]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldrsw	x23, [x8, #3988]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x27, #2600960
	ldr	x25, [x27, #2632]
	adrp	x8, #2600960
	ldr	x0, [x8, #2624]
	adrp	x8, #2576384
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #2318336  // str "SkyTokDisplayVersion"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, #2632]
	adrp	x8, #2576384
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x26
	bl	imp_objc_msgSend
	cbz	w0, L1add6c
	adrp	x8, #2576384
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x27, #2318336  // str "2.1.67"
	add	x27, x27, #4064
	cbz	x0, L1add74
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #24
	csel	x27, x26, x27, lo
	b	L1add74
L1add6c:
	adrp	x27, #2318336  // str "2.1.67"
	add	x27, x27, #4064
L1add74:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2580480
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x22, [sp]
	adrp	x2, #2437120  // str "SkyTok %@"
	add	x2, x2, #3584
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2224128
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2576384
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #13.00000000
	ldr	x0, [sp, #376]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x23]
	ldr	x1, [sp, #368]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2600960
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	mov	x21, x0
	ldr	x8, [x19, x24]
	stur	x8, [x29, #-128]
	ldr	x8, [x19, x23]
	stur	x8, [x29, #-120]
	adrp	x8, #2600960
	ldr	x0, [x8, #2592]
	adrp	x8, #2576384
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2580480
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2580480
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #2.00000000
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x26, [sp, #352]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2600960
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldrsw	x27, [x8, #3992]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #18.00000000
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2600960
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #2600960
	ldr	x22, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #2580480
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #14.00000000
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #2342912  // str "chevron.right"
	add	x2, x2, #1536
	mov	x0, x22
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #312]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldrsw	x21, [x8, #3996]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	ldr	x1, [sp, #320]
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	str	x21, [sp, #296]
	ldr	x2, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	ldr	x8, [sp, #360]
	ldr	x8, [x19, x8]
	str	x8, [sp, #600]
	str	x23, [sp, #368]
	str	x23, [sp, #608]
	stp	x27, x25, [sp, #344]
	ldr	x8, [x19, x27]
	str	x8, [sp, #616]
	adrp	x8, #2596864
	ldr	x0, [x8, #2592]
	add	x2, sp, #600
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2572288
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #384
	sub	x3, x29, #256
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ae0cc
	mov	x23, x0
	ldr	x8, [sp, #400]
	ldr	x24, [x8]
L1ae070:
	mov	x25, #0
L1ae074:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1ae08c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1ae08c:
	ldr	x8, [sp, #392]
	ldr	x2, [x8, x25, lsl #3]
	ldr	x0, [x19, x28]
	mov	x1, x20
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1ae074
	add	x2, sp, #384
	sub	x3, x29, #256
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1ae070
L1ae0cc:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2596864
	ldr	x8, [x8, #2712]
	str	x8, [sp, #256]
	ldr	x0, [x19, x28]
	adrp	x8, #2572288
	ldr	x22, [x8, #3344]  // sel leadingAnchor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #336]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #328]
	adrp	x8, #2572288
	ldr	x24, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #16.00000000
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]
	str	x0, [sp, #464]
	ldr	x0, [x19, x28]
	adrp	x8, #2572288
	ldr	x20, [x8, #3360]  // sel trailingAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #312]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #304]
	fmov	d0, #-16.00000000
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	str	x0, [sp, #472]
	ldr	x0, [x19, x28]
	adrp	x8, #2572288
	ldr	x21, [x8, #3328]  // sel topAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #280]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #272]
	fmov	d0, #8.00000000
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	str	x0, [sp, #480]
	ldr	x0, [x19, x28]
	adrp	x8, #2572288
	ldr	x21, [x8, #3352]  // sel bottomAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #248]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #240]
	fmov	d0, #-8.00000000
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	str	x0, [sp, #488]
	ldr	x21, [sp, #360]
	ldr	x0, [x19, x21]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #224]
	ldr	x0, [x19, x28]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #216]
	fmov	d0, #12.00000000
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #496]
	ldr	x0, [x19, x21]
	adrp	x8, #2572288
	ldr	x26, [x8, #3408]  // sel centerYAnchor
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #200]
	ldr	x0, [x19, x28]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #192]
	adrp	x8, #2572288
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	str	x1, [sp, #8]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	str	x0, [sp, #504]
	ldr	x0, [x19, x21]
	adrp	x8, #2572288
	ldr	x1, [x8, #3400]  // sel widthAnchor
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	adrp	x8, #2572288
	ldr	x27, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4631389266797133824
	fmov	d8, x8
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	str	x0, [sp, #512]
	ldr	x0, [x19, x21]
	adrp	x8, #2572288
	ldr	x1, [x8, #3368]  // sel heightAnchor
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #520]
	ldr	x23, [sp, #368]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #144]
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #360]
	fmov	d0, #14.00000000
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #528]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #128]
	ldr	x0, [x19, x28]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #120]
	mov	x0, x21
	ldr	x25, [sp, #8]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	str	x0, [sp, #536]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
	ldr	x21, [sp, #344]
	ldr	x0, [x19, x21]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #96]
	adrp	x8, #2580480
	ldr	x1, [x8, #1936]  // sel constraintLessThanOrEqualToAnchor:constant:
	fmov	d0, #-10.00000000
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #544]
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
	ldr	x0, [x19, x28]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #72]
	fmov	d0, #-14.00000000
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	str	x0, [sp, #552]
	ldr	x0, [x19, x21]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #40]
	ldr	x0, [x19, x28]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	mov	x0, x20
	mov	x1, x25
	mov	x28, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #560]
	ldr	x0, [x19, x21]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	mov	x8, #4630263366890291200
	fmov	d8, x8
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #568]
	ldr	x0, [x19, x21]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #576]
	ldr	x22, [sp, #296]
	ldr	x0, [x19, x22]
	adrp	x8, #2572288
	ldr	x20, [x8, #3384]  // sel centerXAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #1.00000000
	mov	x0, x23
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #584]
	ldr	x0, [x19, x22]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x21]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #592]
	adrp	x8, #2596864
	ldr	x0, [x8, #2592]
	add	x2, sp, #464
	ldr	x1, [sp, #352]
	mov	w3, #17
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2572288
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #256]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	adrp	x8, #2588672
	ldr	x3, [x8, #1048]  // sel cldTap
	adrp	x8, #2576384
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x0, #2338816  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2572288
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x8, [x8, #352]
	ldr	x2, [x8]
	adrp	x8, #2580480
	ldr	x1, [x8, #1824]  // sel setAccessibilityTraits:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2580480
	ldr	x1, [x8, #1560]  // sel setIsAccessibilityElement:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2592768
	ldr	x1, [x8, #1832]  // sel applyColors
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
L1ae8f0:
	ldur	x8, [x29, #-112]
	adrp	x9, #2220032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ae930
	mov	x0, x19
	add	sp, sp, #784
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1ae930:
	bl	imp___stack_chk_fail

// @function 1ae934 CLDEntryBanner -layoutSubviews v16@0:8
CLDEntryBanner_layoutSubviews_1ae934:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2600960
	ldr	x8, [x8, #1560]
	stp	x0, x8, [sp]
	adrp	x8, #2576384
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x21, #2596864
	ldr	x0, [x21, #2856]
	adrp	x8, #2576384
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2576384
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2600960
	ldrsw	x22, [x8, #3980]
	ldr	x0, [x19, x22]
	adrp	x8, #2572288
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4631389266797133824
	fmov	d8, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2596864
	ldr	x0, [x8, #3488]
	adrp	x8, #2580480
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	w2, #2
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2576384
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2856]
	adrp	x8, #2576384
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	ret

// @function 1aea4c CLDEntryBanner -traitCollectionDidChange: v24@0:8@16
CLDEntryBanner_traitCollectionDidChange__1aea4c:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2600960
	ldr	x8, [x8, #1560]
	stp	x0, x8, [sp]
	adrp	x8, #2580480
	ldr	x1, [x8, #904]  // sel traitCollectionDidChange:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2592768
	ldr	x1, [x8, #1832]  // sel applyColors
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 1aea9c CLDEntryBanner -applyColors v16@0:8
CLDEntryBanner_applyColors_1aea9c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #560]  // sel traitCollection
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #2596864
	ldr	x0, [x8, #2640]
	adrp	x8, #2572288
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2572288
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2572288
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	d1, [sp, #16]
	nop
	ldr	d8, #727876
	fcmp	d1, d8
	b.pl	L1aeb80
	str	xzr, [sp, #16]
	fmov	d1, xzr
L1aeb80:
	adrp	x27, #2596864
	ldr	x0, [x27, #2696]
	ldr	d0, [sp, #24]
	adrp	x8, #2572288
	adrp	x10, #729088
	cmp	x20, #1
	b.ne	L1aebcc
	nop
	ldr	d2, #729256
	fmul	d1, d1, d2
	ldr	x22, [x8, #4056]
	ldr	d2, [x10, #1864]
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w25, #0
	mov	w24, #1
	b	L1aebfc
L1aebcc:
	nop
	ldr	d2, #727696
	fmul	d1, d1, d2
	ldr	x22, [x8, #4056]
	adrp	x8, #1404928
	ldr	d2, [x8, #3224]
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w24, #0
	mov	w25, #1
L1aebfc:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2600960
	ldrsw	x8, [x8, #3972]
	ldr	x0, [x19, x8]
	adrp	x8, #2572288
	ldr	x21, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w25, L1aec30
	mov	x0, x23
	bl	imp_objc_release
L1aec30:
	cbz	w24, L1aec3c
	mov	x0, x23
	bl	imp_objc_release
L1aec3c:
	ldr	x0, [x27, #2696]
	adrp	x8, #2576384
	ldr	x23, [x8, #24]  // sel colorWithWhite:alpha:
	cmp	x20, #1
	b.ne	L1aec70
	fmov	d1, #1.00000000
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w26, #0
	mov	w28, #1
	b	L1aec90
L1aec70:
	nop
	ldr	d0, #728884
	fmov	d1, #1.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w28, #0
	mov	w26, #1
L1aec90:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2600960
	ldrsw	x8, [x8, #3984]
	ldr	x0, [x19, x8]
	adrp	x8, #2572288
	ldr	x24, [x8, #3072]  // sel setTextColor:
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w26, L1aecc4
	mov	x0, x25
	bl	imp_objc_release
L1aecc4:
	cbz	w28, L1aecd0
	mov	x0, x25
	bl	imp_objc_release
L1aecd0:
	ldr	x0, [x27, #2696]
	adrp	x8, #729088
	adrp	x28, #729088
	cmp	x20, #1
	b.ne	L1aed04
	ldr	d1, [x28, #1616]
	fmov	d0, xzr
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w25, #0
	mov	w26, #1
	b	L1aed20
L1aed04:
	ldr	d1, [x8, #1624]
	fmov	d0, #1.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w26, #0
	mov	w25, #1
L1aed20:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2600960
	ldrsw	x8, [x8, #3988]
	ldr	x0, [x19, x8]
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w25, L1aed4c
	mov	x0, x23
	bl	imp_objc_release
L1aed4c:
	cbz	w26, L1aed58
	mov	x0, x23
	bl	imp_objc_release
L1aed58:
	ldr	x0, [x27, #2696]
	ldp	d1, d0, [sp, #16]
	cmp	x20, #1
	b.ne	L1aed98
	nop
	ldr	d2, #727308
	fmul	d1, d1, d2
	nop
	ldr	d2, #727632
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w25, #0
	mov	w26, #1
	b	L1aedc0
L1aed98:
	ldr	d2, [x28, #1616]
	fmul	d1, d1, d2
	nop
	ldr	d2, #727260
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w26, #0
	mov	w25, #1
L1aedc0:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2600960
	ldrsw	x24, [x8, #3992]
	ldr	x0, [x19, x24]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w25, L1aedec
	mov	x0, x23
	bl	imp_objc_release
L1aedec:
	cbz	w26, L1aedf8
	mov	x0, x23
	bl	imp_objc_release
L1aedf8:
	ldr	x0, [x27, #2696]
	ldp	d1, d0, [sp, #16]
	cmp	x20, #1
	b.ne	L1aee3c
	fmov	d3, #1.00000000
	nop
	ldr	d2, #727504
	fmul	d1, d1, d2
	fmin	d1, d1, d3
	nop
	ldr	d2, #727768
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w23, #0
	mov	w22, #1
	b	L1aee68
L1aee3c:
	nop
	ldr	d2, #727064
	fmul	d1, d1, d2
	nop
	ldr	d2, #727292
	fmov	d3, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w22, #0
	mov	w23, #1
L1aee68:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2600960
	ldrsw	x8, [x8, #3996]
	ldr	x0, [x19, x8]
	adrp	x8, #2572288
	ldr	x1, [x8, #3104]  // sel setTintColor:
	bl	imp_objc_msgSend
	cbz	w23, L1aee98
	mov	x0, x20
	bl	imp_objc_release
L1aee98:
	cbz	w22, L1aeea4
	mov	x0, x20
	bl	imp_objc_release
L1aeea4:
	ldr	x0, [x19, x24]
	adrp	x8, #2576384
	ldr	x1, [x8, #1536]  // sel backgroundColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2600960
	ldrsw	x8, [x8, #3976]
	ldr	x0, [x19, x8]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	ret

// @function 1aef04 CLDEntryBanner -setHighlighted: v20@0:8B16
CLDEntryBanner_setHighlighted__1aef04:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2600960
	ldr	x8, [x8, #1560]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #2576384
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2596864
	ldr	x0, [x8, #2744]
	cmp	w19, #0
	nop
	ldr	d0, #726808
	nop
	ldr	d1, #728144
	fcsel	d0, d1, d0, ne
	nop
	ldr	d1, #726780
	fmov	d2, #1.00000000
	fcsel	d2, d2, d1, ne
	adrp	x8, #2220032
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d1, #726728
	str	d1, [sp, #8]
	adr	x8, #76
	nop
	adrp	x9, #2220032
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #2572288
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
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

// @function 1af094 CLDEntryBanner -cldTap v16@0:8
CLDEntryBanner_cldTap_1af094:
	b	sub_1af098

// @function 1af62c CLDEntryBanner -.cxx_destruct v16@0:8
CLDEntryBanner__cxx_destruct_1af62c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3980]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3988]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3984]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3996]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3976]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3992]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2596864
	ldrsw	x8, [x8, #3972]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
