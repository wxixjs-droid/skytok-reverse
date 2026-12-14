// @function 16b49c CLDSkipPill -back v16@0:8
CLDSkipPill_back_16b49c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x21, #2916352
	ldr	x20, [x21, #1992]
	cbnz	x20, L16b4ec
	adrp	x8, #2871296
	ldr	x0, [x8, #3096]
	adrp	x8, #2850816
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #1992]
	str	x0, [x21, #1992]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x20, [x21, #1992]
L16b4ec:
	adrp	x8, #2871296
	ldr	x21, [x8, #2576]
	adrp	x8, #2863104
	ldr	x22, [x8, #3712]  // sel backTo
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2846720
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	sub_16b56c
	adrp	x8, #2863104
	ldr	x1, [x8, #3720]  // sel hideNow
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 16b758 CLDSkipPill -hideNow v16@0:8
CLDSkipPill_hideNow_16b758:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2871296
	ldr	x8, [x8, #2744]
	adrp	x9, #2494464
	ldr	x9, [x9, #768]
	stp	x0, x9, [sp, #32]
	nop
	ldr	d0, #1003204
	str	d0, [sp, #48]
	adr	x10, #92
	nop
	adrp	x11, #2494464
	add	x11, x11, #2368
	stp	x10, x11, [sp, #56]
	str	x0, [sp, #72]
	str	x9, [sp]
	adr	x9, #84
	nop
	adrp	x10, #2494464
	add	x10, x10, #3584
	str	d0, [sp, #8]
	stp	x9, x10, [sp, #16]
	adrp	x9, #2850816
	ldr	x1, [x9, #1256]  // sel animateWithDuration:animations:completion:
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

// @function 16b854 CLDSkipPill -setBackTo: v24@0:8d16
CLDSkipPill_setBackTo__16b854:
	adrp	x8, #2875392
	ldrsw	x8, [x8, #3696]
	str	d0, [x0, x8]
	ret
