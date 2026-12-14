// @function 639b0 CLDPickerHost +present:from: v32@0:8@16@24
CLDPickerHost_class_present_from__639b0:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3575808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2084864
	ldr	d0, [x8, #1600]
	adr	x8, #120
	nop
	adrp	x9, #3641344
	add	x9, x9, #2512
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	stp	x20, x21, [sp, #40]
	str	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #3575808
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 63ad8 CLDPickerHost +present:from:attempt: v40@0:8@16@24Q32
CLDPickerHost_class_present_from_attempt__63ad8:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x22, x4
	mov	x20, x3
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x21, #3928064
	ldr	x26, [x21, #3816]  // sel presentedViewController
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L63c14
	adrp	x8, #3932160
	ldr	x25, [x8, #1296]  // sel isBeingDismissed
	ldr	x24, [x21, #3816]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x21, x20
	tbz	w28, #0, L63b94
	mov	x24, x26
	b	L63c2c
L63b94:
	mov	x27, x21
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L63c20
	mov	x26, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x24
	tbz	w28, #0, L63b94
	b	L63c2c
L63c14:
	mov	x21, x20
	mov	x24, x26
	b	L63c24
L63c20:
	mov	x27, #0
L63c24:
	mov	x0, x27
	bl	imp_objc_release
L63c2c:
	adrp	x8, #3936256
	ldr	x1, [x8, #2416]  // sel isViewLoaded
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L63e98
	adrp	x8, #3928064
	ldr	x25, [x8, #3176]  // sel view
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3932160
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L63dc4
	mov	x27, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #2424]  // sel presentingViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x28, L63e98
	adrp	x8, #3952640
	ldr	x0, [x8, #2728]
	adrp	x8, #3928064
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3928064
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L63cf0
	adrp	x8, #3936256
	ldr	x1, [x8, #2432]  // sel isClosing
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L63d18
L63cf0:
	adrp	x8, #3932160
	ldr	x1, [x8, #1296]  // sel isBeingDismissed
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L63d18
	adrp	x8, #3932160
	ldr	x1, [x8, #1288]  // sel isBeingPresented
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L63dcc
L63d18:
	cmp	x22, #29
	b.hi	L63e0c
L63d20:
	add	x0, sp, #72
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #53632
	movk	w1, #2288, lsl #16
	bl	imp_dispatch_time
	mov	x24, x0
	adrp	x8, #3575808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2084864
	ldr	d0, [x8, #1600]
	adr	x8, #568
	nop
	str	d0, [sp, #16]
	adrp	x9, #3641344
	add	x9, x9, #2560
	stp	x8, x9, [sp, #24]
	str	x23, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	add	x8, sp, #8
	add	x23, x8, #48
	add	x1, sp, #72
	mov	x0, x23
	bl	imp_objc_copyWeak
	str	x22, [sp, #64]
	adrp	x1, #3575808
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x24
	bl	imp_dispatch_after
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	b	L63e98
L63dc4:
	mov	x0, x26
	b	L63e94
L63dcc:
	adrp	x8, #3936256
	ldr	x1, [x8, #2440]  // sel transitionCoordinator
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L63e00
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L63e0c
L63e00:
	bl	imp_objc_release
	cmp	x22, #30
	b.lo	L63d20
L63e0c:
	adrp	x8, #3936256
	ldr	x1, [x8, #2448]  // sel popoverPresentationController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L63e74
	adrp	x8, #3936256
	ldr	x1, [x8, #2456]  // sel sourceView
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L63e50
L63e48:
	bl	imp_objc_release
	b	L63e74
L63e50:
	adrp	x8, #3936256
	ldr	x1, [x8, #2464]  // sel barButtonItem
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L63ed4
L63e74:
	adrp	x8, #3928064
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x21
	mov	x2, x19
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
L63e94:
	bl	imp_objc_release
L63e98:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #192
	ret
L63ed4:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3936256
	ldr	x1, [x8, #2472]  // sel setSourceView:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3928064
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #3936256
	ldr	x1, [x8, #2480]  // sel setSourceRect:
	fmov	d2, #1.00000000
	mov	x0, x22
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	b	L63e48
