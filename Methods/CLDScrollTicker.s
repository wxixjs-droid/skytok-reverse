// @function 188c10 CLDScrollTicker +tick: v24@0:8@16
CLDScrollTicker_class_tick__188c10:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4980736
	add	x0, x0, #1336
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #328]  // sel animationKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbnz	x0, L188c98
	adrp	x8, #2744320
	ldr	x1, [x8, #1808]  // sel isDragging
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L188d64
L188c98:
	mov	w23, #1
L188c9c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2732032
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L188cdc
	tbz	w23, #0, L188ce8
	mov	x0, x21
	bl	imp_objc_release
	b	L188d38
L188cdc:
	mov	x0, x21
	bl	imp_objc_release
	b	L188d08
L188ce8:
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #4980736
	ldr	d9, [x8, #1344]
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d8, d9
	b.le	L188d38
L188d08:
	adrp	x8, #2732032
	ldr	x1, [x8, #1208]  // sel invalidate
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4980736
	ldr	x0, [x8, #1352]
	str	xzr, [x8, #1352]
	bl	imp_objc_release
	cbz	x20, L188d40
	mov	x0, x20
	bl	sub_188d9c
	b	L188d40
L188d38:
	mov	x0, x20
	bl	sub_188d9c
L188d40:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
L188d64:
	adrp	x8, #2744320
	ldr	x1, [x8, #1816]  // sel isDecelerating
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	b	L188c9c
	b	L188d80
L188d80:
	cmp	w1, #1
	b.ne	L188d94
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L188d40
L188d94:
	bl	imp__Unwind_Resume
	brk	#0x1
