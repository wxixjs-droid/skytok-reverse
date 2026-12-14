// @function 207144 CLDRepostTarget +stopTapped v16@0:8
CLDRepostTarget_class_stopTapped_207144:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #4460544
	ldrb	w8, [x8, #3432]
	cmp	w8, #1
	b.ne	L20717c
	adrp	x8, #4460544
	mov	w9, #1
	strb	w9, [x8, #3433]
	b	L207224
L20717c:
	adrp	x8, #4460544
	ldr	x0, [x8, #3440]
	bl	imp_objc_retain
	adrp	x8, #2232320
	ldr	x19, [x8, #2744]
	adrp	x20, #1855488
	ldr	x20, [x20, #768]
	str	x20, [sp, #40]
	nop
	ldr	d8, #365728
	str	d8, [sp, #48]
	adr	x8, #148
	nop
	adrp	x9, #1855488
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x20, [sp]
	adr	x8, #136
	nop
	adrp	x9, #1855488
	add	x9, x9, #3584
	str	d8, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x0, [sp, #32]
	adrp	x8, #2211840
	ldr	x20, [x8, #1256]  // sel animateWithDuration:animations:completion:
	bl	imp_objc_retain
	mov	x21, x0
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L207224:
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret
