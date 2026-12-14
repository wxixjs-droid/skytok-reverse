// @function 16100 CLDReportConsentView -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDReportConsentView_initWithFrame__16100:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #896
	adrp	x8, #3891200
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #4272128
	ldr	x8, [x8, #1184]
	str	x0, [sp, #608]
	str	x8, [sp, #616]
	adrp	x8, #4243456
	ldr	x20, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #608
	mov	x1, x20
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L177b0
	adrp	x8, #4268032
	ldr	x0, [x8, #2640]
	adrp	x8, #4243456
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4243456
	ldr	x21, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x19
	mov	x1, x21
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #4268032
	ldr	x0, [x8, #2744]
	mov	x25, x8
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldrsw	x22, [x8, #1812]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	mov	x1, x21
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #4268032
	ldr	x0, [x8, #2696]
	adrp	x8, #4247552
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2400256
	ldr	d1, [x8, #1656]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x22]
	adrp	x8, #4243456
	ldr	x23, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x2, [x19, x22]
	adrp	x8, #4243456
	ldr	x24, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x24
	str	x24, [sp, #576]
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2744]
	adrp	x8, #4243456
	ldr	x27, [x8, #3184]  // sel new
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldrsw	x9, [x8, #1816]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x21, x9
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x22, x21
	adrp	x8, #4243456
	ldr	x28, [x8, #2984]  // sel layer
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4243456
	ldr	x21, [x8, #2992]  // sel setCornerRadius:
	fmov	d8, #28.00000000
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3891200
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	str	x20, [sp, #600]
	mov	x25, x22
	ldr	x0, [x19, x22]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	str	x1, [sp, #592]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	str	x25, [sp, #360]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #1080]  // sel setMaskedCorners:
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x19, x25]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x20, #4268032
	ldr	x0, [x20, #2744]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #3240]  // sel textMuted
	str	x1, [sp, #536]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	str	x1, [sp, #528]
	adrp	x8, #2400256
	ldr	d0, [x8, #1576]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	str	x23, [sp, #512]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	str	x24, [sp, #568]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #2.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x25, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2744]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #1088]  // sel accentPillBg
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, #4631952216750555136
	fmov	d0, x8
	mov	x23, x21
	str	x21, [sp, #496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x21, x24
	str	x24, [sp, #552]
	mov	x1, x25
	mov	x20, x25
	str	x25, [sp, #584]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4268032
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #4268032
	ldr	x0, [x8, #2664]
	adrp	x8, #4247552
	ldr	x1, [x8, #1096]  // sel imageNamed:
	adrp	x2, #3989504  // str "cld_logo"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x24
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d9, #14.00000000
	mov	x1, x23
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #592]
	ldr	x2, [sp, #600]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x24, [sp, #560]
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #576]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x0, #3989504  // str "\u041f\u043e\u043c\u043e\u0447\u044c \u0438\u0441\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u0441\u0431\u043e\u0438?"
	add	x0, x0, #4000
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3891200
	ldr	x8, [x8, #528]
	ldr	d10, [x8]
	adrp	x8, #4243456
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #26.00000000
	mov	x0, x26
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4243456
	ldr	x22, [x8, #3064]  // sel textPrimary
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4247552
	ldr	x20, [x8, #1104]  // sel label:font:color:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	mov	x3, x25
	mov	x4, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #544]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x0, #3989504  // str "\u0415\u0441\u043b\u0438 SkyTok \u0432\u044b\u043b\u0435\u0442\u0438\u0442 \u0438\u043b\u0438 \u0437\u0430\u0432\u0438\u0441\u043d\u0435\u0442, \u043e\u043d \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443 \u0442\u0435\u0445\u043d\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0441\u043b\u0435\u0434: \u0432\u0435\u0440\u0441\u0438\u0438 \u043c\u043e\u0434\u0430, TikTok \u0438 iOS, \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438 \u0441\u043f\u0438\u0441\u043e\u043a \u0432\u044b\u0437\u043e\u0432\u043e\u0432. \u0411\u0435\u0437 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439, \u0430\u043a\u043a\u0430\u0443\u043d\u0442"
	add	x0, x0, #4032
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4243456
	ldr	x21, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x26
	mov	x1, x21
	str	x21, [sp, #488]
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	mov	x3, x25
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #592]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #3989504  // str "\u0412\u044b\u0431\u043e\u0440 \u043c\u043e\u0436\u043d\u043e \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u043c\u043e\u0434\u0430: \u00ab\u0414\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430\u00bb \u2192 \u00ab\u041e\u0442\u0447\u0451\u0442\u044b \u043e \u0441\u0431\u043e\u044f\u0445\u00bb."
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	ldr	x1, [sp, #536]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	mov	x3, x24
	mov	x4, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #600]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4268032
	ldr	x0, [x8, #2744]
	mov	x23, x27
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldrsw	x27, [x8, #1820]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x22, [x8, #3096]  // sel accentBright
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2400256
	ldr	d0, [x8, #1840]
	ldr	x1, [sp, #528]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x19, x27]
	ldr	x21, [sp, #512]
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d11, #3.00000000
	ldr	x25, [sp, #496]
	mov	x1, x25
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	str	x27, [sp, #520]
	ldr	x1, [sp, #584]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4268032
	ldr	x0, [x8, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldrsw	x24, [x8, #1824]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x24]
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	ldr	x2, [x19, x24]
	ldr	x1, [sp, #576]
	bl	imp_objc_msgSend
	fmov	d0, #15.00000000
	str	x26, [sp, #504]
	mov	x0, x26
	ldr	x1, [sp, #488]
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	ldr	x1, [sp, #536]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3985408  // str ""
	add	x2, x2, #2368
	mov	x0, x19
	mov	x1, x20
	mov	x3, x21
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4272128
	ldrsw	x9, [x8, #1828]
	str	x9, [sp, #536]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #3993600  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"
	add	x0, x0, #0
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4247552
	ldr	x4, [x8, #1112]  // sel allow
	nop
	ldr	x21, [x8, #1120]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #496]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #3993600  // str "\u041d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"
	add	x0, x0, #32
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4247552
	ldr	x4, [x8, #1128]  // sel deny
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #488]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x23, #4268032
	ldr	x0, [x23, #3040]
	bl	imp_objc_alloc
	mov	x21, x0
	stp	x22, x24, [x29, #-144]
	adrp	x8, #4268032
	ldr	x0, [x8, #2592]
	adrp	x8, #4243456
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #144
	mov	x1, x24
	str	x24, [sp, #416]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4247552
	ldr	x20, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldrsw	x9, [x8, #1832]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x25, x9
	str	x9, [sp, #528]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #4247552
	ldr	x22, [x8, #1144]  // sel setAxis:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #4247552
	ldr	x21, [x8, #1152]  // sel setSpacing:
	fmov	d0, #8.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #4247552
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #4247552
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	ldr	x1, [sp, #584]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x23, #3040]
	bl	imp_objc_alloc
	mov	x27, x0
	ldr	x23, [sp, #568]
	ldr	x26, [sp, #552]
	stp	x23, x26, [x29, #-184]
	ldr	x25, [sp, #544]
	ldr	x28, [sp, #592]
	stp	x25, x28, [x29, #-168]
	ldr	x8, [sp, #600]
	stur	x8, [x29, #-152]
	adrp	x8, #4268032
	ldr	x0, [x8, #2592]
	sub	x2, x29, #184
	mov	x1, x24
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4247552
	ldr	x1, [x8, #1160]  // sel setAlignment:
	mov	x0, x27
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #4247552
	ldr	x20, [x8, #1168]  // sel setCustomSpacing:afterView:
	mov	x0, x27
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	fmov	d10, #24.00000000
	mov	x0, x27
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	x2, x26
	bl	imp_objc_msgSend
	fmov	d0, #10.00000000
	mov	x0, x27
	mov	x1, x20
	mov	x2, x25
	mov	x21, x25
	bl	imp_objc_msgSend
	fmov	d0, #18.00000000
	mov	x0, x27
	mov	x1, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #584]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x22, [sp, #360]
	ldr	x0, [x19, x22]
	ldr	x20, [sp, #576]
	mov	x1, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	ldr	x8, [sp, #520]
	ldr	x2, [x19, x8]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	ldr	x8, [sp, #536]
	ldr	x2, [x19, x8]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	ldr	x8, [sp, #528]
	ldr	x2, [x19, x8]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x24, x22
	adrp	x8, #4243456
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #584]
	adrp	x8, #4268032
	ldr	x8, [x8, #2712]
	str	x8, [sp, #344]
	adrp	x8, #4243456
	ldr	x28, [x8, #3400]  // sel widthAnchor
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #480]
	adrp	x8, #4243456
	ldr	x22, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4630263366890291200
	fmov	d0, x8
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #472]
	str	x0, [sp, #624]
	adrp	x8, #4243456
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x23
	mov	x23, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]
	fmov	d0, #4.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]
	str	x0, [sp, #632]
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]
	mov	x8, #4636455816377925632
	fmov	d11, x8
	mov	x1, x22
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]
	str	x0, [sp, #640]
	mov	x0, x26
	mov	x1, x23
	str	x23, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]
	mov	x1, x22
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]
	str	x0, [sp, #648]
	ldr	x20, [sp, #560]
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	mov	x8, #4633078116657397760
	fmov	d11, x8
	mov	x1, x22
	str	x22, [sp, #112]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]
	str	x0, [sp, #656]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]
	mov	x1, x22
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	str	x0, [sp, #664]
	adrp	x8, #4243456
	ldr	x22, [x8, #3384]  // sel centerXAnchor
	mov	x0, x20
	mov	x23, x20
	mov	x1, x22
	str	x22, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #376]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #368]
	adrp	x8, #4243456
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x20
	mov	x22, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]
	str	x0, [sp, #672]
	adrp	x8, #4243456
	ldr	x20, [x8, #3408]  // sel centerYAnchor
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #336]
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #328]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]
	str	x0, [sp, #680]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #312]
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #304]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	str	x0, [sp, #688]
	ldr	x0, [sp, #592]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #288]
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #280]
	mov	x0, x20
	mov	x1, x22
	str	x22, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	str	x0, [sp, #696]
	ldr	x0, [sp, #600]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #264]
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #256]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	str	x0, [sp, #704]
	adrp	x8, #4239360
	ldr	x26, [x8, #3328]  // sel topAnchor
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #240]
	mov	x22, x24
	ldr	x0, [x19, x24]
	mov	x1, x26
	str	x26, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #232]
	adrp	x8, #4239360
	ldr	x21, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #12.00000000
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	str	x0, [sp, #712]
	adrp	x8, #4239360
	ldr	x20, [x8, #3344]  // sel leadingAnchor
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #216]
	ldr	x0, [x19, x24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #208]
	mov	x0, x23
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	str	x0, [sp, #720]
	adrp	x8, #4239360
	ldr	x23, [x8, #3360]  // sel trailingAnchor
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #192]
	ldr	x0, [x19, x24]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #184]
	fmov	d0, #-24.00000000
	mov	x0, x25
	mov	x1, x21
	str	x21, [sp, #576]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	str	x0, [sp, #728]
	ldr	x25, [sp, #520]
	ldr	x0, [x19, x25]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #168]
	adrp	x8, #4239360
	ldr	x1, [x8, #3352]  // sel bottomAnchor
	str	x1, [sp, #512]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #160]
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #736]
	ldr	x0, [x19, x25]
	ldr	x21, [sp, #136]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #144]
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #360]
	mov	x0, x24
	ldr	x26, [sp, #40]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #744]
	ldr	x0, [x19, x25]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	mov	x8, #4639833516098453504
	fmov	d0, x8
	ldr	x22, [sp, #112]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #752]
	ldr	x0, [x19, x25]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	fmov	d0, #6.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	str	x0, [sp, #760]
	ldr	x22, [sp, #536]
	ldr	x0, [x19, x22]
	ldr	x24, [sp, #32]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #96]
	ldr	x0, [x19, x25]
	ldr	x25, [sp, #512]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #520]
	mov	x0, x21
	ldr	x21, [sp, #576]
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #768]
	ldr	x0, [x19, x22]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #80]
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #72]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #776]
	ldr	x0, [x19, x22]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #536]
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #784]
	ldr	x22, [sp, #528]
	ldr	x0, [x19, x22]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #32]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #792]
	ldr	x0, [x19, x22]
	mov	x21, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #8]
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #800]
	ldr	x0, [x19, x21]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #808]
	ldr	x0, [x19, x21]
	ldr	x20, [sp, #512]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #584]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #-16.00000000
	mov	x0, x22
	ldr	x1, [sp, #576]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #816]
	adrp	x8, #4263936
	ldr	x0, [x8, #2592]
	add	x2, sp, #624
	ldr	x1, [sp, #416]
	mov	w3, #25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #344]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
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
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #520]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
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
	ldr	x0, [sp, #352]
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
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	ldr	x0, [sp, #472]
	bl	imp_objc_release
	ldr	x0, [sp, #480]
	bl	imp_objc_release
	adrp	x8, #4268032
	ldrsw	x8, [x8, #1836]
	mov	w9, #3
	str	x9, [x19, x8]
	adrp	x8, #4239360
	ldr	x1, [x8, #3152]  // sel tick
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_retain
	ldr	x0, [sp, #584]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #488]
	bl	imp_objc_release
	ldr	x0, [sp, #496]
	bl	imp_objc_release
	ldr	x0, [sp, #600]
	bl	imp_objc_release
	ldr	x0, [sp, #592]
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	bl	imp_objc_release
	ldr	x0, [sp, #552]
	bl	imp_objc_release
	ldr	x0, [sp, #568]
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
L177b0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3887104
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L177fc
	mov	x0, x19
	add	sp, sp, #896
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L177fc:
	bl	imp___stack_chk_fail

// @function 17800 CLDReportConsentView -label:font:color: @40@0:8@16@24@32
CLDReportConsentView_label_font_color__17800:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x4
	mov	x19, x3
	mov	x20, x2
	adrp	x8, #4263936
	ldr	x21, [x8, #2656]
	adrp	x8, #4239360
	ldr	x22, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4239360
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4239360
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 17904 CLDReportConsentView -button:filled:action: @36@0:8@16B24:28
CLDReportConsentView_button_filled_action__17904:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x4
	mov	x23, x3
	mov	x20, x0
	adrp	x8, #4263936
	ldr	x21, [x8, #2640]
	adrp	x8, #4239360
	ldr	x22, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4263936
	ldr	x0, [x8, #2848]
	adrp	x8, #4243456
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3887104
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4239360
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4243456
	add	x8, x8, #96
	adrp	x9, #4243456
	add	x9, x9, #1176
	cmp	w23, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	adrp	x8, #4243456
	add	x8, x8, #88
	adrp	x9, #4243456
	add	x9, x9, #1088
	csel	x24, x8, x9, ne
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x24]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #26.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3887104
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632515166703976448
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x2, x20
	mov	x3, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 17bac CLDReportConsentView -layoutSubviews v16@0:8
CLDReportConsentView_layoutSubviews_17bac:
	sub	sp, sp, #96
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #1184]
	stp	x0, x8, [sp]
	adrp	x8, #4243456
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4239360
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2396160
	ldr	d0, [x8, #1848]
	adrp	x8, #4268032
	ldrsw	x21, [x8, #1816]
	ldr	x0, [x19, x21]
	fminnm	d8, d2, d0
	adrp	x8, #3887104
	ldr	x8, [x8, #624]
	ldr	d1, [x8, #8]
	adrp	x8, #4243456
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
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d0, d3, d0
	fcmp	d9, d0
	fcsel	d9, d9, d0, mi
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmov	d1, #0.50000000
	fmul	d10, d0, d1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d11, d3, d9
	ldr	x0, [x19, x21]
	adrp	x8, #4243456
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	mov	v6.16b, v8.16b
	mov	v7.16b, v9.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L17cd4
	ldr	x0, [x19, x21]
	adrp	x8, #4239360
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
L17cd4:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #96
	ret

// @function 17cf0 CLDReportConsentView -tick v16@0:8
CLDReportConsentView_tick_17cf0:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #4268032
	ldrsw	x22, [x8, #1836]
	ldr	x8, [x0, x22]
	cmp	x8, #0
	b.le	L17e34
	adrp	x8, #4263936
	ldr	x20, [x8, #2632]
	adrp	x0, #3989504  // str "\u041e\u0442\u0432\u0435\u0442\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0447\u0435\u0440\u0435\u0437 %ld \u0441"
	add	x0, x0, #64
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, x22]
	adrp	x9, #4243456
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldrsw	x8, [x8, #1828]
	ldr	x0, [x19, x8]
	adrp	x8, #4239360
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [x19, x22]
	sub	x8, x8, #1
	str	x8, [x19, x22]
	adrp	x8, #4268032
	ldrsw	x20, [x8, #1840]
	ldr	x8, [x19, x20]
	cbnz	x8, L17ec0
	adrp	x8, #4263936
	ldr	x0, [x8, #2976]
	adrp	x8, #4239360
	ldr	x3, [x8, #3152]  // sel tick
	adrp	x8, #4243456
	ldr	x1, [x8, #1224]  // sel scheduledTimerWithTimeInterval:target:selector:userInfo:repeats:
	fmov	d0, #1.00000000
	mov	x2, x19
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3887104
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #2396160
	ldr	d0, [x8, #1600]
	adr	x8, #324
	nop
	str	d0, [sp, #24]
	adrp	x9, #3887104
	add	x9, x9, #2368
	stp	x8, x9, [sp, #32]
	str	x19, [sp, #48]
	adrp	x0, #3887104
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	b	L17ec0
L17e34:
	adrp	x8, #4268032
	ldrsw	x20, [x8, #1840]
	ldr	x0, [x19, x20]
	adrp	x8, #4243456
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #4263936
	ldr	x0, [x8, #2744]
	adrp	x8, #3887104
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x8, #2396160
	ldr	d0, [x8, #1600]
	adr	x8, #96
	nop
	adrp	x9, #3887104
	add	x9, x9, #2368
	str	d0, [sp, #64]
	stp	x8, x9, [sp, #72]
	str	x19, [sp, #88]
	adrp	x8, #4243456
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #56
	bl	imp_objc_msgSend
	adrp	x8, #4268032
	ldrsw	x8, [x8, #1832]
	ldr	x0, [x19, x8]
	adrp	x8, #4243456
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #1
	bl	imp_objc_msgSend
L17ec0:
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 18034 CLDReportConsentView -answer: v20@0:8B16
CLDReportConsentView_answer__18034:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x19, x0
	adrp	x23, #4259840
	ldr	x0, [x23, #2568]
	adrp	x8, #4235264
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4259840
	ldr	x0, [x8, #2576]
	adrp	x8, #4235264
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3981312  // str "privacy.autoReports"
	add	x3, x3, #2528
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3985408  // str "reports.asked"
	add	x3, x3, #96
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4259840
	ldr	x0, [x8, #2744]
	adrp	x8, #3883008
	ldr	x8, [x8, #768]
	stp	x19, x8, [sp, #32]
	adrp	x9, #2392064
	ldr	d0, [x9, #1600]
	str	d0, [sp, #48]
	adr	x9, #100
	nop
	adrp	x10, #3883008
	add	x10, x10, #2368
	stp	x9, x10, [sp, #56]
	str	x19, [sp, #72]
	str	x8, [sp]
	adr	x8, #224
	nop
	adrp	x9, #3883008
	add	x9, x9, #3584
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	adrp	x8, #4239360
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret

// @function 1822c CLDReportConsentView -allow v16@0:8
CLDReportConsentView_allow_1822c:
	adrp	x8, #4239360
	ldr	x1, [x8, #1264]  // sel answer:
	mov	w2, #1
	b	imp_objc_msgSend

// @function 1823c CLDReportConsentView -deny v16@0:8
CLDReportConsentView_deny_1823c:
	adrp	x8, #4239360
	ldr	x1, [x8, #1264]  // sel answer:
	mov	w2, #0
	b	imp_objc_msgSend

// @function 1824c CLDReportConsentView -didMoveToWindow v16@0:8
CLDReportConsentView_didMoveToWindow_1824c:
	sub	sp, sp, #192
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x8, #4263936
	ldr	x8, [x8, #1184]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #4239360
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4239360
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L18380
	adrp	x8, #4239360
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1812]
	ldr	x0, [x19, x8]
	adrp	x8, #4239360
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldrsw	x20, [x8, #1816]
	ldr	x0, [x19, x20]
	adrp	x8, #4235264
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v1.16b, v3.16b
	sub	x8, x29, #80
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x19, x20]
	ldp	q0, q1, [x29, #-80]
	stp	q0, q1, [sp, #48]
	ldur	q0, [x29, #-48]
	str	q0, [sp, #80]
	adrp	x8, #4235264
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	adrp	x8, #4259840
	ldr	x0, [x8, #2744]
	adrp	x8, #3883008
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2392064
	ldr	d0, [x8, #1600]
	adr	x8, #92
	nop
	adrp	x9, #3883008
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #4235264
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2392064
	ldr	d0, [x8, #1576]
	nop
	ldr	d2, [x8, #1672]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
L18380:
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	add	sp, sp, #192
	ret

// @function 1840c CLDReportConsentView -.cxx_destruct v16@0:8
CLDReportConsentView__cxx_destruct_1840c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1840]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1832]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1828]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1824]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1820]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1816]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4263936
	ldrsw	x8, [x8, #1812]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
