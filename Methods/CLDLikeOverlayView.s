// @function 10323c CLDLikeOverlayView -willMoveToSuperview: v24@0:8@16
CLDLikeOverlayView_willMoveToSuperview__10323c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x8, [x8, #1432]
	stp	x0, x8, [sp]
	adrp	x8, #3289088
	ldr	x1, [x8, #1056]  // sel willMoveToSuperview:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3289088
	ldr	x1, [x8, #1064]  // sel icon
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbnz	x20, L1032e4
	cbz	x19, L1032e4
	adrp	x21, #3317760
	ldr	x1, [x21, #2640]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1032e4
	adrp	x8, #3276800
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x1, [x21, #2640]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1032e4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 103300 CLDLikeOverlayView -icon @16@0:8
CLDLikeOverlayView_icon_103300:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3301376
	ldrsw	x8, [x8, #2952]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 103320 CLDLikeOverlayView -setIcon: v24@0:8@16
CLDLikeOverlayView_setIcon__103320:
	mov	x1, x2
	adrp	x8, #3301376
	ldrsw	x8, [x8, #2952]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 103334 CLDLikeOverlayView -.cxx_destruct v16@0:8
CLDLikeOverlayView__cxx_destruct_103334:
	adrp	x8, #3301376
	ldrsw	x8, [x8, #2952]
	add	x0, x0, x8
	b	imp_objc_destroyWeak
