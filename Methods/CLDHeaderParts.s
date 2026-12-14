// @function 202b70 CLDHeaderParts -comp @16@0:8
CLDHeaderParts_comp_202b70:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 202b88 CLDHeaderParts -setComp: v24@0:8@16
CLDHeaderParts_setComp__202b88:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function 202b94 CLDHeaderParts -.cxx_destruct v16@0:8
CLDHeaderParts__cxx_destruct_202b94:
	add	x0, x0, #8
	b	imp_objc_destroyWeak
