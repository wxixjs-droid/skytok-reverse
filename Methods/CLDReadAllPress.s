// @function 1f7d90 CLDReadAllPress +shared @16@0:8
CLDReadAllPress_class_shared_1f7d90:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4526080
	ldr	x8, [x8, #3192]
	cmn	x8, #1
	b.ne	L1f7db8
L1f7da8:
	adrp	x8, #4526080
	ldr	x0, [x8, #3184]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L1f7db8:
	adrp	x0, #4526080
	add	x0, x0, #3192
	adrp	x1, #2007040
	add	x1, x1, #3600
	bl	imp_dispatch_once
	b	L1f7da8

// @function 1f7e04 CLDReadAllPress -pressed: v24@0:8@16
CLDReadAllPress_pressed__1f7e04:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x2
	adrp	x8, #2277376
	ldr	x1, [x8, #1400]  // sel state
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1f7f98
	adrp	x8, #2297856
	ldr	x0, [x8, #3416]
	adrp	x8, #2277376
	ldr	x1, [x8, #984]  // sel topViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1f7f80
	adrp	x8, #2297856
	ldr	x0, [x8, #2568]
	adrp	x8, #2273280
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2015232  // str "feature.readAll"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L1f7f80
	adrp	x8, #2297856
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2277376
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2297856
	ldr	x20, [x8, #2728]
	adrp	x0, #2150400  // str "\u041f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0432\u0441\u0435?"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2150400  // str "\u0427\u0438\u0441\u043b\u043e \u043d\u0430 \u043a\u043d\u043e\u043f\u043a\u0435 \u043f\u0440\u043e\u043f\u0430\u0434\u0451\u0442 \u0438 \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f, \u043a\u043e\u0433\u0434\u0430 \u043f\u0440\u0438\u0434\u0451\u0442 \u0447\u0442\u043e-\u0442\u043e \u043d\u043e\u0432\u043e\u0435."
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2150400  // str "\u041f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2027520  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #2904]  // sel showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm:
	adrp	x7, #2007040
	add	x7, x7, #3632
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	x4, x22
	mov	x5, x23
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1f7f80:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L1f7f98:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
