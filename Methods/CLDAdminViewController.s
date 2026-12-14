// @function 27a2c CLDAdminViewController -init @16@0:8
CLDAdminViewController_init_27a2c:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4202496
	ldr	x8, [x8, #1216]
	stp	x0, x8, [sp]
	adrp	x8, #4177920
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x0, sp
	mov	w2, #2
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 27a64 CLDAdminViewController -searching B16@0:8
CLDAdminViewController_searching_27a64:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1876]
	ldr	x0, [x0, x8]
	adrp	x8, #4177920
	ldr	x1, [x8, #2984]  // sel searchBar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w21, ne
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 27ae8 CLDAdminViewController -viewDidLoad v16@0:8
CLDAdminViewController_viewDidLoad_27ae8:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x8, [x8, #1216]
	stp	x0, x8, [sp]
	adrp	x8, #4173824
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4198400
	ldr	x0, [x8, #2640]
	adrp	x8, #4173824
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3928064  // str "\u0410\u0434\u043c\u0438\u043d-\u043f\u0430\u043d\u0435\u043b\u044c"
	add	x0, x0, #1216
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x1, [x8, #3112]  // sel bg
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4177920
	ldr	x22, [x8, #2384]  // sel tableView
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x1, [x8, #2392]  // sel hairline
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2400]  // sel setSeparatorColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2448]  // sel setKeyboardDismissMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2992]  // sel setAllowsMultipleSelectionDuringEditing:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3000]  // sel setEstimatedRowHeight:
	mov	x8, #4634204016564240384
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x0, [x8, #3256]
	bl	imp_objc_alloc
	adrp	x8, #4177920
	ldr	x1, [x8, #3008]  // sel initWithSearchResultsController:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4202496
	ldrsw	x25, [x8, #1876]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	adrp	x8, #4177920
	ldr	x1, [x8, #3016]  // sel setSearchResultsUpdater:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #4177920
	ldr	x1, [x8, #3024]  // sel setObscuresBackgroundDuringPresentation:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #3928064  // str "@\u043d\u0438\u043a, \u0438\u043c\u044f, UID \u0438\u043b\u0438 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #1248
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x25]
	adrp	x8, #4177920
	ldr	x23, [x8, #2984]  // sel searchBar
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [x19, x25]
	adrp	x8, #4177920
	ldr	x23, [x8, #3048]  // sel navigationItem
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3056]  // sel setSearchController:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3064]  // sel setHidesSearchBarWhenScrolling:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x1, [x8, #3072]  // sel setDefinesPresentationContext:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4198400
	ldr	x0, [x8, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3928064  // str "admin.sort"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1880]
	str	x0, [x19, x8]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x1, [x8, #3080]  // sel updateBarButtons
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4198400
	ldr	x0, [x8, #3264]
	adrp	x8, #4173824
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4177920
	ldr	x1, [x8, #3088]  // sel setRefreshControl:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x1, [x8, #3096]  // sel refreshControl
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4177920
	ldr	x3, [x8, #3104]  // sel pullRefresh
	nop
	ldr	x1, [x8, #80]
	mov	x2, x19
	mov	w4, #4096
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret

// @function 27f50 CLDAdminViewController -viewWillAppear: v20@0:8B16
CLDAdminViewController_viewWillAppear__27f50:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x8, [x8, #1216]
	stp	x0, x8, [sp]
	adrp	x8, #4177920
	ldr	x1, [x8, #3112]  // sel viewWillAppear:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4173824
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 27fa0 CLDAdminViewController -viewWillDisappear: v20@0:8B16
CLDAdminViewController_viewWillDisappear__27fa0:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4202496
	ldr	x8, [x8, #1216]
	stp	x0, x8, [sp]
	adrp	x8, #4177920
	ldr	x1, [x8, #2120]  // sel viewWillDisappear:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4177920
	ldr	x1, [x8, #3120]  // sel isEditing
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L28000
	adrp	x8, #4177920
	ldr	x1, [x8, #3128]  // sel setEditing:animated:
	mov	x0, x20
	mov	w2, #0
	mov	w3, #0
	bl	imp_objc_msgSend
L28000:
	adrp	x8, #4173824
	ldr	x1, [x8, #2920]  // sel navigationController
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3136]  // sel setToolbarHidden:animated:
	mov	w2, #1
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 28048 CLDAdminViewController -pullRefresh v16@0:8
CLDAdminViewController_pullRefresh_28048:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x0, [x8, #2928]
	adrp	x8, #4169728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3144]  // sel refreshShared
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #35840
	movk	w1, #18310, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #3817472
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2326528
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #92
	nop
	adrp	x9, #3817472
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	sub	x1, x29, #24
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #3817472
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x19
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 281a4 CLDAdminViewController -updateBarButtons v16@0:8
CLDAdminViewController_updateBarButtons_281a4:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #3817472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x0, #3923968  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043d\u043e\u0432\u044b\u0435"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #136]
	adrp	x0, #3923968  // str "\u041f\u043e \u0438\u043c\u0435\u043d\u0438"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
	adrp	x0, #3923968  // str "\u041f\u043e \u0447\u0438\u0441\u043b\u0443 \u0431\u0435\u0439\u0434\u0436\u0435\u0439"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #152]
	adrp	x8, #4194304
	ldr	x0, [x8, #2592]
	adrp	x8, #4169728
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #136
	str	x1, [sp, #8]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x0, [x8, #2784]
	adrp	x8, #4169728
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x0, x19, [sp, #16]
	add	x0, sp, #88
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x24, #0
	adrp	x8, #4169728
	ldr	x25, [x8, #3520]  // sel count
	nop
	ldr	x26, [x8, #3632]
	add	x8, sp, #40
	add	x23, x8, #32
	adrp	x8, #4173824
	ldr	x27, [x8, #3168]  // sel actionWithTitle:image:identifier:handler:
	nop
	ldr	x28, [x8, #3176]
	adrp	x8, #4169728
	ldr	x22, [x8, #3936]  // sel addObject:
	adrp	x8, #2326528
	ldr	d8, [x8, #1600]
	adrp	x19, #3821568
	add	x19, x19, #736
L282e4:
	ldr	x0, [sp, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.hs	L283c4
	adrp	x8, #4194304
	ldr	x21, [x8, #3144]
	ldr	x0, [sp, #32]
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3817472
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	str	d8, [sp, #48]
	adr	x8, #1068
	nop
	stp	x8, x19, [sp, #56]
	add	x1, sp, #88
	mov	x0, x23
	bl	imp_objc_copyWeak
	str	x24, [sp, #80]
	add	x5, sp, #40
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4198400
	ldrsw	x8, [x8, #1880]
	ldr	x9, [sp, #24]
	ldr	x8, [x9, x8]
	cmp	x24, x8
	cset	w2, eq
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [sp, #16]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x24, x24, #1
	b	L282e4
L283c4:
	adrp	x21, #4194304
	ldr	x0, [x21, #3272]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x27, #4194304
	ldr	x0, [x27, #2664]
	adrp	x8, #4169728
	ldr	x25, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #3923968  // str "arrow.up.arrow.down"
	add	x2, x2, #1408
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4194304
	ldr	x20, [x8, #3280]
	adrp	x0, #3923968  // str "\u0421\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u043a\u0430"
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3184]  // sel menuWithTitle:children:
	mov	x0, x20
	mov	x2, x26
	ldr	x3, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3192]  // sel initWithImage:menu:
	mov	x0, x22
	mov	x2, x24
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x21, #3272]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #4173824
	ldr	x24, [x8, #3120]  // sel isEditing
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L284b8
	adrp	x0, #3915776  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x26, x0
	mov	w28, #0
	mov	w19, #1
	b	L284d0
L284b8:
	adrp	x0, #3923968  // str "\u0412\u044b\u0431\u0440\u0430\u0442\u044c"
	add	x0, x0, #1472
	bl	sub_38ac0
	mov	x26, x0
	mov	w19, #0
	mov	w28, #1
L284d0:
	mov	x0, x26
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #2
	csel	x3, x8, xzr, ne
	adrp	x8, #4173824
	ldr	x5, [x8, #3200]  // sel toggleSelect
	nop
	ldr	x1, [x8, #3208]
	mov	x0, x22
	mov	x2, x20
	ldr	x4, [sp, #24]
	bl	imp_objc_msgSend
	mov	x24, x0
	cbz	w28, L28524
	mov	x0, x26
	bl	imp_objc_release
L28524:
	cbz	w19, L28530
	mov	x0, x26
	bl	imp_objc_release
L28530:
	ldr	x0, [x21, #3272]
	bl	imp_objc_alloc
	mov	x20, x0
	ldr	x0, [x27, #2664]
	adrp	x2, #3923968  // str "ticket"
	add	x2, x2, #1504
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4173824
	ldr	x5, [x8, #3216]  // sel openPromos
	nop
	ldr	x1, [x8, #3224]
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	ldr	x4, [sp, #24]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #3923968  // str "\u041f\u0440\u043e\u043c\u043e\u043a\u043e\u0434\u044b"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x0, [x8, #2928]
	adrp	x8, #4169728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	cbz	w0, L28628
	stp	x24, x23, [sp, #112]
	str	x25, [sp, #128]
	adrp	x8, #4194304
	ldr	x0, [x8, #2592]
	add	x2, sp, #112
	ldr	x1, [sp, #8]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w21, #0
	mov	w19, #1
	b	L28658
L28628:
	stp	x24, x23, [sp, #96]
	adrp	x8, #4194304
	ldr	x0, [x8, #2592]
	add	x2, sp, #96
	ldr	x1, [sp, #8]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w19, #0
	mov	w21, #1
L28658:
	adrp	x8, #4173824
	ldr	x1, [x8, #3048]  // sel navigationItem
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3232]  // sel setRightBarButtonItems:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L28698
	mov	x0, x22
	bl	imp_objc_release
L28698:
	cbz	w19, L286a4
	mov	x0, x22
	bl	imp_objc_release
L286a4:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #88
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3817472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L28718
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
L28718:
	bl	imp___stack_chk_fail
	b	L28730
	b	L28730
	b	L28730
	b	L28738
	b	L28730
L28730:
	mov	x19, x0
	b	L28744
L28738:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
L28744:
	add	x0, sp, #88
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 28840 CLDAdminViewController -openPromos v16@0:8
CLDAdminViewController_openPromos_28840:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4173824
	ldr	x1, [x8, #2920]  // sel navigationController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_32ca4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3240]  // sel pushViewController:animated:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 288a4 CLDAdminViewController -toggleSelect v16@0:8
CLDAdminViewController_toggleSelect_288a4:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #3817472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #4173824
	ldr	x1, [x8, #3120]  // sel isEditing
	bl	imp_objc_msgSend
	mov	x20, x0
	eor	w2, w0, #0x1
	adrp	x8, #4173824
	ldr	x1, [x8, #3128]  // sel setEditing:animated:
	mov	x0, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #4173824
	ldr	x1, [x8, #3080]  // sel updateBarButtons
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w20, #0, L28a44
	adrp	x25, #4194304
	ldr	x0, [x25, #3272]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x0, #3923968  // str "\u0412\u044b\u0434\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #1568
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4173824
	ldr	x5, [x8, #3248]  // sel bulkGrant
	nop
	ldr	x23, [x8, #3208]
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	mov	x3, #0
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #3272]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x0, #3923968  // str "\u0417\u0430\u0431\u0440\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #512
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4173824
	ldr	x5, [x8, #3256]  // sel bulkTake
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	mov	x3, #0
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #3272]
	bl	imp_objc_alloc
	adrp	x8, #4173824
	ldr	x1, [x8, #3264]  // sel initWithBarButtonSystemItem:target:action:
	mov	w2, #5
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x23, x0
	stp	x21, x0, [sp]
	str	x22, [sp, #16]
	adrp	x8, #4194304
	ldr	x0, [x8, #2592]
	adrp	x8, #4169728
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3272]  // sel setToolbarItems:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L28a44:
	adrp	x8, #4173824
	ldr	x1, [x8, #2920]  // sel navigationController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3136]  // sel setToolbarHidden:animated:
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3817472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L28ae0
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L28ae0:
	bl	imp___stack_chk_fail

// @function 28ae4 CLDAdminViewController -reload v16@0:8
CLDAdminViewController_reload_28ae4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #688
	mov	x28, x0
	adrp	x8, #3817472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4194304
	ldr	x0, [x8, #2928]
	adrp	x8, #4169728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4173824
	ldr	x1, [x8, #3280]  // sel allUIDs
	str	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	bl	sub_218fd4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #224
	sub	x3, x29, #224
	str	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L28c34
	mov	x19, x0
	ldr	x8, [sp, #240]
	ldr	x22, [x8]
	adrp	x25, #4169728
	adrp	x26, #4169728
L28bb8:
	mov	x27, #0
	ldr	x20, [x25, #3928]
	ldr	x21, [x26, #3936]
L28bc4:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L28bdc
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L28bdc:
	ldr	x8, [sp, #232]
	ldr	x24, [x8, x27, lsl #3]
	ldr	x0, [sp, #48]
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L28c08
	ldr	x0, [sp, #48]
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
L28c08:
	add	x27, x27, #1
	cmp	x27, x19
	b.lo	L28bc4
	add	x2, sp, #224
	sub	x3, x29, #224
	mov	x0, x23
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L28bb8
L28c34:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4198400
	ldrsw	x8, [x8, #1884]
	str	x28, [sp]
	add	x19, x28, x8
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_storeStrong
	adrp	x8, #4194304
	ldr	x0, [x8, #2912]
	adrp	x8, #4173824
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	ldr	x0, [x19]
	bl	imp_objc_retain
	add	x2, sp, #160
	add	x3, sp, #416
	str	x0, [sp, #8]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	cbz	x0, L28e54
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	ldr	x27, [sp, #80]
L28cbc:
	mov	x19, #0
	adrp	x8, #4173824
	ldr	x8, [x8, #3288]  // sel badgesForUID:
	str	x8, [sp, #32]
L28ccc:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	ldr	x9, [sp, #16]
	cmp	x8, x9
	b.eq	L28ce8
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L28ce8:
	ldr	x8, [sp, #168]
	str	x19, [sp, #56]
	ldr	x2, [x8, x19, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	ldp	x0, x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #96
	add	x3, sp, #288
	str	x0, [sp, #72]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L28e18
	mov	x28, x0
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	str	x8, [sp, #88]
L28d3c:
	mov	x23, #0
	adrp	x8, #4173824
	ldr	x19, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #4169728
	ldr	x20, [x8, #2824]  // sel integerValue
	adrp	x8, #4173824
	ldr	x24, [x8, #912]  // sel numberWithLong:
	nop
	ldr	x21, [x8, #656]
L28d60:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	L28d7c
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L28d7c:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x23, lsl #3]
	adrp	x8, #4194304
	ldr	x26, [x8, #2576]
	mov	x0, x27
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	add	x2, x0, #1
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	mov	x1, x21
	mov	x2, x26
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x28
	b.lo	L28d60
	add	x2, sp, #96
	add	x3, sp, #288
	ldp	x1, x0, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L28d3c
L28e18:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x19, [sp, #56]
	add	x19, x19, #1
	ldr	x8, [sp, #40]
	cmp	x19, x8
	b.lo	L28ccc
	add	x2, sp, #160
	add	x3, sp, #416
	ldr	x0, [sp, #8]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	cbnz	x0, L28cbc
L28e54:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x19, [x8, #2576]
	bl	sub_218fd4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4173824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #3919872  // str "_rec"
	add	x3, x3, #2880
	ldr	x22, [sp, #80]
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4198400
	ldrsw	x8, [x8, #1888]
	ldr	x21, [sp]
	ldr	x19, [x21, x8]
	str	x22, [x21, x8]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x1, [x8, #3296]  // sel applyFilter
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3817472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L28f58
	add	sp, sp, #688
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L28f58:
	bl	imp___stack_chk_fail

// @function 28f5c CLDAdminViewController -applyFilter v16@0:8
CLDAdminViewController_applyFilter_28f5c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #704
	mov	x23, x0
	adrp	x8, #3817472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4194304
	ldr	x0, [x8, #2928]
	adrp	x8, #4169728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4198400
	ldrsw	x8, [x8, #1876]
	ldr	x0, [x23, x8]
	adrp	x8, #4173824
	ldr	x1, [x8, #2984]  // sel searchBar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3911680  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x21, x8, x0, eq
	adrp	x8, #4194304
	ldr	x0, [x8, #2736]
	adrp	x8, #4169728
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #608]  // sel lowercaseString
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #4169728
	ldr	x1, [x20, #520]  // sel hasPrefix:
	adrp	x2, #3915776  // str "@"
	add	x2, x2, #2912
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	w0, L290e4
	adrp	x8, #4169728
	ldr	x19, [x8, #544]  // sel substringFromIndex:
	ldr	x20, [x20, #520]
	adrp	x21, #3915776  // str "@"
	add	x21, x21, #2912
L290a8:
	mov	x22, x25
	mov	x0, x25
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L290a8
L290e4:
	adrp	x8, #4190208
	ldr	x0, [x8, #2784]
	adrp	x8, #4165632
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #400]
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1884]
	ldr	x0, [x23, x8]
	bl	imp_objc_retain
	adrp	x8, #4165632
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	sub	x3, x29, #224
	str	x0, [sp, #160]
	str	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L29518
	mov	x20, x0
	ldr	x8, [sp, #384]
	ldr	x21, [x8]
	adrp	x8, #4194304
	ldrsw	x22, [x8, #1892]
	stp	x23, x24, [sp, #64]
	stp	x21, x25, [sp, #48]
	str	x22, [sp, #40]
L29164:
	mov	x26, #0
	adrp	x8, #4169728
	ldr	x27, [x8, #3288]  // sel badgesForUID:
	adrp	x8, #4165632
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x10, [x8, #3928]
	nop
	ldr	x8, [x8, #2944]
	stp	x9, x8, [sp, #168]
	adrp	x8, #4169728
	ldr	x9, [x8, #2632]  // sel nameForUID:
	nop
	ldr	x8, [x8, #2624]
	stp	x8, x9, [sp, #112]
	adrp	x8, #4169728
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	nop
	ldr	x8, [x8, #2456]
	stp	x8, x9, [sp, #96]
	adrp	x8, #4169728
	ldr	x8, [x8, #1424]  // sel appendString:
	stp	x8, x10, [sp, #24]
	adrp	x8, #4169728
	ldr	x8, [x8, #536]  // sel rangeOfString:
	str	x8, [sp, #88]
	adrp	x8, #4165632
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #152]
	stp	x27, x20, [sp, #128]
L291dc:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L291f4
	ldr	x0, [sp, #160]
	bl	imp_objc_enumerationMutation
L291f4:
	ldr	x8, [sp, #376]
	ldr	x28, [x8, x26, lsl #3]
	mov	x0, x24
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	ldr	x0, [x23, x22]
	cbz	x0, L29268
	ldr	x1, [sp, #168]
	adrp	x2, #3915776  // str "_rec"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	cbz	w0, L29254
	mov	x0, x28
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbnz	x19, L29268
	b	L294e4
L29254:
	ldr	x2, [x23, x22]
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	w0, L294e4
L29268:
	mov	x0, x25
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cbz	x0, L294d8
	str	x26, [sp, #192]
	adrp	x8, #4190208
	ldr	x19, [x8, #2880]
	mov	x0, x24
	ldr	x1, [sp, #120]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x22, #3907584  // str ""
	add	x22, x22, #2368
	csel	x20, x22, x0, eq
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x8, x22, x0, eq
	stp	x20, x8, [sp, #8]
	str	x28, [sp]
	mov	x0, x19
	ldr	x1, [sp, #104]
	adrp	x2, #3919872  // str "%@ %@ %@"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	mov	x0, x24
	ldr	x1, [sp, #96]
	str	x28, [sp, #184]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #304
	add	x3, sp, #432
	str	x0, [sp, #216]
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L29428
	mov	x23, x0
	ldr	x8, [sp, #320]
	ldr	x25, [x8]
L2935c:
	mov	x28, #0
	adrp	x8, #4169728
	ldr	x26, [x8, #2504]  // sel title
	nop
	ldr	x27, [x8, #2464]
	nop
	ldr	x19, [x8, #424]
L29378:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L29390
	ldr	x0, [sp, #216]
	bl	imp_objc_enumerationMutation
L29390:
	ldr	x8, [sp, #312]
	ldr	x22, [x8, x28, lsl #3]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	adrp	x8, #3907584  // str ""
	add	x8, x8, #2368
	csel	x21, x8, x0, eq
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stp	x21, x0, [sp]
	mov	x0, x20
	mov	x1, x19
	adrp	x2, #3919872  // str " %@ %@"
	add	x2, x2, #1632
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L29378
	add	x2, sp, #304
	add	x3, sp, #432
	ldp	x1, x0, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L2935c
L29428:
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x28, [sp, #184]
	mov	x0, x28
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L29480
	adrp	x0, #3919872  // str " \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #1664
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L29480:
	mov	x0, x20
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #88]
	ldr	x25, [sp, #56]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x21, x8
	ldp	x23, x24, [sp, #64]
	ldp	x27, x20, [sp, #128]
	ldp	x22, x21, [sp, #40]
	ldr	x26, [sp, #192]
	b.eq	L294e4
L294d8:
	ldp	x0, x1, [sp, #144]
	mov	x2, x28
	bl	imp_objc_msgSend
L294e4:
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, x20
	b.lo	L291dc
	add	x2, sp, #368
	sub	x3, x29, #224
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L29164
L29518:
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1880]
	ldr	x8, [x23, x8]
	cmp	x8, #2
	b.eq	L29594
	cmp	x8, #1
	b.ne	L295f4
	adrp	x8, #3813376
	ldr	x8, [x8, #760]
	str	x8, [sp, #264]
	adrp	x8, #2322432
	ldr	d0, [x8, #1776]
	str	d0, [sp, #272]
	adr	x8, #328
	nop
	adrp	x9, #3817472
	add	x9, x9, #784
	stp	x8, x9, [sp, #280]
	add	x8, sp, #264
	add	x19, x8, #32
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #296]
	adrp	x8, #4169728
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	add	x2, sp, #264
	ldr	x0, [sp, #144]
	bl	imp_objc_msgSend
	b	L295ec
L29594:
	adrp	x8, #3813376
	ldr	x8, [x8, #760]
	str	x8, [sp, #224]
	adrp	x8, #2322432
	ldr	d0, [x8, #1776]
	str	d0, [sp, #232]
	adr	x8, #500
	nop
	adrp	x9, #3817472
	add	x9, x9, #784
	stp	x8, x9, [sp, #240]
	add	x8, sp, #224
	add	x19, x8, #32
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #256]
	adrp	x8, #4169728
	ldr	x1, [x8, #3312]  // sel sortWithOptions:usingComparator:
	add	x3, sp, #224
	ldr	x0, [sp, #144]
	mov	w2, #16
	bl	imp_objc_msgSend
L295ec:
	ldr	x0, [x19]
	bl	imp_objc_release
L295f4:
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1896]
	ldr	x19, [x23, x8]
	ldr	x0, [sp, #144]
	str	x0, [x23, x8]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4169728
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3813376
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L29698
	add	sp, sp, #704
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L29698:
	bl	imp___stack_chk_fail

// @function 2986c CLDAdminViewController -updateSearchResultsForSearchController: v24@0:8@16
CLDAdminViewController_updateSearchResultsForSearchController__2986c:
	adrp	x8, #4169728
	ldr	x1, [x8, #3296]  // sel applyFilter
	b	imp_objc_msgSend

// @function 29878 CLDAdminViewController -chipsView @16@0:8
CLDAdminViewController_chipsView_29878:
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
	sub	sp, sp, #720
	mov	x26, x0
	adrp	x8, #3813376
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #4190208
	ldr	x0, [x8, #2640]
	adrp	x8, #4165632
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1900]
	str	x8, [sp, #32]
	ldr	x0, [x26, x8]
	cbz	x0, L2990c
	adrp	x8, #4169728
	ldr	x1, [x8, #232]  // sel contentOffset
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	b	L29918
L2990c:
	adrp	x8, #3813376
	ldr	x8, [x8, #152]
	ldp	d9, d8, [x8]
L29918:
	adrp	x8, #4190208
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4165632
	ldr	x23, [x8, #3008]  // sel bounds
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4165632
	ldr	x22, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4632515166703976448
	fmov	d3, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4190208
	ldr	x0, [x8, #2824]
	bl	imp_objc_alloc
	mov	x20, x0
	mov	x0, x19
	str	x23, [sp, #88]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #4169728
	ldr	x1, [x8, #3320]  // sel setShowsHorizontalScrollIndicator:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4165632
	ldr	x1, [x8, #3032]  // sel addSubview:
	str	x19, [sp, #24]
	mov	x0, x19
	stp	x1, x20, [sp, #72]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4190208
	ldr	x21, [x8, #2784]
	adrp	x8, #3907584  // str ""
	add	x8, x8, #2368
	stur	x8, [x29, #-176]
	adrp	x8, #4190208
	ldr	x22, [x8, #2632]
	adrp	x0, #3919872  // str "\u0412\u0441\u0435 %lu"
	add	x0, x0, #1696
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1884]
	ldr	x0, [x26, x8]
	adrp	x8, #4165632
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #4169728
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x22
	str	x1, [sp, #200]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-168]
	adrp	x8, #4190208
	ldr	x0, [x8, #2592]
	adrp	x8, #4165632
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #176
	str	x1, [sp, #192]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	adrp	x8, #4190208
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4169728
	ldr	x1, [x8, #2480]  // sel catalogIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	add	x3, sp, #560
	str	x19, [sp, #184]
	mov	x0, x19
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4194304
	cbz	x0, L29d28
	mov	x24, x0
	ldr	x8, [sp, #352]
	ldr	x10, [x8]
	ldrsw	x8, [x9, #1888]
	stp	x8, x10, [sp, #240]
L29b58:
	mov	x27, #0
	adrp	x8, #4169728
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #4165632
	ldr	x8, [x8, #2824]  // sel integerValue
	stp	x9, x8, [sp, #256]
	adrp	x8, #4165632
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #176]
	adrp	x8, #4169728
	ldr	x9, [x8, #2496]  // sel badgeForID:
	nop
	ldr	x8, [x8, #2504]
	stp	x8, x9, [sp, #224]
	adrp	x8, #4165632
	ldr	x21, [x8, #3936]  // sel addObject:
L29b98:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #248]
	cmp	x8, x9
	b.eq	L29bb4
	ldr	x0, [sp, #184]
	bl	imp_objc_enumerationMutation
L29bb4:
	ldr	x8, [sp, #344]
	ldr	x25, [x8, x27, lsl #3]
	mov	x28, x26
	ldr	x8, [sp, #240]
	ldr	x0, [x26, x8]
	ldr	x1, [sp, #256]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x26, L29c14
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1892]
	ldr	x0, [x28, x8]
	ldr	x1, [sp, #176]
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L29cf4
L29c14:
	str	x25, [sp, #544]
	adrp	x8, #4190208
	ldr	x19, [x8, #2632]
	nop
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #232]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x8, x25, x0, eq
	stp	x8, x26, [sp]
	mov	x0, x19
	ldr	x1, [sp, #200]
	adrp	x2, #3919872  // str "%@ %ld"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #552]
	adrp	x8, #4190208
	ldr	x0, [x8, #2592]
	add	x2, sp, #544
	ldr	x1, [sp, #192]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #208]
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L29cf4:
	add	x27, x27, #1
	cmp	x27, x24
	mov	x26, x28
	b.lo	L29b98
	add	x2, sp, #336
	add	x3, sp, #560
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L29b58
	b	L29d3c
L29d28:
	adrp	x8, #4169728
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #4165632
	ldr	x8, [x8, #2824]  // sel integerValue
	stp	x9, x8, [sp, #256]
L29d3c:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	adrp	x8, #4194304
	ldrsw	x20, [x8, #1888]
	ldr	x0, [x26, x20]
	adrp	x23, #3915776  // str "_rec"
	add	x23, x23, #2880
	ldr	x1, [sp, #256]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	cbz	x0, L29d8c
	mov	x0, x21
	bl	imp_objc_release
	ldr	x24, [sp, #208]
	b	L29dc0
L29d8c:
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1892]
	ldr	x0, [x26, x8]
	adrp	x8, #4165632
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3915776  // str "_rec"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x24, [sp, #208]
	tbz	w19, #0, L29e84
L29dc0:
	str	x23, [sp, #528]
	adrp	x8, #4190208
	ldr	x19, [x8, #2632]
	adrp	x0, #3919872  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043d\u044b\u0435 %ld"
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, x20]
	ldr	x1, [sp, #256]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	str	x0, [sp]
	mov	x0, x19
	ldr	x1, [sp, #200]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #536]
	adrp	x8, #4190208
	ldr	x0, [x8, #2592]
	add	x2, sp, #528
	ldr	x1, [sp, #192]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L29e84:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	mov	x0, x24
	bl	imp_objc_retain
	add	x2, sp, #272
	add	x3, sp, #400
	str	x0, [sp, #48]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #256]
	cbz	x0, L2a2f0
	str	d9, [sp, #16]
	mov	v9.16b, v8.16b
	adrp	x8, #3813376
	ldr	x8, [x8, #536]
	ldr	x9, [sp, #288]
	ldr	x9, [x9]
	str	x9, [sp, #64]
	ldr	d10, [x8]
	fmov	d11, #16.00000000
	adrp	x8, #4194304
	ldrsw	x8, [x8, #1892]
	str	x8, [sp, #264]
	fmov	d12, #14.00000000
	fmov	d13, #7.00000000
	fmov	d14, #10.00000000
	fmov	d8, #8.00000000
	mov	v15.16b, v11.16b
L29efc:
	mov	x22, #0
	adrp	x8, #4165632
	ldr	x27, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x9, [x8, #2944]
	nop
	ldr	x8, [x8, #3512]
	str	x8, [sp, #56]
	adrp	x8, #4169728
	ldr	x8, [x8, #48]  // sel buttonWithType:
	stp	x8, x9, [sp, #240]
	adrp	x8, #4169728
	ldr	x9, [x8, #56]  // sel setTitle:forState:
	adrp	x8, #4165632
	ldr	x8, [x8, #3232]  // sel bodyFontOfSize:weight:
	stp	x8, x9, [sp, #224]
	adrp	x8, #4169728
	ldr	x9, [x8, #64]  // sel titleLabel
	adrp	x8, #4165632
	ldr	x8, [x8, #3056]  // sel setFont:
	stp	x8, x9, [sp, #208]
	adrp	x8, #4165632
	ldr	x9, [x8, #3064]  // sel textPrimary
	adrp	x8, #4169728
	ldr	x8, [x8, #112]  // sel setTitleColor:forState:
	stp	x8, x9, [sp, #192]
	adrp	x8, #4165632
	ldr	x9, [x8, #2960]  // sel surface2
	nop
	ldr	x8, [x8, #2976]
	stp	x8, x9, [sp, #176]
	adrp	x8, #4169728
	ldr	x9, [x8, #1176]  // sel accentPillFg
	nop
	ldr	x8, [x8, #1088]
	stp	x8, x9, [sp, #160]
	adrp	x8, #4169728
	ldr	x9, [x8, #1704]  // sel setContentEdgeInsets:
	nop
	ldr	x8, [x8, #3328]
	stp	x8, x9, [sp, #144]
	adrp	x8, #4169728
	ldr	x9, [x8, #3336]  // sel sizeToFit
	adrp	x8, #4165632
	ldr	x8, [x8, #3120]  // sel setFrame:
	stp	x8, x9, [sp, #128]
	adrp	x8, #4165632
	ldr	x9, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #2992]
	stp	x8, x9, [sp, #112]
	adrp	x8, #4169728
	ldr	x8, [x8, #3344]  // sel chipTapped:
	str	x8, [sp, #104]
	adrp	x8, #4169728
	ldr	x21, [x8, #80]  // sel addTarget:action:forControlEvents:
L29fdc:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L29ff8
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
L29ff8:
	ldr	x8, [sp, #280]
	ldr	x23, [x8, x22, lsl #3]
	mov	x0, x23
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbnz	x0, L2a034
	ldr	x8, [sp, #264]
	ldr	x8, [x26, x8]
	cbz	x8, L2a2b8
L2a034:
	ldr	x8, [sp, #264]
	ldr	x19, [x26, x8]
	mov	x0, x23
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x26
	mov	x26, x0
	mov	x0, x19
	ldr	x1, [sp, #56]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
L2a078:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4186112
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #240]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	mov	x1, x27
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	ldr	x1, [sp, #232]
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x20, [sp, #96]
	mov	x0, x20
	ldr	x1, [sp, #224]
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	w24, #0
	ldr	x8, [sp, #200]
	ldr	x9, [sp, #168]
	csel	x1, x9, x8, ne
	ldr	x8, [sp, #184]
	ldr	x9, [sp, #160]
	csel	x19, x9, x8, ne
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	ldr	x1, [sp, #192]
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	ldr	x1, [sp, #176]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #152]
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	ldr	x1, [sp, #144]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x20, [sp, #88]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #4629700416936869888
	fmov	d3, x8
	mov	x0, x28
	ldr	x1, [sp, #128]
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #112]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x21
	mov	x2, x25
	ldr	x3, [sp, #104]
	mov	w4, #64
	bl	imp_objc_msgSend
	ldp	x1, x0, [sp, #72]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	fadd	d0, d2, d8
	fadd	d15, d15, d0
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x8, [sp, #256]
	cmp	x22, x8
	mov	x26, x25
	b.lo	L29fdc
	b	L2a2c4
L2a2b8:
	mov	w24, #1
	mov	x25, x26
	b	L2a078
L2a2c4:
	add	x2, sp, #272
	add	x3, sp, #400
	ldp	x1, x0, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #256]
	cbnz	x0, L29efc
	fadd	d10, d15, d8
	mov	v8.16b, v9.16b
	ldr	d9, [sp, #16]
	b	L2a2f4
L2a2f0:
	fmov	d10, #24.00000000
L2a2f4:
	ldr	x21, [sp, #48]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	x8, #4632515166703976448
	fmov	d1, x8
	ldr	x20, [sp, #80]
	mov	x0, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #4165632
	ldr	x1, [x8, #168]  // sel contentSize
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	ldr	x19, [sp, #24]
	mov	x0, x19
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	fsub	d0, d10, d2
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fcmp	d9, d0
	fcsel	d0, d9, d0, mi
	adrp	x8, #4165632
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	mov	x0, x20
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [sp, #32]
	ldr	x0, [x26, x8]
	str	x20, [x26, x8]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3809280
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2a3d8
	mov	x0, x19
	add	sp, sp, #720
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
	b	imp_objc_autoreleaseReturnValue
L2a3d8:
	bl	imp___stack_chk_fail

// @function 2a3dc CLDAdminViewController -chipTapped: v24@0:8@16
CLDAdminViewController_chipTapped__2a3dc:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #4186112
	ldr	x21, [x8, #2720]
	adrp	x8, #4161536
	ldr	x22, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x1, [x8, #1864]  // sel accessibilityIdentifier
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x1, xzr, x20, eq
	adrp	x8, #4190208
	ldrsw	x8, [x8, #1892]
	add	x0, x19, x8
	bl	imp_objc_storeStrong
	adrp	x8, #4165632
	ldr	x21, [x8, #2384]  // sel tableView
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #232]  // sel contentOffset
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x1, [x8, #3296]  // sel applyFilter
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4165632
	ldr	x22, [x8, #3360]  // sel adjustedContentInset
	mov	x1, x22
	bl	imp_objc_msgSend
	fneg	d11, d0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #168]  // sel contentSize
	bl	imp_objc_msgSend
	mov	v10.16b, v1.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fsub	d10, d10, d3
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	fadd	d10, d10, d2
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d10, d11
	fcsel	d0, d10, d11, gt
	fcmp	d9, d0
	fcsel	d9, d9, d0, mi
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function 2a63c CLDAdminViewController -compact B16@0:8
CLDAdminViewController_compact_2a63c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #3368]  // sel searching
	bl	imp_objc_msgSend
	tbz	w0, #0, L2a66c
	mov	w0, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L2a66c:
	adrp	x8, #4165632
	ldr	x1, [x8, #3120]  // sel isEditing
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 2a684 CLDAdminViewController -tableView:numberOfRowsInSection: q32@0:8@16q24
CLDAdminViewController_tableView_numberOfRowsInSection__2a684:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x21, #1
	b.eq	L2a6d0
	cbnz	x21, L2a6f0
	adrp	x8, #4165632
	ldr	x1, [x8, #3376]  // sel compact
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L2a714
	mov	x20, #0
	b	L2a748
L2a6d0:
	adrp	x8, #4165632
	ldr	x1, [x8, #3376]  // sel compact
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #5
	csel	x20, xzr, x8, ne
	b	L2a748
L2a6f0:
	adrp	x8, #4190208
	ldrsw	x8, [x8, #1896]
	ldr	x0, [x20, x8]
	adrp	x8, #4161536
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #1
	csinc	x20, x0, xzr, gt
	b	L2a748
L2a714:
	adrp	x8, #4165632
	ldr	x1, [x8, #3384]  // sel quickRows
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
L2a748:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2a764 CLDAdminViewController -quickRows @16@0:8
CLDAdminViewController_quickRows_2a764:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	adrp	x8, #3809280
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #4186112
	ldr	x0, [x8, #2784]
	adrp	x8, #4161536
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x27, #4186112
	ldr	x0, [x27, #2928]
	adrp	x8, #4161536
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #3392]  // sel lastViewed
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4165632
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x22, #3907584  // str "uid"
	add	x22, x22, #2048
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	adrp	x28, #4186112
	cbz	x23, L2a8a8
	adrp	x2, #3915776  // str "name"
	add	x2, x2, #1792
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L2a8bc
	adrp	x2, #3915776  // str "name"
	add	x2, x2, #1792
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4161536
	ldr	x24, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3911680  // str "@"
	add	x0, x0, #2912
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	b	L2a8e4
L2a8a8:
	adrp	x8, #4161536
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x24, [x8, #3936]
	b	L2a9a8
L2a8bc:
	adrp	x2, #3907584  // str "uid"
	add	x2, x2, #2048
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4161536
	ldr	x24, [x8, #3912]  // sel stringByAppendingString:
L2a8e4:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3915776  // str "seen"
	add	x8, x8, #1824
	str	x8, [sp, #80]
	adrp	x0, #3915776  // str "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0439: "
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3915776  // str "person.crop.circle.badge.plus"
	add	x8, x8, #1888
	stp	x0, x8, [sp, #88]
	ldr	x0, [x28, #2592]
	adrp	x8, #4161536
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x28
	mov	x28, x0
	adrp	x8, #4161536
	ldr	x24, [x8, #3936]  // sel addObject:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x28, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x27, #4186112
	adrp	x22, #3907584  // str "uid"
	add	x22, x22, #2048
L2a9a8:
	adrp	x8, #3915776  // str "user"
	add	x8, x8, #1920
	str	x8, [sp, #56]
	adrp	x0, #3915776  // str "\u041d\u0430\u0439\u0442\u0438 \u043f\u043e @\u044e\u0437\u0435\u0440\u043d\u0435\u0439\u043c\u0443"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3907584  // str "at"
	add	x8, x8, #2720
	stp	x0, x8, [sp, #64]
	ldr	x0, [x28, #2592]
	add	x2, sp, #56
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	str	x22, [sp, #32]
	adrp	x0, #3915776  // str "\u041d\u0430\u0439\u0442\u0438 \u0438\u043b\u0438 \u0434\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043f\u043e UID"
	add	x0, x0, #1984
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3911680  // str "number"
	add	x8, x8, #3360
	stp	x0, x8, [sp, #40]
	ldr	x0, [x28, #2592]
	add	x2, sp, #32
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L2ab3c
	adrp	x8, #3915776  // str "me"
	add	x8, x8, #2016
	str	x8, [sp, #8]
	adrp	x0, #3915776  // str "\u041c\u043e\u0439 \u0430\u043a\u043a\u0430\u0443\u043d\u0442"
	add	x0, x0, #2048
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3915776  // str "person.crop.circle"
	add	x8, x8, #2080
	stp	x0, x8, [sp, #16]
	ldr	x0, [x28, #2592]
	add	x2, sp, #8
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L2ab3c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3809280
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2ab88
	mov	x0, x19
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	b	imp_objc_autoreleaseReturnValue
L2ab88:
	bl	imp___stack_chk_fail

// @function 2ab8c CLDAdminViewController -tableView:titleForHeaderInSection: @32@0:8@16q24
CLDAdminViewController_tableView_titleForHeaderInSection__2ab8c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x21, #1
	b.eq	L2abe4
	cbnz	x21, L2abf8
	adrp	x8, #4165632
	ldr	x1, [x8, #3376]  // sel compact
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2abf8
	adrp	x0, #3915776  // str "\u0411\u044b\u0441\u0442\u0440\u043e"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	b	L2ac10
L2abe4:
	adrp	x8, #4165632
	ldr	x1, [x8, #3376]  // sel compact
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L2ac00
L2abf8:
	mov	x20, #0
	b	L2ac18
L2ac00:
	adrp	x0, #3915776  // str "\u0421\u0435\u0440\u0432\u0435\u0440"
	add	x0, x0, #2144
	bl	sub_38ac0
	mov	x29, x29
L2ac10:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L2ac18:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 2ac34 CLDAdminViewController -tableView:viewForHeaderInSection: @32@0:8@16q24
CLDAdminViewController_tableView_viewForHeaderInSection__2ac34:
	cmp	x3, #2
	b.ne	L2ac64
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4165632
	ldr	x1, [x8, #3400]  // sel chipsView
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp], #16
	ret
L2ac64:
	mov	x0, #0
	ret

// @function 2ac6c CLDAdminViewController -tableView:heightForHeaderInSection: d32@0:8@16q24
CLDAdminViewController_tableView_heightForHeaderInSection__2ac6c:
	cmp	x3, #2
	b.ne	L2ac80
	mov	x8, #4632515166703976448
	fmov	d0, x8
	ret
L2ac80:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4165632
	ldr	x1, [x8, #3376]  // sel compact
	bl	imp_objc_msgSend
	adrp	x8, #3809280
	ldr	x8, [x8, #632]
	ldr	d0, [x8]
	cmp	w0, #0
	mov	x8, #4503599627370496
	fmov	d1, x8
	fcsel	d0, d1, d0, ne
	ldp	x29, x30, [sp], #16
	ret

// @function 2acb8 CLDAdminViewController -tableView:heightForFooterInSection: d32@0:8@16q24
CLDAdminViewController_tableView_heightForFooterInSection__2acb8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x3
	adrp	x8, #4165632
	ldr	x1, [x8, #3376]  // sel compact
	bl	imp_objc_msgSend
	cmp	x19, #2
	cset	w8, lt
	adrp	x9, #3809280
	ldr	x9, [x9, #632]
	ldr	d0, [x9]
	tst	w8, w0
	mov	x8, #4503599627370496
	fmov	d1, x8
	fcsel	d0, d1, d0, ne
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 2ad04 CLDAdminViewController -tableView:titleForFooterInSection: @32@0:8@16q24
CLDAdminViewController_tableView_titleForFooterInSection__2ad04:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	cmp	x3, #2
	b.ne	L2adbc
	mov	x19, x0
	adrp	x8, #4190208
	ldrsw	x23, [x8, #1896]
	ldr	x0, [x0, x23]
	adrp	x8, #4161536
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L2adbc
	adrp	x8, #4186112
	ldr	x21, [x8, #2632]
	adrp	x0, #3915776  // str "\u041f\u043e\u043a\u0430\u0437\u0430\u043d\u043e: %lu \u0438\u0437 %lu"
	add	x0, x0, #2176
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x23]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #4190208
	ldrsw	x8, [x8, #1884]
	ldr	x0, [x19, x8]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4165632
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x23, x0, [sp]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L2adc0
L2adbc:
	mov	x19, #0
L2adc0:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 2addc CLDAdminViewController -plainCell:style: @32@0:8@16q24
CLDAdminViewController_plainCell_style__2addc:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x3
	mov	x21, x2
	adrp	x8, #4186112
	ldr	x19, [x8, #2632]
	adrp	x8, #4165632
	ldr	x22, [x8, #352]  // sel stringWithFormat:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	str	x20, [sp]
	adrp	x2, #3915776  // str "p%ld"
	add	x2, x2, #2208
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4165632
	ldr	x1, [x8, #2544]  // sel dequeueReusableCellWithIdentifier:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L2ae7c
	mov	x0, x21
	bl	imp_objc_retain
	b	L2ae9c
L2ae7c:
	adrp	x8, #4186112
	ldr	x0, [x8, #3064]
	bl	imp_objc_alloc
	adrp	x8, #4165632
	ldr	x1, [x8, #2552]  // sel initWithStyle:reuseIdentifier:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L2ae9c:
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4186112
	ldr	x0, [x8, #2640]
	adrp	x8, #4161536
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3208]  // sel surface
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4165632
	ldr	x22, [x8, #2560]  // sel textLabel
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4161536
	ldr	x24, [x8, #3072]  // sel setTextColor:
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3809280
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4161536
	ldr	x25, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4161536
	ldr	x26, [x8, #3056]  // sel setFont:
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4165632
	ldr	x23, [x8, #2568]  // sel detailTextLabel
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3805184
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #13.00000000
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4161536
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 2b190 CLDAdminViewController -tableView:cellForRowAtIndexPath: @32@0:8@16@24
CLDAdminViewController_tableView_cellForRowAtIndexPath__2b190:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x19, x3
	mov	x24, x0
	adrp	x8, #3805184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4182016
	ldr	x0, [x8, #2640]
	adrp	x8, #4157440
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4182016
	ldr	x0, [x8, #2928]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4161536
	ldr	x19, [x8, #2608]  // sel section
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L2b3cc
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	str	x28, [sp, #112]
	b.ne	L2b548
	stp	x26, x27, [sp, #96]
	adrp	x8, #4161536
	ldr	x1, [x8, #3408]  // sel plainCell:style:
	mov	x0, x24
	mov	x2, x27
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3911680  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u0437\u043d\u0430\u0447\u043a\u043e\u0432"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-136]
	adrp	x0, #3911680  // str "\u0422\u043e\u043a\u0435\u043d \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-128]
	adrp	x0, #3911680  // str "\u041e\u043f\u0443\u0431\u043b\u0438\u043a\u043e\u0432\u0430\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-120]
	adrp	x0, #3911680  // str "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-112]
	adrp	x0, #3911680  // str "\u042d\u043a\u0441\u043f\u043e\u0440\u0442 JSON"
	add	x0, x0, #2368
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-104]
	adrp	x24, #4182016
	ldr	x0, [x24, #2592]
	adrp	x8, #4157440
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #136
	mov	x1, x27
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3911680  // str "server.rack"
	add	x8, x8, #2400
	adrp	x9, #3911680  // str "key"
	add	x9, x9, #2432
	stp	x8, x9, [sp, #176]
	adrp	x8, #3911680  // str "icloud.and.arrow.up"
	add	x8, x8, #2464
	adrp	x9, #3911680  // str "arrow.clockwise"
	add	x9, x9, #2496
	stp	x8, x9, [sp, #192]
	adrp	x8, #3911680  // str "square.and.arrow.up"
	add	x8, x8, #2528
	str	x8, [sp, #208]
	ldr	x0, [x24, #2592]
	add	x2, sp, #176
	mov	x1, x27
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4161536
	ldr	x26, [x8, #2640]  // sel row
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L2b5dc
	mov	x22, #0
	b	L2be3c
L2b3cc:
	adrp	x8, #4161536
	ldr	x1, [x8, #3384]  // sel quickRows
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4157440
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #3408]  // sel plainCell:style:
	mov	x0, x24
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4182016
	ldr	x22, [x8, #2664]
	mov	x0, x19
	mov	x1, x21
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	L2c3c8
L2b548:
	adrp	x8, #4186112
	ldrsw	x19, [x8, #1896]
	ldr	x0, [x24, x19]
	adrp	x8, #4157440
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L2b61c
	ldr	x19, [x24, x19]
	adrp	x8, #4161536
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2544]  // sel dequeueReusableCellWithIdentifier:
	adrp	x2, #3911680  // str "person"
	add	x2, x2, #2784
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x27, [sp, #104]
	stp	x24, x22, [sp, #24]
	str	x21, [sp, #72]
	cbz	x0, L2b74c
	mov	x0, x19
	bl	imp_objc_retain
	b	L2b770
L2b5dc:
	adrp	x8, #4161536
	ldr	x21, [x8, #3416]  // sel serverURL
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L2be1c
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L2be28
L2b61c:
	mov	x28, x26
	adrp	x8, #4161536
	ldr	x1, [x8, #3408]  // sel plainCell:style:
	mov	x0, x24
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3368]  // sel searching
	mov	x0, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2b668
	adrp	x8, #4186112
	ldrsw	x8, [x8, #1892]
	ldr	x8, [x24, x8]
	cbz	x8, L2c424
L2b668:
	adrp	x0, #3911680  // str "\u041d\u0438\u043a\u043e\u0433\u043e \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c."
	add	x0, x0, #2720
	bl	sub_38ac0
	mov	x19, x0
	mov	w26, #0
	mov	w25, #1
L2b680:
	mov	x0, x19
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x21, [x8, #2560]  // sel textLabel
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	cbz	w26, L2b6d0
	mov	x0, x19
	bl	imp_objc_release
L2b6d0:
	cbz	w25, L2b6dc
	mov	x0, x19
	bl	imp_objc_release
L2b6dc:
	adrp	x8, #4157440
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x26, x28
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L2c0b8
L2b74c:
	adrp	x8, #4182016
	ldr	x0, [x8, #3064]
	bl	imp_objc_alloc
	adrp	x8, #4161536
	ldr	x1, [x8, #2552]  // sel initWithStyle:reuseIdentifier:
	adrp	x3, #3911680  // str "person"
	add	x3, x3, #2784
	mov	w2, #3
	bl	imp_objc_msgSend
L2b770:
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x24, [x8, #2560]  // sel textLabel
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4157440
	ldr	x19, [x8, #3072]  // sel setTextColor:
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3805184
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4157440
	ldr	x21, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4157440
	ldr	x28, [x8, #3056]  // sel setFont:
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x25, [x8, #2568]  // sel detailTextLabel
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3805184
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	fmov	d0, #12.50000000
	str	x26, [sp, #96]
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x25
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
	mov	x0, x23
	str	x25, [sp, #40]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2632]  // sel nameForUID:
	ldr	x28, [sp, #112]
	mov	x0, x28
	ldr	x25, [sp, #32]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2624]  // sel nickForUID:
	mov	x0, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	cbz	x27, L2b9e4
	adrp	x8, #4157440
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3907584  // str "@"
	add	x0, x0, #2912
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w22, #1
	b	L2b9ec
L2b9e4:
	mov	w22, #0
	mov	x19, x25
L2b9ec:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x26, [x8, #3192]  // sel setText:
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L2ba2c
	mov	x0, x19
	bl	imp_objc_release
L2ba2c:
	adrp	x8, #4182016
	ldr	x0, [x8, #2784]
	adrp	x8, #4157440
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2944]  // sel length
	ldr	x24, [sp, #88]
	mov	x0, x24
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	str	x21, [sp, #80]
	cbz	x0, L2bae8
	adrp	x8, #4161536
	ldr	x19, [x8, #608]  // sel lowercaseString
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x21, [sp, #80]
	bl	imp_objc_release
	tbnz	w22, #0, L2bae8
	adrp	x8, #4157440
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
L2bae8:
	str	x27, [sp, #64]
	adrp	x8, #4161536
	ldr	x1, [x8, #3440]  // sel granterSummaryForUID:
	mov	x0, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3448]  // sel lastGrantForUID:
	mov	x0, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x0, x19, [sp, #48]
	adrp	x22, #4182016
	adrp	x27, #4161536
	cbz	x19, L2bbbc
	ldr	x0, [sp, #48]
	cbz	x0, L2bba8
	ldr	x19, [x22, #2632]
	bl	sub_24774
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x27, #352]
	ldr	x8, [sp, #56]
	stp	x8, x0, [sp]
	adrp	x2, #3911680  // str "%@ \u00b7 %@"
	add	x2, x2, #2816
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x21, [sp, #80]
	bl	imp_objc_release
	b	L2bbbc
L2bba8:
	adrp	x8, #4157440
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
L2bbbc:
	mov	x0, x25
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L2bc0c
	adrp	x0, #3911680  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x0, x0, #2848
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L2bc0c:
	mov	x0, x21
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbnz	x0, L2bc30
	adrp	x8, #4157440
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
L2bc30:
	adrp	x8, #4157440
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3911680  // str " \u00b7 "
	add	x2, x2, #2880
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	cmp	x8, #0
	csel	x8, x25, x8, eq
	ldr	x9, [sp, #64]
	cmp	x9, #0
	csel	x0, x8, x9, eq
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x24, #4218880
	ldr	x8, [x24, #3472]
	cbnz	x8, L2bce4
	adrp	x8, #4182016
	ldr	x0, [x8, #2768]
	adrp	x8, #4157440
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x24, #3472]
	str	x0, [x24, #3472]
	mov	x0, x8
	bl	imp_objc_release
L2bce4:
	ldr	x0, [x22, #2632]
	ldr	x1, [x27, #352]
	stp	x26, x25, [sp]
	adrp	x2, #3911680  // str "%@|%@"
	add	x2, x2, #3904
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x24, #3472]
	adrp	x8, #4157440
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L2bd3c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	b	L2c1a8
L2bd3c:
	adrp	x8, #4161536
	ldr	x1, [x8, #3648]  // sel hash
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #4182016
	mov	x9, #11651
	movk	x9, #33496, lsl #16
	movk	x9, #55341, lsl #32
	movk	x9, #11650, lsl #48
	umulh	x9, x0, x9
	lsr	x9, x9, #6
	mov	w10, #360
	msub	x9, x9, x10, x0
	ucvtf	d0, x9
	ldr	x0, [x8, #2696]
	adrp	x8, #2314240
	ldr	d1, [x8, #1680]
	fdiv	d0, d0, d1
	adrp	x8, #4157440
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	adrp	x8, #2314240
	ldr	d1, [x8, #1656]
	nop
	ldr	d2, [x8, #1608]
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x0, x26
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	str	x25, [sp, #40]
	cbz	x0, L2c0c0
	adrp	x8, #4161536
	ldr	x1, [x8, #3656]  // sel rangeOfComposedCharacterSequenceAtIndex:
	mov	x0, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x2, x1
	adrp	x8, #4161536
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3664]  // sel uppercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L2c0c8
L2be1c:
	adrp	x0, #3911680  // str "\u043d\u0435 \u0437\u0430\u0434\u0430\u043d \u2014 \u0437\u043d\u0430\u0447\u043a\u0438 \u0442\u043e\u043b\u044c\u043a\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e"
	add	x0, x0, #2560
	bl	sub_38ac0
L2be28:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
L2be3c:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L2bf2c
	adrp	x8, #4161536
	ldr	x1, [x8, #3424]  // sel hasPublishToken
	mov	x0, x28
	bl	imp_objc_msgSend
	cbz	w0, L2bea8
	adrp	x0, #3911680  // str "\u0430\u0432\u0442\u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u044f: "
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #3432]  // sel publishStatus
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L2bec8
	mov	w24, #0
	mov	x28, x21
	b	L2bee4
L2bea8:
	adrp	x0, #3911680  // str "\u0431\u0435\u0437 \u043d\u0435\u0433\u043e \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u0432\u0438\u0434\u043d\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u0435\u0431\u0435"
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x19, x22
	b	L2bf20
L2bec8:
	adrp	x0, #3911680  // str "\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	w24, #1
L2bee4:
	adrp	x8, #4157440
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x19
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L2bf18
	mov	x0, x28
	bl	imp_objc_release
L2bf18:
	mov	x0, x21
	bl	imp_objc_release
L2bf20:
	mov	x0, x19
	bl	imp_objc_release
	mov	x22, x27
L2bf2c:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L2bf64
	adrp	x0, #3911680  // str "\u043e\u0431\u0449\u0438\u0439 \u0441\u043f\u0438\u0441\u043e\u043a \u0432 \u0431\u0443\u0444\u0435\u0440 \u043e\u0431\u043c\u0435\u043d\u0430"
	add	x0, x0, #2688
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x19
L2bf64:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4157440
	ldr	x19, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x24, [sp, #88]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4157440
	ldr	x28, [x8, #3192]  // sel setText:
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x1, [x8, #2568]  // sel detailTextLabel
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x21, [x8, #2664]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x26, x27, [sp, #96]
L2c0b8:
	ldr	x28, [sp, #112]
	b	L2c3c8
L2c0c0:
	adrp	x28, #3899392  // str "?"
	add	x28, x28, #1152
L2c0c8:
	adrp	x8, #4177920
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #4157440
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	x21, #4630826316843712512
	fmov	d0, x21
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3801088
	ldr	x8, [x8, #760]
	str	x8, [sp, #120]
	adrp	x8, #2310144
	ldr	d0, [x8, #1776]
	str	d0, [sp, #128]
	adr	x8, #9140
	nop
	adrp	x9, #3805184
	add	x9, x9, #976
	stp	x8, x9, [sp, #136]
	stp	x28, x21, [sp, #160]
	ldr	x0, [sp, #32]
	str	x0, [sp, #152]
	adrp	x8, #4157440
	ldr	x21, [x8, #744]  // sel imageWithActions:
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	add	x2, sp, #120
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #3472]
	adrp	x8, #4153344
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x21
	mov	x3, x27
	bl	imp_objc_msgSend
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x28, [sp, #112]
	ldr	x25, [sp, #40]
L2c1a8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #2456]  // sel badgeDefsForUID:
	mov	x0, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x26, [x8, #3456]  // sel accessoryView
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x22, #4177920
	ldr	x0, [x22, #3288]
	adrp	x8, #4153344
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L2c288
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L2c298
L2c288:
	ldr	x0, [x22, #3288]
	adrp	x8, #4153344
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
L2c298:
	mov	x26, x0
	ldr	x27, [sp, #104]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x1, [x8, #3464]  // sel applyBadges:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x21, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L2c2f4
	adrp	x8, #4157440
	ldr	x1, [x8, #3472]  // sel widthForHeight:maxWidth:
	adrp	x8, #2310144
	ldr	d1, [x8, #1592]
	fmov	d0, #20.00000000
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	v2.16b, v0.16b
	b	L2c2f8
L2c2f4:
	fmov	d2, xzr
L2c2f8:
	adrp	x8, #4153344
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d3, #20.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #4157440
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x2, xzr, x26, eq
	adrp	x8, #4157440
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, #0
	cbnz	x0, L2c374
	adrp	x8, #4157440
	ldr	x1, [x8, #3120]  // sel isEditing
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
L2c374:
	adrp	x8, #4157440
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x26, [sp, #96]
L2c3c8:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3801088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2c440
	mov	x0, x23
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L2c424:
	adrp	x0, #3907584  // str "\u041f\u043e\u043a\u0430 \u043d\u0438\u043a\u043e\u043c\u0443 \u043d\u0435 \u0432\u044b\u0434\u0430\u043d\u043e."
	add	x0, x0, #2752
	bl	sub_38ac0
	mov	x19, x0
	mov	w25, #0
	mov	w26, #1
	b	L2b680
L2c440:
	bl	imp___stack_chk_fail

// @function 2c444 CLDAdminViewController -tableView:canEditRowAtIndexPath: B32@0:8@16@24
CLDAdminViewController_tableView_canEditRowAtIndexPath__2c444:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2608]  // sel section
	mov	x0, x3
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L2c490
	adrp	x8, #4182016
	ldrsw	x8, [x8, #1896]
	ldr	x0, [x19, x8]
	adrp	x8, #4153344
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w0, ne
	b	L2c494
L2c490:
	mov	w0, #0
L2c494:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 2c4a0 CLDAdminViewController -tableView:trailingSwipeActionsConfigurationForRowAtIndexPath: @32@0:8@16@24
CLDAdminViewController_tableView_trailingSwipeActionsConfigurationForRowAtIndexPath__2c4a0:
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x3
	mov	x21, x0
	adrp	x8, #3801088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2608]  // sel section
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L2c6bc
	adrp	x8, #4182016
	ldrsw	x24, [x8, #1896]
	ldr	x0, [x21, x24]
	adrp	x8, #4153344
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L2c6bc
	adrp	x8, #4177920
	ldr	x0, [x8, #2928]
	adrp	x8, #4153344
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L2c6bc
	ldr	x22, [x21, x24]
	adrp	x8, #4157440
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x0, sp, #56
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #4177920
	ldr	x23, [x8, #3296]
	adrp	x0, #3907584  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"
	add	x0, x0, #736
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3801088
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2310144
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #364
	nop
	adrp	x9, #3805184
	add	x9, x9, #816
	stp	x8, x9, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x22, x8, #40
	add	x1, sp, #56
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4157440
	ldr	x1, [x8, #3480]  // sel contextualActionWithStyle:title:handler:
	add	x4, sp, #8
	mov	x0, x23
	mov	w2, #1
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x24, [x8, #3304]
	str	x23, [sp, #64]
	nop
	ldr	x0, [x8, #2592]
	adrp	x8, #4153344
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3488]  // sel configurationWithActions:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
	b	L2c6c0
L2c6bc:
	mov	x24, #0
L2c6c0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #3801088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2c708
	mov	x0, x24
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue
L2c708:
	bl	imp___stack_chk_fail
	b	L2c718
	mov	x19, x0
	b	L2c724
L2c718:
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
L2c724:
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2c7e8 CLDAdminViewController -tableView:didSelectRowAtIndexPath: v32@0:8@16@24
CLDAdminViewController_tableView_didSelectRowAtIndexPath__2c7e8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3120]  // sel isEditing
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2cb54
	adrp	x8, #4157440
	ldr	x1, [x8, #2824]  // sel deselectRowAtIndexPath:animated:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #4157440
	ldr	x22, [x8, #2608]  // sel section
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L2c8a0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L2c9dc
	adrp	x8, #4157440
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3528]  // sel serverRow:
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L2cb54
L2c8a0:
	adrp	x8, #4157440
	ldr	x1, [x8, #3384]  // sel quickRows
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4153344
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4153344
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3907584  // str "seen"
	add	x2, x2, #1824
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2ca90
	adrp	x8, #4177920
	ldr	x0, [x8, #2928]
	adrp	x8, #4153344
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3392]  // sel lastViewed
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4157440
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3899392  // str "uid"
	add	x2, x2, #2048
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #3907584  // str "name"
	add	x2, x2, #1792
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3496]  // sel openUID:name:
	mov	x0, x21
	mov	x2, x25
	mov	x3, x23
	bl	imp_objc_msgSend
	b	L2cb34
L2c9dc:
	adrp	x8, #4182016
	ldrsw	x22, [x8, #1896]
	ldr	x0, [x21, x22]
	adrp	x8, #4153344
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L2cb54
	ldr	x22, [x21, x22]
	adrp	x8, #4157440
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4177920
	ldr	x0, [x8, #2928]
	adrp	x8, #4153344
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #2632]  // sel nameForUID:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3496]  // sel openUID:name:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	b	L2cb48
L2ca90:
	adrp	x2, #3907584  // str "me"
	add	x2, x2, #2016
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2cb78
	adrp	x26, #4177920
	ldr	x0, [x26, #2928]
	adrp	x8, #4153344
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x26, #2928]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3496]  // sel openUID:name:
	mov	x0, x21
	mov	x2, x25
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L2cb34:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
L2cb48:
	bl	imp_objc_release
L2cb4c:
	mov	x0, x22
	bl	imp_objc_release
L2cb54:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L2cb78:
	adrp	x2, #3907584  // str "user"
	add	x2, x2, #1920
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2cb9c
	adrp	x8, #4157440
	ldr	x1, [x8, #3512]  // sel askUsername
	b	L2cba4
L2cb9c:
	adrp	x8, #4157440
	ldr	x1, [x8, #3520]  // sel askUID
L2cba4:
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L2cb4c

// @function 2cbb0 CLDAdminViewController -openUID:name: v32@0:8@16@24
CLDAdminViewController_openUID_name__2cbb0:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x3
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L2cce8
	adrp	x8, #4177920
	ldr	x0, [x8, #3312]
	adrp	x8, #4153344
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3536]  // sel setUid:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4153344
	ldr	x1, [x8, #4088]  // sel setName:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	add	x0, sp, #40
	mov	x1, x22
	bl	imp_objc_initWeak
	adrp	x8, #3801088
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2310144
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #216
	nop
	adrp	x9, #3801088
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x23, x8, #32
	add	x1, sp, #40
	mov	x0, x23
	bl	imp_objc_copyWeak
	adrp	x8, #4157440
	ldr	x1, [x8, #3544]  // sel setChanged:
	mov	x2, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4157440
	ldr	x1, [x8, #2920]  // sel navigationController
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4157440
	ldr	x1, [x8, #3240]  // sel pushViewController:animated:
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
L2cce8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	b	L2cd14
L2cd14:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2cd68 CLDAdminViewController -askUsername v16@0:8
CLDAdminViewController_askUsername_2cd68:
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
	adrp	x8, #4177920
	ldr	x20, [x8, #2728]
	adrp	x0, #3907584  // str "@\u044e\u0437\u0435\u0440\u043d\u0435\u0439\u043c"
	add	x0, x0, #2912
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3907584  // str "\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 @nebeesny"
	add	x0, x0, #2944
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3801088
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2310144
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #172
	nop
	adrp	x9, #3805184
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4153344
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
	b	L2ce78
	mov	x19, x0
L2ce78:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2d208 CLDAdminViewController -askUID v16@0:8
CLDAdminViewController_askUID_2d208:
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
	adrp	x8, #4173824
	ldr	x20, [x8, #2728]
	adrp	x0, #3903488  // str "UID \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 TikTok"
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3903488  // str "\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 6912345678901234567"
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2306048
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #172
	nop
	adrp	x9, #3801088
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4149248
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
	b	L2d318
	mov	x19, x0
L2d318:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2d3f0 CLDAdminViewController -serverRow: v24@0:8q16
CLDAdminViewController_serverRow__2d3f0:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x21, x2
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	sub	x0, x29, #120
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4173824
	ldr	x0, [x8, #2928]
	adrp	x8, #4149248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x21, #3
	b.hi	L2d698
	adrp	x8, #2306048
	add	x8, x8, #2245
	adr	x9, #16
	ldrb	w10, [x8, x21]
	add	x9, x9, x10, lsl #2
	br	x9
	adrp	x8, #4173824
	ldr	x21, [x8, #2728]
	adrp	x0, #3903488  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u0437\u043d\u0430\u0447\u043a\u043e\u0432"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3416]  // sel serverURL
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #768]
	str	x8, [sp, #112]
	adrp	x8, #2306048
	ldr	d0, [x8, #1600]
	str	d0, [sp, #120]
	adr	x8, #1028
	nop
	adrp	x9, #3801088
	add	x9, x9, #288
	stp	x8, x9, [sp, #128]
	add	x8, sp, #112
	add	x23, x8, #32
	sub	x1, x29, #120
	mov	x0, x23
	bl	imp_objc_copyWeak
	adrp	x8, #4149248
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	adrp	x4, #3903488  // str "https://skytok.site/badges.json"
	add	x4, x4, #3136
	add	x6, sp, #112
	mov	x0, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, x24
	bl	imp_objc_msgSend
	b	L2d5b8
	adrp	x8, #4173824
	ldr	x21, [x8, #2728]
	adrp	x0, #3903488  // str "\u0422\u043e\u043a\u0435\u043d \u0437\u0430\u043f\u0438\u0441\u0438 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3903488  // str "\u0442\u043e\u043a\u0435\u043d \u0438\u0437 WRITE_TOKENS \u2014 \u043f\u0443\u0441\u0442\u043e, \u0447\u0442\u043e\u0431\u044b \u0443\u0434\u0430\u043b\u0438\u0442\u044c"
	add	x0, x0, #3200
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	adrp	x8, #2306048
	ldr	d0, [x8, #1600]
	str	d0, [sp, #80]
	adr	x8, #1012
	nop
	adrp	x9, #3801088
	add	x9, x9, #288
	stp	x8, x9, [sp, #88]
	add	x8, sp, #72
	add	x23, x8, #32
	sub	x1, x29, #120
	mov	x0, x23
	bl	imp_objc_copyWeak
	adrp	x8, #4149248
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	add	x6, sp, #72
	mov	x0, x21
	mov	x2, x20
	mov	x3, x22
	mov	x4, x24
	mov	x5, #0
	bl	imp_objc_msgSend
L2d5b8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	b	L2d67c
	adrp	x8, #4153344
	ldr	x1, [x8, #3592]  // sel publishNow
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4173824
	ldr	x0, [x8, #3240]
	adrp	x8, #4149248
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #12032
	movk	w1, #22888, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	adrp	x8, #2306048
	ldr	d0, [x8, #1600]
	str	d0, [sp, #40]
	adr	x8, #952
	nop
	adrp	x9, #3796992
	add	x9, x9, #2176
	stp	x8, x9, [sp, #48]
	add	x8, sp, #32
	add	x21, x8, #32
	sub	x1, x29, #120
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x1, #3796992
	ldr	x1, [x1, #808]
	add	x2, sp, #32
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x21
L2d67c:
	bl	imp_objc_destroyWeak
	b	L2d854
	adrp	x8, #4153344
	ldr	x1, [x8, #3104]  // sel pullRefresh
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L2d854
L2d698:
	adrp	x8, #4153344
	ldr	x1, [x8, #3600]  // sel exportJSON
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4173824
	ldr	x0, [x8, #3248]
	adrp	x8, #4153344
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4173824
	ldr	x8, [x8, #2728]
	str	x8, [sp, #24]
	adrp	x0, #3903488  // str "\u042d\u043a\u0441\u043f\u043e\u0440\u0442"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3424]  // sel hasPublishToken
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L2d74c
	adrp	x0, #3903488  // str "JSON \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d. \u0410\u0432\u0442\u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u044f \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u2014 \u0432\u0440\u0443\u0447\u043d\u0443\u044e \u043d\u0438\u0447\u0435\u0433\u043e \u0434\u0435\u043b\u0430\u0442\u044c \u043d\u0435 \u043d\u0443\u0436\u043d\u043e."
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	x23, x0
	mov	w22, #0
	mov	w8, #1
	str	w8, [sp, #20]
	b	L2d764
L2d74c:
	adrp	x0, #3903488  // str "JSON \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d. \u0417\u0430\u0433\u0440\u0443\u0437\u0438 \u0435\u0433\u043e \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440 \u0437\u043d\u0430\u0447\u043a\u043e\u0432 \u2014 \u0443 \u0432\u0441\u0435\u0445 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0441\u044f \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435."
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	x23, x0
	str	wzr, [sp, #20]
	mov	w22, #1
L2d764:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3895296  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-104]
	adrp	x28, #4173824
	ldr	x0, [x28, #2592]
	adrp	x8, #4149248
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #104
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3903488  // str "checkmark"
	add	x8, x8, #256
	stur	x8, [x29, #-112]
	ldr	x0, [x28, #2592]
	sub	x2, x29, #112
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3801088
	add	x8, x8, #864
	str	x8, [sp]
	ldr	x0, [sp, #24]
	mov	x2, x20
	mov	x3, x21
	mov	x4, x25
	mov	x5, x26
	mov	x6, x27
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	w22, L2d83c
	mov	x0, x23
	bl	imp_objc_release
L2d83c:
	ldr	w8, [sp, #20]
	cbz	w8, L2d84c
	mov	x0, x23
	bl	imp_objc_release
L2d84c:
	mov	x0, x21
	bl	imp_objc_release
L2d854:
	mov	x0, x19
	bl	imp_objc_release
	sub	x0, x29, #120
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-96]
	adrp	x9, #3796992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2d89c
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	add	sp, sp, #288
	ret
L2d89c:
	bl	imp___stack_chk_fail
	b	L2d8a4
L2d8a4:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	L2d8b8
	mov	x19, x0
L2d8b8:
	sub	x0, x29, #120
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2da2c CLDAdminViewController -selectedUIDs @16@0:8
CLDAdminViewController_selectedUIDs_2da2c:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4173824
	ldr	x0, [x8, #2784]
	adrp	x8, #4149248
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #4153344
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x19, x20
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #3608]  // sel indexPathsForSelectedRows
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x20, [sp, #40]
	mov	x0, x20
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2dbfc
	mov	x23, x0
	ldr	x8, [sp, #64]
	ldr	x27, [x8]
L2db00:
	mov	x28, #0
	adrp	x8, #4153344
	ldr	x24, [x8, #2608]  // sel section
	nop
	ldr	x25, [x8, #2640]
	adrp	x8, #4149248
	ldr	x26, [x8, #3520]  // sel count
	nop
	ldr	x9, [x8, #3632]
	nop
	ldr	x8, [x8, #3936]
	stp	x8, x9, [sp, #24]
L2db30:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L2db48
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L2db48:
	ldr	x8, [sp, #56]
	ldr	x22, [x8, x28, lsl #3]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L2dbd0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4177920
	ldrsw	x21, [x8, #1896]
	ldr	x0, [x19, x21]
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.ge	L2dbd0
	ldr	x20, [x19, x21]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldp	x0, x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L2dbd0:
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L2db30
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L2db00
L2dbfc:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3796992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2dc40
	ldr	x0, [sp, #16]
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L2dc40:
	bl	imp___stack_chk_fail

// @function 2dc44 CLDAdminViewController -bulk: v20@0:8B16
CLDAdminViewController_bulk__2dc44:
	sub	sp, sp, #496
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x19, x2
	mov	x26, x0
	adrp	x8, #3796992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4153344
	ldr	x1, [x8, #3616]  // sel selectedUIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4149248
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L2def8
	str	x20, [sp, #16]
	str	w19, [sp, #28]
	stp	x26, x25, [sp, #32]
	adrp	x20, #4173824
	ldr	x0, [x20, #2784]
	adrp	x8, #4149248
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	ldr	x0, [x20, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	adrp	x26, #4173824
	ldr	x0, [x26, #2928]
	adrp	x8, #4149248
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2480]  // sel catalogIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4149248
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	add	x3, sp, #240
	str	x20, [sp, #88]
	mov	x0, x20
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2deac
	mov	x28, x0
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	str	x8, [sp, #96]
L2dd78:
	mov	x24, #0
	adrp	x8, #4153344
	ldr	x22, [x8, #2488]  // sel canGrant:
	adrp	x8, #4149248
	ldr	x20, [x8, #3936]  // sel addObject:
	adrp	x8, #4153344
	ldr	x9, [x8, #2496]  // sel badgeForID:
	nop
	ldr	x8, [x8, #2504]
	stp	x8, x9, [sp, #72]
L2dda0:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	ldr	x9, [sp, #96]
	cmp	x8, x9
	b.eq	L2ddbc
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L2ddbc:
	ldr	x8, [sp, #184]
	ldr	x27, [x8, x24, lsl #3]
	ldr	x0, [x26, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L2de80
	ldr	x0, [sp, #56]
	mov	x1, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #80]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x26
	mov	x26, x0
	cmp	x0, #0
	csel	x2, x27, x0, eq
	ldr	x0, [sp, #64]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x26, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2de80:
	add	x24, x24, #1
	cmp	x24, x28
	b.lo	L2dda0
	add	x2, sp, #176
	add	x3, sp, #240
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L2dd78
L2deac:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	add	x0, sp, #168
	ldr	x24, [sp, #32]
	mov	x1, x24
	bl	imp_objc_initWeak
	adrp	x8, #4173824
	ldr	x20, [x8, #2632]
	ldr	w26, [sp, #28]
	cbz	w26, L2dff4
	adrp	x0, #3903488  // str "\u0412\u044b\u0434\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436 (%lu \u0447\u0435\u043b.)"
	add	x0, x0, #3424
	bl	sub_38ac0
	ldr	x25, [sp, #40]
	ldr	x27, [sp, #64]
	mov	x19, x0
	mov	w23, #0
	mov	w21, #1
	b	L2e014
L2def8:
	adrp	x8, #4173824
	ldr	x19, [x8, #2728]
	adrp	x0, #3903488  // str "\u041d\u0438\u043a\u0442\u043e \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d"
	add	x0, x0, #3328
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3903488  // str "\u041e\u0442\u043c\u0435\u0442\u044c \u043b\u044e\u0434\u0435\u0439 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435, \u043f\u043e\u0442\u043e\u043c \u0432\u044b\u0431\u0435\u0440\u0438 \u0431\u0435\u0439\u0434\u0436."
	add	x0, x0, #3360
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x0, #3903488  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-104]
	adrp	x21, #4173824
	ldr	x0, [x21, #2592]
	adrp	x8, #4149248
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #104
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3903488  // str "checkmark"
	add	x8, x8, #256
	stur	x8, [x29, #-112]
	ldr	x0, [x21, #2592]
	sub	x2, x29, #112
	mov	x1, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4153344
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3801088
	add	x8, x8, #896
	str	x8, [sp]
	mov	x0, x19
	mov	x2, x26
	mov	x3, x23
	mov	x4, x27
	mov	x5, x24
	mov	x6, x22
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L2e120
L2dff4:
	adrp	x0, #3903488  // str "\u0417\u0430\u0431\u0440\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436 (%lu \u0447\u0435\u043b.)"
	add	x0, x0, #3456
	bl	sub_38ac0
	ldr	x25, [sp, #40]
	ldr	x27, [sp, #64]
	mov	x19, x0
	mov	w21, #0
	mov	w23, #1
L2e014:
	mov	x0, x19
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #4149248
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w23, L2e05c
	mov	x0, x19
	bl	imp_objc_release
L2e05c:
	cbz	w21, L2e068
	mov	x0, x19
	bl	imp_objc_release
L2e068:
	adrp	x8, #4169728
	ldr	x21, [x8, #2728]
	adrp	x8, #3792896
	ldr	x8, [x8, #768]
	str	x8, [sp, #104]
	adrp	x8, #2301952
	ldr	d0, [x8, #1600]
	str	d0, [sp, #112]
	adr	x8, #280
	nop
	adrp	x9, #3796992
	add	x9, x9, #928
	stp	x8, x9, [sp, #120]
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #136]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #144]
	strb	w26, [sp, #160]
	add	x8, sp, #104
	add	x19, x8, #48
	add	x1, sp, #168
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x8, #4149248
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	add	x7, sp, #104
	mov	x0, x21
	mov	x2, x24
	mov	x3, x20
	mov	x4, x27
	mov	x5, #0
	mov	x6, #-1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #168
	bl	imp_objc_destroyWeak
L2e120:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3792896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2e170
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	add	sp, sp, #496
	ret
L2e170:
	bl	imp___stack_chk_fail
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	b	L2e188
	mov	x20, x0
L2e188:
	add	x0, sp, #168
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2e40c CLDAdminViewController -bulkGrant v16@0:8
CLDAdminViewController_bulkGrant_2e40c:
	adrp	x8, #4149248
	ldr	x1, [x8, #3632]  // sel bulk:
	mov	w2, #1
	b	imp_objc_msgSend

// @function 2e41c CLDAdminViewController -bulkTake v16@0:8
CLDAdminViewController_bulkTake_2e41c:
	adrp	x8, #4149248
	ldr	x1, [x8, #3632]  // sel bulk:
	mov	w2, #0
	b	imp_objc_msgSend

// @function 2e42c CLDAdminViewController -.cxx_destruct v16@0:8
CLDAdminViewController__cxx_destruct_2e42c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1888]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1900]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1892]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1896]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1884]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4173824
	ldrsw	x8, [x8, #1876]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
