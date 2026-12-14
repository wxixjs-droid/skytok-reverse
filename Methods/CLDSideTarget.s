// @function 1c38ac CLDSideTarget +tap: v24@0:8@16
CLDSideTarget_class_tap__1c38ac:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2510848
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2490368
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2490368
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2510848
	ldr	x20, [x8, #2744]
	adrp	x21, #2134016
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	nop
	ldr	d8, #642340
	str	d8, [sp, #48]
	adr	x8, #176
	nop
	adrp	x9, #2134016
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x21, [sp]
	adr	x8, #232
	nop
	adrp	x9, #2134016
	add	x9, x9, #3584
	str	d8, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x0, [sp, #32]
	adrp	x8, #2490368
	ldr	x19, [x8, #1256]  // sel animateWithDuration:animations:completion:
	bl	imp_objc_retain
	mov	x21, x0
	nop
	ldr	d0, #642560
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #4739072
	ldrb	w8, [x8, #2464]
	cmp	w8, #0
	cset	w0, eq
	bl	sub_1c3684
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret
