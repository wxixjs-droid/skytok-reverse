// @function 2070f0 CLDRepostWindow -.cxx_destruct v16@0:8
CLDRepostWindow__cxx_destruct_2070f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2240512
	ldrsw	x8, [x8, #712]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2240512
	ldrsw	x8, [x8, #708]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2240512
	ldrsw	x8, [x8, #704]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
