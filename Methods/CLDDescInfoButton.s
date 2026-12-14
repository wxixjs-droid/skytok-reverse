// @function 200c40 CLDDescInfoButton -tapped v16@0:8
CLDDescInfoButton_tapped_200c40:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #2312]  // sel label
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L200d68
	adrp	x8, #2281472
	ldr	x21, [x8, #4008]
	mov	x0, x19
	bl	sub_200d88
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2240512
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x21, [x8, #2744]
	adrp	x22, #1884160
	ldr	x22, [x22, #768]
	str	x22, [sp, #48]
	nop
	ldr	d8, #391492
	str	d8, [sp, #56]
	adr	x8, #412
	nop
	adrp	x9, #1884160
	add	x9, x9, #2944
	stp	x8, x9, [sp, #64]
	mov	x0, x19
	bl	imp_objc_retain
	stp	x0, x20, [sp, #80]
	str	x22, [sp, #8]
	adr	x8, #440
	nop
	adrp	x9, #1884160
	add	x9, x9, #3584
	str	d8, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #2240512
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	fmov	d0, #0.25000000
	add	x2, sp, #48
	add	x3, sp, #8
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L200d68:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret

// @function 200ef4 CLDDescInfoButton -label @16@0:8
CLDDescInfoButton_label_200ef4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2269184
	ldrsw	x8, [x8, #696]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 200f14 CLDDescInfoButton -setLabel: v24@0:8@16
CLDDescInfoButton_setLabel__200f14:
	mov	x1, x2
	adrp	x8, #2269184
	ldrsw	x8, [x8, #696]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 200f28 CLDDescInfoButton -.cxx_destruct v16@0:8
CLDDescInfoButton__cxx_destruct_200f28:
	adrp	x8, #2269184
	ldrsw	x8, [x8, #696]
	add	x0, x0, x8
	b	imp_objc_destroyWeak
