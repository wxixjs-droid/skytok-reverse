// @function 6505c CLDTimeWheel +showFrom:done: v32@0:8@16@?24
CLDTimeWheel_class_showFrom_done__6505c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x3
	mov	x19, x2
	adrp	x8, #3567616
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #3944448
	ldr	x21, [x8, #3664]
	adrp	x8, #3919872
	ldr	x22, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3919872
	ldr	x1, [x8, #3768]  // sel sheetPresentationController
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3944448
	ldr	x0, [x8, #2760]
	adrp	x8, #3919872
	ldr	x1, [x8, #3776]  // sel mediumDetent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp]
	adrp	x8, #3944448
	ldr	x0, [x8, #2592]
	adrp	x8, #3919872
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #3792]  // sel setDetents:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x1, [x8, #3800]  // sel setPrefersGrabberVisible:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3919872
	ldr	x1, [x8, #3808]  // sel setPreferredCornerRadius:
	fmov	d0, #28.00000000
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #3567616
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L65204
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret
L65204:
	bl	imp___stack_chk_fail

// @function 65208 CLDTimeWheel -viewDidLoad v16@0:8
CLDTimeWheel_viewDidLoad_65208:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #784
	mov	x19, x0
	adrp	x8, #3567616
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #3948544
	ldr	x8, [x8, #1368]
	stp	x0, x8, [sp, #472]
	adrp	x8, #3919872
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #472
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3944448
	ldr	x0, [x8, #2640]
	adrp	x8, #3919872
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3944448
	ldr	x0, [x8, #2608]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	adrp	x8, #3919872
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L652cc
	mov	w23, #0
	mov	x21, x20
	b	L652f0
L652cc:
	adrp	x8, #3944448
	ldr	x0, [x8, #2696]
	adrp	x8, #3928064
	ldr	x1, [x8, #2520]  // sel systemBackgroundColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w23, #1
L652f0:
	adrp	x8, #3919872
	ldr	x24, [x8, #3176]  // sel view
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #392]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L65338
	mov	x0, x21
	bl	imp_objc_release
L65338:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #2656]
	adrp	x8, #3919872
	ldr	x27, [x8, #3184]  // sel new
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x0, #3686400  // str "\u0412\u0440\u0435\u043c\u044f \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0438\u044f"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3919872
	ldr	x21, [x8, #3192]  // sel setText:
	mov	x0, x25
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3567616
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #3919872
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3919872
	ldr	x28, [x8, #3056]  // sel setFont:
	mov	x0, x25
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x20, [x8, #3064]  // sel textPrimary
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3919872
	ldr	x22, [x8, #3072]  // sel setTextColor:
	str	x25, [sp, #376]
	mov	x0, x25
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #2656]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x0, #3686400  // str "\u041b\u044e\u0431\u043e\u0435 \u0432\u0440\u0435\u043c\u044f \u2014 \u0441\u0440\u0430\u0437\u0443, \u043a\u0430\u043a \u0441\u0435\u0440\u0438\u044f \u0436\u0434\u0451\u0442 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x25
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #3567616
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #3919872
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x26
	str	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	str	x28, [sp, #312]
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	mov	x28, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #3232]
	mov	x26, x27
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2528]  // sel setAny:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x22, [x8, #3096]  // sel accentBright
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x21, [x8, #2536]  // sel any
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3928064
	ldr	x1, [x8, #2544]  // sel anyTime
	ldr	x23, [sp, #360]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	str	x21, [sp, #336]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x3, [x8, #2552]  // sel anyChanged
	adrp	x8, #3923968
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	str	x1, [sp, #304]
	mov	x2, x19
	str	x3, [sp, #328]
	mov	w4, #4096
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #3672]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2560]  // sel setPicker:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3928064
	ldr	x21, [x8, #2568]  // sel picker
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2576]  // sel setDatePickerMode:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2584]  // sel setPreferredDatePickerStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #3392]
	adrp	x8, #3928064
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #3678208  // str "ru_RU"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #128]  // sel setLocale:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	str	x21, [sp, #384]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2592]  // sel setMinuteInterval:
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #3680]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2600]  // sel scheduledHour
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2608]  // sel setHour:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #3928064
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2624]  // sel setMinute:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #3944448
	ldr	x0, [x8, #3400]
	adrp	x8, #3928064
	ldr	x1, [x8, #152]  // sel currentCalendar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2632]  // sel dateFromComponents:
	str	x26, [sp, #320]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x28, [sp, #368]
	cbz	x0, L657fc
	mov	w23, #0
	mov	x27, x26
	b	L65820
L657fc:
	adrp	x8, #3944448
	ldr	x0, [x8, #2872]
	adrp	x8, #3923968
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w23, #1
L65820:
	mov	x0, x19
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2640]  // sel setDate:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w23, L6585c
	mov	x0, x27
	bl	imp_objc_release
L6585c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #368]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x0, [x8, #2848]
	adrp	x8, #3923968
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x0, #3665920  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x26
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3567616
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	fmov	d0, #17.00000000
	mov	x0, x23
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #312]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3923968
	ldr	x1, [x8, #96]  // sel controlOnFg
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L659b8
	adrp	x8, #3923968
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x26
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L659f8
L659b8:
	adrp	x8, #3944448
	ldr	x0, [x8, #2696]
	adrp	x8, #3923968
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x26
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L659f8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3923968
	ldr	x1, [x8, #88]  // sel controlOn
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L65a34
	mov	x0, x26
	ldr	x1, [sp, #392]
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L65a64
L65a34:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	ldr	x1, [sp, #392]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L65a64:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #24.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3567616
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3928064
	ldr	x3, [x8, #2648]  // sel okTapped
	mov	x0, x26
	ldr	x1, [sp, #304]
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #400]
	ldr	x8, [sp, #376]
	str	x8, [sp, #600]
	str	x25, [sp, #352]
	str	x25, [sp, #608]
	mov	x0, x19
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #616]
	mov	x0, x19
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #624]
	str	x26, [sp, #344]
	str	x26, [sp, #632]
	adrp	x8, #3944448
	ldr	x0, [x8, #2592]
	adrp	x8, #3919872
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #600
	str	x1, [sp, #296]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #400
	sub	x3, x29, #256
	mov	x0, x20
	str	x1, [sp, #392]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L65c60
	mov	x22, x0
	ldr	x8, [sp, #416]
	ldr	x23, [x8]
L65bc4:
	mov	x21, #0
	adrp	x8, #3919872
	ldr	x25, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	nop
	ldr	x26, [x8, #3032]
L65bd8:
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L65bf0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L65bf0:
	ldr	x8, [sp, #408]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x22
	b.lo	L65bd8
	add	x2, sp, #400
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #392]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L65bc4
L65c60:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x8, [x8, #2712]
	str	x8, [sp, #224]
	adrp	x8, #3919872
	ldr	x26, [x8, #3328]  // sel topAnchor
	ldr	x20, [sp, #376]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #312]
	mov	x0, x22
	mov	x1, x26
	str	x26, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #304]
	adrp	x8, #3919872
	ldr	x24, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d8, #22.00000000
	mov	x0, x23
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	str	x0, [sp, #488]
	adrp	x8, #3919872
	ldr	x25, [x8, #3344]  // sel leadingAnchor
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #280]
	mov	x0, x22
	str	x22, [sp, #392]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #272]
	mov	x0, x21
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	str	x0, [sp, #496]
	ldr	x27, [sp, #352]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #256]
	adrp	x8, #3919872
	ldr	x28, [x8, #3352]  // sel bottomAnchor
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #248]
	fmov	d0, #14.00000000
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	str	x0, [sp, #504]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #232]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #216]
	mov	x0, x20
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #512]
	adrp	x8, #3919872
	ldr	x1, [x8, #3360]  // sel trailingAnchor
	mov	x0, x27
	mov	x20, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #192]
	mov	x0, x19
	ldr	x23, [sp, #336]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #184]
	fmov	d0, #-12.00000000
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	str	x0, [sp, #520]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	adrp	x8, #3919872
	ldr	x21, [x8, #3408]  // sel centerYAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #160]
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #152]
	adrp	x8, #3919872
	ldr	x26, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	str	x0, [sp, #528]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x20, [sp, #48]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #136]
	ldr	x22, [sp, #392]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #128]
	fmov	d9, #-22.00000000
	mov	x0, x21
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	str	x0, [sp, #536]
	mov	x0, x19
	ldr	x23, [sp, #384]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	ldr	x20, [sp, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #104]
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #96]
	fmov	d10, #6.00000000
	mov	x0, x21
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #544]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	adrp	x8, #3915776
	ldr	x21, [x8, #3384]  // sel centerXAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #72]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #64]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	str	x0, [sp, #552]
	ldr	x21, [sp, #344]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #40]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	adrp	x8, #3923968
	ldr	x1, [x8, #1920]  // sel constraintGreaterThanOrEqualToAnchor:constant:
	mov	x0, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #560]
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #8]
	fmov	d0, #-14.00000000
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp]
	str	x0, [sp, #568]
	mov	x0, x21
	mov	x23, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	mov	x20, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #576]
	mov	x0, x23
	ldr	x27, [sp, #48]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #584]
	adrp	x8, #3915776
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632233691727265792
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #592]
	adrp	x8, #3940352
	ldr	x0, [x8, #2592]
	add	x2, sp, #488
	ldr	x1, [sp, #296]
	mov	w3, #14
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #224]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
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
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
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
	ldr	x0, [sp, #336]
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
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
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
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3563520
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L6648c
	add	sp, sp, #784
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L6648c:
	bl	imp___stack_chk_fail

// @function 66490 CLDTimeWheel -anyChanged v16@0:8
CLDTimeWheel_anyChanged_66490:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x0, [x8, #2744]
	adrp	x8, #3563520
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2072576
	ldr	d0, [x8, #1600]
	adr	x8, #216
	nop
	adrp	x9, #3563520
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #3919872
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #8
	bl	imp_objc_msgSend
	adrp	x8, #3923968
	ldr	x1, [x8, #2536]  // sel any
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	eor	w21, w0, #0x1
	adrp	x8, #3923968
	ldr	x1, [x8, #2568]  // sel picker
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x0, [x8, #2720]
	adrp	x8, #3915776
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3915776
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 66634 CLDTimeWheel -okTapped v16@0:8
CLDTimeWheel_okTapped_66634:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	adrp	x8, #3940352
	ldr	x0, [x8, #2608]
	adrp	x8, #3915776
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3940352
	ldr	x0, [x8, #3400]
	adrp	x8, #3923968
	ldr	x1, [x8, #152]  // sel currentCalendar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2568]  // sel picker
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3919872
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2656]  // sel components:fromDate:
	mov	x0, x22
	mov	w2, #96
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3923968
	ldr	x22, [x8, #2536]  // sel any
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3919872
	ldr	x23, [x8, #2792]  // sel isOn
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w25, #0, L66780
	adrp	x8, #3923968
	ldr	x1, [x8, #2664]  // sel hour
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2672]  // sel minute
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2680]  // sel setScheduledHour:minute:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
L66780:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3923968
	ldr	x1, [x8, #2688]  // sel setAnyTime:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3919872
	ldr	x1, [x8, #120]  // sel done
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3563520
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2072576
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	adrp	x9, #3629056
	add	x9, x9, #2752
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #3919872
	ldr	x22, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	bl	imp_objc_retain
	mov	x23, x0
	add	x3, sp, #8
	mov	x0, x20
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function 668dc CLDTimeWheel -.cxx_destruct v16@0:8
CLDTimeWheel__cxx_destruct_668dc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3944448
	ldrsw	x8, [x8, #2460]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3944448
	ldrsw	x8, [x8, #2456]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3944448
	ldrsw	x8, [x8, #2452]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
