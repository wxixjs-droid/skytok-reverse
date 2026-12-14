// @function 24bde8 CLDBannerCompBox +boxWith: @24@0:8@16
CLDBannerCompBox_class_boxWith__24bde8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1929216
	ldr	x20, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #936]  // sel setComp:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 24be4c CLDBannerCompBox -comp @16@0:8
CLDBannerCompBox_comp_24be4c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 24be64 CLDBannerCompBox -setComp: v24@0:8@16
CLDBannerCompBox_setComp__24be64:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function 24be70 CLDBannerCompBox -.cxx_destruct v16@0:8
CLDBannerCompBox__cxx_destruct_24be70:
	add	x0, x0, #8
	b	imp_objc_destroyWeak
