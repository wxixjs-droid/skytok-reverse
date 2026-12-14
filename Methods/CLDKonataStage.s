// @function 1c4be4 CLDKonataStage -hitTest:withEvent: @40@0:8{CGPoint=dd}16@32
CLDKonataStage_hitTest_withEvent__1c4be4:
	sub	sp, sp, #336
	stp	d11, d10, [sp, #208]
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x0
	adrp	x8, #2129920
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	adrp	x8, #2486272
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c4d68
	adrp	x8, #2486272
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	nop
	ldr	d1, #637476
	fcmp	d0, d1
	b.mi	L1c4d68
	bl	sub_1c4dcc
	cmp	x0, #3
	b.eq	L1c4d68
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2502656
	ldr	x1, [x8, #2800]  // sel konatas
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #544]  // sel reverseObjectEnumerator
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c4d60
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #2486272
	fmov	d10, #4.00000000
L1c4ce0:
	mov	x25, #0
	ldr	x21, [x24, #160]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1c4cf0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1c4d08
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1c4d08:
	ldr	x8, [sp, #8]
	ldr	x22, [x8, x25, lsl #3]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v10.16b
	mov	v5.16b, v10.16b
	bl	imp_CGRectInset
	mov	v4.16b, v9.16b
	mov	v5.16b, v8.16b
	bl	imp_CGRectContainsPoint
	tbnz	w0, #0, L1c4db0
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1c4cf0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1c4ce0
L1c4d60:
	mov	x0, x19
	bl	imp_objc_release
L1c4d68:
	mov	x20, #0
L1c4d6c:
	ldur	x8, [x29, #-120]
	adrp	x9, #2129920
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c4dc8
	mov	x0, x20
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	ldp	d11, d10, [sp, #208]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L1c4db0:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L1c4d6c
L1c4dc8:
	bl	imp___stack_chk_fail

// @function 1c4ed4 CLDKonataStage -setGround: v24@0:8d16
CLDKonataStage_setGround__1c4ed4:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #160]
	str	d0, [x0, x8]
	ret

// @function 1c4ef4 CLDKonataStage -setScale: v24@0:8d16
CLDKonataStage_setScale__1c4ef4:
	adrp	x8, #2514944
	ldrsw	x8, [x8, #164]
	str	d0, [x0, x8]
	ret

// @function 1c4f04 CLDKonataStage -.cxx_destruct v16@0:8
CLDKonataStage__cxx_destruct_1c4f04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2514944
	ldrsw	x8, [x8, #156]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2514944
	ldrsw	x8, [x8, #152]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
