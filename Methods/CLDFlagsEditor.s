// @function 173508 CLDFlagsEditor -viewDidLoad v16@0:8
CLDFlagsEditor_viewDidLoad_173508:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2461696
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2842624
	ldr	x8, [x8, #1528]
	stp	x0, x8, [sp, #8]
	adrp	x8, #2813952
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #8
	bl	imp_objc_msgSendSuper2
	adrp	x0, #2605056  // str "\u0424\u043b\u0430\u0433\u0438 TikTok"
	add	x0, x0, #96
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2838528
	ldr	x0, [x8, #2640]
	adrp	x8, #2813952
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #3112]  // sel bg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2838528
	ldr	x0, [x8, #3256]
	bl	imp_objc_alloc
	adrp	x8, #2818048
	ldr	x1, [x8, #3008]  // sel initWithSearchResultsController:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2822144
	ldr	x1, [x8, #2952]  // sel setSearch:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2822144
	ldr	x20, [x8, #2960]  // sel search
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3016]  // sel setSearchResultsUpdater:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3024]  // sel setObscuresBackgroundDuringPresentation:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #2650112  // str "\u043a\u043b\u044e\u0447 \u0444\u043b\u0430\u0433\u0430"
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2984]  // sel searchBar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x20, [x8, #3048]  // sel navigationItem
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3056]  // sel setSearchController:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3064]  // sel setHidesSearchBarWhenScrolling:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #2838528
	ldr	x0, [x27, #3272]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x0, #2654208  // str "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0451"
	add	x0, x0, #0
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x5, [x8, #3984]  // sel resetAll
	adrp	x8, #2818048
	ldr	x1, [x8, #3208]  // sel initWithTitle:style:target:action:
	mov	x0, x22
	mov	x2, x21
	mov	x3, #0
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	str	x0, [sp, #24]
	ldr	x0, [x27, #3272]
	bl	imp_objc_alloc
	adrp	x8, #2830336
	ldr	x4, [x8, #3992]  // sel addKey
	adrp	x8, #2818048
	ldr	x22, [x8, #3264]  // sel initWithBarButtonSystemItem:target:action:
	mov	x1, x22
	mov	w2, #4
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	str	x0, [sp, #32]
	adrp	x8, #2838528
	ldr	x0, [x8, #2592]
	adrp	x8, #2813952
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3232]  // sel setRightBarButtonItems:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x27, #3272]
	bl	imp_objc_alloc
	adrp	x8, #2822144
	ldr	x4, [x8, #448]  // sel close
	mov	x1, x22
	mov	w2, #24
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3792]  // sel setLeftBarButtonItem:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2813952
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	adrp	x9, #2461696
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L173944
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L173944:
	bl	imp___stack_chk_fail

// @function 173948 CLDFlagsEditor -close v16@0:8
CLDFlagsEditor_close_173948:
	adrp	x8, #2818048
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #1
	mov	x3, #0
	b	imp_objc_msgSend

// @function 17395c CLDFlagsEditor -reload v16@0:8
CLDFlagsEditor_reload_17395c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2838528
	ldr	x20, [x8, #3096]
	bl	sub_235c48
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x22, [x8, #3728]  // sel allKeys
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	bl	sub_173b38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	bl	sub_173b38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #3800]  // sel allObjects
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2461696
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #969872
	adr	x8, #388
	nop
	adrp	x9, #2465792
	add	x9, x9, #784
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x21, [sp, #40]
	adrp	x8, #2818048
	ldr	x23, [x8, #1072]  // sel sortedArrayUsingComparator:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #8
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #4000]  // sel setKeys:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2822144
	ldr	x1, [x8, #2960]  // sel search
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #4008]  // sel updateSearchResultsForSearchController:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_release

// @function 173cc8 CLDFlagsEditor -updateSearchResultsForSearchController: v24@0:8@16
CLDFlagsEditor_updateSearchResultsForSearchController__173cc8:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #2984]  // sel searchBar
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2813952
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #4016]  // sel keys
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x22, L173de8
	adrp	x8, #2838528
	ldr	x0, [x8, #3032]
	adrp	x8, #2818048
	ldr	x1, [x8, #1056]  // sel predicateWithFormat:
	str	x20, [sp]
	adrp	x2, #2654208  // str "SELF CONTAINS[c] %@"
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x1, [x8, #1064]  // sel filteredArrayUsingPredicate:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #4024]  // sel setShown:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L173dfc
L173de8:
	adrp	x8, #2830336
	ldr	x1, [x8, #4024]  // sel setShown:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L173dfc:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2818048
	ldr	x1, [x8, #2384]  // sel tableView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 173e50 CLDFlagsEditor -tableView:numberOfRowsInSection: q32@0:8@16q24
CLDFlagsEditor_tableView_numberOfRowsInSection__173e50:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2830336
	ldr	x1, [x8, #4032]  // sel shown
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 173e9c CLDFlagsEditor -tableView:titleForFooterInSection: @32@0:8@16q24
CLDFlagsEditor_tableView_titleForFooterInSection__173e9c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2830336
	ldr	x1, [x8, #4016]  // sel keys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2654208  // str "\u041a\u043b\u044e\u0447\u0438, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 TikTok \u0437\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u043b: \u00ab\u00b7\u00bb \u0437\u043d\u0430\u0447\u0438\u0442 \u0432 \u044d\u0442\u043e\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u0438\u0437 \u043f\u0440\u043e\u0448\u043b\u044b\u0445. \u0411\u043e\u043b\u044c\u0448\u0438\u043d\u0441\u0442\u0432\u043e \u0444\u043b\u0430\u0433\u043e\u0432 \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430. \u041d\u0435\u043e\u0441\u0442\u043e\u0440\u043e\u0436\u043d\u043e\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u0435\u0442"
	add	x8, x8, #64
	adrp	x9, #2654208  // str "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e: \u043f\u043e\u043b\u0438\u0441\u0442\u0430\u0439 TikTok \u0438 \u043e\u0442\u043a\u0440\u043e\u0439 \u044d\u0442\u043e\u0442 \u044d\u043a\u0440\u0430\u043d \u0441\u043d\u043e\u0432\u0430."
	add	x9, x9, #96
	cmp	x0, #0
	csel	x0, x9, x8, eq
	bl	sub_38ac0
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 173f08 CLDFlagsEditor -addKey v16@0:8
CLDFlagsEditor_addKey_173f08:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	add	x0, sp, #56
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2842624
	ldr	x20, [x8, #24]
	adrp	x0, #2654208  // str "\u041d\u043e\u0432\u044b\u0439 \u0444\u043b\u0430\u0433"
	add	x0, x0, #128
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2654208  // str "\u043a\u043b\u044e\u0447 \u0438 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435: \u0447\u0438\u0441\u043b\u043e, \u0442\u0435\u043a\u0441\u0442 \u0438\u043b\u0438 JSON"
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2830336
	ldr	x21, [x8, #4040]  // sel addTextFieldWithConfigurationHandler:
	adrp	x2, #2543616
	add	x2, x2, #1152
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x2, #2543616
	add	x2, x2, #1184
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x25, #2842624
	ldr	x22, [x25, #32]
	adrp	x0, #2568192  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2830336
	ldr	x21, [x8, #896]  // sel actionWithTitle:style:handler:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2826240
	ldr	x22, [x8, #904]  // sel addAction:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x25, [x25, #32]
	adrp	x0, #2650112  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2457600
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #968140
	str	d0, [sp, #16]
	adr	x8, #544
	nop
	adrp	x9, #2539520
	add	x9, x9, #1216
	stp	x8, x9, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x23, x8, #40
	add	x1, sp, #56
	mov	x0, x23
	bl	imp_objc_copyWeak
	add	x4, sp, #8
	mov	x0, x25
	mov	x1, x21
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret
	b	L174154
L174154:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	L174168
	mov	x19, x0
L174168:
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1746e0 CLDFlagsEditor -tableView:cellForRowAtIndexPath: @32@0:8@16@24
CLDFlagsEditor_tableView_cellForRowAtIndexPath__1746e0:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x3
	mov	x19, x2
	mov	x22, x0
	adrp	x8, #2813952
	ldr	x23, [x8, #2544]  // sel dequeueReusableCellWithIdentifier:
	mov	x0, x3
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x2, #2613248  // str "f"
	add	x2, x2, #896
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L174750
	mov	x0, x23
	bl	imp_objc_retain
	b	L174774
L174750:
	adrp	x8, #2834432
	ldr	x0, [x8, #3064]
	bl	imp_objc_alloc
	adrp	x8, #2813952
	ldr	x1, [x8, #2552]  // sel initWithStyle:reuseIdentifier:
	adrp	x3, #2613248  // str "f"
	add	x3, x3, #896
	mov	w2, #3
	bl	imp_objc_msgSend
L174774:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2826240
	ldr	x1, [x8, #4032]  // sel shown
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2640]  // sel row
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	bl	sub_173b38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2813952
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	bl	sub_235c48
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2834432
	ldr	x0, [x8, #2640]
	adrp	x8, #2809856
	ldr	x28, [x8, #2720]  // sel shared
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #3208]  // sel surface
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L1748d4
	adrp	x8, #2809856
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2650112  // str "\u25cf "
	add	x0, x0, #288
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w27, #0
	mov	w20, #1
	b	L174904
L1748d4:
	mov	x0, x21
	bl	sub_235ce8
	cbz	w0, L174914
	adrp	x8, #2809856
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2650112  // str "\u00b7 "
	add	x0, x0, #320
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w20, #0
	mov	w27, #1
L174904:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L174920
L174914:
	mov	w20, #0
	mov	w27, #0
	mov	x22, x21
L174920:
	adrp	x8, #2813952
	ldr	x26, [x8, #2560]  // sel textLabel
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #3192]  // sel setText:
	str	x1, [sp, #24]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w27, L174968
	mov	x0, x25
	bl	imp_objc_release
L174968:
	cbz	w20, L174974
	mov	x0, x25
	bl	imp_objc_release
L174974:
	adrp	x8, #2834432
	ldr	x0, [x8, #2640]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x21, [sp, #48]
	str	x28, [sp, #32]
	cbz	x24, L1749bc
	adrp	x8, #2809856
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w21, #0
	mov	w20, #1
	b	L1749d8
L1749bc:
	adrp	x8, #2809856
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w20, #0
	mov	w21, #1
L1749d8:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2809856
	ldr	x25, [x8, #3072]  // sel setTextColor:
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w21, L174a2c
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L174a2c:
	cbz	w20, L174a40
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L174a40:
	adrp	x8, #2834432
	ldr	x0, [x8, #3112]
	adrp	x8, #2457600
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #2813952
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	str	x24, [sp, #40]
	cbz	x24, L174b58
	adrp	x8, #2834432
	ldr	x22, [x8, #2632]
	adrp	x0, #2650112  // str "SkyTok: %@ \u00b7 TikTok: %@"
	add	x0, x0, #352
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	bl	sub_174c80
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #56]
	bl	sub_174c80
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x27, x0, [sp]
	mov	x0, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #0
	mov	w24, #1
	b	L174b70
L174b58:
	ldr	x0, [sp, #56]
	bl	sub_174c80
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #1
L174b70:
	adrp	x8, #2813952
	ldr	x22, [x8, #2568]  // sel detailTextLabel
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #24]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L174bb0
	mov	x0, x23
	bl	imp_objc_release
L174bb0:
	cbz	w24, L174bd4
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L174bd4:
	adrp	x8, #2834432
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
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
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue

// @function 174e80 CLDFlagsEditor -setOverride:forKey: v32@0:8@16@24
CLDFlagsEditor_setOverride_forKey__174e80:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	bl	sub_173b38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x19, L174efc
	adrp	x8, #2813952
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x21
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	b	L174f10
L174efc:
	adrp	x8, #2813952
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L174f10:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2834432
	ldr	x0, [x8, #2568]
	adrp	x8, #2809856
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2650112  // str "flags.overrides"
	add	x3, x3, #384
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 174f88 CLDFlagsEditor -tableView:didSelectRowAtIndexPath: v32@0:8@16@24
CLDFlagsEditor_tableView_didSelectRowAtIndexPath__174f88:
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x3
	mov	x28, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2824]  // sel deselectRowAtIndexPath:animated:
	str	x20, [sp, #24]
	mov	x0, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #2826240
	ldr	x1, [x8, #4032]  // sel shown
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2809856
	ldr	x1, [x8, #2640]  // sel row
	str	x21, [sp, #16]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	sub	x0, x29, #112
	mov	x1, x28
	bl	imp_objc_initWeak
	adrp	x8, #2834432
	ldr	x23, [x8, #24]
	adrp	x0, #2646016  // str "\u0421\u0435\u0439\u0447\u0430\u0441: "
	add	x0, x0, #416
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_235c48
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2809856
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_174c80
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2822144
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	mov	x0, x23
	mov	x2, x22
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2834432
	ldr	x19, [x8, #32]
	adrp	x0, #2646016  // str "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c (1)"
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-160]
	nop
	ldr	d8, #963828
	stur	d8, [x29, #-152]
	adr	x8, #1156
	nop
	adrp	x20, #2535424
	add	x20, x20, #1216
	stp	x8, x20, [x29, #-144]
	sub	x8, x29, #160
	add	x21, x8, #40
	sub	x1, x29, #112
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	stur	x0, [x29, #-128]
	adrp	x8, #2822144
	ldr	x26, [x8, #896]  // sel actionWithTitle:style:handler:
	sub	x4, x29, #160
	mov	x0, x19
	mov	x1, x26
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2822144
	ldr	x27, [x8, #904]  // sel addAction:
	mov	x0, x23
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	str	x28, [sp]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2834432
	ldr	x19, [x8, #32]
	adrp	x0, #2646016  // str "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c (0)"
	add	x0, x0, #480
	str	x21, [sp, #8]
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2453504
	ldr	x8, [x8, #768]
	str	x8, [sp, #128]
	str	d8, [sp, #136]
	adr	x8, #1080
	nop
	stp	x8, x20, [sp, #144]
	add	x8, sp, #128
	add	x24, x8, #40
	sub	x1, x29, #112
	mov	x0, x24
	bl	imp_objc_copyWeak
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #160]
	add	x4, sp, #128
	mov	x0, x19
	mov	x1, x26
	mov	x2, x28
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2834432
	ldr	x21, [x8, #32]
	adrp	x0, #2646016  // str "\u0421\u0432\u043e\u0451 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435\u2026"
	add	x0, x0, #512
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	str	d8, [sp, #88]
	adr	x8, #1036
	nop
	stp	x8, x20, [sp, #96]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x28, x0
	str	x0, [sp, #112]
	add	x8, sp, #80
	add	x22, x8, #40
	sub	x1, x29, #112
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x4, sp, #80
	mov	x0, x21
	mov	x1, x26
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_173b38
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L175418
	adrp	x8, #2834432
	ldr	x21, [x8, #32]
	adrp	x0, #2576384  // str "\u041a\u0430\u043a \u0432 TikTok"
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	str	d8, [sp, #40]
	adr	x8, #2384
	nop
	stp	x8, x20, [sp, #48]
	add	x8, sp, #32
	add	x25, x8, #40
	sub	x1, x29, #112
	mov	x0, x25
	bl	imp_objc_copyWeak
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #64]
	add	x4, sp, #32
	mov	x0, x21
	mov	x1, x26
	mov	x2, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
L175418:
	adrp	x8, #2834432
	ldr	x21, [x8, #32]
	adrp	x0, #2560000  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x19
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x1, [x8, #2832]  // sel cellForRowAtIndexPath:
	ldp	x2, x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2448]  // sel popoverPresentationController
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2813952
	ldr	x1, [x8, #2472]  // sel setSourceView:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2805760
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	ldr	x0, [sp]
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldur	x0, [x29, #-128]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	sub	x0, x29, #112
	bl	imp_objc_destroyWeak
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	add	sp, sp, #352
	ret
	b	L17558c
	mov	x19, x0
	b	L1755bc
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	b	L1755ac
	b	L1755a8
L17558c:
	mov	x19, x0
	b	L1755b4
	mov	x19, x0
	mov	x0, x21
	b	L1755c0
	mov	x19, x0
	b	L1755c4
L1755a8:
	mov	x19, x0
L1755ac:
	mov	x0, x22
	bl	imp_objc_destroyWeak
L1755b4:
	mov	x0, x24
	bl	imp_objc_destroyWeak
L1755bc:
	ldr	x0, [sp, #8]
L1755c0:
	bl	imp_objc_destroyWeak
L1755c4:
	sub	x0, x29, #112
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 175d28 CLDFlagsEditor -resetAll v16@0:8
CLDFlagsEditor_resetAll_175d28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2830336
	ldr	x0, [x8, #2568]
	adrp	x8, #2805760
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2646016  // str "flags.overrides"
	add	x3, x3, #384
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2805760
	ldr	x1, [x8, #3448]  // sel reload
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 175dec CLDFlagsEditor -.cxx_destruct v16@0:8
CLDFlagsEditor__cxx_destruct_175dec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2834432
	ldrsw	x8, [x8, #3708]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2834432
	ldrsw	x8, [x8, #3704]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2834432
	ldrsw	x8, [x8, #3700]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
