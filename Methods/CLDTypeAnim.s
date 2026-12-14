// @function c5e20 CLDTypeAnim -canvas @16@0:8
CLDTypeAnim_canvas_c5e20:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function c5e38 CLDTypeAnim -setCanvas: v24@0:8@16
CLDTypeAnim_setCanvas__c5e38:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function c5e44 CLDTypeAnim -hole {CGRect={CGPoint=dd}{CGSize=dd}}16@0:8
CLDTypeAnim_hole_c5e44:
	ldp	d0, d1, [x0, #24]
	ldp	d2, d3, [x0, #40]
	ret

// @function c5e50 CLDTypeAnim -setHole: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDTypeAnim_setHole__c5e50:
	str	d0, [x0, #24]
	str	d1, [x0, #32]
	str	d2, [x0, #40]
	str	d3, [x0, #48]
	ret

// @function c5e78 CLDTypeAnim -.cxx_destruct v16@0:8
CLDTypeAnim__cxx_destruct_c5e78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_destroyWeak
