// @function 1b2fc CLDComposeFAB -setHighlighted: v20@0:8B16
CLDComposeFAB_setHighlighted__1b2fc:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4251648
	ldr	x8, [x8, #1192]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #4227072
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4247552
	ldr	x0, [x8, #2744]
	adrp	x8, #3870720
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2379776
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #68
	nop
	adrp	x9, #3870720
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #4227072
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #2379776
	ldr	d0, [x8, #1888]
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 1b41c CLDComposeFAB -target @16@0:8
CLDComposeFAB_target_1b41c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4251648
	ldrsw	x8, [x8, #1844]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1b43c CLDComposeFAB -setTarget: v24@0:8@16
CLDComposeFAB_setTarget__1b43c:
	mov	x1, x2
	adrp	x8, #4251648
	ldrsw	x8, [x8, #1844]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 1b450 CLDComposeFAB -.cxx_destruct v16@0:8
CLDComposeFAB__cxx_destruct_1b450:
	adrp	x8, #4251648
	ldrsw	x8, [x8, #1844]
	add	x0, x0, x8
	b	imp_objc_destroyWeak
