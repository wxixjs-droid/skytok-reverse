// @function 1499dc CLDWeakBox -obj @16@0:8
CLDWeakBox_obj_1499dc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1499f4 CLDWeakBox -setObj: v24@0:8@16
CLDWeakBox_setObj__1499f4:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function 149a00 CLDWeakBox -.cxx_destruct v16@0:8
CLDWeakBox__cxx_destruct_149a00:
	add	x0, x0, #8
	b	imp_objc_destroyWeak
