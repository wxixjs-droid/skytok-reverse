// @function 1de42c CLDAlarmTarget +close: v24@0:8@16
CLDAlarmTarget_class_close__1de42c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #4628480
	ldr	x0, [x21, #2736]
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L1de518
	adrp	x8, #2379776
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1de518
	ldr	x0, [x21, #2736]
	str	xzr, [x21, #2736]
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x21, [x8, #2744]
	adrp	x22, #2023424
	ldr	x22, [x22, #768]
	str	x22, [sp, #40]
	nop
	ldr	d8, #532900
	str	d8, [sp, #48]
	adr	x8, #156
	nop
	adrp	x9, #2023424
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x22, [sp]
	str	d8, [sp, #8]
	adr	x8, #136
	nop
	adrp	x9, #2023424
	add	x9, x9, #3584
	stp	x8, x9, [sp, #16]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #2379776
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	nop
	ldr	d0, #533004
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L1de518:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret

// @function 1de568 CLDAlarmTarget +press v16@0:8
CLDAlarmTarget_class_press_1de568:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2400256
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2379776
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
