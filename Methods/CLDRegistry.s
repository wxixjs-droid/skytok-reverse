// @function 12d730 CLDRegistry +shared @16@0:8
CLDRegistry_class_shared_12d730:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3170304
	ldr	x8, [x8, #472]
	cmn	x8, #1
	b.ne	L12d758
L12d748:
	adrp	x8, #3170304
	ldr	x0, [x8, #464]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L12d758:
	adrp	x0, #3170304
	add	x0, x0, #472
	adrp	x1, #2826240
	add	x1, x1, #184
	bl	imp_dispatch_once
	b	L12d748

// @function 12d7a4 CLDRegistry -init @16@0:8
CLDRegistry_init_12d7a4:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #2748416
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3129344
	ldr	x8, [x8, #1488]
	stp	x0, x8, [sp, #144]
	adrp	x8, #3108864
	ldr	x1, [x8, #264]  // sel init
	add	x0, sp, #144
	bl	imp_objc_msgSendSuper2
	mov	x25, x0
	cbz	x0, L12dca8
	adrp	x19, #3125248
	ldr	x0, [x19, #2904]
	bl	imp_objc_alloc
	adrp	x8, #3108864
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #2859008  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x20, x0
	cbz	x0, L12d82c
	mov	w19, #0
	mov	x21, x20
	b	L12d84c
L12d82c:
	ldr	x0, [x19, #2904]
	adrp	x8, #3104768
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w19, #1
L12d84c:
	add	x22, x25, #8
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeStrong
	cbz	w19, L12d868
	mov	x0, x21
	bl	imp_objc_release
L12d868:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3117056
	ldr	x1, [x8, #1928]  // sel buildCatalog
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #16]
	str	x0, [x25, #16]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, #8]
	adrp	x8, #3100672
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2920448  // str "badges.byUsername"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	adrp	x28, #3104768
	cbz	x20, L12d8dc
	ldr	x0, [x22]
	ldr	x1, [x28, #1048]
	adrp	x2, #2920448  // str "badges.byUsername"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
L12d8dc:
	ldr	x0, [x22]
	adrp	x8, #3100672
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2920448  // str "badges.localFormat"
	add	x2, x2, #2016
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.gt	L12d92c
	ldr	x0, [x22]
	ldr	x1, [x28, #1048]
	adrp	x2, #2920448  // str "badges.byUID"
	add	x2, x2, #1632
	bl	imp_objc_msgSend
	ldr	x0, [x22]
	adrp	x8, #3100672
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2920448  // str "badges.localFormat"
	add	x3, x3, #2016
	mov	w2, #2
	bl	imp_objc_msgSend
L12d92c:
	ldr	x0, [x22]
	adrp	x8, #3117056
	ldr	x1, [x8, #1936]  // sel dictionaryForKey:
	adrp	x2, #2920448  // str "badges.displayNames"
	add	x2, x2, #1952
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x0, [x8, #2584]
	adrp	x8, #3100672
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3100672
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x19, [sp, #8]
	cbz	w0, L12d9ac
	adrp	x8, #3104768
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	w20, #0
	mov	w19, #1
	b	L12d9d4
L12d9ac:
	adrp	x8, #3125248
	ldr	x0, [x8, #2912]
	adrp	x8, #3104768
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w19, #0
	mov	w20, #1
L12d9d4:
	str	x25, [sp, #16]
	add	x25, x25, #40
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_storeStrong
	cbz	w20, L12d9f4
	mov	x0, x26
	bl	imp_objc_release
L12d9f4:
	cbz	w19, L12da00
	mov	x0, x26
	bl	imp_objc_release
L12da00:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	ldr	x0, [x22]
	adrp	x8, #3117056
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2920448  // str "badges.ambiguousNames"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2748416
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3100672
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #160
	mov	x0, x22
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12db10
	mov	x27, x0
	ldr	x8, [sp, #96]
	ldr	x21, [x8]
	adrp	x19, #3125248
L12da88:
	mov	x26, #0
	ldr	x28, [x28, #1048]
L12da90:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L12daa8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L12daa8:
	ldr	x8, [sp, #88]
	ldr	x20, [x8, x26, lsl #3]
	ldr	x0, [x19, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L12dae0
	ldr	x0, [x25]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
L12dae0:
	add	x26, x26, #1
	cmp	x26, x27
	b.lo	L12da90
	add	x2, sp, #80
	add	x3, sp, #160
	mov	x0, x22
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x28, #3104768
	cbnz	x0, L12da88
L12db10:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3117056
	ldr	x1, [x8, #1952]  // sel snapshotNames
	ldr	x25, [sp, #16]
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3125248
	ldr	x20, [x8, #3216]
	ldr	x0, [x25, #8]
	adrp	x2, #2920448  // str "badges.shared"
	add	x2, x2, #1696
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #3728]  // sel allKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2748416
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #3104768
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #48]
	str	x0, [x25, #48]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3104768
	ldr	x1, [x8, #3144]  // sel refreshShared
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x0, #2748416
	ldr	x0, [x0, #816]
	adrp	x3, #2748416
	ldr	x3, [x3, #808]
	mov	x1, #0
	mov	x2, #0
	bl	imp_dispatch_source_create
	ldr	x8, [x25, #72]
	str	x0, [x25, #72]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x20, [x25, #72]
	mov	x0, #0
	mov	x1, #44032
	movk	x1, #64547, lsl #16
	movk	x1, #6, lsl #32
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x20
	mov	x2, #44032
	movk	x2, #64547, lsl #16
	movk	x2, #6, lsl #32
	mov	w3, #24064
	movk	w3, #45776, lsl #16
	bl	imp_dispatch_source_set_timer
	add	x0, sp, #72
	mov	x1, x25
	bl	imp_objc_initWeak
	ldr	x20, [x25, #72]
	adrp	x8, #2748416
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	adrp	x8, #1257472
	ldr	d0, [x8, #1600]
	str	d0, [sp, #40]
	adr	x8, #148
	nop
	adrp	x9, #2748416
	add	x9, x9, #2176
	stp	x8, x9, [sp, #48]
	add	x8, sp, #32
	add	x21, x8, #32
	add	x1, sp, #72
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #32
	mov	x0, x20
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x25, #72]
	bl	imp_dispatch_resume
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L12dca8:
	ldur	x8, [x29, #-96]
	adrp	x9, #2748416
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12dce4
	mov	x0, x25
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L12dce4:
	bl	imp___stack_chk_fail

// @function 12dd74 CLDRegistry -buildCatalog @16@0:8
CLDRegistry_buildCatalog_12dd74:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #624
	adrp	x8, #2748416
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3125248
	ldr	x0, [x8, #2664]
	adrp	x8, #3100672
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x19, #2920448  // str "birthday.cake.fill"
	add	x19, x19, #2112
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2920448  // str "gift.fill"
	add	x8, x8, #2144
	cmp	x0, #0
	csel	x0, x8, x19, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x19, #2859008  // str "owner"
	add	x19, x19, #1024
	str	x19, [sp, #320]
	adrp	x0, #2920448  // str "\u0421\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044c SkyTok."
	add	x0, x0, #2208
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #312]
	mov	w8, #53606
	movk	w8, #255, lsl #16
	add	w5, w8, #1268
	adrp	x23, #2826240
	add	x23, x23, #248
	adrp	x2, #2920448  // str "Owner"
	add	x2, x2, #2176
	adrp	x4, #2920448  // str "crown.fill"
	add	x4, x4, #2240
	mov	x0, x23
	mov	x1, x19
	mov	w6, #37675
	movk	w6, #240, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]
	stur	x0, [x29, #-240]
	adrp	x19, #2879488  // str "developer"
	add	x19, x19, #1024
	str	x19, [sp, #328]
	adrp	x0, #2920448  // str "\u041f\u0438\u0448\u0435\u0442 \u043a\u043e\u0434 SkyTok \u0438 \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u0434\u0430\u0432\u0430\u0442\u044c \u0437\u043d\u0430\u0447\u043a\u0438."
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #296]
	adrp	x2, #2920448  // str "Developer"
	add	x2, x2, #2272
	adrp	x4, #2871296  // str "chevron.left.forwardslash.chevron.right"
	add	x4, x4, #2272
	mov	x0, x23
	mov	x1, x19
	mov	w5, #54169
	movk	w5, #52, lsl #16
	mov	w6, #42473
	movk	w6, #14, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	stur	x0, [x29, #-232]
	adrp	x19, #2879488  // str "supporter"
	add	x19, x19, #1088
	str	x19, [sp, #336]
	adrp	x0, #2920448  // str "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u043b SkyTok \u0434\u043e\u043d\u0430\u0442\u043e\u043c."
	add	x0, x0, #2368
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #280]
	adrp	x2, #2920448  // str "Supporter"
	add	x2, x2, #2336
	adrp	x4, #2846720  // str "heart.fill"
	add	x4, x4, #608
	mov	x0, x23
	mov	x1, x19
	mov	w5, #32435
	movk	w5, #255, lsl #16
	mov	w6, #34044
	movk	w6, #192, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	stur	x0, [x29, #-224]
	adrp	x19, #2920448  // str "old"
	add	x19, x19, #2400
	str	x19, [sp, #344]
	adrp	x0, #2920448  // str "\u041e\u043b\u0434"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #264]
	adrp	x0, #2920448  // str "\u0421 SkyTok \u0441 \u0441\u0430\u043c\u044b\u0445 \u043f\u0435\u0440\u0432\u044b\u0445 \u0432\u0435\u0440\u0441\u0438\u0439."
	add	x0, x0, #2464
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #256]
	adrp	x4, #2920448  // str "hourglass"
	add	x4, x4, #2496
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #42490
	movk	w5, #96, lsl #16
	mov	w6, #26353
	movk	w6, #99, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	stur	x0, [x29, #-216]
	adrp	x19, #2879488  // str "bughunter"
	add	x19, x19, #1152
	str	x19, [sp, #352]
	adrp	x0, #2920448  // str "\u041e\u0445\u043e\u0442\u043d\u0438\u043a \u0437\u0430 \u0431\u0430\u0433\u0430\u043c\u0438! \u0421\u043e\u043e\u0431\u0449\u0438\u043b \u043e \u043b\u0451\u0433\u043a\u043e\u043c \u0431\u0430\u0433\u0435."
	add	x0, x0, #2560
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #240]
	adrp	x2, #2920448  // str "Bug Hunter"
	add	x2, x2, #2528
	adrp	x4, #2920448  // str "cld:net"
	add	x4, x4, #2080
	mov	x0, x23
	mov	x1, x19
	mov	w5, #59319
	movk	w5, #110, lsl #16
	mov	w6, #38505
	movk	w6, #5, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	stur	x0, [x29, #-208]
	adrp	x19, #2916352  // str "promocoder"
	add	x19, x19, #2592
	str	x19, [sp, #360]
	adrp	x0, #2916352  // str "\u041f\u0440\u043e\u043c\u043e\u043a\u043e\u0434\u0435\u0440"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #224]
	adrp	x0, #2916352  // str "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043b \u043f\u0440\u043e\u043c\u043e\u043a\u043e\u0434 SkyTok."
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #216]
	adrp	x4, #2916352  // str "ticket.fill"
	add	x4, x4, #2688
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #50685
	movk	w5, #147, lsl #16
	mov	w6, #26353
	movk	w6, #99, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	stur	x0, [x29, #-200]
	adrp	x19, #2916352  // str "promocoder_secret"
	add	x19, x19, #2720
	str	x19, [sp, #368]
	adrp	x0, #2916352  // str "\u0421\u0435\u043a\u0440\u0435\u0442\u043d\u044b\u0439 \u043f\u0440\u043e\u043c\u043e\u043a\u043e\u0434\u0435\u0440"
	add	x0, x0, #2752
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #200]
	adrp	x0, #2916352  // str "\u041d\u0430\u0448\u0451\u043b \u0438 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043b \u0441\u0435\u043a\u0440\u0435\u0442\u043d\u044b\u0439 \u043f\u0440\u043e\u043c\u043e\u043a\u043e\u0434."
	add	x0, x0, #2784
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #192]
	adrp	x4, #2916352  // str "key.fill"
	add	x4, x4, #2816
	mov	w20, #15085
	movk	w20, #124, lsl #16
	mov	x0, x23
	mov	x1, x19
	mov	x2, x22
	mov	w5, #46589
	movk	w5, #196, lsl #16
	mov	w6, #15085
	movk	w6, #124, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	stur	x0, [x29, #-192]
	adrp	x19, #2916352  // str "dolbaeb"
	add	x19, x19, #2848
	str	x19, [sp, #376]
	adrp	x0, #2916352  // str "\u0412\u044b\u0434\u0430\u0451\u0442\u0441\u044f \u0437\u0430 \u0432\u0441\u044f\u043a\u043e\u0435: \u0437\u0430 \u043f\u0440\u043e\u043c\u043e\u043a\u043e\u0434\u044b, \u043f\u043e \u043f\u0440\u043e\u0441\u044c\u0431\u0435 \u0438\u043b\u0438 \u043f\u043e \u043f\u0440\u0438\u043a\u043e\u043b\u0443 \u0434\u0440\u0443\u0437\u044c\u044f\u043c \u0438 \u0437\u043d\u0430\u043a\u043e\u043c\u044b\u043c \u043d\u0435\u0431\u0435\u0441\u043d\u043e\u0433\u043e. \u0411\u0435\u0437 \u043e\u0431\u0438\u0434."
	add	x0, x0, #2880
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #176]
	add	w6, w20, #3892
	adrp	x4, #2916352  // str "cld:poop"
	add	x4, x4, #2912
	mov	x0, x23
	mov	x1, x19
	mov	x2, x19
	mov	w5, #35163
	movk	w5, #194, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	stur	x0, [x29, #-184]
	adrp	x19, #2916352  // str "artist"
	add	x19, x19, #2944
	str	x19, [sp, #384]
	adrp	x0, #2916352  // str "\u0420\u0438\u0441\u043e\u0432\u0430\u043b\u044c\u0449\u0438\u043a"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #160]
	adrp	x0, #2916352  // str "\u0418\u043a\u043e\u043d\u043a\u0430 \u044d\u0442\u043e\u0433\u043e \u0447\u0435\u043b\u043e\u0432\u0435\u043a\u0430 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430 \u0432 SkyTok!"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #152]
	adrp	x4, #2916352  // str "paintbrush.pointed.fill"
	add	x4, x4, #3040
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #43220
	movk	w5, #249, lsl #16
	mov	w6, #22007
	movk	w6, #168, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	stur	x0, [x29, #-176]
	adrp	x19, #2916352  // str "burgerking"
	add	x19, x19, #3072
	str	x19, [sp, #392]
	adrp	x0, #2916352  // str "\u0411\u0443\u0440\u0433\u0435\u0440 \u041a\u0438\u043d\u0433"
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #136]
	adrp	x0, #2916352  // str "\u041d\u0430\u0447\u0430\u043b\u044c\u043d\u0438\u043a \u043e\u0442\u0434\u0435\u043b\u0430 KFC."
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #128]
	adrp	x4, #2916352  // str "takeoutbag.and.cup.and.straw.fill"
	add	x4, x4, #3168
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #48932
	movk	w5, #251, lsl #16
	mov	w6, #9766
	movk	w6, #220, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	stur	x0, [x29, #-168]
	adrp	x19, #2916352  // str "tester"
	add	x19, x19, #3200
	str	x19, [sp, #400]
	adrp	x0, #2916352  // str "\u0422\u0435\u0441\u0442\u0435\u0440"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #112]
	adrp	x0, #2916352  // str "\u041e\u0434\u0438\u043d \u0438\u0437 \u043f\u0435\u0440\u0432\u044b\u0445 \u0442\u0435\u0441\u0442\u0435\u0440\u043e\u0432 skytok: \u043f\u0440\u0438\u0441\u044b\u043b\u0430\u0435\u0442 \u043c\u043d\u043e\u0433\u043e \u0431\u0430\u0433\u043e\u0432 \u0438 \u043f\u043e\u043c\u043e\u0433\u0430\u0435\u0442 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u0435."
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #104]
	adrp	x4, #2916352  // str "cld:tester"
	add	x4, x4, #3296
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #39671
	movk	w5, #242, lsl #16
	mov	w6, #51450
	movk	w6, #27, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	stur	x0, [x29, #-160]
	adrp	x19, #2875392  // str "manager"
	add	x19, x19, #1216
	str	x19, [sp, #408]
	adrp	x0, #2916352  // str "\u041c\u0435\u043d\u0435\u0434\u0436\u0435\u0440"
	add	x0, x0, #3328
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #88]
	adrp	x0, #2916352  // str "\u0412\u0435\u0434\u0451\u0442 \u0442\u0435\u043b\u0435\u0433\u0440\u0430\u043c-\u043a\u0430\u043d\u0430\u043b \u0438 \u0441\u043b\u0435\u0434\u0438\u0442 \u0437\u0430 \u043f\u043e\u0440\u044f\u0434\u043a\u043e\u043c \u0432 \u0447\u0430\u0442\u0435 SkyTok."
	add	x0, x0, #3360
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #80]
	adrp	x4, #2916352  // str "checkmark.shield.fill"
	add	x4, x4, #3392
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #60116
	movk	w5, #94, lsl #16
	mov	w6, #33526
	movk	w6, #59, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	stur	x0, [x29, #-152]
	adrp	x19, #2875392  // str "helper"
	add	x19, x19, #1376
	str	x19, [sp, #416]
	adrp	x0, #2916352  // str "\u041f\u043e\u043c\u043e\u0449\u044c \u0432 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u0435"
	add	x0, x0, #3424
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #64]
	adrp	x0, #2916352  // str "\u041f\u043e\u043c\u043e\u0433 \u0441 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u043e\u0439 \u043c\u043e\u0434\u0430."
	add	x0, x0, #3456
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #56]
	adrp	x4, #2916352  // str "cld:helper"
	add	x4, x4, #3488
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #57087
	movk	w5, #214, lsl #16
	mov	w6, #33768
	movk	w6, #124, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	stur	x0, [x29, #-144]
	adrp	x19, #2850816  // str "idea"
	add	x19, x19, #320
	str	x19, [sp, #424]
	adrp	x0, #2916352  // str "\u0424\u0438\u0448\u043a\u0430-\u0434\u0435\u043b"
	add	x0, x0, #3520
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #40]
	adrp	x0, #2916352  // str "\u041f\u0440\u0438\u0434\u0443\u043c\u0430\u043b \u0444\u0438\u0448\u043a\u0443, \u043a\u043e\u0442\u043e\u0440\u0430\u044f \u0432\u043e\u0448\u043b\u0430 \u0432 SkyTok."
	add	x0, x0, #3552
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #32]
	adrp	x4, #2883584  // str "lightbulb.fill"
	add	x4, x4, #3968
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #59018
	movk	w5, #253, lsl #16
	mov	w6, #40459
	movk	w6, #245, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	stur	x0, [x29, #-136]
	adrp	x19, #2912256  // str "friend"
	add	x19, x19, #3328
	str	x19, [sp, #432]
	adrp	x0, #2916352  // str "\u0414\u0440\u0443\u0433"
	add	x0, x0, #3584
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x0, #2916352  // str "\u0414\u0440\u0443\u0433 \u0441\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044f SkyTok."
	add	x0, x0, #3616
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #8]
	adrp	x4, #2912256  // str "person.2.fill"
	add	x4, x4, #2720
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w5, #61356
	movk	w5, #134, lsl #16
	mov	w6, #50526
	movk	w6, #34, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp]
	stur	x0, [x29, #-128]
	adrp	x19, #2916352  // str "sweet"
	add	x19, x19, #3648
	str	x19, [sp, #440]
	adrp	x0, #2916352  // str "\u0421\u043b\u0430\u0434\u043e\u0441\u0442\u044c"
	add	x0, x0, #3680
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2916352  // str "\u041b\u044e\u0431\u0438\u043c\u0447\u0438\u043a \u043d\u0435\u0431\u0435\u0441\u043d\u043e\u0433\u043e."
	add	x0, x0, #3712
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x19
	mov	x2, x24
	mov	x3, x25
	mov	x4, x21
	mov	w5, #53224
	movk	w5, #251, lsl #16
	mov	w6, #29366
	movk	w6, #244, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	stur	x26, [x29, #-120]
	adrp	x19, #2916352  // str "zhyrny"
	add	x19, x19, #3744
	str	x19, [sp, #448]
	adrp	x0, #2916352  // str "\u0416\u044b\u0440\u043d\u044b\u0439 \u0421\u043a\u0430\u0439\u0422\u043e\u043a\u0435\u0440"
	add	x0, x0, #3776
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x0, #2916352  // str "\u0421\u0430\u043c\u044b\u0439 \u0436\u044b\u0440\u043d\u044b\u0439 SkyTok-\u0435\u0440. \u0428\u0443\u0442\u043e\u0447\u043d\u044b\u0439 \u0437\u043d\u0430\u0447\u043e\u043a \u043e\u0442 \u043d\u0435\u0431\u0435\u0441\u043d\u043e\u0433\u043e."
	add	x0, x0, #3808
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x4, #2916352  // str "fork.knife.circle.fill"
	add	x4, x4, #3840
	mov	x0, x23
	mov	x1, x19
	mov	x2, x27
	mov	x3, x28
	mov	w5, #53606
	movk	w5, #255, lsl #16
	mov	w6, #29462
	movk	w6, #249, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-112]
	adrp	x21, #2875392  // str "media"
	add	x21, x21, #1312
	str	x21, [sp, #456]
	adrp	x0, #2916352  // str "\u041c\u0435\u0434\u0438\u0439\u043a\u0430"
	add	x0, x0, #3872
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2916352  // str "\u0420\u0430\u0441\u0441\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u043e SkyTok: \u0432\u0438\u0434\u0435\u043e, \u043f\u043e\u0441\u0442\u044b \u0438 \u0440\u0435\u043a\u043b\u0430\u043c\u0430 \u043c\u043e\u0434\u0430."
	add	x0, x0, #3904
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x4, #2916352  // str "megaphone.fill"
	add	x4, x4, #3936
	mov	x0, x23
	mov	x1, x21
	mov	x2, x22
	mov	x3, x20
	mov	w5, #27272
	movk	w5, #255, lsl #16
	mov	w6, #46174
	movk	w6, #255, lsl #16
	bl	sub_12e828
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-104]
	adrp	x8, #3121152
	ldr	x0, [x8, #2584]
	adrp	x8, #3096576
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #240
	add	x3, sp, #320
	mov	w4, #18
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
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
	ldur	x8, [x29, #-96]
	adrp	x9, #2744320
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12e824
	mov	x0, x23
	add	sp, sp, #624
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L12e824:
	bl	imp___stack_chk_fail

// @function 12e954 CLDRegistry -badgeForID: @24@0:8@16
CLDRegistry_badgeForID__12e954:
	cbz	x2, L12e984
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #16]
	adrp	x8, #3100672
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp], #16
	ret
L12e984:
	mov	x0, #0
	ret

// @function 12e98c CLDRegistry -catalogIDs @16@0:8
CLDRegistry_catalogIDs_12e98c:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #2744320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	adrp	x9, #2854912  // str "owner"
	add	x9, x9, #1024
	stur	x8, [x29, #-8]
	adrp	x8, #2875392  // str "developer"
	add	x8, x8, #1024
	adrp	x10, #2875392  // str "supporter"
	add	x10, x10, #1088
	stp	x9, x8, [sp]
	adrp	x8, #2916352  // str "old"
	add	x8, x8, #2400
	adrp	x9, #2875392  // str "bughunter"
	add	x9, x9, #1152
	stp	x10, x8, [sp, #16]
	adrp	x8, #2875392  // str "manager"
	add	x8, x8, #1216
	adrp	x10, #2875392  // str "helper"
	add	x10, x10, #1376
	stp	x9, x8, [sp, #32]
	adrp	x8, #2850816  // str "idea"
	add	x8, x8, #320
	adrp	x9, #2875392  // str "media"
	add	x9, x9, #1312
	stp	x10, x8, [sp, #48]
	adrp	x8, #2912256  // str "friend"
	add	x8, x8, #3328
	adrp	x10, #2916352  // str "sweet"
	add	x10, x10, #3648
	stp	x9, x8, [sp, #64]
	adrp	x8, #2916352  // str "zhyrny"
	add	x8, x8, #3744
	adrp	x9, #2916352  // str "promocoder"
	add	x9, x9, #2592
	stp	x10, x8, [sp, #80]
	adrp	x8, #2916352  // str "promocoder_secret"
	add	x8, x8, #2720
	adrp	x10, #2916352  // str "artist"
	add	x10, x10, #2944
	stp	x9, x8, [sp, #96]
	adrp	x8, #2916352  // str "dolbaeb"
	add	x8, x8, #2848
	adrp	x9, #2916352  // str "burgerking"
	add	x9, x9, #3072
	stp	x10, x8, [sp, #112]
	str	x9, [sp, #128]
	adrp	x8, #3121152
	ldr	x0, [x8, #2592]
	adrp	x8, #3096576
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #17
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldur	x8, [x29, #-8]
	adrp	x9, #2744320
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12ea9c
	ldp	x29, x30, [sp, #144]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue
L12ea9c:
	bl	imp___stack_chk_fail

// @function 12eaa0 CLDRegistry -isCustomID: B24@0:8@16
CLDRegistry_isCustomID__12eaa0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2895872  // str "c"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	cbz	w0, L12eb00
	ldr	x0, [x20, #16]
	adrp	x8, #3100672
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w20, eq
	bl	imp_objc_release
	b	L12eb04
L12eb00:
	mov	w20, #0
L12eb04:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 12eb1c CLDRegistry -isPrivileged: B24@0:8@16
CLDRegistry_isPrivileged__12eb1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3096576
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2854912  // str "owner"
	add	x2, x2, #1024
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2875392  // str "developer"
	add	x2, x2, #1024
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2912256  // str "friend"
	add	x2, x2, #3328
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "sweet"
	add	x2, x2, #3648
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "zhyrny"
	add	x2, x2, #3744
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "dolbaeb"
	add	x2, x2, #2848
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "burgerking"
	add	x2, x2, #3072
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "artist"
	add	x2, x2, #2944
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "promocoder"
	add	x2, x2, #2592
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2916352  // str "promocoder_secret"
	add	x2, x2, #2720
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ec48
	adrp	x2, #2846720  // str "nickgrad"
	add	x2, x2, #3680
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L12ec68
L12ec48:
	mov	w20, #1
L12ec4c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L12ec68:
	adrp	x8, #3112960
	ldr	x1, [x8, #2000]  // sel isCustomID:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L12ec4c

// @function 12ec84 CLDRegistry +normalizeUsername: @24@0:8@16
CLDRegistry_class_normalizeUsername__12ec84:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x0, [x8, #2632]
	adrp	x8, #3096576
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L12edd4
	adrp	x8, #3121152
	ldr	x0, [x8, #2736]
	adrp	x8, #3096576
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #3100672
	ldr	x1, [x22, #520]  // sel hasPrefix:
	adrp	x2, #2846720  // str "@"
	add	x2, x2, #2912
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L12ed84
	adrp	x8, #3100672
	ldr	x21, [x8, #544]  // sel substringFromIndex:
	ldr	x22, [x22, #520]
	adrp	x23, #2846720  // str "@"
	add	x23, x23, #2912
L12ed48:
	mov	x24, x20
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12ed48
L12ed84:
	adrp	x8, #3100672
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3096576
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L12edd8
L12edd4:
	mov	x20, #0
L12edd8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 12edf8 CLDRegistry +normalizeUID: @24@0:8@16
CLDRegistry_class_normalizeUID__12edf8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x0, [x8, #2576]
	adrp	x8, #3096576
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3096576
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L12ee74
	adrp	x8, #3100672
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x22
L12ee74:
	adrp	x8, #3121152
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L12ef54
	adrp	x8, #3121152
	ldr	x0, [x8, #2736]
	adrp	x8, #3108864
	ldr	x1, [x8, #2976]  // sel decimalDigitCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2838528  // str ""
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3096576
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x23, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	b	L12ef58
L12ef54:
	mov	x20, #0
L12ef58:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 12ef78 CLDRegistry -usernameFromUser: @24@0:8@16
CLDRegistry_usernameFromUser__12ef78:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x0, x2
	adrp	x8, #2744320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	adrp	x8, #2912256  // str "customID"
	add	x8, x8, #416
	stp	q0, q0, [sp, #32]
	adrp	x9, #2916352  // str "uniqueIDForShow"
	add	x9, x9, #3968
	adrp	x10, #2916352  // str "uniqueId"
	add	x10, x10, #4000
	stp	x8, x9, [sp, #72]
	adrp	x8, #2916352  // str "uniqueID"
	add	x8, x8, #4032
	adrp	x9, #2916352  // str "unique_id"
	add	x9, x9, #4064
	stp	x10, x8, [sp, #88]
	str	x9, [sp, #104]
	adrp	x8, #3121152
	ldr	x0, [x8, #2592]
	adrp	x8, #3096576
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #112
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12f0f0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x8, #3096576
	adrp	x27, #3117056
L12f04c:
	mov	x28, #0
	ldr	x22, [x8, #3560]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L12f05c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L12f074
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L12f074:
	ldr	x8, [sp, #8]
	ldr	x1, [x8, x28, lsl #3]
	ldr	x23, [x27, #2928]
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbnz	x23, L12f0f4
	mov	x0, x23
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L12f05c
	mov	x2, sp
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	cbnz	x0, L12f04c
L12f0f0:
	mov	x23, #0
L12f0f4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2740224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12f140
	mov	x0, x23
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L12f140:
	bl	imp___stack_chk_fail

// @function 12f52c CLDRegistry -uidFromUser: @24@0:8@16
CLDRegistry_uidFromUser__12f52c:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x0, x2
	adrp	x8, #2740224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	adrp	x8, #2842624  // str "userID"
	add	x8, x8, #1760
	stp	q0, q0, [sp, #32]
	adrp	x9, #2838528  // str "uid"
	add	x9, x9, #2048
	adrp	x10, #2916352  // str "userId"
	add	x10, x10, #0
	stp	x8, x9, [sp, #72]
	str	x10, [sp, #88]
	adrp	x8, #3117056
	ldr	x0, [x8, #2592]
	adrp	x8, #3092480
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #96
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12f690
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x8, #3096576
	adrp	x27, #3117056
L12f5ec:
	mov	x28, #0
	ldr	x22, [x8, #3568]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L12f5fc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L12f614
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L12f614:
	ldr	x8, [sp, #8]
	ldr	x1, [x8, x28, lsl #3]
	ldr	x23, [x27, #2928]
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbnz	x23, L12f694
	mov	x0, x23
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L12f5fc
	mov	x2, sp
	add	x3, sp, #96
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	cbnz	x0, L12f5ec
L12f690:
	mov	x23, #0
L12f694:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2740224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12f6e0
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L12f6e0:
	bl	imp___stack_chk_fail

// @function 12f6e4 CLDRegistry -currentUserModel @16@0:8
CLDRegistry_currentUserModel_12f6e4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x0, #2560000
	add	x0, x0, #2489
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x0, #2560000
	add	x0, x0, #2497
	bl	imp_sel_registerName
	adrp	x23, #3092480
	cbz	x19, L12f750
	mov	x20, x0
	ldr	x1, [x23, #2832]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L12f750
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbnz	x0, L12f7f8
L12f750:
	adrp	x0, #2560000
	add	x0, x0, #2509
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x0, #2560000
	add	x0, x0, #2524
	bl	imp_sel_registerName
	mov	x22, x0
	adrp	x0, #2560000
	add	x0, x0, #2538
	bl	imp_sel_registerName
	mov	x19, x0
	ldr	x20, [x23, #2832]
	cbz	x21, L12f7bc
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L12f7b8
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L12f7bc
L12f7b8:
	mov	x21, #0
L12f7bc:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L12f7ec
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L12f7f0
L12f7ec:
	mov	x19, #0
L12f7f0:
	mov	x0, x21
	bl	imp_objc_release
L12f7f8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
	b	L12f824
	b	L12f824
	b	L12f824
	b	L12f824
	b	L12f824
L12f824:
	cmp	w1, #1
	b.ne	L12f83c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x19, #0
	b	L12f7f8
L12f83c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 12f844 CLDRegistry -currentUsername @16@0:8
CLDRegistry_currentUsername_12f844:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #416]  // sel currentUserModel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #2008]  // sel usernameFromUser:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 12f8a4 CLDRegistry -currentUID @16@0:8
CLDRegistry_currentUID_12f8a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #416]  // sel currentUserModel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 12f904 CLDRegistry -isOwnerCurrent B16@0:8
CLDRegistry_isOwnerCurrent_12f904:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #416]  // sel currentUserModel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #2008]  // sel usernameFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3092480
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2912256  // str "nebeesny"
	add	x2, x2, #1568
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L12fa0c
	adrp	x8, #3108864
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L12f9fc
	ldr	x0, [x20, #8]
	adrp	x8, #3096576
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2912256  // str "badges.ownerUID"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w21, #0, L12f9fc
	ldr	x0, [x20, #8]
	adrp	x8, #3092480
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2912256  // str "badges.ownerUID"
	add	x3, x3, #1760
	mov	x2, x22
	bl	imp_objc_msgSend
L12f9fc:
	mov	x0, x22
	bl	imp_objc_release
	mov	w20, #1
	b	L12fa10
L12fa0c:
	mov	w20, #0
L12fa10:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 12fa30 CLDRegistry -isDeveloperCurrent B16@0:8
CLDRegistry_isDeveloperCurrent_12fa30:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L12faa4
	adrp	x8, #3096576
	ldr	x1, [x8, #3288]  // sel badgesForUID:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #2871296  // str "developer"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L12faa8
L12faa4:
	mov	w20, #0
L12faa8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 12fac4 CLDRegistry -canGrant: B24@0:8@16
CLDRegistry_canGrant__12fac4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #584]  // sel isOwnerCurrent
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L12fafc
	mov	w20, #1
	b	L12fb30
L12fafc:
	adrp	x8, #3104768
	ldr	x1, [x8, #592]  // sel isDeveloperCurrent
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L12fb2c
	adrp	x8, #3108864
	ldr	x1, [x8, #2016]  // sel isPrivileged:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	eor	w20, w0, #0x1
	b	L12fb30
L12fb2c:
	mov	w20, #0
L12fb30:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 12fb48 CLDRegistry -canCreateCustom B16@0:8
CLDRegistry_canCreateCustom_12fb48:
	adrp	x8, #3104768
	ldr	x1, [x8, #584]  // sel isOwnerCurrent
	b	imp_objc_msgSend

// @function 12fb54 CLDRegistry -localMap @16@0:8
CLDRegistry_localMap_12fb54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #8]
	adrp	x8, #3092480
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2912256  // str "badges.byUID"
	add	x2, x2, #1632
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x0, [x8, #2584]
	adrp	x8, #3092480
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2740224
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 12fbe0 CLDRegistry -sharedMap @16@0:8
CLDRegistry_sharedMap_12fbe0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #8]
	adrp	x8, #3092480
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2912256  // str "badges.shared"
	add	x2, x2, #1696
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x0, [x8, #2584]
	adrp	x8, #3092480
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2740224
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 12fc6c CLDRegistry -ownerUID @16@0:8
CLDRegistry_ownerUID_12fc6c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x0
	ldr	x0, [x0, #8]
	adrp	x8, #3096576
	ldr	x21, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2912256  // str "badges.ownerUID"
	add	x2, x2, #1760
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3092480
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L12fcc4
	mov	x21, x19
	b	L12fd00
L12fcc4:
	ldr	x0, [x22, #8]
	adrp	x2, #2912256  // str "badges.sharedOwner"
	add	x2, x2, #1728
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x19, xzr, x21, eq
L12fd00:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 12fd28 CLDRegistry -mergedMap @16@0:8
CLDRegistry_mergedMap_12fd28:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #2024]  // sel sharedMap
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3108864
	ldr	x1, [x8, #2032]  // sel localMap
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2740224
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1249280
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #96
	nop
	adrp	x9, #2818048
	add	x9, x9, #280
	stp	x8, x9, [sp, #24]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	adrp	x8, #3108864
	ldr	x1, [x8, #2040]  // sel enumerateKeysAndObjectsUsingBlock:
	add	x2, sp, #8
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 12ff14 CLDRegistry -isOwnerUID: B24@0:8@16
CLDRegistry_isOwnerUID__12ff14:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #2048]  // sel ownerUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w21, #0
	cbz	x19, L12ff74
	cbz	x20, L12ff74
	adrp	x8, #3092480
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
L12ff74:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 12ff98 CLDRegistry -entryForUID:handle: @32@0:8@16@24
CLDRegistry_entryForUID_handle__12ff98:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x21, x0
	adrp	x8, #2740224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x0, [x8, #2928]
	adrp	x8, #3096576
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #3096576
	cbz	x0, L130050
	adrp	x8, #3104768
	ldr	x1, [x8, #2032]  // sel localMap
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x22, [x26, #456]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L130058
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	b	L130094
L130050:
	mov	x22, #0
	b	L1300a4
L130058:
	adrp	x8, #3104768
	ldr	x1, [x8, #2024]  // sel sharedMap
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
L130094:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1300a4:
	adrp	x25, #3112960
	ldr	x0, [x25, #2584]
	adrp	x8, #3088384
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L13010c
	ldr	x1, [x26, #456]
	adrp	x2, #2908160  // str "_deleted"
	add	x2, x2, #2048
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbz	w24, #0, L1301c8
L13010c:
	adrp	x8, #3104768
	ldr	x1, [x8, #2056]  // sel isOwnerUID:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L130140
	adrp	x8, #3088384
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2908160  // str "nebeesny"
	add	x2, x2, #1568
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1301d8
L130140:
	adrp	x21, #2908160  // str "nebeesny"
	add	x21, x21, #1568
	adrp	x8, #2838528  // str "badges"
	add	x8, x8, #3648
	adrp	x9, #2846720  // str "owner"
	add	x9, x9, #1024
	stp	x9, x8, [sp]
	adrp	x8, #3112960
	ldr	x0, [x8, #2592]
	adrp	x8, #3088384
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2842624  // str "name"
	add	x8, x8, #1792
	stp	x8, x0, [sp, #16]
	str	x21, [sp, #32]
	ldr	x0, [x25, #2584]
	adrp	x8, #3088384
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	b	L1301dc
L1301c8:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	b	L1301dc
L1301d8:
	mov	x21, #0
L1301dc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2736128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L13022c
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue
L13022c:
	bl	imp___stack_chk_fail

// @function 130230 CLDRegistry -validIDsIn:uid: @32@0:8@16@24
CLDRegistry_validIDsIn_uid__130230:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #768
	mov	x19, x3
	mov	x23, x0
	adrp	x8, #2736128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #3092480
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2838528  // str "badges"
	add	x2, x2, #3648
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2592]
	adrp	x8, #3088384
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3088384
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L130a24
	adrp	x19, #2912256  // str "grants"
	add	x19, x19, #32
	mov	x0, x21
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #3112960
	ldr	x0, [x27, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x20
	bl	imp_objc_release
	str	x21, [sp, #72]
	mov	x0, x21
	str	x24, [sp, #128]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x27, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	str	x26, [sp, #168]
	mov	x1, x26
	bl	imp_objc_msgSend
	str	w0, [sp, #100]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3104768
	ldr	x1, [x8, #2048]  // sel ownerUID
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	adrp	x8, #3112960
	ldr	x0, [x8, #3936]
	adrp	x8, #3100672
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	str	x22, [sp, #16]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	sub	x3, x29, #224
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x25, [sp, #160]
	cbz	x0, L13051c
	mov	x21, x0
	mov	x22, x25
	ldr	x8, [sp, #320]
	adrp	x25, #3112960
	ldr	x26, [x8]
L130424:
	mov	x27, #0
	adrp	x8, #3088384
	ldr	x28, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x24, [x8, #3936]
L130438:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L130450
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L130450:
	ldr	x8, [sp, #312]
	ldr	x19, [x8, x27, lsl #3]
	ldr	x0, [x25, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cbz	w0, L1304f0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	mov	x1, x28
	adrp	x2, #2850816  // str "beta"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	adrp	x19, #2867200  // str "developer"
	add	x19, x19, #1024
	tbnz	w0, #0, L1304cc
	mov	x0, x22
	mov	x1, x28
	adrp	x2, #2912256  // str "early"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	adrp	x19, #2908160  // str "old"
	add	x19, x19, #2400
	tbnz	w0, #0, L1304cc
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
L1304cc:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #160]
L1304f0:
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L130438
	add	x2, sp, #304
	sub	x3, x29, #224
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L130424
L13051c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #3112960
	ldr	x0, [x20, #2784]
	adrp	x8, #3088384
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	ldr	x0, [x20, #2784]
	str	x19, [sp, #8]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #272]
	ldr	x0, [sp, #152]
	bl	imp_objc_retain
	add	x2, sp, #240
	add	x3, sp, #496
	str	x0, [sp, #120]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x27, [sp, #128]
	str	x0, [sp, #144]
	cbz	x0, L1308d8
	ldr	x8, [sp, #256]
	ldr	x24, [x8]
L1305a4:
	mov	x25, #0
	adrp	x8, #3088384
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #136]
	adrp	x8, #3104768
	ldr	x8, [x8, #2000]  // sel isCustomID:
	str	x8, [sp, #152]
	adrp	x8, #3104768
	ldr	x8, [x8, #2016]  // sel isPrivileged:
	str	x8, [sp, #112]
	adrp	x8, #3092480
	ldr	x8, [x8, #3568]  // sel normalizeUID:
	str	x8, [sp, #56]
	adrp	x8, #3104768
	ldr	x8, [x8, #2056]  // sel isOwnerUID:
	str	x8, [sp, #40]
	adrp	x8, #3088384
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #88]
L1305f0:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L130608
	ldr	x0, [sp, #120]
	bl	imp_objc_enumerationMutation
L130608:
	ldr	x8, [sp, #248]
	ldr	x22, [x8, x25, lsl #3]
	ldr	x0, [x23, #16]
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L130648
	mov	x0, x22
	ldr	x1, [sp, #136]
	adrp	x2, #2908160  // str "tester"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	tbz	w0, #0, L130744
L130648:
	mov	x0, x23
	ldr	x1, [sp, #152]
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L130738
	ldr	x0, [sp, #72]
	mov	x1, x27
	adrp	x2, #2854912  // str "custom"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2584]
	ldr	x28, [sp, #160]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x21, x23
	mov	x23, x24
	ldr	x24, [sp, #168]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x26, x0
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2584]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	mov	x24, x23
	mov	x23, x21
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	ldr	x27, [sp, #128]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	w28, L13074c
	b	L1308a8
L130738:
	mov	x0, x19
	bl	imp_objc_release
	b	L1308a8
L130744:
	mov	x0, x19
	bl	imp_objc_release
L13074c:
	mov	x0, x23
	ldr	x1, [sp, #112]
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	w8, [sp, #100]
	and	w8, w8, w0
	cmp	w8, #1
	ldr	x21, [sp, #104]
	b.ne	L130874
	adrp	x8, #3112960
	ldr	x19, [x8, #2928]
	ldr	x0, [sp, #48]
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x26, x0
	mov	x1, x27
	adrp	x2, #2912256  // str "by"
	add	x2, x2, #64
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	ldr	x1, [sp, #56]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #136]
	adrp	x2, #2846720  // str "owner"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	cbz	w0, L130848
	mov	x0, x23
	ldp	x2, x1, [sp, #32]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L130868
L130848:
	ldr	x8, [sp, #64]
	cbz	x8, L13089c
	cbz	x19, L13089c
	mov	x0, x19
	ldr	x1, [sp, #136]
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	tbz	w0, #0, L13089c
L130868:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x27, [sp, #128]
L130874:
	mov	x0, x23
	ldr	x1, [sp, #152]
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	ldp	x8, x1, [sp, #80]
	csel	x0, x8, x21, ne
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L1308a8
L13089c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x27, [sp, #128]
L1308a8:
	add	x25, x25, #1
	ldr	x8, [sp, #144]
	cmp	x25, x8
	b.lo	L1305f0
	add	x2, sp, #240
	add	x3, sp, #496
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #144]
	cbnz	x0, L1305a4
L1308d8:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	adrp	x8, #3112960
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	adrp	x8, #3092480
	ldr	x1, [x8, #2480]  // sel catalogIDs
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #176
	add	x3, sp, #368
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x28, [sp, #104]
	cbz	x0, L1309d0
	mov	x22, x0
	ldr	x8, [sp, #192]
	ldr	x20, [x8]
	adrp	x26, #3088384
L130950:
	mov	x27, #0
	ldr	x23, [x26, #3928]
	adrp	x8, #3088384
	ldr	x24, [x8, #3936]  // sel addObject:
L130960:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L130978
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L130978:
	ldr	x8, [sp, #184]
	ldr	x25, [x8, x27, lsl #3]
	mov	x0, x28
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L1309a4
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
L1309a4:
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L130960
	add	x2, sp, #176
	add	x3, sp, #368
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L130950
L1309d0:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3092480
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x19
	ldr	x20, [sp, #80]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x21, [sp, #72]
	ldr	x22, [sp, #16]
	b	L130a38
L130a24:
	adrp	x8, #2736128
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x19, x0
L130a38:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2736128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L130a8c
	mov	x0, x19
	add	sp, sp, #768
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L130a8c:
	bl	imp___stack_chk_fail

// @function 130a90 CLDRegistry -defFor:entry: @32@0:8@16@24
CLDRegistry_defFor_entry__130a90:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x20, x3
	mov	x26, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x26, #16]
	adrp	x8, #3092480
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3117056
	ldr	x0, [x8, #152]
	adrp	x8, #3088384
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x25, #3112960
	adrp	x28, #2736128
	ldr	x28, [x28, #784]
	adrp	x21, #3112960
	str	x27, [sp, #72]
	stp	x24, x19, [sp, #48]
	str	x26, [sp, #32]
	cbz	x24, L130c5c
	adrp	x8, #3104768
	ldr	x1, [x8, #1960]  // sel setBid:
	mov	x0, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3092480
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x22
	str	x1, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3092480
	ldr	x1, [x8, #2664]  // sel desc
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #1968]  // sel setDesc:
	mov	x0, x22
	str	x1, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3100672
	ldr	x1, [x8, #768]  // sel symbol
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #1976]  // sel setSymbol:
	mov	x0, x22
	str	x1, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3092480
	ldr	x1, [x8, #2672]  // sel c1
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #1984]  // sel setC1:
	mov	x0, x22
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #3100672
	ldr	x1, [x8, #1800]  // sel c2
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #1992]  // sel setC2:
	mov	x0, x22
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #3088384
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	b	L130fcc
L130c5c:
	adrp	x2, #2854912  // str "custom"
	add	x2, x2, #3968
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, #2584]
	adrp	x8, #3088384
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3088384
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x8, [x28]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x24, x0
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x28
	mov	x28, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x8, [x19]
	cmp	w0, #0
	csel	x0, x28, x8, ne
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3104768
	ldr	x1, [x8, #1960]  // sel setBid:
	mov	x0, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3104768
	ldr	x1, [x8, #2064]  // sel setCustom:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3104768
	ldr	x20, [x8, #1976]  // sel setSymbol:
	adrp	x2, #2912256  // str "cld:custom"
	add	x2, x2, #96
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3104768
	ldr	x27, [x8, #1984]  // sel setC1:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #35834
	movk	w2, #167, lsl #16
	bl	imp_objc_msgSend
	adrp	x8, #3104768
	ldr	x28, [x8, #1992]  // sel setC2:
	mov	x0, x22
	mov	x1, x28
	mov	w2, #29366
	movk	w2, #244, lsl #16
	bl	imp_objc_msgSend
	adrp	x2, #2854912  // str "title"
	add	x2, x2, #4000
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x21, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x20, [sp, #64]
	stp	x28, x27, [sp, #16]
	tbz	w0, #0, L130e04
	adrp	x2, #2854912  // str "title"
	add	x2, x2, #4000
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L130e14
L130e04:
	adrp	x0, #2912256  // str "\u0411\u0435\u0439\u0434\u0436"
	add	x0, x0, #128
	bl	sub_38ac0
	mov	x29, x29
L130e14:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x22
	str	x1, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #2854912  // str "desc"
	add	x2, x2, #4032
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L130ecc
	adrp	x2, #2854912  // str "desc"
	add	x2, x2, #4032
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #1968]  // sel setDesc:
	mov	x0, x22
	str	x1, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L130ee8
L130ecc:
	adrp	x8, #3104768
	ldr	x1, [x8, #1968]  // sel setDesc:
	adrp	x2, #2830336  // str ""
	add	x2, x2, #2368
	mov	x0, x22
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
L130ee8:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x2, #2846720  // str "img"
	add	x2, x2, #1664
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3112960
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L130fb4
	adrp	x2, #2846720  // str "img"
	add	x2, x2, #1664
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2846720  // str "https://"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cbz	w24, L130fbc
	adrp	x2, #2846720  // str "img"
	add	x2, x2, #1664
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #2072]  // sel setImageURL:
	mov	x0, x22
	mov	x2, x28
	bl	imp_objc_msgSend
L130fb4:
	mov	x0, x28
	bl	imp_objc_release
L130fbc:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x27, [sp, #72]
	ldr	x19, [sp, #56]
L130fcc:
	adrp	x2, #2912256  // str "grants"
	add	x2, x2, #32
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x19, #3112960
	ldr	x0, [x19, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x21, #2732032
	ldr	x21, [x21, #784]
	ldr	x8, [x21]
	cmp	w0, #0
	csel	x0, x28, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x8, [x21]
	cmp	w0, #0
	csel	x0, x24, x8, ne
	bl	imp_objc_retain
	mov	x19, x27
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x28, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2863104  // str "bughunter"
	add	x2, x2, #1152
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x19, #3108864
	cbz	w0, L1311bc
	adrp	x2, #2908160  // str "lvl"
	add	x2, x2, #160
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3084288
	ldr	x24, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L1311b4
	adrp	x2, #2908160  // str "lvl"
	add	x2, x2, #160
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x24, #2
	b.lt	L1311bc
	adrp	x2, #2908160  // str "Bug Hunter II"
	add	x2, x2, #192
	mov	x0, x22
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x0, #2908160  // str "\u041e\u0445\u043e\u0442\u043d\u0438\u043a \u0437\u0430 \u0431\u0430\u0433\u0430\u043c\u0438. \u0421\u043e\u043e\u0431\u0449\u0438\u043b \u043e \u0441\u0435\u0440\u044c\u0451\u0437\u043d\u043e\u043c \u0431\u0430\u0433\u0435 \u0438\u043b\u0438 \u043e \u043c\u043d\u043e\u0433\u0438\u0445 \u043d\u0435\u0431\u043e\u043b\u044c\u0448\u0438\u0445."
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #2908160  // str "cld:net2"
	add	x2, x2, #256
	mov	x0, x22
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #24]
	mov	w2, #59018
	movk	w2, #253, lsl #16
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w2, #40459
	movk	w2, #245, lsl #16
	bl	imp_objc_msgSend
	b	L1311bc
L1311b4:
	mov	x0, x20
	bl	imp_objc_release
L1311bc:
	adrp	x2, #2842624  // str "note"
	add	x2, x2, #2176
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L131220
	adrp	x2, #2842624  // str "note"
	add	x2, x2, #2176
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	b	L131224
L131220:
	str	xzr, [sp, #64]
L131224:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #2838528  // str "idea"
	add	x2, x2, #320
	ldr	x0, [sp, #72]
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x20, #3084288
	cbz	w0, L1312bc
	ldr	x1, [x20, #2944]
	ldr	x0, [sp, #64]
	bl	imp_objc_msgSend
	cbz	x0, L1312bc
	ldr	x21, [x19, #2632]
	adrp	x0, #2908160  // str "\u0412\u044b\u0434\u0430\u0451\u0442\u0441\u044f \u0437\u0430 \u0438\u0434\u0435\u044e \u0444\u0438\u0448\u043a\u0438 \u00ab%@\u00bb, \u043a\u043e\u0442\u043e\u0440\u0430\u044f \u0431\u044b\u043b\u0430 \u0440\u0435\u0430\u043b\u0438\u0437\u043e\u0432\u0430\u043d\u0430 \u0432 SkyTok."
	add	x0, x0, #288
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	ldr	x8, [sp, #64]
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1312bc:
	adrp	x2, #2883584  // str "byName"
	add	x2, x2, #384
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x19, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L131320
	adrp	x2, #2883584  // str "byName"
	add	x2, x2, #384
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L131324
L131320:
	mov	x24, #0
L131324:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x28, [x20, #2944]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L1313c4
	adrp	x8, #3108864
	ldr	x21, [x8, #2928]
	adrp	x2, #2908160  // str "by"
	add	x2, x2, #64
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #2056]  // sel isOwnerUID:
	ldr	x0, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L1313c4
	mov	x0, x24
	bl	imp_objc_release
	adrp	x24, #2904064  // str "nebeesny"
	add	x24, x24, #1568
L1313c4:
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L131434
	adrp	x2, #2908160  // str "grants"
	add	x2, x2, #32
	ldr	x0, [sp, #56]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3108864
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w20, #0, L131434
	mov	x0, x24
	bl	imp_objc_release
	adrp	x24, #2904064  // str "nebeesny"
	add	x24, x24, #1568
L131434:
	ldr	x21, [sp, #48]
	adrp	x8, #3100672
	ldr	x1, [x8, #2080]  // sel setGrantedBy:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x2, #2830336  // str "at"
	add	x2, x2, #2720
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3088384
	ldr	x26, [x8, #648]  // sel doubleValue
	adrp	x8, #3084288
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L131514
	adrp	x2, #2830336  // str "at"
	add	x2, x2, #2720
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d8, #0.0
	ldr	x20, [sp, #56]
	b.le	L131520
	adrp	x8, #3108864
	ldr	x0, [x8, #2872]
	adrp	x8, #3092480
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #2088]  // sel setGrantedAt:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	L131534
L131514:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x20, [sp, #56]
L131520:
	adrp	x8, #3100672
	ldr	x1, [x8, #2088]  // sel setGrantedAt:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
L131534:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #192
	b	imp_objc_autoreleaseReturnValue

// @function 13158c CLDRegistry -badgeDefsForUID: @24@0:8@16
CLDRegistry_badgeDefsForUID__13158c:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x0
	adrp	x8, #2732032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #2056]  // sel isOwnerUID:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2904064  // str "nebeesny"
	add	x8, x8, #1568
	cmp	w0, #0
	csel	x3, x8, xzr, ne
	adrp	x8, #3088384
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3108864
	ldr	x0, [x8, #2784]
	adrp	x8, #3084288
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3108864
	ldr	x0, [x8, #2928]
	adrp	x8, #3088384
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	str	x19, [sp]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #2096]  // sel validIDsIn:uid:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x23
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L131754
	mov	x25, x0
	ldr	x8, [sp, #32]
	ldr	x19, [x8]
L1316c0:
	mov	x24, #0
	adrp	x8, #3100672
	ldr	x26, [x8, #2104]  // sel defFor:entry:
	adrp	x8, #3084288
	ldr	x27, [x8, #3936]  // sel addObject:
L1316d4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1316ec
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1316ec:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x24, lsl #3]
	mov	x0, x20
	mov	x1, x26
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	L1316d4
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1316c0
L131754:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2732032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1317a8
	mov	x0, x22
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L1317a8:
	bl	imp___stack_chk_fail

// @function 1317ac CLDRegistry -framesForUID: @24@0:8@16
CLDRegistry_framesForUID__1317ac:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x22, x0
	adrp	x8, #2732032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L131a90
	adrp	x8, #3108864
	ldr	x0, [x8, #2784]
	adrp	x8, #3084288
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #3088384
	ldr	x1, [x8, #3288]  // sel badgesForUID:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #2863104  // str "supporter"
	add	x2, x2, #1088
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L13187c
	adrp	x8, #3084288
	ldr	x1, [x8, #3936]  // sel addObject:
	adrp	x2, #2850816  // str "rays"
	add	x2, x2, #2272
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
L13187c:
	adrp	x8, #3088384
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x22
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2891776  // str "frames"
	add	x2, x2, #2272
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3108864
	ldr	x0, [x8, #2592]
	adrp	x8, #3084288
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3084288
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L131a7c
	stp	x19, x20, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	str	x21, [sp]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #3084288
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #176
	str	x0, [sp, #56]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L131a6c
	mov	x28, x0
	ldr	x8, [sp, #80]
	adrp	x23, #3108864
	ldr	x21, [x8]
L131944:
	mov	x26, #0
	adrp	x8, #3084288
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #32]
L13195c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L131974
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L131974:
	ldr	x8, [sp, #72]
	ldr	x19, [x8, x26, lsl #3]
	ldr	x0, [x23, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L131a40
	adrp	x8, #2850816  // str "rays"
	add	x9, x8, #2272
	adrp	x8, #2842624  // str "catears"
	add	x8, x8, #1088
	stp	x9, x8, [sp, #136]
	adrp	x8, #2842624  // str "catears2"
	add	x9, x8, #1152
	nop
	add	x8, x8, #1216
	stp	x9, x8, [sp, #152]
	adrp	x8, #2842624  // str "lace"
	add	x8, x8, #1280
	str	x8, [sp, #168]
	adrp	x8, #3108864
	ldr	x0, [x8, #2592]
	add	x2, sp, #136
	mov	x1, x22
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x20, [sp, #48]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L131a38
	ldr	x0, [sp, #40]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w20, #0, L131a40
	ldp	x1, x0, [sp, #32]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L131a40
L131a38:
	mov	x0, x27
	bl	imp_objc_release
L131a40:
	add	x26, x26, #1
	cmp	x26, x28
	b.lo	L13195c
	add	x2, sp, #64
	add	x3, sp, #176
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L131944
L131a6c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldp	x19, x20, [sp, #8]
	ldr	x21, [sp]
L131a7c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	L131aa4
L131a90:
	adrp	x8, #2732032
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	str	x0, [sp, #40]
L131aa4:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2732032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L131ae8
	ldr	x0, [sp, #40]
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	b	imp_objc_autoreleaseReturnValue
L131ae8:
	bl	imp___stack_chk_fail

// @function 131aec CLDRegistry -frameIDForUID: @24@0:8@16
CLDRegistry_frameIDForUID__131aec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L131bbc
	adrp	x8, #3088384
	ldr	x1, [x8, #2728]  // sel framesForUID:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L131bc4
	adrp	x8, #3088384
	ldr	x1, [x8, #688]  // sel currentUID
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3084288
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L131bcc
	adrp	x8, #3108864
	ldr	x0, [x8, #2568]
	adrp	x8, #3084288
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2871296  // str "avatar.frameID"
	add	x2, x2, #1152
	b	L131bf0
L131bbc:
	mov	x21, #0
	b	L131ca8
L131bc4:
	mov	x21, #0
	b	L131ca0
L131bcc:
	mov	x0, x19
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2908160  // str "fr"
	add	x2, x2, #320
L131bf0:
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3108864
	ldr	x0, [x8, #2632]
	adrp	x8, #3084288
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L131c7c
	adrp	x2, #2871296  // str "none"
	add	x2, x2, #1120
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L131c58
	mov	x21, #0
	b	L131c98
L131c58:
	adrp	x8, #3084288
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L131c7c
	mov	x0, x22
	bl	imp_objc_retain
	b	L131c94
L131c7c:
	adrp	x8, #3084288
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L131c94:
	mov	x21, x0
L131c98:
	mov	x0, x22
	bl	imp_objc_release
L131ca0:
	mov	x0, x20
	bl	imp_objc_release
L131ca8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 131cc8 CLDRegistry -anyFrames B16@0:8
CLDRegistry_anyFrames_131cc8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #480
	mov	x19, x0
	adrp	x8, #2732032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #3100672
	ldr	x1, [x8, #2024]  // sel sharedMap
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #2732032
	ldr	x21, [x21, #784]
	ldr	x8, [x21]
	cmp	x0, #0
	csel	x8, x8, x0, eq
	stur	x8, [x29, #-240]
	adrp	x8, #3100672
	ldr	x1, [x8, #2032]  // sel localMap
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x21]
	cmp	x0, #0
	csel	x8, x8, x0, eq
	stur	x8, [x29, #-232]
	adrp	x8, #3108864
	ldr	x0, [x8, #2592]
	adrp	x8, #3084288
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13203c
	ldr	x8, [sp, #144]
	adrp	x9, #3092480
	adrp	x23, #3084288
	adrp	x24, #3084288
	adrp	x28, #3088384
	ldr	x25, [x8]
	adrp	x22, #3108864
	str	x21, [sp, #40]
	str	x20, [sp, #24]
	str	x25, [sp]
L131de8:
	mov	x19, #0
	ldr	x26, [x9, #32]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x26, [sp, #8]
L131dfc:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L131e14
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L131e14:
	ldr	x8, [sp, #136]
	str	x19, [sp, #32]
	ldr	x0, [x8, x19, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #64
	add	x3, sp, #192
	str	x0, [sp, #56]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L131ff4
	ldr	x8, [sp, #80]
	ldr	x25, [x8]
L131e60:
	mov	x21, #0
	ldr	x26, [x23, #2928]
	ldr	x27, [x24, #2936]
	ldr	x28, [x28, #456]
	adrp	x8, #3084288
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #48]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	adrp	x8, #3084288
	ldr	x19, [x8, #3520]  // sel count
L131e8c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L131ea4
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L131ea4:
	ldr	x8, [sp, #72]
	ldr	x23, [x8, x21, lsl #3]
	ldr	x0, [x22, #2584]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L131ef0
	mov	x0, x23
	mov	x1, x28
	adrp	x2, #2834432  // str "badges"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L131ef4
L131ef0:
	mov	x20, #0
L131ef4:
	adrp	x8, #3108864
	ldr	x0, [x8, #2592]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L131f30
	mov	x0, x20
	ldr	x1, [sp, #48]
	adrp	x2, #2863104  // str "supporter"
	add	x2, x2, #1088
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13204c
L131f30:
	ldr	x0, [x22, #2584]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L131f74
	mov	x0, x23
	mov	x1, x28
	adrp	x2, #2891776  // str "frames"
	add	x2, x2, #2272
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L131f78
L131f74:
	mov	x23, #0
L131f78:
	adrp	x8, #3108864
	ldr	x0, [x8, #2592]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L131fac
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	cbnz	x0, L132044
L131fac:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x24, x21
	b.ne	L131e8c
	add	x2, sp, #64
	add	x3, sp, #192
	ldr	x0, [sp, #56]
	ldr	x20, [sp, #24]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x23, #3084288
	adrp	x24, #3084288
	adrp	x28, #3088384
	cbnz	x0, L131e60
L131ff4:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldp	x19, x21, [sp, #32]
	add	x19, x19, #1
	ldp	x25, x8, [sp]
	cmp	x19, x8
	ldr	x26, [sp, #16]
	b.ne	L131dfc
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w19, #0
	adrp	x9, #3088384
	cbnz	x0, L131de8
	b	L132064
L13203c:
	mov	w19, #0
	b	L132064
L132044:
	mov	x0, x23
	bl	imp_objc_release
L13204c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	w19, #1
	ldr	x21, [sp, #40]
L132064:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2727936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1320a8
	mov	x0, x19
	add	sp, sp, #480
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1320a8:
	bl	imp___stack_chk_fail

// @function 1320ac CLDRegistry -frameInfoForUID: @24@0:8@16
CLDRegistry_frameInfoForUID__1320ac:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3088384
	ldr	x22, [x8, #3952]  // sel frameIDForUID:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L1322a4
	adrp	x8, #3104768
	ldr	x23, [x8, #2912]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #2112]  // sel dictionaryWithObject:forKey:
	adrp	x3, #2887680  // str "frame"
	add	x3, x3, #2208
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2904064  // str "frameAt"
	add	x2, x2, #352
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3084288
	ldr	x2, [x8, #648]  // sel doubleValue
	adrp	x8, #3080192
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #3084288
	cbz	w24, L132208
	adrp	x2, #2904064  // str "frameAt"
	add	x2, x2, #352
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x25, #656]
	adrp	x3, #2826240  // str "at"
	add	x3, x3, #2720
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L132208:
	adrp	x2, #2904064  // str "frameBy"
	add	x2, x2, #384
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3104768
	ldr	x0, [x8, #2632]
	adrp	x8, #3080192
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L1322a8
	adrp	x2, #2904064  // str "frameBy"
	add	x2, x2, #384
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x25, #656]
	adrp	x3, #2904064  // str "by"
	add	x3, x3, #64
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L1322a8
L1322a4:
	mov	x21, #0
L1322a8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 1322d4 CLDRegistry -badgesForUID: @24@0:8@16
CLDRegistry_badgesForUID__1322d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3096576
	ldr	x20, [x8, #2056]  // sel isOwnerUID:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2899968  // str "nebeesny"
	add	x8, x8, #1568
	cmp	w0, #0
	csel	x3, x8, xzr, ne
	adrp	x8, #3084288
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x0, [x8, #2928]
	adrp	x8, #3084288
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3096576
	ldr	x1, [x8, #2096]  // sel validIDsIn:uid:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1323b0 CLDRegistry -nameForUID: @24@0:8@16
CLDRegistry_nameForUID__1323b0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3104768
	ldr	x0, [x8, #2928]
	adrp	x8, #3084288
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3084288
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2834432  // str "name"
	add	x2, x2, #1792
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x26, #3104768
	ldr	x0, [x26, #2632]
	adrp	x8, #3080192
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3080192
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L132498
	adrp	x8, #3080192
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L132498
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L132530
L132498:
	adrp	x8, #3084288
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #2834432  // str "name"
	add	x2, x2, #1792
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x26, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, #0
	cbz	w8, L132520
	adrp	x8, #3080192
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
L132520:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L132530:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 13255c CLDRegistry -nickForUID: @24@0:8@16
CLDRegistry_nickForUID__13255c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3084288
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2871296  // str "nick"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3104768
	ldr	x0, [x8, #2632]
	adrp	x8, #3080192
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, #0
	cbz	w8, L1325f8
	adrp	x8, #3080192
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x19, eq
L1325f8:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 132618 CLDRegistry -uidForUsername: @24@0:8@16
CLDRegistry_uidForUsername__132618:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	mov	x21, x0
	adrp	x8, #2727936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3104768
	ldr	x0, [x8, #2928]
	adrp	x8, #3084288
	ldr	x1, [x8, #3560]  // sel normalizeUsername:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1328ac
	str	x23, [sp, #24]
	adrp	x8, #3104768
	ldr	x0, [x8, #2568]
	adrp	x8, #3080192
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2887680  // str "social.meCache"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3104768
	ldr	x0, [x8, #2584]
	adrp	x8, #3080192
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	str	x19, [sp, #16]
	str	x21, [sp]
	tbz	w0, #0, L1328b4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3080192
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13289c
	ldr	x8, [sp, #176]
	ldr	x19, [x8]
	adrp	x8, #3084288
	adrp	x9, #3084288
	adrp	x10, #3084288
	adrp	x11, #3080192
	str	x20, [sp, #8]
L13274c:
	mov	x24, #0
	ldr	x20, [x8, #456]
	ldr	x12, [x9, #1904]
	ldr	x8, [x10, #608]
	stp	x8, x12, [sp, #64]
	ldr	x8, [x11, #3512]
	stp	x20, x8, [sp, #48]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L132770:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L132788
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L132788:
	ldr	x8, [sp, #168]
	ldr	x21, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3104768
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L132858
	mov	x0, x22
	mov	x1, x20
	adrp	x2, #2834432  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x19
	mov	x19, x0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x27
	mov	x27, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x27, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x19, x20
	ldr	x20, [sp, #48]
	bl	imp_objc_release
	tbnz	w25, #0, L132ab8
L132858:
	mov	x0, x22
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	L132770
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x27
	ldr	x20, [sp, #8]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	adrp	x9, #3084288
	adrp	x10, #3084288
	adrp	x11, #3080192
	cbnz	x0, L13274c
L13289c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x21, [sp]
	b	L1328bc
L1328ac:
	mov	x21, #0
	b	L132bd4
L1328b4:
	adrp	x8, #3080192
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
L1328bc:
	adrp	x8, #3096576
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x26, [sp, #24]
	cbz	x0, L132acc
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	stp	x8, x27, [sp, #40]
	adrp	x8, #3084288
	adrp	x9, #3084288
	adrp	x10, #3084288
	adrp	x11, #3080192
	str	x20, [sp, #8]
L132924:
	mov	x24, #0
	ldr	x28, [x8, #456]
	ldr	x12, [x9, #1904]
	ldr	x8, [x10, #608]
	stp	x12, x8, [sp, #56]
	ldr	x8, [x11, #3512]
	str	x8, [sp, #72]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #32]
L13294c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	L132968
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L132968:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3104768
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x22, x8, ne
	bl	imp_objc_retain
	mov	x19, x0
	mov	x20, x28
	mov	x1, x28
	adrp	x2, #2834432  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #72]
	mov	x23, x26
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w26, #0, L132a9c
	add	x24, x24, #1
	ldr	x8, [sp, #32]
	cmp	x8, x24
	ldr	x27, [sp, #48]
	mov	x26, x23
	mov	x28, x20
	b.ne	L13294c
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x0, x27
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	adrp	x9, #3084288
	adrp	x10, #3084288
	adrp	x11, #3080192
	cbnz	x0, L132924
	b	L132af4
L132a9c:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x27, [sp, #48]
	mov	x22, x27
	ldr	x19, [sp, #16]
	b	L132bbc
L132ab8:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	ldp	x19, x23, [sp, #16]
	b	L132bbc
L132acc:
	adrp	x8, #3084288
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x9, [x8, #1904]
	nop
	ldr	x8, [x8, #608]
	stp	x9, x8, [sp, #56]
	adrp	x8, #3080192
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #72]
L132af4:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x1, [x8, #3392]  // sel lastViewed
	ldr	x0, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2834432  // str "name"
	add	x2, x2, #1792
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #72]
	mov	x20, x26
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w24, L132bb0
	adrp	x2, #2826240  // str "uid"
	add	x2, x2, #2048
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L132bb4
L132bb0:
	mov	x21, #0
L132bb4:
	ldr	x19, [sp, #16]
	mov	x23, x20
L132bbc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L132bd4:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2727936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L132c18
	mov	x0, x21
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L132c18:
	bl	imp___stack_chk_fail

// @function 132c1c CLDRegistry -lastGrantForUID: @24@0:8@16
CLDRegistry_lastGrantForUID__132c1c:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2727936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3084288
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3084288
	ldr	x19, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2904064  // str "grants"
	add	x2, x2, #32
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3104768
	ldr	x0, [x8, #2584]
	adrp	x8, #3080192
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3080192
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x24, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3088384
	ldr	x1, [x8, #32]  // sel allValues
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3080192
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x22
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L132e78
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x23, [x8]
	fmov	d8, xzr
L132d4c:
	mov	x25, x22
	mov	x22, #0
	adrp	x8, #3084288
	ldr	x26, [x8, #648]  // sel doubleValue
L132d5c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L132d74
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L132d74:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x22, lsl #3]
	adrp	x8, #3104768
	ldr	x27, [x8, #2584]
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x28, x8, ne
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x19
	adrp	x2, #2826240  // str "at"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d8, d9
	fcsel	d8, d9, d8, mi
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	L132d5c
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x22, x25
	mov	x0, x25
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L132d4c
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.le	L132e80
	adrp	x8, #3104768
	ldr	x0, [x8, #2872]
	adrp	x8, #3088384
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	b	L132e84
L132e78:
	mov	x0, x22
	bl	imp_objc_release
L132e80:
	mov	x0, #0
L132e84:
	ldur	x8, [x29, #-112]
	adrp	x9, #2727936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L132ec0
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L132ec0:
	bl	imp___stack_chk_fail

// @function 132ec4 CLDRegistry -granterSummaryForUID: @24@0:8@16
CLDRegistry_granterSummaryForUID__132ec4:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #2727936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #3084288
	ldr	x1, [x8, #2456]  // sel badgeDefsForUID:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L133188
	mov	x24, x0
	str	x20, [sp]
	mov	x27, #0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
L132f64:
	mov	x25, #0
	adrp	x8, #3084288
	ldr	x23, [x8, #2648]  // sel grantedBy
	nop
	ldr	x9, [x8, #2656]
	nop
	ldr	x8, [x8, #504]
	stp	x8, x9, [sp, #24]
	adrp	x8, #3096576
	ldr	x8, [x8, #2128]  // sel distantPast
	str	x8, [sp, #16]
	str	x24, [sp, #40]
L132f94:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L132fac
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L132fac:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x25, lsl #3]
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1330d0
	cbz	x27, L133050
	mov	x24, x23
	mov	x23, x22
	mov	x0, x28
	ldr	x20, [sp, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x27
	cbz	x0, L133060
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #24]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
	cmp	x21, #1
	b	L1330b0
L133050:
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, #0
	b	L1330c4
L133060:
	adrp	x8, #3100672
	ldr	x0, [x8, #2872]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #24]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
	cmp	x27, #1
L1330b0:
	mov	x22, x23
	mov	x23, x24
	ldr	x24, [sp, #40]
	mov	x27, x20
	b.ne	L1330d8
L1330c4:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x27, x0
L1330d0:
	mov	x0, x19
	bl	imp_objc_release
L1330d8:
	add	x25, x25, #1
	cmp	x25, x24
	b.lo	L132f94
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x26
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L132f64
	mov	x0, x26
	bl	imp_objc_release
	cbz	x27, L133198
	adrp	x0, #2899968  // str "\u0432\u044b\u0434\u0430\u043b @"
	add	x0, x0, #416
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autorelease
	mov	x19, x0
	b	L13319c
L133188:
	mov	x0, x26
	bl	imp_objc_release
	mov	x19, #0
	b	L1331a0
L133198:
	mov	x19, #0
L13319c:
	ldr	x20, [sp]
L1331a0:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2723840
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1331e4
	mov	x0, x19
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L1331e4:
	bl	imp___stack_chk_fail

// @function 1331e8 CLDRegistry -allUIDs @16@0:8
CLDRegistry_allUIDs_1331e8:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3092480
	ldr	x1, [x8, #2120]  // sel mergedMap
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #3728]  // sel allKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1232896
	ldr	d0, [x8, #1776]
	adr	x8, #124
	nop
	adrp	x9, #2727936
	add	x9, x9, #784
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #3080192
	ldr	x21, [x8, #1072]  // sel sortedArrayUsingComparator:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 1337e4 CLDRegistry -storeLocal: v24@0:8@16
CLDRegistry_storeLocal__1337e4:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2024]  // sel sharedMap
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3100672
	ldr	x0, [x8, #2912]
	adrp	x8, #3080192
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2723840
	ldr	x8, [x8, #760]
	str	x8, [sp, #112]
	adrp	x8, #1232896
	ldr	d0, [x8, #1776]
	str	d0, [sp, #120]
	adr	x8, #612
	nop
	adrp	x9, #2801664
	add	x9, x9, #312
	stp	x8, x9, [sp, #128]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #144]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #24]
	str	x0, [sp, #152]
	adrp	x8, #3092480
	ldr	x1, [x8, #2040]  // sel enumerateKeysAndObjectsUsingBlock:
	add	x2, sp, #112
	mov	x0, x26
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #3076096
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #176
	str	x0, [sp, #40]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L133a1c
	mov	x24, x0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
L133908:
	mov	x19, #0
	adrp	x8, #3080192
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #3076096
	ldr	x8, [x8, #2728]  // sel numberWithBool:
	str	x8, [sp, #32]
	adrp	x8, #3076096
	ldr	x27, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	adrp	x8, #3080192
	ldr	x28, [x8, #656]  // sel setObject:forKeyedSubscript:
L133930:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L133948
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L133948:
	ldr	x8, [sp, #56]
	ldr	x20, [x8, x19, lsl #3]
	mov	x0, x26
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L1339f0
	adrp	x8, #2895872  // str "_deleted"
	add	x8, x8, #2048
	str	x8, [sp, #160]
	adrp	x8, #3100672
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #168]
	adrp	x8, #3100672
	ldr	x0, [x8, #2584]
	add	x2, sp, #168
	add	x3, sp, #160
	mov	x1, x27
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #24]
	mov	x1, x28
	mov	x2, x21
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1339f0:
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L133930
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L133908
L133a1c:
	ldr	x22, [sp, #40]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3100672
	ldr	x0, [x8, #2568]
	adrp	x8, #3076096
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2895872  // str "badges.byUID"
	add	x3, x3, #1632
	ldr	x19, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x9, [sp, #8]
	ldr	x8, [x9, #64]
	add	x8, x8, #1
	str	x8, [x9, #64]
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2723840
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L133adc
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	add	sp, sp, #416
	ret
L133adc:
	bl	imp___stack_chk_fail

// @function 133b90 CLDRegistry -saveMap: v24@0:8@16
CLDRegistry_saveMap__133b90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2136]  // sel storeLocal:
	bl	imp_objc_msgSend
	adrp	x8, #3092480
	ldr	x1, [x8, #2144]  // sel schedulePublish
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 133bc4 CLDRegistry -editableEntry:in:name:nick: @48@0:8@16@24@32@40
CLDRegistry_editableEntry_in_name_nick__133bc4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #560
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	str	x0, [sp, #16]
	adrp	x8, #2723840
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #24]
	adrp	x8, #3080192
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x21
	mov	x1, x23
	str	x22, [sp, #40]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x28, #3100672
	ldr	x0, [x28, #2584]
	adrp	x8, #3076096
	ldr	x27, [x8, #2928]  // sel class
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3076096
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x21, #2723840
	ldr	x21, [x21, #784]
	ldr	x8, [x21]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x2, #2899968  // str "grants"
	add	x2, x2, #32
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x28, #2584]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x26, #2723840
	ldr	x26, [x26, #776]
	adrp	x25, #3076096
	str	x22, [sp, #48]
	stp	x27, x24, [sp, #96]
	tbnz	w20, #0, L134030
	adrp	x8, #3100672
	ldr	x0, [x8, #2912]
	adrp	x8, #3080192
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	adrp	x8, #3092480
	ldr	x1, [x8, #2048]  // sel ownerUID
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x28
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	ldr	x19, [x8, #2584]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x8, [x21]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x19, x0
	str	x20, [sp]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #2826240  // str "badges"
	add	x2, x2, #3648
	mov	x0, x19
	str	x23, [sp, #8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x26]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x25, #2776]
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x23, x21
	mov	x0, x21
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x24
	cbz	x0, L133fd8
	mov	x21, x0
	ldr	x8, [sp, #192]
	ldr	x26, [x8]
L133e30:
	mov	x24, #0
	adrp	x8, #3076096
	ldr	x9, [x8, #2736]  // sel numberWithInt:
	nop
	ldr	x8, [x8, #2752]
	stp	x8, x9, [sp, #72]
	adrp	x8, #3076096
	ldr	x25, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #3080192
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #88]
L133e5c:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L133e74
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L133e74:
	ldr	x8, [sp, #184]
	ldr	x20, [x8, x24, lsl #3]
	adrp	x8, #3100672
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x28, L133fa8
	cbz	w0, L133fa8
	adrp	x8, #2899968  // str "by"
	add	x9, x8, #64
	adrp	x8, #2875392  // str "byName"
	add	x8, x8, #384
	stp	x9, x8, [sp, #368]
	adrp	x8, #2895872  // str "nebeesny"
	add	x8, x8, #1568
	stp	x28, x8, [x29, #-248]
	adrp	x8, #2822144  // str "at"
	add	x8, x8, #2720
	str	x8, [sp, #384]
	adrp	x8, #3100672
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #80]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-232]
	adrp	x8, #3100672
	ldr	x0, [x8, #2584]
	sub	x2, x29, #248
	add	x3, sp, #368
	ldr	x1, [sp, #72]
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x1, x25
	adrp	x2, #2838528  // str "beta"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	adrp	x19, #2854912  // str "developer"
	add	x19, x19, #1024
	tbnz	w0, #0, L133f70
	mov	x0, x20
	mov	x1, x25
	adrp	x2, #2899968  // str "early"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	adrp	x19, #2895872  // str "old"
	add	x19, x19, #2400
	tbnz	w0, #0, L133f70
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
L133f70:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #88]
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldp	x27, x19, [sp, #96]
L133fa8:
	add	x24, x24, #1
	cmp	x24, x21
	b.lo	L133e5c
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x0, x23
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L133e30
	b	L133fe4
L133fd8:
	adrp	x8, #3080192
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #88]
L133fe4:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x3, #2899968  // str "grants"
	add	x3, x3, #32
	ldr	x0, [sp]
	ldr	x1, [sp, #88]
	ldr	x23, [sp, #64]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x24, x19
	ldr	x22, [sp, #48]
	ldr	x23, [sp, #8]
	adrp	x25, #3072000
	adrp	x26, #2719744
	ldr	x26, [x26, #776]
L134030:
	adrp	x8, #3096576
	ldr	x0, [x8, #2784]
	adrp	x8, #3072000
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x2, #2822144  // str "badges"
	add	x2, x2, #3648
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3096576
	ldr	x0, [x8, #2592]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L1340c0
	adrp	x2, #2822144  // str "badges"
	add	x2, x2, #3648
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1340c8
L1340c0:
	ldr	x0, [x26]
	bl	imp_objc_retain
L1340c8:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x25, #2776]
	add	x2, sp, #112
	add	x3, sp, #240
	mov	x0, x20
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L134280
	mov	x21, x0
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, #2850816  // str "developer"
	add	x24, x24, #1024
L134108:
	mov	x25, #0
	adrp	x8, #3072000
	ldr	x22, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x28, [x8, #3928]
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #80]
L134128:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L134140
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L134140:
	ldr	x8, [sp, #120]
	ldr	x19, [x8, x25, lsl #3]
	adrp	x8, #3096576
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbz	w0, L134250
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	mov	x1, x22
	adrp	x2, #2834432  // str "beta"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x19, x24
	tbnz	w0, #0, L1341bc
	mov	x0, x26
	mov	x1, x22
	adrp	x2, #2895872  // str "early"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	adrp	x19, #2891776  // str "old"
	add	x19, x19, #2400
	tbnz	w0, #0, L1341bc
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
L1341bc:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w27, #0, L134250
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x1, x22
	adrp	x2, #2834432  // str "beta"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x19, x24
	tbnz	w0, #0, L134234
	mov	x0, x26
	mov	x1, x22
	adrp	x2, #2895872  // str "early"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	adrp	x19, #2891776  // str "old"
	add	x19, x19, #2400
	tbnz	w0, #0, L134234
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
L134234:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x1, x0, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L134250:
	add	x25, x25, #1
	cmp	x25, x21
	ldr	x27, [sp, #96]
	b.lo	L134128
	add	x2, sp, #112
	add	x3, sp, #240
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L134108
L134280:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3076096
	ldr	x19, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2822144  // str "badges"
	add	x3, x3, #3648
	ldr	x23, [sp, #48]
	mov	x0, x23
	mov	x1, x19
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	adrp	x8, #3076096
	ldr	x20, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2895872  // str "nicks"
	add	x2, x2, #448
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x2, #2895872  // str "nick2"
	add	x2, x2, #480
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	ldr	x0, [x8, #2928]
	adrp	x8, #3076096
	ldr	x1, [x8, #3560]  // sel normalizeUsername:
	ldr	x22, [sp, #32]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L134310
	mov	x20, x21
	b	L134340
L134310:
	adrp	x8, #3076096
	ldr	x1, [x8, #2632]  // sel nameForUID:
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x20
	cbz	x20, L134358
L134340:
	adrp	x3, #2826240  // str "name"
	add	x3, x3, #1792
	mov	x0, x23
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L134358:
	adrp	x8, #3096576
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x21, [sp, #24]
	mov	x0, x21
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbz	w0, L1343ac
	adrp	x8, #3072000
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L1343ac
	adrp	x3, #2863104  // str "nick"
	add	x3, x3, #1984
	mov	x0, x23
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L1343ac:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2719744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L134410
	mov	x0, x23
	add	sp, sp, #560
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L134410:
	bl	imp___stack_chk_fail

// @function 134414 CLDRegistry -setBadge:granted:forUID:name:nick: B52@0:8@16B24@28@36@44
CLDRegistry_setBadge_granted_forUID_name_nick__134414:
	adrp	x8, #3076096
	ldr	x1, [x8, #2816]  // sel setBadge:granted:forUID:name:nick:note:
	mov	x7, #0
	b	imp_objc_msgSend

// @function 134424 CLDRegistry -setFrame:granted:forUID:name: B44@0:8@16B24@28@36
CLDRegistry_setFrame_granted_forUID_name__134424:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x5
	mov	x21, x4
	mov	x25, x3
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3096576
	ldr	x0, [x8, #2928]
	adrp	x8, #3076096
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1345a8
	adrp	x8, #3072000
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1345a8
	adrp	x8, #3084288
	ldr	x1, [x8, #584]  // sel isOwnerCurrent
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L1345a8
	adrp	x8, #3088384
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3076096
	ldr	x26, [x8, #680]  // sel mutableCopy
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3088384
	ldr	x1, [x8, #2152]  // sel editableEntry:in:name:nick:
	mov	x0, x22
	mov	x2, x21
	mov	x3, x23
	mov	x4, x20
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3076096
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2879488  // str "frames"
	add	x2, x2, #2272
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3096576
	ldr	x0, [x8, #2592]
	adrp	x8, #3072000
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L134608
	adrp	x2, #2879488  // str "frames"
	add	x2, x2, #2272
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	b	L134628
L1345a8:
	adrp	x8, #3096576
	ldr	x0, [x8, #2560]
	adrp	x8, #3072000
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #2895872  // str "registry: frame %@ refused"
	add	x2, x2, #512
	bl	imp_objc_msgSend
	mov	w22, #0
L1345cc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret
L134608:
	adrp	x8, #3096576
	ldr	x0, [x8, #2784]
	adrp	x8, #3072000
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L134628:
	mov	x0, x27
	bl	imp_objc_release
	cbz	w25, L134660
	adrp	x8, #3072000
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x27, #2895872  // str "+"
	add	x27, x27, #576
	tbnz	w0, #0, L134680
	adrp	x8, #3072000
	add	x8, x8, #3936
	b	L134670
L134660:
	adrp	x27, #2813952  // str "-"
	add	x27, x27, #4000
	adrp	x8, #3076096
	add	x8, x8, #3776
L134670:
	ldr	x1, [x8]
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
L134680:
	adrp	x8, #3076096
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2879488  // str "frames"
	add	x3, x3, #2272
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	mov	x3, x21
	bl	imp_objc_msgSend
	adrp	x8, #3088384
	ldr	x1, [x8, #2160]  // sel saveMap:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	ldr	x25, [x8, #2560]
	adrp	x8, #3076096
	ldr	x1, [x8, #3504]  // sel currentUsername
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x0, [sp, #16]
	stp	x21, x27, [sp]
	adrp	x2, #2895872  // str "registry: uid %@ frame %@ %@ by @%@"
	add	x2, x2, #544
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	w22, #1
	b	L1345cc

// @function 134734 CLDRegistry -setBadge:granted:forUID:name:nick:note: B60@0:8@16B24@28@36@44@52
CLDRegistry_setBadge_granted_forUID_name_nick_note__134734:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x22, x7
	mov	x21, x6
	mov	x20, x5
	mov	x23, x4
	mov	x24, x3
	mov	x26, x0
	adrp	x8, #2719744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3096576
	ldr	x0, [x8, #2928]
	adrp	x8, #3076096
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x19, L134954
	cbz	x23, L134954
	adrp	x8, #3076096
	ldr	x1, [x8, #2488]  // sel canGrant:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L134954
	str	x25, [sp, #96]
	adrp	x8, #3088384
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3076096
	ldr	x28, [x8, #680]  // sel mutableCopy
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3088384
	ldr	x1, [x8, #2152]  // sel editableEntry:in:name:nick:
	mov	x0, x26
	str	x23, [sp, #64]
	mov	x2, x23
	str	x25, [sp, #112]
	mov	x3, x25
	stp	x21, x20, [sp, #80]
	mov	x4, x20
	mov	x5, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3076096
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2822144  // str "badges"
	add	x2, x2, #3648
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2895872  // str "grants"
	add	x2, x2, #32
	str	x20, [sp, #120]
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3096576
	ldr	x0, [x8, #2584]
	adrp	x8, #3072000
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3072000
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2719744
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x22, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	str	x28, [sp, #56]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x20, #3076096
	adrp	x22, #3076096
	str	x23, [sp, #104]
	str	w24, [sp, #44]
	str	x21, [sp, #72]
	cbz	w24, L13497c
	adrp	x8, #3072000
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L134a88
	adrp	x21, #2895872  // str "+"
	add	x21, x21, #576
	b	L134a7c
L134954:
	adrp	x8, #3096576
	ldr	x0, [x8, #2560]
	adrp	x8, #3072000
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #2895872  // str "registry: grant of %@ refused"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	w22, #0
	b	L1350c4
L13497c:
	adrp	x8, #3076096
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3076096
	ldr	x22, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3088384
	ldr	x1, [x8, #2000]  // sel isCustomID:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L134a74
	adrp	x23, #2838528  // str "custom"
	add	x23, x23, #3968
	mov	x21, x20
	ldr	x20, [sp, #120]
	mov	x0, x20
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3096576
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2719744
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x27, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x1, [x21, #656]
	mov	x0, x20
	mov	x20, x21
	mov	x2, x24
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L134a74:
	adrp	x21, #2813952  // str "-"
	add	x21, x21, #4000
L134a7c:
	ldp	x25, x27, [sp, #96]
	ldr	x23, [sp, #64]
	b	L134c80
L134a88:
	mov	x23, x20
	adrp	x8, #3072000
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2895872  // str "by"
	add	x8, x8, #64
	str	x8, [sp, #176]
	adrp	x8, #3076096
	ldr	x1, [x8, #688]  // sel currentUID
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x20, #2813952  // str ""
	add	x20, x20, #2368
	cmp	x0, #0
	csel	x8, x20, x0, eq
	stur	x8, [x29, #-152]
	adrp	x8, #2871296  // str "byName"
	add	x8, x8, #384
	str	x8, [sp, #184]
	ldr	x1, [x22, #3504]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x8, x20, x0, eq
	stur	x8, [x29, #-144]
	adrp	x8, #2818048  // str "at"
	add	x8, x8, #2720
	str	x8, [sp, #192]
	adrp	x8, #3096576
	ldr	x20, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #3076096
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fcvtzs	x2, d0
	adrp	x8, #3076096
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-136]
	adrp	x8, #3096576
	ldr	x0, [x8, #2584]
	adrp	x8, #3072000
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #152
	add	x3, sp, #176
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x22, [x8, #2944]  // sel length
	ldr	x25, [sp, #96]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L134c4c
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #60
	mov	w8, #60
	csel	x2, x0, x8, lo
	adrp	x8, #3076096
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x22, [x23, #656]
	adrp	x3, #2830336  // str "note"
	add	x3, x3, #2176
	mov	x0, x24
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x20, x23
	bl	imp_objc_release
	b	L134c54
L134c4c:
	mov	x20, x23
	ldr	x22, [x23, #656]
L134c54:
	ldr	x27, [sp, #104]
	ldr	x23, [sp, #64]
	mov	x0, x27
	mov	x1, x22
	mov	x2, x24
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x21, #2895872  // str "+"
	add	x21, x21, #576
L134c80:
	ldr	x20, [x20, #656]
	adrp	x3, #2895872  // str "grants"
	add	x3, x3, #32
	ldr	x24, [sp, #120]
	mov	x0, x24
	mov	x1, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x22, [sp, #112]
	mov	x0, x22
	mov	x1, x20
	mov	x2, x24
	mov	x3, x23
	bl	imp_objc_msgSend
	adrp	x8, #3088384
	ldr	x1, [x8, #2160]  // sel saveMap:
	mov	x0, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	ldr	x20, [x8, #2560]
	adrp	x8, #3076096
	ldr	x1, [x8, #3504]  // sel currentUsername
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x0, [sp, #16]
	stp	x23, x21, [sp]
	adrp	x2, #2895872  // str "registry: uid %@ %@ %@ by @%@"
	add	x2, x2, #640
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #8]
	adrp	x8, #3076096
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2891776  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L135074
	adrp	x8, #3072000
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L135074
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L135074
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L135074
	adrp	x8, #3096576
	ldr	x20, [x8, #2952]
	nop
	ldr	x22, [x8, #2792]
	adrp	x8, #3088384
	ldr	x1, [x8, #120]  // sel stringByAppendingFormat:
	str	x26, [sp]
	adrp	x2, #2895872  // str "/grantlog/%@"
	add	x2, x2, #1920
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3076096
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #2895872  // str "PUT"
	add	x2, x2, #992
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3076096
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3072000
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2895872  // str "Bearer "
	add	x0, x0, #1056
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3076096
	ldr	x22, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x3, #2895872  // str "Authorization"
	add	x3, x3, #1088
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #2818048  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #2818048  // str "Content-Type"
	add	x3, x3, #2208
	str	x21, [sp, #64]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	adrp	x9, #2895872  // str "bid"
	add	x9, x9, #1952
	ldr	x22, [x8, #2960]
	adrp	x8, #2895872  // str "src"
	add	x8, x8, #1984
	stur	x9, [x29, #-128]
	stp	x8, x24, [x29, #-120]
	ldr	w8, [sp, #44]
	tbz	w8, #0, L134f04
	mov	w21, #0
	adrp	x25, #2895872  // str "panel"
	add	x25, x25, #2016
	b	L134f28
L134f04:
	adrp	x8, #3096576
	ldr	x0, [x8, #3320]
	adrp	x8, #3076096
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #1
L134f28:
	stur	x25, [x29, #-104]
	adrp	x8, #3096576
	ldr	x0, [x8, #2584]
	adrp	x8, #3072000
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #112
	sub	x3, x29, #128
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x0, x22
	mov	x2, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	ldr	x0, [sp, #64]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L134fb0
	mov	x0, x25
	bl	imp_objc_release
L134fb0:
	adrp	x8, #3096576
	ldr	x0, [x8, #2800]
	adrp	x8, #3072000
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2719744
	ldr	x8, [x8, #768]
	str	x8, [sp, #128]
	adrp	x8, #1228800
	ldr	d0, [x8, #1600]
	str	d0, [sp, #136]
	adr	x8, #30948
	nop
	adrp	x9, #2793472
	add	x9, x9, #2680
	stp	x8, x9, [sp, #144]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #160]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #168]
	adrp	x8, #3072000
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #128
	mov	x0, x20
	ldr	x21, [sp, #64]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x25, [sp, #96]
L135074:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	w22, #1
	ldp	x21, x20, [sp, #80]
L1350c4:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2715648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L135128
	mov	x0, x22
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L135128:
	bl	imp___stack_chk_fail

// @function 13512c CLDRegistry -setFrame:forUID:name: B40@0:8@16@24@32
CLDRegistry_setFrame_forUID_name__13512c:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x4
	mov	x21, x3
	mov	x22, x0
	adrp	x8, #2715648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x0, [x8, #2928]
	adrp	x8, #3072000
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L135318
	adrp	x8, #3072000
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L135318
	adrp	x8, #3084288
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x1, [x8, #2152]  // sel editableEntry:in:name:nick:
	mov	x0, x22
	mov	x2, x21
	mov	x3, x23
	mov	x4, x20
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L13533c
	adrp	x8, #3072000
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2875392  // str "frame"
	add	x3, x3, #2208
	mov	x0, x24
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3092480
	ldr	x26, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #3072000
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fcvtzs	x2, d0
	adrp	x8, #3072000
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x3, #2891776  // str "frameAt"
	add	x3, x3, #352
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x1, [x8, #3504]  // sel currentUsername
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2809856  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x3, #2891776  // str "frameBy"
	add	x3, x3, #384
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	b	L1353a8
L135318:
	adrp	x8, #3092480
	ldr	x0, [x8, #2560]
	adrp	x8, #3067904
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2891776  // str "registry: frame change refused"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	w22, #0
	b	L135414
L13533c:
	adrp	x8, #2875392  // str "frame"
	add	x8, x8, #2208
	adrp	x9, #2891776  // str "frameAt"
	add	x9, x9, #352
	adrp	x10, #2891776  // str "frameBy"
	add	x10, x10, #384
	stp	x8, x9, [sp, #16]
	str	x10, [sp, #32]
	adrp	x8, #3092480
	ldr	x0, [x8, #2592]
	adrp	x8, #3067904
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3084288
	ldr	x1, [x8, #2168]  // sel removeObjectsForKeys:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
L1353a8:
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	mov	x3, x21
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	ldr	x1, [x8, #2160]  // sel saveMap:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3092480
	ldr	x0, [x8, #2560]
	adrp	x8, #2809856  // str "-"
	add	x8, x8, #4000
	cmp	x19, #0
	csel	x8, x8, x19, eq
	adrp	x9, #3067904
	ldr	x1, [x9, #2712]  // sel log:
	stp	x21, x8, [sp]
	adrp	x2, #2891776  // str "registry: uid %@ frame %@"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	w22, #1
L135414:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2715648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L135468
	mov	x0, x22
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L135468:
	bl	imp___stack_chk_fail

// @function 13546c CLDRegistry -createCustomBadgeTitled:desc:forUID:name:nick: @56@0:8@16@24@32@40@48
CLDRegistry_createCustomBadgeTitled_desc_forUID_name_nick__13546c:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x6
	mov	x20, x5
	mov	x22, x4
	mov	x24, x2
	mov	x23, x0
	adrp	x8, #2715648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3092480
	ldr	x25, [x8, #2928]
	adrp	x8, #3072000
	ldr	x26, [x8, #3568]  // sel normalizeUID:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3092480
	ldr	x0, [x8, #2736]
	adrp	x8, #3067904
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbz	x22, L135874
	str	x28, [sp, #48]
	adrp	x8, #3067904
	ldr	x28, [x8, #2944]  // sel length
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L135868
	adrp	x8, #3072000
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L135868
	adrp	x8, #3092480
	ldr	x25, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #3072000
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #1224704
	ldr	d1, [x8, #2344]
	fmul	d0, d0, d1
	fcvtzs	x8, d0
	adrp	x9, #3072000
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #2891776  // str "c%lld"
	add	x2, x2, #736
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3072000
	ldr	x25, [x8, #680]  // sel mutableCopy
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	str	x0, [sp, #40]
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x1, [x8, #2152]  // sel editableEntry:in:name:nick:
	mov	x0, x23
	mov	x2, x22
	mov	x3, x26
	mov	x4, x19
	mov	x5, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x8, #3072000
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2834432  // str "custom"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x21, #3092480
	ldr	x0, [x21, #2584]
	adrp	x8, #3067904
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2715648
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x26, x8, ne
	bl	imp_objc_retain
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x23, [sp, #16]
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2834432  // str "title"
	add	x8, x8, #4000
	str	x8, [sp, #56]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #32
	mov	w8, #32
	csel	x2, x0, x8, lo
	adrp	x8, #3072000
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2834432  // str "desc"
	add	x8, x8, #4032
	stp	x8, x0, [sp, #64]
	adrp	x8, #2809856  // str ""
	add	x8, x8, #2368
	ldr	x25, [sp, #48]
	cmp	x25, #0
	csel	x8, x8, x25, eq
	str	x8, [sp, #80]
	ldr	x0, [x21, #2584]
	adrp	x8, #3067904
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #72
	add	x3, sp, #56
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3072000
	ldr	x28, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x23, [sp, #8]
	mov	x0, x23
	mov	x1, x28
	mov	x2, x27
	mov	x21, x20
	ldr	x20, [sp, #32]
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x27, [sp, #24]
	mov	x0, x27
	mov	x1, x28
	mov	x2, x23
	adrp	x3, #2834432  // str "custom"
	add	x3, x3, #3968
	bl	imp_objc_msgSend
	ldr	x26, [sp, #40]
	mov	x0, x26
	mov	x1, x28
	mov	x28, x25
	mov	x2, x27
	mov	x3, x22
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	ldr	x1, [x8, #2136]  // sel storeLocal:
	ldr	x23, [sp, #16]
	mov	x0, x23
	mov	x2, x26
	mov	x25, x26
	bl	imp_objc_msgSend
	adrp	x8, #3072000
	ldr	x1, [x8, #2808]  // sel setBadge:granted:forUID:name:nick:
	mov	x0, x23
	mov	x26, x20
	mov	x20, x21
	mov	x2, x26
	mov	w3, #1
	mov	x4, x22
	mov	x5, x19
	mov	x6, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x26, xzr, ne
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L135878
L135868:
	mov	x23, #0
	ldr	x28, [sp, #48]
	b	L135878
L135874:
	mov	x23, #0
L135878:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	adrp	x9, #2715648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1358dc
	mov	x0, x23
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	b	imp_objc_autoreleaseReturnValue
L1358dc:
	bl	imp___stack_chk_fail

// @function 1358e0 CLDRegistry -setCustomBadge:title:desc:forUID: B48@0:8@16@24@32@40
CLDRegistry_setCustomBadge_title_desc_forUID__1358e0:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x23, x5
	mov	x21, x4
	mov	x20, x3
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3092480
	ldr	x0, [x8, #2928]
	adrp	x8, #3072000
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w24, #0
	cbz	x19, L135bf4
	cbz	x23, L135bf4
	adrp	x8, #3072000
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L135bf0
	adrp	x8, #3084288
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #680]  // sel mutableCopy
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3084288
	ldr	x1, [x8, #2152]  // sel editableEntry:in:name:nick:
	str	x22, [sp, #8]
	mov	x0, x22
	mov	x2, x23
	str	x24, [sp, #24]
	mov	x3, x24
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3072000
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2834432  // str "custom"
	add	x2, x2, #3968
	str	x0, [sp, #16]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3092480
	ldr	x0, [x8, #2584]
	adrp	x8, #3067904
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3067904
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2715648
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x24, x8, ne
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x22, [sp]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x26
	mov	x26, x1
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3092480
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2715648
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x24, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x25, #3072000
	cbz	x20, L135b4c
	adrp	x8, #3067904
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #32
	mov	w8, #32
	csel	x2, x0, x8, lo
	adrp	x8, #3072000
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x25, #656]
	adrp	x3, #2834432  // str "title"
	add	x3, x3, #4000
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L135b4c:
	ldr	x28, [x25, #656]
	cbz	x21, L135b6c
	adrp	x3, #2834432  // str "desc"
	add	x3, x3, #4032
	mov	x0, x27
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
L135b6c:
	mov	x0, x26
	mov	x1, x28
	mov	x2, x27
	mov	x3, x19
	bl	imp_objc_msgSend
	adrp	x3, #2834432  // str "custom"
	add	x3, x3, #3968
	ldr	x25, [sp, #16]
	mov	x0, x25
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x24, [sp, #24]
	mov	x0, x24
	mov	x1, x28
	mov	x2, x25
	mov	x3, x23
	bl	imp_objc_msgSend
	adrp	x8, #3084288
	ldr	x1, [x8, #2160]  // sel saveMap:
	ldr	x0, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	w24, #1
	b	L135bf4
L135bf0:
	mov	w24, #0
L135bf4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret

// @function 135c38 CLDRegistry -customDefsForUID: @24@0:8@16
CLDRegistry_customDefsForUID__135c38:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x21, x0
	adrp	x8, #2715648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3092480
	ldr	x0, [x8, #2784]
	adrp	x8, #3067904
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3072000
	ldr	x1, [x8, #2456]  // sel badgeDefsForUID:
	mov	x0, x21
	str	x19, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3067904
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L135d74
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x19, #3067904
L135cf8:
	mov	x28, #0
	adrp	x8, #3072000
	ldr	x24, [x8, #2520]  // sel custom
	ldr	x25, [x19, #3936]
L135d08:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L135d20
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L135d20:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x28, lsl #3]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L135d48
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
L135d48:
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L135d08
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L135cf8
L135d74:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2715648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L135dc0
	mov	x0, x20
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L135dc0:
	bl	imp___stack_chk_fail

// @function 135dc4 CLDRegistry -setImage:forCustomBadge:uid:done: v48@0:8@16@24@32@?40
CLDRegistry_setImage_forCustomBadge_uid_done__135dc4:
	sub	sp, sp, #368
	stp	d11, d10, [sp, #240]
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x21, x5
	mov	x22, x4
	mov	x20, x3
	mov	x25, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x27, #2715648
	ldr	x27, [x27, #768]
	str	x27, [sp, #128]
	adrp	x8, #1224704
	ldr	d10, [x8, #1600]
	str	d10, [sp, #136]
	adr	x8, #1592
	nop
	adrp	x9, #2793472
	add	x9, x9, #392
	stp	x8, x9, [sp, #144]
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #160]
	adrp	x8, #3092480
	ldr	x0, [x8, #2928]
	adrp	x8, #3072000
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x25, #8]
	adrp	x8, #3072000
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2887680  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #3416]  // sel serverURL
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x22, L135fa0
	adrp	x8, #3084288
	ldr	x1, [x8, #2000]  // sel isCustomID:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L135fa0
	adrp	x8, #3072000
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	mov	x0, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L135fa0
	adrp	x8, #3067904
	ldr	x28, [x8, #2944]  // sel length
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L13603c
	adrp	x8, #3072000
	ldr	x1, [x8, #528]  // sel hasSuffix:
	adrp	x2, #2891776  // str "/badges.json"
	add	x2, x2, #800
	mov	x0, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L13603c
	cbz	x19, L135f58
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	fcmp	d0, d1
	fcsel	d11, d0, d1, mi
	fmov	d0, #1.00000000
	fcmp	d11, d0
	b.pl	L136058
	mov	x0, x26
	bl	imp_objc_release
L135f58:
	mov	x27, #0
	adr	x26, #1296
	nop
L135f64:
	add	x25, sp, #128
	adrp	x0, #2891776  // str "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x0, sp, #128
	mov	w1, #0
	mov	x2, x28
	blr	x26
L135f90:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	b	L135fd0
L135fa0:
	add	x25, sp, #128
	adrp	x0, #2891776  // str "\u0442\u043e\u043b\u044c\u043a\u043e \u0432\u043b\u0430\u0434\u0435\u043b\u0435\u0446, \u0442\u043e\u043b\u044c\u043a\u043e \u043a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #768
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x0, sp, #128
	mov	w1, #0
	mov	x2, x26
	bl	sub_13646c
	mov	x0, x26
L135fd0:
	bl	imp_objc_release
L135fd4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	ldp	d11, d10, [sp, #240]
	add	sp, sp, #368
	ret
L13603c:
	add	x25, sp, #128
	adrp	x2, #2887680  // str "\u043d\u0443\u0436\u043d\u044b \u00ab\u0421\u0435\u0440\u0432\u0435\u0440 \u0437\u043d\u0430\u0447\u043a\u043e\u0432\u00bb \u0438 \u00ab\u0422\u043e\u043a\u0435\u043d \u0441\u0435\u0440\u0432\u0435\u0440\u0430\u00bb"
	add	x2, x2, #832
	add	x0, sp, #128
	mov	w1, #0
	bl	sub_13646c
	b	L135fd4
L136058:
	mov	v9.16b, v1.16b
	adrp	x8, #3088384
	ldr	x0, [x8, #2936]
	adrp	x8, #3072000
	ldr	x1, [x8, #616]  // sel defaultFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x8, #3067904
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #3088384
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3067904
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x8, #4636455816377925632
	fmov	d0, x8
	mov	v1.16b, v0.16b
	ldr	x2, [sp, #48]
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	adrp	x8, #2711552
	ldr	x8, [x8, #760]
	str	x8, [sp, #168]
	adrp	x8, #1220608
	ldr	d0, [x8, #1776]
	str	d0, [sp, #176]
	adr	x8, #26792
	nop
	adrp	x9, #2781184
	add	x9, x9, #3152
	stp	x8, x9, [sp, #184]
	str	x26, [sp, #200]
	stp	d11, d8, [sp, #208]
	str	d9, [sp, #224]
	adrp	x8, #3067904
	ldr	x8, [x8, #2968]  // sel PNGDataWithActions:
	str	x8, [sp, #24]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #32]
	add	x2, sp, #168
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	str	x26, [sp, #48]
	cbz	x26, L136438
	adrp	x8, #3088384
	ldr	x8, [x8, #2632]
	str	x8, [sp, #40]
	adrp	x8, #3088384
	ldr	x0, [x8, #2872]
	adrp	x8, #3067904
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fcvtzs	x8, d0
	adrp	x9, #3067904
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x20, x8, [sp]
	adrp	x2, #2887680  // str "%@-%lld.png"
	add	x2, x2, #896
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x0, #2887680  // str "badges.json"
	add	x0, x0, #928
	mov	x1, x28
	bl	imp_objc_msgSend
	sub	x2, x26, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3080192
	ldr	x1, [x8, #120]  // sel stringByAppendingFormat:
	ldr	x8, [sp, #40]
	str	x8, [sp]
	adrp	x2, #2887680  // str "img/%@"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3088384
	ldr	x26, [x8, #2952]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #3063808
	ldr	x1, [x8, #3944]  // sel URLWithString:
	str	x28, [sp, #24]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3067904
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #2887680  // str "PUT"
	add	x2, x2, #992
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #3067904
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x26
	ldr	x2, [sp, #48]
	bl	imp_objc_msgSend
	adrp	x8, #3067904
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	str	x1, [sp, #32]
	adrp	x2, #2887680  // str "image/png"
	add	x2, x2, #1024
	adrp	x3, #2809856  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #3063808
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2887680  // str "Bearer "
	add	x0, x0, #1056
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x3, #2887680  // str "Authorization"
	add	x3, x3, #1088
	str	x26, [sp, #16]
	mov	x0, x26
	ldr	x1, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x0, sp, #168
	mov	x1, x25
	bl	imp_objc_initWeak
	adrp	x8, #3088384
	ldr	x0, [x8, #2800]
	adrp	x8, #3063808
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	str	x27, [sp, #56]
	str	d10, [sp, #64]
	adr	x8, #496
	nop
	adrp	x9, #2789376
	add	x9, x9, #488
	stp	x8, x9, [sp, #72]
	add	x0, sp, #128
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #88]
	add	x8, sp, #56
	add	x0, x8, #64
	add	x1, sp, #168
	str	x0, [sp, #32]
	bl	imp_objc_copyWeak
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #104]
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	str	x0, [sp, #24]
	str	x0, [sp, #112]
	adrp	x8, #3067904
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #56
	mov	x28, x26
	mov	x0, x26
	ldr	x27, [sp, #16]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	add	x0, sp, #168
	bl	imp_objc_destroyWeak
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldp	x28, x27, [sp, #40]
	b	L135f90
L136438:
	ldr	x26, [sp, #144]
	ldr	x27, [sp, #48]
	b	L135f64
	mov	x19, x0
	b	L136458
	mov	x19, x0
	ldr	x0, [sp, #32]
	bl	imp_objc_destroyWeak
L136458:
	add	x0, sp, #168
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 136ae8 CLDRegistry -removeUID: v24@0:8@16
CLDRegistry_removeUID__136ae8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3088384
	ldr	x0, [x8, #2928]
	adrp	x8, #3067904
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L136b98
	adrp	x8, #3076096
	ldr	x1, [x8, #584]  // sel isOwnerCurrent
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L136b98
	adrp	x8, #3080192
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3067904
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3080192
	ldr	x1, [x8, #2160]  // sel saveMap:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L136b98:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 136bac CLDRegistry -exportJSON @16@0:8
CLDRegistry_exportJSON_136bac:
	sub	sp, sp, #208
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x20, x0
	adrp	x8, #2711552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3080192
	ldr	x1, [x8, #2120]  // sel mergedMap
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3067904
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3080192
	ldr	x1, [x8, #2048]  // sel ownerUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L136de8
	adrp	x8, #3067904
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L136c60
	adrp	x8, #3067904
	ldr	x23, [x8, #656]  // sel setObject:forKeyedSubscript:
	b	L136dd0
L136c60:
	adrp	x8, #2813952  // str "badges"
	add	x8, x8, #3648
	adrp	x22, #2822144  // str "owner"
	add	x22, x22, #1024
	stp	x22, x8, [sp, #64]
	adrp	x8, #3088384
	ldr	x0, [x8, #2592]
	adrp	x8, #3063808
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048  // str "name"
	add	x8, x8, #1792
	adrp	x9, #2887680  // str "grants"
	add	x9, x9, #32
	stp	x8, x9, [sp, #80]
	adrp	x8, #2883584  // str "nebeesny"
	add	x8, x8, #1568
	str	x22, [sp, #48]
	adrp	x9, #2887680  // str "by"
	add	x9, x9, #64
	adrp	x10, #2863104  // str "byName"
	add	x10, x10, #384
	stp	x0, x8, [sp, #96]
	stp	x9, x10, [sp]
	adrp	x9, #2809856  // str "at"
	add	x9, x9, #2720
	stp	x20, x8, [sp, #24]
	str	x9, [sp, #16]
	adrp	x8, #3088384
	ldr	x0, [x8, #2576]
	adrp	x8, #3063808
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #40]
	adrp	x26, #3088384
	ldr	x0, [x26, #2584]
	adrp	x8, #3063808
	ldr	x23, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	mov	x3, sp
	mov	x1, x23
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #56]
	ldr	x0, [x26, #2584]
	add	x2, sp, #56
	add	x3, sp, #48
	mov	x1, x23
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #112]
	ldr	x0, [x26, #2584]
	add	x2, sp, #96
	add	x3, sp, #72
	mov	x1, x23
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3067904
	ldr	x23, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L136dd0:
	adrp	x3, #2887680  // str "_owner"
	add	x3, x3, #1248
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
L136de8:
	adrp	x8, #3088384
	ldr	x0, [x8, #2960]
	adrp	x8, #3067904
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x19
	mov	w3, #3
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L136e40
	adrp	x8, #3088384
	ldr	x0, [x8, #2632]
	bl	imp_objc_alloc
	adrp	x8, #3067904
	ldr	x1, [x8, #408]  // sel initWithData:encoding:
	mov	x2, x21
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x22, x0
	b	L136e48
L136e40:
	adrp	x22, #2887680  // str "{}"
	add	x22, x22, #1280
L136e48:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2711552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L136e98
	mov	x0, x22
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	add	sp, sp, #208
	b	imp_objc_autoreleaseReturnValue
L136e98:
	bl	imp___stack_chk_fail

// @function 136e9c CLDRegistry -serverURL @16@0:8
CLDRegistry_serverURL_136e9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldr	x0, [x0, #8]
	adrp	x8, #3063808
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2883584  // str "badges.serverURL"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, #3088384
	ldr	x0, [x22, #2632]
	adrp	x8, #3063808
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3063808
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L136f2c
	adrp	x8, #3067904
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #2887680  // str ".workers.dev"
	add	x2, x2, #1312
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L136f2c
	adrp	x20, #2818048  // str "https://skytok.site/badges.json"
	add	x20, x20, #3136
	b	L136f78
L136f2c:
	ldr	x0, [x22, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x20, #2818048  // str "https://skytok.site/badges.json"
	add	x20, x20, #3136
	cbz	w0, L136f6c
	adrp	x8, #3063808
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x20, x20, x19, eq
L136f6c:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
L136f78:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 136f94 CLDRegistry -setServerURL: v24@0:8@16
CLDRegistry_setServerURL__136f94:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3088384
	ldr	x21, [x8, #2736]
	adrp	x8, #3063808
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L137048
	adrp	x8, #3063808
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2818048  // str "https://"
	add	x2, x2, #1760
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1370ac
L137048:
	adrp	x8, #3084288
	ldr	x0, [x8, #2568]
	adrp	x8, #3059712
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x2, xzr, x20, eq
	adrp	x8, #3059712
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2879488  // str "badges.serverURL"
	add	x3, x3, #1600
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3063808
	ldr	x1, [x8, #3144]  // sel refreshShared
	mov	x0, x19
	bl	imp_objc_msgSend
L1370ac:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1370c4 CLDRegistry -refreshShared v16@0:8
CLDRegistry_refreshShared_1370c4:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	adrp	x0, #2707456
	ldr	x0, [x0, #808]
	adrp	x1, #2785280
	add	x1, x1, #536
	bl	imp_dispatch_async
	adrp	x8, #3063808
	ldr	x1, [x8, #3416]  // sel serverURL
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L137210
	adrp	x8, #3084288
	ldr	x0, [x8, #2792]
	adrp	x8, #3059712
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L137210
	mov	x21, x0
	adrp	x8, #3084288
	ldr	x0, [x8, #3408]
	adrp	x8, #3067904
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #15.00000000
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3084288
	ldr	x0, [x8, #2800]
	adrp	x8, #3059712
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2707456
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1216512
	ldr	d0, [x8, #1600]
	adr	x8, #140
	nop
	adrp	x9, #2707456
	add	x9, x9, #3280
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #3063808
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #8
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L137210:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 137748 CLDRegistry -noteViewedUser: v24@0:8@16
CLDRegistry_noteViewedUser__137748:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #2192]  // sel learnUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3076096
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1378d0
	adrp	x8, #3063808
	ldr	x1, [x8, #688]  // sel currentUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L1378d0
	adrp	x8, #3084288
	ldr	x0, [x8, #2912]
	adrp	x8, #3076096
	ldr	x1, [x8, #2112]  // sel dictionaryWithObject:forKey:
	adrp	x3, #2805760  // str "uid"
	add	x3, x3, #2048
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #2008]  // sel usernameFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x25, #3063808
	cbz	x0, L137854
	ldr	x1, [x25, #656]
	adrp	x3, #2813952  // str "name"
	add	x3, x3, #1792
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
L137854:
	adrp	x1, #2834432  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3084288
	ldr	x0, [x8, #2632]
	adrp	x8, #3059712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, L1378b4
	ldr	x1, [x25, #656]
	adrp	x3, #2850816  // str "nick"
	add	x3, x3, #1984
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
L1378b4:
	ldr	x0, [x20, #80]
	str	x22, [x20, #80]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1378d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1378f4 CLDRegistry -mayBeStyledUID: B24@0:8@16
CLDRegistry_mayBeStyledUID__1378f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_sync_enter
	ldr	x0, [x21, #48]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_sync_exit
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, L137974
	adrp	x8, #3059712
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13796c
	mov	x0, x19
	bl	sub_21905c
	tbz	w0, #0, L13797c
L13796c:
	mov	w21, #1
	b	L137988
L137974:
	mov	w21, #0
	b	L137988
L13797c:
	mov	x0, x19
	bl	sub_22bd28
	mov	x21, x0
L137988:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1379ac CLDRegistry -snapshotNames v16@0:8
CLDRegistry_snapshotNames_1379ac:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x0
	adrp	x8, #2707456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3084288
	ldr	x0, [x8, #3096]
	adrp	x8, #3063808
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	str	x20, [sp, #8]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3059712
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L137ad4
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x20, [x8]
	adrp	x24, #2809856  // str "@"
	add	x24, x24, #2912
L137a50:
	mov	x28, #0
	adrp	x8, #3063808
	ldr	x25, [x8, #520]  // sel hasPrefix:
	adrp	x8, #3059712
	ldr	x26, [x8, #3936]  // sel addObject:
L137a64:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L137a7c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L137a7c:
	ldr	x8, [sp, #24]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x27
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L137aa8
	mov	x0, x19
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
L137aa8:
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L137a64
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L137a50
L137ad4:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x23, [x8, #416]  // sel currentUserModel
	ldr	x20, [sp, #8]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x1, #2834432  // str "nickname"
	add	x1, x1, #3136
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3084288
	ldr	x0, [x8, #2632]
	adrp	x8, #3059712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L137b98
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #2834432  // str "nickname"
	add	x1, x1, #3136
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L137bac
L137b98:
	mov	x0, #0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L137bac:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L137bd4
	adrp	x8, #3059712
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L137bd4:
	adrp	x21, #3129344
	add	x21, x21, #448
	mov	x0, x21
	bl	imp_os_unfair_lock_lock
	adrp	x8, #3129344
	ldr	x0, [x8, #456]
	str	x19, [x8, #456]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_os_unfair_lock_unlock
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2707456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L137c3c
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L137c3c:
	bl	imp___stack_chk_fail

// @function 137cf0 CLDRegistry -nameIsAmbiguous: B24@0:8@16
CLDRegistry_nameIsAmbiguous__137cf0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L137dac
	adrp	x22, #3129344
	ldr	x0, [x22, #480]
	cbnz	x0, L137d94
	adrp	x8, #3084288
	ldr	x21, [x8, #3216]
	ldr	x0, [x20, #8]
	adrp	x8, #3076096
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2879488  // str "badges.ambiguousNames"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2707456
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #3063808
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #480]
	str	x0, [x22, #480]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #480]
L137d94:
	adrp	x8, #3059712
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L137db0
L137dac:
	mov	w20, #0
L137db0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 137dcc CLDRegistry -noteNickname:ofUser: v32@0:8@16@24
CLDRegistry_noteNickname_ofUser__137dcc:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x2
	mov	x22, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3076096
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x20, L138150
	cbz	x21, L138150
	adrp	x8, #3076096
	ldr	x1, [x8, #2200]  // sel nameIsAmbiguous:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L138150
	ldr	x0, [x22, #40]
	adrp	x8, #3063808
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x28, #3059712
	cbnz	x0, L137fd8
	adrp	x8, #3072000
	ldr	x24, [x8, #416]  // sel currentUserModel
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #2834432  // str "nickname"
	add	x1, x1, #3136
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3084288
	ldr	x0, [x8, #2632]
	adrp	x8, #3059712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L137f34
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x1, #2834432  // str "nickname"
	add	x1, x1, #3136
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L137f48
L137f34:
	mov	x0, #0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L137f48:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x25, [x28, #3512]
	mov	x0, x24
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L137fb0
	adrp	x8, #3063808
	ldr	x23, [x8, #688]  // sel currentUID
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	tbz	w25, #0, L137fb8
L137fb0:
	mov	x23, #0
	b	L137fd0
L137fb8:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L137fd0:
	mov	x0, x24
	bl	imp_objc_release
L137fd8:
	cbz	x23, L138148
	ldr	x1, [x28, #3512]
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L138148
	ldr	x0, [x22, #8]
	adrp	x8, #3076096
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2879488  // str "badges.ambiguousNames"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2703360
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	adrp	x8, #3059712
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3055616
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x26, #3055616
	ldr	x1, [x26, #3520]  // sel count
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	x0, #401
	b.lo	L13809c
	adrp	x8, #3059712
	ldr	x25, [x8, #1032]  // sel removeObjectAtIndex:
	ldr	x26, [x26, #3520]
L138078:
	mov	x0, x24
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #400
	b.hi	L138078
L13809c:
	ldr	x0, [x22, #8]
	adrp	x8, #3055616
	ldr	x25, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2875392  // str "badges.ambiguousNames"
	add	x3, x3, #1984
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #3080192
	ldr	x0, [x8, #3216]
	adrp	x8, #3059712
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3125248
	ldr	x8, [x9, #480]
	str	x0, [x9, #480]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #40]
	adrp	x8, #3059712
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x22, #8]
	ldr	x2, [x22, #40]
	adrp	x3, #2875392  // str "badges.displayNames"
	add	x3, x3, #1952
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3080192
	ldr	x0, [x8, #2560]
	adrp	x8, #3055616
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x21, [sp]
	adrp	x2, #2879488  // str "registry: display name shared by %@ and %@, matched by @handle only now"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	bl	sub_138184
	mov	x0, x24
	bl	imp_objc_release
L138148:
	mov	x0, x23
	bl	imp_objc_release
L138150:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 1381d0 CLDRegistry -addNamesFrom: B24@0:8@16
CLDRegistry_addNamesFrom__1381d0:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x20, x0
	adrp	x8, #2703360
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #3055616
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x0, [sp, #80]
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	cbz	x0, L138628
	str	wzr, [sp, #12]
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	stp	x20, x8, [sp, #56]
	adrp	x21, #2846720  // str "nick"
	add	x21, x21, #1984
	adrp	x24, #3080192
L13825c:
	mov	x27, #0
	adrp	x8, #3059712
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #3055616
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #88]
	adrp	x8, #3055616
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	nop
	ldr	x9, [x8, #3512]
	adrp	x8, #3072000
	ldr	x10, [x8, #2200]  // sel nameIsAmbiguous:
	adrp	x8, #3059712
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	stp	x8, x10, [sp, #24]
	adrp	x8, #3055616
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #40]
	adrp	x8, #3055616
	ldr	x8, [x8, #3912]  // sel stringByAppendingString:
	str	x8, [sp, #16]
L1382b0:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L1382cc
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L1382cc:
	ldr	x8, [sp, #104]
	ldr	x23, [x8, x27, lsl #3]
	ldr	x0, [sp, #80]
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3080192
	ldr	x0, [x8, #2584]
	ldr	x19, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #2703360
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x24, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L1383ac
	mov	x0, x25
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L1383c0
L1383ac:
	mov	x0, #0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L1383c0:
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L138448
	ldr	x22, [sp, #56]
	ldr	x0, [x22, #40]
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #48]
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L138408
	mov	x0, x20
	bl	imp_objc_release
	b	L138448
L138408:
	mov	x0, x22
	ldr	x1, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w22, #0, L138448
	ldr	x8, [sp, #56]
	ldr	x0, [x8, #40]
	ldr	x1, [sp, #24]
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	w8, #1
	str	w8, [sp, #12]
L138448:
	mov	x0, x25
	mov	x1, x26
	adrp	x19, #2809856  // str "name"
	add	x19, x19, #1792
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x24, #2632]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L138588
	mov	x0, x25
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	cbz	x0, L138580
	mov	x0, x25
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L138594
	adrp	x0, #2805760  // str "@"
	add	x0, x0, #2912
	ldr	x1, [sp, #16]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, L138598
	ldr	x8, [sp, #56]
	ldr	x0, [x8, #40]
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #48]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w19, #0, L138598
	ldr	x8, [sp, #56]
	ldr	x0, [x8, #40]
	ldr	x1, [sp, #24]
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	w8, #1
	str	w8, [sp, #12]
	b	L138598
L138580:
	mov	x0, x20
	bl	imp_objc_release
L138588:
	mov	x0, x22
	bl	imp_objc_release
	mov	x24, #0
L138594:
	mov	x22, #0
L138598:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x27, x27, #1
	ldr	x8, [sp, #72]
	cmp	x27, x8
	adrp	x21, #2846720  // str "nick"
	add	x21, x21, #1984
	adrp	x24, #3080192
	b.lo	L1382b0
	add	x2, sp, #96
	add	x3, sp, #160
	ldr	x0, [sp, #80]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	cbnz	x0, L13825c
	ldr	w8, [sp, #12]
	tbz	w8, #0, L138628
	ldr	x8, [sp, #56]
	ldr	x0, [x8, #8]
	ldr	x2, [x8, #40]
	adrp	x8, #3055616
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2875392  // str "badges.displayNames"
	add	x3, x3, #1952
	bl	imp_objc_msgSend
	bl	sub_138184
	mov	w20, #1
	b	L13862c
L138628:
	mov	w20, #0
L13862c:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2703360
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L138670
	mov	x0, x20
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L138670:
	bl	imp___stack_chk_fail

// @function 138674 CLDRegistry -indexNamesFrom: v24@0:8@16
CLDRegistry_indexNamesFrom__138674:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_sync_enter
	adrp	x8, #3080192
	ldr	x22, [x8, #3216]
	adrp	x8, #3059712
	ldr	x1, [x8, #3728]  // sel allKeys
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #48]
	str	x0, [x20, #48]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_sync_exit
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x1, [x8, #2208]  // sel addNamesFrom:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	bl	sub_138184
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 138750 CLDRegistry -indexHandlesFrom: v24@0:8@16
CLDRegistry_indexHandlesFrom__138750:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3080192
	ldr	x0, [x8, #2968]
	adrp	x8, #3059712
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	tbz	w0, #0, L1387a0
	adrp	x8, #3072000
	ldr	x1, [x8, #2208]  // sel addNamesFrom:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L1387f4
L1387a0:
	adrp	x8, #2703360
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1212416
	ldr	d0, [x8, #1600]
	adr	x8, #88
	nop
	str	d0, [sp, #8]
	adrp	x9, #2703360
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #2703360
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L1387f4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 138820 CLDRegistry -learnUser: v24@0:8@16
CLDRegistry_learnUser__138820:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L138d2c
	adrp	x8, #3080192
	ldr	x0, [x8, #2968]
	adrp	x8, #3059712
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L138d2c
	adrp	x8, #3072000
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x21
	bl	sub_da41c
	adrp	x1, #2830336  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x27, #3080192
	ldr	x0, [x27, #2632]
	adrp	x8, #3055616
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3055616
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L13891c
	adrp	x1, #2830336  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	b	L138930
L13891c:
	mov	x0, #0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
L138930:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x1, #2875392  // str "uniqueID"
	add	x1, x1, #4032
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L138964
	mov	x0, x26
	bl	imp_objc_retain
	b	L13897c
L138964:
	adrp	x1, #2875392  // str "uniqueId"
	add	x1, x1, #4000
	mov	x0, x19
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L13897c:
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x27, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L1389e8
	adrp	x8, #3055616
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2805760  // str "@"
	add	x0, x0, #2912
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L1389fc
L1389e8:
	mov	x0, #0
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L1389fc:
	adrp	x26, #3059712
	adrp	x28, #3055616
	cbz	x21, L138b84
	cbz	x24, L138b84
	ldr	x0, [x20, #40]
	ldr	x1, [x26, #456]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [x28, #3512]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L138a44
	mov	x0, x25
	bl	imp_objc_release
	b	L138b84
L138a44:
	adrp	x8, #3059712
	ldr	x1, [x8, #3288]  // sel badgesForUID:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L138a88
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L138aac
L138a88:
	mov	x0, x21
	bl	sub_22bd28
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x26, #3059712
	cbz	w27, L138b84
L138aac:
	ldr	x25, [x20, #40]
	adrp	x8, #3072000
	ldr	x1, [x8, #2224]  // sel allKeysForObject:
	mov	x0, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3080192
	ldr	x0, [x8, #3032]
	adrp	x8, #3059712
	ldr	x1, [x8, #1056]  // sel predicateWithFormat:
	adrp	x2, #2879488  // str "SELF BEGINSWITH '@'"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #1064]  // sel filteredArrayUsingPredicate:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #2168]  // sel removeObjectsForKeys:
	mov	x0, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	adrp	x28, #3055616
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	adrp	x26, #3059712
	bl	imp_objc_release
	ldr	x0, [x20, #40]
	adrp	x8, #3059712
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x21
	mov	x3, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, #8]
	ldr	x2, [x20, #40]
	adrp	x8, #3055616
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2875392  // str "badges.displayNames"
	add	x3, x3, #1952
	bl	imp_objc_msgSend
	bl	sub_138184
L138b84:
	cbz	x21, L138d0c
	cbz	x22, L138d0c
	ldr	x0, [x20, #40]
	ldr	x1, [x26, #456]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [x28, #3512]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L138bc4
	mov	x0, x25
	bl	imp_objc_release
	b	L138d0c
L138bc4:
	adrp	x8, #3072000
	ldr	x1, [x8, #2200]  // sel nameIsAmbiguous:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L138d0c
	adrp	x8, #3059712
	ldr	x1, [x8, #3288]  // sel badgesForUID:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L138c24
	mov	x0, x25
	bl	imp_objc_release
	b	L138c3c
L138c24:
	mov	x0, x21
	bl	sub_22bd28
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbz	w26, #0, L138d0c
L138c3c:
	ldr	x25, [x20, #40]
	adrp	x8, #3072000
	ldr	x1, [x8, #2224]  // sel allKeysForObject:
	mov	x0, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3080192
	ldr	x0, [x8, #3032]
	adrp	x8, #3059712
	ldr	x1, [x8, #1056]  // sel predicateWithFormat:
	adrp	x2, #2879488  // str "NOT (SELF BEGINSWITH '@')"
	add	x2, x2, #1504
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #1064]  // sel filteredArrayUsingPredicate:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3072000
	ldr	x1, [x8, #2168]  // sel removeObjectsForKeys:
	mov	x0, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x20, #40]
	adrp	x8, #3059712
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	ldr	x0, [x20, #8]
	ldr	x2, [x20, #40]
	adrp	x8, #3055616
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2875392  // str "badges.displayNames"
	add	x3, x3, #1952
	bl	imp_objc_msgSend
	bl	sub_138184
L138d0c:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L138d2c:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 138d4c CLDRegistry -uidForDisplayName: @24@0:8@16
CLDRegistry_uidForDisplayName__138d4c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L138d94
	adrp	x8, #3072000
	ldr	x1, [x8, #2200]  // sel nameIsAmbiguous:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L138d9c
L138d94:
	mov	x22, #0
	b	L138f7c
L138d9c:
	ldr	x0, [x20, #40]
	adrp	x8, #3059712
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, L138f7c
	adrp	x8, #3059712
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2805760  // str "@"
	add	x2, x2, #2912
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L138e6c
	adrp	x8, #3055616
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #24
	b.hi	L138e6c
	adrp	x8, #3059712
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #2859008  // str " "
	add	x2, x2, #1280
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.ne	L138e6c
	ldr	x22, [x20, #40]
	adrp	x8, #3055616
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2805760  // str "@"
	add	x0, x0, #2912
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x22, L138f7c
L138e6c:
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #3125248
	ldr	d1, [x8, #504]
	fsub	d1, d0, d1
	fmov	d2, #10.00000000
	fcmp	d1, d2
	adrp	x24, #3125248
	adrp	x23, #3125248
	b.le	L138f50
	str	d0, [x8, #504]
	adrp	x8, #3067904
	ldr	x1, [x8, #416]  // sel currentUserModel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x1, #2830336  // str "nickname"
	add	x1, x1, #3136
	bl	sub_12f144
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3080192
	ldr	x0, [x8, #2632]
	adrp	x8, #3055616
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	sub_137c40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #488]
	str	x0, [x24, #488]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #496]
	str	x0, [x23, #496]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L138f50:
	ldr	x0, [x24, #488]
	cbz	x0, L138f74
	adrp	x8, #3055616
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [x23, #496]
	cmp	w0, #0
	csel	x0, x8, xzr, ne
L138f74:
	bl	imp_objc_retain
	mov	x22, x0
L138f7c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 138f9c CLDRegistry -hasPublishToken B16@0:8
CLDRegistry_hasPublishToken_138f9c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #8]
	adrp	x8, #3059712
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2875392  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 138ff8 CLDRegistry -setPublishToken: v24@0:8@16
CLDRegistry_setPublishToken__138ff8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3076096
	ldr	x21, [x8, #2736]
	adrp	x8, #3051520
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3051520
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x0, [x19, #8]
	cbz	x8, L1390b4
	adrp	x8, #3051520
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2871296  // str "badges.ghToken"
	add	x3, x3, #1792
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L1390c8
L1390b4:
	adrp	x8, #3055616
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2871296  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
L1390c8:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1390f8
	adrp	x0, #2875392  // str "\u0442\u043e\u043a\u0435\u043d \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w23, #1
	b	L139100
L1390f8:
	mov	w23, #0
	mov	x22, #0
L139100:
	add	x0, x19, #24
	mov	x1, x22
	bl	imp_objc_storeStrong
	cbz	w23, L139118
	mov	x0, x22
	bl	imp_objc_release
L139118:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L139138
	adrp	x8, #3055616
	ldr	x1, [x8, #3592]  // sel publishNow
	mov	x0, x19
	bl	imp_objc_msgSend
L139138:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 139150 CLDRegistry -publishStatus @16@0:8
CLDRegistry_publishStatus_139150:
	ldr	x0, [x0, #24]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 139158 CLDRegistry -schedulePublish v16@0:8
CLDRegistry_schedulePublish_139158:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #3424]  // sel hasPublishToken
	bl	imp_objc_msgSend
	cbz	w0, L1391dc
	ldrb	w8, [x19, #32]
	cbnz	w8, L1391dc
	mov	w8, #1
	strb	w8, [x19, #32]
	mov	x0, #0
	mov	w1, #37888
	movk	w1, #30517, lsl #16
	bl	imp_dispatch_time
	adrp	x8, #2699264
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1208320
	ldr	d0, [x8, #1600]
	adr	x8, #60
	nop
	str	d0, [sp, #16]
	adrp	x9, #2699264
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x1, #2699264
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	bl	imp_dispatch_after
L1391dc:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 139204 CLDRegistry -publishNow v16@0:8
CLDRegistry_publishNow_139204:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x22, x0
	ldr	x0, [x0, #8]
	adrp	x8, #3055616
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2871296  // str "badges.ghToken"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #3416]  // sel serverURL
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3051520
	ldr	x23, [x8, #2944]  // sel length
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1394e0
	adrp	x8, #3076096
	ldr	x0, [x8, #2792]
	adrp	x8, #3051520
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L139518
	cbz	x21, L1394f4
	adrp	x0, #2875392  // str "\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0435\u0442\u0441\u044f\u2026"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #24]
	str	x0, [x22, #24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x27, [x22, #64]
	adrp	x8, #3067904
	ldr	x1, [x8, #2120]  // sel mergedMap
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3076096
	ldr	x0, [x8, #2952]
	adrp	x8, #3059712
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #20.00000000
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #2875392  // str "PUT"
	add	x2, x2, #992
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldr	x1, [x8, #3600]  // sel exportJSON
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #2440]  // sel dataUsingEncoding:
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2875392  // str "Bearer "
	add	x0, x0, #1056
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3055616
	ldr	x26, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x3, #2875392  // str "Authorization"
	add	x3, x3, #1088
	mov	x0, x23
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x2, #2797568  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #2797568  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x0, sp, #56
	mov	x1, x22
	bl	imp_objc_initWeak
	adrp	x8, #3076096
	ldr	x0, [x8, #2800]
	adrp	x8, #3051520
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2699264
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1208320
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #316
	nop
	adrp	x9, #2777088
	add	x9, x9, #624
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, sp, #56
	mov	x0, x22
	bl	imp_objc_copyWeak
	str	x27, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #32]
	adrp	x8, #3055616
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	mov	x3, sp
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3051520
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	b	L139514
L1394e0:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, #0
	cbz	x0, L139518
L1394f4:
	adrp	x0, #2875392  // str "\u0443\u043a\u0430\u0436\u0438 \u00ab\u0421\u0435\u0440\u0432\u0435\u0440 \u0437\u043d\u0430\u0447\u043a\u043e\u0432\u00bb"
	add	x0, x0, #1568
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #24]
	str	x0, [x22, #24]
	mov	x0, x8
L139514:
	bl	imp_objc_release
L139518:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
	mov	x19, x0
	b	L139564
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
L139564:
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 13996c CLDRegistry -isBadgeHidden: B24@0:8@16
CLDRegistry_isBadgeHidden__13996c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x20, #8]
	adrp	x8, #3067904
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2871296  // str "badges.hidden"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x19, L1399d0
	adrp	x8, #3051520
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L1399d4
L1399d0:
	mov	w21, #0
L1399d4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1399f8 CLDRegistry -setBadge:hidden: v28@0:8@16B24
CLDRegistry_setBadge_hidden__1399f8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L139ae4
	ldr	x0, [x20, #8]
	adrp	x8, #3067904
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2871296  // str "badges.hidden"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2699264
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	adrp	x8, #3055616
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3055616
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w21, L139a9c
	adrp	x8, #3051520
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
L139a9c:
	adrp	x8, #3076096
	ldr	x0, [x8, #2568]
	adrp	x8, #3051520
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3051520
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2871296  // str "badges.hidden"
	add	x3, x3, #1824
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L139ae4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 139af8 CLDRegistry -pickedGradient @16@0:8
CLDRegistry_pickedGradient_139af8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #8]
	adrp	x8, #3051520
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2871296  // str "badges.gradPick"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3076096
	ldr	x0, [x8, #2632]
	adrp	x8, #3051520
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3051520
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L139b70
	adrp	x8, #3051520
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x19, eq
	b	L139b74
L139b70:
	mov	x0, #0
L139b74:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 139b94 CLDRegistry -setPickedGradient: v24@0:8@16
CLDRegistry_setPickedGradient__139b94:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x20, [x0, #8]
	adrp	x8, #3076096
	ldr	x21, [x8, #2576]
	nop
	ldr	x22, [x8, #2872]
	adrp	x8, #3055616
	ldr	x23, [x8, #336]  // sel date
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3051520
	ldr	x23, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2871296  // str "badges.gradPickAt"
	add	x3, x3, #1888
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3076096
	ldr	x0, [x8, #2568]
	adrp	x8, #3051520
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2793472  // str ""
	add	x8, x8, #2368
	cmp	x19, #0
	csel	x2, x8, x19, eq
	adrp	x3, #2871296  // str "badges.gradPick"
	add	x3, x3, #1856
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 139ca0 CLDRegistry -nickGradientOn B16@0:8
CLDRegistry_nickGradientOn_139ca0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	ldr	x0, [x0, #8]
	adrp	x8, #3051520
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2871296  // str "badges.gradOn"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L139cf8
	ldr	x0, [x20, #8]
	adrp	x8, #3051520
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2871296  // str "badges.gradOn"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L139cfc
L139cf8:
	mov	w20, #1
L139cfc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 139d14 CLDRegistry -mayGradientUID: B24@0:8@16
CLDRegistry_mayGradientUID__139d14:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x0
	adrp	x8, #2699264
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3076096
	ldr	x0, [x8, #2928]
	adrp	x8, #3055616
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L139d8c
	adrp	x8, #3067904
	ldr	x1, [x8, #2056]  // sel isOwnerUID:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L139d94
	mov	w20, #1
	b	L139fd0
L139d8c:
	mov	w20, #0
	b	L139fd0
L139d94:
	adrp	x8, #3055616
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x20
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3055616
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2801664  // str "badges"
	add	x2, x2, #3648
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x2, #2875392  // str "perms"
	add	x2, x2, #1792
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x21, #3076096
	ldr	x0, [x21, #2592]
	adrp	x8, #3051520
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3051520
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L139e4c
	adrp	x8, #3051520
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #2801664  // str "nickgrad"
	add	x2, x2, #3680
	mov	x0, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L139e88
L139e4c:
	ldr	x0, [x21, #2592]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L139e90
	adrp	x8, #3051520
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #2801664  // str "nickgrad"
	add	x2, x2, #3680
	mov	x0, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L139e90
L139e88:
	mov	w20, #1
	b	L139fb8
L139e90:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3067904
	ldr	x1, [x8, #2096]  // sel validIDsIn:uid:
	mov	x0, x20
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3051520
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L139f94
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
	adrp	x8, #3051520
	adrp	x9, #3067904
	adrp	x26, #2809856  // str "owner"
	add	x26, x26, #1024
	stp	x27, x22, [sp, #16]
	stp	x21, x28, [sp]
L139f00:
	mov	x22, #0
	ldr	x27, [x8, #3512]
	ldr	x28, [x9, #2000]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L139f14:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L139f2c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L139f2c:
	ldr	x8, [sp, #40]
	ldr	x25, [x8, x22, lsl #3]
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L139fa4
	mov	x0, x20
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L139fa4
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	L139f14
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x24
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldp	x27, x22, [sp, #16]
	ldr	x28, [sp, #8]
	adrp	x8, #3051520
	adrp	x9, #3067904
	cbnz	x0, L139f00
L139f94:
	mov	x0, x24
	bl	imp_objc_release
	mov	w20, #0
	b	L139fb8
L139fa4:
	mov	x0, x24
	bl	imp_objc_release
	mov	w20, #1
	ldp	x27, x22, [sp, #16]
	ldr	x28, [sp, #8]
L139fb8:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L139fd0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2699264
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L13a014
	mov	x0, x20
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L13a014:
	bl	imp___stack_chk_fail

// @function 13a018 CLDRegistry -myOwnGradient @16@0:8
CLDRegistry_myOwnGradient_13a018:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3072000
	ldr	x0, [x8, #2568]
	adrp	x8, #3047424
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2871296  // str "nick.ownGrad"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3072000
	ldr	x0, [x8, #2584]
	adrp	x8, #3047424
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 13a0bc CLDRegistry -setMyOwnGradient: v24@0:8@16
CLDRegistry_setMyOwnGradient__13a0bc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	adrp	x8, #3072000
	ldr	x20, [x8, #2568]
	adrp	x8, #3047424
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2871296  // str "nick.ownGrad"
	add	x3, x3, #1824
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 13a138 CLDRegistry -setNickGradientOn: v20@0:8B16
CLDRegistry_setNickGradientOn__13a138:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	adrp	x8, #3072000
	ldr	x0, [x8, #2568]
	adrp	x8, #3047424
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2867200  // str "badges.gradOn"
	add	x3, x3, #1920
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 13a190 CLDRegistry -styleForUser: @24@0:8@16
CLDRegistry_styleForUser__13a190:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #2008]  // sel usernameFromUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3063808
	ldr	x1, [x8, #2232]  // sel styleForUID:handle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L13a268
L13a228:
	adrp	x8, #3063808
	ldr	x1, [x8, #2192]  // sel learnUser:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
L13a23c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue
L13a268:
	cbz	x21, L13a23c
	adrp	x8, #3055616
	ldr	x24, [x8, #3952]  // sel frameIDForUID:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2834432  // str "none"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	cbz	w0, L13a2b4
	mov	x0, x23
	bl	imp_objc_release
	b	L13a23c
L13a2b4:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x25, L13a228
	b	L13a23c

// @function 13a2f8 CLDRegistry -styleForUID: @24@0:8@16
CLDRegistry_styleForUID__13a2f8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #3072000
	ldr	x0, [x8, #2928]
	adrp	x8, #3051520
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L13a384
	adrp	x8, #3051520
	ldr	x1, [x8, #688]  // sel currentUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L13a38c
	adrp	x8, #3051520
	ldr	x1, [x8, #3504]  // sel currentUsername
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L13a390
L13a384:
	mov	x22, #0
	b	L13a398
L13a38c:
	mov	x22, #0
L13a390:
	mov	x0, x21
	bl	imp_objc_release
L13a398:
	adrp	x8, #3063808
	ldr	x1, [x8, #2232]  // sel styleForUID:handle:
	mov	x0, x20
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 13a3e0 CLDRegistry -styleForUID:handle: @32@0:8@16@24
CLDRegistry_styleForUID_handle__13a3e0:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1904
	mov	x19, x3
	mov	x21, x0
	adrp	x8, #2695168
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3072000
	ldr	x0, [x8, #2928]
	adrp	x8, #3051520
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	str	x21, [sp, #272]
	mov	x0, x21
	mov	x2, x24
	str	x19, [sp, #64]
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x0, x24
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x0, x24
	bl	sub_22beb8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x0, x24
	bl	sub_22be28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x19, [sp, #240]
	cbnz	x19, L13a520
	ldr	x8, [sp, #104]
	cbnz	x8, L13a520
	ldr	x8, [sp, #88]
	cbnz	x8, L13a520
	adrp	x8, #3047424
	ldr	x19, [x8, #3520]  // sel count
	ldr	x0, [sp, #80]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbnz	x0, L13a520
	ldr	x0, [sp, #72]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L13b0d0
L13a520:
	adrp	x8, #3072000
	ldr	x0, [x8, #2784]
	adrp	x8, #3047424
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #752]
	str	x24, [sp, #96]
	ldr	x8, [sp, #240]
	cbz	x8, L13a58c
	adrp	x8, #3063808
	ldr	x1, [x8, #2096]  // sel validIDsIn:uid:
	ldr	x0, [sp, #272]
	ldr	x2, [sp, #240]
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L13a5a0
L13a58c:
	adrp	x8, #2695168
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x19, x0
L13a5a0:
	adrp	x8, #3047424
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #720
	add	x3, sp, #1632
	mov	x0, x19
	str	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13a664
	mov	x21, x0
	ldr	x8, [sp, #736]
	ldr	x25, [x8]
	adrp	x26, #3063808
L13a5d4:
	mov	x27, #0
	ldr	x22, [x26, #2104]
	adrp	x8, #3047424
	ldr	x23, [x8, #3936]  // sel addObject:
L13a5e4:
	ldr	x8, [sp, #736]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L13a5fc
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L13a5fc:
	ldr	x8, [sp, #728]
	ldr	x2, [x8, x27, lsl #3]
	ldr	x0, [sp, #272]
	mov	x1, x22
	ldr	x3, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L13a5e4
	add	x2, sp, #720
	add	x3, sp, #1632
	mov	x0, x19
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L13a5d4
L13a664:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2813952  // str "custom"
	add	x2, x2, #3968
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3072000
	ldr	x0, [x8, #2584]
	adrp	x8, #3047424
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	str	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L13a6f8
	adrp	x2, #2813952  // str "custom"
	add	x2, x2, #3968
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_objc_release
	b	L13a6fc
L13a6f8:
	mov	x22, #0
L13a6fc:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #688]
	stp	q0, q0, [sp, #656]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #656
	add	x3, sp, #1504
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x22, [sp, #160]
	str	x23, [sp, #192]
	str	x26, [sp, #216]
	stp	x0, x25, [sp, #256]
	ldr	x19, [sp, #280]
	cbz	x0, L13acd8
	mov	x20, x22
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	str	x8, [sp, #232]
	adrp	x28, #2813952  // str "grad"
	add	x28, x28, #4064
L13a760:
	mov	x21, #0
	adrp	x8, #3051520
	ldr	x8, [x8, #2520]  // sel custom
	str	x8, [sp, #248]
	adrp	x8, #3051520
	ldr	x9, [x8, #2464]  // sel bid
	adrp	x8, #3047424
	ldr	x27, [x8, #2944]  // sel length
	adrp	x8, #3051520
	ldr	x10, [x8, #2416]  // sel setTitle:
	adrp	x8, #3063808
	ldr	x8, [x8, #1968]  // sel setDesc:
	str	x8, [sp, #152]
	adrp	x8, #3063808
	ldr	x8, [x8, #2072]  // sel setImageURL:
	stp	x8, x10, [sp, #176]
	adrp	x8, #3047424
	ldr	x8, [x8, #3520]  // sel count
	stp	x8, x9, [sp, #200]
	adrp	x8, #3047424
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3051520
	ldr	x9, [x8, #360]  // sel UTF8String
	adrp	x8, #3063808
	ldr	x8, [x8, #1984]  // sel setC1:
	stp	x8, x9, [sp, #120]
	adrp	x8, #3063808
	ldr	x8, [x8, #1992]  // sel setC2:
	str	x8, [sp, #112]
	str	x27, [sp, #224]
	str	x22, [sp, #168]
L13a7dc:
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	ldr	x9, [sp, #232]
	cmp	x8, x9
	b.eq	L13a7f8
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L13a7f8:
	ldr	x8, [sp, #664]
	ldr	x24, [x8, x21, lsl #3]
	mov	x0, x24
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbz	w0, L13a85c
	mov	x0, x24
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #280]
	bl	imp_objc_release
	b	L13a860
L13a85c:
	mov	x22, #0
L13a860:
	adrp	x8, #3072000
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L13ac7c
	mov	x23, x27
	mov	x27, x28
	mov	x0, x22
	mov	x1, x26
	adrp	x28, #2813952  // str "title"
	add	x28, x28, #4000
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x23, L13a8fc
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #184]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L13a8fc:
	mov	x0, x22
	mov	x1, x26
	adrp	x2, #2813952  // str "desc"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3072000
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L13a984
	mov	x0, x22
	mov	x1, x26
	adrp	x2, #2813952  // str "desc"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #152]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L13a984:
	mov	x0, x22
	mov	x1, x26
	adrp	x2, #2805760  // str "img"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_2190d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x28, x27
	cbz	x23, L13a9d4
	mov	x0, x24
	ldr	x1, [sp, #176]
	mov	x2, x23
	bl	imp_objc_msgSend
L13a9d4:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3072000
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x19, [sp, #280]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x27, [sp, #224]
	cbz	w0, L13aa44
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	b	L13aa48
L13aa44:
	mov	x26, #0
L13aa48:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L13ac60
	mov	x0, x26
	ldr	x28, [sp, #168]
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x20, #3072000
	ldr	x0, [x20, #2632]
	ldr	x27, [sp, #264]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L13ac48
	mov	x0, x26
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x1, x0
	ldr	x0, [x20, #2632]
	mov	x20, x1
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L13ac40
	str	x20, [sp, #136]
	mov	x0, x26
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x27, [sp, #224]
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #7
	ldr	x20, [sp, #160]
	b.ne	L13ac98
	mov	x0, x26
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	ldr	x27, [sp, #224]
	ldr	x20, [sp, #160]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cmp	x28, #7
	ldr	x19, [sp, #280]
	adrp	x28, #2813952  // str "grad"
	add	x28, x28, #4064
	b.ne	L13ac60
	mov	x0, x26
	ldr	x25, [sp, #168]
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x28, [sp, #128]
	mov	x1, x28
	bl	imp_objc_msgSend
	add	x0, x0, #1
	mov	x1, #0
	mov	w2, #16
	bl	imp_strtoul
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x28
	adrp	x28, #2813952  // str "grad"
	add	x28, x28, #4064
	bl	imp_objc_msgSend
	add	x0, x0, #1
	mov	x1, #0
	mov	w2, #16
	bl	imp_strtoul
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #280]
	bl	imp_objc_release
	b	L13ac60
L13ac40:
	mov	x0, x20
	bl	imp_objc_release
L13ac48:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x20, [sp, #160]
	ldr	x27, [sp, #224]
L13ac58:
	adrp	x28, #2813952  // str "grad"
	add	x28, x28, #4064
L13ac60:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #192]
	ldr	x26, [sp, #216]
	ldr	x25, [sp, #264]
L13ac7c:
	mov	x0, x22
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	x8, [sp, #256]
	cmp	x21, x8
	b.lo	L13a7dc
	b	L13acb8
L13ac98:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #280]
	b	L13ac58
L13acb8:
	add	x2, sp, #656
	add	x3, sp, #1504
	mov	x0, x23
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #256]
	cbnz	x0, L13a760
L13acd8:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x2, #2813952  // str "ownerGrad"
	add	x2, x2, #3904
	mov	x21, x19
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3072000
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L13ad58
	adrp	x2, #2813952  // str "ownerGrad"
	add	x2, x2, #3904
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_objc_release
	b	L13ad5c
L13ad58:
	mov	x22, #0
L13ad5c:
	ldr	x24, [sp, #96]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3047424
	ldr	x21, [x8, #3520]  // sel count
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	str	x21, [sp, #120]
	adrp	x27, #3072000
	b.ne	L13b0fc
	adrp	x8, #3047424
	ldr	x28, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x27, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x19, [sp, #280]
	mov	x1, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L13b0ac
	mov	x0, x22
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x27, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L13b0b8
	mov	x0, x22
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3047424
	mov	x27, x22
	ldr	x22, [x8, #2944]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.ne	L13b0d8
	mov	x0, x27
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	ldr	x23, [sp, #192]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x22, #7
	mov	x22, x27
	ldr	x21, [sp, #120]
	adrp	x27, #3072000
	b.ne	L13b0fc
	str	x28, [sp, #184]
	str	x22, [sp, #136]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #592]
	mov	x0, x23
	bl	imp_objc_retain
	add	x2, sp, #592
	add	x3, sp, #1376
	str	x0, [sp, #256]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13b08c
	mov	x22, x0
	ldr	x8, [sp, #608]
	ldr	x26, [x8]
	adrp	x27, #2805760  // str "owner"
	add	x27, x27, #1024
L13aef4:
	mov	x23, #0
	adrp	x8, #3051520
	ldr	x24, [x8, #2464]  // sel bid
	adrp	x8, #3047424
	ldr	x25, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #3059712
	ldr	x8, [x8, #712]  // sel external
	str	x8, [sp, #248]
	adrp	x8, #3051520
	ldr	x8, [x8, #360]  // sel UTF8String
	stp	x8, x25, [sp, #224]
	adrp	x8, #3063808
	ldr	x9, [x8, #1984]  // sel setC1:
	nop
	ldr	x8, [x8, #1992]
	stp	x8, x9, [sp, #200]
L13af34:
	ldr	x8, [sp, #608]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L13af4c
	ldr	x0, [sp, #256]
	bl	imp_objc_enumerationMutation
L13af4c:
	ldr	x8, [sp, #600]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	cbz	w0, L13b058
	mov	x0, x28
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w19, #0, L13b060
	ldr	x20, [sp, #136]
	mov	x0, x20
	mov	x25, x24
	mov	x24, x22
	mov	x22, x26
	ldr	x26, [sp, #184]
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x21, [sp, #224]
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x0, x0, #1
	mov	x1, #0
	mov	w2, #16
	bl	imp_strtoul
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x26
	mov	x26, x22
	mov	x22, x24
	mov	x24, x25
	ldr	x25, [sp, #232]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x0, x0, #1
	mov	x1, #0
	mov	w2, #16
	bl	imp_strtoul
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
L13b058:
	mov	x0, x20
	bl	imp_objc_release
L13b060:
	add	x23, x23, #1
	cmp	x23, x22
	b.lo	L13af34
	add	x2, sp, #592
	add	x3, sp, #1376
	ldr	x0, [sp, #256]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L13aef4
L13b08c:
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x24, [sp, #96]
	ldr	x23, [sp, #192]
	ldr	x26, [sp, #216]
	ldr	x25, [sp, #264]
	ldr	x22, [sp, #136]
	b	L13b0f4
L13b0ac:
	mov	x0, x20
	bl	imp_objc_release
	b	L13b0fc
L13b0b8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x21, [sp, #120]
	b	L13b0fc
L13b0d0:
	mov	x19, #0
	b	L13c410
L13b0d8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x22, x27
L13b0f4:
	ldr	x21, [sp, #120]
	adrp	x27, #3067904
L13b0fc:
	adrp	x2, #2818048  // str "order"
	add	x2, x2, #2144
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3067904
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L13b170
	adrp	x2, #2818048  // str "order"
	add	x2, x2, #2144
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L13b174
L13b170:
	mov	x19, #0
L13b174:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L13b1e8
	adrp	x8, #2691072
	ldr	x8, [x8, #760]
	str	x8, [sp, #552]
	adrp	x8, #1200128
	ldr	d0, [x8, #1776]
	str	d0, [sp, #560]
	adr	x8, #5576
	nop
	adrp	x9, #2760704
	add	x9, x9, #304
	str	x8, [sp, #568]
	str	x9, [sp, #576]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #584]
	adrp	x8, #3047424
	ldr	x1, [x8, #3312]  // sel sortWithOptions:usingComparator:
	add	x3, sp, #552
	mov	x0, x23
	mov	w2, #16
	bl	imp_objc_msgSend
	ldr	x0, [sp, #584]
	bl	imp_objc_release
L13b1e8:
	str	x19, [sp, #168]
	adrp	x8, #3047424
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x23
	ldr	x2, [sp, #80]
	bl	imp_objc_msgSend
	adrp	x2, #2809856  // str "color"
	add	x2, x2, #3648
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x27, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L13b270
	adrp	x2, #2809856  // str "color"
	add	x2, x2, #3648
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
	b	L13b274
L13b270:
	mov	x25, #0
L13b274:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x8, [sp, #88]
	cbnz	x8, L13b2a8
	cbnz	x25, L13b2a8
	cbnz	x0, L13b2a8
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L13bd38
L13b2a8:
	str	x22, [sp, #136]
	str	x25, [sp, #48]
	cbz	x24, L13b2f4
	adrp	x8, #3047424
	ldr	x1, [x8, #688]  // sel currentUID
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	str	w0, [sp, #256]
	mov	x0, x19
	bl	imp_objc_release
	b	L13b2f8
L13b2f4:
	str	wzr, [sp, #256]
L13b2f8:
	adrp	x8, #3072000
	ldr	x0, [x8, #160]
	adrp	x8, #3043328
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldr	x1, [x8, #3536]  // sel setUid:
	str	x0, [sp, #128]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x20, #3067904
	ldr	x0, [x20, #2784]
	ldr	x19, [sp, #56]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	ldr	x0, [x20, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	adrp	x8, #3043328
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #2834432  // str "_v"
	add	x2, x2, #2528
	ldr	x0, [sp, #168]
	str	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #512]
	mov	x0, x23
	bl	imp_objc_retain
	add	x2, sp, #480
	add	x3, sp, #1248
	str	x0, [sp, #224]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13b504
	mov	x21, x0
	ldr	x8, [sp, #496]
	ldr	x20, [x8]
	eor	w8, w19, #0x1
	ldr	w9, [sp, #256]
	orr	w22, w9, w8
L13b3c0:
	mov	x23, #0
	adrp	x8, #3055616
	ldr	x8, [x8, #712]  // sel external
	str	x8, [sp, #208]
	adrp	x8, #3047424
	ldr	x24, [x8, #2464]  // sel bid
	adrp	x8, #3051520
	ldr	x26, [x8, #2712]  // sel isBadgeHidden:
	adrp	x8, #3043328
	ldr	x27, [x8, #3936]  // sel addObject:
L13b3e8:
	ldr	x8, [sp, #496]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L13b400
	ldr	x0, [sp, #224]
	bl	imp_objc_enumerationMutation
L13b400:
	ldr	x8, [sp, #488]
	ldr	x25, [x8, x23, lsl #3]
	ldr	w8, [sp, #256]
	cbz	w8, L13b44c
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #272]
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w28, #0, L13b498
	b	L13b4d8
L13b44c:
	tbnz	w22, #0, L13b498
	mov	x0, x25
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13b498
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #200]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w28, L13b4d8
L13b498:
	ldr	x0, [sp, #248]
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #232]
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L13b4d8:
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	L13b3e8
	add	x2, sp, #480
	add	x3, sp, #1248
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L13b3c0
L13b504:
	ldr	x20, [sp, #224]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x1, [x8, #2240]  // sel setBadges:
	ldr	x19, [sp, #128]
	mov	x0, x19
	ldr	x2, [sp, #248]
	bl	imp_objc_msgSend
	adrp	x8, #3059712
	ldr	x1, [x8, #2248]  // sel setBadgeIDs:
	mov	x0, x19
	ldr	x2, [sp, #232]
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldr	x1, [x8, #2736]  // sel mayGradientUID:
	ldr	x0, [sp, #272]
	ldr	x2, [sp, #96]
	bl	imp_objc_msgSend
	str	w0, [sp, #112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #448]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #416
	add	x3, sp, #1120
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #152]
	cbz	x0, L13b744
	mov	x24, x0
	mov	x23, #0
	ldr	x8, [sp, #432]
	ldr	x21, [x8]
	ldr	x25, [sp, #216]
	str	x21, [sp, #200]
L13b5a0:
	mov	x28, #0
	adrp	x8, #3047424
	ldr	x8, [x8, #2656]  // sel grantedAt
	str	x8, [sp, #224]
	adrp	x8, #3059712
	ldr	x8, [x8, #2128]  // sel distantPast
	str	x8, [sp, #176]
	adrp	x8, #3047424
	ldr	x8, [x8, #504]  // sel compare:
	str	x8, [sp, #208]
	adrp	x8, #3055616
	ldr	x22, [x8, #712]  // sel external
L13b5d0:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L13b5e8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L13b5e8:
	ldr	x8, [sp, #424]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w19, #0, L13b714
	cbz	x23, L13b6fc
	mov	x0, x27
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L13b63c
	mov	w26, #0
	mov	x25, x21
	b	L13b660
L13b63c:
	adrp	x8, #3067904
	ldr	x0, [x8, #2872]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w26, #1
	str	x0, [sp, #184]
L13b660:
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L13b694
	mov	x0, x25
	ldr	x1, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x25, x0
	b	L13b6d0
L13b694:
	adrp	x8, #3067904
	ldr	x0, [x8, #2872]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	ldr	x1, [sp, #208]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	ldr	x20, [sp, #152]
	bl	imp_objc_release
L13b6d0:
	mov	x0, x19
	bl	imp_objc_release
	cbz	w26, L13b6e4
	ldr	x0, [sp, #184]
	bl	imp_objc_release
L13b6e4:
	mov	x0, x21
	bl	imp_objc_release
	cmn	x25, #1
	ldr	x25, [sp, #216]
	ldr	x21, [sp, #200]
	b.eq	L13b714
L13b6fc:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x19
L13b714:
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L13b5d0
	add	x2, sp, #416
	add	x3, sp, #1120
	mov	x0, x20
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L13b5a0
	b	L13b74c
L13b744:
	mov	x23, #0
	ldr	x25, [sp, #216]
L13b74c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #176]
	ldr	w8, [sp, #112]
	cbz	w8, L13b790
	ldr	w8, [sp, #256]
	cbz	w8, L13b7a8
	adrp	x8, #3055616
	ldr	x1, [x8, #1760]  // sel myOwnGradient
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w28, #0
	mov	w27, #1
	b	L13b7c8
L13b790:
	str	xzr, [sp, #56]
	mov	x26, #0
	adrp	x8, #1200128
	ldr	d8, [x8, #3440]
	ldr	x24, [sp, #96]
	b	L13b960
L13b7a8:
	adrp	x2, #2834432  // str "ng"
	add	x2, x2, #2784
	ldr	x0, [sp, #104]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w27, #0
	mov	w28, #1
L13b7c8:
	ldr	x19, [sp, #280]
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3067904
	ldr	x0, [x8, #2584]
	ldr	x23, [sp, #264]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x22, #1200128
	cbz	w0, L13b890
	adrp	x2, #2842624  // str "c"
	add	x2, x2, #4032
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3067904
	ldr	x0, [x8, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	d8, [x22, #3440]
	cbz	w0, L13b87c
	mov	x0, x26
	ldr	x19, [sp, #120]
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L13b87c
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ls	L13c48c
L13b87c:
	mov	x20, #0
L13b880:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x25, [sp, #216]
	b	L13b898
L13b890:
	mov	x20, #0
	ldr	d8, [x22, #3440]
L13b898:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	cbz	w28, L13b948
	mov	x0, x21
	bl	imp_objc_release
	ldr	x24, [sp, #96]
	ldr	x20, [sp, #152]
	tbnz	w27, #0, L13b954
L13b8c8:
	str	x26, [sp, #56]
	ldr	w8, [sp, #256]
	cbnz	w8, L13b968
L13b8d4:
	adrp	x2, #2867200  // str "gp"
	add	x2, x2, #1856
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3067904
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L13bbb4
	adrp	x2, #2867200  // str "gp"
	add	x2, x2, #1856
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	b	L13bbb8
L13b948:
	ldr	x24, [sp, #96]
	ldr	x20, [sp, #152]
	cbz	w27, L13b8c8
L13b954:
	mov	x0, x21
	bl	imp_objc_release
	str	x26, [sp, #56]
L13b960:
	ldr	w8, [sp, #256]
	tbz	w8, #0, L13b8d4
L13b968:
	adrp	x8, #3055616
	ldr	x21, [x8, #464]  // sel nickGradientOn
	ldr	x19, [sp, #272]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L13bd08
	str	x21, [sp, #40]
	str	x26, [sp, #112]
	adrp	x8, #3055616
	ldr	x1, [x8, #1792]  // sel pickedGradient
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	ldr	x0, [x19, #8]
	adrp	x8, #3051520
	ldr	x1, [x8, #456]  // sel doubleForKey:
	adrp	x2, #2863104  // str "badges.gradPickAt"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #384]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #352
	add	x3, sp, #992
	str	x0, [sp, #256]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13bd90
	mov	x20, x0
	ldr	x8, [sp, #368]
	ldr	x23, [x8]
	ldr	x8, [sp, #176]
	str	x8, [sp, #152]
	str	x23, [sp, #184]
L13ba0c:
	mov	x28, #0
	adrp	x8, #3047424
	ldr	x27, [x8, #2464]  // sel bid
	adrp	x8, #3043328
	ldr	x26, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #3047424
	ldr	x22, [x8, #2656]  // sel grantedAt
	nop
	ldr	x24, [x8, #640]
	adrp	x8, #3055616
	ldr	x21, [x8, #712]  // sel external
	str	x20, [sp, #200]
	str	x21, [sp, #224]
L13ba40:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L13ba58
	ldr	x0, [sp, #256]
	bl	imp_objc_enumerationMutation
L13ba58:
	ldr	x8, [sp, #360]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retain
	mov	x25, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w19, #0, L13bb84
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	ldr	x2, [sp, #208]
	bl	imp_objc_msgSend
	tbz	w0, #0, L13bb08
	mov	x23, x26
	mov	x26, x27
	mov	x0, x25
	mov	x27, x22
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x20, x24
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d9, d0
	b.ge	L13bb14
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x22, x27
	mov	x27, x26
	mov	x26, x23
	ldr	x23, [sp, #184]
	mov	x24, x20
	b	L13bb7c
L13bb08:
	mov	x0, x21
	bl	imp_objc_release
	b	L13bb80
L13bb14:
	ldr	x0, [sp, #176]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d9, d10
	b.lt	L13bb70
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	str	x19, [sp, #152]
L13bb70:
	mov	x27, x26
	mov	x26, x23
	ldr	x23, [sp, #184]
L13bb7c:
	ldr	x20, [sp, #200]
L13bb80:
	ldr	x21, [sp, #224]
L13bb84:
	add	x28, x28, #1
	cmp	x28, x20
	b.lo	L13ba40
	add	x2, sp, #352
	add	x3, sp, #992
	ldr	x0, [sp, #256]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L13ba0c
	b	L13bd98
L13bbb4:
	mov	x20, #0
L13bbb8:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	ldr	x0, [sp, #152]
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #288
	add	x3, sp, #864
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13bd44
	str	x26, [sp, #112]
	ldr	x8, [sp, #304]
	ldr	x28, [x8]
L13bbfc:
	mov	x23, #0
	adrp	x8, #3043328
	ldr	x22, [x8, #2944]  // sel length
	adrp	x8, #3047424
	ldr	x8, [x8, #2464]  // sel bid
	str	x8, [sp, #256]
	adrp	x8, #3043328
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #224]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	adrp	x8, #3055616
	ldr	x25, [x8, #712]  // sel external
L13bc30:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L13bc48
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L13bc48:
	ldr	x8, [sp, #296]
	ldr	x0, [x8, x23, lsl #3]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w19, #0, L13bcb4
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L13bcb4
	mov	x0, x26
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #224]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	cbnz	w27, L13bce4
L13bcb4:
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L13bc30
	add	x2, sp, #288
	add	x3, sp, #864
	mov	x0, x21
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L13bbfc
	ldr	x19, [sp, #176]
	b	L13bcf8
L13bce4:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #176]
	bl	imp_objc_release
L13bcf8:
	ldr	x24, [sp, #96]
	ldr	x25, [sp, #216]
	ldr	x26, [sp, #112]
	b	L13bd48
L13bd08:
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x1, [x8, #2256]  // sel setNickFlow:
	fmov	d0, #-1.00000000
	ldr	x0, [sp, #128]
	str	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x22, #0
	mov	w23, #1
	mov	x0, x19
	b	L13bf4c
L13bd38:
	mov	x19, #0
	ldr	x20, [sp, #160]
	b	L13c3e8
L13bd44:
	ldr	x19, [sp, #176]
L13bd48:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x20, [x8, #2256]  // sel setNickFlow:
	fmov	d0, #-1.00000000
	ldr	x0, [sp, #128]
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x20, [sp, #256]
	cbz	x19, L13bd84
	str	x19, [sp, #152]
	mov	w23, #0
	b	L13bddc
L13bd84:
	str	xzr, [sp, #152]
	mov	w23, #1
	b	L13be98
L13bd90:
	ldr	x8, [sp, #176]
	str	x8, [sp, #152]
L13bd98:
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	adrp	x8, #3059712
	ldr	x19, [x8, #2256]  // sel setNickFlow:
	fmov	d0, #-1.00000000
	ldr	x0, [sp, #128]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	w23, #1
	ldr	x8, [sp, #152]
	str	x19, [sp, #256]
	cbz	x8, L13bf34
	ldr	x24, [sp, #96]
	ldr	x25, [sp, #216]
	ldr	x26, [sp, #112]
L13bddc:
	adrp	x8, #3059712
	ldr	x1, [x8, #2264]  // sel setHasNickColor:
	ldr	x22, [sp, #128]
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldr	x19, [x8, #2672]  // sel c1
	ldr	x21, [sp, #152]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2272]  // sel setNickHex:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldr	x20, [x8, #1800]  // sel c2
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2280]  // sel setNickHex2:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	w19, w0
	cset	w2, ne
	adrp	x8, #3059712
	ldr	x1, [x8, #2288]  // sel setNickGradient:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w23, L13be98
	mov	w23, #0
	adrp	x8, #3055616
	ldr	x21, [x8, #464]  // sel nickGradientOn
	ldr	x0, [sp, #272]
	ldr	x22, [sp, #152]
	b	L13bf4c
L13be98:
	adrp	x2, #2809856  // str "grad"
	add	x2, x2, #4064
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3067904
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L13bf1c
	adrp	x2, #2809856  // str "grad"
	add	x2, x2, #4064
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L13bf20
L13bf1c:
	mov	w20, #1
L13bf20:
	mov	x0, x22
	bl	imp_objc_release
	mov	w28, #0
	ldr	x22, [sp, #152]
	b	L13bf5c
L13bf34:
	mov	x22, #0
	ldr	x24, [sp, #96]
	ldr	x0, [sp, #272]
	ldr	x25, [sp, #216]
	ldr	x26, [sp, #112]
	ldr	x21, [sp, #40]
L13bf4c:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w28, #1
L13bf5c:
	mov	x0, x26
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L13c088
	cbz	w20, L13c088
	adrp	x8, #3059712
	ldr	x1, [x8, #2264]  // sel setHasNickColor:
	mov	x21, x22
	mov	x22, x26
	ldr	x26, [sp, #128]
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3043328
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3055616
	ldr	x20, [x8, #472]  // sel unsignedIntValue
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3059712
	ldr	x1, [x8, #2272]  // sel setNickHex:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3047424
	ldr	x1, [x8, #1448]  // sel lastObject
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3055616
	ldr	x1, [x8, #2280]  // sel setNickHex2:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3055616
	ldr	x1, [x8, #2288]  // sel setNickGradient:
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x0, #2
	ldr	x8, [sp, #56]
	csel	x2, x8, xzr, hi
	adrp	x8, #3055616
	ldr	x1, [x8, #2296]  // sel setNickStops:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x26, x22
	ldr	x1, [sp, #256]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	cmp	w23, #0
	ldr	x8, [sp, #176]
	csel	x0, x8, x21, ne
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L13c088:
	ldr	x23, [sp, #192]
	tbz	w28, #0, L13c0b0
	adrp	x8, #3051520
	ldr	x1, [x8, #464]  // sel nickGradientOn
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x21, [sp, #120]
	ldr	x25, [sp, #48]
	b	L13c148
L13c0b0:
	adrp	x2, #2805760  // str "grad"
	add	x2, x2, #4064
	ldr	x19, [sp, #104]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3063808
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L13c134
	adrp	x2, #2805760  // str "grad"
	add	x2, x2, #4064
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3043328
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L13c138
L13c134:
	mov	w19, #1
L13c138:
	ldr	x21, [sp, #120]
	ldr	x25, [sp, #48]
	mov	x0, x20
	bl	imp_objc_release
L13c148:
	ldr	x20, [sp, #160]
	adrp	x8, #3039232
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.ne	L13c234
	cbz	x22, L13c170
	eor	w8, w19, #0x1
	cbz	w8, L13c234
L13c170:
	stur	wzr, [x29, #-256]
	adrp	x8, #3063808
	ldr	x19, [x8, #3448]
	adrp	x8, #3043328
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3047424
	ldr	x1, [x8, #584]  // sel scanHexInt:
	sub	x2, x29, #256
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x20, [sp, #160]
	bl	imp_objc_release
	adrp	x8, #3055616
	ldr	x1, [x8, #2264]  // sel setHasNickColor:
	ldr	x19, [sp, #128]
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldur	w2, [x29, #-256]
	adrp	x8, #3055616
	ldr	x1, [x8, #2272]  // sel setNickHex:
	mov	x0, x19
	bl	imp_objc_msgSend
	ldur	w2, [x29, #-256]
	adrp	x8, #3055616
	ldr	x1, [x8, #2280]  // sel setNickHex2:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldr	x1, [x8, #2288]  // sel setNickGradient:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
L13c234:
	adrp	x8, #3051520
	ldr	x1, [x8, #488]  // sel hasNickColor
	ldr	x0, [sp, #128]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13c3a8
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L13c3a8
	cbz	w28, L13c284
	adrp	x8, #3051520
	ldr	x1, [x8, #464]  // sel nickGradientOn
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13c284
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	L13c3a8
L13c284:
	adrp	x8, #3039232
	ldr	x1, [x8, #3560]  // sel firstObject
	str	x22, [sp, #152]
	ldr	x22, [sp, #72]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3051520
	ldr	x20, [x8, #472]  // sel unsignedIntValue
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x26, [sp, #112]
	mov	x26, x25
	mov	x25, x21
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3043328
	ldr	x1, [x8, #1448]  // sel lastObject
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3055616
	ldr	x1, [x8, #2264]  // sel setHasNickColor:
	ldr	x19, [sp, #128]
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldr	x1, [x8, #2272]  // sel setNickHex:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #1
	csel	w2, w20, w21, hi
	ldr	x20, [sp, #160]
	adrp	x8, #3055616
	ldr	x1, [x8, #2280]  // sel setNickHex2:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w2, hi
	adrp	x8, #3055616
	ldr	x1, [x8, #2288]  // sel setNickGradient:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	mov	x25, x26
	ldr	x26, [sp, #112]
	bl	imp_objc_msgSend
	cmp	x0, #2
	csel	x2, x22, xzr, hi
	ldr	x22, [sp, #152]
	adrp	x8, #3055616
	ldr	x1, [x8, #2296]  // sel setNickStops:
	mov	x0, x19
	bl	imp_objc_msgSend
L13c3a8:
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #136]
L13c3e8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L13c410:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2686976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L13c768
	mov	x0, x19
	add	sp, sp, #1904
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	b	imp_objc_autoreleaseReturnValue
L13c48c:
	adrp	x8, #3063808
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #832]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #800
	sub	x3, x29, #256
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13c6c0
	ldr	x8, [sp, #816]
	ldr	x8, [x8]
	str	x8, [sp, #208]
	adrp	x9, #3043328
	adrp	x10, #3043328
	adrp	x11, #3047424
	adrp	x12, #3047424
	adrp	x13, #3051520
	ldr	d8, [x22, #3440]
	str	w27, [sp, #224]
	str	x19, [sp, #8]
L13c504:
	mov	x20, #0
	adrp	x8, #3039232
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #200]
	ldr	x8, [x9, #520]
	str	x8, [sp, #184]
	ldr	x8, [x10, #544]
	str	x8, [sp, #112]
	ldr	x8, [x11, #576]
	str	x8, [sp, #56]
	ldr	x9, [x12, #584]
	ldr	x8, [x13, #448]
	stp	x8, x9, [sp, #32]
	cmp	x0, #1
	csinc	x9, x0, xzr, hi
	adrp	x8, #3039232
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #16]
L13c54c:
	ldr	x8, [sp, #816]
	ldr	x8, [x8]
	ldr	x9, [sp, #208]
	cmp	x8, x9
	b.eq	L13c568
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L13c568:
	ldr	x8, [sp, #808]
	ldr	x19, [x8, x20, lsl #3]
	adrp	x8, #3063808
	ldr	x0, [x8, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	ldr	w27, [sp, #224]
	cbz	w0, L13c718
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.ne	L13c718
	mov	x0, x19
	ldr	x1, [sp, #184]
	adrp	x2, #2805760  // str "#"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	cbz	w0, L13c718
	mov	x27, x22
	mov	x22, x25
	str	wzr, [sp, #796]
	adrp	x8, #3063808
	ldr	x25, [x8, #3448]
	mov	x0, x19
	ldr	x1, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #56]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #796
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L13c748
	adrp	x8, #3063808
	ldr	x0, [x8, #2576]
	ldr	w2, [sp, #796]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x25, x22
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x8, [sp, #24]
	cmp	x8, x20
	ldr	x23, [sp, #264]
	mov	x22, x27
	b.ne	L13c54c
	add	x2, sp, #800
	sub	x3, x29, #256
	ldr	x19, [sp, #8]
	mov	x0, x19
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	w27, [sp, #224]
	adrp	x9, #3043328
	adrp	x10, #3043328
	adrp	x11, #3047424
	adrp	x12, #3047424
	adrp	x13, #3051520
	cbnz	x0, L13c504
L13c6c0:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x2, #2785280  // str "s"
	add	x2, x2, #64
	mov	x0, x24
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3043328
	ldr	x19, [x8, #648]  // sel doubleValue
	adrp	x8, #3039232
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x19
	bl	imp_objc_msgSend
	str	x20, [sp, #8]
	cbz	w0, L13c720
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	b	L13c724
L13c718:
	mov	x20, #0
	b	L13c754
L13c720:
	ldr	d0, [x22, #3440]
L13c724:
	fmov	d1, #20.00000000
	fminnm	d1, d0, d1
	fcmp	d0, #0.0
	fmov	d0, xzr
	fcsel	d8, d0, d1, mi
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
	b	L13c754
L13c748:
	mov	x20, #0
	mov	x25, x22
	ldr	w27, [sp, #224]
L13c754:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L13b880
L13c768:
	bl	imp___stack_chk_fail

// @function 13c854 CLDRegistry -.cxx_destruct v16@0:8
CLDRegistry__cxx_destruct_13c854:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #80
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #72
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #56
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #48
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
