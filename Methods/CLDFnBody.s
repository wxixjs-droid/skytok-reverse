// @function 6864c CLDFnBody -initWithRows: @24@0:8@16
CLDFnBody_initWithRows__6864c:
	sub	sp, sp, #208
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x21, x2
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3936256
	ldr	x8, [x8, #1384]
	stp	x20, x8, [sp, #48]
	adrp	x8, #3907584
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3555328
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #48
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L688a8
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2488]
	add	x0, x20, x8
	mov	x1, x21
	bl	imp_objc_storeStrong
	adrp	x27, #3907584
	ldr	x26, [x27, #3520]  // sel count
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L68880
	mov	x21, #0
	adrp	x8, #3907584
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x23, [x8, #3032]
	nop
	ldr	x24, [x8, #2928]
	nop
	ldr	x25, [x8, #2936]
	nop
	ldr	x9, [x8, #3008]
	adrp	x8, #3915776
	ldr	x8, [x8, #2768]  // sel setTileTop:
	stp	x8, x9, [sp, #32]
	adrp	x8, #3915776
	ldr	x11, [x8, #2776]  // sel setTileBottom:
	adrp	x8, #3907584
	adrp	x9, #3915776
	adrp	x10, #3915776
	ldr	x8, [x8, #3280]
	stp	x8, x11, [sp, #16]
	fmov	d9, xzr
	ldr	x11, [x9, #2784]
	fmov	d10, #6.00000000
	fmov	d11, #2.00000000
	ldr	x8, [x10, #2792]
	stp	x8, x11, [sp]
	fmov	d12, #16.00000000
	fmov	d8, xzr
	ldr	x27, [x27, #3520]
L68764:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3932160
	ldr	x0, [x8, #3688]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L68838
	cmp	x21, #0
	fcsel	d0, d10, d9, eq
	fcsel	d13, d9, d11, eq
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	add	x21, x21, #1
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x21, x0
	fcsel	d0, d10, d9, eq
	mov	x0, x28
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #3932160
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	ldr	x1, [sp, #8]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	fadd	d0, d13, d0
	b	L68858
L68838:
	mov	x0, x28
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	fadd	d0, d3, d12
	cmp	x21, #0
	fcsel	d1, d9, d11, eq
	fadd	d0, d1, d0
	add	x21, x21, #1
L68858:
	fadd	d8, d8, d0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x26, x27
	cmp	x21, x0
	b.lo	L68764
	b	L68884
L68880:
	fmov	d8, xzr
L68884:
	adrp	x8, #3915776
	ldr	x1, [x8, #1168]  // sel setBounds:
	mov	x8, #4644337115725824000
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
L688a8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	add	sp, sp, #208
	ret

// @function 688e0 CLDFnBody -layoutSubviews v16@0:8
CLDFnBody_layoutSubviews_688e0:
	sub	sp, sp, #400
	stp	d15, d14, [sp, #240]
	stp	d13, d12, [sp, #256]
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x20, x0
	adrp	x8, #3555328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3936256
	ldr	x8, [x8, #1384]
	stp	x0, x8, [sp, #80]
	adrp	x8, #3911680
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #80
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3907584
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2488]
	ldr	x0, [x20, x8]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3907584
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L68ab4
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	fmov	d0, #-16.00000000
	fadd	d9, d8, d0
	fmov	d10, xzr
	adrp	x21, #3932160
	fmov	d13, #2.00000000
	fmov	d11, #8.00000000
	fmov	d14, #18.00000000
L689c0:
	mov	x19, #0
	adrp	x8, #3907584
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	nop
	ldr	x25, [x8, #3120]
	adrp	x8, #3915776
	ldr	x26, [x8, #2792]  // sel preferredHeight
L689e4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L689fc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L689fc:
	ldr	x8, [sp, #24]
	ldr	x27, [x8, x19, lsl #3]
	ldr	x0, [x21, #3688]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L68a58
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	fmov	d0, xzr
	mov	x0, x27
	mov	x1, x25
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	fadd	d0, d12, d13
	b	L68a84
L68a58:
	mov	x0, x27
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	v12.16b, v3.16b
	fadd	d1, d10, d11
	mov	x0, x27
	mov	x1, x25
	mov	v0.16b, v11.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	fadd	d0, d12, d14
L68a84:
	fadd	d10, d10, d0
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L689e4
	add	x2, sp, #16
	add	x3, sp, #96
	mov	x0, x20
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L689c0
L68ab4:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3555328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L68b04
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	ldp	d13, d12, [sp, #256]
	ldp	d15, d14, [sp, #240]
	add	sp, sp, #400
	ret
L68b04:
	bl	imp___stack_chk_fail

// @function 68b08 CLDFnBody -.cxx_destruct v16@0:8
CLDFnBody__cxx_destruct_68b08:
	adrp	x8, #3936256
	ldrsw	x8, [x8, #2488]
	add	x0, x0, x8
	mov	x1, #0
	b	imp_objc_storeStrong
