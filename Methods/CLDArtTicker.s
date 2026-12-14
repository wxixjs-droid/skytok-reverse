// @function 53d9c CLDArtTicker -tick: v24@0:8@16
CLDArtTicker_tick__53d9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #3993600
	ldr	x21, [x8, #3176]  // sel view
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L53df8
	adrp	x8, #4001792
	ldr	x1, [x8, #1544]  // sel step:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L53e08
L53df8:
	adrp	x8, #3997696
	ldr	x1, [x8, #1208]  // sel invalidate
	mov	x0, x19
	bl	imp_objc_msgSend
L53e08:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 53e24 CLDArtTicker -view @16@0:8
CLDArtTicker_view_53e24:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 53e3c CLDArtTicker -setView: v24@0:8@16
CLDArtTicker_setView__53e3c:
	mov	x1, x2
	add	x0, x0, #8
	b	imp_objc_storeWeak

// @function 53e48 CLDArtTicker -.cxx_destruct v16@0:8
CLDArtTicker__cxx_destruct_53e48:
	add	x0, x0, #8
	b	imp_objc_destroyWeak
