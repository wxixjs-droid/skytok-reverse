// @function 179abc CLDChipTarget +tap: v24@0:8@16
CLDChipTarget_class_tap__179abc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2813952
	ldr	x0, [x8, #2720]
	adrp	x8, #2789376
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x20, [x8, #32]  // sel folderID
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L179ba4
	adrp	x23, #5042176
	ldr	x21, [x23, #896]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w21, L179bbc
	ldr	x0, [x23, #896]
	str	xzr, [x23, #896]
	bl	imp_objc_release
	bl	sub_179c90
	adrp	x0, #5042176
	add	x0, x0, #904
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2797568
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	b	L179c70
L179ba4:
	mov	x0, x19
	mov	x1, #0
	mov	x2, #0
	mov	x3, #0
	bl	sub_17982c
	b	L179c78
L179bbc:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #896]
	str	x0, [x23, #896]
	mov	x0, x8
	bl	imp_objc_release
	bl	sub_179c90
	adrp	x0, #5042176
	add	x0, x0, #904
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #2797568
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2789376
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x23, L179c78
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_17ecd8
L179c70:
	mov	x0, x20
	bl	imp_objc_release
L179c78:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 179f34 CLDChipTarget +hold: v24@0:8@16
CLDChipTarget_class_hold__179f34:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #1400]  // sel state
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L17a31c
	adrp	x8, #2789376
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2809856
	ldr	x21, [x8, #32]  // sel folderID
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L17a314
	adrp	x8, #2813952
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2793472
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2793472
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L17a2fc
	adrp	x8, #2813952
	ldr	x23, [x8, #368]
	adrp	x8, #2789376
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2539520  // str "name"
	add	x2, x2, #1792
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #80]  // sel withTitle:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2809856
	ldr	x24, [x8, #2632]
	adrp	x0, #2625536  // str "\u0427\u0430\u0442\u043e\u0432 \u0432 \u043f\u0430\u043f\u043a\u0435: %lu"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2785280
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2789376
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #128]  // sel subtitle:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x0, #2625536  // str "\u041f\u0435\u0440\u0435\u0438\u043c\u0435\u043d\u043e\u0432\u0430\u0442\u044c"
	add	x0, x0, #1632
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x27, #2433024
	ldr	x27, [x27, #768]
	str	x27, [sp, #88]
	nop
	ldr	d8, #943376
	str	d8, [sp, #96]
	adr	x8, #18728
	nop
	adrp	x28, #2433024
	add	x28, x28, #2368
	stp	x8, x28, [sp, #104]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #120]
	adrp	x8, #2805760
	ldr	x26, [x8, #136]  // sel item:title:detail:tap:
	adrp	x2, #2539520  // str "pencil"
	add	x2, x2, #1120
	add	x5, sp, #88
	mov	x0, x23
	mov	x1, x26
	mov	x3, x24
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2625536  // str "\u0421\u043e\u0441\u0442\u0430\u0432 \u043f\u0430\u043f\u043a\u0438"
	add	x0, x0, #1664
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x27, [sp, #48]
	str	d8, [sp, #56]
	adr	x8, #19228
	nop
	stp	x8, x28, [sp, #64]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #80]
	adrp	x2, #2560000  // str "person.2"
	add	x2, x2, #4000
	add	x5, sp, #48
	mov	x0, x23
	mov	x1, x26
	mov	x3, x24
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2625536  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043f\u0430\u043f\u043a\u0443"
	add	x0, x0, #1696
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2625536  // str "\u0427\u0430\u0442\u044b \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"
	add	x0, x0, #1728
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x27, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #20332
	nop
	stp	x8, x28, [sp, #24]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2805760
	ldr	x1, [x8, #144]  // sel danger:title:detail:tap:
	adrp	x2, #2539520  // str "trash"
	add	x2, x2, #128
	add	x5, sp, #8
	mov	x0, x23
	mov	x3, x24
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2547712  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2805760
	ldr	x1, [x8, #112]  // sel quiet:tap:
	mov	x0, x23
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2805760
	ldr	x1, [x8, #120]  // sel show
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L17a2fc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L17a314:
	mov	x0, x20
	bl	imp_objc_release
L17a31c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	ret
