// @function 21830 CLDAdminUserViewController -searchBar:textDidChange: v32@0:8@16@24
CLDAdminUserViewController_searchBar_textDidChange__21830:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x3
	mov	x20, x0
	adrp	x8, #4227072
	ldrsw	x8, [x8, #1852]
	add	x0, x0, x8
	mov	x1, x3
	bl	imp_objc_storeStrong
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 21884 CLDAdminUserViewController -init @16@0:8
CLDAdminUserViewController_init_21884:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4227072
	ldr	x8, [x8, #1208]
	stp	x0, x8, [sp]
	adrp	x8, #4202496
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x0, sp
	mov	w2, #2
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 218bc CLDAdminUserViewController -viewDidLoad v16@0:8
CLDAdminUserViewController_viewDidLoad_218bc:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4227072
	ldr	x8, [x8, #1208]
	stp	x0, x8, [sp]
	adrp	x8, #4198400
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4222976
	ldr	x0, [x8, #2640]
	adrp	x8, #4198400
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #3112]  // sel bg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4202496
	ldr	x21, [x8, #2384]  // sel tableView
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4202496
	ldr	x1, [x8, #2392]  // sel hairline
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2400]  // sel setSeparatorColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4202496
	ldr	x23, [x8, #192]  // sel name
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L21a40
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3948544  // str "@"
	add	x0, x0, #2912
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L21a70
L21a40:
	adrp	x8, #4202496
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
L21a70:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4222976
	ldr	x0, [x8, #3224]
	bl	imp_objc_alloc
	adrp	x8, #4198400
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4644337115725824000
	fmov	d2, x8
	mov	x8, #4632515166703976448
	fmov	d3, x8
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x0, #3948544  // str "\u041d\u0430\u0439\u0442\u0438 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #2944
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4202496
	ldr	x1, [x8, #2432]  // sel setSearchBarStyle:
	mov	x0, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #4198400
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2440]  // sel setTableHeaderView:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2448]  // sel setKeyboardDismissMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 21ba8 CLDAdminUserViewController -reload v16@0:8
CLDAdminUserViewController_reload_21ba8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #752
	mov	x19, x0
	adrp	x8, #3846144
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x21, #4222976
	ldr	x0, [x21, #2784]
	adrp	x8, #4198400
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	ldr	x0, [x21, #2784]
	str	x20, [sp, #16]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x8, #4222976
	ldr	x0, [x8, #3096]
	adrp	x8, #4202496
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #320]
	adrp	x8, #4222976
	ldr	x0, [x8, #2928]
	adrp	x8, #4198400
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2408]  // sel uid
	str	x19, [sp, #24]
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2456]  // sel badgeDefsForUID:
	mov	x0, x20
	str	x1, [sp]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	sub	x3, x29, #224
	mov	x0, x19
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L21d80
	mov	x20, x0
	ldr	x8, [sp, #304]
	ldr	x24, [x8]
	adrp	x25, #4202496
L21cf8:
	mov	x26, #0
	ldr	x21, [x25, #2464]
	adrp	x8, #4198400
	ldr	x22, [x8, #3936]  // sel addObject:
L21d08:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L21d20
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L21d20:
	ldr	x8, [sp, #296]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, x20
	b.lo	L21d08
	add	x2, sp, #288
	sub	x3, x29, #224
	mov	x0, x19
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L21cf8
L21d80:
	str	x27, [sp, #96]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4227072
	ldrsw	x8, [x8, #1852]
	ldr	x9, [sp, #24]
	ldr	x19, [x9, x8]
	adrp	x8, #4222976
	ldr	x0, [x8, #2736]
	adrp	x8, #4202496
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #608]  // sel lowercaseString
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	adrp	x23, #4222976
	ldr	x0, [x23, #2928]
	ldr	x20, [sp, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4202496
	ldr	x1, [x8, #2480]  // sel catalogIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #224
	add	x3, sp, #480
	str	x21, [sp, #144]
	mov	x0, x21
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x28, [sp, #48]
	cbz	x0, L22088
	mov	x24, x0
	ldr	x8, [sp, #240]
	ldr	x21, [x8]
	str	x21, [sp, #64]
L21e88:
	mov	x25, #0
	adrp	x8, #4202496
	ldr	x19, [x8, #2488]  // sel canGrant:
	nop
	ldr	x9, [x8, #2496]
	adrp	x8, #4198400
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #128]
	adrp	x8, #4202496
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x8, x19, [sp, #80]
	adrp	x8, #4202496
	ldr	x8, [x8, #2504]  // sel title
	str	x8, [sp, #56]
	adrp	x8, #4198400
	ldr	x9, [x8, #3928]  // sel containsObject:
	nop
	ldr	x8, [x8, #3936]
	stp	x8, x9, [sp, #112]
L21ed4:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L21eec
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
L21eec:
	ldr	x8, [sp, #232]
	ldr	x22, [x8, x25, lsl #3]
	ldr	x0, [x23, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L2205c
	ldr	x0, [x23, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #136]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbz	x0, L2202c
	mov	x21, x24
	mov	x0, x22
	ldr	x24, [sp, #72]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x19, [sp, #80]
	mov	x1, x19
	ldr	x23, [sp, #152]
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L21fc0
	mov	x0, x26
	bl	imp_objc_release
	mov	x24, x21
	ldr	x21, [sp, #64]
	ldr	x19, [sp, #88]
	b	L2202c
L21fc0:
	mov	x0, x27
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	ldr	x20, [sp, #40]
	bl	imp_objc_release
	mov	x0, x28
	ldr	x28, [sp, #48]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x24, x21
	ldr	x21, [sp, #64]
	ldr	x19, [sp, #88]
	cbz	w23, L22050
L2202c:
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #120]
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	ldp	x8, x1, [sp, #104]
	csel	x0, x8, x28, ne
	mov	x2, x22
	bl	imp_objc_msgSend
L22050:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x23, #4218880
L2205c:
	add	x25, x25, #1
	cmp	x25, x24
	b.lo	L21ed4
	add	x2, sp, #224
	add	x3, sp, #480
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L21e88
L22088:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x1, [x8, #2512]  // sel arrayByAddingObjectsFromArray:
	ldr	x0, [sp, #104]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4222976
	ldrsw	x9, [x8, #1856]
	mov	x21, x20
	ldr	x20, [sp, #24]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4218880
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	ldr	x0, [x23, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #160
	add	x3, sp, #352
	mov	x0, x20
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L221f8
	mov	x21, x0
	ldr	x8, [sp, #176]
	ldr	x25, [x8]
	adrp	x26, #4198400
L2217c:
	mov	x27, #0
	ldr	x22, [x26, #2520]
	adrp	x8, #4194304
	ldr	x23, [x8, #3936]  // sel addObject:
L2218c:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L221a4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L221a4:
	ldr	x8, [sp, #168]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L221cc
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
L221cc:
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L2218c
	add	x2, sp, #160
	add	x3, sp, #352
	mov	x0, x20
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L2217c
L221f8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4222976
	ldrsw	x8, [x8, #1860]
	ldr	x21, [sp, #24]
	ldr	x20, [x21, x8]
	str	x19, [x21, x8]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3842048
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L222b8
	add	sp, sp, #752
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L222b8:
	bl	imp___stack_chk_fail

// @function 222bc CLDAdminUserViewController -notify v16@0:8
CLDAdminUserViewController_notify_222bc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x20, [x8, #2528]  // sel changed
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L2231c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x0, #16]
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
L2231c:
	adrp	x8, #4194304
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 22338 CLDAdminUserViewController -numberOfSectionsInTableView: q24@0:8@16
CLDAdminUserViewController_numberOfSectionsInTableView__22338:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4218880
	ldr	x0, [x8, #2928]
	adrp	x8, #4194304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #4
	cinc	x20, x8, ne
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 22394 CLDAdminUserViewController -tableView:titleForHeaderInSection: @32@0:8@16q24
CLDAdminUserViewController_tableView_titleForHeaderInSection__22394:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x3
	adrp	x8, #3842048
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x0, #3944448  // str "\u0410\u043a\u043a\u0430\u0443\u043d\u0442"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
	adrp	x0, #3944448  // str "\u0411\u0435\u0439\u0434\u0436\u0438"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #8]
	adrp	x0, #3944448  // str "\u041a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0435 \u0431\u0435\u0439\u0434\u0436\u0438"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #16]
	adrp	x0, #3944448  // str "\u0414\u0435\u0439\u0441\u0442\u0432\u0438\u044f"
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #24]
	adrp	x0, #3944448  // str "\u0420\u0430\u043c\u043a\u0438 \u0438 \u043f\u0440\u0430\u0432\u0430"
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #32]
	adrp	x8, #4218880
	ldr	x0, [x8, #2592]
	adrp	x8, #4194304
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3842048
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L224fc
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue
L224fc:
	bl	imp___stack_chk_fail

// @function 22500 CLDAdminUserViewController -tableView:titleForFooterInSection: @32@0:8@16q24
CLDAdminUserViewController_tableView_titleForFooterInSection__22500:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	cmp	x3, #1
	b.ne	L22574
	adrp	x8, #4218880
	ldr	x0, [x8, #2928]
	adrp	x8, #4194304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	adrp	x8, #3944448  // str "Developer \u043d\u0435 \u0432\u044b\u0434\u0430\u0451\u0442 Owner, Developer \u0438 \u043a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0435 \u0431\u0435\u0439\u0434\u0436\u0438."
	add	x8, x8, #3168
	adrp	x9, #3944448  // str "\u0413\u0440\u0430\u0434\u0438\u0435\u043d\u0442 \u043d\u0438\u043a\u0430 \u043f\u0440\u0438\u0445\u043e\u0434\u0438\u0442 \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u0431\u0435\u0439\u0434\u0436\u0435\u043c. \u0418\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u0441\u0440\u0430\u0437\u0443 \u043f\u0443\u0431\u043b\u0438\u043a\u0443\u044e\u0442\u0441\u044f, \u0435\u0441\u043b\u0438 \u0437\u0430\u0434\u0430\u043d \u0442\u043e\u043a\u0435\u043d \u0441\u0435\u0440\u0432\u0435\u0440\u0430."
	add	x9, x9, #3136
	cmp	w0, #0
	csel	x0, x9, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L22578
L22574:
	mov	x19, #0
L22578:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 22588 CLDAdminUserViewController -tableView:numberOfRowsInSection: q32@0:8@16q24
CLDAdminUserViewController_tableView_numberOfRowsInSection__22588:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x19, x0
	adrp	x8, #4218880
	ldr	x0, [x8, #2928]
	adrp	x8, #4194304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x20, #4
	b.hi	L22640
	mov	w0, #3
	adrp	x8, #2351104
	add	x8, x8, #2240
	adr	x9, #16
	ldrb	w10, [x8, x20]
	add	x9, x9, x10, lsl #2
	br	x9
	adrp	x8, #4222976
	ldrsw	x8, [x8, #1856]
	ldr	x0, [x19, x8]
	adrp	x8, #4194304
	ldr	x1, [x8, #3520]  // sel count
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
	adrp	x8, #4222976
	ldrsw	x8, [x8, #1860]
	ldr	x0, [x19, x8]
	adrp	x8, #4194304
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	add	x0, x0, x21
	b	L22680
L22640:
	cmp	w21, #0
	mov	w8, #2
	mov	w9, #5
	csel	x0, x9, x8, ne
	b	L22680
	bl	sub_22690
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
L22680:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 228f8 CLDAdminUserViewController -cell:style: @32@0:8@16q24
CLDAdminUserViewController_cell_style__228f8:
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
	adrp	x8, #4218880
	ldr	x19, [x8, #2632]
	adrp	x8, #4198400
	ldr	x22, [x8, #352]  // sel stringWithFormat:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	str	x20, [sp]
	adrp	x2, #3944448  // str "c%ld"
	add	x2, x2, #3200
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2544]  // sel dequeueReusableCellWithIdentifier:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L22998
	mov	x0, x21
	bl	imp_objc_retain
	b	L229b8
L22998:
	adrp	x8, #4218880
	ldr	x0, [x8, #3064]
	bl	imp_objc_alloc
	adrp	x8, #4198400
	ldr	x1, [x8, #2552]  // sel initWithStyle:reuseIdentifier:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L229b8:
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4218880
	ldr	x0, [x8, #2640]
	adrp	x8, #4194304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3208]  // sel surface
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4198400
	ldr	x23, [x8, #2560]  // sel textLabel
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4194304
	ldr	x24, [x8, #3072]  // sel setTextColor:
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3842048
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4194304
	ldr	x25, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4194304
	ldr	x26, [x8, #3056]  // sel setFont:
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4198400
	ldr	x22, [x8, #2568]  // sel detailTextLabel
	mov	x0, x20
	mov	x1, x22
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
	adrp	x8, #3842048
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
	mov	x1, x22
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
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4194304
	ldr	x25, [x8, #3312]  // sel setNumberOfLines:
	mov	x1, x25
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x23, [x8, #2576]  // sel imageView
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4198400
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4198400
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4198400
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, #0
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

// @function 22d24 CLDAdminUserViewController -tableView:cellForRowAtIndexPath: @32@0:8@16@24
CLDAdminUserViewController_tableView_cellForRowAtIndexPath__22d24:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	mov	x19, x3
	mov	x21, x0
	adrp	x8, #3842048
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #4218880
	ldr	x0, [x8, #2640]
	adrp	x8, #4194304
	ldr	x24, [x8, #2720]  // sel shared
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4198400
	ldr	x19, [x8, #2608]  // sel section
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x20, #4198400
	cbz	x0, L22fc8
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L230f4
	stp	x25, x26, [sp, #64]
	ldr	x1, [x20, #2616]
	mov	x0, x21
	mov	x2, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x0, x27, [sp, #48]
	adrp	x8, #4222976
	ldrsw	x8, [x8, #1856]
	ldr	x19, [x21, x8]
	adrp	x8, #4198400
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x27
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x20, #4218880
	ldr	x0, [x20, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2496]  // sel badgeForID:
	str	x22, [sp, #88]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x0, [x20, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2408]  // sel uid
	str	x21, [sp, #32]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4198400
	ldr	x1, [x8, #2456]  // sel badgeDefsForUID:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #232
	mov	x0, x19
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23720
	mov	x21, x0
	mov	x24, #0
	ldr	x8, [sp, #112]
	ldr	x20, [x8]
L22f18:
	mov	x25, #0
	adrp	x8, #4198400
	ldr	x26, [x8, #2464]  // sel bid
	adrp	x8, #4194304
	ldr	x27, [x8, #3512]  // sel isEqualToString:
L22f2c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L22f44
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L22f44:
	ldr	x8, [sp, #104]
	ldr	x28, [x8, x25, lsl #3]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x27
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w22, L22f98
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x22
L22f98:
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L22f2c
	add	x2, sp, #96
	add	x3, sp, #232
	mov	x0, x19
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L22f18
	b	L23724
L22fc8:
	stp	x25, x26, [sp, #64]
	ldr	x1, [x20, #2616]
	mov	x0, x21
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x22, #4218880
	ldr	x0, [x22, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x19, [x8, #2408]  // sel uid
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x21
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2624]  // sel nickForUID:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3940352  // str "@"
	add	x8, x8, #2912
	stur	x8, [x29, #-120]
	adrp	x0, #3940352  // str "\u041d\u0438\u043a"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3940352  // str "UID"
	add	x8, x8, #3264
	stp	x0, x8, [x29, #-112]
	adrp	x8, #4214784
	ldr	x0, [x8, #2592]
	adrp	x8, #4190208
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #120
	mov	x1, x26
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x23, #3940352  // str "\u2014"
	add	x23, x23, #3296
	cbz	x0, L2342c
	mov	w22, #0
	mov	x8, x21
	b	L23488
L230f4:
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L23248
	ldr	x1, [x20, #2616]
	mov	x0, x21
	mov	x2, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4194304
	ldr	x19, [x8, #2640]  // sel row
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4218880
	mov	x22, x21
	ldrsw	x21, [x8, #1860]
	ldr	x0, [x22, x21]
	adrp	x8, #4190208
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.ge	L238d8
	str	x26, [sp, #72]
	ldr	x20, [x22, x21]
	str	x27, [sp, #56]
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2504]  // sel title
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2560]  // sel textLabel
	str	x28, [sp, #88]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4190208
	ldr	x19, [x8, #3192]  // sel setText:
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x21, [x8, #2664]  // sel desc
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x28, x25
	cbz	x0, L23e1c
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w27, #0
	mov	w26, #1
	b	L23e34
L23248:
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x1, [x20, #2616]
	cmp	x0, #4
	b.ne	L239d4
	stp	x25, x26, [sp, #64]
	mov	x0, x21
	mov	x2, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	bl	sub_22690
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x27
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4190208
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #80]
	mov	x0, x20
	str	x22, [sp, #16]
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x23, #4214784
	ldr	x0, [x23, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x25, [x8, #2408]  // sel uid
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2720]  // sel entryForUID:handle:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3940352  // str "frame:"
	add	x2, x2, #3616
	mov	x0, x26
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	str	x27, [sp, #56]
	stp	x21, x22, [sp, #32]
	cbz	w0, L23d04
	mov	x28, x23
	ldr	x0, [x23, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2728]  // sel framesForUID:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x26
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L23d90
L2342c:
	ldr	x0, [x22, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2632]  // sel nameForUID:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cmp	x0, #0
	csel	x8, x23, x0, eq
	mov	w22, #1
L23488:
	ldr	x9, [sp, #80]
	cmp	x9, #0
	csel	x9, x23, x9, eq
	stp	x8, x9, [x29, #-144]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-128]
	adrp	x8, #4214784
	ldr	x0, [x8, #2592]
	sub	x2, x29, #144
	str	x26, [sp, #40]
	mov	x1, x26
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, L23500
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L23500:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x19, [x8, #2640]  // sel row
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4190208
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x23, [sp, #48]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2560]  // sel textLabel
	ldr	x28, [sp, #88]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4190208
	ldr	x25, [x8, #3192]  // sel setText:
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4194304
	ldr	x24, [x8, #2568]  // sel detailTextLabel
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x22, [x8, #2664]
	adrp	x8, #3936256  // str "at"
	add	x8, x8, #2720
	adrp	x9, #3940352  // str "textformat"
	add	x9, x9, #3328
	stp	x8, x9, [x29, #-168]
	adrp	x8, #3940352  // str "number"
	add	x8, x8, #3360
	stur	x8, [x29, #-152]
	adrp	x8, #4214784
	ldr	x0, [x8, #2592]
	sub	x2, x29, #168
	ldr	x1, [sp, #40]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
L23708:
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x25, [sp, #64]
L23718:
	ldr	x26, [sp, #72]
	b	L240c8
L23720:
	mov	x24, #0
L23724:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x1, [x8, #2504]  // sel title
	ldr	x23, [sp, #40]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	ldr	x8, [sp, #88]
	csel	x20, x8, x0, eq
	adrp	x8, #4194304
	ldr	x1, [x8, #2560]  // sel textLabel
	ldr	x22, [sp, #48]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4190208
	ldr	x28, [x8, #3192]  // sel setText:
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4194304
	ldr	x19, [x8, #2648]  // sel grantedBy
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L2388c
	adrp	x8, #4214784
	ldr	x22, [x8, #2632]
	adrp	x0, #3940352  // str "\u0432\u044b\u0434\u0430\u043b @%@ %@"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x20, [x8, #2656]  // sel grantedAt
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L23a80
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	bl	sub_24774
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3940352  // str " \u043d\u0430\u0437\u0430\u0434"
	add	x0, x0, #3424
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	str	x23, [sp, #16]
	mov	x0, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w25, #1
	b	L23a8c
L2388c:
	adrp	x8, #4194304
	ldr	x1, [x8, #2664]  // sel desc
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2568]  // sel detailTextLabel
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x26, [sp, #72]
	b	L23b1c
L238d8:
	adrp	x0, #3940352  // str "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u043a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #3552
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x20, [x8, #2560]  // sel textLabel
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4190208
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x0, [x8, #2664]
	adrp	x8, #4190208
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #3940352  // str "plus.circle.fill"
	add	x2, x2, #3584
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3536]  // sel setImage:
	b	L240b0
L239d4:
	mov	x0, x21
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4194304
	ldr	x24, [x8, #2640]  // sel row
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4194304
	ldr	x19, [x8, #2408]  // sel uid
	mov	x23, x21
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x22, #4
	b.ne	L23d9c
	mov	x0, x21
	bl	sub_21bc08
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	w19, L23f88
	adrp	x0, #3940352  // str "\u0421\u043d\u044f\u0442\u044c \u00ab\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e\u00bb"
	add	x0, x0, #3808
	bl	sub_38ac0
	mov	x20, x0
	mov	w24, #0
	mov	w23, #1
	b	L23fa0
L23a80:
	mov	w25, #0
	adrp	x26, #3932160  // str ""
	add	x26, x26, #2368
L23a8c:
	adrp	x8, #4194304
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x26, [sp]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2568]  // sel detailTextLabel
	ldr	x0, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w25, L23b0c
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L23b0c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x26, [sp, #72]
	ldp	x23, x22, [sp, #40]
L23b1c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #20.00000000
	mov	x0, x23
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x20, [x8, #2576]  // sel imageView
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x21, [x8, #2640]
	adrp	x8, #4194304
	ldr	x1, [x8, #2672]  // sel c1
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x0, [x8, #3232]
	adrp	x8, #4190208
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cmp	x24, #0
	cset	w2, ne
	adrp	x8, #4194304
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x27, [sp, #56]
	mov	x0, x27
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4194304
	ldr	x3, [x8, #2704]  // sel badgeSwitched:
	nop
	ldr	x1, [x8, #80]
	mov	x0, x20
	ldr	x2, [sp, #32]
	mov	w4, #4096
	bl	imp_objc_msgSend
	adrp	x8, #4194304
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4194304
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #88]
L23cf8:
	bl	imp_objc_release
	ldr	x25, [sp, #64]
	b	L240c8
L23d04:
	mov	x28, x23
	adrp	x8, #4194304
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3940352  // str "badges"
	add	x2, x2, #3648
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4214784
	ldr	x0, [x8, #2592]
	adrp	x8, #4190208
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L2411c
	adrp	x2, #3940352  // str "badges"
	add	x2, x2, #3648
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
L23d90:
	mov	x0, x20
	bl	imp_objc_release
	b	L24120
L23d9c:
	stp	x27, x25, [sp, #56]
	str	x26, [sp, #72]
	str	x28, [sp, #88]
	cbz	x21, L24410
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_21bc08
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w23, #0, L24420
	adrp	x0, #3940352  // str "\u0423\u0431\u0440\u0430\u0442\u044c \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0438\u044e"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x19, x0
	mov	w27, #0
	mov	w26, #1
	b	L24438
L23e1c:
	adrp	x0, #3940352  // str "\u0431\u0435\u0437 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f"
	add	x0, x0, #3456
	bl	sub_38ac0
	mov	x21, x0
	mov	w26, #0
	mov	w27, #1
L23e34:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2568]  // sel detailTextLabel
	ldr	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w27, L23e7c
	mov	x0, x21
	bl	imp_objc_release
L23e7c:
	mov	x25, x28
	cbz	w26, L23e8c
	mov	x0, x21
	bl	imp_objc_release
L23e8c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x19, [x8, #2664]
	adrp	x8, #4194304
	ldr	x1, [x8, #2712]  // sel imageURL
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3940352  // str "photo.fill"
	add	x8, x8, #3488
	adrp	x9, #3940352  // str "seal.fill"
	add	x9, x9, #3520
	cmp	x0, #0
	csel	x2, x9, x8, eq
	adrp	x8, #4190208
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2576]  // sel imageView
	ldr	x28, [sp, #88]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x0, [x8, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2592]  // sel setAccessoryType:
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x27, [sp, #56]
	b	L23718
L23f88:
	adrp	x0, #3940352  // str "\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u0442\u044c"
	add	x0, x0, #3840
	bl	sub_38ac0
	mov	x20, x0
	mov	w23, #0
	mov	w24, #1
L23fa0:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4194304
	ldr	x1, [x8, #2560]  // sel textLabel
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L23fec
	mov	x0, x20
	bl	imp_objc_release
L23fec:
	cbz	w23, L23ff8
	mov	x0, x20
	bl	imp_objc_release
L23ff8:
	adrp	x8, #4214784
	ldr	x0, [x8, #2664]
	adrp	x8, #3936256  // str "minus.circle"
	add	x8, x8, #3904
	adrp	x9, #3936256  // str "minus.circle.fill"
	add	x9, x9, #3872
	cmp	w19, #0
	csel	x2, x9, x8, ne
	adrp	x8, #4186112
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4190208
	ldr	x20, [x8, #2576]  // sel imageView
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x0, [x8, #2696]
	adrp	x8, #4190208
	ldr	x1, [x8, #2760]  // sel systemRedColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3104]  // sel setTintColor:
L240b0:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L240c8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3833856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24770
	mov	x0, x28
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L2411c:
	mov	w27, #0
L24120:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4186112
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3936256  // str "nickgrad"
	add	x2, x2, #3680
	mov	x0, x26
	bl	imp_objc_msgSend
	orr	w21, w27, w0
	mov	w19, #1
	tbnz	w27, #0, L24210
	ldr	x27, [sp, #56]
	cbz	w0, L2421c
	ldr	x0, [x28, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2736]  // sel mayGradientUID:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w21, L24218
	adrp	x0, #3936256  // str "\u0443\u0436\u0435 \u0435\u0441\u0442\u044c \u0438\u0437-\u0437\u0430 \u0437\u043d\u0430\u0447\u043a\u0430"
	add	x0, x0, #3712
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2568]  // sel detailTextLabel
	ldr	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	w19, #0
	mov	w21, #1
	b	L2421c
L24210:
	ldr	x27, [sp, #56]
	b	L2421c
L24218:
	mov	w19, #1
L2421c:
	ldr	x24, [sp, #80]
	mov	x0, x24
	ldr	x1, [sp, #16]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2560]  // sel textLabel
	ldr	x28, [sp, #88]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x20, [x8, #2664]
	adrp	x2, #3936256  // str "frame:"
	add	x2, x2, #3616
	mov	x0, x26
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #3936256  // str "paintpalette"
	add	x8, x8, #3776
	adrp	x9, #3936256  // str "person.crop.circle.badge"
	add	x9, x9, #3744
	cmp	w0, #0
	csel	x2, x9, x8, ne
	adrp	x8, #4186112
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2576]  // sel imageView
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x0, [x8, #3232]
	adrp	x8, #4186112
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3096]  // sel accentBright
	ldr	x23, [sp, #72]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4190208
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #4190208
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	add	x2, x0, #1000
	adrp	x8, #4186112
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4190208
	ldr	x3, [x8, #2752]  // sel extraSwitched:
	nop
	ldr	x1, [x8, #80]
	mov	x0, x20
	ldr	x2, [sp, #32]
	mov	w4, #4096
	bl	imp_objc_msgSend
	adrp	x8, #4190208
	ldr	x1, [x8, #2584]  // sel setAccessoryView:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4190208
	ldr	x1, [x8, #2600]  // sel setSelectionStyle:
	mov	x0, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x26
	mov	x26, x23
	bl	imp_objc_release
	mov	x0, x24
	b	L23cf8
L24410:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L24420:
	adrp	x0, #3936256  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u0442\u044c"
	add	x0, x0, #3968
	bl	sub_38ac0
	mov	x19, x0
	mov	w26, #0
	mov	w27, #1
L24438:
	mov	x0, x19
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	adrp	x0, #3936256  // str "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c UID"
	add	x0, x0, #4000
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #208]
	adrp	x0, #3936256  // str "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"
	add	x0, x0, #4032
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #216]
	adrp	x0, #3936256  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0432\u0441\u0451"
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #224]
	adrp	x28, #4210688
	ldr	x0, [x28, #2592]
	adrp	x8, #4186112
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #200
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w27, L244e8
	mov	x0, x19
	bl	imp_objc_release
L244e8:
	cbz	w26, L24500
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3940352  // str "checkmark.seal.fill"
	add	x8, x8, #0
	b	L24508
L24500:
	adrp	x8, #3940352  // str "checkmark.seal"
	add	x8, x8, #32
L24508:
	ldr	x26, [sp, #56]
	adrp	x9, #3940352  // str "doc.on.doc"
	add	x9, x9, #64
	adrp	x10, #3940352  // str "iphone.slash"
	add	x10, x10, #96
	stp	x8, x9, [sp, #168]
	adrp	x8, #3940352  // str "trash"
	add	x8, x8, #128
	stp	x10, x8, [sp, #184]
	ldr	x0, [x28, #2592]
	add	x2, sp, #168
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4186112
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x23, [sp, #80]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4190208
	ldr	x19, [x8, #2560]  // sel textLabel
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #4210688
	ldr	x22, [x27, #2664]
	mov	x23, x26
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x20, [x8, #3080]  // sel systemImageNamed:
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L24628
	mov	w28, #0
	mov	x27, x26
	b	L2464c
L24628:
	ldr	x0, [x27, #2664]
	adrp	x2, #3940352  // str "iphone"
	add	x2, x2, #160
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w28, #1
L2464c:
	adrp	x8, #4190208
	ldr	x20, [x8, #2576]  // sel imageView
	ldr	x0, [sp, #88]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w28, L24690
	mov	x0, x27
	bl	imp_objc_release
L24690:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x27, x23
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	ldr	x28, [sp, #88]
	b.ne	L24768
	adrp	x24, #4210688
	ldr	x0, [x24, #2696]
	adrp	x8, #4190208
	ldr	x21, [x8, #2760]  // sel systemRedColor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L24768:
	mov	x0, x25
	b	L23708
L24770:
	bl	imp___stack_chk_fail

// @function 248d0 CLDAdminUserViewController -report:msg: v28@0:8B16@20
CLDAdminUserViewController_report_msg__248d0:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x2
	mov	x20, x0
	adrp	x8, #3833856
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #4210688
	ldr	x22, [x8, #3240]
	adrp	x8, #4186112
	ldr	x23, [x8, #3184]  // sel new
	mov	x0, x3
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	cmp	w21, #0
	mov	w8, #2
	csel	x2, xzr, x8, ne
	adrp	x8, #4190208
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x8, [x8, #2728]
	str	x8, [sp, #8]
	cbz	w21, L2498c
	adrp	x0, #3932160  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x21, x0
	mov	x23, #0
	mov	w8, #1
	stp	wzr, w8, [sp, #16]
	adrp	x28, #3940352  // str "checkmark"
	add	x28, x28, #256
	b	L249b0
L2498c:
	adrp	x0, #3940352  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x21, x0
	mov	w8, #1
	stp	w8, wzr, [sp, #16]
	mov	x23, x24
	adrp	x28, #3940352  // str "xmark"
	add	x28, x28, #288
L249b0:
	mov	x22, x24
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3940352  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #32]
	adrp	x19, #4210688
	ldr	x0, [x19, #2592]
	adrp	x8, #4186112
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #32
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x28, [sp, #24]
	ldr	x0, [x19, #2592]
	add	x2, sp, #24
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3837952
	add	x8, x8, #256
	str	x8, [sp]
	ldr	x0, [sp, #8]
	mov	x2, x20
	mov	x3, x25
	mov	x4, x23
	mov	x5, x27
	mov	x6, x26
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	w8, [sp, #16]
	cbz	w8, L24a90
	mov	x0, x21
	bl	imp_objc_release
L24a90:
	ldr	w8, [sp, #20]
	cbz	w8, L24aa0
	mov	x0, x21
	bl	imp_objc_release
L24aa0:
	adrp	x8, #4190208
	ldr	x1, [x8, #2784]  // sel notify
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	adrp	x9, #3833856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24ae8
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L24ae8:
	bl	imp___stack_chk_fail

// @function 24af0 CLDAdminUserViewController -extraSwitched: v24@0:8@16
CLDAdminUserViewController_extraSwitched__24af0:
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
	bl	sub_22690
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	sub	x2, x0, #1000
	adrp	x8, #4186112
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x0, [x8, #2720]
	adrp	x8, #4186112
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4190208
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3936256  // str "frame:"
	add	x2, x2, #3616
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #4210688
	ldr	x0, [x8, #2928]
	adrp	x8, #4186112
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	tbz	w23, #0, L24cb0
	adrp	x8, #4190208
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x21
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4190208
	ldr	x23, [x8, #2792]  // sel isOn
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2800]  // sel setFrame:granted:forUID:name:
	mov	x0, x22
	mov	x2, x24
	mov	x3, x25
	mov	x4, x26
	mov	x5, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbz	w25, #0, L24d44
	b	L24d64
L24cb0:
	adrp	x8, #4190208
	ldr	x23, [x8, #2792]  // sel isOn
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2808]  // sel setBadge:granted:forUID:name:nick:
	mov	x0, x22
	mov	x2, x21
	mov	x3, x24
	mov	x4, x25
	mov	x5, x26
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w24, #0, L24d64
L24d44:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #4190208
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x19
	bl	imp_objc_msgSend
L24d64:
	adrp	x8, #4190208
	ldr	x1, [x8, #2784]  // sel notify
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 24d9c CLDAdminUserViewController -badgeSwitched: v24@0:8@16
CLDAdminUserViewController_badgeSwitched__24d9c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4214784
	ldrsw	x8, [x8, #1856]
	ldr	x21, [x20, x8]
	adrp	x8, #4190208
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4210688
	ldr	x0, [x8, #2720]
	adrp	x8, #4186112
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4186112
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3940352  // str "idea"
	add	x2, x2, #320
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4190208
	ldr	x22, [x8, #2792]  // sel isOn
	cbz	w0, L24f40
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L24f40
	adrp	x8, #4190208
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4210688
	ldr	x22, [x8, #2728]
	adrp	x0, #3940352  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0444\u0438\u0448\u043a\u0438"
	add	x0, x0, #352
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3940352  // str "\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u041f\u0430\u043f\u043a\u0438 \u0447\u0430\u0442\u043e\u0432"
	add	x0, x0, #384
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3833856
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2342912
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #416
	nop
	adrp	x9, #3837952
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #32
	add	x1, sp, #40
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x8, #4186112
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	mov	x6, sp
	mov	x0, x22
	mov	x2, x20
	mov	x3, x23
	mov	x4, x25
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	b	L2501c
L24f40:
	adrp	x8, #4210688
	ldr	x0, [x8, #2928]
	adrp	x8, #4186112
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4190208
	ldr	x1, [x8, #2808]  // sel setBadge:granted:forUID:name:nick:
	mov	x0, x23
	mov	x2, x21
	mov	x3, x24
	mov	x4, x25
	mov	x5, x26
	mov	x6, #0
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L2500c
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #4190208
	ldr	x1, [x8, #2696]  // sel setOn:
	mov	x0, x19
	bl	imp_objc_msgSend
L2500c:
	adrp	x8, #4186112
	ldr	x1, [x8, #2784]  // sel notify
	mov	x0, x20
	bl	imp_objc_msgSend
L2501c:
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
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L2505c
	mov	x19, x0
L2505c:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 25218 CLDAdminUserViewController -tableView:didSelectRowAtIndexPath: v32@0:8@16@24
CLDAdminUserViewController_tableView_didSelectRowAtIndexPath__25218:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x20, x3
	mov	x21, x0
	adrp	x8, #3829760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2824]  // sel deselectRowAtIndexPath:animated:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	sub	x0, x29, #168
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #4186112
	ldr	x22, [x8, #2608]  // sel section
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L2554c
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L25584
	adrp	x8, #4206592
	ldr	x0, [x8, #2928]
	adrp	x8, #4182016
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2536]  // sel canCreateCustom
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L256b8
	adrp	x8, #4186112
	ldr	x22, [x8, #2640]  // sel row
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #4210688
	ldrsw	x24, [x8, #1860]
	ldr	x0, [x21, x24]
	adrp	x8, #4182016
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ge	L257b4
	ldr	x23, [x21, x24]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4206592
	ldr	x8, [x8, #2728]
	str	x8, [sp, #48]
	adrp	x8, #4186112
	ldr	x1, [x8, #2504]  // sel title
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #4186112
	ldr	x1, [x8, #2664]  // sel desc
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x0, #3936256  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435"
	add	x0, x0, #416
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	stur	x0, [x29, #-128]
	adrp	x0, #3936256  // str "\u041e\u043f\u0438\u0441\u0430\u043d\u0438\u0435"
	add	x0, x0, #448
	bl	sub_38ac0
	bl	imp_objc_retain
	str	x0, [sp, #16]
	stur	x0, [x29, #-120]
	adrp	x0, #3936256  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #480
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x28, x0
	stur	x0, [x29, #-112]
	adrp	x0, #3936256  // str "\u0417\u0430\u0431\u0440\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #512
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x24, x0
	stur	x0, [x29, #-104]
	adrp	x26, #4206592
	ldr	x0, [x26, #2592]
	adrp	x8, #4182016
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3932160  // str "textformat"
	add	x8, x8, #3328
	adrp	x9, #3936256  // str "text.alignleft"
	add	x9, x9, #544
	adrp	x10, #3928064  // str "photo"
	add	x10, x10, #2080
	stp	x8, x9, [x29, #-160]
	adrp	x8, #3936256  // str "trash"
	add	x8, x8, #128
	stp	x10, x8, [x29, #-144]
	ldr	x0, [x26, #2592]
	sub	x2, x29, #160
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3829760
	ldr	x8, [x8, #768]
	str	x8, [sp, #136]
	adrp	x8, #2338816
	ldr	d0, [x8, #1600]
	str	d0, [sp, #144]
	adr	x8, #1400
	nop
	adrp	x9, #3833856
	add	x9, x9, #336
	stp	x8, x9, [sp, #152]
	add	x27, sp, #136
	add	x23, x27, #40
	sub	x1, x29, #168
	mov	x0, x23
	bl	imp_objc_copyWeak
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #168]
	adrp	x8, #4186112
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x27, [sp]
	mov	x2, x21
	ldp	x21, x0, [sp, #40]
	mov	x3, x21
	ldr	x27, [sp, #32]
	mov	x4, x27
	mov	x5, x22
	mov	x6, x26
	mov	w7, #3
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x25
	b	L256b4
L2554c:
	adrp	x8, #4186112
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L255cc
	adrp	x8, #4186112
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w27, #0
	mov	w26, #1
	b	L2561c
L25584:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L256b8
	adrp	x8, #4186112
	ldr	x22, [x8, #2640]  // sel row
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ne	L25708
	adrp	x8, #4186112
	ldr	x1, [x8, #2880]  // sel toggleRecBad:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L256b8
L255cc:
	adrp	x8, #4186112
	ldr	x1, [x8, #2832]  // sel cellForRowAtIndexPath:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2568]  // sel detailTextLabel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w26, #0
	mov	w27, #1
L2561c:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4206592
	ldr	x0, [x8, #3248]
	adrp	x8, #4186112
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w27, L2567c
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2567c:
	cbz	w26, L25688
	mov	x0, x22
	bl	imp_objc_release
L25688:
	adrp	x8, #4206592
	ldr	x0, [x8, #3240]
	adrp	x8, #4182016
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
L256b0:
	mov	x0, x21
L256b4:
	bl	imp_objc_release
L256b8:
	sub	x0, x29, #168
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3829760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L259bc
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L25708:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L257c8
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L257dc
	adrp	x8, #4186112
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4206592
	ldr	x0, [x8, #3248]
	adrp	x8, #4186112
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4206592
	ldr	x0, [x8, #3240]
	adrp	x8, #4182016
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #4186112
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L256b0
L257b4:
	adrp	x8, #4186112
	ldr	x1, [x8, #2872]  // sel createCustom
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L256b8
L257c8:
	adrp	x8, #4186112
	ldr	x1, [x8, #2888]  // sel toggleRec
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L256b8
L257dc:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x22, [x8, #2728]
	cmp	x0, #2
	b.ne	L258e8
	adrp	x0, #3936256  // str "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430?"
	add	x0, x0, #576
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3936256  // str "\u0427\u0435\u043b\u043e\u0432\u0435\u043a \u0441\u043c\u043e\u0436\u0435\u0442 \u0441\u043d\u043e\u0432\u0430 \u043c\u0435\u043d\u044f\u0442\u044c \u0441\u0432\u043e\u0439 \u0446\u0432\u0435\u0442 \u043d\u0438\u043a\u0430, \u0440\u0430\u043c\u043a\u0443 \u0438 \u043a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436 \u0441 \u043b\u044e\u0431\u043e\u0433\u043e \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u2014 \u043f\u0435\u0440\u0432\u043e\u0435, \u0441 \u043a\u043e\u0442\u043e\u0440\u043e\u0433\u043e \u043e\u043d \u044d\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0435\u0442, \u0441\u0442\u0430\u043d\u0435\u0442 \u043d\u043e\u0432\u044b\u043c."
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3936256  // str "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"
	add	x0, x0, #640
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3936256  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3829760
	ldr	x8, [x8, #768]
	str	x8, [sp, #96]
	adrp	x8, #2338816
	ldr	d0, [x8, #1600]
	str	d0, [sp, #104]
	adr	x8, #864
	nop
	adrp	x9, #3829760
	add	x9, x9, #2176
	stp	x8, x9, [sp, #112]
	add	x8, sp, #96
	add	x26, x8, #32
	sub	x1, x29, #168
	mov	x0, x26
	bl	imp_objc_copyWeak
	adrp	x8, #4186112
	ldr	x1, [x8, #2904]  // sel showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm:
	add	x7, sp, #96
	mov	x0, x22
	mov	x2, x21
	mov	x3, x23
	mov	x4, x24
	mov	x5, x25
	mov	x6, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	b	L259b4
L258e8:
	adrp	x0, #3936256  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0432\u0441\u0435 \u0431\u0435\u0439\u0434\u0436\u0438 \u044d\u0442\u043e\u0433\u043e \u0447\u0435\u043b\u043e\u0432\u0435\u043a\u0430?"
	add	x0, x0, #704
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3936256  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3936256  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3829760
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x8, #2338816
	ldr	d0, [x8, #1600]
	str	d0, [sp, #64]
	adr	x8, #948
	nop
	adrp	x9, #3829760
	add	x9, x9, #2176
	stp	x8, x9, [sp, #72]
	add	x8, sp, #56
	add	x25, x8, #32
	sub	x1, x29, #168
	mov	x0, x25
	bl	imp_objc_copyWeak
	adrp	x8, #4186112
	ldr	x1, [x8, #2904]  // sel showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm:
	add	x7, sp, #56
	mov	x0, x22
	mov	x2, x21
	mov	x3, x23
	mov	x4, #0
	mov	x5, x24
	mov	x6, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
L259b4:
	bl	imp_objc_destroyWeak
	b	L256b8
L259bc:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x25
	b	L259e0
	mov	x19, x0
	mov	x0, x26
	b	L259e0
	mov	x19, x0
	mov	x0, x23
L259e0:
	bl	imp_objc_destroyWeak
	b	L259f0
	b	L259ec
L259ec:
	mov	x19, x0
L259f0:
	sub	x0, x29, #168
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 25e4c CLDAdminUserViewController -toggleRec v16@0:8
CLDAdminUserViewController_toggleRec_25e4c:
	adrp	x8, #4186112
	ldr	x1, [x8, #2880]  // sel toggleRecBad:
	mov	w2, #0
	b	imp_objc_msgSend

// @function 25e5c CLDAdminUserViewController -toggleRecBad: v20@0:8B16
CLDAdminUserViewController_toggleRecBad__25e5c:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x22, x2
	mov	x21, x0
	add	x0, sp, #104
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x26, #3829760
	ldr	x26, [x26, #768]
	str	x26, [sp, #64]
	adrp	x8, #2338816
	ldr	d8, [x8, #1600]
	str	d8, [sp, #72]
	adr	x8, #604
	nop
	adrp	x9, #3833856
	add	x9, x9, #384
	stp	x8, x9, [sp, #80]
	add	x8, sp, #64
	add	x27, x8, #32
	add	x1, sp, #104
	mov	x0, x27
	bl	imp_objc_copyWeak
	adrp	x8, #4186112
	ldr	x23, [x8, #2408]  // sel uid
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x20, L25f20
	mov	x0, x20
	bl	sub_21bc08
	cmp	w0, w22
	b.eq	L2605c
L25f20:
	adrp	x8, #4206592
	ldr	x19, [x8, #2728]
	str	x27, [sp]
	cbz	w22, L25f64
	adrp	x0, #3936256  // str "\u041f\u0440\u0438\u0447\u0438\u043d\u0430 \u00ab\u043d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e\u00bb"
	add	x0, x0, #768
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3936256  // str "\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0441\u043f\u0430\u043c\u0438\u0442, \u043e\u0431\u043c\u0430\u043d\u044b\u0432\u0430\u0435\u0442"
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x25, x0
	mov	w23, #0
	mov	w28, #1
	b	L25f94
L25f64:
	adrp	x0, #3936256  // str "\u041f\u0440\u0438\u0447\u0438\u043d\u0430 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0438\u0438"
	add	x0, x0, #800
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3936256  // str "\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0434\u0435\u043b\u0430\u0435\u0442 \u043a\u043b\u0430\u0441\u0441\u043d\u044b\u0435 \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x25, x0
	mov	w28, #0
	mov	w23, #1
L25f94:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x26, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #836
	nop
	adrp	x9, #3833856
	add	x9, x9, #464
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x26, x8, #40
	add	x1, sp, #104
	mov	x0, x26
	bl	imp_objc_copyWeak
	strb	w22, [sp, #56]
	add	x0, sp, #64
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #40]
	adrp	x8, #4182016
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	add	x6, sp, #8
	mov	x0, x19
	mov	x2, x21
	mov	x3, x24
	mov	x4, x27
	mov	x5, #0
	bl	imp_objc_msgSend
	cbz	w23, L26014
	mov	x0, x25
	bl	imp_objc_release
L26014:
	ldr	x27, [sp]
	cbnz	w28, L26040
	cbnz	w23, L2604c
L26020:
	cbz	w28, L2602c
L26024:
	mov	x0, x24
	bl	imp_objc_release
L2602c:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	b	L26090
L26040:
	mov	x0, x25
	bl	imp_objc_release
	cbz	w23, L26020
L2604c:
	mov	x0, x24
	bl	imp_objc_release
	cbnz	w28, L26024
	b	L2602c
L2605c:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x3, sp, #64
	mov	w1, #0
	mov	x2, #0
	bl	sub_21b89c
	mov	x0, x21
	bl	imp_objc_release
	add	x22, sp, #64
L26090:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_destroyWeak
	add	x0, sp, #104
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #224
	ret
	mov	x20, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	b	L260ec
	str	x27, [sp]
	mov	x20, x0
L260ec:
	ldr	x0, [sp]
	bl	imp_objc_destroyWeak
	add	x0, sp, #104
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 263a4 CLDAdminUserViewController -editCustom:field: v32@0:8@16q24
CLDAdminUserViewController_editCustom_field__263a4:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x22, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	add	x0, sp, #72
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4202496
	ldr	x19, [x8, #2728]
	cbz	x22, L26440
	adrp	x0, #3932160  // str "\u041e\u043f\u0438\u0441\u0430\u043d\u0438\u0435"
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	adrp	x0, #3932160  // str "\u0437\u0430 \u0447\u0442\u043e \u0432\u044b\u0434\u0430\u043d"
	add	x0, x0, #960
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2664]  // sel desc
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w28, #0
	mov	w21, #1
	b	L2648c
L26440:
	adrp	x0, #3932160  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	adrp	x0, #3932160  // str "\u0434\u043e 32 \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"
	add	x0, x0, #928
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4182016
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w21, #0
	mov	w28, #1
L2648c:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #2334720
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #300
	nop
	adrp	x9, #3829760
	add	x9, x9, #512
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x26, x8, #40
	add	x1, sp, #72
	mov	x0, x26
	bl	imp_objc_copyWeak
	str	x22, [sp, #64]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #48]
	adrp	x8, #4177920
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	add	x6, sp, #16
	mov	x0, x19
	mov	x2, x20
	ldr	x19, [sp, #8]
	mov	x3, x19
	mov	x4, x24
	mov	x5, x27
	bl	imp_objc_msgSend
	cbnz	w21, L26574
	cbnz	w28, L26580
L2651c:
	cbnz	w21, L2658c
L26520:
	cbnz	w28, L26598
L26524:
	cbnz	w21, L265a4
L26528:
	cbz	w28, L26534
L2652c:
	mov	x0, x19
	bl	imp_objc_release
L26534:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L26574:
	mov	x0, x25
	bl	imp_objc_release
	cbz	w28, L2651c
L26580:
	mov	x0, x25
	bl	imp_objc_release
	cbz	w21, L26520
L2658c:
	mov	x0, x24
	bl	imp_objc_release
	cbz	w28, L26524
L26598:
	mov	x0, x24
	bl	imp_objc_release
	cbz	w21, L26528
L265a4:
	mov	x0, x19
	bl	imp_objc_release
	cbnz	w28, L2652c
	b	L26534
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	b	L265c8
	mov	x19, x0
L265c8:
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2694c CLDAdminUserViewController -createCustom v16@0:8
CLDAdminUserViewController_createCustom_2694c:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x20, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	add	x0, sp, #48
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #4202496
	ldr	x21, [x8, #2728]
	adrp	x0, #3932160  // str "\u041a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436"
	add	x0, x0, #992
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3932160  // str "\u041f\u0443\u0441\u0442\u043e\u0439 \u2014 \u0447\u0435\u043b\u043e\u0432\u0435\u043a \u043d\u0430\u0441\u0442\u0440\u043e\u0438\u0442 \u0441\u0430\u043c"
	add	x0, x0, #1024
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #72]
	adrp	x0, #3932160  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"
	add	x0, x0, #1056
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #80]
	adrp	x26, #4202496
	ldr	x0, [x26, #2592]
	adrp	x8, #4177920
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3932160  // str "wand.and.stars"
	add	x8, x8, #1088
	adrp	x9, #3932160  // str "pencil"
	add	x9, x9, #1120
	stp	x8, x9, [sp, #56]
	ldr	x0, [x26, #2592]
	add	x2, sp, #56
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2334720
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #240
	nop
	adrp	x9, #3829760
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	add	x27, sp, #8
	add	x25, x27, #32
	add	x1, sp, #48
	mov	x0, x25
	bl	imp_objc_copyWeak
	adrp	x8, #4182016
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x27, [sp]
	mov	x0, x21
	mov	x2, x20
	mov	x3, x19
	mov	x4, #0
	mov	x5, x24
	mov	x6, x26
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	ldr	x8, [sp, #88]
	adrp	x9, #3825664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L26b1c
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
L26b1c:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	b	L26b34
	mov	x19, x0
L26b34:
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 26d08 CLDAdminUserViewController -createCustomFilled v16@0:8
CLDAdminUserViewController_createCustomFilled_26d08:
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
	adrp	x8, #4202496
	ldr	x20, [x8, #2728]
	adrp	x0, #3932160  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3932160  // str "\u0434\u043e 32 \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"
	add	x0, x0, #928
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3825664
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2334720
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #172
	nop
	adrp	x9, #3829760
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x8, #4177920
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
	b	L26e18
	mov	x19, x0
L26e18:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 27154 CLDAdminUserViewController -pickPictureFor: v24@0:8@16
CLDAdminUserViewController_pickPictureFor__27154:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	sub	x0, x29, #40
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #3821568
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2330624
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #152
	nop
	adrp	x9, #3821568
	add	x9, x9, #2272
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x19, x8, #40
	sub	x1, x29, #40
	mov	x0, x19
	bl	imp_objc_copyWeak
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	add	x1, sp, #8
	mov	x0, x21
	bl	sub_1d0784
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2799c CLDAdminUserViewController -.cxx_destruct v16@0:8
CLDAdminUserViewController__cxx_destruct_2799c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1872]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1868]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1864]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1852]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1860]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4202496
	ldrsw	x8, [x8, #1856]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
