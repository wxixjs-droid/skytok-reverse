// @function d8584 CLDAvatarWeakBox -obj @16@0:8
CLDAvatarWeakBox_obj_d8584:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function d859c CLDAvatarWeakBox -setObj: v24@0:8@16
CLDAvatarWeakBox_setObj__d859c:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function d85a8 CLDAvatarWeakBox -.cxx_destruct v16@0:8
CLDAvatarWeakBox__cxx_destruct_d85a8:
	add	x0, x0, #8
	b	imp_objc_destroyWeak
