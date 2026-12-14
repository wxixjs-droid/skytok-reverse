// @function 1e58ec CLDInfoCard +showWithIcon:tint:title:body:details: v56@0:8@16@24@32@40@48
CLDInfoCard_class_showWithIcon_tint_title_body_details__1e58ec:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	mov	x19, x6
	mov	x20, x5
	mov	x21, x4
	mov	x22, x3
	mov	x0, x2
	adrp	x8, #1994752
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	adrp	x8, #2371584
	ldr	x0, [x8, #2992]
	adrp	x8, #2351104
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2347008
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x28
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e5c14
	mov	x19, x0
	stp	x25, x20, [sp]
	stp	x21, x22, [sp, #16]
	str	x23, [sp, #32]
	mov	x24, #0
	ldr	x8, [sp, #176]
	ldr	x22, [x8]
	adrp	x23, #2371584
	adrp	x20, #2351104
	stp	x22, x28, [sp, #40]
L1e5a00:
	mov	x27, #0
	adrp	x8, #2347008
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #80]
	adrp	x8, #2351104
	ldr	x8, [x8, #1520]  // sel activationState
	stp	x19, x8, [sp, #64]
	adrp	x8, #2351104
	ldr	x8, [x8, #960]  // sel windows
	str	x8, [sp, #56]
L1e5a30:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1e5a48
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1e5a48:
	ldr	x8, [sp, #168]
	ldr	x21, [x8, x27, lsl #3]
	ldr	x0, [x23, #3000]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L1e5b58
	mov	x0, x21
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbnz	x0, L1e5b58
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e5b44
	mov	x23, x0
	ldr	x8, [sp, #112]
	ldr	x28, [x8]
L1e5ac8:
	mov	x19, #0
	ldr	x21, [x20, #968]
L1e5ad0:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1e5ae8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1e5ae8:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1e5b18
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x25
L1e5b18:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	L1e5ad0
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x0, x22
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1e5ac8
L1e5b44:
	mov	x0, x22
	bl	imp_objc_release
	ldp	x22, x28, [sp, #40]
	ldr	x19, [sp, #64]
	adrp	x23, #2371584
L1e5b58:
	add	x27, x27, #1
	cmp	x27, x19
	b.lo	L1e5a30
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x28
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L1e5a00
	mov	x0, x28
	bl	imp_objc_release
	ldp	x22, x23, [sp, #24]
	ldp	x20, x21, [sp, #8]
	ldr	x25, [sp]
	cbz	x24, L1e5c1c
	adrp	x8, #2375680
	ldr	x0, [x8, #808]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2347008
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldr	x1, [x8, #144]  // sel initWithFrame:icon:tint:title:body:details:
	mov	x0, x19
	mov	x2, x23
	mov	x3, x22
	mov	x4, x21
	mov	x5, x20
	mov	x6, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2347008
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	x1, [x8, #2136]  // sel present
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x28, x24
L1e5c14:
	mov	x0, x28
	bl	imp_objc_release
L1e5c1c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1994752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e5c7c
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1e5c7c:
	bl	imp___stack_chk_fail
