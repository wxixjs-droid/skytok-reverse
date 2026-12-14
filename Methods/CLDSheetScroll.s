// @function 58efc CLDSheetScroll -touchesShouldCancelInContentView: B24@0:8@16
CLDSheetScroll_touchesShouldCancelInContentView__58efc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	adrp	x8, #3997696
	ldr	x20, [x8, #3592]
	adrp	x8, #3973120
	ldr	x21, [x8, #2928]  // sel class
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3973120
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	eor	w0, w19, #0x1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
