// @function cac4 CLDScrollAnimPicker +showFrom:selected:onPick: v40@0:8@16q24@?32
CLDScrollAnimPicker_class_showFrom_selected_onPick__cac4:
	cbz	x2, Lcbbc
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x4
	mov	x21, x3
	mov	x19, x2
	adrp	x8, #4308992
	ldr	x22, [x8, #2816]
	adrp	x8, #4284416
	ldr	x23, [x8, #3184]  // sel new
	mov	x0, x4
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	cmp	x21, #3
	csel	x8, x21, xzr, lo
	adrp	x9, #4313088
	ldrsw	x9, [x9, #1780]
	str	x8, [x0, x9]
	adrp	x8, #4284416
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1784]
	ldr	x0, [x22, x8]
	str	x20, [x22, x8]
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
Lcbbc:
	ret

// @function cbc0 CLDScrollAnimPicker -viewDidLoad v16@0:8
CLDScrollAnimPicker_viewDidLoad_cbc0:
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
	sub	sp, sp, #480
	mov	x25, x0
	adrp	x8, #3932160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #4313088
	ldr	x8, [x8, #1176]
	stp	x0, x8, [x29, #-256]
	adrp	x8, #4284416
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	sub	x0, x29, #256
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4308992
	ldr	x0, [x8, #2640]
	adrp	x8, #4284416
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4284416
	ldr	x1, [x8, #3112]  // sel bg
	mov	x23, x0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4284416
	ldr	x28, [x8, #3176]  // sel view
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #280]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x27, #4308992
	ldr	x0, [x27, #2656]
	adrp	x8, #4284416
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #4030464  // str "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u044f \u043b\u0438\u0441\u0442\u0430\u043d\u0438\u044f"
	add	x0, x0, #480
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x20, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #4284416
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	str	x23, [sp, #88]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x22, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x26, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x23, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x19
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x24, [x8, #4000]  // sel setTag:
	mov	x0, x19
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x28
	str	x28, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3032]  // sel addSubview:
	str	x1, [sp, #328]
	str	x19, [sp, #64]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x27, #2656]
	ldr	x27, [sp, #272]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #4030464  // str "\u041f\u043e\u043b\u0438\u0441\u0442\u0430\u0439 \u043f\u0430\u043b\u044c\u0446\u0435\u043c, \u0447\u0442\u043e\u0431\u044b \u043f\u043e\u0441\u043c\u043e\u0442\u0440\u0435\u0442\u044c"
	add	x0, x0, #512
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #4284416
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	ldr	x21, [sp, #88]
	mov	x0, x21
	str	x1, [sp, #48]
	str	d1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	str	x22, [sp, #264]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x22, [x8, #3240]  // sel textMuted
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	str	x26, [sp, #40]
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	str	x23, [sp, #32]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	str	x24, [sp, #320]
	mov	x1, x24
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x28, [sp, #328]
	mov	x1, x28
	str	x19, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4308992
	ldr	x0, [x8, #2744]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4313088
	ldrsw	x19, [x8, #1788]
	ldr	x8, [x25, x19]
	str	x0, [x25, x19]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4308992
	ldr	x0, [x8, #2696]
	adrp	x8, #4284416
	ldr	x1, [x8, #4008]  // sel blackColor
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, x19]
	ldr	x1, [sp, #280]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x19]
	adrp	x8, #4284416
	ldr	x26, [x8, #2984]  // sel layer
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #30.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3932160
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	ldr	x0, [x25, x19]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	stp	x1, x21, [sp, #72]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, x19]
	adrp	x8, #4284416
	ldr	x20, [x8, #4016]  // sel setClipsToBounds:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x25, x19]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4280320
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #3.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x23, [sp, #88]
	mov	x0, x23
	str	x22, [sp, #16]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4280320
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2437120
	ldr	d9, [x8, #1632]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4280320
	ldr	x1, [x8, #3136]  // sel CGColor
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x0, [x25, x19]
	str	x26, [sp, #312]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4280320
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x25, x19]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4304896
	ldr	x0, [x8, #2824]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4308992
	ldrsw	x21, [x8, #1792]
	ldr	x8, [x25, x21]
	str	x0, [x25, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x21]
	adrp	x8, #4280320
	ldr	x1, [x8, #4032]  // sel setPagingEnabled:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x25, x21]
	adrp	x8, #4280320
	ldr	x1, [x8, #4040]  // sel setShowsVerticalScrollIndicator:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x25, x21]
	adrp	x8, #4280320
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x0, [x25, x21]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x25, x19]
	str	x21, [sp, #232]
	ldr	x2, [x25, x21]
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x20, #4304896
	ldr	x0, [x20, #2784]
	adrp	x8, #4280320
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4308992
	ldrsw	x9, [x8, #1796]
	ldr	x8, [x25, x9]
	str	x9, [sp, #224]
	str	x0, [x25, x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2784]
	str	x19, [sp, #8]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4308992
	ldrsw	x9, [x8, #1800]
	ldr	x8, [x25, x9]
	str	x9, [sp, #216]
	str	x0, [x25, x9]
	mov	x0, x8
	bl	imp_objc_release
	stp	xzr, xzr, [sp, #352]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #336]
	adrp	x8, #4280320
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x23
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4280320
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #360
	add	x3, sp, #352
	add	x4, sp, #344
	add	x5, sp, #336
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4026368  // str "play.fill"
	add	x8, x8, #544
	adrp	x9, #4026368  // str "music.note"
	add	x9, x9, #576
	adrp	x10, #4026368  // str "heart.fill"
	add	x10, x10, #608
	stp	x8, x9, [x29, #-224]
	adrp	x8, #4026368  // str "sparkles"
	add	x8, x8, #640
	adrp	x9, #4026368  // str "camera.fill"
	add	x9, x9, #672
	stp	x10, x8, [x29, #-208]
	stur	x9, [x29, #-192]
	adrp	x8, #4304896
	ldr	x0, [x8, #2592]
	adrp	x8, #4280320
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #224
	str	x1, [sp, #296]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	mov	x21, #0
	adrp	x8, #4280320
	ldr	x9, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	nop
	ldr	x8, [x8, #4064]
	stp	x8, x9, [sp, #200]
	adrp	x8, #4280320
	ldr	x9, [x8, #4072]  // sel setStartPoint:
	nop
	ldr	x8, [x8, #4080]
	stp	x8, x9, [sp, #184]
	adrp	x8, #4280320
	ldr	x9, [x8, #4088]  // sel setName:
	adrp	x8, #4284416
	ldr	x8, [x8]  // sel addSublayer:
	stp	x8, x9, [sp, #168]
	adrp	x8, #4280320
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #4284416
	ldr	x8, [x8, #8]  // sel configurationWithPointSize:weight:
	stp	x8, x9, [sp, #152]
	adrp	x8, #4284416
	ldr	x9, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x8, #4280320
	ldr	x8, [x8, #3088]  // sel initWithImage:
	stp	x8, x9, [sp, #136]
	adrp	x8, #4284416
	ldr	x9, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #4280320
	ldr	x8, [x8, #3104]  // sel setTintColor:
	stp	x8, x9, [sp, #120]
	adrp	x8, #4284416
	ldr	x9, [x8, #32]  // sel setAlpha:
	nop
	ldr	x8, [x8, #40]
	stp	x8, x9, [sp, #104]
	adrp	x10, #4280320
	adrp	x8, #2437120
	ldr	d15, [x8, #1640]
	fmov	d10, #1.00000000
	nop
	ldr	d8, [x8, #1648]
	nop
	adrp	x9, #2437120
	ldr	d11, [x8, #1656]
	ldr	d12, [x9, #1664]
	nop
	ldr	d13, [x8, #1672]
	ldr	x8, [x10, #3936]
	str	x8, [sp, #96]
	str	x25, [sp, #304]
	ldr	x22, [sp, #272]
	adrp	x27, #4304896
Ld384:
	adrp	x8, #4304896
	ldr	x0, [x8, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #4304896
	ldr	x0, [x8, #2832]
	ldr	x19, [sp, #312]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	d0, [sp, #360]
	scvtf	d1, x21
	fmul	d1, d1, d15
	fadd	d0, d1, d0
	mov	v1.16b, v10.16b
	bl	imp_fmod
	mov	v14.16b, v0.16b
	ldr	x0, [x27, #2696]
	ldr	d0, [sp, #352]
	fmaxnm	d1, d0, d9
	ldr	x23, [sp, #208]
	mov	x1, x23
	mov	v0.16b, v14.16b
	fmov	d2, #0.75000000
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	ldr	x20, [sp, #240]
	mov	x1, x20
	bl	imp_objc_msgSend
	stur	x0, [x29, #-240]
	ldr	x25, [x27, #2696]
	fadd	d0, d14, d8
	mov	v1.16b, v10.16b
	bl	imp_fmod
	ldr	d1, [sp, #352]
	fmaxnm	d1, d1, d11
	mov	x0, x25
	mov	x1, x23
	mov	v2.16b, v12.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	stur	x0, [x29, #-232]
	adrp	x8, #4304896
	ldr	x0, [x8, #2592]
	sub	x2, x29, #240
	ldr	x1, [sp, #296]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	ldr	x1, [sp, #200]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x24
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #184]
	mov	v0.16b, v10.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #176]
	adrp	x2, #4026368  // str "bg"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #168]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4304896
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #4304896
	ldr	x25, [x8, #2664]
	ldr	x0, [sp, #256]
	ldr	x1, [sp, #160]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4304896
	ldr	x0, [x8, #2840]
	mov	x8, #4629981891913580544
	fmov	d0, x8
	ldr	x1, [sp, #152]
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #144]
	mov	x2, x23
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	ldr	x25, [sp, #304]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	ldr	x1, [sp, #128]
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #120]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #320]
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x23, [sp, #328]
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #4304896
	ldr	x0, [x8, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [x27, #2696]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #280]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #104]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp, #232]
	ldr	x0, [x25, x8]
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x8, [sp, #224]
	ldr	x0, [x25, x8]
	ldr	x20, [sp, #96]
	mov	x1, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x8, [sp, #216]
	ldr	x0, [x25, x8]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, #5
	b.ne	Ld384
	adrp	x8, #4304896
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4308992
	ldrsw	x9, [x8, #1804]
	ldr	x8, [x25, x9]
	str	x9, [sp, #216]
	str	x0, [x25, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x26, #0
	adrp	x8, #4284416
	ldr	x9, [x8, #48]  // sel buttonWithType:
	adrp	x8, #4280320
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #208]
	adrp	x8, #4284416
	ldr	x8, [x8, #56]  // sel setTitle:forState:
	stp	x9, x8, [sp, #224]
	adrp	x8, #3928064
	ldr	x8, [x8, #536]
	ldr	d9, [x8]
	adrp	x8, #4284416
	ldr	x9, [x8, #64]  // sel titleLabel
	nop
	ldr	x10, [x8, #72]
	nop
	ldr	x8, [x8, #80]
	stp	x9, x8, [sp, #240]
	adrp	x8, #4280320
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x10, [sp, #192]
	fmov	d10, #15.00000000
	ldp	x24, x27, [sp, #80]
	ldr	x23, [sp, #48]
	ldr	x28, [sp, #72]
Ld798:
	adrp	x8, #4304896
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #224]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #4026368  // str "\u041e\u0431\u044b\u0447\u043d\u0430\u044f"
	add	x0, x0, #768
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-184]
	adrp	x0, #4026368  // str "\u0421\u0442\u043e\u043f\u043a\u0430"
	add	x0, x0, #800
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-176]
	adrp	x0, #4026368  // str "\u041a\u0443\u0431"
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-168]
	adrp	x8, #4304896
	ldr	x0, [x8, #2592]
	sub	x2, x29, #184
	ldr	x1, [sp, #296]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	ldr	x25, [sp, #304]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #208]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #232]
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x23
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #264]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #320]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #248]
	mov	x2, x25
	ldr	x3, [sp, #200]
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #328]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #216]
	ldr	x0, [x25, x8]
	ldr	x1, [sp, #192]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, #3
	b.ne	Ld798
	ldr	x26, [sp, #320]
	adrp	x8, #4304896
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	adrp	x8, #4308992
	ldrsw	x20, [x8, #1808]
	ldr	x8, [x25, x20]
	str	x0, [x25, x20]
	mov	x0, x8
	bl	imp_objc_release
	fmov	d0, #14.00000000
	mov	x0, x27
	mov	x21, x23
	mov	x1, x23
	ldr	d1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, x20]
	ldr	x28, [sp, #264]
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, x20]
	ldr	x1, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x25, x20]
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x25, x20]
	adrp	x8, #4280320
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x23, [sp, #288]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x25, x20]
	ldr	x24, [sp, #328]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4304896
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #224]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #4026368  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #232]
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #17.00000000
	mov	x0, x27
	mov	x1, x21
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #88]  // sel controlOn
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x22, x27
	cbz	x0, Ldb5c
	mov	x0, x20
	ldr	x1, [sp, #280]
	mov	x2, x21
	bl	imp_objc_msgSend
	b	Ldb8c
Ldb5c:
	mov	x0, x22
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #280]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Ldb8c:
	ldr	x27, [sp, #312]
	ldr	x28, [sp, #80]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #96]  // sel controlOnFg
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	cbz	x0, Ldbdc
	adrp	x8, #4284416
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	b	Ldc18
Ldbdc:
	ldr	x0, [x8, #2696]
	adrp	x8, #4284416
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4284416
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Ldc18:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #72]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x26
	mov	w2, #99
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x3, [x8, #120]  // sel done
	mov	x0, x20
	ldr	x1, [sp, #248]
	mov	x2, x25
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #128]  // sel refreshChips
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3928064
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldd24
	add	sp, sp, #480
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
Ldd24:
	bl	imp___stack_chk_fail

// @function dd28 CLDScrollAnimPicker -viewDidLayoutSubviews v16@0:8
CLDScrollAnimPicker_viewDidLayoutSubviews_dd28:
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
	sub	sp, sp, #608
	mov	x25, x0
	adrp	x8, #3928064
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #4308992
	ldr	x8, [x8, #1176]
	stp	x0, x8, [sp, #448]
	adrp	x8, #4284416
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	add	x0, sp, #448
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4280320
	ldr	x21, [x8, #3176]  // sel view
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4280320
	ldr	x1, [x8, #3008]  // sel bounds
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4284416
	ldr	x22, [x8, #144]  // sel safeAreaInsets
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d1, #22.00000000
	fadd	d9, d0, d1
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v13.16b, v2.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d11, d8, d0
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4284416
	ldr	x20, [x8, #152]  // sel viewWithTag:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4280320
	ldr	x27, [x8, #3120]  // sel setFrame:
	fmov	d10, #16.00000000
	fmov	d3, #28.00000000
	mov	x1, x27
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #4629700416936869888
	fmov	d0, x8
	fadd	d14, d9, d0
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d3, #20.00000000
	mov	x1, x27
	mov	v0.16b, v10.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x20, [sp, #216]
	mov	x1, x20
	mov	w2, #99
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	fsub	d0, d12, d13
	fmov	d15, #-16.00000000
	fadd	d0, d0, d15
	mov	x8, #-4590856870150799360
	fmov	d1, x8
	fadd	d1, d0, d1
	mov	x8, #4632515166703976448
	fmov	d3, x8
	mov	x0, x20
	mov	x1, x27
	mov	v0.16b, v10.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #4280320
	ldr	x28, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4280320
	ldr	x21, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #26.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x1, [x8, #160]  // sel frame
	str	x20, [sp]
	mov	x0, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fadd	d0, d0, d15
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d0, d0, d1
	mov	x8, #-4591982770057641984
	fmov	d1, x8
	fadd	d12, d0, d1
	mov	x8, #4631952216750555136
	fmov	d0, x8
	fadd	d1, d12, d0
	adrp	x8, #4308992
	ldrsw	x8, [x8, #1808]
	ldr	x0, [x25, x8]
	mov	x8, #4630826316843712512
	fmov	d3, x8
	mov	x1, x27
	mov	v0.16b, v10.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #4304896
	ldrsw	x20, [x8, #1804]
	ldr	x0, [x25, x20]
	adrp	x19, #4276224
	ldr	x24, [x19, #3520]  // sel count
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, Le124
	str	d8, [sp, #232]
	mov	x23, #0
	fadd	d0, d11, d15
	fmov	d1, #3.00000000
	fdiv	d0, d0, d1
	frintm	d11, d0
	fmov	d0, #8.00000000
	fadd	d8, d11, d0
	adrp	x8, #4276224
	ldr	x26, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x24, [x19, #3520]
	fmov	d13, #20.00000000
Le068:
	ucvtf	d0, x23
	fmul	d0, d8, d0
	fadd	d14, d0, d10
	ldr	x0, [x25, x20]
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4630826316843712512
	fmov	d3, x8
	mov	x1, x27
	mov	v0.16b, v14.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x25, x20]
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x24
	mov	x24, x0
	mov	x1, x21
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x24, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x0, [x25, x20]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	Le068
	ldr	d8, [sp, #232]
Le124:
	fadd	d0, d12, d15
	mov	x8, #4634204016564240384
	fmov	d1, x8
	fadd	d1, d9, d1
	fsub	d4, d0, d1
	adrp	x8, #2433024
	ldr	d0, [x8, #1680]
	fminnm	d0, d4, d0
	mov	x8, #4639833516098453504
	fmov	d2, x8
	fmaxnm	d3, d0, d2
	fmov	d12, #0.50000000
	fmul	d0, d3, d12
	frinta	d2, d0
	fsub	d0, d8, d2
	fmul	d0, d0, d12
	frinta	d0, d0
	fsub	d4, d4, d3
	fmul	d4, d4, d12
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	fadd	d1, d1, d4
	adrp	x8, #4304896
	ldrsw	x20, [x8, #1788]
	ldr	x0, [x25, x20]
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x25, x20]
	ldr	x21, [sp, #248]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4304896
	ldrsw	x19, [x8, #1792]
	ldr	x0, [x25, x19]
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x25, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	ldr	x0, [x25, x19]
	adrp	x8, #4280320
	ldr	x1, [x8, #168]  // sel contentSize
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v10.16b, v1.16b
	adrp	x8, #4304896
	ldrsw	x20, [x8, #1796]
	ldr	x0, [x25, x20]
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d11, d8
	b.ne	Le20c
	ucvtf	d0, x0
	fmul	d0, d9, d0
	fcmp	d10, d0
	b.eq	Le55c
Le20c:
	ldr	x0, [x25, x20]
	mov	x1, x24
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	fmul	d1, d9, d0
	ldr	x0, [x25, x19]
	adrp	x8, #4280320
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x25, x20]
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, Le55c
	mov	x21, #0
	adrp	x8, #4276224
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x9, [x8, #3712]
	adrp	x8, #4280320
	ldr	x8, [x8, #184]  // sel sublayers
	stp	x8, x9, [sp, #160]
	adrp	x8, #4276224
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #232]
	fmul	d10, d8, d12
	fmul	d11, d9, d12
	adrp	x8, #4280320
	ldr	x8, [x8, #200]  // sel setCenter:
	str	x8, [sp, #152]
	adrp	x8, #3923968
	ldr	x8, [x8, #136]
	ldr	q1, [x8, #64]
	ldr	q0, [x8, #80]
	stp	q0, q1, [sp, #112]
	ldr	q1, [x8, #96]
	ldr	q0, [x8, #112]
	stp	q0, q1, [sp, #80]
	ldr	q1, [x8]
	ldr	q0, [x8, #16]
	stp	q0, q1, [sp, #48]
	adrp	x9, #4304896
	ldr	q1, [x8, #32]
	ldr	q0, [x8, #48]
	stp	q0, q1, [sp, #16]
	ldrsw	x8, [x9, #1800]
	str	x8, [sp, #8]
	stp	x28, x25, [sp, #200]
	stp	x20, x24, [sp, #184]
	str	x22, [sp, #176]
	str	x27, [sp, #240]
Le2d8:
	ldr	x0, [x25, x20]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	q1, [sp, #128]
	ldr	q0, [sp, #112]
	stp	q1, q0, [sp, #384]
	ldr	q1, [sp, #96]
	ldr	q0, [sp, #80]
	stp	q1, q0, [sp, #416]
	ldr	q1, [sp, #64]
	ldr	q0, [sp, #48]
	stp	q1, q0, [sp, #320]
	ldr	q1, [sp, #32]
	ldr	q0, [sp, #16]
	stp	q1, q0, [sp, #352]
	add	x2, sp, #320
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	str	x21, [sp, #224]
	ucvtf	d0, x21
	fmul	d1, d9, d0
	fmov	d0, xzr
	mov	x0, x20
	mov	x19, x28
	mov	x1, x27
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	mov	x28, x20
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #256
	add	x3, sp, #464
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le490
	mov	x25, x0
	ldr	x8, [sp, #272]
	ldr	x22, [x8]
Le3e0:
	mov	x23, #0
	adrp	x8, #4280320
	ldr	x24, [x8, #192]  // sel name
	adrp	x8, #4276224
	ldr	x19, [x8, #3512]  // sel isEqualToString:
Le3f4:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Le40c
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Le40c:
	ldr	x8, [sp, #264]
	ldr	x26, [x8, x23, lsl #3]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	adrp	x2, #4022272  // str "bg"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w20, Le464
	mov	x0, x28
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
Le464:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	Le3f4
	add	x2, sp, #256
	add	x3, sp, #464
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Le3e0
Le490:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #216]
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #152]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	ldr	x25, [sp, #208]
	ldr	x8, [sp, #8]
	ldr	x0, [x25, x8]
	ldr	x22, [sp, #176]
	mov	x1, x22
	ldr	x21, [sp, #224]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x27, [sp, #240]
	mov	x1, x27
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x21, x21, #1
	ldp	x20, x1, [sp, #184]
	ldr	x0, [x25, x20]
	bl	imp_objc_msgSend
	cmp	x21, x0
	ldr	x28, [sp, #200]
	b.lo	Le2d8
Le55c:
	adrp	x8, #4280320
	ldr	x1, [x8, #208]  // sel apply
	mov	x0, x25
	bl	imp_objc_msgSend
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3923968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le5bc
	add	sp, sp, #608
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
Le5bc:
	bl	imp___stack_chk_fail

// @function e5c0 CLDScrollAnimPicker -apply v16@0:8
CLDScrollAnimPicker_apply_e5c0:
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
	sub	sp, sp, #1280
	mov	x19, x0
	adrp	x8, #4304896
	ldrsw	x27, [x8, #1792]
	ldr	x0, [x0, x27]
	adrp	x8, #4276224
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	x8, #4632233691727265792
	fmov	d0, x8
	fcmp	d3, d0
	b.mi	Lebac
	mov	v8.16b, v3.16b
	adrp	x20, #4300800
	ldr	x0, [x20, #2856]
	adrp	x8, #4280320
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #4280320
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4304896
	ldrsw	x25, [x8, #1796]
	ldr	x0, [x19, x25]
	adrp	x22, #4276224
	ldr	x1, [x22, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Leb98
	mov	x20, #0
	adrp	x8, #4276224
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #4280320
	ldr	x9, [x8, #232]  // sel contentOffset
	adrp	x8, #4276224
	ldr	x23, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #3712]
	str	x8, [sp, #232]
	adrp	x8, #4280320
	ldr	x8, [x8, #240]  // sel setZPosition:
	stp	x9, x8, [sp, #96]
	adrp	x8, #4280320
	ldr	x26, [x8, #32]  // sel setAlpha:
	adrp	x8, #2433024
	ldr	d0, [x8, #1688]
	fmul	d0, d8, d0
	fmov	d1, #-1.00000000
	ldr	x9, [x22, #3520]
	adrp	x8, #4304896
	ldrsw	x8, [x8, #1800]
	stp	x8, x9, [sp, #80]
	adrp	x9, #3923968
	ldr	x9, [x9, #136]
	ldr	q3, [x9, #64]
	ldr	q2, [x9, #80]
	str	q2, [sp, #64]
	ldr	q2, [x9, #96]
	stp	q2, q3, [sp, #192]
	ldr	q2, [x9, #112]
	fdiv	d0, d1, d0
	str	d0, [sp, #48]
	add	x8, sp, #752
	add	x10, x8, #96
	add	x8, sp, #1008
	add	x8, x8, #96
	stp	x8, x10, [sp, #32]
	ldr	q0, [x9]
	stp	q0, q2, [sp, #160]
	ldr	q0, [x9, #16]
	str	q0, [sp, #144]
	adrp	x8, #2433024
	ldr	d13, [x8, #1696]
	nop
	ldr	d0, [x8, #1712]
	str	d0, [sp, #16]
	nop
	ldr	d0, [x8, #1720]
	str	d0, [sp, #8]
	nop
	ldr	d9, [x8, #1704]
	nop
	ldr	d14, [x8, #1624]
	adrp	x8, #4304896
	fmov	d10, #1.00000000
	ldr	q1, [x9, #32]
	ldr	q0, [x9, #48]
	stp	q0, q1, [sp, #112]
	ldrsw	x8, [x8, #1780]
	str	x8, [sp, #56]
	str	x26, [sp, #24]
Le75c:
	ldr	x0, [x19, x25]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x8, [sp, #80]
	ldr	x0, [x19, x8]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x24, x27
	ldr	x0, [x19, x27]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	v11.16b, v1.16b
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	q0, [sp, #208]
	str	q0, [sp, #1200]
	ldr	q0, [sp, #64]
	str	q0, [sp, #1216]
	ldr	q0, [sp, #192]
	str	q0, [sp, #1232]
	ldr	q0, [sp, #176]
	str	q0, [sp, #1248]
	ldr	q0, [sp, #160]
	str	q0, [sp, #1136]
	ldr	q0, [sp, #144]
	str	q0, [sp, #1152]
	ldr	q0, [sp, #128]
	str	q0, [sp, #1168]
	ldr	q0, [sp, #112]
	str	q0, [sp, #1184]
	add	x2, sp, #1136
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, xzr
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	fmov	d0, xzr
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	ldr	x8, [x19, x8]
	cbz	x8, Leb6c
	ucvtf	d0, x20
	fmul	d0, d8, d0
	fsub	d0, d0, d11
	fdiv	d15, d0, d8
	fabs	d11, d15
	fcmp	d11, d13
	fccmp	d11, d10, #0, pl
	b.ge	Leb6c
	cmp	x8, #1
	b.ne	Le978
	fcmp	d15, #0.0
	b.pl	Leb40
	fneg	d0, d15
	fmul	d1, d8, d0
	add	x8, sp, #1008
	fmov	d0, xzr
	fmov	d2, xzr
	bl	imp_CATransform3DMakeTranslation
	ldr	d0, [sp, #16]
	fmul	d0, d15, d0
	fadd	d0, d0, d10
	ldr	q1, [sp, #1072]
	ldr	q2, [sp, #1088]
	stp	q1, q2, [sp, #816]
	ldr	q1, [sp, #1104]
	ldr	q2, [sp, #1120]
	stp	q1, q2, [sp, #848]
	ldp	q1, q2, [sp, #1008]
	stp	q1, q2, [sp, #752]
	ldr	q1, [sp, #1040]
	ldr	q2, [sp, #1056]
	stp	q1, q2, [sp, #784]
	add	x8, sp, #880
	add	x0, sp, #752
	mov	v1.16b, v0.16b
	mov	v2.16b, v10.16b
	bl	imp_CATransform3DScale
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldp	q0, q1, [sp, #944]
	stp	q0, q1, [sp, #688]
	ldp	q0, q1, [sp, #976]
	stp	q0, q1, [sp, #720]
	ldp	q0, q1, [sp, #880]
	stp	q0, q1, [sp, #624]
	ldp	q0, q1, [sp, #912]
	stp	q0, q1, [sp, #656]
	add	x2, sp, #624
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #104]
	fmov	d0, #-1.00000000
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	d0, [sp, #8]
	fmul	d0, d15, d0
	b	Leb30
Le978:
	fcmp	d15, #0.0
	fmov	d0, #-0.50000000
	fmov	d1, #0.50000000
	fcsel	d12, d1, d0, mi
	fmul	d1, d8, d12
	ldp	q7, q6, [sp, #112]
	stp	q6, q7, [sp, #560]
	ldp	q2, q0, [sp, #192]
	str	q0, [sp, #592]
	adrp	x8, #3923968
	ldr	x8, [x8, #136]
	ldr	x8, [x8, #80]
	str	x8, [sp, #608]
	ldp	q5, q4, [sp, #144]
	stp	q4, q5, [sp, #528]
	ldr	q3, [sp, #176]
	stp	q2, q3, [sp, #496]
	stp	q6, q7, [sp, #784]
	str	q0, [sp, #816]
	str	x8, [sp, #832]
	stp	q4, q5, [sp, #752]
	ldr	d0, [sp, #48]
	str	d0, [sp, #840]
	ldr	x27, [sp, #40]
	stp	q2, q3, [x27]
	add	x8, sp, #1008
	add	x0, sp, #752
	fmov	d0, xzr
	fmov	d2, xzr
	bl	imp_CATransform3DTranslate
	ldr	q0, [sp, #1040]
	ldr	q1, [sp, #1056]
	stp	q0, q1, [sp, #560]
	ldr	q0, [sp, #1072]
	str	q0, [sp, #592]
	ldr	x8, [sp, #1088]
	ldr	x9, [sp, #1096]
	str	x8, [sp, #608]
	ldp	q0, q1, [sp, #1008]
	stp	q0, q1, [sp, #528]
	ldr	x26, [sp, #32]
	ldp	q1, q0, [x26]
	stp	q1, q0, [sp, #496]
	fmul	d0, d15, d9
	ldp	q1, q2, [sp, #560]
	stp	q1, q2, [sp, #784]
	ldr	q1, [sp, #592]
	str	q1, [sp, #816]
	ldp	q1, q2, [sp, #528]
	stp	q1, q2, [sp, #752]
	str	x8, [sp, #832]
	str	x9, [sp, #840]
	ldp	q1, q2, [sp, #496]
	stp	q1, q2, [x27]
	add	x8, sp, #1008
	add	x0, sp, #752
	fmov	d2, xzr
	fmov	d3, xzr
	mov	v1.16b, v10.16b
	bl	imp_CATransform3DRotate
	ldr	q0, [sp, #1040]
	ldr	q1, [sp, #1056]
	stp	q0, q1, [sp, #560]
	ldr	q0, [sp, #1072]
	str	q0, [sp, #592]
	ldr	x8, [sp, #1088]
	ldr	x9, [sp, #1096]
	str	x8, [sp, #608]
	ldp	q0, q1, [sp, #1008]
	stp	q0, q1, [sp, #528]
	ldp	q1, q0, [x26]
	stp	q1, q0, [sp, #496]
	fnmul	d1, d8, d12
	ldp	q0, q2, [sp, #560]
	str	q0, [sp, #1040]
	str	q2, [sp, #1056]
	ldr	q0, [sp, #592]
	str	q0, [sp, #1072]
	ldp	q0, q2, [sp, #528]
	stp	q0, q2, [sp, #1008]
	str	x8, [sp, #1088]
	str	x9, [sp, #1096]
	ldp	q0, q2, [sp, #496]
	stp	q0, q2, [x26]
	ldr	x26, [sp, #24]
	add	x8, sp, #368
	add	x0, sp, #1008
	fmov	d0, xzr
	fmov	d2, xzr
	bl	imp_CATransform3DTranslate
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldp	q0, q1, [sp, #432]
	stp	q0, q1, [sp, #304]
	ldp	q0, q1, [sp, #464]
	stp	q0, q1, [sp, #336]
	ldp	q0, q1, [sp, #368]
	stp	q0, q1, [sp, #240]
	ldp	q0, q1, [sp, #400]
	stp	q0, q1, [sp, #272]
	add	x2, sp, #240
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	fmul	d0, d11, d14
Leb30:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	b	Leb6c
Leb40:
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #104]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
Leb6c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x0, [x19, x25]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cmp	x20, x0
	mov	x27, x24
	b.lo	Le75c
Leb98:
	adrp	x8, #4300800
	ldr	x0, [x8, #2856]
	adrp	x8, #4280320
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
Lebac:
	add	sp, sp, #1280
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

// @function ebdc CLDScrollAnimPicker -scrollViewDidScroll: v24@0:8@16
CLDScrollAnimPicker_scrollViewDidScroll__ebdc:
	adrp	x8, #4280320
	ldr	x1, [x8, #208]  // sel apply
	b	imp_objc_msgSend

// @function ebe8 CLDScrollAnimPicker -refreshChips v16@0:8
CLDScrollAnimPicker_refreshChips_ebe8:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x0
	adrp	x8, #3923968
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4300800
	ldr	x0, [x8, #2640]
	adrp	x8, #4276224
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	adrp	x8, #4304896
	ldrsw	x8, [x8, #1804]
	str	x20, [sp, #72]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	adrp	x8, #4276224
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #152
	str	x0, [sp, #56]
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lee88
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	str	x8, [sp, #64]
	adrp	x8, #4304896
	ldrsw	x20, [x8, #1780]
Lec98:
	mov	x21, #0
	adrp	x8, #4280320
	ldr	x24, [x8, #256]  // sel tag
	adrp	x8, #4276224
	ldr	x9, [x8, #2960]  // sel surface2
	nop
	ldr	x26, [x8, #2976]
	nop
	ldr	x8, [x8, #3064]
	stp	x8, x9, [sp, #40]
	adrp	x8, #4280320
	ldr	x28, [x8, #112]  // sel setTitleColor:forState:
	nop
	ldr	x9, [x8, #88]
	adrp	x8, #4276224
	ldr	x10, [x8, #3096]  // sel accentBright
	adrp	x8, #4280320
	ldr	x8, [x8, #96]  // sel controlOnFg
	stp	x8, x9, [sp, #24]
	adrp	x8, #4280320
	ldr	x8, [x8, #104]  // sel whiteColor
	stp	x8, x10, [sp, #8]
Lecf0:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	Led0c
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Led0c:
	ldr	x8, [sp, #88]
	ldr	x25, [x8, x21, lsl #3]
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x8, [sp, #72]
	ldr	x8, [x8, x20]
	cmp	x0, x8
	b.ne	Led60
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, Ledac
	mov	x0, x25
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	b	Leddc
Led60:
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	Lee00
Ledac:
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Leddc:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, Lee2c
Lee00:
	mov	x0, x25
	mov	x1, x28
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
Lee14:
	mov	x0, x27
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x23
	b.lo	Lecf0
	b	Lee68
Lee2c:
	adrp	x8, #4300800
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x28
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	Lee14
Lee68:
	add	x2, sp, #80
	add	x3, sp, #152
	ldr	x0, [sp, #56]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lec98
Lee88:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x0, #4022272  // str "\u0412\u0438\u0434\u0435\u043e \u0441\u043c\u0435\u043d\u044f\u044e\u0442 \u0434\u0440\u0443\u0433 \u0434\u0440\u0443\u0433\u0430 \u043a\u0430\u043a \u043e\u0431\u044b\u0447\u043d\u043e"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-120]
	adrp	x0, #4022272  // str "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0435 \u0432\u0438\u0434\u0435\u043e \u043b\u043e\u0436\u0438\u0442\u0441\u044f \u0441\u0432\u0435\u0440\u0445\u0443, \u043f\u0440\u043e\u0448\u043b\u043e\u0435 \u0443\u0445\u043e\u0434\u0438\u0442 \u0432\u0433\u043b\u0443\u0431\u044c"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-112]
	adrp	x0, #4022272  // str "\u0412\u0438\u0434\u0435\u043e \u043f\u043e\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u044e\u0442\u0441\u044f \u0433\u0440\u0430\u043d\u044f\u043c\u0438 \u043a\u0443\u0431\u0430"
	add	x0, x0, #928
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-104]
	adrp	x8, #4300800
	ldr	x0, [x8, #2592]
	adrp	x8, #4276224
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #120
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4304896
	ldrsw	x8, [x8, #1780]
	ldr	x20, [sp, #72]
	ldr	x2, [x20, x8]
	adrp	x8, #4276224
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4304896
	ldrsw	x8, [x8, #1808]
	ldr	x0, [x20, x8]
	adrp	x8, #4276224
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3923968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lefbc
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
Lefbc:
	bl	imp___stack_chk_fail

// @function efc0 CLDScrollAnimPicker -chip: v24@0:8@16
CLDScrollAnimPicker_chip__efc0:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4280320
	ldr	x21, [x8, #256]  // sel tag
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4304896
	ldrsw	x22, [x8, #1780]
	ldr	x8, [x20, x22]
	cmp	x0, x8
	b.eq	Lf0f4
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [x20, x22]
	adrp	x8, #4296704
	ldr	x0, [x8, #2720]
	adrp	x8, #4272128
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4272128
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x1, [x8, #128]  // sel refreshChips
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4276224
	ldr	x1, [x8, #208]  // sel apply
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4300800
	ldrsw	x21, [x8, #1792]
	ldr	x0, [x20, x21]
	adrp	x8, #4272128
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	x8, #4632233691727265792
	fmov	d0, x8
	fcmp	d3, d0
	b.mi	Lf0f4
	mov	v8.16b, v3.16b
	ldr	x0, [x20, x21]
	adrp	x8, #4276224
	ldr	x1, [x8, #232]  // sel contentOffset
	bl	imp_objc_msgSend
	fdiv	d0, d1, d8
	fcvtas	x22, d0
	add	x23, x22, #1
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1796]
	ldr	x0, [x20, x8]
	adrp	x8, #4272128
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	sub	x8, x22, #1
	cmp	x23, x0
	ldr	x0, [x20, x21]
	csinc	x8, x8, x22, ge
	scvtf	d0, x8
	fmul	d1, d8, d0
	adrp	x8, #4276224
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	fmov	d0, xzr
	mov	w2, #1
	bl	imp_objc_msgSend
Lf0f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function f110 CLDScrollAnimPicker -done v16@0:8
CLDScrollAnimPicker_done_f110:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1784]
	ldr	x0, [x0, x8]
	cbz	x0, Lf144
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1780]
	ldr	x1, [x19, x8]
	ldr	x8, [x0, #16]
	blr	x8
Lf144:
	adrp	x8, #4276224
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x19
	mov	w2, #1
	mov	x3, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function f164 CLDScrollAnimPicker -.cxx_destruct v16@0:8
CLDScrollAnimPicker__cxx_destruct_f164:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1808]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1804]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1800]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1796]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1788]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1792]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4300800
	ldrsw	x8, [x8, #1784]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
