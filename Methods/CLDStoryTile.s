// @function 1b1e68 CLDStoryTile -tapped v16@0:8
CLDStoryTile_tapped_1b1e68:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #1912]  // sel aweme
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #1920]  // sel panel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2207744
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #714620
	str	d0, [sp, #16]
	adr	x8, #164
	nop
	adrp	x9, #2207744
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	adrp	x8, #2568192
	ldr	x1, [x8, #2424]  // sel presentingViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1b1f30
	adrp	x8, #2564096
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	add	x3, sp, #8
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1b1f3c
L1b1f30:
	mov	x0, x20
	mov	x1, #0
	bl	sub_1b1f7c
L1b1f3c:
	add	x0, sp, #8
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1b2384 CLDStoryTile -panel @16@0:8
CLDStoryTile_panel_1b2384:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2584576
	ldrsw	x8, [x8, #4020]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1b23a4 CLDStoryTile -setPanel: v24@0:8@16
CLDStoryTile_setPanel__1b23a4:
	mov	x1, x2
	adrp	x8, #2584576
	ldrsw	x8, [x8, #4020]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 1b23b8 CLDStoryTile -.cxx_destruct v16@0:8
CLDStoryTile__cxx_destruct_1b23b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2584576
	ldrsw	x8, [x8, #4020]
	add	x0, x0, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #2584576
	ldrsw	x8, [x8, #4016]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
