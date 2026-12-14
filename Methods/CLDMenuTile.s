// @function 64a50 CLDMenuTile -setHighlighted: v20@0:8B16
CLDMenuTile_setHighlighted__64a50:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #3952640
	ldr	x8, [x8, #1352]
	stp	x0, x8, [x29, #-32]
	adrp	x8, #3928064
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	sub	x0, x29, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3948544
	ldr	x0, [x8, #2744]
	cmp	w19, #0
	adrp	x8, #2080768
	ldr	d0, [x8, #1632]
	nop
	ldr	d1, [x8, #2976]
	fcsel	d0, d1, d0, ne
	adrp	x8, #3571712
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2080768
	ldr	d1, [x8, #1600]
	str	d1, [sp, #8]
	adr	x8, #84
	nop
	adrp	x9, #3571712
	add	x9, x9, #3824
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #3923968
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2080768
	ldr	d2, [x8, #2008]
	fmov	d1, xzr
	fmov	d3, xzr
	mov	x3, sp
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 64bd8 CLDMenuTile -.cxx_destruct v16@0:8
CLDMenuTile__cxx_destruct_64bd8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3952640
	ldrsw	x8, [x8, #2448]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3952640
	ldrsw	x8, [x8, #2444]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
