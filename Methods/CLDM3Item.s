// @function 10e628 CLDM3Item -source @16@0:8
CLDM3Item_source_10e628:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2972]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 10e648 CLDM3Item -setSource: v24@0:8@16
CLDM3Item_setSource__10e648:
	mov	x1, x2
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2972]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 10e69c CLDM3Item -.cxx_destruct v16@0:8
CLDM3Item__cxx_destruct_10e69c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2972]
	add	x0, x0, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2968]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2964]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2960]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2956]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
