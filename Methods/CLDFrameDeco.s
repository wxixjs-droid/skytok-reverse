// @function d77b8 CLDFrameDeco -picture @16@0:8
CLDFrameDeco_picture_d77b8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2860]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function d77d8 CLDFrameDeco -setPicture: v24@0:8@16
CLDFrameDeco_setPicture__d77d8:
	mov	x1, x2
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2860]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function d783c CLDFrameDeco -setCoveredAt: v24@0:8d16
CLDFrameDeco_setCoveredAt__d783c:
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2872]
	str	d0, [x0, x8]
	ret

// @function d784c CLDFrameDeco -cover @16@0:8
CLDFrameDeco_cover_d784c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2876]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function d786c CLDFrameDeco -setCover: v24@0:8@16
CLDFrameDeco_setCover__d786c:
	mov	x1, x2
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2876]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function d7880 CLDFrameDeco -.cxx_destruct v16@0:8
CLDFrameDeco__cxx_destruct_d7880:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2876]
	add	x0, x0, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #3481600
	ldrsw	x8, [x8, #2860]
	add	x0, x19, x8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_destroyWeak
