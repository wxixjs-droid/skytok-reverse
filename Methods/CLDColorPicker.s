// @function 1e8a9c CLDColorPicker +showWithTitle:initial:onPick:onCancel: v48@0:8@16@24@?32@?40
CLDColorPicker_class_showWithTitle_initial_onPick_onCancel__1e8a9c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x0, x2
	adrp	x8, #1982464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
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
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	adrp	x8, #2359296
	ldr	x0, [x8, #2992]
	adrp	x8, #2338816
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2338816
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x27
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e8dcc
	mov	x28, x0
	stp	x24, x20, [sp, #8]
	stp	x21, x22, [sp, #24]
	mov	x23, #0
	ldr	x8, [sp, #176]
	ldr	x21, [x8]
	adrp	x22, #2359296
	adrp	x19, #2338816
	stp	x21, x27, [sp, #40]
L1e8b9c:
	mov	x26, #0
	adrp	x8, #2334720
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #80]
	adrp	x8, #2338816
	ldr	x8, [x8, #1520]  // sel activationState
	stp	x28, x8, [sp, #64]
	adrp	x8, #2338816
	ldr	x8, [x8, #960]  // sel windows
	str	x8, [sp, #56]
L1e8bcc:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1e8be4
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1e8be4:
	ldr	x8, [sp, #168]
	ldr	x20, [x8, x26, lsl #3]
	ldr	x0, [x22, #3000]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L1e8cf4
	mov	x0, x20
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbnz	x0, L1e8cf4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e8ce0
	mov	x22, x0
	ldr	x8, [sp, #112]
	ldr	x27, [x8]
L1e8c64:
	mov	x28, #0
	ldr	x20, [x19, #968]
L1e8c6c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1e8c84
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1e8c84:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x28, lsl #3]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L1e8cb4
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x24
L1e8cb4:
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L1e8c6c
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x0, x21
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1e8c64
L1e8ce0:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x21, x27, [sp, #40]
	ldr	x28, [sp, #64]
	adrp	x22, #2359296
L1e8cf4:
	add	x26, x26, #1
	cmp	x26, x28
	b.lo	L1e8bcc
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x27
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L1e8b9c
	mov	x0, x27
	bl	imp_objc_release
	ldp	x21, x22, [sp, #24]
	ldp	x24, x20, [sp, #8]
	cbz	x23, L1e8dd4
	adrp	x8, #2363392
	ldr	x0, [x8, #816]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	x1, [x8, #200]  // sel initWithFrame:title:initial:
	mov	x0, x19
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2342912
	ldr	x1, [x8, #3520]  // sel setOnPick:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	x1, [x8, #208]  // sel setOnCancel:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2334720
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2347008
	ldr	x1, [x8, #2136]  // sel present
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L1e8de4
L1e8dcc:
	mov	x0, x27
	bl	imp_objc_release
L1e8dd4:
	cbz	x24, L1e8de4
	ldr	x8, [x24, #16]
	mov	x0, x24
	blr	x8
L1e8de4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1982464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e8e3c
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1e8e3c:
	bl	imp___stack_chk_fail
