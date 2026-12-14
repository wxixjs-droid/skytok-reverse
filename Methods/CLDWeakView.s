// @function 12112c CLDWeakView -view @16@0:8
CLDWeakView_view_12112c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 121144 CLDWeakView -setView: v24@0:8@16
CLDWeakView_setView__121144:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function 121150 CLDWeakView -.cxx_destruct v16@0:8
CLDWeakView__cxx_destruct_121150:
	add	x0, x0, #8
	b	imp_objc_destroyWeak
