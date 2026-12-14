// @function cc57c CLDCaretObserver +began: v24@0:8@16
CLDCaretObserver_class_began__cc57c:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x0, x2
	adrp	x8, #3510272
	ldr	x1, [x8, #3040]  // sel object
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x0, [x8, #2744]
	adrp	x8, #3497984
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3497984
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lcc684
	adrp	x23, #3145728
	ldr	x23, [x23, #768]
	str	x23, [sp, #40]
	adrp	x8, #1654784
	ldr	d8, [x8, #1600]
	str	d8, [sp, #48]
	adr	x8, #176
	nop
	adrp	x24, #3145728
	add	x24, x24, #2368
	stp	x8, x24, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #72]
	adrp	x21, #3145728
	ldr	x21, [x21, #808]
	add	x1, sp, #40
	mov	x0, x21
	bl	imp_dispatch_async
	mov	x0, #0
	mov	w1, #45696
	movk	w1, #3814, lsl #16
	bl	imp_dispatch_time
	mov	x22, x0
	str	x23, [sp]
	str	d8, [sp, #8]
	adr	x8, #1944
	nop
	stp	x8, x24, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x2, sp
	mov	x0, x22
	mov	x1, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
Lcc684:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #160
	ret

// @function cce4c CLDCaretObserver +changed: v24@0:8@16
CLDCaretObserver_class_changed__cce4c:
	stp	d11, d10, [sp, #-96]!
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x0, x2
	adrp	x8, #3510272
	ldr	x1, [x8, #3040]  // sel object
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3522560
	ldr	x0, [x8, #2744]
	adrp	x8, #3497984
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3497984
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lcd0b0
	adrp	x8, #3510272
	ldr	x1, [x8, #3360]  // sel isFirstResponder
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lcd0b0
	adrp	x21, #3559424
	ldr	x0, [x21, #3936]
	adrp	x8, #3510272
	ldr	x22, [x8, #3344]  // sel input
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x19
	b.eq	Lccefc
	mov	x0, x19
	bl	sub_cc6e8
Lccefc:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x21, #3936]
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, Lcd0a0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x20
	b.ne	Lcd0a0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	sub_cd2f4
	mov	x22, x0
	adrp	x8, #3510272
	ldr	x23, [x8, #3560]  // sel lastKey
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d9, d8, d0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d1, #1.50000000
	fcmp	d9, d1
	b.pl	Lccfe4
	fcmp	d0, #0.0
	b.le	Lccfe4
	adrp	x8, #1949696
	ldr	d0, [x8, #1840]
	fcmp	d9, d0
	b.le	Lccfe4
	fmov	d10, #1.00000000
	adrp	x8, #3510272
	ldr	x1, [x8, #3568]  // sel tempo
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #1658880
	ldr	d1, [x8, #568]
	fmul	d0, d0, d1
	fdiv	d1, d10, d9
	fmov	d2, #15.00000000
	fmin	d1, d1, d2
	adrp	x8, #1654784
	ldr	d2, [x8, #1632]
	fmul	d1, d1, d2
	fadd	d0, d1, d0
	adrp	x8, #3510272
	ldr	x1, [x8, #3576]  // sel setTempo:
	mov	x0, x21
	bl	imp_objc_msgSend
Lccfe4:
	adrp	x8, #3510272
	ldr	x1, [x8, #3760]  // sel setLastKey:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3510272
	ldr	x1, [x8, #3768]  // sel lastLen
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	cset	w2, lt
	adrp	x8, #3506176
	ldr	x1, [x8, #3776]  // sel setPulseDelete:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3506176
	ldr	x1, [x8, #3752]  // sel setLastLen:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3506176
	ldr	x1, [x8, #3624]  // sel setPulse:
	fmov	d0, #1.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	w1, #0
	bl	sub_cc088
	adrp	x8, #3506176
	ldr	x1, [x8, #3368]  // sel bar
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3555328
	ldr	x0, [x8, #3952]
	adrp	x8, #3506176
	ldr	x1, [x8, #3672]  // sel setPreferredFramesPerSecond:
	mov	x2, #0
	bl	imp_objc_msgSend
Lcd0a0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lcd0b0:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #96
	b	imp_objc_release

// @function cd0d0 CLDCaretObserver +ended: v24@0:8@16
CLDCaretObserver_class_ended__cd0d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, x2
	adrp	x8, #3506176
	ldr	x1, [x8, #3040]  // sel object
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3555328
	ldr	x0, [x8, #3936]
	adrp	x8, #3506176
	ldr	x1, [x8, #3344]  // sel input
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x19, x20
	b.eq	Lcd138
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lcd138:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_cbe2c

// @function cd144 CLDCaretObserver +background: v24@0:8@16
CLDCaretObserver_class_background__cd144:
	b	sub_cbe2c
