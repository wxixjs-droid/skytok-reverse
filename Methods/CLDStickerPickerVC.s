// @function 8d2c CLDStickerPickerVC -viewDidLoad v16@0:8
CLDStickerPickerVC_viewDidLoad_8d2c:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1280
	mov	x20, x0
	adrp	x8, #3948544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #4329472
	ldr	x8, [x8, #1168]
	str	x0, [sp, #752]
	str	x8, [sp, #760]
	adrp	x8, #4300800
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #752
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4325376
	ldr	x0, [x8, #2640]
	adrp	x8, #4300800
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4300800
	ldr	x1, [x8, #3112]  // sel bg
	mov	x28, x0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4300800
	ldr	x24, [x8, #3176]  // sel view
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x27, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4325376
	ldr	x0, [x8, #2656]
	adrp	x8, #4300800
	ldr	x22, [x8, #3184]  // sel new
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x0, #4046848  // str "\u0427\u0442\u043e \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"
	add	x0, x0, #32
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x23
	str	x1, [sp, #504]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x8, [x8, #496]
	ldr	d8, [x8]
	adrp	x8, #4300800
	ldr	x19, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	mov	x0, x28
	mov	x1, x19
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3056]  // sel setFont:
	str	x1, [sp, #560]
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4300800
	ldr	x1, [x8, #3064]  // sel textPrimary
	str	x1, [sp, #568]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3072]  // sel setTextColor:
	str	x1, [sp, #552]
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4300800
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	str	x23, [sp, #536]
	mov	x0, x23
	mov	x21, x1
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4325376
	ldr	x0, [x8, #2672]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	str	x27, [sp, #480]
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4300800
	ldr	x26, [x8, #2984]  // sel layer
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #28.00000000
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3948544
	ldr	x8, [x8, #840]
	ldr	x27, [x8]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4300800
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4325376
	ldr	x0, [x8, #2648]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4329472
	ldrsw	x26, [x8, #1752]
	ldr	x8, [x20, x26]
	str	x0, [x20, x26]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x26]
	adrp	x8, #4296704
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x26]
	mov	x1, x21
	mov	x25, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4321280
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4325376
	ldrsw	x27, [x8, #1756]
	ldr	x8, [x20, x27]
	str	x0, [x20, x27]
	mov	x0, x8
	bl	imp_objc_release
	mov	x8, #4630826316843712512
	fmov	d0, x8
	str	x28, [sp, #544]
	mov	x0, x28
	mov	x1, x19
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x27]
	ldr	x1, [sp, #560]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #568]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x27]
	ldr	x1, [sp, #552]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, x27]
	adrp	x8, #4296704
	ldr	x21, [x8, #3040]  // sel setTextAlignment:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	adrp	x8, #4296704
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	adrp	x8, #4296704
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	adrp	x8, #2453504
	ldr	d0, [x8, #1576]
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	mov	x28, x25
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4321280
	ldr	x0, [x8, #2656]
	str	x22, [sp, #496]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4325376
	ldrsw	x19, [x8, #1760]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #4296704
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #13.00000000
	ldr	x25, [sp, #544]
	mov	x0, x25
	str	x1, [sp, #456]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x19]
	ldr	x1, [sp, #560]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4296704
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x25
	str	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x19]
	ldr	x1, [sp, #552]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	str	x21, [sp, #464]
	mov	x1, x21
	mov	x21, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #688]
	str	x26, [sp, #512]
	ldr	x8, [x20, x26]
	str	x8, [sp, #1112]
	str	x27, [sp, #472]
	ldr	x8, [x20, x27]
	str	x8, [sp, #1120]
	str	x19, [sp, #488]
	ldr	x8, [x20, x19]
	str	x8, [sp, #1128]
	adrp	x8, #4321280
	ldr	x0, [x8, #2592]
	adrp	x8, #4296704
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1112
	str	x1, [sp, #528]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4296704
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #688
	sub	x3, x29, #256
	str	x1, [sp, #568]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L92e0
	mov	x28, x0
	ldr	x8, [sp, #704]
	ldr	x19, [x8]
L927c:
	mov	x22, #0
	adrp	x8, #4296704
	ldr	x26, [x8, #3032]  // sel addSubview:
L9288:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L92a0
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L92a0:
	ldr	x8, [sp, #696]
	ldr	x2, [x8, x22, lsl #3]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x22, x28
	b.lo	L9288
	add	x2, sp, #688
	sub	x3, x29, #256
	mov	x0, x27
	ldr	x1, [sp, #568]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L927c
L92e0:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4321280
	ldr	x0, [x8, #2680]
	ldr	x22, [sp, #496]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #4296704
	ldr	x1, [x8, #3248]  // sel setMinimumInteritemSpacing:
	fmov	d8, #8.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4296704
	ldr	x1, [x8, #3256]  // sel setMinimumLineSpacing:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4296704
	ldr	x1, [x8, #3264]  // sel setSectionInset:
	fmov	d0, #4.00000000
	fmov	d2, #24.00000000
	fmov	d1, #16.00000000
	mov	x0, x19
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	adrp	x8, #4321280
	ldr	x0, [x8, #2688]
	bl	imp_objc_alloc
	adrp	x8, #4296704
	ldr	x1, [x8, #3272]  // sel initWithFrame:collectionViewLayout:
	adrp	x8, #3944448
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	str	x19, [sp]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4325376
	ldrsw	x27, [x8, #1764]
	ldr	x8, [x20, x27]
	str	x0, [x20, x27]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4321280
	ldr	x0, [x8, #2696]
	adrp	x8, #4296704
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x20, x27]
	ldr	x1, [sp, #480]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x20, x27]
	adrp	x8, #4296704
	ldr	x1, [x8, #3288]  // sel setDataSource:
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	adrp	x8, #4296704
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x26, [x20, x27]
	adrp	x8, #4321280
	ldr	x0, [x8, #2704]
	adrp	x8, #4296704
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4296704
	ldr	x1, [x8, #3304]  // sel registerClass:forCellWithReuseIdentifier:
	adrp	x3, #4042752  // str "s"
	add	x3, x3, #64
	mov	x0, x26
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4321280
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4325376
	ldrsw	x22, [x8, #1768]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	adrp	x8, #4296704
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #14.00000000
	ldr	x19, [sp, #544]
	mov	x0, x19
	ldr	x1, [sp, #456]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #560]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #448]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #552]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #464]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #4042752  // str "\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u044b\u0445 \u0441\u0442\u0438\u043a\u0435\u0440\u043e\u0432 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442. \u041e\u0442\u043a\u0440\u043e\u0439 \u0441\u0442\u0438\u043a\u0435\u0440\u044b \u0432 \u043b\u044e\u0431\u043e\u043c \u0447\u0430\u0442\u0435 TikTok \u043e\u0434\u0438\u043d \u0440\u0430\u0437, \u0438 \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u044b\u0435 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u0441\u0430\u043c\u0438."
	add	x0, x0, #96
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #504]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #656]
	stp	q0, q0, [sp, #624]
	ldr	x8, [sp, #536]
	str	x8, [sp, #952]
	str	x23, [sp, #960]
	str	x27, [sp, #432]
	ldr	x8, [x20, x27]
	str	x8, [sp, #968]
	str	x22, [sp, #464]
	ldr	x8, [x20, x22]
	str	x8, [sp, #976]
	adrp	x8, #4321280
	ldr	x0, [x8, #2592]
	add	x2, sp, #952
	ldr	x1, [sp, #528]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #624
	add	x3, sp, #984
	ldr	x1, [sp, #568]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L9630
	mov	x21, x0
	ldr	x8, [sp, #640]
	ldr	x28, [x8]
L95ac:
	mov	x22, #0
	adrp	x8, #4296704
	ldr	x25, [x8, #3032]  // sel addSubview:
L95b8:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L95d0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L95d0:
	ldr	x8, [sp, #632]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x21
	b.lo	L95b8
	add	x2, sp, #624
	add	x3, sp, #984
	mov	x0, x19
	ldr	x1, [sp, #568]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L95ac
L9630:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4296704
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4321280
	ldr	x8, [x8, #2712]
	str	x8, [sp, #352]
	adrp	x8, #4296704
	ldr	x25, [x8, #3328]  // sel topAnchor
	ldr	x19, [sp, #536]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #504]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #496]
	adrp	x8, #4296704
	ldr	x26, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #22.00000000
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #480]
	str	x0, [sp, #768]
	adrp	x8, #4296704
	ldr	x27, [x8, #3344]  // sel leadingAnchor
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #456]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #448]
	fmov	d0, #20.00000000
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]
	str	x0, [sp, #776]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #424]
	adrp	x8, #4296704
	ldr	x1, [x8, #3352]  // sel bottomAnchor
	str	x1, [sp, #128]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #416]
	fmov	d0, #14.00000000
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	str	x0, [sp, #784]
	mov	x0, x23
	str	x27, [sp, #104]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #400]
	str	x22, [sp, #552]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #392]
	fmov	d8, #16.00000000
	mov	x0, x19
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	str	x0, [sp, #792]
	adrp	x8, #4296704
	ldr	x21, [x8, #3360]  // sel trailingAnchor
	mov	x0, x23
	mov	x1, x21
	str	x21, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #376]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #368]
	fmov	d9, #-16.00000000
	mov	x0, x19
	mov	x1, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	str	x0, [sp, #800]
	adrp	x8, #4296704
	ldr	x28, [x8, #3368]  // sel heightAnchor
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]
	adrp	x8, #4296704
	ldr	x22, [x8, #3376]  // sel constraintEqualToConstant:
	adrp	x8, #2453504
	ldr	d0, [x8, #1584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x0, [sp, #808]
	ldr	x19, [sp, #512]
	ldr	x0, [x20, x19]
	adrp	x8, #4296704
	ldr	x21, [x8, #3384]  // sel centerXAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #328]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #320]
	adrp	x8, #4296704
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	str	x1, [sp, #568]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]
	str	x0, [sp, #816]
	ldr	x0, [x20, x19]
	str	x25, [sp, #560]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #304]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #296]
	mov	x0, x27
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	str	x0, [sp, #824]
	ldr	x0, [x20, x19]
	adrp	x8, #4296704
	ldr	x27, [x8, #3400]  // sel widthAnchor
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	adrp	x8, #2453504
	ldr	d10, [x8, #1592]
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	str	x0, [sp, #832]
	ldr	x0, [x20, x19]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	str	x0, [sp, #840]
	ldr	x22, [sp, #472]
	ldr	x0, [x20, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #248]
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #240]
	mov	x0, x25
	ldr	x28, [sp, #568]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	str	x0, [sp, #848]
	ldr	x0, [x20, x22]
	adrp	x8, #4296704
	ldr	x21, [x8, #3408]  // sel centerYAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #224]
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #216]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #856]
	ldr	x0, [x20, x22]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #472]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #200]
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	str	x0, [sp, #864]
	ldr	x21, [sp, #488]
	ldr	x0, [x20, x21]
	ldr	x27, [sp, #560]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #184]
	ldr	x0, [x20, x19]
	ldr	x22, [sp, #128]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #512]
	fmov	d0, #10.00000000
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	str	x0, [sp, #872]
	ldr	x0, [x20, x21]
	ldr	x25, [sp, #104]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #168]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #160]
	mov	x0, x19
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #880]
	ldr	x0, [x20, x21]
	ldr	x21, [sp, #96]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #488]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #144]
	mov	x0, x19
	mov	x1, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #888]
	ldr	x19, [sp, #432]
	ldr	x0, [x20, x19]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #120]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]
	mov	x0, x27
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #896]
	ldr	x0, [x20, x19]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #72]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #64]
	mov	x0, x27
	ldr	x27, [sp, #568]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	str	x0, [sp, #904]
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #40]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #912]
	ldr	x0, [x20, x19]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #16]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #8]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #568]
	str	x0, [sp, #920]
	ldr	x19, [sp, #464]
	ldr	x0, [x20, x19]
	ldr	x1, [sp, #560]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #560]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #128]
	mov	x8, #4638144666238189568
	fmov	d0, x8
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #928]
	ldr	x0, [x20, x19]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x28, [sp, #552]
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x8, #4629700416936869888
	fmov	d0, x8
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #936]
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #944]
	adrp	x8, #4321280
	ldr	x0, [x8, #2592]
	add	x2, sp, #768
	ldr	x1, [sp, #528]
	mov	w3, #23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4296704
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #352]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	bl	imp_objc_release
	ldr	x0, [sp, #568]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #488]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #512]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #472]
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
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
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
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	ldr	x0, [sp, #480]
	bl	imp_objc_release
	ldr	x0, [sp, #496]
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x1, [x8, #3424]  // sel showChoice
	mov	x0, x20
	bl	imp_objc_msgSend
	add	x0, sp, #616
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4317184
	ldr	x0, [x8, #2608]
	ldr	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x8, [x8, #768]
	str	x8, [sp, #576]
	adrp	x8, #2449408
	ldr	d0, [x8, #1600]
	str	d0, [sp, #584]
	adr	x8, #236
	nop
	adrp	x9, #3940352
	add	x9, x9, #2176
	str	x8, [sp, #592]
	str	x9, [sp, #600]
	add	x8, sp, #576
	add	x20, x8, #32
	add	x1, sp, #616
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x8, #4292608
	ldr	x1, [x8, #3456]  // sel loadFavoritesWithCompletion:
	add	x2, sp, #576
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #616
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #552]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3940352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La24c
	add	sp, sp, #1280
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
La24c:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	b	La264
	mov	x19, x0
La264:
	add	x0, sp, #616
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a33c CLDStickerPickerVC -reload v16@0:8
CLDStickerPickerVC_reload_a33c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1764]
	ldr	x0, [x0, x8]
	adrp	x8, #4292608
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	adrp	x8, #4292608
	ldr	x1, [x8, #3424]  // sel showChoice
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function a37c CLDStickerPickerVC -textChosen B16@0:8
CLDStickerPickerVC_textChosen_a37c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4317184
	ldr	x0, [x8, #2608]
	adrp	x8, #4292608
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3472]  // sel contentType
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function a3d4 CLDStickerPickerVC -chosen @16@0:8
CLDStickerPickerVC_chosen_a3d4:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4292608
	ldr	x1, [x8, #3480]  // sel textChosen
	bl	imp_objc_msgSend
	tbz	w0, #0, La420
	mov	x20, #0
	b	La58c
La420:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #4292608
	ldr	x1, [x8, #3488]  // sel items
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4292608
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	stp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, La570
	ldr	x8, [sp, #48]
	adrp	x9, #4292608
	ldr	x8, [x8]
	str	x8, [sp, #16]
	adrp	x8, #4292608
	adrp	x10, #4292608
	adrp	x11, #4292608
La480:
	mov	x19, #0
	ldr	x9, [x9, #3496]
	str	x9, [sp, #24]
	ldr	x22, [x8, #2720]
	ldr	x23, [x10, #3504]
	ldr	x24, [x11, #3512]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
La4a0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	ldr	x9, [sp, #16]
	cmp	x8, x9
	b.eq	La4bc
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
La4bc:
	ldr	x8, [sp, #40]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4317184
	ldr	x0, [x8, #2608]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w20, #0, La578
	add	x19, x19, #1
	cmp	x21, x19
	b.ne	La4a0
	add	x2, sp, #32
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4292608
	adrp	x8, #4292608
	adrp	x10, #4292608
	adrp	x11, #4292608
	cbnz	x0, La480
La570:
	mov	x20, #0
	b	La584
La578:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
La584:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
La58c:
	ldur	x8, [x29, #-96]
	adrp	x9, #3940352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La5c8
	mov	x0, x20
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
La5c8:
	bl	imp___stack_chk_fail

// @function a5cc CLDStickerPickerVC -showChoice v16@0:8
CLDStickerPickerVC_showChoice_a5cc:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3488]  // sel items
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, ne
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1768]
	ldr	x0, [x20, x8]
	adrp	x8, #4292608
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x1, [x8, #3528]  // sel chosen
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, La6c4
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1756]
	ldr	x0, [x20, x8]
	adrp	x8, #4292608
	ldr	x21, [x8, #3192]  // sel setText:
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4292608
	ldr	x23, [x8, #3568]  // sel displayName
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, La768
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w25, #0
	mov	w24, #1
	b	La780
La6c4:
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1752]
	ldr	x0, [x20, x8]
	adrp	x8, #4292608
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x25, #4317184
	ldr	x0, [x25, #2608]
	adrp	x8, #4292608
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4292608
	ldr	x24, [x8, #3544]  // sel customText
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, La870
	ldr	x0, [x25, #2608]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	b	La878
La768:
	adrp	x0, #4038656  // str "\u0411\u0443\u0434\u0435\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d \u044d\u0442\u043e\u0442 \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x23, x0
	mov	w24, #0
	mov	w25, #1
La780:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1760]
	ldr	x0, [x20, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w25, La7ac
	mov	x0, x23
	bl	imp_objc_release
La7ac:
	cbz	w24, La7b8
	mov	x0, x23
	bl	imp_objc_release
La7b8:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1752]
	ldr	x1, [x20, x8]
	add	x0, sp, #56
	bl	imp_objc_initWeak
	adrp	x8, #4292608
	ldr	x1, [x8, #3496]  // sel stickerID
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3940352
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2449408
	ldr	d0, [x8, #1600]
	adr	x8, #2120
	nop
	str	d0, [sp, #8]
	adrp	x9, #3940352
	add	x9, x9, #2224
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	mov	x8, sp
	add	x21, x8, #48
	add	x1, sp, #56
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x2, sp
	mov	x0, x19
	mov	w1, #1
	bl	sub_a980
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	b	La934
La870:
	adrp	x21, #4034560  // str "\ud83d\udd25"
	add	x21, x21, #3584
La878:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4292608
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #4038656  // str "|"
	add	x2, x2, #128
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4292608
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1756]
	ldr	x0, [x20, x8]
	adrp	x8, #4292608
	ldr	x24, [x8, #3192]  // sel setText:
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #4038656  // str "\u0411\u0443\u0434\u0435\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d \u0442\u0435\u043a\u0441\u0442"
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4321280
	ldrsw	x8, [x8, #1760]
	ldr	x0, [x20, x8]
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
La934:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	La96c
	mov	x19, x0
La96c:
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b16c CLDStickerPickerVC -collectionView:numberOfItemsInSection: q32@0:8@16q24
CLDStickerPickerVC_collectionView_numberOfItemsInSection__b16c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4288512
	ldr	x1, [x8, #3488]  // sel items
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	add	x20, x0, #1
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function b1b8 CLDStickerPickerVC -collectionView:layout:sizeForItemAtIndexPath: {CGSize=dd}40@0:8@16@24@32
CLDStickerPickerVC_collectionView_layout_sizeForItemAtIndexPath__b1b8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, x2
	adrp	x8, #4288512
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d0, d2, d0
	fmov	d1, #-24.00000000
	fadd	d0, d0, d1
	fmov	d1, #0.25000000
	fmul	d0, d0, d1
	frintm	d0, d0
	mov	v1.16b, v0.16b
	ldp	x29, x30, [sp], #16
	ret

// @function b1fc CLDStickerPickerVC -collectionView:cellForItemAtIndexPath: @32@0:8@16@24
CLDStickerPickerVC_collectionView_cellForItemAtIndexPath__b1fc:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x3
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3576]  // sel dequeueReusableCellWithReuseIdentifier:forIndexPath:
	adrp	x2, #4034560  // str "s"
	add	x2, x2, #64
	mov	x0, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #-24.00000000
	fadd	d8, d2, d0
	adrp	x8, #4288512
	ldr	x1, [x8, #3152]  // sel tick
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d1, #4.00000000
	fmov	d2, #20.00000000
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x22, [x8, #3584]  // sel item
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lb3dc
	adrp	x8, #4288512
	ldr	x1, [x8, #3488]  // sel items
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x2, x0, #1
	adrp	x8, #4288512
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x27, [x8, #3496]  // sel stickerID
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4288512
	ldr	x26, [x8, #2944]  // sel length
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, Lb4cc
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	Lb520
Lb3dc:
	adrp	x8, #4288512
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #4034560  // str "\u0410\u0430"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x1, [x8, #3608]  // sel setUrl:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4288512
	ldr	x1, [x8, #3480]  // sel textChosen
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3616]  // sel setPicked:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x0, #4034560  // str "\u0422\u0435\u043a\u0441\u0442"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	b	Lb724
Lb4cc:
	adrp	x8, #4288512
	ldr	x25, [x8, #3640]  // sel staticURL
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4288512
	ldr	x8, [x8, #3648]  // sel animateURL
	cmp	x0, #0
	csel	x1, x8, x25, eq
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	bl	imp_objc_release
Lb520:
	str	x19, [sp]
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x1, [x8, #3608]  // sel setUrl:
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	add	x0, sp, #56
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #3936256
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2445312
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #548
	nop
	adrp	x9, #3936256
	add	x9, x9, #2272
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x24, x8, #40
	add	x1, sp, #56
	mov	x0, x24
	bl	imp_objc_copyWeak
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #40]
	add	x2, sp, #8
	mov	x0, x22
	mov	w1, #0
	bl	sub_a980
	adrp	x8, #4288512
	ldr	x1, [x8, #3480]  // sel textChosen
	mov	x0, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, Lb5cc
	mov	w19, #0
	mov	w2, #0
	b	Lb638
Lb5cc:
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4313088
	ldr	x0, [x8, #2608]
	adrp	x8, #4288512
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3504]  // sel selectedStickerID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	w19, #1
Lb638:
	adrp	x8, #4288512
	ldr	x1, [x8, #3616]  // sel setPicked:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w19, Lb664
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Lb664:
	adrp	x8, #4288512
	ldr	x27, [x8, #3568]  // sel displayName
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, Lb6ac
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	w28, #0
	mov	w27, #1
	b	Lb6c4
Lb6ac:
	adrp	x0, #4034560  // str "\u0421\u0442\u0438\u043a\u0435\u0440"
	add	x0, x0, #288
	bl	sub_38ac0
	mov	x26, x0
	mov	w27, #0
	mov	w28, #1
Lb6c4:
	mov	x0, x26
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w28, Lb6ec
	mov	x0, x26
	bl	imp_objc_release
Lb6ec:
	ldr	x19, [sp]
	cbz	w27, Lb6fc
	mov	x0, x26
	bl	imp_objc_release
Lb6fc:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_release
Lb724:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue
	b	Lb768
Lb768:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b8b0 CLDStickerPickerVC -collectionView:didSelectItemAtIndexPath: v32@0:8@16@24
CLDStickerPickerVC_collectionView_didSelectItemAtIndexPath__b8b0:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4313088
	ldr	x0, [x8, #2720]
	adrp	x8, #4288512
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x23, [x8, #3584]  // sel item
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x28, #3936256
	ldr	x28, [x28, #768]
	adrp	x26, #2445312
	str	x19, [sp]
	cbz	x0, Lba30
	mov	x19, x26
	adrp	x8, #4288512
	ldr	x1, [x8, #3488]  // sel items
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	sub	x2, x0, #1
	adrp	x8, #4288512
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3496]  // sel stickerID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x27, #4313088
	ldr	x0, [x27, #2608]
	adrp	x8, #4288512
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3704]  // sel setSelectedStickerID:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, #2608]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3672]  // sel setContentType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	Lbbb4
Lba30:
	adrp	x8, #4313088
	ldr	x0, [x8, #2608]
	adrp	x8, #4288512
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #3672]  // sel setContentType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	sub	x0, x29, #104
	mov	x1, x21
	bl	imp_objc_initWeak
	sub	x0, x29, #112
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #4313088
	ldr	x23, [x8, #2728]
	adrp	x0, #4034560  // str "\u0422\u0435\u043a\u0441\u0442 \u043e\u0433\u043e\u043d\u044c\u043a\u0430"
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #4034560  // str "\u0432\u0430\u0440\u0438\u0430\u043d\u0442\u044b \u0447\u0435\u0440\u0435\u0437 |, \u0432\u044b\u0431\u0438\u0440\u0430\u0435\u0442\u0441\u044f \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u044b\u0439"
	add	x0, x0, #352
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4313088
	ldr	x0, [x8, #2568]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4288512
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4030464  // str "streak.text"
	add	x2, x2, #3552
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3936256
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-160]
	mov	x19, x26
	ldr	d0, [x26, #1600]
	stur	d0, [x29, #-152]
	adr	x8, #560
	nop
	adrp	x9, #3936256
	add	x9, x9, #2320
	stp	x8, x9, [x29, #-144]
	sub	x27, x29, #160
	add	x26, x27, #32
	sub	x1, x29, #112
	mov	x0, x26
	bl	imp_objc_copyWeak
	add	x27, x27, #40
	sub	x1, x29, #104
	mov	x0, x27
	bl	imp_objc_copyWeak
	adrp	x8, #4288512
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	sub	x6, x29, #160
	mov	x0, x23
	mov	x2, x21
	mov	x3, x22
	mov	x4, x24
	mov	x5, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_destroyWeak
	mov	x0, x26
	bl	imp_objc_destroyWeak
	sub	x0, x29, #112
	bl	imp_objc_destroyWeak
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
	adrp	x28, #3936256
	ldr	x28, [x28, #768]
Lbbb4:
	add	x22, sp, #144
	adrp	x8, #4288512
	ldr	x1, [x8, #3464]  // sel reloadData
	ldr	x24, [sp]
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #4288512
	ldr	x1, [x8, #3424]  // sel showChoice
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2445312
	ldr	d0, [x8, #1608]
	add	x8, sp, #192
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	adrp	x8, #4317184
	ldrsw	x23, [x8, #1752]
	ldr	x0, [x21, x23]
	ldp	q0, q1, [x22, #48]
	stp	q0, q1, [x22]
	ldr	q0, [x22, #80]
	str	q0, [x22, #32]
	adrp	x8, #4288512
	ldr	x22, [x8, #3712]  // sel setTransform:
	add	x2, sp, #144
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x21, x23]
	cbz	x0, Lbc40
	adrp	x8, #4288512
	ldr	x1, [x8, #3720]  // sel transform
	add	x23, sp, #96
	add	x8, sp, #96
	bl	imp_objc_msgSend
	b	Lbc50
Lbc40:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	add	x23, sp, #96
	str	q0, [sp, #96]
Lbc50:
	adrp	x8, #4317184
	ldrsw	x8, [x8, #1756]
	ldr	x0, [x21, x8]
	ldp	q1, q0, [x23, #16]
	ldr	q2, [x23]
	stp	q2, q1, [sp, #48]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4313088
	ldr	x0, [x8, #2744]
	str	x28, [sp, #8]
	ldr	d0, [x19, #1600]
	adr	x8, #588
	nop
	adrp	x9, #3936256
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x21, [sp, #40]
	adrp	x8, #4288512
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2445312
	ldr	d0, [x8, #1576]
	nop
	ldr	d2, [x8, #1616]
	nop
	ldr	d3, [x8, #1624]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_destroyWeak
	mov	x0, x26
	bl	imp_objc_destroyWeak
	b	Lbd24
	mov	x19, x0
Lbd24:
	sub	x0, x29, #112
	bl	imp_objc_destroyWeak
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function bf7c CLDStickerPickerVC -viewDidDisappear: v20@0:8B16
CLDStickerPickerVC_viewDidDisappear__bf7c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4317184
	ldr	x8, [x8, #1168]
	stp	x0, x8, [sp]
	adrp	x8, #4288512
	ldr	x1, [x8, #3736]  // sel viewDidDisappear:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4288512
	ldr	x20, [x8, #3744]  // sel onDone
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Lc000
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x0, #16]
	blr	x8
	mov	x0, x19
	bl	imp_objc_release
Lc000:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function c04c CLDStickerPickerVC -.cxx_destruct v16@0:8
CLDStickerPickerVC__cxx_destruct_c04c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1776]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1772]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1768]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1760]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1756]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1752]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4313088
	ldrsw	x8, [x8, #1764]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
