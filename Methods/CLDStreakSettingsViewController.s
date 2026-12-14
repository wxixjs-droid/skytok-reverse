// @function 1a60ac CLDStreakSettingsViewController -viewDidLoad v16@0:8
CLDStreakSettingsViewController_viewDidLoad_1a60ac:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2633728
	ldr	x8, [x8, #1552]
	stp	x0, x8, [sp]
	adrp	x8, #2605056
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2609152
	ldr	x1, [x8, #2416]  // sel setTitle:
	adrp	x2, #2461696  // str "\u0410\u0432\u0442\u043e \u043e\u0433\u043e\u043d\u0451\u043a \u00b7 SkyTok"
	add	x2, x2, #1312
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x26, #2629632
	ldr	x0, [x26, #2696]
	adrp	x8, #2621440
	ldr	x1, [x8, #744]  // sel colorWithDynamicProvider:
	adrp	x2, #2334720
	add	x2, x2, #3216
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x20, [x8, #3176]  // sel view
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x22, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #2629632
	ldr	x0, [x27, #3272]
	bl	imp_objc_alloc
	adrp	x8, #2625536
	ldr	x4, [x8, #1392]  // sel dismissSelf
	adrp	x8, #2609152
	ldr	x23, [x8, #3264]  // sel initWithBarButtonSystemItem:target:action:
	mov	x1, x23
	mov	x2, #0
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2609152
	ldr	x24, [x8, #3048]  // sel navigationItem
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #3792]  // sel setLeftBarButtonItem:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x27, #3272]
	bl	imp_objc_alloc
	adrp	x8, #2625536
	ldr	x21, [x8, #1400]  // sel refreshTapped
	mov	x1, x23
	mov	w2, #13
	mov	x3, x19
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #3712]  // sel setRightBarButtonItem:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2633728
	ldr	x0, [x8, #40]
	bl	imp_objc_alloc
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2625536
	ldr	x1, [x8, #1408]  // sel initWithFrame:style:
	mov	x0, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2633728
	ldrsw	x25, [x8, #3956]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2605056
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	adrp	x8, #2605056
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x25]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #2605056
	ldr	x1, [x8, #3288]  // sel setDataSource:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #2605056
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x25]
	adrp	x8, #2605056
	ldr	x1, [x8, #3032]  // sel addSubview:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2629632
	ldr	x0, [x8, #2608]
	adrp	x8, #2605056
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #1416]  // sel currentEntries
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2633728
	ldrsw	x9, [x8, #3960]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret

// @function 1a6434 CLDStreakSettingsViewController -dismissSelf v16@0:8
CLDStreakSettingsViewController_dismissSelf_1a6434:
	adrp	x8, #2609152
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #1
	mov	x3, #0
	b	imp_objc_msgSend

// @function 1a6448 CLDStreakSettingsViewController -refreshTapped v16@0:8
CLDStreakSettingsViewController_refreshTapped_1a6448:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2633728
	ldrsw	x8, [x8, #3964]
	ldrb	w9, [x0, x8]
	cbnz	w9, L1a64f8
	mov	x19, x0
	mov	w9, #1
	strb	w9, [x0, x8]
	adrp	x8, #2633728
	ldrsw	x8, [x8, #3956]
	ldr	x0, [x0, x8]
	adrp	x8, #2605056
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	adrp	x8, #2629632
	ldr	x0, [x8, #2608]
	adrp	x8, #2605056
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2252800
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #762244
	adr	x8, #72
	nop
	adrp	x9, #2334720
	add	x9, x9, #3248
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2617344
	ldr	x1, [x8, #1928]  // sel reloadAllStreaksWithPagination:completion:
	add	x3, sp, #8
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1a64f8:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1a6578 CLDStreakSettingsViewController -filteredEntries @16@0:8
CLDStreakSettingsViewController_filteredEntries_1a6578:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #2252800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2633728
	ldrsw	x28, [x8, #3968]
	ldr	x8, [x0, x28]
	cbz	x8, L1a6764
	adrp	x8, #2629632
	ldr	x0, [x8, #2784]
	adrp	x8, #2605056
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2633728
	ldrsw	x8, [x8, #3960]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a6758
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x22, [x8]
L1a6628:
	mov	x25, #0
	adrp	x8, #2617344
	ldr	x24, [x8, #1872]  // sel status
	adrp	x8, #2625536
	ldr	x8, [x8, #1056]  // sel isExcluded
	str	x8, [sp, #8]
	adrp	x8, #2605056
	ldr	x26, [x8, #3936]  // sel addObject:
L1a6648:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1a6660
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1a6660:
	ldr	x8, [sp, #24]
	ldr	x27, [x8, x25, lsl #3]
	ldr	x8, [x19, x28]
	cmp	x8, #1
	b.ne	L1a6688
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a671c
	ldr	x8, [x19, x28]
L1a6688:
	cmp	x8, #2
	b.ne	L1a66d0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.eq	L1a671c
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L1a671c
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.eq	L1a671c
	ldr	x8, [x19, x28]
L1a66d0:
	cmp	x8, #3
	b.ne	L1a6704
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.eq	L1a671c
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L1a671c
	ldr	x8, [x19, x28]
L1a6704:
	cmp	x8, #4
	b.ne	L1a672c
	mov	x0, x27
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cbz	w0, L1a672c
L1a671c:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
L1a672c:
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1a6648
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1a6628
L1a6758:
	mov	x0, x21
	bl	imp_objc_release
	b	L1a6778
L1a6764:
	adrp	x8, #2633728
	ldrsw	x8, [x8, #3960]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x20, x0
L1a6778:
	ldur	x8, [x29, #-96]
	adrp	x9, #2252800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a67b4
	mov	x0, x20
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L1a67b4:
	bl	imp___stack_chk_fail

// @function 1a67c0 CLDStreakSettingsViewController -tableView:numberOfRowsInSection: q32@0:8@16q24
CLDStreakSettingsViewController_tableView_numberOfRowsInSection__1a67c0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x22, #5
	b.hi	L1a6810
	mov	w20, #2
	adrp	x8, #1437696
	add	x8, x8, #3206
	adr	x9, #16
	ldrb	w10, [x8, x22]
	add	x9, x9, x10, lsl #2
	br	x9
	mov	w20, #3
	b	L1a685c
L1a6810:
	mov	x20, #0
	b	L1a685c
	mov	w20, #4
	b	L1a685c
	adrp	x8, #2625536
	ldr	x1, [x8, #1424]  // sel filteredEntries
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	csinc	x20, x21, xzr, gt
L1a685c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1a6878 CLDStreakSettingsViewController -tableView:titleForHeaderInSection: @32@0:8@16q24
CLDStreakSettingsViewController_tableView_titleForHeaderInSection__1a6878:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x21, #5
	b.hi	L1a68cc
	adrp	x8, #1437696
	add	x8, x8, #3212
	adr	x9, #16
	ldrb	w10, [x8, x21]
	add	x9, x9, x10, lsl #2
	br	x9
	adrp	x20, #2461696  // str "\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0438 \u0440\u0435\u0436\u0438\u043c \u0440\u0430\u0431\u043e\u0442\u044b"
	add	x20, x20, #1344
	b	L1a6964
L1a68cc:
	mov	x20, #0
	b	L1a6964
	adrp	x20, #2461696  // str "\u0415\u0436\u0435\u0434\u043d\u0435\u0432\u043d\u043e\u0435 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435"
	add	x20, x20, #1376
	b	L1a6964
	adrp	x20, #2461696  // str "\u0421\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"
	add	x20, x20, #1408
	b	L1a6964
	adrp	x20, #2461696  // str "\u0412\u044b\u0431\u043e\u0440 \u043f\u043e\u043b\u0443\u0447\u0430\u0442\u0435\u043b\u0435\u0439 \u0438 \u0444\u0438\u043b\u044c\u0442\u0440\u0430\u0446\u0438\u044f"
	add	x20, x20, #1440
	b	L1a6964
	adrp	x8, #2629632
	ldr	x21, [x8, #2632]
	adrp	x8, #2625536
	ldr	x1, [x8, #1424]  // sel filteredEntries
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2609152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2461696  // str "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0435 \u0441\u0435\u0440\u0438\u0438 (%lu)"
	add	x2, x2, #1472
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L1a6964
	adrp	x20, #2461696  // str "\u0414\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430, \u0437\u0430\u0449\u0438\u0442\u0430 \u0438 \u0436\u0443\u0440\u043d\u0430\u043b"
	add	x20, x20, #1504
L1a6964:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 1a6984 CLDStreakSettingsViewController -tableView:titleForFooterInSection: @32@0:8@16q24
CLDStreakSettingsViewController_tableView_titleForFooterInSection__1a6984:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	cmp	x3, #5
	b.eq	L1a69ac
	adrp	x8, #2461696  // str "\u0424\u0443\u043d\u043a\u0446\u0438\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u043e\u0442 \u0432\u0430\u0448\u0435\u0433\u043e \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u0438 \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u043e\u0442\u0432\u0435\u0447\u0430\u0442\u044c \u0437\u0430 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430. \u0415\u0441\u043b\u0438 \u0432\u044b \u0443\u0436\u0435 \u043d\u0430\u043f\u0438\u0441\u0430\u043b\u0438 \u0447\u0435\u043b\u043e\u0432\u0435\u043a\u0443 \u0441\u0435\u0433\u043e\u0434\u043d\u044f, \u043d\u043e \u043e\u043d \u0435\u0449\u0451 \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u0438 \u043e\u0433\u043e\u043d\u0451\u043a \u043e\u0441\u0442\u0430\u0451\u0442\u0441\u044f \u0441"
	add	x8, x8, #1536
	cmp	x3, #0
	csel	x19, xzr, x8, ne
	b	L1a69ec
L1a69ac:
	adrp	x8, #2629632
	ldr	x0, [x8, #2608]
	adrp	x8, #2605056
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #1432]  // sel serverTechnicalStatusExplanation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
L1a69ec:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1a69fc CLDStreakSettingsViewController -tableView:cellForRowAtIndexPath: @32@0:8@16@24
CLDStreakSettingsViewController_tableView_cellForRowAtIndexPath__1a69fc:
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x23, x0
	adrp	x8, #2252800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2629632
	ldr	x0, [x8, #2608]
	adrp	x8, #2605056
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2629632
	ldr	x0, [x8, #3064]
	bl	imp_objc_alloc
	adrp	x8, #2609152
	ldr	x1, [x8, #2552]  // sel initWithStyle:reuseIdentifier:
	mov	w2, #3
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2609152
	ldr	x22, [x8, #2568]  // sel detailTextLabel
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x24, [x8, #2608]  // sel section
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a6b80
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a6c70
	adrp	x8, #2609152
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1a7014
	adrp	x8, #2609152
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x25, [x8, #3192]  // sel setText:
	adrp	x2, #2461696  // str "\u0427\u0430\u0441\u043e\u0432\u043e\u0439 \u043f\u043e\u044f\u0441"
	add	x2, x2, #1856
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x1, [x8, #1464]  // sel formattedTimeZoneInfo
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, #0
	adrp	x25, #2609152
	add	x25, x25, #2600
	b	L1a7128
L1a6b80:
	adrp	x8, #2609152
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1a6f0c
	adrp	x8, #2625536
	ldr	x1, [x8, #1448]  // sel activeExecutionMode
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2461696  // str "\u0420\u0435\u0436\u0438\u043c \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f + \u0430\u0432\u0442\u043e-\u0434\u043e\u0441\u044b\u043b \u043f\u0440\u0438 \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u0438"
	add	x8, x8, #1696
	adrp	x9, #2461696  // str "\u0420\u0435\u0436\u0438\u043c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f + iOS BGAppRefresh"
	add	x9, x9, #1664
	cmp	x0, #1
	csel	x0, x9, x8, eq
	adrp	x8, #2609152
	ldr	x23, [x8, #2560]  // sel textLabel
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x25, [x8, #3192]  // sel setText:
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2461696  // str "\u041d\u0435\u0442 \u0441\u0435\u0442\u0438 \u00b7 \u041e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u043e\u0436\u0438\u0434\u0430\u0435\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043a \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0443."
	add	x8, x8, #1760
	adrp	x9, #2461696  // str "\u0421\u0435\u0442\u044c \u0430\u043a\u0442\u0438\u0432\u043d\u0430 \u00b7 \u0415\u0441\u043b\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u043e \u043f\u043e\u0437\u0436\u0435 \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043d\u043e\u0433\u043e \u0447\u0430\u0441\u0430, \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u043d\u0430\u044f \u0437\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u0432\u044b\u043f\u043e\u043b\u043d\u0438\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438."
	add	x9, x9, #1728
	cmp	w0, #0
	csel	x23, x9, x8, ne
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x21
	mov	x2, #0
	b	L1a7cd4
L1a6c70:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1a6da0
	adrp	x8, #2609152
	ldr	x24, [x8, #2640]  // sel row
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a75ac
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a76c8
	adrp	x8, #2625536
	ldr	x1, [x8, #832]  // sel resolvedActiveStickerCandidate
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1a78c0
	adrp	x8, #2629632
	ldr	x24, [x8, #2632]
	adrp	x8, #2605056
	ldr	x1, [x8, #3544]  // sel customText
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2461696  // str "\u0422\u0435\u043a\u0441\u0442: \u00ab%@\u00bb"
	add	x2, x2, #2112
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2605056
	ldr	x27, [x8, #3192]  // sel setText:
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #2461696  // str "\u041d\u0430\u0436\u043c\u0438\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0435\u043a\u0441\u0442 (\u043c\u043e\u0436\u043d\u043e \u0443\u043a\u0430\u0437\u0430\u0442\u044c \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u044b \u0447\u0435\u0440\u0435\u0437 |)"
	add	x2, x2, #2144
	mov	x1, x27
L1a6d98:
	bl	imp_objc_msgSend
	b	L1a79d8
L1a6da0:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1a7148
	adrp	x8, #2609152
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1a7838
	adrp	x8, #2461696  // str "\u0412\u0441\u0435"
	add	x8, x8, #2336
	adrp	x9, #2461696  // str "\u041d\u0443\u0436\u043d\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430"
	add	x9, x9, #2368
	adrp	x10, #2461696  // str "\u0416\u0434\u0451\u043c \u043e\u0442\u0432\u0435\u0442"
	add	x10, x10, #2400
	stp	x8, x9, [sp, #64]
	adrp	x8, #2461696  // str "\u0410\u043a\u0442\u0438\u0432\u0435\u043d"
	add	x8, x8, #2432
	adrp	x9, #2461696  // str "\u0418\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"
	add	x9, x9, #2464
	stp	x10, x8, [sp, #80]
	str	x9, [sp, #96]
	adrp	x8, #2629632
	ldr	x0, [x8, #2592]
	adrp	x8, #2605056
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2629632
	ldr	x25, [x8, #2632]
	adrp	x8, #2633728
	ldrsw	x8, [x8, #3968]
	ldr	x2, [x23, x8]
	adrp	x8, #2605056
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2461696  // str "\u0424\u0438\u043b\u044c\u0442\u0440 \u0441\u043f\u0438\u0441\u043a\u0430: %@"
	add	x2, x2, #2496
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2605056
	ldr	x27, [x8, #3192]  // sel setText:
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2461696  // str "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u0444\u0438\u043b\u044c\u0442\u0440\u0430 \u043f\u043e \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u044e \u0441\u0435\u0440\u0438\u0438"
	add	x2, x2, #2528
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	b	L1a79f8
L1a6f0c:
	adrp	x8, #2609152
	ldr	x25, [x8, #2560]  // sel textLabel
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2605056
	ldr	x24, [x8, #3192]  // sel setText:
	adrp	x2, #2461696  // str "\u0410\u0432\u0442\u043e \u043e\u0433\u043e\u043d\u0451\u043a"
	add	x2, x2, #1568
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2629632
	ldr	x0, [x8, #3112]
	adrp	x8, #2621440
	ldr	x1, [x8, #64]  // sel boldSystemFontOfSize:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x25, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1a74d0
	adrp	x8, #2629632
	ldr	x27, [x8, #2632]
	adrp	x8, #2625536
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2461696  // str "\u0412\u043a\u043b\u044e\u0447\u0451\u043d \u00b7 \u0410\u043a\u043a\u0430\u0443\u043d\u0442: %@"
	add	x2, x2, #1600
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w28, #1
	b	L1a74dc
L1a7014:
	adrp	x27, #2625536
	ldr	x23, [x27, #2632]
	adrp	x8, #2609152
	ldr	x1, [x8, #2600]  // sel scheduledHour
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x24, [x8, #352]  // sel stringWithFormat:
	stp	x25, x0, [sp]
	adrp	x2, #2457600  // str "\u0412\u0440\u0435\u043c\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438: %02ld:%02ld"
	add	x2, x2, #1792
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x25, [x27, #2632]
	adrp	x8, #2621440
	ldr	x1, [x8, #1456]  // sel formattedNextScheduledRun
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp]
	adrp	x2, #2457600  // str "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a: %@"
	add	x2, x2, #1824
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #2605056
	add	x25, x25, #2592
	mov	w22, #1
L1a7128:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x25]
	mov	x0, x21
	mov	x2, x22
	b	L1a7cd4
L1a7148:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L1a7798
	adrp	x8, #2621440
	ldr	x1, [x8, #1424]  // sel filteredEntries
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1a7a00
	adrp	x8, #2605056
	ldr	x1, [x8, #2640]  // sel row
	str	x1, [sp, #48]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2625536
	ldr	x24, [x8, #2632]
	adrp	x8, #2613248
	ldr	x1, [x8, #1896]  // sel nickname
	mov	x25, x0
	str	x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #1880]  // sel days
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x1, [sp, #24]
	stp	x27, x0, [sp]
	adrp	x2, #2457600  // str "%@  \u00b7  \ud83d\udd25 %ld \u0434\u043d."
	add	x2, x2, #2656
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2605056
	str	x26, [sp, #56]
	ldr	x26, [x8, #2560]
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x24, [x8, #3192]  // sel setText:
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x0, [x8, #3112]
	adrp	x8, #2248704
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2605056
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	str	x1, [sp, #40]
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3056]  // sel setFont:
	str	x1, [sp, #32]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x25, [x8, #2632]
	adrp	x8, #2621440
	ldr	x1, [x8, #1160]  // sel statusTitle
	ldr	x28, [sp, #16]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1192]  // sel statusDetail
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stp	x26, x0, [sp]
	adrp	x2, #2347008  // str "%@\n%@"
	add	x2, x2, #3936
	mov	x0, x25
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	ldr	x26, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x0, [x8, #2848]
	adrp	x8, #2605056
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1056]  // sel isExcluded
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #2457600  // str "\u0418\u0441\u043a\u043b\u044e\u0447\u0438\u0442\u044c"
	add	x8, x8, #2720
	adrp	x9, #2457600  // str "\u0412 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f\u0445"
	add	x9, x9, #2688
	cmp	w0, #0
	csel	x2, x9, x8, ne
	adrp	x8, #2605056
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2625536
	ldr	x0, [x8, #3112]
	adrp	x8, #2248704
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	fmov	d0, #12.00000000
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #32]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #3336]  // sel sizeToFit
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2621440
	ldr	x3, [x8, #1504]  // sel toggleExclusionForRowButton:
	adrp	x8, #2605056
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x2, x23
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	b	L1a7aa8
L1a74d0:
	mov	w28, #0
	adrp	x27, #2457600  // str "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d \u2014 \u043d\u043e\u0432\u044b\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u044b"
	add	x27, x27, #1632
L1a74dc:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w28, L1a751c
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1a751c:
	adrp	x8, #2625536
	ldr	x0, [x8, #3232]
	bl	imp_objc_alloc_init
	mov	x22, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2625536
	ldr	x0, [x8, #2696]
	adrp	x8, #2605056
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	nop
	ldr	d1, #759448
	nop
	ldr	d2, #759432
	fmov	d0, #1.00000000
	mov	v3.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x3, [x8, #1440]  // sel masterSwitchChanged:
	b	L1a7680
L1a75ac:
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u0422\u0438\u043f \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2629632
	ldr	x0, [x8, #464]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #2457600  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u00ab\u041e\u0433\u043e\u043d\u044c\u00bb"
	add	x8, x8, #1920
	adrp	x9, #2457600  // str "\u0421\u0432\u043e\u0439 \u0442\u0435\u043a\u0441\u0442"
	add	x9, x9, #1952
	stp	x8, x9, [sp, #104]
	adrp	x8, #2625536
	ldr	x0, [x8, #2592]
	adrp	x8, #2600960
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1472]  // sel initWithItems:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2600960
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, ne
	adrp	x8, #2621440
	ldr	x1, [x8, #1480]  // sel setSelectedSegmentIndex:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2621440
	ldr	x3, [x8, #1488]  // sel contentTypeChanged:
L1a7680:
	adrp	x8, #2605056
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x2, x23
	mov	w4, #4096
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	b	L1a79f8
L1a76c8:
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2600960
	ldr	x23, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0441\u0442\u0438\u043a\u0435\u0440 \u0438\u0437 \u043d\u0430\u0439\u0434\u0435\u043d\u043d\u044b\u0445 \u0432 TikTok"
	add	x2, x2, #2176
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x24, [x8, #2632]
	adrp	x8, #2621440
	ldr	x1, [x8, #824]  // sel availableStickers
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2457600  // str "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u0441\u0442\u0438\u043a\u0435\u0440\u043e\u0432 \u0432 \u043a\u044d\u0448\u0435: %lu"
	add	x2, x2, #2208
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	b	L1a7cc0
L1a7798:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.ne	L1a7cd8
	adrp	x8, #2605056
	ldr	x24, [x8, #2640]  // sel row
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a7ab4
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a7c44
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2600960
	ldr	x24, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443 \u0441\u0435\u0439\u0447\u0430\u0441"
	add	x2, x2, #2848
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2457600  // str "\u041e\u0431\u043d\u043e\u0432\u0438\u0442 \u0434\u0430\u043d\u043d\u044b\u0435 \u0441\u0435\u0440\u0438\u0439 \u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0443\u0441\u043b\u043e\u0432\u0438\u044f \u0434\u043b\u044f \u0442\u0435\u043a\u0443\u0449\u0435\u0433\u043e \u0434\u043d\u044f"
	add	x2, x2, #2880
	b	L1a7cb4
L1a7838:
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2600960
	ldr	x24, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u041a\u043e\u043c\u0443 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"
	add	x2, x2, #2240
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x1, [x8, #640]  // sel recipientMode
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2457600  // str "\u0422\u043e\u043b\u044c\u043a\u043e \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u043c \u0432\u0440\u0443\u0447\u043d\u0443\u044e (\u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u0438\u043c\u0435\u044e\u0442 \u043f\u0440\u0438\u043e\u0440\u0438\u0442\u0435\u0442)"
	add	x8, x8, #2304
	adrp	x9, #2457600  // str "\u041f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e: \u0432\u0441\u0435 \u0441 \u0441\u0435\u0440\u0438\u0435\u0439 (\u043a\u0440\u043e\u043c\u0435 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0439)"
	add	x9, x9, #2272
	cmp	x0, #0
	csel	x23, x9, x8, eq
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x23
	b	L1a7cb8
L1a78c0:
	cbz	x23, L1a7b84
	adrp	x8, #2625536
	ldr	x25, [x8, #2632]
	adrp	x8, #2600960
	ldr	x1, [x8, #3568]  // sel displayName
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2605056
	ldr	x24, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2457600  // str "\u041f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440 \u0441\u0442\u0438\u043a\u0435\u0440\u0430: %@"
	add	x2, x2, #1984
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2600960
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x27, [x8, #2632]
	adrp	x8, #2600960
	ldr	x1, [x8, #3496]  // sel stickerID
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp]
	adrp	x2, #2457600  // str "ID: %@ \u00b7 \u041d\u0430\u0441\u0442\u043e\u044f\u0449\u0438\u0439 \u0441\u0442\u0438\u043a\u0435\u0440 TikTok (AWEIMStickerMessage)"
	add	x2, x2, #2016
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1a79d8:
	mov	x0, x25
L1a79dc:
	bl	imp_objc_release
	adrp	x8, #2605056
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
L1a79f8:
	bl	imp_objc_release
	b	L1a7cd8
L1a7a00:
	adrp	x8, #2629632
	ldrsw	x8, [x8, #3964]
	ldrb	w8, [x23, x8]
	adrp	x9, #2457600  // str "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0441\u0435\u0440\u0438\u0439\u2026"
	add	x9, x9, #2560
	adrp	x10, #2457600  // str "\u041d\u0435\u0442 \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432 \u0441 \u0441\u0435\u0440\u0438\u0435\u0439 \u043f\u043e \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u043e\u043c\u0443 \u0444\u0438\u043b\u044c\u0442\u0440\u0443"
	add	x10, x10, #2592
	cmp	w8, #0
	csel	x23, x10, x9, eq
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2600960
	ldr	x25, [x8, #3192]  // sel setText:
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2457600  // str "\u0423\u0431\u0435\u0434\u0438\u0442\u0435\u0441\u044c, \u0447\u0442\u043e \u0443 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u0435\u0441\u0442\u044c \u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0435 \u0441\u0435\u0440\u0438\u0438 \u0432 \u043b\u0438\u0447\u043d\u044b\u0445 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f\u0445 TikTok."
	add	x2, x2, #2624
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2605056
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
L1a7aa8:
	mov	x0, x26
	bl	imp_objc_release
	b	L1a7ce0
L1a7ab4:
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2600960
	ldr	x25, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u0411\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u044b\u0439 \u0442\u0435\u0441\u0442\u043e\u0432\u044b\u0439 \u0440\u0435\u0436\u0438\u043c (\u0431\u0435\u0437 \u0440\u0435\u0430\u043b\u044c\u043d\u043e\u0439 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438)"
	add	x2, x2, #2752
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x24, [x8, #1168]  // sel dryRunTestMode
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2457600  // str "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d: \u0432\u044b\u043f\u043e\u043b\u043d\u044f\u0435\u0442\u0441\u044f \u0440\u0435\u0430\u043b\u044c\u043d\u0430\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u043e\u0433\u043e \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"
	add	x8, x8, #2816
	adrp	x9, #2457600  // str "\u0412\u043a\u043b\u044e\u0447\u0451\u043d: \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u0442 \u0432\u0441\u0435 \u0443\u0441\u043b\u043e\u0432\u0438\u044f \u0438 \u0437\u0430\u043f\u043e\u043b\u043d\u044f\u0435\u0442 \u0436\u0443\u0440\u043d\u0430\u043b, \u043d\u043e \u043d\u0435 \u0432\u044b\u0437\u044b\u0432\u0430\u0435\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0443"
	add	x9, x9, #2784
	cmp	w0, #0
	csel	x26, x9, x8, ne
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x0, [x8, #3232]
	bl	imp_objc_alloc_init
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2621440
	ldr	x3, [x8, #1512]  // sel dryRunSwitchChanged:
	b	L1a7680
L1a7b84:
	adrp	x8, #2605056
	ldr	x25, [x8, #2560]  // sel textLabel
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2600960
	ldr	x24, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u26a0\ufe0f \u0421\u0442\u0438\u043a\u0435\u0440 \u00ab\u041e\u0433\u043e\u043d\u044c\u00bb \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"
	add	x2, x2, #2048
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x0, [x8, #2696]
	adrp	x8, #2621440
	ldr	x1, [x8, #1496]  // sel systemOrangeColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #2457600  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u043d\u0435 \u043f\u043e\u0434\u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u044d\u043c\u043e\u0434\u0437\u0438. \u041d\u0430\u0436\u043c\u0438\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0434\u0440\u0443\u0433\u043e\u0439 \u0441\u0442\u0438\u043a\u0435\u0440 TikTok \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c\u0441\u044f \u043d\u0430 \u0442\u0435\u043a\u0441\u0442."
	add	x2, x2, #2080
	mov	x1, x24
	b	L1a6d98
L1a7c44:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1a7d34
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2600960
	ldr	x24, [x8, #3192]  // sel setText:
	adrp	x2, #2457600  // str "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0432\u0441\u0435 11 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0435\u0432 (\u0441\u0430\u043c\u043e\u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430)"
	add	x2, x2, #2912
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2457600  // str "\u0422\u0435\u0441\u0442\u0438\u0440\u0443\u0435\u0442 \u0444\u0438\u043b\u044c\u0442\u0440\u0430\u0446\u0438\u044e, \u0437\u0430\u0449\u0438\u0442\u0443 \u043e\u0442 \u0434\u0443\u0431\u043b\u0435\u0439, \u0442\u0430\u0439\u043c-\u0430\u0443\u0442\u044b \u0438 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0431\u0435\u0437 \u0440\u0430\u0441\u0441\u044b\u043b\u043a\u0438 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u0430\u043c"
	add	x2, x2, #2944
L1a7cb4:
	mov	x1, x24
L1a7cb8:
	bl	imp_objc_msgSend
	mov	x0, x22
L1a7cc0:
	bl	imp_objc_release
	adrp	x8, #2605056
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x21
	mov	w2, #1
L1a7cd4:
	bl	imp_objc_msgSend
L1a7cd8:
	mov	x0, x21
	bl	imp_objc_retain
L1a7ce0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2248704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a7e2c
	mov	x0, x21
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	add	sp, sp, #224
	b	imp_objc_autoreleaseReturnValue
L1a7d34:
	adrp	x8, #2613248
	ldr	x1, [x8, #1144]  // sel journalLines
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2625536
	ldr	x24, [x8, #2632]
	adrp	x8, #2600960
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2457600  // str "\u0416\u0443\u0440\u043d\u0430\u043b \u0441\u043e\u0431\u044b\u0442\u0438\u0439 (%lu)"
	add	x2, x2, #2976
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2600960
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2457600  // str "\u0416\u0443\u0440\u043d\u0430\u043b \u043f\u0443\u0441\u0442"
	add	x8, x8, #3008
	cmp	x0, #0
	csel	x25, x8, x0, eq
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	b	L1a79dc
L1a7e2c:
	bl	imp___stack_chk_fail

// @function 1a7e30 CLDStreakSettingsViewController -masterSwitchChanged: v24@0:8@16
CLDStreakSettingsViewController_masterSwitchChanged__1a7e30:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x0, [x8, #2608]
	adrp	x8, #2600960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2629632
	ldrsw	x8, [x8, #3956]
	ldr	x0, [x19, x8]
	adrp	x8, #2600960
	ldr	x1, [x8, #3464]  // sel reloadData
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1a7eb4 CLDStreakSettingsViewController -dryRunSwitchChanged: v24@0:8@16
CLDStreakSettingsViewController_dryRunSwitchChanged__1a7eb4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x0, [x8, #2608]
	adrp	x8, #2600960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1520]  // sel setDryRunTestMode:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2629632
	ldrsw	x8, [x8, #3956]
	ldr	x0, [x19, x8]
	adrp	x8, #2600960
	ldr	x1, [x8, #3464]  // sel reloadData
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1a7f38 CLDStreakSettingsViewController -contentTypeChanged: v24@0:8@16
CLDStreakSettingsViewController_contentTypeChanged__1a7f38:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1528]  // sel selectedSegmentIndex
	mov	x0, x2
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
	adrp	x8, #2625536
	ldr	x0, [x8, #2608]
	adrp	x8, #2600960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #3672]  // sel setContentType:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2629632
	ldrsw	x8, [x8, #3956]
	ldr	x19, [x19, x8]
	adrp	x8, #2629632
	ldr	x0, [x8, #472]
	adrp	x8, #2621440
	ldr	x1, [x8, #1536]  // sel indexSetWithIndex:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1544]  // sel reloadSections:withRowAnimation:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #100
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1a7ff8 CLDStreakSettingsViewController -toggleExclusionForRowButton: v24@0:8@16
CLDStreakSettingsViewController_toggleExclusionForRowButton__1a7ff8:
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
	adrp	x8, #2617344
	ldr	x1, [x8, #1424]  // sel filteredEntries
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2600960
	ldr	x22, [x8, #256]  // sel tag
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	x0, #63, L1a8138
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L1a8138
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2621440
	ldr	x0, [x8, #2608]
	adrp	x8, #2596864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #1056]  // sel isExcluded
	mov	x0, x22
	bl	imp_objc_msgSend
	eor	w24, w0, #0x1
	adrp	x8, #2600960
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #1360]  // sel setExcluded:forUID:
	mov	x0, x23
	mov	x2, x24
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2617344
	ldr	x1, [x8, #1400]  // sel refreshTapped
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1a8138:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1a815c CLDStreakSettingsViewController -tableView:didSelectRowAtIndexPath: v32@0:8@16@24
CLDStreakSettingsViewController_tableView_didSelectRowAtIndexPath__1a815c:
	sub	sp, sp, #464
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	mov	x20, x2
	mov	x27, x0
	adrp	x8, #2244608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #2824]  // sel deselectRowAtIndexPath:animated:
	mov	x0, x20
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #2621440
	ldr	x0, [x8, #2608]
	adrp	x8, #2596864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2600960
	ldr	x21, [x8, #2608]  // sel section
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a8208
	adrp	x8, #2600960
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	x0, L1a83ec
L1a8208:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1a8258
	adrp	x8, #2600960
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a82c8
	adrp	x8, #2596864
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x26
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a82c8
	adrp	x8, #2617344
	ldr	x1, [x8, #1560]  // sel presentCustomTextAlert
	b	L1a84b8
L1a8258:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1a82d4
	adrp	x8, #2600960
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	x0, L1a8488
	adrp	x8, #2625536
	ldrsw	x8, [x8, #3968]
	ldr	x9, [x27, x8]
	add	x9, x9, #1
	mov	x10, #7378697629483820646
	movk	x10, #26215
	smulh	x10, x9, x10
	asr	x11, x10, #1
	add	x10, x11, x10, lsr #63
	add	x10, x10, x10, lsl #2
	sub	x9, x9, x10
	str	x9, [x27, x8]
	adrp	x8, #2625536
	ldrsw	x8, [x8, #3956]
	ldr	x0, [x27, x8]
	adrp	x8, #2596864
	ldr	x1, [x8, #3464]  // sel reloadData
	b	L1a84bc
L1a82c8:
	adrp	x8, #2617344
	ldr	x1, [x8, #1568]  // sel presentStickerSelectionSheet
	b	L1a84b8
L1a82d4:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L1a83f8
	adrp	x8, #2617344
	ldr	x1, [x8, #1424]  // sel filteredEntries
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2600960
	ldr	x21, [x8, #2640]  // sel row
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L1a83e0
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #640]  // sel recipientMode
	mov	x0, x26
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a83d8
	adrp	x8, #2617344
	ldr	x1, [x8, #1584]  // sel isExplicitlySelected
	mov	x0, x21
	bl	imp_objc_msgSend
	eor	w23, w0, #0x1
	adrp	x8, #2600960
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #1368]  // sel setExplicitlySelected:forUID:
	mov	x0, x26
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2617344
	ldr	x1, [x8, #1400]  // sel refreshTapped
	mov	x0, x27
	bl	imp_objc_msgSend
L1a83d8:
	mov	x0, x21
L1a83dc:
	bl	imp_objc_release
L1a83e0:
	mov	x0, x22
	bl	imp_objc_release
	b	L1a84c0
L1a83ec:
	adrp	x8, #2617344
	ldr	x1, [x8, #1552]  // sel presentTimePickerModal
	b	L1a84b8
L1a83f8:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.ne	L1a84c0
	adrp	x8, #2600960
	ldr	x21, [x8, #2640]  // sel row
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a8508
	adrp	x8, #2617344
	ldr	x1, [x8, #1168]  // sel dryRunTestMode
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2244608
	ldr	x8, [x8, #768]
	str	x8, [sp, #184]
	nop
	ldr	d0, #754164
	adr	x8, #1188
	nop
	adrp	x9, #2326528
	add	x9, x9, #3296
	str	d0, [sp, #192]
	stp	x8, x9, [sp, #200]
	str	x27, [sp, #216]
	adrp	x8, #2617344
	ldr	x1, [x8, #1112]  // sel runScheduledPassIsManual:dryRun:completion:
	add	x4, sp, #184
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1a84c0
L1a8488:
	adrp	x8, #2617344
	ldr	x1, [x8, #640]  // sel recipientMode
	mov	x0, x26
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, eq
	adrp	x8, #2617344
	ldr	x1, [x8, #1576]  // sel setRecipientMode:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2617344
	ldr	x1, [x8, #1400]  // sel refreshTapped
L1a84b8:
	mov	x0, x27
L1a84bc:
	bl	imp_objc_msgSend
L1a84c0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2244608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a88f0
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	add	sp, sp, #464
	ret
L1a8508:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1a874c
	stp	x27, x26, [sp, #24]
	str	x25, [sp, #40]
	adrp	x8, #2617344
	ldr	x1, [x8, #1592]  // sel runSelfTestVerificationScenarios
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2621440
	ldr	x0, [x8, #2880]
	adrp	x8, #2600960
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2596864
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #224
	stp	x1, x0, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a866c
	mov	x25, x0
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x27, #2449408  // str "detail"
	add	x27, x27, #3136
	adrp	x28, #2453504  // str "\u2713 %@\n%@\n\n"
	add	x28, x28, #3040
L1a85b0:
	mov	x22, #0
	adrp	x8, #2600960
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x21, [x8, #424]
L1a85c4:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1a85dc
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L1a85dc:
	ldr	x8, [sp, #120]
	ldr	x20, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x24
	adrp	x2, #2449408  // str "scenario"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stp	x19, x0, [sp]
	mov	x0, x26
	mov	x1, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x25
	b.lo	L1a85c4
	add	x2, sp, #112
	add	x3, sp, #224
	ldp	x1, x0, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1a85b0
L1a866c:
	ldr	x21, [sp, #56]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x0, [x8, #24]
	adrp	x8, #2613248
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	adrp	x2, #2453504  // str "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 11 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0435\u0432"
	add	x2, x2, #3072
	mov	x3, x26
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x0, [x8, #32]
	adrp	x8, #2613248
	ldr	x1, [x8, #896]  // sel actionWithTitle:style:handler:
	adrp	x2, #2359296  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x2, x2, #2816
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #904]  // sel addAction:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2596864
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	ldr	x20, [sp, #24]
	mov	x0, x20
	mov	x2, x19
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	adrp	x8, #2625536
	ldrsw	x8, [x8, #3956]
	ldr	x0, [x20, x8]
	adrp	x8, #2596864
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x26, x25, [sp, #32]
	b	L1a84c0
L1a874c:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1a84c0
	adrp	x8, #2609152
	ldr	x1, [x8, #1144]  // sel journalLines
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2342912  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x19, [x8, #24]
	adrp	x8, #2596864
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2453504  // str "\u0416\u0443\u0440\u043d\u0430\u043b \u043f\u0443\u0441\u0442"
	add	x8, x8, #3008
	cmp	x0, #0
	csel	x3, x8, x22, eq
	adrp	x8, #2613248
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	adrp	x2, #2453504  // str "\u0416\u0443\u0440\u043d\u0430\u043b \u0410\u0432\u0442\u043e \u043e\u0433\u043e\u043d\u044c\u043a\u0430"
	add	x2, x2, #3104
	mov	x0, x19
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x24, #2625536
	ldr	x19, [x24, #32]
	adrp	x8, #2244608
	ldr	x8, [x8, #768]
	str	x8, [sp, #64]
	nop
	ldr	d0, #753204
	str	d0, [sp, #72]
	adr	x8, #240
	nop
	adrp	x9, #2318336
	add	x9, x9, #2488
	stp	x8, x9, [sp, #80]
	mov	x0, x26
	bl	imp_objc_retain
	stp	x0, x27, [sp, #96]
	adrp	x8, #2613248
	ldr	x20, [x8, #896]  // sel actionWithTitle:style:handler:
	adrp	x2, #2453504  // str "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c"
	add	x2, x2, #3136
	add	x4, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2613248
	ldr	x21, [x8, #904]  // sel addAction:
	mov	x0, x23
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, #32]
	adrp	x2, #2359296  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x2, x2, #2816
	mov	x1, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2596864
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x27
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x23
	b	L1a83dc
L1a88f0:
	bl	imp___stack_chk_fail

// @function 1a8948 CLDStreakSettingsViewController -presentTimePickerModal v16@0:8
CLDStreakSettingsViewController_presentTimePickerModal_1a8948:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x20, [x8, #24]
	adrp	x8, #2621440
	ldr	x22, [x8, #2632]
	adrp	x25, #2621440
	ldr	x0, [x25, #2608]
	adrp	x8, #2596864
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #1464]  // sel formattedTimeZoneInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2453504  // str "\u0427\u0430\u0441\u043e\u0432\u043e\u0439 \u043f\u043e\u044f\u0441: %@\n\n\n\n\n\n\n\n"
	add	x2, x2, #3200
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	adrp	x2, #2453504  // str "\u0415\u0436\u0435\u0434\u043d\u0435\u0432\u043d\u043e\u0435 \u0432\u0440\u0435\u043c\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438"
	add	x2, x2, #3168
	mov	x0, x20
	mov	x3, x22
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x0, [x8, #3672]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #2596864
	ldr	x22, [x8, #3176]  // sel view
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #-20.00000000
	fadd	d2, d2, d0
	adrp	x8, #2596864
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4632233691727265792
	fmov	d1, x8
	mov	x8, #4639833516098453504
	fmov	d3, x8
	fmov	d0, xzr
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2605056
	ldr	x1, [x8, #2576]  // sel setDatePickerMode:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2605056
	ldr	x1, [x8, #2584]  // sel setPreferredDatePickerStyle:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2608]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #1288]  // sel todayScheduledDate
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x21, L1a8b0c
	adrp	x8, #2605056
	ldr	x1, [x8, #2640]  // sel setDate:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
L1a8b0c:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x26, #2625536
	ldr	x24, [x26, #32]
	adrp	x8, #2244608
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #752364
	str	d0, [sp, #24]
	adr	x8, #268
	nop
	adrp	x9, #2318336
	add	x9, x9, #2488
	stp	x8, x9, [sp, #32]
	stp	x23, x19, [sp, #48]
	adrp	x8, #2613248
	ldr	x25, [x8, #896]  // sel actionWithTitle:style:handler:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x2, #2453504  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0432\u0440\u0435\u043c\u044f"
	add	x2, x2, #3232
	add	x4, sp, #16
	mov	x0, x24
	mov	x1, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2613248
	ldr	x24, [x8, #904]  // sel addAction:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x26, #32]
	adrp	x2, #2351104  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x2, x2, #672
	mov	x1, x25
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2596864
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret

// @function 1a8d94 CLDStreakSettingsViewController -presentCustomTextAlert v16@0:8
CLDStreakSettingsViewController_presentCustomTextAlert_1a8d94:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x0, [x8, #24]
	adrp	x8, #2613248
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	adrp	x2, #2453504  // str "\u0422\u0435\u043a\u0441\u0442 \u0434\u043b\u044f \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0438\u044f \u0441\u0435\u0440\u0438\u0438"
	add	x2, x2, #3264
	adrp	x3, #2453504  // str "\u041c\u043e\u0436\u043d\u043e \u0443\u043a\u0430\u0437\u0430\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u043e\u0432 \u0447\u0435\u0440\u0435\u0437 \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u044c\u043d\u0443\u044e \u0447\u0435\u0440\u0442\u0443 |"
	add	x3, x3, #3296
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #4040]  // sel addTextFieldWithConfigurationHandler:
	adrp	x2, #2326528
	add	x2, x2, #3344
	bl	imp_objc_msgSend
	adrp	x24, #2625536
	ldr	x21, [x24, #32]
	adrp	x8, #2244608
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #751664
	str	d0, [sp, #8]
	adr	x8, #424
	nop
	adrp	x9, #2318336
	add	x9, x9, #2488
	stp	x8, x9, [sp, #16]
	stp	x20, x19, [sp, #32]
	adrp	x8, #2613248
	ldr	x22, [x8, #896]  // sel actionWithTitle:style:handler:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x2, #2437120  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x2, x2, #256
	mov	x4, sp
	mov	x0, x21
	mov	x1, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2613248
	ldr	x23, [x8, #904]  // sel addAction:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #32]
	adrp	x2, #2351104  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x2, x2, #672
	mov	x1, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2596864
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 1a90b0 CLDStreakSettingsViewController -presentStickerSelectionSheet v16@0:8
CLDStreakSettingsViewController_presentStickerSelectionSheet_1a90b0:
	sub	sp, sp, #480
	stp	d9, d8, [sp, #368]
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	str	x0, [sp, #48]
	adrp	x8, #2240512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2617344
	ldr	x0, [x8, #2608]
	adrp	x8, #2592768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #824]  // sel availableStickers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x20, [x8, #24]
	adrp	x8, #2592768
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2449408  // str "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0438\u0439 \u0441\u0442\u0438\u043a\u0435\u0440 TikTok \u0434\u043b\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u0447\u0435\u0440\u0435\u0437 AWEIMStickerMessage:"
	add	x8, x8, #3392
	adrp	x9, #2449408  // str "\u0412 \u0442\u0435\u043a\u0443\u0449\u0435\u0439 \u0441\u0435\u0441\u0441\u0438\u0438 TikTok \u0441\u0442\u0438\u043a\u0435\u0440\u044b \u0435\u0449\u0451 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u044b \u0432 \u043a\u044d\u0448. \u0412\u044b \u043c\u043e\u0436\u0435\u0442\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c\u0441\u044f \u043d\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0443 \u0442\u0435\u043a\u0441\u0442\u0430 \u0438\u043b\u0438 \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0441\u0442\u0438\u043a\u0435\u0440\u044b \u0432 \u043b\u044e\u0431\u043e\u043c \u0447\u0430\u0442\u0435 TikTok."
	add	x9, x9, #3424
	cmp	x0, #0
	csel	x3, x9, x8, eq
	adrp	x8, #2609152
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	adrp	x2, #2449408  // str "\u0412\u044b\u0431\u043e\u0440 \u0441\u0442\u0438\u043a\u0435\u0440\u0430 TikTok"
	add	x2, x2, #3360
	mov	x0, x20
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2592768
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	add	x3, sp, #224
	stp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #749568
	cbz	x0, L1a9320
	mov	x25, x0
	ldr	x8, [sp, #176]
	ldr	x22, [x8]
	ldr	d8, [x9, #1600]
L1a91c8:
	mov	x23, #0
	adrp	x8, #2592768
	ldr	x27, [x8, #3568]  // sel displayName
	nop
	ldr	x28, [x8, #3496]
	adrp	x8, #2596864
	ldr	x24, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #2609152
	ldr	x9, [x8, #896]  // sel actionWithTitle:style:handler:
	nop
	ldr	x8, [x8, #904]
	stp	x9, x8, [sp, #56]
L1a91f8:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1a9210
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L1a9210:
	ldr	x8, [sp, #168]
	ldr	x21, [x8, x23, lsl #3]
	adrp	x8, #2617344
	ldr	x19, [x8, #2632]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stp	x26, x0, [sp]
	mov	x0, x19
	mov	x1, x24
	adrp	x2, #2445312  // str "%@ (%@)"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x0, [x8, #32]
	adrp	x8, #2240512
	ldr	x8, [x8, #768]
	str	x8, [sp, #112]
	str	d8, [sp, #120]
	adr	x9, #464
	nop
	adrp	x8, #2314240
	add	x8, x8, #2488
	stp	x9, x8, [sp, #128]
	ldp	x8, x1, [sp, #48]
	stp	x21, x8, [sp, #144]
	add	x4, sp, #112
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L1a91f8
	add	x2, sp, #160
	add	x3, sp, #224
	ldp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1a91c8
	b	L1a9334
L1a9320:
	adrp	x8, #2609152
	ldr	x9, [x8, #896]  // sel actionWithTitle:style:handler:
	nop
	ldr	x8, [x8, #904]
	stp	x9, x8, [sp, #56]
L1a9334:
	ldr	x22, [sp, #32]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x23, #2621440
	ldr	x0, [x23, #32]
	adrp	x8, #2240512
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	nop
	ldr	d0, #750312
	adr	x8, #484
	nop
	str	d0, [sp, #80]
	adrp	x9, #2322432
	add	x9, x9, #3376
	stp	x8, x9, [sp, #88]
	ldp	x20, x25, [sp, #48]
	str	x20, [sp, #104]
	adrp	x2, #2449408  // str "\u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c\u0441\u044f \u043d\u0430 \u0441\u0432\u043e\u0439 \u0442\u0435\u043a\u0441\u0442"
	add	x2, x2, #3456
	add	x4, sp, #72
	mov	x1, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x21, [sp, #40]
	mov	x0, x21
	ldr	x24, [sp, #64]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #32]
	adrp	x2, #2347008  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x2, x2, #672
	mov	x1, x25
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2592768
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x20
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2240512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a9468
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	ldp	d9, d8, [sp, #368]
	add	sp, sp, #480
	ret
L1a9468:
	bl	imp___stack_chk_fail

// @function 1a95ac CLDStreakSettingsViewController -.cxx_destruct v16@0:8
CLDStreakSettingsViewController__cxx_destruct_1a95ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2621440
	ldrsw	x8, [x8, #3960]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2621440
	ldrsw	x8, [x8, #3956]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
