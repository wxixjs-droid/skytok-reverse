// @function 239ce4 CLDTapFirst +shared @16@0:8
CLDTapFirst_class_shared_239ce4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4259840
	ldr	x8, [x8, #544]
	cmn	x8, #1
	b.ne	L239d0c
L239cfc:
	adrp	x8, #4259840
	ldr	x0, [x8, #536]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L239d0c:
	adrp	x0, #4259840
	add	x0, x0, #544
	adrp	x1, #1740800
	add	x1, x1, #3472
	bl	imp_dispatch_once
	b	L239cfc

// @function 239d58 CLDTapFirst +arm: v24@0:8@16
CLDTapFirst_class_arm__239d58:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x22, [x8, #3352]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #2002944
	ldr	x23, [x8, #2720]  // sel shared
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2023424
	ldr	x3, [x8, #192]  // sel tap:
	adrp	x8, #2007040
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2007040
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 239e44 CLDTapFirst -tap: v24@0:8@16
CLDTapFirst_tap__239e44:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2002944
	ldr	x20, [x8, #3176]  // sel view
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x0, [x8, #3056]
	adrp	x8, #2002944
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L239ecc
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L239ed0
L239ecc:
	mov	x20, #0
L239ed0:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2007040
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L239fb0
	adrp	x8, #2007040
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L239fb0
	adrp	x8, #2027520
	ldr	x21, [x8, #2744]
	adrp	x22, #1650688
	ldr	x22, [x22, #768]
	str	x22, [sp, #40]
	nop
	ldr	d8, #157476
	str	d8, [sp, #48]
	adr	x8, #180
	nop
	adrp	x9, #1650688
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	str	x20, [sp, #72]
	str	x22, [sp]
	str	d8, [sp, #8]
	adr	x8, #232
	nop
	adrp	x9, #1650688
	add	x9, x9, #3584
	stp	x8, x9, [sp, #16]
	bl	imp_objc_retain
	mov	x22, x0
	str	x20, [sp, #32]
	adrp	x8, #2007040
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	nop
	ldr	d0, #157496
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2007040
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	x0, x22
	mov	w2, #64
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L239fb0:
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
