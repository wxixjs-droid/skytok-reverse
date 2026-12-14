// @function d86f0 CLDDecoClock -tick: v24@0:8@16
CLDDecoClock_tick__d86f0:
	sub	sp, sp, #304
	stp	d9, d8, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x0, x2
	adrp	x8, #3096576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #3514368
	ldr	d0, [x8, #2048]
	fsub	d0, d8, d0
	fmov	d9, #0.50000000
	fcmp	d0, d9
	b.le	Ld8764
	str	d8, [x8, #2048]
	bl	sub_246678
	adrp	x8, #3514368
	strb	w0, [x8, #2056]
	cbnz	w0, Ld88a4
	b	Ld8770
Ld8764:
	adrp	x8, #3514368
	ldrb	w0, [x8, #2056]
	cbnz	w0, Ld88a4
Ld8770:
	adrp	x20, #3514368
	ldr	x0, [x20, #2064]
	adrp	x8, #3448832
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Ld885c
	adrp	x23, #3514368
	strb	wzr, [x23, #2080]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	ldr	x0, [x20, #2064]
	adrp	x8, #3452928
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3448832
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld8838
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
Ld87e4:
	mov	x25, #0
Ld87e8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ld8800
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Ld8800:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	bl	sub_d88e8
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	Ld87e8
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Ld87e4
Ld8838:
	mov	x0, x20
	bl	imp_objc_release
	ldrb	w8, [x23, #2080]
	cmp	w8, #1
	b.ne	Ld8880
	fadd	d0, d8, d9
	adrp	x8, #3514368
	str	d0, [x8, #2088]
	b	Ld88a4
Ld885c:
	adrp	x20, #3514368
	ldr	x0, [x20, #2072]
	adrp	x8, #3452928
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2072]
	str	xzr, [x20, #2072]
	bl	imp_objc_release
	b	Ld88a4
Ld8880:
	adrp	x8, #3514368
	ldr	d0, [x8, #2088]
	fcmp	d8, d0
	b.le	Ld88a4
	adrp	x8, #3465216
	ldr	x1, [x8, #176]  // sel setPaused:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
Ld88a4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3096576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld88e4
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	d9, d8, [sp, #208]
	add	sp, sp, #304
	ret
Ld88e4:
	bl	imp___stack_chk_fail
