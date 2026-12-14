// @function 2e664 CLDPromoAdminViewController -init @16@0:8
CLDPromoAdminViewController_init_2e664:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4173824
	ldr	x8, [x8, #1224]
	stp	x0, x8, [sp]
	adrp	x8, #4149248
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x0, sp
	mov	w2, #2
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 2e69c CLDPromoAdminViewController -viewDidLoad v16@0:8
CLDPromoAdminViewController_viewDidLoad_2e69c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4173824
	ldr	x8, [x8, #1224]
	stp	x0, x8, [sp]
	adrp	x8, #4145152
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4169728
	ldr	x0, [x8, #2640]
	adrp	x8, #4145152
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3899392  // str "\u041f\u0440\u043e\u043c\u043e\u043a\u043e\u0434\u044b"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4145152
	ldr	x1, [x8, #3112]  // sel bg
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4149248
	ldr	x22, [x8, #2384]  // sel tableView
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x1, [x8, #2392]  // sel hairline
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #2400]  // sel setSeparatorColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4169728
	ldr	x0, [x8, #3272]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #4169728
	ldr	x0, [x8, #2664]
	adrp	x8, #4145152
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #3895296  // str "plus.circle.fill"
	add	x2, x2, #3584
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4149248
	ldr	x5, [x8, #3704]  // sel create
	nop
	ldr	x1, [x8, #3224]
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3048]  // sel navigationItem
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3712]  // sel setRightBarButtonItem:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4169728
	ldr	x0, [x8, #3264]
	adrp	x8, #4145152
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #3088]  // sel setRefreshControl:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x1, [x8, #3096]  // sel refreshControl
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4149248
	ldr	x22, [x8, #3720]  // sel load
	nop
	ldr	x1, [x8, #80]
	mov	x2, x19
	mov	x3, x22
	mov	w4, #4096
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 2e920 CLDPromoAdminViewController -load v16@0:8
CLDPromoAdminViewController_load_2e920:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x0, #3899392  // str "\u0437\u0430\u0433\u0440\u0443\u0436\u0430\u044e\u2026"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4173824
	ldrsw	x9, [x8, #1904]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #3792896
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2301952
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #132
	nop
	adrp	x9, #3796992
	add	x9, x9, #1008
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #3899392  // str "GET"
	add	x0, x0, #3968
	adrp	x1, #3899392  // str "/promo.json"
	add	x1, x1, #4000
	mov	x3, sp
	mov	x2, #0
	bl	sub_21a9d8
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2eeb0 CLDPromoAdminViewController -tableView:numberOfRowsInSection: q32@0:8@16q24
CLDPromoAdminViewController_tableView_numberOfRowsInSection__2eeb0:
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1904]
	ldr	x8, [x0, x8]
	cbz	x8, L2eec8
	mov	w0, #1
	ret
L2eec8:
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1908]
	ldr	x0, [x0, x8]
	adrp	x8, #4145152
	ldr	x1, [x8, #3520]  // sel count
	b	imp_objc_msgSend

// @function 2eee0 CLDPromoAdminViewController -tableView:titleForFooterInSection: @32@0:8@16q24
CLDPromoAdminViewController_tableView_titleForFooterInSection__2eee0:
	adrp	x0, #3903488  // str "\u041d\u0430\u0436\u043c\u0438 \u043d\u0430 \u043a\u043e\u0434 \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0438\u043b\u0438 \u043e\u0442\u043e\u0437\u0432\u0430\u0442\u044c. \u00ab+\u00bb \u0441\u0432\u0435\u0440\u0445\u0443 \u2014 \u043d\u043e\u0432\u044b\u0439 \u043a\u043e\u0434."
	add	x0, x0, #64
	b	sub_38ac0

// @function 2eeec CLDPromoAdminViewController -describe: @24@0:8@16
CLDPromoAdminViewController_describe__2eeec:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x0, x2
	adrp	x8, #3792896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x22, #4169728
	ldr	x0, [x22, #2784]
	adrp	x8, #4145152
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4149248
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3903488  // str "fake"
	add	x2, x2, #96
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4169728
	ldr	x0, [x8, #2584]
	adrp	x8, #4145152
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4145152
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x26, #4145152
	tbz	w0, #0, L2f024
	adrp	x2, #3903488  // str "fake"
	add	x2, x2, #96
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x28, L2f02c
	adrp	x2, #3891200  // str "kind"
	add	x2, x2, #2688
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4149248
	ldr	x1, [x8, #904]  // sel isEqual:
	adrp	x2, #3899392  // str "screamer"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	tbz	w0, #0, L2f390
	adrp	x0, #3899392  // str "\u0444\u0435\u0439\u043a: \u0441\u043a\u0440\u0438\u043c\u0435\u0440"
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
	b	L2f3a0
L2f024:
	mov	x0, x23
	bl	imp_objc_release
L2f02c:
	ldr	x0, [x22, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x2, #3891200  // str "badges"
	add	x2, x2, #3648
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x0, [x8, #2592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	stp	x25, x24, [sp, #24]
	str	x27, [sp, #16]
	str	x22, [sp, #96]
	tbz	w0, #0, L2f0c0
	adrp	x2, #3891200  // str "badges"
	add	x2, x2, #3648
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L2f0d0
L2f0c0:
	adrp	x8, #3788800
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
L2f0d0:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2f2e4
	mov	x28, x0
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	adrp	x21, #3891200  // str "nickgrad"
	add	x21, x21, #3680
L2f114:
	mov	x26, #0
	adrp	x8, #4141056
	ldr	x19, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #4145152
	ldr	x9, [x8, #520]  // sel hasPrefix:
	adrp	x8, #4141056
	ldr	x8, [x8, #2720]  // sel shared
	stp	x8, x9, [sp, #80]
	adrp	x8, #4145152
	ldr	x9, [x8, #2496]  // sel badgeForID:
	nop
	ldr	x8, [x8, #2504]
	stp	x8, x9, [sp, #64]
	adrp	x8, #4141056
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #104]
	adrp	x8, #4145152
	ldr	x9, [x8, #544]  // sel substringFromIndex:
	adrp	x8, #4141056
	ldr	x8, [x8, #3912]  // sel stringByAppendingString:
	stp	x8, x9, [sp, #48]
L2f168:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L2f180
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2f180:
	ldr	x8, [sp, #120]
	ldr	x24, [x8, x26, lsl #3]
	mov	x0, x24
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L2f1c4
	adrp	x0, #3899392  // str "\u0441\u0432\u043e\u0439 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldp	x0, x1, [sp, #96]
	mov	x2, x27
	bl	imp_objc_msgSend
	b	L2f2b0
L2f1c4:
	mov	x22, x21
	mov	x21, x20
	mov	x0, x24
	ldr	x1, [sp, #88]
	adrp	x2, #3891200  // str "frame:"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	tbz	w0, #0, L2f240
	adrp	x0, #3899392  // str "\u0440\u0430\u043c\u043a\u0430 "
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	ldr	x1, [sp, #56]
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	x0, x1, [sp, #96]
	mov	x2, x23
	b	L2f294
L2f240:
	adrp	x8, #4165632
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x2, x24, x0, eq
	ldp	x0, x1, [sp, #96]
L2f294:
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
	mov	x21, x22
L2f2b0:
	mov	x0, x27
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, x28
	b.lo	L2f168
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L2f114
L2f2e4:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x1, [x8, #3520]  // sel count
	ldr	x28, [sp, #96]
	mov	x0, x28
	bl	imp_objc_msgSend
	cbz	x0, L2f34c
	adrp	x26, #4141056
	ldr	x1, [x26, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3899392  // str ", "
	add	x2, x2, #288
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x23, [x8, #3936]  // sel addObject:
	ldr	x25, [sp, #24]
	mov	x0, x25
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x24, [sp, #32]
	b	L2f388
L2f34c:
	adrp	x0, #3899392  // str "\u0431\u0435\u0437 \u0437\u043d\u0430\u0447\u043a\u043e\u0432"
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x23, [x8, #3936]  // sel addObject:
	ldr	x25, [sp, #24]
	mov	x0, x25
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x24, [sp, #32]
	adrp	x26, #4141056
L2f388:
	ldr	x27, [sp, #16]
	b	L2f3c8
L2f390:
	adrp	x0, #3899392  // str "\u0444\u0435\u0439\u043a: \u0442\u0435\u043a\u0441\u0442"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
L2f3a0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4141056
	ldr	x23, [x8, #3936]  // sel addObject:
	mov	x0, x25
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L2f3c8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x2, #3899392  // str "uses"
	add	x2, x2, #352
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4141056
	ldr	x21, [x8, #2824]  // sel integerValue
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #3899392  // str "used"
	add	x2, x2, #384
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x22, [x8, #2632]
	cbz	x19, L2f47c
	adrp	x0, #3899392  // str "%ld \u0438\u0437 %ld"
	add	x0, x0, #416
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp, #8]
	b	L2f49c
L2f47c:
	adrp	x0, #3899392  // str "%ld \u0440\u0430\u0437"
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
L2f49c:
	str	x21, [sp]
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #3899392  // str "revoked"
	add	x2, x2, #480
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L2f540
	adrp	x0, #3899392  // str "\u043e\u0442\u043e\u0437\u0432\u0430\u043d"
	add	x0, x0, #512
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L2f540:
	ldr	x1, [x26, #3904]
	adrp	x2, #3895296  // str " \u00b7 "
	add	x2, x2, #2880
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3788800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2f5ac
	mov	x0, x19
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	b	imp_objc_autoreleaseReturnValue
L2f5ac:
	bl	imp___stack_chk_fail

// @function 2f5b0 CLDPromoAdminViewController -tableView:cellForRowAtIndexPath: @32@0:8@16@24
CLDPromoAdminViewController_tableView_cellForRowAtIndexPath__2f5b0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x2
	mov	x22, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x20, [x8, #2640]
	adrp	x8, #4141056
	ldr	x23, [x8, #2720]  // sel shared
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #2544]  // sel dequeueReusableCellWithIdentifier:
	adrp	x2, #3899392  // str "p"
	add	x2, x2, #544
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, L2f658
	mov	x0, x23
	bl	imp_objc_retain
	b	L2f67c
L2f658:
	adrp	x8, #4165632
	ldr	x0, [x8, #3064]
	bl	imp_objc_alloc
	adrp	x8, #4145152
	ldr	x1, [x8, #2552]  // sel initWithStyle:reuseIdentifier:
	adrp	x3, #3899392  // str "p"
	add	x3, x3, #544
	mov	w2, #3
	bl	imp_objc_msgSend
L2f67c:
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4145152
	ldr	x24, [x8, #2560]  // sel textLabel
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4141056
	ldr	x26, [x8, #3072]  // sel setTextColor:
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4141056
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4145152
	ldr	x23, [x8, #2568]  // sel detailTextLabel
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4169728
	ldrsw	x8, [x8, #1904]
	ldr	x25, [x22, x8]
	cbz	x25, L2f894
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4141056
	ldr	x22, [x8, #3192]  // sel setText:
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3788800
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #4141056
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4145152
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L2fa94
L2f894:
	adrp	x8, #4169728
	ldrsw	x8, [x8, #1908]
	ldr	x25, [x22, x8]
	adrp	x8, #4145152
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4169728
	ldrsw	x8, [x8, #1912]
	ldr	x0, [x22, x8]
	adrp	x8, #4145152
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x28
	mov	x2, x25
	str	x25, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x19, [sp, #8]
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x27, [x8, #3192]  // sel setText:
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x0, [x8, #3112]
	adrp	x8, #3788800
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4145152
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x2, #3899392  // str "revoked"
	add	x2, x2, #480
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #2297856
	ldr	d0, [x8, #1656]
	fmov	d1, #1.00000000
	fcsel	d8, d0, d1, ne
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4145152
	ldr	x1, [x8, #3744]  // sel describe:
	mov	x0, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #8]
	bl	imp_objc_release
	adrp	x8, #4145152
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x21
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
L2fa94:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 2facc CLDPromoAdminViewController -tableView:didSelectRowAtIndexPath: v32@0:8@16@24
CLDPromoAdminViewController_tableView_didSelectRowAtIndexPath__2facc:
	sub	sp, sp, #256
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x20, x3
	mov	x21, x0
	adrp	x8, #3788800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #2824]  // sel deselectRowAtIndexPath:animated:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #4169728
	ldrsw	x8, [x8, #1904]
	ldr	x8, [x21, x8]
	cbnz	x8, L2fd70
	adrp	x8, #4169728
	ldrsw	x8, [x8, #1908]
	ldr	x22, [x21, x8]
	adrp	x8, #4145152
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x0, sp, #88
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #4165632
	ldr	x8, [x8, #2728]
	str	x8, [sp, #32]
	adrp	x8, #4169728
	ldrsw	x8, [x8, #1912]
	ldr	x0, [x21, x8]
	adrp	x8, #4145152
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4145152
	ldr	x1, [x8, #3744]  // sel describe:
	mov	x0, x21
	str	x2, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	adrp	x0, #3899392  // str "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"
	add	x0, x0, #576
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	str	x0, [sp, #120]
	adrp	x0, #3899392  // str "\u041e\u0442\u043e\u0437\u0432\u0430\u0442\u044c"
	add	x0, x0, #608
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #128]
	adrp	x0, #3899392  // str "\u041e\u0442\u043e\u0437\u0432\u0430\u0442\u044c \u0438 \u0437\u0430\u0431\u0440\u0430\u0442\u044c \u0432\u044b\u0434\u0430\u043d\u043d\u043e\u0435"
	add	x0, x0, #640
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x28, x0
	str	x0, [sp, #136]
	adrp	x24, #4165632
	ldr	x0, [x24, #2592]
	adrp	x8, #4141056
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #120
	mov	x1, x22
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3895296  // str "doc.on.doc"
	add	x8, x8, #64
	adrp	x9, #3899392  // str "xmark.circle"
	add	x9, x9, #672
	stp	x8, x9, [sp, #96]
	adrp	x8, #3899392  // str "arrow.uturn.backward.circle"
	add	x8, x8, #704
	str	x8, [sp, #112]
	ldr	x0, [x24, #2592]
	add	x2, sp, #96
	mov	x1, x22
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3788800
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #2297856
	ldr	d0, [x8, #1600]
	str	d0, [sp, #48]
	adr	x8, #308
	nop
	adrp	x9, #3792896
	add	x9, x9, #336
	stp	x8, x9, [sp, #56]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #72]
	add	x26, sp, #40
	add	x22, x26, #40
	add	x1, sp, #88
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4145152
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x26, [sp]
	ldr	x0, [sp, #32]
	mov	x2, x21
	mov	x3, x25
	ldr	x21, [sp, #16]
	mov	x4, x21
	mov	x5, x23
	mov	x6, x24
	mov	w7, #2
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	add	x0, sp, #88
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_release
L2fd70:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3788800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2fdb8
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	add	sp, sp, #256
	ret
L2fdb8:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	b	L2fdd0
	mov	x19, x0
L2fdd0:
	add	x0, sp, #88
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 30080 CLDPromoAdminViewController -create v16@0:8
CLDPromoAdminViewController_create_30080:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x20, x0
	adrp	x8, #3784704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	add	x0, sp, #48
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4161536
	ldr	x21, [x8, #2728]
	adrp	x0, #3895296  // str "\u041d\u043e\u0432\u044b\u0439 \u043f\u0440\u043e\u043c\u043e\u043a\u043e\u0434"
	add	x0, x0, #800
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3895296  // str "\u0417\u043d\u0430\u0447\u043a\u0438"
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
	adrp	x0, #3895296  // str "\u0424\u0435\u0439\u043a: \u0441\u043a\u0440\u0438\u043c\u0435\u0440 \u043a\u043e\u043d\u0430\u0442\u044b"
	add	x0, x0, #864
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #88]
	adrp	x0, #3895296  // str "\u0424\u0435\u0439\u043a: \u0442\u0435\u043a\u0441\u0442 \u0438 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"
	add	x0, x0, #896
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #96]
	adrp	x27, #4161536
	ldr	x0, [x27, #2592]
	adrp	x8, #4136960
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	x1, x26
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3895296  // str "seal"
	add	x8, x8, #928
	adrp	x9, #3895296  // str "exclamationmark.triangle"
	add	x9, x9, #960
	stp	x8, x9, [sp, #56]
	adrp	x8, #3895296  // str "text.bubble"
	add	x8, x8, #992
	str	x8, [sp, #72]
	ldr	x0, [x27, #2592]
	add	x2, sp, #56
	mov	x1, x26
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3784704
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2293760
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #248
	nop
	adrp	x9, #3788800
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x28, sp, #8
	add	x26, x28, #32
	add	x1, sp, #48
	mov	x0, x26
	bl	imp_objc_copyWeak
	adrp	x8, #4141056
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x28, [sp]
	mov	x0, x21
	mov	x2, x20
	mov	x3, x19
	mov	x4, #0
	mov	x5, x25
	mov	x6, x27
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-88]
	adrp	x9, #3784704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L3027c
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L3027c:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	b	L30294
	mov	x19, x0
L30294:
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 30414 CLDPromoAdminViewController -pickBadges v16@0:8
CLDPromoAdminViewController_pickBadges_30414:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #704
	str	x0, [sp, #24]
	add	x21, sp, #192
	adrp	x8, #3784704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	adrp	x20, #4161536
	ldr	x0, [x20, #2784]
	adrp	x8, #4136960
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x20, #2784]
	str	x19, [sp, #16]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [x21, #64]
	stp	q0, q0, [x21, #96]
	adrp	x8, #4161536
	ldr	x0, [x8, #2928]
	adrp	x8, #4136960
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x1, [x8, #2480]  // sel catalogIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4136960
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	sub	x3, x29, #248
	str	x20, [sp, #64]
	mov	x0, x20
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x26, [sp, #72]
	cbz	x0, L30634
	mov	x27, x0
	ldr	x8, [sp, #272]
	ldr	x28, [x8]
	adrp	x24, #3895296  // str "owner"
	add	x24, x24, #1024
L30520:
	mov	x22, #0
	adrp	x8, #4136960
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x23, [x8, #3936]
	adrp	x8, #4141056
	ldr	x9, [x8, #2496]  // sel badgeForID:
	nop
	ldr	x8, [x8, #2504]
	stp	x8, x9, [sp, #48]
L30548:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L30560
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L30560:
	ldr	x8, [sp, #264]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L30604
	mov	x0, x26
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4161536
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x0, #0
	csel	x2, x19, x0, eq
	ldr	x0, [sp, #80]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x26, [sp, #72]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L30604:
	add	x22, x22, #1
	cmp	x22, x27
	b.lo	L30548
	add	x2, sp, #256
	sub	x3, x29, #248
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L30520
	b	L3063c
L30634:
	adrp	x8, #4136960
	ldr	x23, [x8, #3936]  // sel addObject:
L3063c:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	adrp	x2, #3887104  // str "nickgrad"
	add	x2, x2, #3680
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x0, #3895296  // str "\u0421\u0432\u043e\u0439 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442 \u043d\u0438\u043a\u0430 (\u043f\u0440\u0430\u0432\u043e)"
	add	x0, x0, #1056
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #80]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	add	x8, sp, #192
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #192]
	adrp	x8, #3895296  // str "catears"
	add	x8, x8, #1088
	str	x8, [sp, #376]
	adrp	x0, #3895296  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438"
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #384]
	adrp	x25, #4161536
	ldr	x0, [x25, #2592]
	adrp	x8, #4136960
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #376
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #392]
	adrp	x8, #3895296  // str "catears2"
	add	x8, x8, #1152
	str	x8, [sp, #360]
	adrp	x0, #3895296  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438 \u00b7 \u0442\u0451\u043c\u043d\u044b\u0435"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #368]
	ldr	x0, [x25, #2592]
	add	x2, sp, #360
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #400]
	adrp	x8, #3895296  // str "tilkayo"
	add	x8, x8, #1216
	str	x8, [sp, #344]
	adrp	x0, #3895296  // str "\u0422\u0438\u043b\u044c\u043a\u0430\u0439\u043e-\u043a\u043e\u043d\u0430\u0442\u0430"
	add	x0, x0, #1248
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #352]
	ldr	x0, [x25, #2592]
	add	x2, sp, #344
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #408]
	adrp	x8, #3895296  // str "lace"
	add	x8, x8, #1280
	str	x8, [sp, #328]
	adrp	x0, #3895296  // str "\u041a\u0440\u0443\u0436\u0435\u0432\u043e"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #336]
	ldr	x0, [x25, #2592]
	add	x2, sp, #328
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #416]
	ldr	x0, [x25, #2592]
	add	x2, sp, #392
	mov	x1, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	add	x2, sp, #192
	add	x3, sp, #424
	str	x22, [sp, #64]
	mov	x0, x22
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L309a8
	mov	x26, x0
	ldr	x8, [sp, #208]
	ldr	x27, [x8]
L30860:
	mov	x28, #0
	adrp	x8, #4136960
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x22, [x8, #3912]
	adrp	x8, #4141056
	ldr	x24, [x8, #352]  // sel stringWithFormat:
L3087c:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L30894
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L30894:
	ldr	x8, [sp, #200]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3887104  // str "frame:"
	add	x0, x0, #3616
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #72]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x21, [x8, #2632]
	adrp	x0, #3895296  // str "\u0420\u0430\u043c\u043a\u0430 \u00ab%@\u00bb"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
	mov	x0, x21
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #80]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x26
	b.lo	L3087c
	add	x2, sp, #192
	add	x3, sp, #424
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L30860
L309a8:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x20, #4136960
	ldr	x1, [x20, #3520]  // sel count
	ldr	x26, [sp, #72]
	mov	x0, x26
	bl	imp_objc_msgSend
	cbz	x0, L30a44
	mov	x24, #0
	adrp	x8, #4136960
	ldr	x19, [x8, #2728]  // sel numberWithBool:
	ldr	x20, [x20, #3520]
	adrp	x25, #4161536
L309f8:
	ldr	x0, [x25, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x24, x24, #1
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	L309f8
L30a44:
	adrp	x8, #4161536
	ldr	x0, [x8, #3096]
	adrp	x8, #4141056
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x0, sp, #184
	ldr	x27, [sp, #24]
	mov	x1, x27
	bl	imp_objc_initWeak
	adrp	x8, #4161536
	ldr	x24, [x8, #2728]
	adrp	x0, #3895296  // str "\u0427\u0442\u043e \u0434\u0430\u0451\u0442 \u043a\u043e\u0434"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3895296  // str "\u043e\u0442\u043c\u0435\u0442\u044c \u0437\u043d\u0430\u0447\u043a\u0438, \u043f\u043e\u0442\u043e\u043c \u00ab\u0413\u043e\u0442\u043e\u0432\u043e\u00bb"
	add	x0, x0, #1408
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x21, #3784704
	ldr	x21, [x21, #768]
	str	x21, [sp, #136]
	adrp	x8, #2293760
	ldr	d8, [x8, #1600]
	str	d8, [sp, #144]
	adr	x8, #380
	nop
	adrp	x9, #3788800
	add	x9, x9, #1056
	stp	x8, x9, [sp, #152]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #168]
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #176]
	adrp	x8, #4141056
	ldr	x1, [x8, #3784]  // sel showSwitchListFrom:title:subtitle:items:states:emptyText:onToggle:
	add	x8, sp, #136
	str	x8, [sp]
	mov	x0, x24
	mov	x2, x27
	mov	x3, x23
	mov	x4, x26
	ldr	x5, [sp, #80]
	mov	x6, x22
	mov	x7, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #41728
	movk	w1, #4577, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	str	x21, [sp, #88]
	str	d8, [sp, #96]
	adr	x8, #348
	nop
	adrp	x9, #3788800
	add	x9, x9, #1152
	stp	x8, x9, [sp, #104]
	add	x8, sp, #88
	add	x21, x8, #40
	add	x1, sp, #184
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x25, [sp, #120]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x1, #3784704
	ldr	x1, [x1, #808]
	add	x2, sp, #88
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #3784704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L30c24
	add	sp, sp, #704
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L30c24:
	bl	imp___stack_chk_fail
	mov	x19, x0
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 31008 CLDPromoAdminViewController -askText v16@0:8
CLDPromoAdminViewController_askText_31008:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #4157440
	ldr	x20, [x8, #2728]
	adrp	x0, #3891200  // str "\u0422\u0435\u043a\u0441\u0442 \u043d\u0430 \u0432\u0435\u0441\u044c \u044d\u043a\u0440\u0430\u043d"
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3891200  // str "\u0434\u043e 300 \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"
	add	x0, x0, #1472
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #172
	nop
	adrp	x9, #3784704
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4132864
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	mov	x6, sp
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	x4, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	b	L31118
	mov	x19, x0
L31118:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 31c90 CLDPromoAdminViewController -askUses: v24@0:8@16
CLDPromoAdminViewController_askUses__31c90:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	sub	x0, x29, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4136960
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3891200  // str "_uses"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L31d80
	adrp	x8, #4136960
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x2, #3891200  // str "_uses"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4136960
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #3891200  // str "uses"
	add	x3, x3, #352
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4136960
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #3891200  // str "_uses"
	add	x2, x2, #1792
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4136960
	ldr	x1, [x8, #3824]  // sel createCode:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L31e04
L31d80:
	mov	x0, #0
	mov	w1, #41728
	movk	w1, #4577, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #3780608
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2289664
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #152
	nop
	adrp	x9, #3784704
	add	x9, x9, #1152
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #40
	sub	x1, x29, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x1, #3780608
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
L31e04:
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
	b	L31e2c
L31e2c:
	mov	x19, x0
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 325a0 CLDPromoAdminViewController -createCode: v24@0:8@16
CLDPromoAdminViewController_createCode__325a0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4132864
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3887104  // str "uses"
	add	x2, x2, #352
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	adrp	x22, #4132864
	cbnz	x20, L32644
	adrp	x8, #4153344
	ldr	x0, [x8, #2576]
	adrp	x8, #4128768
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x22, #656]
	adrp	x3, #3887104  // str "uses"
	add	x3, x3, #352
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L32644:
	adrp	x8, #4153344
	ldr	x0, [x8, #3320]
	adrp	x8, #4132864
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x20, [x22, #656]
	adrp	x3, #3887104  // str "promoBadge"
	add	x3, x3, #2112
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x2, #3887104  // str "mod"
	add	x2, x2, #2144
	adrp	x3, #3887104  // str "note"
	add	x3, x3, #2176
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3776512
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2285568
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #152
	nop
	adrp	x9, #3780608
	add	x9, x9, #1008
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #3874816  // str "POST"
	add	x0, x0, #2144
	adrp	x1, #3887104  // str "/promo"
	add	x1, x1, #2208
	mov	x3, sp
	mov	x2, x19
	bl	sub_21a9d8
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	b	L32740
	mov	x19, x0
L32740:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 32c50 CLDPromoAdminViewController -.cxx_destruct v16@0:8
CLDPromoAdminViewController__cxx_destruct_32c50:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4157440
	ldrsw	x8, [x8, #1904]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4157440
	ldrsw	x8, [x8, #1912]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4157440
	ldrsw	x8, [x8, #1908]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
