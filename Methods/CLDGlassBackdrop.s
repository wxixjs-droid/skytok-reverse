// @function 48ec8 CLDGlassBackdrop +layerClass #16@0:8
CLDGlassBackdrop_class_layerClass_48ec8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #3805184  // str "CABackdropLayer"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	cbnz	x0, L48ef4
	adrp	x8, #4063232
	ldr	x0, [x8, #3496]
	adrp	x8, #4038656
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
L48ef4:
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
