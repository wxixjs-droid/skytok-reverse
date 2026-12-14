// @function dad14 CLDAngelClock -tick: v24@0:8@16
CLDAngelClock_tick__dad14:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x0, x2
	adrp	x8, #3088384
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3506176
	ldr	x0, [x8, #2104]
	adrp	x8, #3444736
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3440640
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Ldae4c
	adrp	x24, #3506176
	strb	wzr, [x24, #2120]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3440640
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ldae20
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
Ldadcc:
	mov	x26, #0
Ldadd0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Ldade8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Ldade8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x26, lsl #3]
	bl	sub_daee0
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	Ldadd0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Ldadcc
Ldae20:
	mov	x0, x21
	bl	imp_objc_release
	bl	imp_CACurrentMediaTime
	ldrb	w8, [x24, #2120]
	cmp	w8, #1
	b.ne	Ldae70
	fmov	d1, #0.50000000
	fadd	d0, d0, d1
	adrp	x8, #3506176
	str	d0, [x8, #2128]
	b	Ldae94
Ldae4c:
	adrp	x21, #3506176
	ldr	x0, [x21, #2112]
	adrp	x8, #3444736
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2112]
	str	xzr, [x21, #2112]
	bl	imp_objc_release
	b	Ldae94
Ldae70:
	adrp	x8, #3506176
	ldr	d1, [x8, #2128]
	fcmp	d0, d1
	b.le	Ldae94
	adrp	x8, #3457024
	ldr	x1, [x8, #176]  // sel setPaused:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
Ldae94:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3088384
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ldaedc
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
Ldaedc:
	bl	imp___stack_chk_fail
