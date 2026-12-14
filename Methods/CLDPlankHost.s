// @function 64c18 CLDPlankHost -layoutSubviews v16@0:8
CLDPlankHost_layoutSubviews_64c18:
	stp	d15, d14, [sp, #-160]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	sub	sp, sp, #512
	mov	x19, x0
	adrp	x8, #3571712
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3952640
	ldr	x8, [x8, #1360]
	stp	x0, x8, [sp, #224]
	adrp	x8, #3928064
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #224
	bl	imp_objc_msgSendSuper2
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	adrp	x8, #3928064
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3923968
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	add	x3, sp, #368
	str	x0, [sp]
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	cbz	x0, L65008
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #2084864
	ldr	d0, [x8, #80]
	str	d0, [sp, #16]
	adrp	x8, #2080768
	ldr	d0, [x8, #1632]
	str	d0, [sp, #8]
L64ce8:
	mov	x19, #0
	adrp	x8, #3923968
	ldr	x9, [x8, #3008]  // sel bounds
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x9, [sp, #40]
	adrp	x8, #3928064
	ldr	x8, [x8, #184]  // sel sublayers
	str	x8, [sp, #32]
L64d0c:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	ldr	x9, [sp, #24]
	cmp	x8, x9
	b.eq	L64d28
	ldr	x0, [sp]
	bl	imp_objc_enumerationMutation
L64d28:
	ldr	x8, [sp, #168]
	str	x19, [sp, #64]
	ldr	x19, [x8, x19, lsl #3]
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #96
	add	x3, sp, #240
	mov	x0, x21
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L64fd0
	mov	x27, x0
	ldr	x8, [sp, #112]
	ldr	x23, [x8]
	fmov	d0, #-14.00000000
	fadd	d2, d10, d0
	fmov	d0, #0.50000000
	fmul	d0, d11, d0
	fmov	d1, #-3.00000000
	fadd	d0, d0, d1
	stp	d2, d0, [sp, #80]
	ldr	d0, [sp, #16]
	fmul	d15, d11, d0
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d12, d10, d0
	ldr	d0, [sp, #8]
	fmul	d13, d11, d0
	fmov	d0, #-20.00000000
	fadd	d14, d10, d0
L64df8:
	mov	x22, #0
	adrp	x8, #3928064
	ldr	x28, [x8, #192]  // sel name
	adrp	x8, #3923968
	ldr	x19, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x20, [x8, #3120]
L64e14:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L64e2c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L64e2c:
	ldr	x8, [sp, #104]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x19
	adrp	x2, #3690496  // str "wood"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	tbnz	w24, #0, L64f98
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	adrp	x2, #3690496  // str "grain0"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, #10.00000000
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	fmov	d3, #1.00000000
	tbnz	w25, #0, L64f98
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	adrp	x2, #3690496  // str "grain1"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, #18.00000000
	mov	v1.16b, v15.16b
	mov	v2.16b, v12.16b
	fmov	d3, #1.00000000
	tbnz	w25, #0, L64f98
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	adrp	x2, #3690496  // str "nail0"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, #8.00000000
	ldr	d1, [sp, #88]
	fmov	d3, #6.00000000
	mov	v2.16b, v3.16b
	tbnz	w25, #0, L64f98
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	adrp	x2, #3690496  // str "nail1"
	add	x2, x2, #2976
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	ldp	d0, d1, [sp, #80]
	fmov	d3, #6.00000000
	mov	v2.16b, v3.16b
	cbz	w25, L64fa4
L64f98:
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
L64fa4:
	add	x22, x22, #1
	cmp	x22, x27
	b.lo	L64e14
	add	x2, sp, #96
	add	x3, sp, #240
	mov	x0, x21
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L64df8
L64fd0:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x8, x19, [sp, #56]
	add	x19, x19, #1
	cmp	x19, x8
	b.lo	L64d0c
	add	x2, sp, #160
	add	x3, sp, #368
	ldr	x0, [sp]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	cbnz	x0, L64ce8
L65008:
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3567616
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L65058
	add	sp, sp, #512
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #160
	ret
L65058:
	bl	imp___stack_chk_fail
