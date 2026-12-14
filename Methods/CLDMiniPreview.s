// @function 4d920 CLDMiniPreview +previewWithDraw: @24@0:8@?16
CLDMiniPreview_class_previewWithDraw__4d920:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, x2
	adrp	x8, #4042752
	ldr	x19, [x8, #3528]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_alloc
	adrp	x8, #4018176
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4631389266797133824
	fmov	d2, x8
	fmov	d3, #26.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1240]  // sel setDraw:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4022272
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x0, [x8, #2696]
	adrp	x8, #4018176
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4022272
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x19
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 4da0c CLDMiniPreview -drawRect: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDMiniPreview_drawRect__4da0c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4026368
	ldr	x20, [x8, #1248]  // sel draw
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L4da98
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_UIGraphicsGetCurrentContext
	mov	x21, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, x21
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L4da98:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 4dac4 CLDMiniPreview -.cxx_destruct v16@0:8
CLDMiniPreview__cxx_destruct_4dac4:
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2120]
	add	x0, x0, x8
	mov	x1, #0
	b	imp_objc_storeStrong
