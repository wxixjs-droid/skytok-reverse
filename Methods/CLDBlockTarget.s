// @function 5830c CLDBlockTarget -fire: v24@0:8@16
CLDBlockTarget_fire__5830c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3981312
	ldr	x21, [x8, #1800]  // sel block
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L58380
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x0, #16]
	mov	x1, x19
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
L58380:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 58394 CLDBlockTarget -block @?16@0:8
CLDBlockTarget_block_58394:
	mov	w2, #8
	mov	w3, #0
	b	imp_objc_getProperty

// @function 583a0 CLDBlockTarget -setBlock: v24@0:8@?16
CLDBlockTarget_setBlock__583a0:
	mov	w3, #8
	b	imp_objc_setProperty_nonatomic_copy

// @function 583a8 CLDBlockTarget -.cxx_destruct v16@0:8
CLDBlockTarget__cxx_destruct_583a8:
	add	x0, x0, #8
	mov	x1, #0
	b	imp_objc_storeStrong
