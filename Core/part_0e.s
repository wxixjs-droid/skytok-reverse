// @function e0028   
sub_e0028:
	b	sub_dfbec

// @function e002c   
sub_e002c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3440640
	ldr	x0, [x8, #2744]
	adrp	x8, #3416064
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3416064
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Le00b8
	adrp	x8, #3461120
	ldr	x21, [x8, #2296]
	mov	x0, x20
	bl	sub_e00d4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
Le00b8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e00d4   
sub_e00d4:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #3063808
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3440640
	ldr	x0, [x8, #2784]
	adrp	x8, #3416064
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3440640
	ldr	x0, [x8, #2592]
	adrp	x8, #3416064
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3416064
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3063808
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	str	x19, [sp]
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	adrp	x8, #3416064
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	stp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le027c
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x24, [x8]
	adrp	x20, #3440640
Le01b4:
	mov	x23, #0
	adrp	x8, #3416064
	ldr	x26, [x8, #3936]  // sel addObject:
	nop
	ldr	x27, [x8, #3136]
Le01c8:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Le01e0
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
Le01e0:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x23, lsl #3]
	ldr	x0, [x20, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Le0228
	mov	x0, x28
	bl	imp_objc_retainAutorelease
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #24]
	mov	x1, x26
	b	Le0250
Le0228:
	cbz	x28, Le0254
	mov	x0, x28
	bl	imp_CFGetTypeID
	mov	x19, x0
	bl	imp_CGColorGetTypeID
	cmp	x19, x0
	b.ne	Le0254
	ldr	x0, [sp, #24]
	mov	x1, x26
	mov	x2, x28
Le0250:
	bl	imp_objc_msgSend
Le0254:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	Le01c8
	add	x2, sp, #32
	add	x3, sp, #96
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Le01b4
Le027c:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	adrp	x8, #3416064
	ldr	x1, [x8, #3520]  // sel count
	ldr	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x19, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3063808
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le02f4
	mov	x0, x21
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Le02f4:
	bl	imp___stack_chk_fail

// @function e02f8   
sub_e02f8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3440640
	ldr	x0, [x8, #2744]
	adrp	x8, #3416064
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3416064
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Le03d0
	adrp	x8, #3461120
	ldr	x21, [x8, #2304]
	mov	x0, x20
	bl	sub_e00d4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3420160
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, Le03d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_e03f8
	mov	x0, x21
	bl	imp_objc_release
Le03d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le03d0

// @function e03f8   
sub_e03f8:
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
	sub	sp, sp, #992
	adrp	x8, #3063808
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3440640
	ldr	x0, [x8, #2744]
	adrp	x8, #3416064
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3416064
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Le2284
	mov	x0, x25
	bl	sub_ef820
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3416064
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Le227c
	adrp	x8, #3461120
	ldr	x1, [x8, #2448]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #3416064
	ldr	x27, [x8, #3008]  // sel bounds
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #3481600
	ldrb	w8, [x8, #2136]
	adrp	x9, #3481600
	ldr	x9, [x9, #2144]
	mov	x10, #4642648265865560064
	fmov	d0, x10
	fcmp	d2, d0
	fmov	d13, #8.00000000
	fccmp	d2, d13, #4, mi
	ccmp	w8, #0, #4, gt
	ccmp	x9, #0, #4, ne
	adrp	x20, #3416064
	str	x25, [sp, #112]
	str	x26, [sp, #32]
	str	x27, [sp, #136]
	stp	x22, x28, [sp, #232]
	b.eq	Le0d94
	fabd	d0, d8, d9
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.pl	Le0d94
	adrp	x8, #3420160
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Le0d98
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	mov	x0, x26
	bl	imp_objc_retain
	ldr	x1, [x20, #2776]
	mov	x20, x0
	add	x2, sp, #368
	add	x3, sp, #712
	str	x1, [sp, #256]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le0f1c
	mov	x25, x0
	str	wzr, [sp, #124]
	str	wzr, [sp, #188]
	mov	x24, #0
	ldr	x8, [sp, #384]
	ldr	x26, [x8]
	fmov	d11, #0.50000000
	adrp	x8, #1572864
	ldr	d12, [x8, #1648]
	nop
	ldr	d14, [x8, #1912]
	nop
	ldr	d15, [x8, #1840]
	str	x20, [sp, #176]
	str	x26, [sp, #152]
Le05bc:
	mov	x27, #0
	adrp	x8, #3420160
	ldr	x19, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #1472]
	str	x8, [sp, #280]
	adrp	x8, #3428352
	ldr	x8, [x8, #2560]  // sel colors
	str	x8, [sp, #224]
	adrp	x8, #3416064
	ldr	x9, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x8, [x8, #2984]
	stp	x8, x25, [sp, #160]
	adrp	x8, #3420160
	ldr	x8, [x8, #1440]  // sel arrayWithObject:
	str	x8, [sp, #88]
	adrp	x8, #3416064
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	str	x8, [sp, #64]
	adrp	x8, #3420160
	ldr	x8, [x8, #1536]  // sel backgroundColor
	str	x8, [sp, #48]
	adrp	x8, #3428352
	ldr	x8, [x8, #2528]  // sel contents
	str	x8, [sp, #144]
	adrp	x8, #3428352
	ldr	x8, [x8, #2512]  // sel borderWidth
	stp	x8, x9, [sp, #96]
	str	x19, [sp, #200]
Le0634:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Le064c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Le064c:
	ldr	x8, [sp, #376]
	ldr	x21, [x8, x27, lsl #3]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le0cc8
	mov	x0, x21
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	fcmp	d0, d11
	b.mi	Le0cc8
	adrp	x8, #3461120
	ldr	x1, [x8, #2296]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x19, [sp, #264]
	cbz	x0, Le06b4
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	b	Le0aac
Le06b4:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x1, [x8, #2304]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Le06f4
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	Le0a84
Le06f4:
	mov	x0, x19
	ldr	x1, [sp, #104]
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	str	x20, [sp, #296]
	cbz	w0, Le0754
	mov	x0, x19
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x19
	mov	x19, x0
	bl	sub_e00d4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x19, x20
	ldr	x20, [sp, #296]
	bl	imp_objc_release
	cbnz	x22, Le0a84
	mov	x0, x22
	bl	imp_objc_release
Le0754:
	str	x24, [sp, #128]
	adrp	x8, #3440640
	mov	x0, x19
	ldr	x19, [x8, #2784]
	str	x0, [sp, #72]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	ldr	x1, [sp, #88]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	w20, #0
	adrp	x8, #3416064
	ldr	x24, [x8, #3920]  // sel array
	str	x24, [sp, #56]
Le07b0:
	mov	x0, x22
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	x0, Le0cd8
	str	w20, [sp, #84]
	adrp	x8, #3440640
	ldr	x0, [x8, #2784]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #496]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #464
	add	x3, sp, #840
	ldr	x1, [sp, #256]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le09a0
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	str	x8, [sp, #272]
	str	x19, [sp, #216]
Le0820:
	mov	x23, #0
	adrp	x8, #3428352
	ldr	x8, [x8, #2536]  // sel strokeColor
	str	x8, [sp, #208]
	adrp	x8, #3428352
	ldr	x25, [x8, #2512]  // sel borderWidth
	nop
	ldr	x8, [x8, #2520]
	str	x8, [sp, #192]
	adrp	x8, #3420160
	ldr	x26, [x8, #184]  // sel sublayers
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
	nop
	ldr	x24, [x8, #1504]
Le085c:
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	ldr	x9, [sp, #272]
	cmp	x8, x9
	b.eq	Le0878
	ldr	x0, [sp, #216]
	bl	imp_objc_enumerationMutation
Le0878:
	ldr	x8, [sp, #472]
	ldr	x22, [x8, x23, lsl #3]
	adrp	x8, #3440640
	ldr	x0, [x8, #2832]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Le08d4
	mov	x0, x22
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x28, Le09d8
Le08d4:
	adrp	x8, #3440640
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x28, [sp, #240]
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x20, [sp, #296]
	cbz	w0, Le0910
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cbnz	x0, Le09f4
Le0910:
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	Le0934
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	cbnz	x0, Le0a24
Le0934:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3063808
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x2, x8, x0, eq
	ldr	x0, [sp, #288]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x19, x23
	b.ne	Le085c
	add	x2, sp, #464
	add	x3, sp, #840
	ldr	x19, [sp, #216]
	mov	x0, x19
	ldr	x1, [sp, #256]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le0820
Le09a0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w20, [sp, #84]
	add	w20, w20, #1
	ldr	x23, [sp, #288]
	mov	x22, x23
	cmp	w20, #4
	ldr	x25, [sp, #168]
	ldr	x26, [sp, #152]
	ldr	x24, [sp, #56]
	b.ne	Le07b0
	b	Le0cdc
Le09d8:
	mov	x0, x22
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	ldr	x28, [sp, #240]
	ldr	x20, [sp, #296]
	b	Le0a50
Le09f4:
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	stur	x0, [x29, #-168]
	adrp	x8, #3440640
	ldr	x0, [x8, #2592]
	sub	x2, x29, #168
	ldr	x1, [sp, #64]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Le0a50
Le0a24:
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	stur	x0, [x29, #-168]
	adrp	x8, #3440640
	ldr	x0, [x8, #2592]
	sub	x2, x29, #168
	ldr	x1, [sp, #64]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
Le0a50:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x23, [sp, #216]
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x24, [sp, #128]
	ldr	x25, [sp, #168]
	ldr	x26, [sp, #152]
	ldr	x19, [sp, #72]
Le0a7c:
	mov	x0, x23
	bl	imp_objc_release
Le0a84:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	ldr	x22, [sp, #232]
	ldr	x20, [sp, #176]
Le0aac:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbnz	x0, Le0b4c
	mov	x23, x20
	mov	x0, x21
	ldr	x20, [sp, #160]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le0b08
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #232]
	mov	x20, x23
	b	Le0b4c
Le0b08:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d10, d14
	ldr	x22, [sp, #232]
	mov	x20, x23
	b.le	Le0cb4
Le0b4c:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Le0ca8
	mov	x0, x19
	bl	imp_objc_retain
	movi	v0.16b, #0
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #496]
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #464
	add	x3, sp, #840
	ldr	x1, [sp, #256]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le0c98
	ldr	x8, [sp, #480]
	ldr	x20, [x8]
Le0bac:
	mov	x26, #0
	adrp	x8, #3428352
	ldr	x22, [x8, #2568]  // sel colorWithCGColor:
	adrp	x8, #3416064
	ldr	x24, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Le0bc8:
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Le0be0
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Le0be0:
	ldr	x8, [sp, #472]
	ldr	x2, [x8, x26, lsl #3]
	stur	xzr, [x29, #-168]
	stp	xzr, xzr, [sp, #448]
	str	xzr, [sp, #440]
	adrp	x8, #3440640
	ldr	x0, [x8, #2696]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	sub	x2, x29, #168
	add	x3, sp, #456
	add	x4, sp, #448
	add	x5, sp, #440
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Le0c50
	ldr	d0, [sp, #456]
	fcmp	d0, d15
	b.le	Le0c50
	ldr	d10, [sp, #440]
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d10, d12
	b.le	Le0c58
	b	Le0c84
Le0c50:
	mov	x0, x25
	bl	imp_objc_release
Le0c58:
	add	x26, x26, #1
	cmp	x28, x26
	b.ne	Le0bc8
	add	x2, sp, #464
	add	x3, sp, #840
	mov	x0, x23
	ldr	x1, [sp, #256]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le0bac
	b	Le0c8c
Le0c84:
	mov	w8, #1
	str	w8, [sp, #124]
Le0c8c:
	ldp	x22, x28, [sp, #232]
	ldp	x25, x20, [sp, #168]
	ldr	x26, [sp, #152]
Le0c98:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Le0ca8:
	mov	w8, #1
	str	w8, [sp, #188]
	mov	x24, x21
Le0cb4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x19, [sp, #200]
Le0cc8:
	add	x27, x27, #1
	cmp	x27, x25
	b.lo	Le0634
	b	Le0d70
Le0cd8:
	mov	x23, x22
Le0cdc:
	ldr	x19, [sp, #72]
	mov	x0, x19
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, Le0d58
	str	x23, [sp, #288]
	mov	x0, x22
	bl	imp_CGColorGetAlpha
	fcmp	d0, d12
	ldr	x24, [sp, #128]
	ldr	x20, [sp, #296]
	b.le	Le0d64
	stur	x22, [x29, #-168]
	adrp	x8, #3440640
	ldr	x0, [x8, #2592]
	sub	x2, x29, #168
	ldr	x1, [sp, #64]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	Le0d68
Le0d58:
	ldr	x24, [sp, #128]
	ldr	x20, [sp, #296]
	b	Le0a7c
Le0d64:
	mov	x22, #0
Le0d68:
	ldr	x23, [sp, #288]
	b	Le0a7c
Le0d70:
	add	x2, sp, #368
	add	x3, sp, #712
	mov	x0, x20
	ldr	x1, [sp, #256]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Le05bc
	b	Le0f28
Le0d94:
	mov	w19, #0
Le0d98:
	mov	w24, #0
	mov	w23, #0
	str	xzr, [sp, #128]
Le0da4:
	adrp	x20, #3481600
	ldr	x2, [x20, #2896]
	cbz	x2, Le0ea8
	cbz	w19, Le0ec0
Le0db4:
	cbz	x2, Le1060
	eor	w8, w23, #0x1
	cbz	w8, Le1060
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Le1060
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #3481600
	ldr	x2, [x20, #2920]
	cbnz	x2, Le0dfc
	adrp	x0, #3223552  // str "TTKStoryBorderView"
	add	x0, x0, #4032
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x20, #2920]
Le0dfc:
	adrp	x22, #3481600
	ldr	x8, [x22, #2928]
	cbnz	x8, Le0e1c
	adrp	x0, #3219456  // str "TTKStoryAvatarView"
	add	x0, x0, #32
	bl	imp_NSClassFromString
	str	x0, [x22, #2928]
	ldr	x2, [x20, #2920]
Le0e1c:
	cbz	x2, Le0edc
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Le0edc
	adrp	x8, #3420160
	ldr	x20, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x22, #2928]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, Le0edc
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Le22d4
	adrp	x1, #3170304  // str "user"
	add	x1, x1, #1920
	mov	x0, x20
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	Le22d8
Le0ea8:
	adrp	x0, #3223552  // str "TTKStoryBorderView"
	add	x0, x0, #4032
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x20, #2896]
	cbnz	w19, Le0db4
Le0ec0:
	eor	w8, w24, #0x1
	and	w8, w23, w8
	tbz	w8, #0, Le0ed4
	mov	w23, #1
	b	Le113c
Le0ed4:
	and	w19, w24, w23
	b	Le11dc
Le0edc:
	mov	x21, #0
	ldr	x22, [sp, #232]
Le0ee4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Le0f58
	adrp	x1, #3166208  // str "userID"
	add	x1, x1, #1760
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le0f5c
Le0f1c:
	str	wzr, [sp, #124]
	str	wzr, [sp, #188]
	mov	x24, #0
Le0f28:
	str	x24, [sp, #128]
	mov	x0, x20
	bl	imp_objc_release
	ldr	w8, [sp, #124]
	and	w24, w8, #0x1
	ldr	w8, [sp, #188]
	and	w23, w8, #0x1
	mov	w19, #1
	ldr	x25, [sp, #112]
	ldr	x26, [sp, #32]
	ldr	x27, [sp, #136]
	b	Le0da4
Le0f58:
	mov	x20, #0
Le0f5c:
	adrp	x8, #3440640
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Le0f9c
	adrp	x8, #3416064
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x20, eq
	b	Le0fa0
Le0f9c:
	mov	x0, #0
Le0fa0:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, Le1048
	bl	sub_df964
	adrp	x8, #3481600
	ldr	x0, [x8, #2184]
	adrp	x8, #3420160
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d10, #0.0
	b.le	Le1048
	bl	imp_CFAbsoluteTimeGetCurrent
	fsub	d10, d0, d10
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1568768
	ldr	d0, [x8, #1816]
	fcmp	d10, d0
	b.pl	Le1060
	mov	w23, #1
	b	Le1060
Le1048:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
Le1060:
	eor	w8, w24, #0x1
	and	w20, w23, w8
	and	w19, w24, w23
	adrp	x0, #3219456  // str "TTKStoryBorderView"
	add	x0, x0, #4032
	bl	imp_NSClassFromString
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #3477504
	add	x8, x8, #2908
	adrp	x9, #3477504
	add	x9, x9, #2904
	cmp	w0, #0
	csel	x8, x9, x8, ne
	cbz	w23, Le1138
	ldr	w9, [x8]
	cmp	w9, #19
	b.gt	Le1134
	add	w9, w9, #1
	str	w9, [x8]
	adrp	x8, #3436544
	ldr	x8, [x8, #2560]
	adrp	x9, #3223552  // str "list"
	add	x9, x9, #32
	adrp	x10, #3223552  // str "feed"
	add	x10, x10, #0
	cmp	w0, #0
	csel	x9, x10, x9, ne
	adrp	x10, #3194880  // str "\u043d\u0435\u0442"
	add	x10, x10, #1440
	adrp	x11, #3223552  // str "\u0430\u043a\u0446\u0435\u043d\u0442"
	add	x11, x11, #96
	cmp	w19, #0
	csel	x10, x11, x10, ne
	adrp	x11, #3223552  // str "\u0441\u0435\u0440\u043e\u0435"
	add	x11, x11, #64
	cmp	w20, #0
	csel	x10, x11, x10, ne
	adrp	x11, #3411968
	ldr	x1, [x11, #2712]  // sel log:
	stp	x24, x10, [sp, #16]
	mov	w23, #1
	stp	x9, x23, [sp]
	adrp	x2, #3219456  // str "story ring: %@ ring=%d colour=%d \u2192 %@"
	add	x2, x2, #4064
	mov	x0, x8
	bl	imp_objc_msgSend
	tbnz	w20, #0, Le113c
	cbz	w19, Le133c
	mov	w23, #1
	b	Le11e0
Le1134:
	mov	w23, #1
Le1138:
	cbz	w20, Le11dc
Le113c:
	adrp	x8, #3436544
	ldr	x0, [x8, #2696]
	adrp	x8, #3416064
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1568768
	ldr	d0, [x8, #1904]
	nop
	ldr	d1, [x8, #1672]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #696]
	str	x20, [sp, #704]
	adrp	x8, #3436544
	ldr	x0, [x8, #2592]
	adrp	x8, #3411968
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #696
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	w8, #1
	str	w8, [sp, #208]
	tbnz	w23, #0, Le1344
	str	wzr, [sp, #264]
	b	Le135c
Le11dc:
	tbz	w19, #0, Le1328
Le11e0:
	adrp	x8, #3436544
	ldr	x0, [x8, #2640]
	adrp	x8, #3411968
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	str	xzr, [sp, #840]
	stur	xzr, [x29, #-168]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #456]
	adrp	x8, #3411968
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #840
	add	x3, sp, #464
	sub	x4, x29, #168
	add	x5, sp, #456
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3436544
	ldr	x19, [x8, #2696]
	ldr	d0, [sp, #840]
	adrp	x8, #1568768
	ldr	d1, [x8, #1712]
	fadd	d0, d0, d1
	fmov	d10, #1.00000000
	mov	v1.16b, v10.16b
	bl	imp_fmod
	ldur	d2, [x29, #-168]
	adrp	x8, #1568768
	ldr	d3, [x8, #2016]
	fmul	d2, d2, d3
	fmin	d2, d2, d10
	ldp	d3, d1, [sp, #456]
	adrp	x8, #3411968
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3411968
	ldr	x21, [x8, #3136]  // sel CGColor
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #680]
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #688]
	adrp	x8, #3436544
	ldr	x0, [x8, #2592]
	adrp	x8, #3411968
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #680
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	str	wzr, [sp, #208]
	str	wzr, [sp, #264]
	tbnz	w23, #0, Le1344
	b	Le135c
Le1328:
	mov	x21, #0
	str	wzr, [sp, #208]
	str	wzr, [sp, #264]
	cbnz	w23, Le1344
	b	Le135c
Le133c:
	mov	x21, #0
	str	wzr, [sp, #208]
Le1344:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, ne
	str	w8, [sp, #264]
Le135c:
	str	x21, [sp, #216]
	adrp	x8, #1568768
	ldr	d10, [x8, #1584]
	fcmp	d8, d10
	b.gt	Le13a0
	fcmp	d9, d10
	b.gt	Le13a0
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #3416064
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	fcmp	d2, d10
	b.le	Le13a4
Le13a0:
	str	wzr, [sp, #264]
Le13a4:
	adrp	x19, #3436544
	ldr	x0, [x19, #2856]
	adrp	x8, #3416064
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3416064
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	mov	x0, x26
	bl	imp_objc_retain
	adrp	x8, #3411968
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	add	x3, sp, #552
	str	x0, [sp, #296]
	str	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	w25, [sp, #264]
	cbz	x0, Le176c
	mov	x20, x0
	ldr	x8, [sp, #320]
	ldr	x26, [x8]
	str	x26, [sp, #280]
Le1418:
	mov	x19, #0
	adrp	x8, #3411968
	ldr	x22, [x8, #2984]  // sel layer
	adrp	x8, #3416064
	ldr	x23, [x8, #4040]  // sel mask
	nop
	ldr	x8, [x8, #3832]
	str	x8, [sp, #272]
	adrp	x8, #3416064
	ldr	x8, [x8, #4064]  // sel setMask:
	str	x8, [sp, #288]
	adrp	x8, #3411968
	ldr	x8, [x8, #4088]  // sel setName:
	str	x8, [sp, #256]
Le1450:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Le1468
	ldr	x0, [sp, #296]
	bl	imp_objc_enumerationMutation
Le1468:
	ldr	x8, [sp, #312]
	ldr	x0, [x8, x19, lsl #3]
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2456]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	tbz	w25, #0, Le156c
	cbnz	x28, Le14dc
	adrp	x8, #3436544
	ldr	x0, [x8, #3496]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #256]
	adrp	x2, #3223552  // str "cld.blank"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	adrp	x8, #3457024
	ldr	x1, [x8, #2456]
	mov	x0, x27
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Le14dc:
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x24, x28
	b.eq	Le16fc
	adrp	x8, #3457024
	ldr	x26, [x8, #2472]
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Le1680
	mov	x0, x27
	mov	x1, x26
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	Le16bc
Le156c:
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2464]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	cbz	x28, Le1664
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x24, x28
	b.ne	Le1664
	adrp	x8, #3457024
	ldr	x1, [x8, #2472]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3436544
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x21, x0
	csel	x26, xzr, x21, eq
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x2, x26
	ldp	x26, x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	w25, [sp, #264]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Le1664:
	adrp	x8, #3457024
	ldr	x1, [x8, #2472]
	mov	x0, x27
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	Le1730
Le1680:
	adrp	x8, #3436544
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	ldr	w25, [sp, #264]
	bl	imp_objc_release
Le16bc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #288]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x26, [sp, #280]
Le16fc:
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2464]
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
Le1730:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x20
	b.lo	Le1450
	add	x2, sp, #304
	add	x3, sp, #552
	ldr	x0, [sp, #296]
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, Le1418
Le176c:
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	tbz	w25, #0, Le1794
	ldr	x25, [sp, #112]
	ldr	x24, [sp, #40]
	ldr	x26, [sp, #216]
	cbz	x24, Le17e4
	adrp	x8, #3411968
	ldr	x19, [x8, #2984]  // sel layer
	b	Le1930
Le1794:
	adrp	x8, #3420160
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	ldr	x24, [sp, #40]
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3457024
	ldr	x1, [x8, #2448]
	ldr	x25, [sp, #112]
	mov	x0, x25
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3436544
	ldr	x0, [x8, #2856]
	adrp	x8, #3416064
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x26, [sp, #32]
	ldr	x19, [sp, #128]
	b	Le2264
Le17e4:
	adrp	x8, #3436544
	ldr	x0, [x8, #2832]
	adrp	x8, #3411968
	ldr	x19, [x8, #2984]  // sel layer
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3223552  // str "cld.ring"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	adrp	x8, #3411968
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3411968
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d0, #1.00000000
	mov	x0, x24
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #3436544
	ldr	x0, [x8, #3376]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x23, #3436544
	ldr	x0, [x23, #2696]
	adrp	x8, #3411968
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3411968
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #824]  // sel setFillColor:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	adrp	x8, #3411968
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3416064
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3457024
	ldr	x1, [x8, #2448]
	mov	x0, x25
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
Le1930:
	ldr	x23, [sp, #136]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3416064
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fmov	d15, #0.25000000
	fmov	d14, #1.50000000
	ldr	x8, [sp, #128]
	ldr	x22, [sp, #232]
	cbnz	x8, Le1a2c
	ldr	w8, [sp, #208]
	eor	w8, w8, #0x1
	tbnz	w8, #0, Le1a2c
	cbz	x25, Le19a8
	adrp	x1, #3223552  // str "inactiveBorderWidth"
	add	x1, x1, #160
	mov	x0, x25
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le19ac
Le19a8:
	mov	x20, #0
Le19ac:
	adrp	x8, #3416064
	ldr	x21, [x8, #648]  // sel doubleValue
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	Le1a10
	cbz	x25, Le19f0
	adrp	x1, #3223552  // str "borderWidth"
	add	x1, x1, #192
	mov	x0, x25
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	Le19f4
Le19f0:
	mov	x22, #0
Le19f4:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #232]
Le1a10:
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d10, #0.0
	b.ls	Le1a2c
	fmul	d0, d8, d15
	fcmp	d10, d0
	b.le	Le1da0
Le1a2c:
	ldr	x0, [sp, #128]
	cbz	x0, Le1b30
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3457024
	ldr	x1, [x8, #2480]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3416064
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d10, #0.0
	b.gt	Le1d98
	adrp	x8, #3424256
	ldr	x21, [x8, #2512]  // sel borderWidth
	adrp	x8, #3411968
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, Le1ac8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	Le1ac8
	mov	v10.16b, v0.16b
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	fdiv	d0, d2, d0
	fcmp	d10, d0
	b.mi	Le1d98
Le1ac8:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.le	Le1b54
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #232]
	b	Le1d98
Le1b30:
	adrp	x8, #1568768
	ldr	d0, [x8, #4064]
	fmul	d0, d8, d0
	fadd	d0, d0, d0
	frinta	d0, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fmaxnm	d10, d0, d14
	b	Le1da0
Le1b54:
	str	x24, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #464]
	str	x20, [sp, #296]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3416064
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #464
	add	x3, sp, #840
	mov	x0, x19
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le1ce4
	ldr	x8, [sp, #480]
	ldr	x26, [x8]
	adrp	x8, #3424256
	adrp	x28, #3436544
Le1bcc:
	mov	x27, #0
	ldr	x21, [x8, #2544]
	adrp	x8, #3416064
	ldr	x22, [x8, #4040]  // sel mask
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
Le1be4:
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Le1bfc
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Le1bfc:
	ldr	x8, [sp, #472]
	ldr	x23, [x8, x27, lsl #3]
	ldr	x0, [x28, #3376]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, Le1c38
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.gt	Le1d38
Le1c38:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x28, #3376]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	tbz	w0, #0, Le1cb0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.le	Le1cb8
	b	Le1d4c
Le1cb0:
	mov	x0, x24
	bl	imp_objc_release
Le1cb8:
	add	x27, x27, #1
	cmp	x20, x27
	b.ne	Le1be4
	add	x2, sp, #464
	add	x3, sp, #840
	mov	x0, x19
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3424256
	cbnz	x0, Le1bcc
Le1ce4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x20, [sp, #296]
	mov	x0, x20
	ldr	x23, [sp, #136]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #1863680
	ldr	d0, [x8, #2672]
	fmul	d0, d2, d0
	fadd	d0, d0, d0
	frinta	d0, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fmov	d1, #2.00000000
	fmaxnm	d10, d0, d1
	ldr	x25, [sp, #112]
	ldr	x24, [sp, #40]
	ldr	x22, [sp, #232]
	ldr	x26, [sp, #216]
	b	Le1d98
Le1d38:
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	b	Le1d78
Le1d4c:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
Le1d78:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [sp, #112]
	ldr	x24, [sp, #40]
	ldr	x23, [sp, #136]
	ldr	x22, [sp, #232]
	ldr	x26, [sp, #216]
	ldr	x20, [sp, #296]
Le1d98:
	mov	x0, x20
	bl	imp_objc_release
Le1da0:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	ldr	x19, [sp, #128]
	cbz	x19, Le1e0c
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3416064
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	fcmp	d2, d13
	b.le	Le1e0c
	fabd	d4, d2, d3
	fmov	d5, #2.00000000
	fcmp	d4, d5
	b.pl	Le1e0c
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
Le1e0c:
	fmul	d0, d8, d15
	fcmp	d10, d0
	b.le	Le1e38
	adrp	x8, #1568768
	ldr	d0, [x8, #4064]
	fmul	d0, d8, d0
	fadd	d0, d0, d0
	frinta	d0, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fmaxnm	d10, d0, d14
Le1e38:
	adrp	x8, #1568768
	ldr	d0, [x8, #2968]
	fmul	d0, d8, d0
	fadd	d0, d0, d0
	frinta	d0, d0
	fmov	d13, #0.50000000
	fmul	d0, d0, d13
	fmaxnm	d0, d0, d14
	fcmp	d10, d0
	fcsel	d10, d10, d0, mi
	adrp	x8, #3411968
	ldr	x20, [x8, #3120]  // sel setFrame:
	mov	x0, x24
	mov	x1, x20
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #128]
	cbz	x0, Le1ea0
	adrp	x8, #3416064
	ldr	x1, [x8, #1472]  // sel alpha
	bl	imp_objc_msgSend
	fcvt	s0, d0
	b	Le1ea4
Le1ea0:
	fmov	s0, #1.00000000
Le1ea4:
	adrp	x8, #3424256
	ldr	x1, [x8, #3552]  // sel setOpacity:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	Le1f68
	adrp	x8, #3411968
	ldr	x19, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x26
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #536]
	mov	x0, x26
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #544]
	adrp	x8, #3436544
	ldr	x0, [x8, #2592]
	adrp	x8, #3411968
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #536
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	Le1f7c
Le1f68:
	adrp	x8, #3411968
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
Le1f7c:
	adrp	x8, #3416064
	ldr	x1, [x8, #4040]  // sel mask
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3416064
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	x0, x26
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	fmul	d4, d10, d13
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #3477504
	ldrb	w8, [x8, #2136]
	cbz	w8, Le2014
	adrp	x8, #3477504
	ldr	x8, [x8, #2144]
	cbz	x8, Le2014
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #0
	mov	w21, #1
	b	Le203c
Le2014:
	adrp	x8, #3432448
	ldr	x0, [x8, #3200]
	adrp	x8, #3411968
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w21, #0
	mov	w22, #1
Le203c:
	ldr	x19, [sp, #128]
	adrp	x23, #3432448
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	adrp	x8, #3411968
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x26
	bl	imp_objc_msgSend
	cbz	w22, Le2078
	mov	x0, x20
	bl	imp_objc_release
Le2078:
	cbz	w21, Le2084
	mov	x0, x20
	bl	imp_objc_release
Le2084:
	ldr	x0, [x23, #2856]
	adrp	x8, #3411968
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x24
	bl	sub_e9d38
	mov	x0, x25
	bl	sub_e9cb0
	adrp	x8, #3411968
	ldr	x20, [x8, #1408]  // sel superview
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Le2250
	str	x26, [sp, #296]
	str	x24, [sp, #40]
	mov	w27, #0
	adrp	x8, #3411968
	ldr	x22, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #3407872
	ldr	x23, [x8, #2712]  // sel log:
	adrp	x28, #3452928
	fmov	d8, #-0.50000000
	adrp	x24, #3473408
	mov	x25, x21
Le20f8:
	ldr	x1, [x28, #2280]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, Le2204
	ldr	x26, [sp, #112]
	mov	x0, x26
	ldr	x19, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v8.16b
	bl	imp_CGRectInset
	mov	v4.16b, v9.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v12.16b
	bl	imp_CGRectContainsRect
	tbnz	w0, #0, Le2204
	mov	x0, x25
	mov	w1, #0
	bl	sub_de3cc
	ldr	w8, [x24, #2912]
	add	w9, w8, #1
	str	w9, [x24, #2912]
	cmp	w8, #5
	b.gt	Le2204
	adrp	x8, #3432448
	ldr	x25, [x8, #2560]
	mov	x0, x21
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	ldr	x19, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	stp	d9, d3, [sp, #8]
	str	x26, [sp]
	mov	x0, x25
	mov	x1, x23
	adrp	x2, #3219456  // str "story ring: removed a stale shape mask above the ring (%@ %.0fx%.0f)"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
Le2204:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, Le223c
	add	w8, w27, #1
	mov	x21, x25
	cmp	w27, #3
	mov	x27, x8
	b.lo	Le20f8
Le223c:
	mov	x21, x25
	ldr	x25, [sp, #112]
	ldr	x24, [sp, #40]
	ldr	x19, [sp, #128]
	ldr	x26, [sp, #296]
Le2250:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x26, [sp, #32]
Le2264:
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Le227c:
	mov	x0, x26
	bl	imp_objc_release
Le2284:
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3055616
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le22e8
	add	sp, sp, #992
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
Le22d4:
	mov	x21, #0
Le22d8:
	ldr	x22, [sp, #232]
	mov	x0, x20
	bl	imp_objc_release
	b	Le0ee4
Le22e8:
	bl	imp___stack_chk_fail

// @function e29a4   
sub_e29a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	cbz	x1, Le2a14
	mov	x0, x1
	mov	x1, #0
	mov	x2, #0
	mov	x3, #0
	bl	imp_UIImageWriteToSavedPhotosAlbum
	adrp	x8, #3432448
	ldr	x0, [x8, #3240]
	adrp	x8, #3407872
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [x19, #32]
	adrp	x0, #3215360  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u00ab\u0424\u043e\u0442\u043e\u00bb"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	b	Le2a28
Le2a14:
	ldr	x19, [x19, #32]
	adrp	x0, #3162112  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
Le2a28:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function e2a58   
sub_e2a58:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	cbz	x1, Le2a98
	mov	x2, x1
	adrp	x8, #3432448
	ldr	x0, [x8, #2664]
	adrp	x8, #3407872
	ldr	x1, [x8, #3968]  // sel imageWithData:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le2a9c
Le2a98:
	mov	x20, #0
Le2a9c:
	adrp	x8, #3055616
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1564672
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	str	d0, [sp, #16]
	adrp	x9, #3129344
	add	x9, x9, #1288
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	stp	x0, x20, [sp, #40]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3055616
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function e2b2c   
sub_e2b2c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldp	x19, x20, [x0, #32]
	cbnz	x20, Le2bb8
	mov	x21, x0
	ldr	x22, [x0, #48]
	adrp	x8, #3432448
	ldr	x0, [x8, #2648]
	adrp	x8, #3407872
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3407872
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Le2bb8
	ldr	x0, [x21, #48]
	adrp	x8, #3407872
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
Le2bb8:
	ldr	x2, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function e2bd4   
sub_e2bd4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	sub_3df60
	tbnz	w0, #0, Le34ac
	adrp	x0, #2867200
	add	x0, x0, #292
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3407872
	ldr	x20, [x8, #3160]  // sel setHidden:
	adr	x2, #2232
	nop
	adrp	x3, #3473408
	add	x3, x3, #2192
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3411968
	ldr	x21, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #2352
	nop
	adrp	x3, #3473408
	add	x3, x3, #2200
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #315
	bl	imp_objc_getClass
	mov	x22, x0
	adr	x2, #2492
	nop
	adrp	x3, #3473408
	add	x3, x3, #2208
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #2684
	nop
	adrp	x3, #3473408
	add	x3, x3, #2216
	mov	x0, x22
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3411968
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #3152
	nop
	adrp	x3, #3473408
	add	x3, x3, #2224
	mov	x0, x22
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #346
	bl	imp_objc_getClass
	adrp	x8, #3411968
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	adr	x2, #3276
	nop
	adrp	x3, #3473408
	add	x3, x3, #2232
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #359
	bl	imp_objc_getClass
	mov	x23, x0
	adr	x2, #3632
	nop
	adrp	x3, #3473408
	add	x3, x3, #2240
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3407872
	ldr	x22, [x8, #3536]  // sel setImage:
	adr	x2, #3772
	nop
	adrp	x3, #3473408
	add	x3, x3, #2248
	mov	x0, x23
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #379
	bl	imp_objc_getClass
	mov	x23, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #200]  // sel layoutSublayersOfLayer:
	adr	x2, #3892
	nop
	adrp	x3, #3473408
	add	x3, x3, #2256
	bl	imp_MSHookMessageEx
	adr	x2, #4044
	nop
	adrp	x3, #3473408
	add	x3, x3, #2264
	mov	x0, x23
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #400
	bl	imp_objc_getClass
	mov	x23, x0
	adr	x2, #4084
	nop
	adrp	x3, #3473408
	add	x3, x3, #2272
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3424256
	ldr	x1, [x8, #208]  // sel setModel:
	adr	x2, #4368
	nop
	adrp	x3, #3473408
	add	x3, x3, #2280
	mov	x0, x23
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #433
	bl	imp_objc_getClass
	adr	x2, #4384
	nop
	adrp	x3, #3473408
	add	x3, x3, #2288
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #465
	bl	imp_objc_getClass
	adr	x2, #4620
	nop
	adrp	x3, #3473408
	add	x3, x3, #2296
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #485
	bl	imp_objc_getClass
	mov	x23, x0
	adr	x2, #4760
	nop
	adrp	x3, #3473408
	add	x3, x3, #2304
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #4868
	nop
	adrp	x3, #3473408
	add	x3, x3, #2312
	mov	x0, x23
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #4960
	nop
	adrp	x3, #3473408
	add	x3, x3, #2320
	mov	x0, x23
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #510
	bl	imp_objc_getClass
	adr	x2, #5068
	nop
	adrp	x3, #3473408
	add	x3, x3, #2328
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #535
	bl	imp_objc_getClass
	adr	x2, #5292
	nop
	adrp	x3, #3473408
	add	x3, x3, #2336
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #551
	bl	imp_objc_getClass
	adr	x2, #5528
	nop
	adrp	x3, #3473408
	add	x3, x3, #2344
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #600
	bl	imp_objc_getClass
	mov	x23, x0
	adr	x2, #5624
	nop
	adrp	x3, #3473408
	add	x3, x3, #2352
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adr	x2, #7460
	nop
	adrp	x3, #3473408
	add	x3, x3, #2360
	mov	x0, x23
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #7756
	nop
	adrp	x3, #3473408
	add	x3, x3, #2368
	mov	x0, x23
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #612
	bl	imp_objc_getClass
	adr	x2, #9212
	nop
	adrp	x3, #3473408
	add	x3, x3, #2376
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #657
	bl	imp_objc_getClass
	adr	x2, #10088
	nop
	adrp	x3, #3473408
	add	x3, x3, #2384
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #685
	bl	imp_objc_getClass
	adr	x2, #10136
	nop
	adrp	x3, #3473408
	add	x3, x3, #2392
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #637
	bl	imp_objc_getClass
	mov	x22, x0
	adr	x2, #10276
	nop
	adrp	x3, #3473408
	add	x3, x3, #2400
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #10432
	nop
	adrp	x3, #3473408
	add	x3, x3, #2408
	mov	x0, x22
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3424256
	ldr	x1, [x8, #216]  // sel p_refreshUIForStateChange
	adr	x2, #10796
	nop
	adrp	x3, #3473408
	add	x3, x3, #2416
	mov	x0, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2867200
	add	x0, x0, #713
	bl	imp_objc_getClass
	mov	x22, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #224]  // sel render
	adr	x2, #10848
	nop
	adrp	x3, #3469312
	add	x3, x3, #2424
	bl	imp_MSHookMessageEx
	adrp	x8, #3420160
	ldr	x1, [x8, #232]  // sel imageDidLoadWithImage:error:
	adr	x2, #10864
	nop
	adrp	x3, #3469312
	add	x3, x3, #2432
	mov	x0, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #723
	bl	imp_objc_getClass
	mov	x22, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #240]  // sel setTtk_isTransiting:
	adr	x2, #10860
	nop
	adrp	x3, #3469312
	add	x3, x3, #2440
	bl	imp_MSHookMessageEx
	adr	x2, #10904
	nop
	adrp	x3, #3469312
	add	x3, x3, #2448
	mov	x0, x22
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #749
	bl	imp_objc_getClass
	adr	x2, #10964
	nop
	adrp	x3, #3469312
	add	x3, x3, #2456
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #775
	bl	imp_objc_getClass
	adr	x2, #11012
	nop
	adrp	x3, #3469312
	add	x3, x3, #2464
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #807
	bl	imp_objc_getClass
	adr	x2, #11040
	nop
	adrp	x3, #3469312
	add	x3, x3, #2472
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #831
	bl	imp_objc_getClass
	adrp	x8, #3407872
	ldr	x1, [x8, #4056]  // sel setPath:
	adr	x2, #11672
	nop
	adrp	x3, #3469312
	add	x3, x3, #2480
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #844
	bl	imp_objc_getClass
	adrp	x8, #3407872
	ldr	x1, [x8, #4064]  // sel setMask:
	adr	x2, #11924
	nop
	adrp	x3, #3469312
	add	x3, x3, #2488
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #852
	bl	imp_objc_getClass
	mov	x22, x0
	adr	x2, #12748
	nop
	adrp	x3, #3469312
	add	x3, x3, #2496
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #12796
	nop
	adrp	x3, #3469312
	add	x3, x3, #2504
	mov	x0, x22
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3420160
	ldr	x1, [x8, #248]  // sel setBorderWidth:forBorderView:
	adr	x2, #12860
	nop
	adrp	x3, #3469312
	add	x3, x3, #2512
	mov	x0, x22
	bl	imp_MSHookMessageEx
	adr	x2, #13048
	nop
	adrp	x3, #3469312
	add	x3, x3, #2520
	mov	x0, x22
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #870
	bl	imp_objc_getClass
	adr	x2, #13424
	nop
	adrp	x3, #3469312
	add	x3, x3, #2528
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #889
	bl	imp_objc_getClass
	mov	x21, x0
	adr	x2, #13448
	nop
	adrp	x3, #3469312
	add	x3, x3, #2536
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #13500
	nop
	adrp	x3, #3469312
	add	x3, x3, #2544
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3403776
	ldr	x22, [x8, #4064]  // sel setColors:
	adr	x2, #13584
	nop
	adrp	x3, #3469312
	add	x3, x3, #2552
	mov	x0, x21
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #911
	bl	imp_objc_getClass
	mov	x21, x0
	adr	x2, #13676
	nop
	adrp	x3, #3469312
	add	x3, x3, #2560
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #13716
	nop
	adrp	x3, #3469312
	add	x3, x3, #2568
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #13752
	nop
	adrp	x3, #3469312
	add	x3, x3, #2576
	mov	x0, x21
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x8, #3407872
	ldr	x1, [x8, #32]  // sel setAlpha:
	adr	x2, #13840
	nop
	adrp	x3, #3469312
	add	x3, x3, #2584
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #938
	bl	imp_objc_getClass
	adr	x2, #13904
	nop
	adrp	x3, #3469312
	add	x3, x3, #2592
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2469888
	add	x0, x0, #2249
	bl	imp_objc_getClass
	adrp	x8, #3407872
	ldr	x20, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #14324
	nop
	adrp	x3, #3469312
	add	x3, x3, #2600
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2469888
	add	x0, x0, #2278
	bl	imp_objc_getClass
	adr	x2, #14380
	nop
	adrp	x3, #3469312
	add	x3, x3, #2608
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #987
	bl	imp_objc_getClass
	adr	x2, #14436
	nop
	adrp	x3, #3469312
	add	x3, x3, #2616
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #1030
	bl	imp_objc_getClass
	adrp	x8, #3407872
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #15044
	nop
	adrp	x3, #3469312
	add	x3, x3, #2624
	bl	imp_MSHookMessageEx
	adrp	x0, #2863104
	add	x0, x0, #1061
	bl	imp_objc_getClass
	cbz	x0, Le342c
	adrp	x0, #2863104
	add	x0, x0, #1061
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3420160
	ldr	x1, [x8, #256]  // sel setAvatarStartSnapShot:
	adr	x2, #16940
	nop
	adrp	x3, #3469312
	add	x3, x3, #2632
	bl	imp_MSHookMessageEx
	adrp	x8, #3420160
	ldr	x1, [x8, #264]  // sel installRingOnlyAvatarInnerBorderPlaceholderForView:
	adr	x2, #17012
	nop
	adrp	x3, #3469312
	add	x3, x3, #2640
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3420160
	ldr	x1, [x8, #272]  // sel finishAnimationWithCompletionBlock:
	adr	x2, #17112
	nop
	adrp	x3, #3469312
	add	x3, x3, #2648
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3420160
	ldr	x1, [x8, #280]  // sel cancelAnimationWithCompletionBlock:
	adr	x2, #17212
	nop
	adrp	x3, #3469312
	add	x3, x3, #2656
	mov	x0, x19
	bl	imp_MSHookMessageEx
Le342c:
	adrp	x0, #2863104
	add	x0, x0, #1105
	bl	imp_objc_getClass
	cbz	x0, Le3464
	adrp	x0, #2863104
	add	x0, x0, #1105
	bl	imp_objc_getClass
	adrp	x8, #3420160
	ldr	x1, [x8, #288]  // sel ringOnlyOffscreenSnapshotForView:
	adr	x2, #17284
	nop
	adrp	x3, #3469312
	add	x3, x3, #2664
	bl	imp_MSHookMessageEx
Le3464:
	adrp	x0, #2863104
	add	x0, x0, #1138
	bl	imp_objc_getClass
	cbz	x0, Le34ac
	adrp	x0, #2863104
	add	x0, x0, #1138
	bl	imp_objc_getClass
	adrp	x8, #3420160
	ldr	x1, [x8, #296]  // sel setAvatarSnapshot:
	adr	x2, #17360
	nop
	adrp	x3, #3469312
	add	x3, x3, #2672
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_MSHookMessageEx
Le34ac:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function e34c0   
sub_e34c0:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #3469312
	ldr	x0, [x8, #2192]
	str	x0, [sp, #8]
	adrp	x8, #3428352
	ldr	x0, [x8, #2568]
	adrp	x8, #3403776
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3145728  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	orr	w2, w23, w19
	mov	x0, x21
	mov	x1, x20
	ldr	x3, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function e3558   
sub_e3558:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2200]
	blr	x8
	adrp	x8, #3428352
	ldr	x0, [x8, #2568]
	adrp	x8, #3403776
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3145728  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, Le3600
	adrp	x8, #3407872
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le3600
	adrp	x8, #3403776
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
Le3600:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function e3610   
sub_e3610:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3428352
	ldr	x0, [x8, #2568]
	adrp	x8, #3403776
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3145728  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Le36c0
	adrp	x8, #3448832
	ldr	x22, [x8, #2488]
	adrp	x8, #3428352
	ldr	x0, [x8, #2576]
	adrp	x8, #3403776
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #1
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
Le36c0:
	adrp	x8, #3469312
	ldr	x3, [x8, #2208]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x3

// @function e36e8   
sub_e36e8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2216]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3407872
	ldr	x20, [x8, #1280]  // sel window
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #3428352
	adrp	x26, #3403776
	adrp	x24, #3403776
	cbz	x0, Le3800
	ldr	x0, [x25, #2568]
	ldr	x1, [x26, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x24, #2784]
	adrp	x2, #3145728  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Le3800
	adrp	x8, #3407872
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, Le3808
	adrp	x8, #3448832
	ldr	x20, [x8, #2488]
	adrp	x8, #3428352
	ldr	x0, [x8, #2576]
	adrp	x8, #3403776
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3403776
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	b	Le38c4
Le3800:
	mov	x0, x21
	bl	imp_objc_release
Le3808:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Le38bc
	ldr	x0, [x25, #2568]
	ldr	x1, [x26, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x24, #2784]
	adrp	x2, #3145728  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w22, #0, Le38c4
	adrp	x21, #3448832
	ldr	x1, [x21, #2488]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Le38bc
	ldr	x1, [x21, #2488]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3407872
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	bl	imp_objc_msgSend
Le38bc:
	mov	x0, x20
	bl	imp_objc_release
Le38c4:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function e38e0   
sub_e38e0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2224]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3428352
	ldr	x0, [x8, #2568]
	adrp	x8, #3403776
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3145728  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, Le3978
	adrp	x8, #3407872
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le3978
	adrp	x8, #3403776
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
Le3978:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e398c   
sub_e398c:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #3051520
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3469312
	ldr	x8, [x8, #2232]
	blr	x8
	adrp	x8, #3469312
	ldrb	w8, [x8, #2096]
	cbz	w8, Le3ab8
	adrp	x8, #3448832
	ldr	x1, [x8, #2440]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Le3ab0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3407872
	ldr	x1, [x8, #3800]  // sel allObjects
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3403776
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le3aa8
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
Le3a50:
	mov	x23, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
Le3a5c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Le3a74
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Le3a74:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_d88e8
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	Le3a5c
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le3a50
Le3aa8:
	mov	x0, x20
	bl	imp_objc_release
Le3ab0:
	mov	x0, x19
	bl	imp_objc_release
Le3ab8:
	ldur	x8, [x29, #-72]
	adrp	x9, #3051520
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le3aec
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
Le3aec:
	bl	imp___stack_chk_fail
	b	Le3af8
	b	Le3af8
Le3af8:
	cmp	w1, #1
	b.ne	Le3b0c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le3ab0
Le3b0c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e3b14   
sub_e3b14:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2240]
	blr	x8
	cbz	x19, Le3b80
	adrp	x1, #3215360  // str "props"
	add	x1, x1, #384
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le3b80
	mov	x20, x0
	adrp	x1, #3149824  // str "uid"
	add	x1, x1, #2048
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	Le3b84
Le3b80:
	mov	x21, #0
Le3b84:
	adrp	x0, #3452928
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	x21, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function e3bc0   
sub_e3bc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2248]
	blr	x8
	cbz	x19, Le3c2c
	adrp	x1, #3215360  // str "props"
	add	x1, x1, #384
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le3c2c
	mov	x20, x0
	adrp	x1, #3149824  // str "uid"
	add	x1, x1, #2048
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	Le3c30
Le3c2c:
	mov	x21, #0
Le3c30:
	adrp	x0, #3452928
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	x21, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function e3c6c   
sub_e3c6c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x22, [x8, #2256]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	blr	x22
	adrp	x8, #3403776
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x20, x21
	b.ne	Le3d08
	adrp	x0, #3452928
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
Le3d08:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function e3d18   
sub_e3d18:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2264]
	blr	x8
	adrp	x0, #3452928
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function e3d6c   
sub_e3d6c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2272]
	blr	x8
	cbz	x19, Le3db4
	adrp	x1, #3215360  // str "userAvatarView"
	add	x1, x1, #416
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le3db8
Le3db4:
	mov	x20, #0
Le3db8:
	adrp	x8, #3428352
	ldr	x0, [x8, #2744]
	adrp	x8, #3403776
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x19, Le3e50
	adrp	x1, #3162112  // str "model"
	add	x1, x1, #2880
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Le3e54
	adrp	x1, #3215360  // str "author"
	add	x1, x1, #448
	mov	x0, x22
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le3e54
	mov	x24, x0
	adrp	x1, #3153920  // str "userID"
	add	x1, x1, #1760
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	Le3e58
Le3e50:
	mov	x22, #0
Le3e54:
	mov	x23, #0
Le3e58:
	cmp	w21, #0
	csel	x1, x20, xzr, ne
	adrp	x0, #3452928
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	x23, [x0]
	mov	x0, x19
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function e3ea8   
sub_e3ea8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2280]
	blr	x8
	adrp	x8, #3411968
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function e3edc   
sub_e3edc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3469312
	ldr	x8, [x8, #2288]
	blr	x8
	cbz	x19, Le3f24
	adrp	x1, #3215360  // str "avatarView"
	add	x1, x1, #480
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le3f28
Le3f24:
	mov	x20, #0
Le3f28:
	adrp	x8, #3428352
	ldr	x0, [x8, #2744]
	adrp	x8, #3403776
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x19, Le3fa0
	adrp	x1, #3158016  // str "user"
	add	x1, x1, #1920
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le3fa0
	mov	x23, x0
	adrp	x1, #3153920  // str "userID"
	add	x1, x1, #1760
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	Le3fa4
Le3fa0:
	mov	x22, #0
Le3fa4:
	cmp	w21, #0
	csel	x1, x20, xzr, ne
	adrp	x0, #3452928
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	x22, [x0]
	mov	x0, x19
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function e3fec   
sub_e3fec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2296]
	blr	x8
	cbz	x19, Le4030
	adrp	x1, #3207168  // str "avatarImageView"
	add	x1, x1, #2400
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le4034
Le4030:
	mov	x20, #0
Le4034:
	adrp	x8, #3424256
	ldr	x0, [x8, #2744]
	adrp	x8, #3399680
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x1, x20, xzr, ne
	adrp	x0, #3448832
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e40a0   
sub_e40a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2304]
	blr	x8
	adrp	x8, #3465216
	ldrb	w9, [x8, #2136]
	nop
	ldr	x8, [x8, #2144]
	cmp	x8, #0
	cset	w8, ne
	cbz	w9, Le4108
	adrp	x9, #3465216
	ldrb	w9, [x9, #2137]
	eor	w9, w9, #0x1
	orr	w8, w8, w9
	tbz	w8, #0, Le4108
	adrp	x8, #3403776
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le4108
	mov	x0, x19
	bl	sub_ef32c
Le4108:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e4124   
sub_e4124:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2312]
	blr	x8
	adrp	x8, #3465216
	ldrb	w9, [x8, #2136]
	nop
	ldr	x8, [x8, #2144]
	cmp	x8, #0
	cset	w8, ne
	cbz	w9, Le4180
	adrp	x9, #3465216
	ldrb	w9, [x9, #2137]
	eor	w9, w9, #0x1
	orr	w8, w8, w9
	tbz	w8, #0, Le4180
	tbnz	w20, #0, Le4180
	mov	x0, x19
	bl	sub_ef32c
Le4180:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e419c   
sub_e419c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2320]
	blr	x8
	adrp	x8, #3465216
	ldrb	w9, [x8, #2136]
	nop
	ldr	x8, [x8, #2144]
	cmp	x8, #0
	cset	w8, ne
	cbz	w9, Le4214
	adrp	x9, #3465216
	ldrb	w9, [x9, #2137]
	eor	w9, w9, #0x1
	orr	w8, w8, w9
	tbz	w8, #0, Le4214
	adrp	x8, #3403776
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le4214
	mov	x0, x19
	bl	sub_ef32c
Le4214:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e4230   
sub_e4230:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2328]
	blr	x8
	cbz	x19, Le426c
	adrp	x1, #3211264  // str "avatarContainerView"
	add	x1, x1, #512
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Le426c:
	adrp	x8, #3424256
	ldr	x0, [x8, #2744]
	adrp	x8, #3399680
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Le4304
	adrp	x8, #3403776
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le4304
	adrp	x8, #3399680
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d0, #16.00000000
	fcmp	d2, d0
	b.mi	Le4304
	bl	sub_efdb8
	tbnz	w0, #0, Le42f4
	adrp	x8, #3444736
	ldr	x1, [x8, #2280]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le4304
Le42f4:
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
Le4304:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Le432c
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch
Le432c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e4334   
sub_e4334:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2336]
	blr	x8
	cbz	x19, Le437c
	adrp	x1, #3211264  // str "imageView"
	add	x1, x1, #544
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le4380
Le437c:
	mov	x20, #0
Le4380:
	adrp	x8, #3424256
	ldr	x0, [x8, #2744]
	adrp	x8, #3399680
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x19, Le43f8
	adrp	x1, #3158016  // str "model"
	add	x1, x1, #2880
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le43f8
	mov	x23, x0
	adrp	x1, #3211264  // str "ttkAvatarUserID"
	add	x1, x1, #576
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	Le43fc
Le43f8:
	mov	x22, #0
Le43fc:
	cmp	w21, #0
	csel	x1, x20, xzr, ne
	adrp	x0, #3448832
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	x22, [x0]
	mov	x0, x19
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function e4444   
sub_e4444:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2344]
	blr	x8
	cbz	x19, Le448c
	adrp	x1, #3149824  // str "userID"
	add	x1, x1, #1760
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	b	Le4490
Le448c:
	mov	x20, #0
Le4490:
	adrp	x0, #3448832
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	x20, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function e44cc   
sub_e44cc:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x21, x1
	mov	x20, x0
	adrp	x8, #3047424
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2352]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x23
	blr	x8
	bl	sub_efdb8
	cbz	w0, Le4b8c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3399680
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.ge	Le48b4
Le455c:
	str	x23, [sp, #64]
	str	x20, [sp, #80]
	mov	x0, x20
	bl	sub_ebbd8
	str	w0, [sp, #60]
	adrp	x8, #3465216
	ldrb	w8, [x8, #2096]
	ldr	w24, [sp, #60]
	cbz	w8, Le4a08
	cmp	w24, #1
	b.ne	Le4a08
	ldr	x0, [sp, #80]
	bl	sub_ee18c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #3424256
	ldr	x0, [x8, #2968]
	adrp	x8, #3403776
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, Le49e8
	adrp	x8, #3424256
	ldr	x0, [x8, #2648]
	adrp	x8, #3399680
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3399680
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, Le49e8
	adrp	x8, #3424256
	ldr	x0, [x8, #2784]
	adrp	x8, #3399680
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3424256
	ldr	x0, [x8, #2792]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #32]
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, Le4658
	adrp	x8, #3399680
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x22
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
Le4658:
	adrp	x8, #3424256
	ldr	x0, [x8, #2592]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, #0
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, Le4690
	adrp	x8, #3403776
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
Le4690:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x8, #3399680
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x0, [sp, #72]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x28, [sp, #72]
	cbz	x0, Le49d8
	str	x20, [sp]
	mov	w23, #0
	ldr	x8, [sp, #112]
	adrp	x9, #3411968
	adrp	x10, #3399680
	ldr	x8, [x8]
	str	x8, [sp, #88]
	adrp	x8, #3399680
	adrp	x11, #3403776
Le46f0:
	mov	x20, #0
	ldr	x12, [x9, #4064]
	ldr	x9, [x10, #3928]
	stp	x9, x12, [sp, #40]
	ldr	x9, [x8, #2720]
	ldr	x8, [x11, #688]
	stp	x8, x9, [sp, #16]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
Le4714:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	Le4730
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
Le4730:
	ldr	x8, [sp, #104]
	ldr	x22, [x8, x20, lsl #3]
	adrp	x8, #3424256
	ldr	x0, [x8, #2792]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, Le4774
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Le47a0
Le4774:
	adrp	x8, #3424256
	ldr	x0, [x8, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
Le47a0:
	mov	x22, x0
	cbz	x0, Le4850
	mov	x0, x22
	bl	sub_daad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Le4854
	mov	x0, x24
	bl	sub_ebce4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbnz	x0, Le48d4
	bl	sub_ebdac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #40]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w25, Le4848
	adrp	x8, #3424256
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x25, Le48d0
Le4848:
	mov	w23, #1
	b	Le4854
Le4850:
	mov	x24, #0
Le4854:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x19, x20
	b.ne	Le4714
	add	x2, sp, #96
	add	x3, sp, #160
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3411968
	adrp	x10, #3399680
	adrp	x8, #3399680
	adrp	x11, #3403776
	cbnz	x0, Le46f0
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x20, [sp]
	tbz	w23, #0, Le49e0
	mov	x28, #0
	b	Le48f0
Le48b4:
	fmov	d0, #16.00000000
	fcmp	d2, d0
	fabd	d0, d2, d3
	fmov	d1, #2.00000000
	fccmp	d0, d1, #0, pl
	b.gt	Le4b84
	b	Le455c
Le48d0:
	mov	x28, x25
Le48d4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x20, [sp]
Le48f0:
	adrp	x19, #3444736
	ldr	x1, [x19, #2376]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x19, #2376]
	adrp	x8, #3141632  // str ""
	add	x8, x8, #2368
	cmp	x28, #0
	csel	x2, x8, x28, eq
	mov	x0, x20
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	cbz	x28, Le4988
	mov	x0, x28
	bl	sub_dabd4
	cbz	x0, Le4988
	adrp	x8, #3399680
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le49d0
	adrp	x8, #3403776
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3407872
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	Le49d0
Le4988:
	adrp	x8, #3444736
	ldr	x24, [x8, #2320]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	sub_e9070
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	sub_e934c
Le49d0:
	mov	x0, x22
	bl	imp_objc_release
Le49d8:
	mov	x0, x28
	bl	imp_objc_release
Le49e0:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
Le49e8:
	ldr	x19, [sp, #32]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w24, [sp, #60]
Le4a08:
	adrp	x19, #3444736
	ldr	x1, [x19, #2496]
	ldr	x20, [sp, #80]
	mov	x0, x20
	ldr	x23, [sp, #64]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	w24, #1
	b.eq	Le4b04
	cbz	x22, Le4b04
	ldr	x1, [x19, #2496]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x0, Le4b64
	mov	w19, #0
	adrp	x8, #3403776
	ldr	x23, [x8, #1408]  // sel superview
	adrp	x20, #3444736
	fmov	d9, #3.00000000
	mov	x24, x22
Le4a78:
	ldr	x1, [x20, #2280]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le4ad0
	mov	x25, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	fabd	d8, d8, d2
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d8, d9
	b.pl	Le4ad0
	mov	x0, x24
	mov	w1, #0
	bl	sub_de3cc
Le4ad0:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	w19, #1
	b.hi	Le4b68
	add	w19, w19, #1
	mov	x24, x25
	cbnz	x25, Le4a78
	b	Le4b68
Le4b04:
	cmp	w24, #1
	b.ne	Le4b84
	ldr	x21, [x19, #2496]
	adrp	x8, #3424256
	ldr	x0, [x8, #2576]
	adrp	x8, #3399680
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, #0
	mov	w2, #1
	bl	sub_e9d90
	b	Le4b84
Le4b64:
	mov	x25, x22
Le4b68:
	mov	x0, x22
	mov	w1, #0
	ldr	x23, [sp, #64]
	bl	sub_de83c
	mov	x0, x25
	bl	imp_objc_release
	ldr	x20, [sp, #80]
Le4b84:
	mov	x0, x20
	bl	imp_objc_release
Le4b8c:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3047424
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le4bd0
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
Le4bd0:
	bl	imp___stack_chk_fail
	b	Le4bf0
	b	Le4bf0
	str	x23, [sp, #64]
	b	Le4bf0
	b	Le4bf0
	b	Le4bf0
	b	Le4bf0
Le4bf0:
	cmp	w1, #1
	b.ne	Le4c08
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x23, [sp, #64]
	b	Le4b8c
Le4c08:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e4c10   
sub_e4c10:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2360]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3465216
	ldrb	w8, [x8, #2096]
	cmp	x0, #0
	ccmp	w8, #0, #4, ne
	b.eq	Le4d30
	adrp	x8, #3444736
	ldr	x1, [x8, #2424]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le4d30
	mov	x21, x0
	adrp	x8, #3444736
	ldr	x1, [x8, #2312]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x22, Le4d38
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #3047424
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1556480
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #45500
	nop
	adrp	x9, #3047424
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #3047424
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	b	Le4d38
Le4d30:
	mov	x0, x20
	bl	imp_objc_release
Le4d38:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function e4d54   
sub_e4d54:
	sub	sp, sp, #192
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #2368]
	blr	x8
	bl	sub_efdb8
	cbz	w0, Le4e50
	adrp	x8, #3444736
	ldr	x1, [x8, #2496]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	cbz	x20, Le4dec
	mov	x1, #0
	mov	w2, #1
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	b	sub_e9d90
Le4dec:
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #3444736
	ldr	x1, [x23, #2504]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le4e78
	adrp	x8, #3444736
	ldr	x1, [x8, #2512]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, Le4e50
Le4e40:
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
Le4e50:
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	ret
Le4e78:
	adrp	x8, #3399680
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #3399680
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fcmp	d8, d0
	b.mi	Le52c4
	adrp	x8, #1560576
	ldr	d0, [x8, #96]
	fcmp	d8, d0
	b.gt	Le52c4
	fabd	d0, d8, d9
	fmov	d1, #2.00000000
	fcmp	d0, d1
	ccmp	x20, #0, #4, le
	b.eq	Le52c4
	adrp	x8, #3403776
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Le52c4
	ldr	x21, [x23, #2504]
	adrp	x8, #3424256
	ldr	x0, [x8, #2576]
	adrp	x8, #3399680
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	str	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3416064
	ldr	x1, [x8, #552]  // sel renderingMode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	Le52c4
	adrp	x8, #3416064
	ldr	x1, [x8, #560]  // sel isSymbolImage
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le52c4
	adrp	x8, #3403776
	ldr	x1, [x8, #696]  // sel size
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	adrp	x8, #3403776
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x20
	bl	imp_objc_msgSend
	fmul	d0, d9, d0
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fcmp	d0, d1
	b.mi	Le52c4
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Le5140
	mov	w25, #0
	mov	w23, #0
	adrp	x8, #3399680
	ldr	x8, [x8, #2984]  // sel layer
	str	x8, [sp, #56]
	adrp	x8, #3407872
	ldr	x8, [x8, #1080]  // sel cornerRadius
	str	x8, [sp, #40]
	adrp	x8, #3411968
	ldr	x9, [x8, #2480]  // sel masksToBounds
	adrp	x8, #3403776
	ldr	x8, [x8, #1496]  // sel clipsToBounds
	stp	x8, x9, [sp, #8]
	adrp	x8, #3403776
	ldr	x8, [x8, #4040]  // sel mask
	str	x8, [sp, #24]
	adrp	x8, #3399680
	fmov	d10, #6.00000000
	adrp	x9, #1552384
	ldr	d11, [x9, #1656]
	mov	x21, x19
	ldr	x8, [x8, #1408]
	str	x8, [sp, #48]
Le5020:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	fabd	d0, d2, d8
	fcmp	d0, d10
	b.gt	Le5148
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	fmul	d1, d9, d11
	fcmp	d0, d1
	b.ge	Le50b0
	mov	w24, #0
Le506c:
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w25, ne
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	w24, Le50f4
	b	Le50fc
Le50b0:
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	tbz	w0, #0, Le50dc
	mov	w25, #1
	b	Le50f4
Le50dc:
	mov	x0, x21
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	w24, #1
	mov	w25, #1
	tbz	w0, #0, Le506c
Le50f4:
	mov	x0, x27
	bl	imp_objc_release
Le50fc:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	w23, #1
	b.hi	Le514c
	cbz	x26, Le514c
	add	w23, w23, #1
	eor	w8, w25, #0x1
	mov	x21, x26
	tbnz	w8, #0, Le5020
	b	Le514c
Le5140:
	mov	x26, x19
	b	Le52bc
Le5148:
	mov	x26, x21
Le514c:
	tbz	w25, #0, Le52bc
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x21, Le52b8
	mov	w23, #0
	adrp	x8, #3395584
	ldr	x22, [x8, #2928]  // sel class
	adrp	x8, #3399680
	ldr	x24, [x8, #616]  // sel containsString:
	adrp	x25, #3207168  // str "Share"
	add	x25, x25, #608
	adrp	x27, #3207168  // str "Transmit"
	add	x27, x27, #640
Le5198:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le51f0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le51f0
	mov	x0, x26
	mov	x1, x24
	adrp	x2, #3207168  // str "Forward"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	tbz	w0, #0, Le5238
Le51f0:
	mov	w28, #1
Le51f4:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	w23, #12
	b.hi	Le5254
	cbz	x26, Le5254
	add	w23, w23, #1
	eor	w8, w28, #0x1
	mov	x21, x26
	tbnz	w8, #0, Le5198
	b	Le5254
Le5238:
	mov	x0, x26
	mov	x1, x24
	adrp	x2, #3207168  // str "SendTo"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x28, x0
	b	Le51f4
Le5254:
	tbz	w28, #0, Le52bc
	adrp	x8, #3440640
	ldr	x21, [x8, #2512]
	adrp	x8, #3420160
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	Le4e40
Le52b8:
	mov	x26, #0
Le52bc:
	mov	x0, x26
	bl	imp_objc_release
Le52c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	b	imp_objc_release
	b	Le5300
	b	Le5300
Le5300:
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	b	imp_objc_end_catch

// @function e532c   
sub_e532c:
	sub	sp, sp, #432
	stp	d13, d12, [sp, #288]
	stp	d11, d10, [sp, #304]
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3461120
	ldr	x8, [x8, #2376]
	blr	x8
	bl	sub_efdb8
	cbz	w0, Le563c
	adrp	x8, #3399680
	ldr	x1, [x8, #1304]  // sel subviews
	str	x19, [sp, #72]
	mov	x0, x19
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	mov	x0, x20
	bl	imp_objc_release
	mov	x19, #0
	mov	w21, #0
	adrp	x8, #3395584
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp]
	adrp	x8, #3395584
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #24]
	fmov	d12, #20.00000000
	fmov	d13, #2.00000000
Le53ec:
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cbz	x0, Le5618
	adrp	x8, #3420160
	ldr	x0, [x8, #2784]
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	add	x2, sp, #80
	add	x3, sp, #144
	str	x0, [sp, #64]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w21, [sp, #20]
	str	x20, [sp, #40]
	cbz	x0, Le55f4
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
Le5458:
	mov	x23, #0
	adrp	x8, #3399680
	ldr	x27, [x8, #1464]  // sel isHidden
	adrp	x8, #3395584
	ldr	x28, [x8, #3008]  // sel bounds
	adrp	x8, #3399680
	ldr	x24, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #3395584
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #48]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	adrp	x8, #3399680
	ldr	x20, [x8, #1504]  // sel addObjectsFromArray:
Le5498:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Le54b0
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
Le54b0:
	ldr	x8, [sp, #88]
	ldr	x22, [x8, x23, lsl #3]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le55cc
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	ldr	x2, [sp, #72]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	fabd	d0, d2, d3
	fcmp	d0, d13
	cset	w8, mi
	fcmp	d2, d12
	mov	x9, #4634204016564240384
	fmov	d0, x9
	fccmp	d2, d0, #2, ge
	csel	w21, wzr, w8, hi
	adrp	x8, #3420160
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	and	w8, w21, w0
	cmp	w8, #1
	b.ne	Le559c
	cbz	x19, Le5584
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	ldr	x2, [sp, #72]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fcmp	d8, d0
	b.pl	Le559c
Le5584:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
Le559c:
	mov	x0, x22
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #40]
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Le55cc:
	add	x23, x23, #1
	cmp	x25, x23
	b.ne	Le5498
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le5458
Le55f4:
	ldr	x20, [sp, #64]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w21, [sp, #20]
	add	w21, w21, #1
	cmp	w21, #5
	b.ne	Le53ec
Le5618:
	cbz	x19, Le562c
	mov	x0, x19
	mov	x1, #0
	mov	w2, #1
	bl	sub_e9d90
Le562c:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
Le563c:
	ldur	x8, [x29, #-144]
	adrp	x9, #3043328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le5680
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	ldp	d11, d10, [sp, #304]
	ldp	d13, d12, [sp, #288]
	add	sp, sp, #432
	ret
Le5680:
	bl	imp___stack_chk_fail
	b	Le56a0
	b	Le56a0
	b	Le56a0
	b	Le56a0
	b	Le56a0
	b	Le56a0
	b	Le56a0
Le56a0:
	cmp	w1, #1
	b.ne	Le56b4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le563c
Le56b4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e56bc   
sub_e56bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2384]
	blr	x8
	adrp	x0, #3444736
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function e5710   
sub_e5710:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2392]
	blr	x8
	cbz	x19, Le574c
	adrp	x1, #3207168  // str "backgroundView"
	add	x1, x1, #736
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Le574c:
	adrp	x8, #3420160
	ldr	x0, [x8, #2744]
	adrp	x8, #3395584
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Le57b4
	adrp	x8, #3461120
	ldrb	w8, [x8, #2136]
	cmp	w8, #0
	cset	w8, ne
	adrp	x9, #3461120
	ldr	x9, [x9, #2144]
	cmp	x9, #0
	cset	w9, ne
	adrp	x10, #3461120
	ldrb	w10, [x10, #2137]
	eor	w10, w10, #0x1
	orr	w9, w9, w10
	and	w1, w8, w9
	mov	x0, x19
	bl	sub_de3cc
Le57b4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function e57c4   
sub_e57c4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2400]
	blr	x8
	cbz	x19, Le5808
	adrp	x1, #3207168  // str "contentView"
	add	x1, x1, #768
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le580c
Le5808:
	mov	x20, #0
Le580c:
	adrp	x8, #3420160
	ldr	x0, [x8, #2744]
	adrp	x8, #3395584
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x1, x20, xzr, ne
	adrp	x0, #3444736
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x21, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x21]
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e5878   
sub_e5878:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2408]
	blr	x8
	adrp	x8, #3399680
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Le59f4
	cbz	x20, Le58e4
	adrp	x1, #3207168  // str "contentView"
	add	x1, x1, #768
	mov	x0, x20
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	Le58e8
Le58e4:
	mov	x19, #0
Le58e8:
	adrp	x8, #3420160
	ldr	x0, [x8, #2744]
	adrp	x8, #3395584
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #3444736
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x22, x0
	str	xzr, [x0]
	mov	x0, x20
	mov	x1, x21
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x22]
	sub	x0, x29, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1552384
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #42544
	nop
	adrp	x9, #3047424
	add	x9, x9, #1152
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #40
	sub	x1, x29, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x20, [sp, #40]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #3043328
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
Le59f4:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function e5a08   
sub_e5a08:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2416]
	blr	x8
	cbz	x19, Le5a44
	adrp	x1, #3207168  // str "border"
	add	x1, x1, #800
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Le5a44:
	mov	x0, x19
	bl	sub_e03f8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e5a6c   
sub_e5a6c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2424]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_f002c

// @function e5a98   
sub_e5a98:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2432]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_f002c

// @function e5ac4   
sub_e5ac4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2440]
	blr	x8
	mov	x0, x19
	bl	sub_f01b0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e5b04   
sub_e5b04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2448]
	blr	x8
	adrp	x8, #3399680
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le5b4c
	mov	x0, x19
	bl	sub_f01b0
Le5b4c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e5b68   
sub_e5b68:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2456]
	blr	x8
	adrp	x0, #3444736
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	x1, #0
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function e5bbc   
sub_e5bbc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3461120
	ldr	x8, [x8, #2464]
	blr	x8
	mov	x0, x19
	bl	sub_f04cc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e5bfc   
sub_e5bfc:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3461120
	ldr	x8, [x8, #2472]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3399680
	ldr	x20, [x8, #1408]  // sel superview
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le5e18
	mov	w21, #0
	adrp	x8, #3395584
	ldr	x22, [x8, #2928]  // sel class
	adrp	x8, #3399680
	ldr	x23, [x8, #616]  // sel containsString:
	nop
	ldr	x24, [x8, #1304]
	adrp	x8, #3395584
	ldr	x28, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	adrp	x26, #3207168  // str "Avatar"
	add	x26, x26, #896
	adrp	x25, #3207168  // str "StoryPublishProgress"
	add	x25, x25, #928
	stp	x24, x20, [sp]
Le5c9c:
	str	x0, [sp, #40]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le5e2c
	ldr	x0, [sp, #32]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le5e2c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x0, [sp, #40]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w21, [sp, #20]
	cbz	x0, Le5dbc
	ldr	x8, [sp, #64]
	ldr	x25, [x8]
	str	x28, [sp, #24]
Le5d28:
	mov	x21, #0
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Le5d34:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Le5d4c
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Le5d4c:
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x21, lsl #3]
	cmp	x0, x19
	b.eq	Le5d90
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w20, #0, Le5e24
Le5d90:
	add	x21, x21, #1
	cmp	x28, x21
	b.ne	Le5d34
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x27
	ldr	x28, [sp, #24]
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le5d28
Le5dbc:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	ldr	w21, [sp, #20]
	ldr	x24, [sp]
	adrp	x25, #3207168  // str "StoryPublishProgress"
	add	x25, x25, #928
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	cmp	w21, #4
	b.hi	Le5e10
	add	w21, w21, #1
	mov	x0, x27
	cbnz	x27, Le5c9c
Le5e10:
	mov	x0, x27
	bl	imp_objc_release
Le5e18:
	mov	x0, x19
	bl	imp_objc_release
	b	Le5e4c
Le5e24:
	mov	x0, x27
	bl	imp_objc_release
Le5e2c:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_f04cc
Le5e4c:
	ldur	x8, [x29, #-96]
	adrp	x9, #3043328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le5e84
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
Le5e84:
	bl	imp___stack_chk_fail
	b	Le5e94
	b	Le5e94
	b	Le5e94
Le5e94:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le5e4c

// @function e5ea0   
sub_e5ea0:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3461120
	ldrb	w8, [x8, #2136]
	adrp	x9, #3461120
	ldr	x9, [x9, #2144]
	cmp	w8, #0
	ccmp	x9, #0, #4, ne
	b.eq	Le5f98
	adrp	x8, #3399680
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3207168  // str "cld.uploadRing"
	add	x2, x2, #864
	bl	imp_objc_msgSend
	tbz	w0, #0, Le5f90
	mov	x0, x21
	bl	sub_f089c
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3461120
	ldr	x3, [x8, #2480]
	cbz	w23, Le5fa0
	mov	x0, x21
	str	x3, [sp, #8]
	bl	imp_CGPathGetBoundingBox
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	ldr	x3, [sp, #8]
	blr	x3
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
Le5f90:
	mov	x0, x22
	bl	imp_objc_release
Le5f98:
	adrp	x8, #3461120
	ldr	x3, [x8, #2480]
Le5fa0:
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function e5fc4   
sub_e5fc4:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x0, Le6004
	mov	x23, x22
	b	Le61bc
Le6004:
	adrp	x8, #3403776
	ldr	x1, [x8, #2496]  // sel delegate
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3416064
	ldr	x0, [x8, #2744]
	adrp	x8, #3391488
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, Le61a4
	adrp	x8, #3436544
	ldr	x1, [x8, #2280]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Le61a8
	mov	x23, #0
	adrp	x8, #3457024
	ldrb	w8, [x8, #2136]
	cbz	w8, Le61ac
	adrp	x8, #3457024
	ldr	x8, [x8, #2144]
	cbz	x8, Le61ac
	adrp	x8, #3391488
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	fmov	d0, #4.00000000
	fcmp	d2, d0
	b.lt	Le6188
	mov	v11.16b, v3.16b
	fcmp	d3, d0
	b.lt	Le6188
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	adrp	x8, #3395584
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v10.16b
	mov	v7.16b, v11.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, Le6188
	adrp	x25, #3416064
	ldr	x0, [x25, #2856]
	adrp	x8, #3395584
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2856]
	adrp	x8, #3395584
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3391488
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x24
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	sub_e7ef8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2856]
	adrp	x8, #3395584
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
Le6188:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x23, x24
	b	Le61ac
Le61a4:
	mov	x24, #0
Le61a8:
	mov	x23, #0
Le61ac:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Le61bc:
	adrp	x8, #3436544
	ldr	x1, [x8, #2464]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	ccmp	x23, x0, #4, ne
	b.eq	Le629c
	adrp	x8, #3403776
	ldr	x22, [x8, #2496]  // sel delegate
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3416064
	ldr	x0, [x8, #2744]
	adrp	x8, #3391488
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, Le6278
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x22, Le6284
	adrp	x8, #3436544
	ldr	x24, [x8, #2472]
	cbz	x23, Le62e0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	Le627c
Le6278:
	mov	x22, x24
Le627c:
	mov	x0, x22
	bl	imp_objc_release
Le6284:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x22
Le629c:
	adrp	x8, #3457024
	ldr	x8, [x8, #2488]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x23
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release
Le62e0:
	adrp	x8, #3416064
	ldr	x0, [x8, #3320]
	adrp	x8, #3395584
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
	b	Le627c

// @function e6320   
sub_e6320:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2496]
	blr	x8
	tbnz	w20, #0, Le634c
	mov	x0, x19
	bl	sub_e03f8
Le634c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e6368   
sub_e6368:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2504]
	blr	x8
	adrp	x8, #3395584
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le63b0
	mov	x0, x19
	bl	sub_e03f8
Le63b0:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e63cc   
sub_e63cc:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2512]
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	x2, x19
	blr	x8
	adrp	x8, #3416064
	ldr	x0, [x8, #2744]
	adrp	x8, #3391488
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Le6488
	adrp	x8, #3436544
	ldr	x20, [x8, #2480]
	adrp	x8, #3416064
	ldr	x0, [x8, #2576]
	adrp	x8, #3391488
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
Le6488:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function e64a0   
sub_e64a0:
	sub	sp, sp, #304
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3457024
	ldr	x8, [x8, #2520]
	blr	x8
	mov	x0, x19
	bl	sub_e03f8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3203072  // str "commonColorBorder"
	add	x8, x8, #960
	adrp	x9, #3203072  // str "backgroundColorBorder"
	add	x9, x9, #992
	stp	x8, x9, [sp, #72]
	adrp	x8, #3416064
	ldr	x0, [x8, #2592]
	adrp	x8, #3391488
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3391488
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #88
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le65d8
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
Le6554:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
Le6560:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Le6578
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Le6578:
	cbz	x19, Le659c
	ldr	x8, [sp, #8]
	ldr	x1, [x8, x24, lsl #3]
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	Le65a0
Le659c:
	mov	x22, #0
Le65a0:
	mov	x0, x22
	bl	sub_f08d4
	mov	x0, x22
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	Le6560
	mov	x2, sp
	add	x3, sp, #88
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le6554
Le65d8:
	mov	x0, x20
	bl	imp_objc_release
Le65e0:
	ldur	x8, [x29, #-72]
	adrp	x9, #3039232
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le6614
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	add	sp, sp, #304
	ret
Le6614:
	bl	imp___stack_chk_fail
	b	Le6624
	b	Le6624
	b	Le6624
Le6624:
	cmp	w1, #1
	b.ne	Le6638
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le65e0
Le6638:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e6640   
sub_e6640:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2528]
	blr	x8
	mov	x0, x19
	bl	sub_e03f8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e6680   
sub_e6680:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2536]
	blr	x8
	mov	x0, x19
	bl	sub_f0994
	cbz	w0, Le66b0
	mov	x0, x19
	bl	sub_f08d4
Le66b0:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e66cc   
sub_e66cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2544]
	blr	x8
	adrp	x8, #3436544
	ldr	x1, [x8, #2448]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le6718
	bl	imp_objc_release
Le670c:
	mov	x0, x19
	bl	sub_f08d4
	b	Le6728
Le6718:
	tbnz	w20, #0, Le6728
	mov	x0, x19
	bl	sub_f0994
	tbnz	w0, #0, Le670c
Le6728:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e6744   
sub_e6744:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2552]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #3436544
	ldr	x1, [x8, #2304]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	sub_f0994
	cbz	w0, Le67ac
	mov	x0, x20
	bl	sub_f08d4
Le67ac:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le67ac

// @function e67cc   
sub_e67cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2560]
	blr	x8
	mov	x0, x19
	bl	sub_f08d4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e680c   
sub_e680c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2568]
	blr	x8
	mov	x0, x19
	bl	sub_f08d4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e684c   
sub_e684c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2576]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #3436544
	ldr	x1, [x8, #2304]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	sub_f08d4
Le68a8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le68a8

// @function e68c8   
sub_e68c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2584]
	blr	x8
	adrp	x8, #3436544
	ldr	x1, [x8, #2448]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Le6910
	mov	x0, x19
	bl	sub_f08d4
Le6910:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e692c   
sub_e692c:
	sub	sp, sp, #320
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #3457024
	ldr	x8, [x8, #2592]
	blr	x8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3395584
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le6a8c
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	fmov	d8, #12.00000000
	adrp	x21, #3440640
	add	x21, x21, #392
	ldr	x27, [x21]
Le69d0:
	mov	x28, #0
	adrp	x8, #3391488
	ldr	x22, [x8, #3008]  // sel bounds
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
Le69e4:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Le69fc
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Le69fc:
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x28, lsl #3]
	mov	x0, x23
	mov	w1, #2
	bl	sub_eb69c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, Le6a5c
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.lt	Le6a5c
	mov	x0, x21
	blr	x27
	str	xzr, [x0]
	mov	x0, x23
	mov	x1, x24
	mov	w2, #0
	bl	sub_e9d90
	mov	x0, x21
	blr	x27
	str	xzr, [x0]
Le6a5c:
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	Le69e4
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le69d0
Le6a8c:
	mov	x0, x19
	bl	imp_objc_release
Le6a94:
	ldur	x8, [x29, #-112]
	adrp	x9, #3039232
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le6ad0
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	add	sp, sp, #320
	ret
Le6ad0:
	bl	imp___stack_chk_fail
	b	Le6ae0
	b	Le6ae0
	b	Le6ae0
Le6ae0:
	cmp	w1, #1
	b.ne	Le6af4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le6a94
Le6af4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e6afc   
sub_e6afc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2600]
	blr	x8
	adrp	x8, #3391488
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_f0a94
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e6b58   
sub_e6b58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2608]
	blr	x8
	adrp	x8, #3391488
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_f0a94
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function e6bb4   
sub_e6bb4:
	sub	sp, sp, #160
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2616]
	blr	x8
	adrp	x8, #3416064
	ldr	x19, [x8, #2784]
	adrp	x8, #3395584
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x20
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	w28, #0
	adrp	x8, #3391488
	ldr	x21, [x8, #3520]  // sel count
	nop
	ldr	x22, [x8, #3560]
	adrp	x8, #3395584
	ldr	x23, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #3391488
	ldr	x24, [x8, #3008]  // sel bounds
	nop
	ldr	x25, [x8, #2928]
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #3395584
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp]
	adrp	x8, #3395584
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #16]
	fmov	d10, #14.00000000
	fmov	d11, #2.00000000
	adrp	x8, #3440640
	add	x8, x8, #392
	ldr	x8, [x8]
	str	x8, [sp, #8]
Le6ca0:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w28, #39
	b.hi	Le6dcc
	cbz	x0, Le6dcc
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #3416064
	ldr	x0, [x8, #2648]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	fcmp	d8, d10
	b.lt	Le6d8c
	eor	w8, w0, #0x1
	tbnz	w8, #0, Le6d8c
	fabd	d0, d8, d9
	fcmp	d0, d11
	b.pl	Le6d8c
	mov	x0, x27
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	csel	x8, x27, x0, eq
	adrp	x0, #3440640
	add	x0, x0, #392
	ldr	x9, [sp, #8]
	blr	x9
	str	xzr, [x0]
	mov	x0, x8
	mov	x1, x27
	mov	w2, #0
	bl	sub_e9d90
	adrp	x0, #3440640
	add	x0, x0, #392
	ldr	x8, [sp, #8]
	blr	x8
	str	xzr, [x0]
	b	Le6db4
Le6d8c:
	mov	x0, x27
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
Le6db4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	w28, w28, #1
	b	Le6ca0
Le6dcc:
	mov	x0, x20
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	add	sp, sp, #160
	b	imp_objc_release
	b	Le6e04
	b	Le6e04
	b	Le6e04
Le6e04:
	cmp	w1, #1
	b.ne	Le6e38
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	add	sp, sp, #160
	b	imp_objc_end_catch
Le6e38:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e6e40   
sub_e6e40:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #2624]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Le6ea8
	adrp	x1, #3198976  // str "avatarImageView"
	add	x1, x1, #2400
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Le6eac
Le6ea8:
	mov	x20, #0
Le6eac:
	adrp	x26, #3416064
	ldr	x0, [x26, #2744]
	adrp	x8, #3391488
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3391488
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Le7558
	adrp	x8, #3436544
	ldr	x21, [x8, #2328]
	adrp	x8, #3416064
	ldr	x0, [x8, #2576]
	adrp	x8, #3391488
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, Le6f94
	adrp	x1, #3145728  // str "user"
	add	x1, x1, #1920
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Le6fa4
	adrp	x8, #3416064
	ldr	x0, [x8, #2928]
	adrp	x8, #3391488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3407872
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	b	Le6fa8
Le6f94:
	mov	x21, #0
	mov	x22, #0
	mov	x23, #0
	b	Le6fc4
Le6fa4:
	mov	x22, #0
Le6fa8:
	adrp	x1, #3203072  // str "avatarContainerView"
	add	x1, x1, #512
	mov	x0, x19
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Le6fc4:
	ldr	x0, [x26, #2744]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3395584
	tbz	w0, #0, Le6ff4
	mov	w27, #0
	mov	x24, x23
	b	Le7010
Le6ff4:
	ldr	x1, [x8, #1408]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w27, #1
Le7010:
	adrp	x26, #3436544
	add	x26, x26, #392
	ldr	x28, [x26]
	mov	x0, x26
	blr	x28
	str	x22, [x0]
	mov	x0, x24
	mov	x1, x20
	mov	w2, #0
	bl	sub_e9d90
	mov	x0, x26
	blr	x28
	str	xzr, [x0]
	cbz	w27, Le7050
	mov	x0, x24
	bl	imp_objc_release
Le7050:
	adrp	x28, #3432448
	ldr	x1, [x28, #2520]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x27, #3387392
	cbnz	x0, Le734c
	adrp	x8, #3411968
	ldr	x0, [x8, #2848]
	adrp	x8, #3391488
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3198976  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0444\u043e\u0442\u043e"
	add	x0, x0, #1056
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x24
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3411968
	ldr	x0, [x8, #2664]
	adrp	x8, #3387392
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #3198976  // str "arrow.down.to.line"
	add	x2, x2, #1088
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x24
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3411968
	ldr	x0, [x8, #3112]
	adrp	x8, #3035136
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3391488
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x27, #3411968
	ldr	x0, [x27, #2696]
	adrp	x8, #3391488
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #3391488
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1544192
	ldr	d1, [x8, #3152]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3387392
	ldr	x26, [x8, #2984]  // sel layer
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #20.00000000
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #3035136
	ldr	x8, [x8, #840]
	ldr	x27, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3391488
	ldr	x1, [x8, #1704]  // sel setContentEdgeInsets:
	fmov	d1, #18.00000000
	fmov	d0, xzr
	fmov	d2, xzr
	mov	x0, x24
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	adrp	x8, #3403776
	ldr	x1, [x8, #576]  // sel setTitleEdgeInsets:
	fmov	d1, #6.00000000
	fmov	d3, #-6.00000000
	fmov	d0, xzr
	fmov	d2, xzr
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3403776
	ldr	x26, [x8, #192]  // sel save:
	mov	x0, x24
	mov	x1, x26
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3411968
	ldr	x0, [x8, #4088]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x24
	mov	x3, x26
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x1, [x28, #2520]
	mov	x0, x19
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3387392
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x27, #3387392
Le734c:
	adrp	x8, #3387392
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	ldr	x25, [x27, #3176]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3391488
	ldr	x1, [x8, #3336]  // sel sizeToFit
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v13.16b, v2.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	fmov	d1, #12.00000000
	fadd	d1, d12, d1
	mov	x8, #4639833516098453504
	fmov	d2, x8
	fmaxnm	d2, d1, d2
	fsub	d1, d13, d2
	fmov	d3, #0.50000000
	fmul	d4, d1, d3
	fmov	d1, #28.00000000
	fadd	d1, d0, d1
	adrp	x8, #3387392
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4630826316843712512
	fmov	d3, x8
	mov	x0, x24
	mov	v0.16b, v4.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x26, x0
	cbz	x0, Le7520
	adrp	x8, #3391488
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x25
	b.eq	Le74bc
	bl	imp_objc_release
	b	Le7520
Le74bc:
	adrp	x8, #3391488
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cmp	x28, x24
	b.eq	Le7520
	adrp	x8, #3391488
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
Le7520:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
Le7558:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	b	imp_objc_release
	b	Le75a8
	b	Le75a8
	b	Le75a8
	b	Le75a8
	b	Le75a8
	b	Le75a8
	b	Le75a8
Le75a8:
	cmp	w1, #1
	b.ne	Le75dc
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	b	imp_objc_end_catch
Le75dc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e75e4   
sub_e75e4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #2632]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x19
	bl	sub_f0d84
Le7628:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le7628

// @function e7648   
sub_e7648:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #2640]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x1, #3198976  // str "ringOnlyAvatarBorderPlaceholder"
	add	x1, x1, #1120
	mov	x0, x21
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_f0d84
	mov	x0, x20
	bl	imp_objc_release
Le76ac:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le76ac

// @function e76cc   
sub_e76cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #2648]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x1, #3198976  // str "avatarTargetView"
	add	x1, x1, #1152
	mov	x0, x21
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_f0e50
	mov	x0, x20
	bl	imp_objc_release
Le7730:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le7730

// @function e7750   
sub_e7750:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #2656]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x1, #3198976  // str "avatarTargetView"
	add	x1, x1, #1152
	mov	x0, x21
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_f0e50
	mov	x0, x20
	bl	imp_objc_release
Le77b4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le77b4

// @function e77d4   
sub_e77d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #2664]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_f0d84
Le7820:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	Le7850
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le7820
Le7850:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e7858   
sub_e7858:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #2672]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x19
	bl	sub_f0d84
Le789c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Le789c

// @function e78bc   
sub_e78bc:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x8, x1
	mov	x22, x0
	adrp	x9, #3035136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #24]
	adrp	x9, #3391488
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x23, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x19, x0
	ldr	x0, [x22, #32]
	bl	imp_objc_retainAutorelease
	adrp	x8, #3387392
	ldr	x20, [x8, #3136]  // sel CGColor
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [x22, #40]
	bl	imp_objc_retainAutorelease
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #3411968
	ldr	x0, [x8, #2592]
	adrp	x8, #3387392
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x19
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x20, x0
	adrp	x8, #3411968
	ldr	x0, [x8, #3200]
	adrp	x8, #3391488
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x8, #4632515166703976448
	fmov	d2, x8
	fmov	d8, #4.00000000
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_CGContextSaveGState
	adrp	x8, #3395584
	ldr	x1, [x8, #1616]  // sel addClip
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x8, #4633078116657397760
	fmov	d2, x8
	mov	x0, x23
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	v3.16b, v2.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGContextRestoreGState
	adrp	x24, #3411968
	ldr	x0, [x24, #2696]
	adrp	x8, #3391488
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1544192
	ldr	d1, [x8, #1672]
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3391488
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #3.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3391488
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x22, #48]
	fmov	d9, #30.00000000
	mov	v0.16b, v9.16b
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x24, #2696]
	adrp	x8, #3391488
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3403776
	ldr	x1, [x8, #304]  // sel imageWithTintColor:renderingMode:
	mov	x0, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, Le7b14
	adrp	x8, #3391488
	ldr	x1, [x8, #696]  // sel size
	mov	x0, x22
	bl	imp_objc_msgSend
	fmax	d2, d0, d8
	fdiv	d2, d9, d2
	fmax	d3, d1, d8
	fdiv	d3, d9, d3
	fcmp	d2, d3
	fcsel	d3, d2, d3, mi
	fmul	d2, d0, d3
	fmul	d3, d1, d3
	fmov	d1, #0.50000000
	fmul	d0, d2, d1
	fsub	d0, d9, d0
	fmul	d1, d3, d1
	fsub	d1, d9, d1
	adrp	x8, #3391488
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x0, x22
	bl	imp_objc_msgSend
Le7b14:
	mov	x0, x20
	bl	imp_CGGradientRelease
	mov	x0, x19
	bl	imp_CGColorSpaceRelease
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3035136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le7b68
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #112
	ret
Le7b68:
	bl	imp___stack_chk_fail

// @function e7b6c   
sub_e7b6c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3395584
	ldr	x1, [x8, #1760]  // sel picture
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Le7bdc
	adrp	x22, #3432448
	ldr	x1, [x22, #2312]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x21, x19
	b.ne	Le7bdc
	ldr	x1, [x22, #2312]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Le7bdc:
	adrp	x8, #3391488
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3452928
	ldr	x0, [x8, #2064]
	adrp	x8, #3391488
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e7c20   
sub_e7c20:
	sub	sp, sp, #112
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	cmp	x0, #200
	b.ne	Le7cb4
	fmov	d0, #0.50000000
	fmul	d0, d9, d0
	adrp	x8, #1548288
	ldr	d1, [x8, #96]
	fdiv	d13, d0, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidX
	adrp	x8, #1544192
	ldr	d1, [x8, #3336]
	fmul	d14, d13, d1
	fsub	d12, d0, d14
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	fsub	d1, d0, d14
	adrp	x8, #1544192
	ldr	d0, [x8, #1680]
	b	Le7d14
Le7cb4:
	cmp	x0, #101
	b.lt	Le7d40
	fmov	d0, #0.50000000
	fmul	d0, d9, d0
	adrp	x8, #1839104
	ldr	d1, [x8, #2680]
	fdiv	d13, d0, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidX
	mov	x8, #4638144666238189568
	fmov	d1, x8
	fmul	d14, d13, d1
	fsub	d12, d0, d14
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	fsub	d1, d0, d14
	mov	x8, #4642648265865560064
	fmov	d0, x8
Le7d14:
	fmul	d2, d13, d0
	mov	v3.16b, v2.16b
Le7d1c:
	mov	v0.16b, v12.16b
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #112
	ret
Le7d40:
	sub	x8, x0, #1
	cmp	x8, #4
	b.lo	Le7d60
	adrp	x8, #3035136
	ldr	x8, [x8, #168]
	ldp	d12, d1, [x8]
	ldp	d2, d3, [x8, #16]
	b	Le7d1c
Le7d60:
	fmov	d0, #0.50000000
	fmul	d0, d9, d0
	mov	w9, #56
	adrp	x10, #3108864
	add	x10, x10, #1416
	madd	x19, x8, x9, x10
	ldr	d1, [x19, #48]
	fdiv	d12, d0, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidX
	ldr	d1, [x19, #32]
	fmul	d1, d12, d1
	fsub	d0, d0, d1
	str	d0, [sp, #8]
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [x19, #40]
	fmul	d1, d12, d1
	fsub	d14, d0, d1
	ldp	d0, d1, [x19, #16]
	fmul	d15, d12, d0
	fmul	d13, d12, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMinY
	ldr	d1, [sp, #8]
	fsub	d1, d1, d12
	adrp	x8, #1544192
	ldr	d3, [x8, #1624]
	fmul	d1, d1, d3
	fadd	d12, d12, d1
	fsub	d1, d14, d0
	fmul	d1, d1, d3
	fadd	d1, d0, d1
	fmul	d2, d15, d3
	fmul	d3, d13, d3
	b	Le7d1c

// @function e7e2c   
sub_e7e2c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #1496]  // sel clipsToBounds
	bl	imp_objc_msgSend
	tbz	w0, #0, Le7e5c
	mov	w21, #1
	b	Le7edc
Le7e5c:
	adrp	x8, #3387392
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #2480]  // sel masksToBounds
	bl	imp_objc_msgSend
	tbz	w0, #0, Le7e94
	mov	w21, #1
	b	Le7ed4
Le7e94:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w21, ne
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Le7ed4:
	mov	x0, x20
	bl	imp_objc_release
Le7edc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function e7ef8   
sub_e7ef8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3452928
	ldrb	w8, [x8, #2139]
	cbz	w8, Le7f3c
	adrp	x8, #3452928
	ldrb	w8, [x8, #2136]
	adrp	x9, #3452928
	ldr	x2, [x9, #2144]
	cmp	x2, #0
	ccmp	w8, #0, #4, ne
	adrp	x8, #3395584
	add	x8, x8, #696
	adrp	x9, #3395584
	add	x9, x9, #1768
	csel	x8, x9, x8, ne
	b	Le7f4c
Le7f3c:
	adrp	x8, #3452928
	ldr	x2, [x8, #2144]
	adrp	x8, #3395584
	add	x8, x8, #696
Le7f4c:
	adrp	x9, #3411968
	ldr	x0, [x9, #3488]
	ldr	x1, [x8]
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function e7f68   
sub_e7f68:
	sub	sp, sp, #496
	stp	d15, d14, [sp, #336]
	stp	d13, d12, [sp, #352]
	stp	d11, d10, [sp, #368]
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x0, x1
	add	x22, sp, #224
	adrp	x8, #3035136
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #2224]  // sel CGContext
	bl	imp_objc_msgSend
	mov	x20, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	adrp	x8, #1921024
	add	x8, x8, #1160
	ldp	q0, q1, [x8]
	ldp	q2, q3, [x8, #32]
	stp	q1, q2, [x22, #32]
	str	q3, [x22, #64]
	adrp	x8, #1544192
	nop
	ldr	q1, [x8, #2224]
	stp	q1, q0, [x22]
	add	x1, sp, #240
	add	x2, sp, #224
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x22, x0
	adrp	x8, #1835008
	ldr	d2, [x8, #2688]
	adrp	x8, #1540096
	ldr	d0, [x8, #3336]
	adrp	x8, #1835008
	ldr	d5, [x8, #2696]
	mov	x0, x20
	mov	x1, x22
	mov	v1.16b, v0.16b
	mov	v3.16b, v0.16b
	str	d0, [sp, #80]
	mov	v4.16b, v0.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	mov	x0, x22
	bl	imp_CGGradientRelease
	add	x8, sp, #128
	stp	xzr, x8, [sp, #128]
	adrp	x9, #1540096
	ldr	d0, [x9, #2280]
	str	d0, [sp, #144]
	mov	w9, #4660
	movk	w9, #24301, lsl #16
	adrp	x10, #3031040
	ldr	x10, [x10, #768]
	str	w9, [sp, #152]
	str	x10, [sp, #88]
	adrp	x9, #1540096
	ldr	d0, [x9, #1600]
	adr	x9, #1380
	nop
	str	d0, [sp, #96]
	adrp	x10, #3104768
	add	x10, x10, #1704
	stp	x9, x10, [sp, #104]
	str	x8, [sp, #120]
	mov	x0, x20
	bl	imp_CGContextSaveGState
	adrp	x26, #3407872
	ldr	x0, [x26, #2696]
	adrp	x8, #3387392
	ldr	x22, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1540096
	ldr	d1, [x8, #1608]
	nop
	ldr	d2, [x8, #1656]
	nop
	ldr	d3, [x8, #1672]
	fmov	d0, #1.00000000
	mov	x1, x22
	str	d3, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3383296
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	adrp	x8, #3031040
	ldr	x8, [x8, #176]
	ldp	d0, d1, [x8]
	fmov	d2, #6.00000000
	mov	x0, x20
	stp	d1, d0, [sp]
	bl	imp_CGContextSetShadowWithColor
	mov	x0, x24
	bl	imp_objc_release
	mov	w25, #0
	mov	x27, #4629981891913580544
	adrp	x8, #1540096
	ldr	d0, [x8, #2032]
	str	d0, [sp, #64]
	nop
	ldr	d0, [x8, #1712]
	str	d0, [sp, #56]
	nop
	ldr	d0, [x8, #3448]
	str	d0, [sp, #32]
	adrp	x8, #1835008
	ldr	d0, [x8, #2704]
	str	d0, [sp, #24]
	adrp	x8, #1544192
	ldr	d0, [x8, #96]
	str	d0, [sp, #72]
	adrp	x8, #1835008
	ldr	d0, [x8, #2664]
	str	d0, [sp, #48]
	nop
	ldr	d0, [x8, #2672]
	str	d0, [sp, #40]
	adrp	x8, #1544192
	ldr	d10, [x8, #560]
	adrp	x28, #1916928
	add	x28, x28, #1224
Le8190:
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	mov	v9.16b, v0.16b
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	mov	v11.16b, v0.16b
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	scvtf	d1, w25
	fmov	d2, x27
	fdiv	d1, d1, d2
	fadd	d1, d1, d1
	ldr	d2, [sp, #64]
	fmul	d1, d1, d2
	ldr	d2, [sp, #56]
	fmul	d2, d9, d2
	fadd	d15, d1, d2
	ldr	d1, [sp, #48]
	fmul	d0, d0, d1
	ldr	d1, [sp, #40]
	fadd	d8, d0, d1
	fadd	d0, d15, d8
	bl	imp___sincos_stret
	mov	v12.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v0.16b, v15.16b
	bl	imp___sincos_stret
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	x0, x20
	bl	imp_CGContextBeginPath
	fsub	d0, d15, d8
	bl	imp___sincos_stret
	ldp	d4, d3, [sp, #72]
	fmul	d0, d0, d4
	fmul	d0, d0, d10
	fadd	d2, d0, d3
	fmul	d0, d1, d4
	fmul	d0, d0, d10
	fadd	d0, d0, d3
	mov	x0, x20
	mov	v1.16b, v2.16b
	bl	imp_CGContextMoveToPoint
	ldp	d1, d0, [sp, #24]
	fmul	d0, d11, d0
	fadd	d0, d0, d1
	ldp	d1, d2, [sp, #72]
	fmul	d0, d0, d1
	fmul	d1, d14, d0
	fadd	d15, d1, d2
	fmul	d0, d13, d0
	fadd	d11, d0, d2
	mov	x0, x20
	mov	v0.16b, v15.16b
	mov	v1.16b, v11.16b
	bl	imp_CGContextAddLineToPoint
	ldp	d1, d2, [sp, #72]
	fmul	d0, d9, d1
	fmul	d0, d0, d10
	fadd	d0, d0, d2
	fmul	d1, d12, d1
	fmul	d1, d1, d10
	fadd	d1, d1, d2
	mov	x0, x20
	bl	imp_CGContextAddLineToPoint
	mov	x0, x20
	bl	imp_CGContextClosePath
	mov	x0, x20
	bl	imp_CGContextSaveGState
	mov	x0, x20
	bl	imp_CGContextClip
	ldp	q0, q1, [x28]
	stp	q0, q1, [sp, #160]
	ldp	q0, q1, [x28, #32]
	stp	q0, q1, [sp, #192]
	add	x1, sp, #160
	add	x2, sp, #224
	mov	x0, x21
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x24, x0
	ldp	d1, d2, [sp, #72]
	fmul	d0, d14, d1
	fadd	d0, d0, d2
	fmul	d1, d13, d1
	fadd	d1, d1, d2
	mov	x0, x20
	mov	x1, x24
	mov	v2.16b, v15.16b
	mov	v3.16b, v11.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x24
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGContextRestoreGState
	add	w25, w25, #1
	cmp	w25, #34
	b.ne	Le8190
	mov	x0, x20
	bl	imp_CGContextRestoreGState
	mov	x0, x20
	bl	imp_CGContextSaveGState
	ldr	x0, [x26, #2696]
	adrp	x8, #3387392
	ldr	x24, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1540096
	ldr	d11, [x8, #1864]
	fmov	d0, #1.00000000
	mov	x1, x24
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	fmov	d2, #8.00000000
	mov	x0, x20
	ldp	d1, d0, [sp]
	bl	imp_CGContextSetShadowWithColor
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	fmov	d0, #1.00000000
	mov	x1, x24
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	imp_CGContextSetStrokeColorWithColor
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1540096
	ldr	d0, [x8, #3616]
	mov	x0, x20
	bl	imp_CGContextSetLineWidth
	mov	x0, x20
	ldp	d0, d2, [sp, #72]
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_CGContextStrokeEllipseInRect
	mov	x0, x20
	bl	imp_CGContextRestoreGState
	mov	w25, #16
	adrp	x8, #1540096
	ldr	d0, [x8, #1616]
	str	d0, [sp, #56]
	adrp	x8, #1544192
	ldr	d0, [x8, #640]
	str	d0, [sp, #48]
	nop
	ldr	d0, [x8, #392]
	str	d0, [sp, #40]
	adrp	x8, #1540096
	ldr	d11, [x8, #1984]
	nop
	ldr	d10, [x8, #1576]
	nop
	ldr	d12, [x8, #1624]
Le843c:
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	mov	v13.16b, v0.16b
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	mov	v14.16b, v0.16b
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	mov	v15.16b, v0.16b
	ldr	x24, [x26, #2696]
	ldr	x8, [sp, #104]
	add	x0, sp, #88
	blr	x8
	fmul	d0, d0, d10
	fadd	d3, d0, d12
	mov	x0, x24
	mov	x1, x22
	fmov	d0, #1.00000000
	ldr	d1, [sp, #16]
	mov	v2.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	imp_CGContextSetFillColorWithColor
	fadd	d0, d13, d13
	ldr	d1, [sp, #64]
	fmul	d9, d0, d1
	ldp	d1, d0, [sp, #48]
	fmul	d0, d14, d0
	fadd	d0, d0, d1
	ldr	d1, [sp, #72]
	fmul	d8, d0, d1
	ldr	d0, [sp, #40]
	fmul	d0, d15, d0
	fadd	d13, d0, d11
	mov	x0, x24
	bl	imp_objc_release
	mov	v0.16b, v9.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d8
	ldr	d3, [sp, #80]
	fadd	d1, d1, d3
	fsub	d2, d1, d13
	fmul	d0, d0, d8
	fadd	d0, d0, d3
	fsub	d1, d0, d13
	fadd	d3, d13, d13
	mov	x0, x20
	mov	v0.16b, v2.16b
	mov	v2.16b, v3.16b
	bl	imp_CGContextFillEllipseInRect
	subs	w25, w25, #1
	b.ne	Le843c
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	add	x0, sp, #88
	bl	imp_objc_release
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #3031040
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le85a0
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	ldp	d11, d10, [sp, #368]
	ldp	d13, d12, [sp, #352]
	ldp	d15, d14, [sp, #336]
	add	sp, sp, #496
	ret
Le85a0:
	bl	imp___stack_chk_fail
	b	Le85c8
	b	Le85c8
	b	Le85c8
	b	Le85c8
	b	Le85c8
	b	Le85c8
	b	Le85c8
	b	Le85c8
	b	Le85c8
Le85c8:
	mov	x19, x0
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function e85e4   
sub_e85e4:
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	mov	w10, #26125
	movk	w10, #25, lsl #16
	mov	w11, #62303
	movk	w11, #15470, lsl #16
	madd	w9, w9, w10, w11
	str	w9, [x8, #24]
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldr	w8, [x8, #24]
	lsr	w8, w8, #8
	ucvtf	d0, w8
	mov	x8, #4499096027743125504
	fmov	d1, x8
	fmul	d0, d0, d1
	ret

// @function e862c   
sub_e862c:
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #8
	b	imp__Block_object_assign

// @function e863c   
sub_e863c:
	ldr	x0, [x0, #32]
	mov	w1, #8
	b	imp__Block_object_dispose

// @function e8648   
sub_e8648:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #3448832
	ldr	x8, [x21, #2680]
	cbz	x8, Le8674
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
Le8674:
	adrp	x22, #3407872
	ldr	x19, [x22, #2584]
	bl	sub_e8730
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #368]  // sel dictionaryWithContentsOfFile:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2584]
	adrp	x8, #3383296
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, Le86f0
	adrp	x8, #3387392
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Le870c
Le86f0:
	adrp	x8, #3407872
	ldr	x0, [x8, #2912]
	adrp	x8, #3387392
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Le870c:
	ldr	x8, [x21, #2680]
	str	x0, [x21, #2680]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e8730   
sub_e8730:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3383296
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #3190784  // str "skytok-avatar-uids-3.plist"
	add	x2, x2, #2656
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function e87b4   
sub_e87b4:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #3448832
	strb	wzr, [x8, #2776]
	adrp	x26, #3448832
	ldr	x0, [x26, #2680]
	adrp	x8, #3383296
	ldr	x19, [x8, #3520]  // sel count
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #4001
	b.lo	Le8890
	ldr	x0, [x26, #2680]
	adrp	x8, #3387392
	ldr	x1, [x8, #3728]  // sel allKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	Le8888
	mov	x21, #0
	adrp	x8, #3383296
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3387392
	ldr	x23, [x8, #1048]  // sel removeObjectForKey:
Le8838:
	ldr	x24, [x26, #2680]
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x21, x21, #1
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x21, x0, lsr #1
	b.lo	Le8838
Le8888:
	mov	x0, x20
	bl	imp_objc_release
Le8890:
	ldr	x0, [x26, #2680]
	adrp	x8, #3383296
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	w0, #17
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3031040
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1540096
	ldr	d0, [x8, #1600]
	adr	x8, #104
	nop
	str	d0, [sp, #16]
	adrp	x9, #3031040
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x1, sp, #8
	mov	x0, x20
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function e8938   
sub_e8938:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	bl	sub_e8730
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #3848]  // sel writeToFile:atomically:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function e8980   
sub_e8980:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	adrp	x8, #3031040
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3448832
	strb	wzr, [x8, #2777]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #3407872
	ldr	x0, [x8, #2992]
	adrp	x8, #3387392
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3383296
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x19, [sp, #24]
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le8b80
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x21, [x8]
	adrp	x27, #3407872
Le8a3c:
	mov	x19, #0
	adrp	x8, #3383296
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x8, #3387392
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x23, [sp, #8]
Le8a5c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Le8a74
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Le8a74:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x19, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Le8b54
	mov	x23, x22
	mov	x22, x24
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x25
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le8b40
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
Le8aec:
	mov	x24, #0
Le8af0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	Le8b08
	mov	x0, x25
	bl	imp_objc_enumerationMutation
Le8b08:
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x24, lsl #3]
	bl	sub_debcc
	add	x24, x24, #1
	cmp	x24, x26
	b.lo	Le8af0
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x25
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Le8aec
Le8b40:
	mov	x0, x25
	bl	imp_objc_release
	mov	x24, x22
	mov	x22, x23
	ldr	x23, [sp, #16]
Le8b54:
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	Le8a5c
	add	x2, sp, #96
	sub	x3, x29, #224
	ldr	x0, [sp, #24]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Le8a3c
Le8b80:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3031040
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le8bc0
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Le8bc0:
	bl	imp___stack_chk_fail

// @function e8bc4   
sub_e8bc4:
	sub	sp, sp, #224
	stp	d11, d10, [sp, #96]
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3383296
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3387392
	ldr	x25, [x8, #1408]  // sel superview
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Le8fb8
	str	x22, [sp, #48]
	mov	x23, #0
	str	xzr, [sp, #88]
	mov	w22, #0
	adrp	x8, #3383296
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #1544192
	ldr	d0, [x8, #760]
	fmul	d9, d8, d0
	adrp	x8, #3383296
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #3387392
	ldr	x8, [x8, #4040]  // sel mask
	stp	x8, x9, [sp, #64]
	adrp	x8, #3383296
	ldr	x8, [x8, #2968]  // sel contentView
	str	x8, [sp, #40]
	fmov	d0, #3.00000000
	fmul	d10, d8, d0
	fmov	d0, #4.00000000
	fmul	d11, d8, d0
	mov	x19, x28
	str	x28, [sp, #56]
Le8c9c:
	adrp	x8, #3407872
	ldr	x0, [x8, #3424]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le8fc4
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d2, d9
	b.lt	Le8dac
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d3, d9
	b.lt	Le8dac
	mov	x0, x21
	bl	sub_e7e2c
	cbz	w0, Le8d40
	str	x23, [sp, #80]
	mov	x0, x21
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, Le8df8
Le8d28:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x28, [sp, #56]
	ldr	x23, [sp, #80]
Le8d40:
	cbnz	x23, Le8d68
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	str	x20, [sp, #88]
Le8d68:
	mov	x0, x21
	bl	sub_e7e2c
	cbz	w0, Le9044
	adrp	x8, #3407872
	ldr	x0, [x8, #2824]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le9044
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d2, d11
	b.gt	Le8fc4
Le8dac:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	w22, #5
	b.hi	Le8fc8
	add	w22, w22, #1
	mov	x19, x20
	cbnz	x21, Le8c9c
	b	Le8fc8
Le8df8:
	str	x23, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3407872
	ldr	x0, [x8, #3072]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le8e50
	adrp	x8, #3407872
	ldr	x0, [x8, #3064]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, Le8e94
Le8e50:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #32]
Le8e5c:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, d10
	ldr	x28, [sp, #56]
	ldr	x23, [sp, #80]
	b.pl	Le8d40
	mov	x0, x20
	mov	w1, #1
	bl	sub_e93fc
	b	Le8dac
Le8e94:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3407872
	ldr	x0, [x8, #3072]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, Le8efc
	mov	x0, x23
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x20
	b.eq	Le8fa4
	stp	x0, x20, [sp, #8]
	mov	w8, #1
	str	w8, [sp, #28]
	b	Le8f04
Le8efc:
	str	x20, [sp, #16]
	str	wzr, [sp, #28]
Le8f04:
	adrp	x8, #3407872
	ldr	x0, [x8, #3064]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x20, x23
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, Le8f7c
	mov	x0, x20
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	ldr	w8, [sp, #28]
	cbz	w8, Le8f58
	ldr	x0, [sp, #8]
	bl	imp_objc_release
Le8f58:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_release
	cmp	x23, x20
	ldr	x23, [sp, #32]
	b.ne	Le8d28
	b	Le8e5c
Le8f7c:
	ldr	x0, [sp, #8]
	ldr	w8, [sp, #28]
	cbz	w8, Le8f8c
	bl	imp_objc_release
Le8f8c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x23, [sp, #32]
	b	Le8d28
Le8fa4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	Le8e50
Le8fb8:
	mov	x23, #0
	mov	x20, x28
	b	Le8fd0
Le8fc4:
	mov	x20, x19
Le8fc8:
	ldr	x22, [sp, #48]
	ldr	x0, [sp, #88]
Le8fd0:
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	str	x0, [x22]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	mov	x23, x0
Le8fec:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	ldp	d11, d10, [sp, #96]
	add	sp, sp, #224
	ret
Le9044:
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x8, [sp, #48]
	str	x0, [x8]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	mov	x21, x0
	ldr	x24, [sp, #88]
	b	Le8fec

// @function e9070   
sub_e9070:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #3424256
	ldr	x1, [x21, #2320]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Le90e0
	adrp	x8, #3387392
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x21, #2320]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3444736
	ldr	x0, [x8, #2104]
	adrp	x8, #3383296
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
Le90e0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e90fc   
sub_e90fc:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	fmov	d8, #1.00000000
	mov	x25, x0
	cbz	x0, Le91cc
	cmp	x20, x19
	b.eq	Le91cc
	adrp	x8, #3383296
	ldr	x21, [x8, #1464]  // sel isHidden
	nop
	ldr	x22, [x8, #1472]
	nop
	ldr	x23, [x8, #1408]
	fmov	d8, #1.00000000
	mov	x24, x20
Le9170:
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le91c4
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d8, d8, d0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x25, Le91cc
	mov	x24, x25
	cmp	x25, x19
	b.ne	Le9170
	b	Le91cc
Le91c4:
	fmov	d8, xzr
	mov	x25, x24
Le91cc:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	ret

// @function e9204   
sub_e9204:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Le92f4
	mov	w25, #0
	adrp	x8, #3383296
	ldr	x21, [x8, #1408]  // sel superview
	fmov	d10, #1.50000000
	adrp	x26, #3424256
	mov	x22, x19
Le926c:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	fabd	d0, d2, d8
	fcmp	d0, d10
	b.gt	Le92fc
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	fabd	d0, d3, d9
	fcmp	d0, d10
	b.gt	Le92fc
	ldr	x1, [x26, #2280]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, Le9304
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	w25, #2
	b.hi	Le9318
	add	w25, w25, #1
	mov	x22, x24
	cbnz	x24, Le926c
	b	Le9318
Le92f4:
	mov	w23, #0
	b	Le9320
Le92fc:
	mov	w23, #0
	b	Le9314
Le9304:
	adrp	x8, #3444736
	ldr	x8, [x8, #2144]
	cmp	x8, #0
	cset	w23, ne
Le9314:
	mov	x24, x22
Le9318:
	mov	x0, x24
	bl	imp_objc_release
Le9320:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	ret

// @function e934c   
sub_e934c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #3424256
	ldr	x1, [x21, #2344]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Le93e0
	adrp	x8, #3387392
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x21, #2344]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3424256
	ldr	x1, [x8, #2320]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, Le93e0
	adrp	x8, #3444736
	ldr	x0, [x8, #2104]
	adrp	x8, #3383296
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
Le93e0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function e93fc   
sub_e93fc:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3424256
	ldr	x1, [x24, #2352]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w21, Le944c
	cbz	x20, Le9520
	adrp	x8, #3379200
	ldr	x21, [x8, #2984]  // sel layer
	b	Le959c
Le944c:
	cbz	x20, Le9694
	adrp	x8, #3383296
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3379200
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x24, #2352]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x23, #3424256
	ldr	x1, [x23, #2336]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Le9514
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x1, [x23, #2336]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Le9514:
	mov	x0, x22
Le9518:
	bl	imp_objc_release
	b	Le9694
Le9520:
	ldr	x22, [x24, #2352]
	adrp	x8, #3403776
	ldr	x23, [x8, #2576]
	adrp	x8, #3379200
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3391488
	ldr	x1, [x8, #2480]  // sel masksToBounds
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Le959c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3379200
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d0, #16.00000000
	fcmp	d2, d0
	b.lt	Le9694
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fabd	d0, d8, d3
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.hi	Le9694
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3387392
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #1536000
	ldr	d0, [x8, #1880]
	fmul	d0, d2, d0
	fcmp	d8, d0
	b.ge	Le9668
	mov	x0, x23
	b	Le9518
Le9668:
	adrp	x24, #3424256
	ldr	x1, [x24, #2336]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, Le96b8
Le9694:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
Le96b8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #1536]  // sel backgroundColor
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, Le9694
	mov	x0, x22
	bl	imp_CGColorGetAlpha
	adrp	x8, #1830912
	ldr	d1, [x8, #1840]
	fcmp	d0, d1
	b.le	Le9694
	ldr	x1, [x24, #2336]
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	b	Le9518

// @function e9748   
sub_e9748:
	stp	d13, d12, [sp, #-112]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x0
	ldr	d8, [x21, #24]!
	ldr	w8, [x1]
	cmp	w8, #4
	b.hi	Le9930
	mov	x20, x1
	mov	x19, x0
	ldr	d9, [x21, #8]
	adrp	x9, #1830912
	add	x9, x9, #2768
	adr	x10, #16
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
	ldr	x8, [x19, #8]
	cbnz	x8, Le9930
	ldr	x8, [x20, #8]
	ldr	q0, [x8]
	str	q0, [x21]
	ldr	q0, [x8]
	stur	q0, [x19, #40]
	b	Le97cc
	ldr	x8, [x20, #8]
	ldr	q0, [x8]
	str	q0, [x21]
Le97cc:
	ldp	d0, d1, [x19, #24]
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #112
	b	sub_e9bfc
	fmov	d10, #1.00000000
	mov	w22, #12
	fmov	d11, #12.00000000
	mov	v12.16b, v10.16b
Le9804:
	fdiv	d0, d12, d11
	fsub	d1, d10, d0
	fmul	d2, d1, d1
	fmul	d3, d8, d2
	fadd	d1, d1, d1
	fmul	d1, d0, d1
	ldr	x8, [x20, #8]
	ldp	d4, d5, [x8]
	fmul	d4, d1, d4
	fadd	d3, d3, d4
	fmul	d4, d0, d0
	ldp	d0, d6, [x8, #16]
	fmul	d0, d4, d0
	fadd	d0, d3, d0
	fmul	d1, d1, d5
	fmul	d2, d9, d2
	fadd	d1, d2, d1
	fmul	d2, d4, d6
	fadd	d1, d1, d2
	mov	x0, x19
	bl	sub_e9bfc
	fadd	d12, d12, d10
	subs	w22, w22, #1
	b.ne	Le9804
	ldr	x8, [x20, #8]
	ldr	q0, [x8, #16]
	b	Le992c
	fmov	d10, #1.00000000
	mov	w22, #16
	mov	x23, #4589168020290535424
	fmov	d11, #3.00000000
	mov	v12.16b, v10.16b
Le9884:
	fmov	d0, x23
	fmul	d0, d12, d0
	fsub	d1, d10, d0
	fmul	d2, d1, d1
	fmul	d2, d1, d2
	fmul	d3, d8, d2
	fmul	d4, d1, d11
	fmul	d1, d1, d4
	fmul	d1, d0, d1
	ldr	x8, [x20, #8]
	ldp	d5, d6, [x8]
	fmul	d5, d1, d5
	fadd	d3, d3, d5
	fmul	d4, d0, d4
	fmul	d4, d0, d4
	ldp	d5, d7, [x8, #16]
	fmul	d5, d4, d5
	fadd	d3, d3, d5
	fmul	d5, d0, d0
	fmul	d5, d0, d5
	ldp	d0, d16, [x8, #32]
	fmul	d0, d5, d0
	fadd	d0, d3, d0
	fmul	d1, d1, d6
	fmul	d2, d9, d2
	fadd	d1, d2, d1
	fmul	d2, d4, d7
	fadd	d1, d1, d2
	fmul	d2, d5, d16
	fadd	d1, d1, d2
	mov	x0, x19
	bl	sub_e9bfc
	fadd	d12, d12, d10
	subs	w22, w22, #1
	b.ne	Le9884
	ldr	x8, [x20, #8]
	ldr	q0, [x8, #32]
	b	Le992c
	ldp	d0, d1, [x19, #40]
	mov	x0, x19
	bl	sub_e9bfc
	ldur	q0, [x19, #40]
Le992c:
	str	q0, [x21]
Le9930:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #112
	ret

// @function e9950   
sub_e9950:
	sub	sp, sp, #160
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x8, x1
	mov	x20, x0
	adrp	x9, #3383296
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	d10, [x20, #32]
	fcmp	d10, #0.0
	b.le	Le9b5c
	adrp	x8, #3395584
	ldr	x21, [x8, #408]  // sel imageWithCGImage:scale:orientation:
	adrp	x8, #3383296
	ldr	x22, [x8, #736]  // sel drawInRect:
	mov	w25, #1
	adrp	x26, #3403776
	adrp	x8, #1536000
	ldr	d0, [x8, #4088]
	str	d0, [sp, #8]
	nop
	ldr	d0, [x8, #1568]
	str	d0, [sp]
	fmov	d8, xzr
Le99d8:
	ldr	x8, [x20, #48]
	sub	x9, x8, #1
	ldr	x8, [x20, #96]
Le99e4:
	cmp	x25, x9
	b.hs	Le9a00
	ldr	d0, [x8, x25, lsl #3]
	fcmp	d0, d8
	b.pl	Le9a00
	add	x25, x25, #1
	b	Le99e4
Le9a00:
	sub	x9, x25, #1
	ldr	d0, [x8, x9, lsl #3]
	ldr	d1, [x8, x25, lsl #3]
	fcmp	d1, d0
	fsub	d2, d8, d0
	fsub	d0, d1, d0
	fdiv	d0, d2, d0
	fmov	d1, xzr
	fcsel	d11, d1, d0, le
	ldr	x8, [x20, #40]
	add	x9, x8, x9, lsl #4
	ldp	d13, d12, [x9]
	add	x8, x8, x25, lsl #4
	ldp	d0, d1, [x8]
	fsub	d9, d0, d13
	fsub	d15, d1, d12
	mov	v0.16b, v15.16b
	mov	v1.16b, v9.16b
	bl	imp_atan2
	mov	v14.16b, v0.16b
	fdiv	d0, d8, d10
	ldr	x9, [x20, #104]
	ucvtf	d1, x9
	fmul	d0, d0, d1
	fcvtmu	x8, d0
	fmov	d0, #0.50000000
	fadd	d8, d8, d0
	fdiv	d0, d8, d10
	fmul	d0, d0, d1
	fcvtpu	x10, d0
	add	x11, x10, #1
	cmp	x9, x11
	csinc	x9, x9, x10, lo
	subs	x9, x9, x8
	b.ls	Le9b50
	ldr	x0, [x20, #112]
	ucvtf	d0, x8
	ucvtf	d2, x9
	ldr	d1, [x20, #120]
	ucvtf	d3, d1
	fmov	d1, xzr
	bl	imp_CGImageCreateWithImageInRect
	cbz	x0, Le9b50
	mov	x23, x0
	fmul	d0, d11, d9
	fadd	d9, d13, d0
	fmul	d0, d11, d15
	fadd	d15, d12, d0
	mov	x0, x19
	bl	imp_CGContextSaveGState
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v15.16b
	bl	imp_CGContextTranslateCTM
	mov	x0, x19
	mov	v0.16b, v14.16b
	bl	imp_CGContextRotateCTM
	ldr	d0, [x20, #128]
	fcmp	d0, #0.0
	b.pl	Le9b00
	mov	x0, x19
	fmov	d0, #1.00000000
	fmov	d1, #-1.00000000
	bl	imp_CGContextScaleCTM
Le9b00:
	ldr	x0, [x26, #2664]
	mov	x1, x21
	mov	x2, x23
	fmov	d0, #1.00000000
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	ldp	d2, d0, [sp]
	fmov	d1, #-18.00000000
	fmov	d3, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_CGContextRestoreGState
	mov	x0, x23
	bl	imp_CGImageRelease
Le9b50:
	ldr	d10, [x20, #32]
	fcmp	d8, d10
	b.mi	Le99d8
Le9b5c:
	mov	x0, x19
	mov	w1, #18
	bl	imp_CGContextSetBlendMode
	ldrb	w8, [x20, #136]
	cmp	w8, #0
	cset	w8, eq
	adrp	x9, #3403776
	ldr	x0, [x9, #2696]
	adrp	x9, #3383296
	ldr	x1, [x9, #24]  // sel colorWithWhite:alpha:
	adrp	x9, #1830912
	add	x9, x9, #2752
	ldr	d0, [x9, w8, uxtw #3]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1830912
	ldr	d2, [x8, #2656]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x19
	mov	v3.16b, v2.16b
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #160
	b	imp_CGContextFillRect

// @function e9bfc   
sub_e9bfc:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x0
	ldp	x8, x9, [x0, #8]
	cmp	x8, x9
	b.ne	Le9c50
	lsl	x9, x8, #1
	cmp	x8, #0
	mov	w8, #256
	csel	x8, x8, x9, eq
	str	x8, [x19, #16]
	ldr	x0, [x19]
	lsl	x1, x8, #4
	bl	imp_realloc
	str	x0, [x19]
	ldr	x8, [x19, #8]
	b	Le9c54
Le9c50:
	ldr	x0, [x19]
Le9c54:
	add	x9, x8, #1
	str	x9, [x19, #8]
	add	x8, x0, x8, lsl #4
	str	d9, [x8]
	str	d8, [x8, #8]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function e9c78   
sub_e9c78:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2838528
	add	x0, x0, #1446
	bl	imp_objc_getClass
	adrp	x8, #3444736
	str	x0, [x8, #2808]
	adrp	x0, #2838528
	add	x0, x0, #1504
	bl	imp_objc_getClass
	adrp	x8, #3444736
	str	x0, [x8, #2816]
	ldp	x29, x30, [sp], #16
	ret

// @function e9cb0   
sub_e9cb0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3403776
	ldr	x0, [x8, #2968]
	adrp	x8, #3383296
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, Le9d28
	adrp	x20, #3444736
	ldr	x0, [x20, #2160]
	cbnz	x0, Le9d18
	adrp	x8, #3403776
	ldr	x0, [x8, #3640]
	adrp	x8, #3387392
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #2160]
	str	x0, [x20, #2160]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2160]
Le9d18:
	adrp	x8, #3379200
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
Le9d28:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function e9d38   
sub_e9d38:
	mov	x4, x1
	mov	x2, x0
	adrp	x8, #3403776
	ldr	x0, [x8, #3488]
	adrp	x8, #3424256
	ldr	d0, [x8, #2272]
	adrp	x8, #3444736
	ldrb	w8, [x8, #2139]
	adrp	x9, #3444736
	ldrb	w9, [x9, #2136]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	Le9d74
	mov	w3, #0
	b	Le9d84
Le9d74:
	adrp	x8, #3444736
	ldr	x8, [x8, #2144]
	cmp	x8, #0
	cset	w3, ne
Le9d84:
	adrp	x8, #3387392
	ldr	x1, [x8, #704]  // sel spinLayer:seconds:on:base:
	b	imp_objc_msgSend

// @function e9d90   
sub_e9d90:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	sub	sp, sp, #416
	mov	x22, x2
	mov	x19, x1
	adrp	x8, #3026944
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	cmp	x0, #0
	str	x20, [sp, #96]
	str	x0, [sp, #32]
	csel	x24, x20, x0, eq
	mov	x0, x24
	mov	w1, #3
	bl	sub_eb69c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x0, x24, x0, eq
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3403776
	ldr	x0, [x8, #2568]
	adrp	x8, #3379200
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3121152  // str "avatar.hideThoughts"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Le9f10
	adrp	x8, #3383296
	ldr	x19, [x8, #1408]  // sel superview
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le9f10
	mov	x26, x0
	mov	w20, #0
	adrp	x8, #3379200
	ldr	x25, [x8, #3008]  // sel bounds
	fmov	d9, #3.00000000
Le9e9c:
	mov	x0, x26
	mov	w1, #3
	bl	sub_edf08
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d0, d2, d9
	fcmp	d8, d0
	b.gt	Le9f04
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cmp	w20, #2
	b.hi	Le9f08
	add	w20, w20, #1
	mov	x26, x27
	cbnz	x27, Le9e9c
	b	Le9f08
Le9f04:
	mov	x27, x26
Le9f08:
	mov	x0, x27
	bl	imp_objc_release
Le9f10:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x25, #3424256
	ldr	x1, [x25, #2368]
	ldr	x0, [sp, #96]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3395584
	ldr	x1, [x8, #416]  // sel obj
	str	x0, [sp, #48]
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x26, #3424256
	str	x0, [sp, #56]
	cbz	x0, Le9ff4
	ldr	x8, [sp, #56]
	cmp	x21, x8
	b.eq	Le9ff4
	ldr	x0, [sp, #56]
	mov	w1, #0
	bl	sub_de83c
	adrp	x8, #3424256
	ldr	x1, [x8, #2280]
	ldr	x0, [sp, #56]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le9fc0
	mov	x19, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x21
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w20, #0, Le9fc0
	ldr	x0, [sp, #56]
	mov	w1, #0
	bl	sub_de3cc
Le9fc0:
	ldr	x1, [x26, #2312]
	ldr	x0, [sp, #56]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Le9fe4
	mov	x0, x19
	bl	sub_e7b6c
Le9fe4:
	ldr	x0, [sp, #56]
	bl	sub_eb9cc
	mov	x0, x19
	bl	imp_objc_release
Le9ff4:
	ldr	x8, [sp, #48]
	cbnz	x8, Lea028
	adrp	x8, #3403776
	ldr	x0, [x8, #4048]
	adrp	x8, #3375104
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	ldr	x1, [x25, #2368]
	ldr	x0, [sp, #96]
	ldr	x2, [sp, #48]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Lea028:
	adrp	x8, #3391488
	ldr	x28, [x8, #424]  // sel setObj:
	ldr	x0, [sp, #48]
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x21
	mov	w2, #4
	bl	sub_eba50
	adrp	x8, #3440640
	ldrb	w8, [x8, #2136]
	cmp	w8, #0
	cset	w8, ne
	adrp	x9, #3440640
	ldr	x9, [x9, #2144]
	cmp	x9, #0
	cset	w9, ne
	adrp	x10, #3440640
	ldrb	w10, [x10, #2137]
	eor	w10, w10, #0x1
	orr	w9, w9, w10
	ands	w8, w8, w9
	str	w8, [sp, #164]
	b.eq	Lea0b0
	adrp	x8, #3440640
	ldrb	w8, [x8, #2138]
	cbnz	w8, Lea0b0
	mov	x0, x21
	bl	sub_de2c0
	cmp	w0, #0
	ldr	w8, [sp, #164]
	csel	w8, wzr, w8, ne
	str	w8, [sp, #164]
Lea0b0:
	eor	w20, w22, #0x1
	ldr	w8, [sp, #164]
	cbz	w8, Lea0cc
	tbnz	w20, #0, Lea0cc
	mov	x0, x23
	bl	sub_ebbd8
	str	w0, [sp, #164]
Lea0cc:
	adrp	x0, #3424256
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	ldr	x0, [x0]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3399680
	ldr	x0, [x8, #2632]
	adrp	x8, #3375104
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3375104
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x27, #3375104
	str	w20, [sp, #120]
	cbz	w0, Lea140
	ldr	x1, [x27, #2944]
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x24, eq
	bl	imp_objc_retain
	b	Lea174
Lea140:
	adrp	x8, #3379200
	ldr	x19, [x8, #936]  // sel stringValue
	adrp	x8, #3375104
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, Lea17c
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Lea174:
	mov	x19, x0
	b	Lea180
Lea17c:
	mov	x19, #0
Lea180:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #3399680
	ldr	x0, [x8, #2648]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #72]
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lea210
	ldr	x0, [sp, #72]
	bl	sub_ee18c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lea218
	adrp	x8, #3379200
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #416]  // sel lastPathComponent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	b	Lea21c
Lea210:
	mov	x20, #0
	b	Lea298
Lea218:
	mov	x24, #0
Lea21c:
	adrp	x8, #3379200
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #3182592  // str "~"
	add	x2, x2, #2624
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	Lea26c
	adrp	x8, #3379200
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x20
Lea26c:
	ldr	x1, [x27, #2944]
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	x0, #6
	csel	x0, x24, xzr, hi
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
Lea298:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	str	x28, [sp, #112]
	cbz	x20, Lea2dc
	mov	x0, x20
	bl	sub_ebce4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x28, x19
	b	Lea2e4
Lea2dc:
	mov	x28, #0
	mov	x19, x23
Lea2e4:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3420160
	ldr	x1, [x8, #2376]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x27, #2944]
	bl	imp_objc_msgSend
	str	x23, [sp, #136]
	str	x20, [sp, #152]
	cbz	x0, Lea334
	mov	x0, x24
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x19
Lea334:
	str	x24, [sp, #128]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	cbz	x0, Lea3e0
	adrp	x8, #3379200
	ldr	x19, [x8, #616]  // sel containsString:
	nop
	ldr	x21, [x8, #1408]
	adrp	x23, #3182592  // str "ProfileHeader"
	add	x23, x23, #3232
	mov	x24, x25
Lea364:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w27, #0, Lea3c8
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x20
	cbnz	x20, Lea364
	b	Lea3e0
Lea3c8:
	mov	x0, x24
	bl	imp_objc_release
	cbnz	x28, Lea3e0
	ldr	x0, [sp, #136]
	bl	imp_objc_retain
	mov	x28, x0
Lea3e0:
	ldr	x8, [sp, #152]
	cbz	x8, Lea460
	cbnz	x28, Lea460
	bl	sub_ebdac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #3928]  // sel containsObject:
	ldr	x2, [sp, #152]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Lea45c
	adrp	x8, #3399680
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	b	Lea460
Lea45c:
	mov	x28, #0
Lea460:
	adrp	x24, #3420160
	ldr	x8, [sp, #152]
	cbz	x8, Lea4f4
	cbnz	x28, Lea4f4
	ldr	x1, [x24, #2320]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lea490
	bl	imp_objc_release
	b	Lea4b4
Lea490:
	adrp	x8, #3420160
	ldr	x1, [x8, #2344]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Lea4f4
Lea4b4:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [x24, #2320]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	sub_e9070
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_e934c
Lea4f4:
	mov	x0, x28
	bl	sub_dabd4
	mov	x23, x0
	cmp	x0, #200
	b.ne	Lea524
	mov	x0, x25
	bl	sub_de2c0
	ldr	w8, [sp, #120]
	orr	w8, w0, w8
	tbz	w8, #0, Lea52c
	eor	w20, w0, #0x1
	b	Lea53c
Lea524:
	mov	w20, #0
	b	Lea53c
Lea52c:
	ldr	x0, [sp, #72]
	bl	sub_ebbd8
	cmp	w0, #1
	cset	w20, eq
Lea53c:
	adrp	x8, #3399680
	ldr	x0, [x8, #2648]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #72]
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lea588
	adrp	x8, #3375104
	ldr	x1, [x8, #3592]  // sel image
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	Lea58c
Lea588:
	mov	x19, #0
Lea58c:
	str	x19, [sp, #144]
	ldr	x1, [x24, #2320]
	cbz	x28, Lea5f4
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x20
	bl	sub_ec4d8
	sub	x8, x23, #201
	cmp	x8, #3
	b.hi	Lea5e0
	mov	x0, x25
	bl	sub_de2c0
	ldr	w8, [sp, #120]
	orr	w8, w0, w8
	tbz	w8, #0, Lea610
	cbz	w0, Lea620
Lea5e0:
	mov	x0, x25
	bl	imp_objc_retain
	mov	w19, #0
	mov	x21, #0
	b	Lea67c
Lea5f4:
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lea824
	bl	imp_objc_release
	b	Lea848
Lea610:
	ldr	x0, [sp, #72]
	bl	sub_ebbd8
	cmp	w0, #1
	b.ne	Lea5e0
Lea620:
	mov	x0, x25
	bl	imp_objc_retain
	adrp	x8, #3375104
	ldr	x19, [x8, #3008]  // sel bounds
	str	x0, [sp, #120]
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d0, #18.00000000
	fcmp	d2, d0
	b.lt	Lea674
	ldr	x0, [sp, #120]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [sp, #120]
	mov	x1, x19
	bl	imp_objc_msgSend
	fabd	d0, d8, d3
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.ls	Leaa1c
Lea674:
	mov	x21, #0
Lea678:
	mov	w19, #1
Lea67c:
	mov	x0, x25
	bl	sub_e934c
Lea684:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	orr	w21, w20, w19
	adrp	x8, #3420160
	ldr	x1, [x8, #2384]
	cmp	w21, #0
	ldr	x8, [sp, #152]
	csel	x2, x8, xzr, ne
	mov	x0, x25
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3420160
	ldr	x19, [x8, #2392]
	ldr	x0, [sp, #144]
	cmp	x0, #0
	cset	w8, eq
	eor	w9, w21, #0x1
	orr	w8, w8, w9
	tbnz	w8, #0, Lea71c
	adrp	x8, #3399680
	ldr	x23, [x8, #4048]
	adrp	x8, #3375104
	ldr	x27, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x1, [sp, #112]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	w24, #1
	b	Lea724
Lea71c:
	mov	w24, #0
	mov	x23, #0
Lea724:
	mov	x0, x25
	mov	x1, x19
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w24, Lea744
	mov	x0, x23
	bl	imp_objc_release
Lea744:
	cbnz	x22, Lea79c
	eor	w8, w21, #0x1
	tbnz	w8, #0, Lea79c
	adrp	x8, #3420160
	ldr	x19, [x8, #2400]
	adrp	x8, #3399680
	ldr	x23, [x8, #2576]
	bl	imp_CACurrentMediaTime
	adrp	x8, #3375104
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x19
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
Lea79c:
	cmp	x22, #0
	cset	w8, ne
	cmp	w20, w8
	b.eq	Leab38
	adrp	x8, #3440640
	ldr	w9, [x8, #2832]
	add	w10, w9, #1
	str	w10, [x8, #2832]
	cmp	w9, #39
	b.gt	Leab38
	adrp	x8, #3399680
	ldr	x19, [x8, #2560]
	adrp	x8, #3182592  // str "off"
	add	x8, x8, #3296
	adrp	x9, #3121152  // str "on"
	add	x9, x9, #3168
	cmp	w20, #0
	csel	x21, x9, x8, ne
	ldr	x0, [sp, #96]
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #2712]  // sel log:
	stp	x28, x0, [sp, #8]
	str	x21, [sp]
	adrp	x2, #3182592  // str "frame: glow %@ %@ in %@"
	add	x2, x2, #3264
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Leab30
Lea824:
	adrp	x8, #3420160
	ldr	x1, [x8, #2344]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Leab38
Lea848:
	adrp	x8, #3420160
	ldr	x1, [x8, #2384]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #3420160
	ldr	x1, [x27, #2392]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	ldr	x19, [sp, #144]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [sp, #152]
	cbz	x8, Lea8a8
	cbz	x20, Lea8a8
	adrp	x8, #3375104
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	ldr	x0, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lea958
Lea8a8:
	cbz	x19, Lea964
	adrp	x8, #3399680
	ldr	x0, [x8, #4048]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lea8f4
	mov	x0, x23
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x19
	cset	w21, eq
	bl	imp_objc_release
	b	Lea8f8
Lea8f4:
	mov	w21, #0
Lea8f8:
	ldr	x8, [sp, #152]
	cbnz	x8, Lea954
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #3420160
	ldr	x1, [x8, #2400]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	fmov	d1, #2.50000000
	fcmp	d0, d1
	cset	w22, pl
	mov	x0, x19
	bl	imp_objc_release
	orr	w8, w21, w22
	ldr	x0, [sp, #144]
	tbz	w8, #0, Leaac4
Lea954:
	tbz	w21, #0, Lea964
Lea958:
	mov	x0, x25
	bl	sub_daee0
	b	Leab28
Lea964:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [x24, #2320]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	sub_e9070
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_e934c
	ldr	x1, [x27, #2392]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3440640
	ldr	w9, [x8, #2836]
	add	w10, w9, #1
	str	w10, [x8, #2836]
	cmp	w9, #39
	b.gt	Leab28
	adrp	x8, #3399680
	ldr	x19, [x8, #2560]
	ldr	x0, [sp, #96]
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3182592  // str "frame: glow off in %@ (another picture, user unknown)"
	add	x2, x2, #3328
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	Leab28
Leaa1c:
	cmp	x23, #204
	b.ne	Leb1d8
	ldr	x0, [sp, #120]
	bl	sub_e9204
	adrp	x8, #3440640
	ldr	x8, [x8, #2144]
	cmp	w0, #0
	csel	x19, x8, xzr, ne
	ldr	x0, [sp, #120]
	bl	sub_e9204
	str	wzr, [sp, #92]
	adrp	x8, #3440640
	ldrb	w8, [x8, #2139]
	cbz	w8, Leaa70
	eor	w8, w0, #0x1
	tbnz	w8, #0, Leaa70
	adrp	x8, #3440640
	ldrb	w8, [x8, #2136]
	cmp	w8, #0
	cset	w8, ne
	str	w8, [sp, #92]
Leaa70:
	adrp	x8, #3383296
	ldr	x1, [x8, #560]  // sel traitCollection
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w2, eq
	mov	x0, x19
	ldr	w1, [sp, #92]
	bl	sub_dd168
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	b	Leb1f0
Leaac4:
	ldr	x19, [x27, #2392]
	adrp	x8, #3399680
	ldr	x22, [x8, #4048]
	adrp	x8, #3375104
	ldr	x26, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x1, [sp, #112]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x19
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	sub_daee0
Leab28:
	mov	x0, x23
	bl	imp_objc_release
Leab30:
	mov	x0, x20
	bl	imp_objc_release
Leab38:
	adrp	x8, #3420160
	ldr	x1, [x8, #2312]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Leab68
	mov	x0, x25
	mov	x1, #0
	bl	sub_ecaa4
Leab68:
	adrp	x8, #3420160
	ldr	x1, [x8, #2408]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Leab94
	mov	x0, x25
	bl	sub_eb9cc
Leab94:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x21, #3420160
	ldr	x1, [x21, #2416]
	ldr	w8, [sp, #164]
	tbnz	w8, #31, Leaf6c
	ldr	x0, [sp, #96]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3375104
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x25
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x25
	bl	imp_objc_retain
	ldr	w21, [sp, #164]
	str	x0, [sp, #104]
	cbz	x25, Leb094
	mov	x25, #0
	mov	w19, #0
	adrp	x8, #3379200
	ldr	x8, [x8, #1304]  // sel subviews
	str	x8, [sp, #40]
	adrp	x8, #3375104
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #112]
	adrp	x8, #3379200
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp, #80]
	fmov	d10, #1.50000000
	adrp	x8, #1531904
	ldr	d11, [x8, #1856]
	fmov	d12, #1.00000000
	mov	x24, x0
Leac4c:
	str	x24, [sp, #120]
	mov	x0, x24
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fabd	d0, d2, d8
	fcmp	d0, d10
	b.pl	Leac84
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fabd	d0, d3, d9
	fcmp	d0, d10
	cset	w8, mi
	b	Leac88
Leac84:
	mov	w8, #0
Leac88:
	ldr	x24, [sp, #120]
	ldr	x9, [sp, #104]
	cmp	x24, x9
	b.eq	Leac9c
	tbz	w8, #0, Leaef4
Leac9c:
	ldr	x8, [sp, #104]
	cmp	x24, x8
	b.eq	Leae58
	mov	x0, x25
	bl	imp_objc_retain
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	mov	x0, x24
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #208
	add	x3, sp, #272
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w19, [sp, #92]
	str	x25, [sp, #64]
	cbz	x0, Leae2c
	ldr	x8, [sp, #224]
	ldr	x20, [x8]
Lead00:
	mov	x26, #0
	adrp	x8, #3379200
	ldr	x25, [x8, #1464]  // sel isHidden
	nop
	ldr	x27, [x8, #1472]
	adrp	x8, #3375104
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #3379200
	ldr	x8, [x8, #192]  // sel name
	stp	x8, x9, [sp, #136]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	adrp	x8, #3375104
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #128]
Lead3c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lead54
	mov	x0, x24
	bl	imp_objc_enumerationMutation
Lead54:
	ldr	x8, [sp, #216]
	ldr	x19, [x8, x26, lsl #3]
	cmp	x22, x19
	ldr	w21, [sp, #164]
	b.eq	Leae04
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	w21, [sp, #164]
	tbnz	w0, #0, Leae04
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, d11
	ldr	w21, [sp, #164]
	b.le	Leae04
	mov	x0, x19
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fcmp	d2, d12
	ldr	w21, [sp, #164]
	b.le	Leae04
	mov	x0, x19
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #128]
	adrp	x2, #3182592  // str "cld.frame"
	add	x2, x2, #3744
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w21, [sp, #164]
	cbz	w23, Leae70
Leae04:
	add	x26, x26, #1
	cmp	x28, x26
	b.ne	Lead3c
	add	x2, sp, #208
	add	x3, sp, #272
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lead00
Leae2c:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	mov	w1, #3
	bl	sub_edc58
	ldr	x25, [sp, #64]
	ldr	w19, [sp, #92]
	ldr	x24, [sp, #120]
	cbnz	w0, Leae88
Leae58:
	cmp	w21, #1
	cset	w1, eq
	mov	x0, x24
	bl	sub_de3cc
	mov	x22, x25
	b	Leaea4
Leae70:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x24, [sp, #120]
	ldr	w19, [sp, #92]
Leae88:
	mov	x0, x24
	mov	w1, #0
	bl	sub_de3cc
	cmp	w21, #1
	cset	w1, eq
	ldr	x0, [sp, #120]
	bl	sub_e93fc
Leaea4:
	ldr	x0, [sp, #120]
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #96]
	cmp	x25, x8
	ccmp	w19, #0, #0, ne
	csinc	w19, wzr, w19, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	w19, #3
	b.gt	Leaef0
	cbnz	x24, Leac4c
Leaef0:
	cbz	x24, Leb094
Leaef4:
	mov	w21, #0
	adrp	x8, #3379200
	ldr	x20, [x8, #1408]  // sel superview
	adrp	x23, #3420160
Leaf04:
	ldr	x1, [x23, #2280]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Leaf30
	mov	x0, x24
	mov	w1, #0
	bl	sub_de3cc
Leaf30:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x22, Leaf64
	add	w8, w21, #1
	mov	x24, x22
	cmp	w21, #2
	mov	x21, x8
	b.lo	Leaf04
Leaf64:
	ldr	w21, [sp, #164]
	b	Leb098
Leaf6c:
	ldr	x0, [sp, #96]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #2
	b.gt	Leb07c
	ldr	x19, [x21, #2416]
	adrp	x8, #3399680
	ldr	x0, [x8, #2576]
	add	x2, x20, #1
	adrp	x8, #3379200
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #96]
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #272
	ldr	x1, [sp, #96]
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #17920
	movk	w1, #9155, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x20, #3018752
	ldr	x20, [x20, #808]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #3018752
	ldr	x8, [x8, #768]
	str	x8, [sp, #168]
	adrp	x8, #1527808
	ldr	d0, [x8, #1600]
	str	d0, [sp, #176]
	adr	x8, #11256
	nop
	adrp	x9, #3018752
	add	x9, x9, #2176
	stp	x8, x9, [sp, #184]
	add	x8, sp, #168
	add	x21, x8, #32
	add	x1, sp, #272
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x2, sp, #168
	mov	x0, x19
	mov	x1, x20
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #272
	bl	imp_objc_destroyWeak
Leb07c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x25
	b	Leb178
Leb094:
	mov	x22, #0
Leb098:
	cmp	w21, #1
	cset	w1, eq
	ldr	x0, [sp, #104]
	bl	sub_de83c
	cmp	w21, #1
	b.ne	Leb154
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3375104
	ldr	x23, [x8, #1408]  // sel superview
	mov	w8, #1
	mov	x21, #4638144666238189568
Leb0cc:
	mov	x24, x8
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Leb140
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, x21
	fcmp	d8, d0
	b.pl	Leb140
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	w8, #0
	mov	x20, x19
	tbnz	w24, #0, Leb0cc
	mov	x20, x19
Leb140:
	mov	x0, x20
	mov	w1, #5
	bl	sub_eddc0
	mov	x0, x20
	bl	imp_objc_release
Leb154:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
Leb178:
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
Leb184:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #3018752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Leb5f0
	add	sp, sp, #416
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	ret
Leb1d8:
	mov	x0, x23
	bl	sub_dd5b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	wzr, [sp, #92]
Leb1f0:
	mov	x21, x19
	cbz	x19, Lea678
	adrp	x19, #3416064
	ldr	x1, [x19, #2344]
	ldr	x0, [sp, #120]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	cbnz	x0, Leb2c8
	adrp	x8, #3395584
	ldr	x0, [x8, #3496]
	adrp	x8, #3371008
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3371008
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3178496  // str "cld.ears"
	add	x2, x2, #3712
	str	x0, [sp, #104]
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x8, [x8, #944]
	ldr	x2, [x8]
	adrp	x8, #3379200
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2344]
	ldr	x0, [sp, #120]
	ldr	x2, [sp, #104]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x19, #3436544
	ldr	x0, [x19, #2104]
	cbnz	x0, Leb2b8
	adrp	x8, #3395584
	ldr	x0, [x8, #3640]
	adrp	x8, #3379200
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #2104]
	str	x0, [x19, #2104]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2104]
Leb2b8:
	adrp	x8, #3371008
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
Leb2c8:
	cmp	x23, #203
	b.ne	Leb45c
	adrp	x8, #3375104
	ldr	x1, [x8, #2144]  // sel setContents:
	ldr	x0, [sp, #104]
	str	x1, [sp, #64]
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #184]  // sel sublayers
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x24, [sp, #80]
	cbnz	x24, Leb378
	adrp	x8, #3395584
	ldr	x0, [x8, #3496]
	adrp	x8, #3371008
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3018752
	ldr	x8, [x8, #944]
	ldr	x2, [x8]
	adrp	x8, #3379200
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	str	x0, [sp, #80]
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8]  // sel addSublayer:
	ldr	x0, [sp, #104]
	ldr	x2, [sp, #80]
	bl	imp_objc_msgSend
Leb378:
	adrp	x8, #3383296
	ldr	x1, [x8, #2528]  // sel contents
	ldr	x0, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #2136]  // sel CGImage
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x24, x27
	b.eq	Leb450
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	ldr	x0, [sp, #80]
	bl	imp_objc_msgSend
	adrp	x8, #3395584
	ldr	x0, [x8, #2576]
	adrp	x8, #3371008
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3178496  // str "cldD"
	add	x3, x3, #2752
	ldr	x0, [sp, #104]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Leb450:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	b	Leb540
Leb45c:
	adrp	x8, #3375104
	ldr	x1, [x8, #184]  // sel sublayers
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3379200
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3383296
	ldr	x1, [x8, #2528]  // sel contents
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #2136]  // sel CGImage
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x19, x27
	b.eq	Leb540
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #2144]  // sel setContents:
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
Leb540:
	adrp	x27, #3395584
	ldr	x0, [x27, #2576]
	adrp	x8, #3375104
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3379200
	ldr	x19, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3178496  // str "cldKind"
	add	x3, x3, #2720
	ldr	x0, [sp, #104]
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	cmp	x23, #204
	b.ne	Leb5d4
	ldr	x0, [x27, #2576]
	adrp	x8, #3371008
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	ldr	w2, [sp, #92]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x3, #3178496  // str "cldLaceSpin"
	add	x3, x3, #2816
	ldr	x0, [sp, #104]
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
Leb5d4:
	ldr	x0, [sp, #120]
	bl	sub_daee0
	bl	sub_ee2ec
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	w19, #1
	b	Lea684
Leb5f0:
	bl	imp___stack_chk_fail
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
	b	Leb674
Leb674:
	cmp	w1, #1
	b.ne	Leb694
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	Leb184
Leb694:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function eb69c   
sub_eb69c:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x1
	adrp	x8, #3018752
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3395584
	ldr	x0, [x24, #2648]
	adrp	x8, #3371008
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, Leb720
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	b	Leb980
Leb720:
	adrp	x8, #3375104
	ldr	x1, [x8, #1304]  // sel subviews
	str	x19, [sp, #8]
	mov	x0, x19
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	w20, #1
	b.lt	Leb964
	str	xzr, [sp, #72]
	mov	w21, #0
	adrp	x8, #3371008
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #32]
	adrp	x8, #3371008
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #16]
	adrp	x8, #3371008
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #48]
	fmov	d9, xzr
	mov	x19, x22
	str	w20, [sp, #28]
Leb79c:
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	x0, Leb96c
	str	w21, [sp, #44]
	adrp	x8, #3395584
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #96
	add	x3, sp, #160
	str	x0, [sp, #88]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Leb930
	mov	x20, x0
	ldr	x8, [sp, #112]
	ldr	x23, [x8]
	ldr	x19, [sp, #56]
Leb80c:
	mov	x22, #0
	adrp	x8, #3375104
	ldr	x27, [x8, #1464]  // sel isHidden
	adrp	x8, #3371008
	ldr	x25, [x8, #3008]  // sel bounds
	adrp	x8, #3375104
	ldr	x28, [x8, #1504]  // sel addObjectsFromArray:
Leb828:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Leb840
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
Leb840:
	ldr	x8, [sp, #104]
	ldr	x21, [x8, x22, lsl #3]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Leb900
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d8, d8, d3
	ldr	x0, [x24, #2648]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cmp	w0, #0
	fccmp	d8, d9, #4, ne
	b.le	Leb8d0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x26
	mov	x26, x24
	mov	x24, x0
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	str	x24, [sp, #72]
	mov	x24, x26
	mov	x26, x19
	ldr	x19, [sp, #56]
	mov	v9.16b, v8.16b
Leb8d0:
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Leb900:
	add	x22, x22, #1
	cmp	x22, x20
	b.lo	Leb828
	add	x2, sp, #96
	add	x3, sp, #160
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, Leb80c
	b	Leb934
Leb930:
	ldr	x19, [sp, #56]
Leb934:
	ldr	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w21, [sp, #44]
	add	w21, w21, #1
	mov	x22, x19
	ldr	w20, [sp, #28]
	cmp	w21, w20
	b.ne	Leb79c
	b	Leb970
Leb964:
	str	xzr, [sp, #72]
	b	Leb970
Leb96c:
	mov	x22, x19
Leb970:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x19, [sp, #8]
	ldr	x20, [sp, #72]
Leb980:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3018752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Leb9c8
	mov	x0, x20
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	b	imp_objc_autoreleaseReturnValue
Leb9c8:
	bl	imp___stack_chk_fail

// @function eb9cc   
sub_eb9cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #3416064
	ldr	x1, [x21, #2408]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x20, Leba34
	adrp	x8, #3379200
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x21, #2408]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Leba34:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function eba50   
sub_eba50:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x2
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3375104
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lebb8c
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	sub	w23, w19, #1
	adrp	x28, #3416064
Lebaf0:
	mov	x22, #0
Lebaf4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lebb0c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lebb0c:
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x22, lsl #3]
	cmp	x25, x20
	b.eq	Lebb60
	ldr	x1, [x28, #2288]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, Lebb48
	mov	x0, x25
	mov	w1, #0
	bl	sub_de83c
Lebb48:
	cmp	w19, #1
	b.lt	Lebb60
	mov	x0, x25
	mov	x1, x20
	mov	x2, x23
	bl	sub_eba50
Lebb60:
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	Lebaf4
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lebaf0
Lebb8c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3018752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lebbd4
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
Lebbd4:
	bl	imp___stack_chk_fail

// @function ebbd8   
sub_ebbd8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2830336
	add	x0, x0, #1746
	bl	imp_sel_registerName
	mov	x2, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lebc90
	mov	x0, x19
	bl	sub_ee18c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lebc98
	adrp	x8, #3375104
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3375104
	ldr	x22, [x8, #616]  // sel containsString:
	adrp	x2, #3178496  // str "-avt-"
	add	x2, x2, #3520
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Lebca0
	mov	w22, #1
	b	Lebcb8
Lebc90:
	mov	w22, #0
	b	Lebcc8
Lebc98:
	mov	w22, #-1
	b	Lebcc0
Lebca0:
	adrp	x2, #3178496  // str "/avatar"
	add	x2, x2, #3552
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
Lebcb8:
	mov	x0, x21
	bl	imp_objc_release
Lebcc0:
	mov	x0, x20
	bl	imp_objc_release
Lebcc8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function ebce4   
sub_ebce4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lebd34
	adrp	x8, #3395584
	ldr	x0, [x8, #2968]
	adrp	x8, #3375104
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, Lebd34
	adrp	x8, #3375104
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3178496  // str "1594805258216454"
	add	x2, x2, #3584
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, Lebd54
Lebd34:
	mov	x20, #0
Lebd38:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
Lebd54:
	bl	sub_e8648
	adrp	x8, #3436544
	ldr	x0, [x8, #2680]
	adrp	x8, #3375104
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3178496  // str "*"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, xzr, x21, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	Lebd38

// @function ebdac   
sub_ebdac:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #800
	adrp	x8, #3018752
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_CACurrentMediaTime
	adrp	x8, #3436544
	ldr	x0, [x8, #2840]
	nop
	cbz	x0, Lebe10
	ldr	d1, [x8, #2848]
	fsub	d1, d0, d1
	fmov	d2, #10.00000000
	fcmp	d1, d2
	b.pl	Lebe10
	bl	imp_objc_retain
	mov	x20, x0
	b	Lec3ec
Lebe10:
	str	d0, [x8, #2848]
	adrp	x8, #3395584
	ldr	x0, [x8, #3096]
	adrp	x8, #3375104
	ldr	x1, [x8, #1528]  // sel set
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3395584
	ldr	x0, [x8, #2928]
	adrp	x8, #3371008
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3383296
	ldr	x1, [x8, #416]  // sel currentUserModel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	adrp	x8, #3178496  // str "avatarThumb"
	add	x8, x8, #1984
	stp	q0, q0, [sp, #272]
	adrp	x9, #3178496  // str "avatarMedium"
	add	x9, x9, #2016
	adrp	x10, #3178496  // str "avatarLarger"
	add	x10, x10, #2048
	str	x8, [sp, #616]
	str	x9, [sp, #624]
	adrp	x8, #3178496  // str "avatar168x168"
	add	x8, x8, #2080
	adrp	x9, #3178496  // str "avatar300x300"
	add	x9, x9, #2112
	str	x10, [sp, #632]
	str	x8, [sp, #640]
	str	x9, [sp, #648]
	adrp	x22, #3395584
	ldr	x0, [x22, #2592]
	adrp	x8, #3371008
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #616
	str	x1, [sp, #56]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3371008
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #224
	str	x0, [sp, #40]
	str	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lec254
	ldr	x8, [sp, #288]
	adrp	x20, #3371008
	adrp	x23, #3375104
	ldr	x8, [x8]
	str	x8, [sp, #48]
	adrp	x28, #3395584
	str	x21, [sp, #24]
Lebf2c:
	mov	x24, #0
	ldr	x25, [x20, #2832]
	ldr	x8, [x23, #1664]
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #32]
	str	x25, [sp, #72]
Lebf4c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #48]
	cmp	x8, x9
	b.eq	Lebf68
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
Lebf68:
	ldr	x8, [sp, #280]
	ldr	x20, [x8, x24, lsl #3]
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, Lebfac
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	Lebfb0
Lebfac:
	mov	x26, #0
Lebfb0:
	str	x24, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	adrp	x8, #3174400  // str "originURLList"
	add	x9, x8, #1728
	nop
	add	x8, x8, #608
	stp	x9, x8, [sp, #464]
	adrp	x8, #3178496  // str "urlList"
	add	x8, x8, #2144
	str	x8, [sp, #480]
	ldr	x0, [x22, #2592]
	add	x2, sp, #464
	ldr	x1, [sp, #56]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #208
	add	x3, sp, #488
	str	x0, [sp, #104]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lec210
	ldr	x8, [sp, #224]
	ldr	x21, [x8]
	stp	x21, x26, [sp, #80]
Lec024:
	mov	x8, #0
	ldr	x9, [x23, #1664]
	str	x9, [sp, #96]
	mov	x23, #0
	adrp	x8, #3366912
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #120]
Lec050:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lec068
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
Lec068:
	ldr	x8, [sp, #216]
	ldr	x20, [x8, x23, lsl #3]
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, Lec0ac
	mov	x0, x26
	ldr	x1, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	b	Lec0b0
Lec0ac:
	str	xzr, [sp, #128]
Lec0b0:
	ldr	x0, [x22, #2592]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #128]
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, Lec1d8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #144
	add	x3, sp, #336
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #112]
	cbz	x0, Lec1c0
	ldr	x8, [sp, #160]
	ldr	x23, [x8]
Lec10c:
	mov	x25, #0
	adrp	x8, #3366912
	ldr	x21, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
Lec120:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Lec138
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lec138:
	ldr	x8, [sp, #152]
	ldr	x20, [x8, x25, lsl #3]
	ldr	x0, [x28, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Lec18c
	mov	x0, x20
	bl	sub_daad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, Lec190
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	b	Lec190
Lec18c:
	mov	x20, #0
Lec190:
	mov	x0, x20
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	Lec120
	add	x2, sp, #144
	add	x3, sp, #336
	mov	x0, x22
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lec10c
Lec1c0:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x22, #3391488
	ldp	x25, x21, [sp, #72]
	ldr	x26, [sp, #88]
	ldr	x23, [sp, #112]
Lec1d8:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x8, [sp, #120]
	cmp	x23, x8
	b.ne	Lec050
	add	x2, sp, #208
	add	x3, sp, #488
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x23, #3371008
	cbnz	x0, Lec024
Lec210:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x24, [sp, #64]
	add	x24, x24, #1
	ldp	x21, x8, [sp, #24]
	cmp	x24, x8
	adrp	x20, #3366912
	b.ne	Lebf4c
	add	x2, sp, #272
	sub	x3, x29, #224
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lebf2c
Lec254:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	Lec2a8
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
	b	Lec298
Lec298:
	cmp	w1, #1
	b.ne	Lec4d0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
Lec2a8:
	adrp	x8, #3366912
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, Lec3cc
	adrp	x8, #3371008
	ldr	x1, [x8, #3800]  // sel allObjects
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3371008
	ldr	x2, [x8, #504]  // sel compare:
	adrp	x8, #3379200
	ldr	x1, [x8, #2040]  // sel sortedArrayUsingSelector:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x24, #3391488
	ldr	x0, [x24, #2568]
	ldr	x25, [sp, #16]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3174400  // str "avatar.myFiles"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w23, #0, Lec3a0
	ldr	x0, [x24, #2568]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3174400  // str "avatar.myFiles"
	add	x3, x3, #3616
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lec3a0:
	mov	x0, x19
	bl	imp_objc_retain
Lec3a8:
	adrp	x21, #3432448
	ldr	x8, [x21, #2840]
	str	x0, [x21, #2840]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x9, x21
	b	Lec3d8
Lec3cc:
	adrp	x9, #3432448
	ldr	x8, [x9, #2840]
	cbz	x8, Lec428
Lec3d8:
	ldr	x0, [x9, #2840]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
Lec3ec:
	ldur	x8, [x29, #-96]
	adrp	x9, #3014656
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lec4cc
	mov	x0, x20
	add	sp, sp, #800
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
Lec428:
	adrp	x8, #3391488
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3174400  // str "avatar.myFiles"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3391488
	ldr	x0, [x8, #2592]
	adrp	x8, #3366912
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #3391488
	ldr	x0, [x9, #3216]
	tbz	w8, #0, Lec4b8
	adrp	x8, #3371008
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x2, x20
	bl	imp_objc_msgSend
	b	Lec4c0
Lec4b8:
	ldr	x1, [sp]
	bl	imp_objc_msgSend
Lec4c0:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lec3a8
Lec4cc:
	bl	imp___stack_chk_fail
Lec4d0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ec4d8   
sub_ec4d8:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3411968
	ldr	x1, [x22, #2320]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w21, Lec570
	adrp	x8, #3366912
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #18.00000000
	fcmp	d2, d0
	b.mi	Lec570
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fabd	d0, d8, d3
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.le	Lec5a8
Lec570:
	mov	x0, x19
	bl	sub_e9070
Lec578:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release
Lec5a8:
	cbnz	x20, Leca94
	adrp	x21, #3391488
	ldr	x0, [x21, #3496]
	adrp	x8, #3366912
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3174400  // str "cld.angel"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	ldr	x0, [x21, #3496]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x26, #3432448
	ldr	x0, [x26, #2856]
	cbz	x0, Lec614
	bl	imp_objc_retain
	mov	x24, x0
	b	Lec6cc
Lec614:
	adrp	x8, #3391488
	ldr	x0, [x8, #2936]
	adrp	x8, #3371008
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3371008
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #3.00000000
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3391488
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3371008
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	adrp	x8, #1523712
	ldr	d0, [x8, #1832]
	mov	v1.16b, v0.16b
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #744]  // sel imageWithActions:
	adrp	x2, #3088384
	add	x2, x2, #1880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x26, #2856]
	str	x0, [x26, #2856]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #2856]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
Lec6cc:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3371008
	ldr	x1, [x8, #1968]  // sel scale
	str	x24, [sp, #8]
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3371008
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x8, [x8, #936]
	ldr	x2, [x8]
	adrp	x8, #3375104
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3391488
	ldr	x0, [x8, #3480]
	adrp	x8, #3371008
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3170304  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x27, #3391488
	ldr	x0, [x27, #2576]
	adrp	x8, #3366912
	ldr	x25, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1523712
	ldr	d0, [x8, #2304]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	fmov	d0, #1.00000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3375104
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1523712
	ldr	d0, [x8, #3440]
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3383296
	ldr	x1, [x8, #528]  // sel setAutoreverses:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3375104
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3391488
	ldr	x0, [x8, #3704]
	adrp	x8, #3014656
	ldr	x8, [x8, #984]
	ldr	x2, [x8]
	adrp	x8, #3375104
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	x24, Lec8b8
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	fmov	s0, #15.00000000
	fmov	s1, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #3375104
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
Lec8b8:
	adrp	x8, #3375104
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3174400  // str "cld.breathe"
	add	x3, x3, #3680
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #3371008
	ldr	x25, [x8]  // sel addSublayer:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3391488
	ldr	x0, [x8, #3376]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x21, [sp]
	adrp	x21, #3391488
	ldr	x0, [x21, #2696]
	adrp	x8, #3371008
	ldr	x26, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1523712
	ldr	d1, [x8, #2984]
	adrp	x8, #1527808
	ldr	d2, [x8, #792]
	fmov	d8, #1.00000000
	mov	x1, x26
	mov	v0.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	adrp	x8, #3366912
	ldr	x28, [x8, #3136]  // sel CGColor
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3375104
	ldr	x1, [x8, #824]  // sel setFillColor:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x21, #2696]
	adrp	x8, #1523712
	ldr	d1, [x8, #1992]
	adrp	x8, #1818624
	ldr	d2, [x8, #2712]
	mov	x1, x26
	mov	v0.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3371008
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, #1.00000000
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x8, [x8, #176]
	ldp	d0, d1, [x8]
	adrp	x8, #3371008
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x1, [x22, #2320]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x22, #3432448
	ldr	x0, [x22, #2104]
	cbnz	x0, Leca64
	adrp	x8, #3391488
	ldr	x0, [x8, #3640]
	adrp	x8, #3375104
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #2104]
	str	x0, [x22, #2104]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #2104]
Leca64:
	adrp	x8, #3366912
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
Leca94:
	mov	x0, x19
	bl	sub_daee0
	bl	sub_ee2ec
	b	Lec578

// @function ecaa4   
sub_ecaa4:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #528
	mov	x20, x1
	adrp	x8, #3014656
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	bl	imp_objc_retain
	mov	x26, x0
	cmp	x20, #200
	mov	w8, #100
	ccmp	x20, x8, #4, ne
	csel	x21, xzr, x20, gt
	adrp	x8, #3391488
	ldr	x0, [x8, #2968]
	adrp	x8, #3371008
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, Lecd0c
	adrp	x8, #3411968
	ldr	x1, [x8, #2312]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3366912
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x21, #1
	b.lt	Leccd4
	mov	v9.16b, v3.16b
	adrp	x27, #3371008
	ldr	x23, [x27, #1280]  // sel window
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, Lecbc8
	adrp	x8, #3411968
	ldr	x24, [x8, #2424]
	adrp	x8, #3391488
	ldr	x0, [x8, #2576]
	adrp	x8, #3371008
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
Lecbc8:
	adrp	x8, #1523712
	ldr	d0, [x8, #1936]
	fcmp	d8, d0
	b.gt	Leccec
	cmp	x21, #200
	b.ne	Leccec
	fmov	d0, #22.00000000
	fcmp	d8, d0
	b.mi	Leccec
	fabd	d0, d8, d9
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.gt	Leccec
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Leccec
	str	x26, [sp, #40]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3391488
	ldr	x0, [x8, #2784]
	adrp	x8, #3366912
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	adrp	x8, #3371008
	ldr	x24, [x8, #1592]  // sel nextResponder
	str	x19, [sp, #48]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lecf24
	mov	x26, x0
	adrp	x8, #3366912
	ldr	x23, [x8, #2928]  // sel class
	adrp	x19, #3366912
	ldr	x25, [x19, #2936]  // sel isKindOfClass:
	adrp	x20, #3391488
Lecc88:
	ldr	x0, [x20, #3104]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lecd50
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x21
	cbnz	x21, Lecc88
	b	Lecf24
Leccd4:
	adrp	x8, #3411968
	ldr	x1, [x8, #2424]
	mov	x0, x26
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Leccec:
	mov	x21, #0
	cbz	x28, Leccfc
Leccf4:
	mov	x0, x28
	bl	sub_e7b6c
Leccfc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
Lecd0c:
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #3014656
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ledc20
	add	sp, sp, #528
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
Lecd50:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	w20, #0
	ldr	x26, [x19, #2936]
	adrp	x8, #3375104
	ldr	x8, [x8, #2416]  // sel isViewLoaded
	str	x8, [sp, #56]
	adrp	x8, #3366912
	ldr	x9, [x8, #3176]  // sel view
	ldr	x24, [x27, #1280]
	adrp	x8, #3371008
	ldr	x8, [x8, #1552]  // sel isDescendantOfView:
	stp	x8, x9, [sp, #24]
	adrp	x8, #3366912
	adrp	x9, #3371008
	ldr	x8, [x8, #3936]
	str	x8, [sp]
	ldr	x8, [x9, #1600]
	str	x8, [sp, #16]
Lecda8:
	adrp	x8, #3391488
	ldr	x0, [x8, #3008]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lecef8
	adrp	x8, #3391488
	ldr	x0, [x8, #3016]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lecef8
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, Lecf1c
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, Lecf14
	mov	x19, x28
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x21, [sp, #48]
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x28, x0
	b.ne	Lecf04
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x19
	cbz	w21, Lecf14
	adrp	x8, #3391488
	ldr	x0, [x8, #2824]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Leceb8
	ldr	x0, [sp, #64]
	ldr	x1, [sp]
	mov	x2, x27
	bl	imp_objc_msgSend
Leceb8:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	w20, #6
	b.hi	Lecefc
	add	w20, w20, #1
	mov	x25, x21
	cbnz	x21, Lecda8
	b	Lecefc
Lecef8:
	mov	x21, x25
Lecefc:
	mov	x0, x21
	b	Lecf20
Lecf04:
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x19
Lecf14:
	mov	x0, x27
	bl	imp_objc_release
Lecf1c:
	mov	x0, x25
Lecf20:
	bl	imp_objc_release
Lecf24:
	movi	v0.16b, #0
	add	x8, sp, #176
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #176]
	adrp	x8, #3383296
	ldr	x1, [x8, #544]  // sel reverseObjectEnumerator
	ldr	x23, [sp, #64]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #248
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x27, [sp, #48]
	cbz	x0, Lecff0
	ldr	x8, [sp, #192]
	ldr	x19, [x8]
Lecf80:
	mov	x20, #0
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
Lecf8c:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lecfa4
	mov	x0, x24
	bl	imp_objc_enumerationMutation
Lecfa4:
	ldr	x8, [sp, #184]
	ldr	x26, [x8, x20, lsl #3]
	mov	x0, x27
	mov	x1, x26
	mov	w2, #200
	bl	sub_eedd8
	mov	x0, x26
	bl	sub_eec48
	cbz	w0, Led038
	add	x20, x20, #1
	cmp	x21, x20
	b.ne	Lecf8c
	add	x2, sp, #176
	sub	x3, x29, #248
	mov	x0, x24
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lecf80
Lecff0:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3371008
	ldr	x1, [x8, #1448]  // sel lastObject
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x28, [sp, #8]
	cbz	x0, Led040
	mov	x0, x27
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3366912
	ldr	x25, [x8, #1408]  // sel superview
	mov	x21, x0
	b	Led1a0
Led038:
	mov	x21, x26
	b	Led2e4
Led040:
	ldr	x0, [sp, #48]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #3366912
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Led160
	mov	x24, x0
	str	x19, [sp, #32]
	mov	w20, #0
	adrp	x8, #3362816
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	fmov	d0, #1.25000000
	fmul	d9, d8, d0
	adrp	x8, #1519616
	ldr	d0, [x8, #1672]
	fmul	d8, d8, d0
	adrp	x19, #3387392
	adrp	x21, #3387392
Led0b0:
	ldr	x0, [x19, #3424]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, Led17c
	ldr	x0, [x21, #2824]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	w0, Led168
	mov	x0, x24
	bl	sub_e7e2c
	tbnz	w0, #0, Led124
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d2, d9
	b.lt	Led124
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d3, d8
	b.ge	Led168
Led124:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	w20, #8
	b.hi	Led158
	add	w20, w20, #1
	mov	x24, x23
	cbnz	x23, Led0b0
Led158:
	mov	x26, #0
	b	Led184
Led160:
	mov	x26, #0
	b	Led194
Led168:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x23, x0
	mov	x26, x0
	b	Led184
Led17c:
	mov	x26, #0
	mov	x23, x24
Led184:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #64]
	ldr	x19, [sp, #32]
Led194:
	mov	x0, x19
	bl	imp_objc_release
	mov	x21, x26
Led1a0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Led2d8
	str	x21, [sp, #32]
	adrp	x8, #3362816
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #3366912
	ldr	x28, [x8, #520]  // sel hasPrefix:
	adrp	x19, #3387392
	adrp	x20, #3387392
	mov	x23, x0
Led1e8:
	ldr	x0, [x19, #3424]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x21, x23
	tbnz	w0, #0, Led2b8
	ldr	x0, [x20, #2824]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, Led28c
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x21
	mov	x21, x0
	mov	x1, x28
	adrp	x2, #3170304  // str "UITransition"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	mov	x21, x22
	bl	imp_objc_release
	tbnz	w23, #0, Led28c
	ldr	x0, [sp, #48]
	mov	x1, x21
	mov	w2, #200
	bl	sub_eedd8
	mov	x0, x21
	bl	sub_eec48
	cbz	w0, Ledc10
Led28c:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x21
	mov	x21, x0
	mov	x0, x8
	bl	imp_objc_release
	mov	x23, x21
	cbnz	x21, Led1e8
Led2b8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x24, x26
	ldr	x28, [sp, #8]
	ldr	x27, [sp, #48]
	ldr	x23, [sp, #64]
	ldr	x21, [sp, #32]
	b	Led2e4
Led2d8:
	mov	x24, x26
	ldr	x28, [sp, #8]
	ldr	x27, [sp, #48]
Led2e4:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x24
Led2f0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbz	x21, Led454
	adrp	x20, #3362816
	ldr	x26, [sp, #40]
	cbnz	x28, Led434
	mov	x22, x21
	adrp	x8, #3387392
	ldr	x0, [x8, #4072]
	adrp	x8, #3362816
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x8, [x8, #936]
	ldr	x21, [x8]
	ldr	x23, [x20, #2984]
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3362816
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3170304  // str "cld.frame"
	add	x2, x2, #3744
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3371008
	ldr	x1, [x8, #3944]  // sel setPicture:
	mov	x0, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3407872
	ldr	x1, [x8, #2312]
	mov	x0, x27
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x19, #3428352
	ldr	x0, [x19, #2064]
	cbnz	x0, Led420
	adrp	x8, #3387392
	ldr	x0, [x8, #3640]
	adrp	x8, #3371008
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #2064]
	str	x0, [x19, #2064]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2064]
Led420:
	adrp	x8, #3362816
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x21, x22
Led434:
	adrp	x8, #3366912
	ldr	x1, [x8, #2304]  // sel kind
	mov	x0, x28
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.ne	Led460
	ldr	x20, [x20, #2984]
	b	Led704
Led454:
	ldr	x26, [sp, #40]
	cbnz	x28, Leccf4
	b	Leccfc
Led460:
	str	x21, [sp, #24]
	mov	w0, #200
	bl	sub_da26c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x19, [x20, #2984]
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3366912
	ldr	x24, [x8, #2144]  // sel setContents:
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3387392
	ldr	x0, [x8, #3496]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3362816
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3170304  // str "cld.rays"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3366912
	ldr	x1, [x8, #1968]  // sel scale
	str	x21, [sp]
	mov	x0, x21
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fmov	d1, #1.00000000
	fcsel	d0, d0, d1, ne
	adrp	x8, #3366912
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x8, [x8, #936]
	ldr	x2, [x8]
	adrp	x8, #3371008
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	str	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	str	x28, [sp, #8]
	mov	x0, x28
	str	x19, [sp, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3362816
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #112
	add	x3, sp, #248
	str	x19, [sp, #64]
	mov	x0, x19
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Led694
	mov	x28, x0
	ldr	x8, [sp, #128]
	ldr	x22, [x8]
	adrp	x26, #3170304  // str "cld.rays"
	add	x26, x26, #2560
Led5f0:
	mov	x27, #0
	adrp	x8, #3366912
	ldr	x24, [x8, #192]  // sel name
	adrp	x8, #3362816
	ldr	x25, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #3371008
	ldr	x23, [x8, #192]  // sel removeFromSuperlayer
Led60c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Led624
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
Led624:
	ldr	x8, [sp, #120]
	ldr	x21, [x8, x27, lsl #3]
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w19, Led66c
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
Led66c:
	add	x27, x27, #1
	cmp	x27, x28
	b.lo	Led60c
	add	x2, sp, #112
	add	x3, sp, #248
	ldp	x1, x0, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, Led5f0
Led694:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x28, [sp, #8]
	mov	x0, x28
	ldr	x20, [sp, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3366912
	ldr	x1, [x8]  // sel addSublayer:
	ldr	x21, [sp, #16]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3366912
	ldr	x1, [x8, #2312]  // sel setKind:
	mov	x0, x28
	mov	w2, #200
	bl	imp_objc_msgSend
	ldr	x0, [sp]
	bl	imp_objc_release
	ldp	x26, x27, [sp, #40]
	ldr	x21, [sp, #24]
Led704:
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3366912
	ldr	x24, [x8, #4040]  // sel mask
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x20, [sp, #32]
	cbz	x0, Led7fc
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x21
	mov	x21, x0
	adrp	x8, #3362816
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3170304  // str "cld.barcut"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	mov	x21, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, Led80c
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	b	Led804
Led7fc:
	mov	x0, x25
	bl	imp_objc_release
Led804:
	mov	x0, x23
	bl	imp_objc_release
Led80c:
	adrp	x19, #3407872
	ldr	x1, [x19, #2432]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x0, Led858
	adrp	x8, #3387392
	ldr	x0, [x8, #4048]
	adrp	x8, #3362816
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x1, [x19, #2432]
	mov	x0, x28
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Led858:
	adrp	x8, #3379200
	ldr	x1, [x8, #424]  // sel setObj:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3366912
	ldr	x23, [x8, #1408]  // sel superview
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x21
	ldr	x19, [sp, #32]
	b.eq	Led8b8
	adrp	x8, #3362816
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x21
	mov	x2, x28
	bl	imp_objc_msgSend
Led8b8:
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #240]  // sel setZPosition:
	mov	x8, #4632233691727265792
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, Leda34
	cmp	x28, x21
	b.eq	Leda34
	mov	x27, x21
	adrp	x8, #3362816
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #3371008
	ldr	x9, [x8, #2328]  // sel weakObjectsHashTable
	adrp	x8, #3362816
	ldr	x26, [x8, #3928]  // sel containsObject:
	nop
	adrp	x19, #3387392
	adrp	x20, #3407872
	mov	x25, x28
	ldr	x8, [x8, #3936]
	stp	x9, x8, [sp, #56]
Led964:
	ldr	x0, [x19, #2824]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, Led9fc
	ldr	x1, [x20, #2440]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbnz	x0, Led9d0
	adrp	x8, #3387392
	ldr	x0, [x8, #3640]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [x20, #2440]
	mov	x0, x25
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
Led9d0:
	mov	x0, x28
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Led9f4
	mov	x0, x28
	ldr	x1, [sp, #64]
	mov	x2, x22
	bl	imp_objc_msgSend
Led9f4:
	mov	x0, x28
	bl	imp_objc_release
Led9fc:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x28, Leda2c
	mov	x25, x28
	cmp	x28, x27
	b.ne	Led964
Leda2c:
	ldr	x26, [sp, #40]
	mov	x21, x27
Leda34:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x28, x22
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_d88e8
	adrp	x19, #3428352
	ldr	x8, [x19, #2880]
	cbnz	x8, Ledaa0
	adrp	x4, #3084288
	add	x4, x4, #1976
	mov	x0, #0
	mov	w1, #32
	mov	w2, #1
	mov	w3, #32920
	movk	w3, #30, lsl #16
	bl	imp_CFRunLoopObserverCreateWithHandler
	str	x0, [x19, #2880]
	bl	imp_CFRunLoopGetMain
	ldr	x1, [x19, #2880]
	adrp	x8, #3010560
	ldr	x8, [x8, #1024]
	ldr	x2, [x8]
	bl	imp_CFRunLoopAddObserver
Ledaa0:
	adrp	x19, #3428352
	ldr	x8, [x19, #2072]
	cbz	x8, Ledab4
	bl	sub_ef004
	b	Ledba0
Ledab4:
	bl	imp_CACurrentMediaTime
	fmov	d1, #0.50000000
	fadd	d0, d0, d1
	adrp	x8, #3428352
	str	d0, [x8, #2088]
	adrp	x20, #3428352
	ldr	x2, [x20, #2888]
	cbnz	x2, Ledafc
	adrp	x8, #3387392
	ldr	x0, [x8, #4080]
	adrp	x8, #3362816
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x20, #2888]
	str	x0, [x20, #2888]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x20, #2888]
Ledafc:
	adrp	x8, #3387392
	ldr	x0, [x8, #3576]
	adrp	x8, #3371008
	ldr	x3, [x8, #1584]  // sel tick:
	nop
	ldr	x1, [x8, #1592]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #2072]
	str	x0, [x19, #2072]
	mov	x0, x8
	bl	imp_objc_release
	mov	w8, #1123024896
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x19, #2072]
	adrp	x8, #3371008
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
	ldr	x19, [x19, #2072]
	adrp	x8, #3387392
	ldr	x0, [x8, #3584]
	adrp	x8, #3371008
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3010560
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3371008
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Ledba0:
	sub	x0, x29, #248
	mov	x1, x28
	bl	imp_objc_initWeak
	adrp	x8, #3010560
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	adrp	x8, #1519616
	ldr	d0, [x8, #1600]
	str	d0, [sp, #80]
	adr	x8, #4176
	nop
	adrp	x9, #3010560
	add	x9, x9, #2176
	stp	x8, x9, [sp, #88]
	add	x8, sp, #72
	add	x19, x8, #32
	sub	x1, x29, #248
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #3010560
	ldr	x0, [x0, #808]
	add	x1, sp, #72
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #248
	bl	imp_objc_destroyWeak
	b	Leccfc
Ledc10:
	ldr	x28, [sp, #8]
	ldr	x27, [sp, #48]
	ldr	x23, [sp, #64]
	b	Led2f0
Ledc20:
	bl	imp___stack_chk_fail

// @function edc24   
sub_edc24:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function edc58   
sub_edc58:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #3010560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3366912
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3362816
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ledd6c
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	sub	w22, w20, #1
	adrp	x26, #3366912
Ledce0:
	mov	x27, #0
	ldr	x23, [x26, #1464]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Ledcf0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Ledd08
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Ledd08:
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	bl	sub_ef064
	tbnz	w0, #0, Ledd74
	cmp	w20, #1
	b.lt	Ledd44
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, Ledd44
	mov	x0, x24
	mov	x1, x22
	bl	sub_edc58
	tbnz	w0, #0, Ledd74
Ledd44:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	Ledcf0
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Ledce0
Ledd6c:
	mov	w20, #0
	b	Ledd78
Ledd74:
	mov	w20, #1
Ledd78:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3010560
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Leddbc
	mov	x0, x20
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
Leddbc:
	bl	imp___stack_chk_fail

// @function eddc0   
sub_eddc0:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x1
	adrp	x8, #3010560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3366912
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3362816
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ledec4
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	sub	w22, w19, #1
Lede48:
	mov	x26, #0
Lede4c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lede64
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lede64:
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x26, lsl #3]
	mov	x0, x24
	bl	sub_ef064
	cbz	w0, Lede84
	mov	x0, x24
	bl	sub_ef32c
	b	Lede98
Lede84:
	cmp	w19, #1
	b.lt	Lede98
	mov	x0, x24
	mov	x1, x22
	bl	sub_eddc0
Lede98:
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	Lede4c
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lede48
Ledec4:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3010560
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ledf04
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
Ledf04:
	bl	imp___stack_chk_fail

// @function edf08   
sub_edf08:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	str	w1, [sp, #20]
	adrp	x8, #3010560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #3366912
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3362816
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x0, [sp, #40]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lee148
	mov	x23, x0
	ldr	w8, [sp, #20]
	sub	w8, w8, #1
	str	w8, [sp, #4]
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
Ledf98:
	mov	x27, #0
	adrp	x8, #3362816
	ldr	x22, [x8, #2928]  // sel class
	adrp	x8, #3366912
	ldr	x19, [x8, #616]  // sel containsString:
	nop
	ldr	x21, [x8, #1464]
	adrp	x8, #3371008
	ldr	x9, [x8, #2328]  // sel weakObjectsHashTable
	adrp	x8, #3362816
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x9, x8, [sp, #24]
	adrp	x8, #3362816
	ldr	x26, [x8, #3160]  // sel setHidden:
Ledfd0:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Ledfe8
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
Ledfe8:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x27, lsl #3]
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x19
	adrp	x2, #3166208  // str "ThoughtBubble"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lee068
	mov	x0, x25
	mov	x1, x19
	adrp	x2, #3166208  // str "NoteBubble"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lee068
	mov	x0, x25
	mov	x1, x19
	adrp	x2, #3166208  // str "StoryNote"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lee068
	mov	x0, x25
	mov	x1, x19
	adrp	x2, #3166208  // str "ThoughtContent"
	add	x2, x2, #3456
	bl	imp_objc_msgSend
	cbz	w0, Lee0e8
Lee068:
	mov	x0, x25
	bl	imp_objc_release
Lee070:
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lee0d8
	adrp	x8, #3424256
	ldr	x0, [x8, #2040]
	cbnz	x0, Lee0bc
	adrp	x8, #3383296
	ldr	x0, [x8, #3640]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x20, #3424256
	ldr	x8, [x20, #2040]
	str	x0, [x20, #2040]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2040]
Lee0bc:
	ldr	x1, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
Lee0d8:
	add	x27, x27, #1
	cmp	x27, x23
	b.lo	Ledfd0
	b	Lee128
Lee0e8:
	mov	x0, x25
	mov	x1, x19
	adrp	x2, #3166208  // str "ThoughtEntrance"
	add	x2, x2, #3488
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	cbnz	w20, Lee070
	ldr	w8, [sp, #20]
	cmp	w8, #1
	b.lt	Lee0d8
	mov	x0, x28
	ldr	w1, [sp, #4]
	bl	sub_edf08
	b	Lee0d8
Lee128:
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Ledf98
Lee148:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3006464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lee188
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
Lee188:
	bl	imp___stack_chk_fail

// @function ee18c   
sub_ee18c:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3006464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2818048
	add	x0, x0, #1746
	bl	imp_sel_registerName
	cbz	x19, Lee2ac
	mov	x20, x0
	adrp	x8, #3358720
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Lee2ac
	mov	x0, x19
	bl	imp_object_getClass
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	mov	x21, x0
	cbz	x0, Lee2b0
	mov	x0, x21
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	Lee2ac
	stp	xzr, xzr, [sp, #8]
	add	x1, sp, #8
	mov	x0, x21
	mov	w2, #16
	bl	imp_method_getReturnType
	mov	x21, #0
	ldrb	w8, [sp, #8]
	cmp	w8, #64
	b.ne	Lee2b0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, Lee2ac
	mov	x20, x0
	tbnz	x0, #63, Lee254
	mov	x0, x20
	bl	imp_malloc_zone_from_ptr
	cbz	x0, Lee2ac
Lee254:
	adrp	x8, #3383296
	ldr	x21, [x8, #2792]
	adrp	x8, #3358720
	ldr	x22, [x8, #2928]  // sel class
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3358720
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	b	Lee2b0
Lee2ac:
	mov	x21, #0
Lee2b0:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3006464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lee2e8
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue
Lee2e8:
	bl	imp___stack_chk_fail

// @function ee2ec   
sub_ee2ec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x19, #3424256
	ldr	x8, [x19, #2112]
	cbz	x8, Lee324
	bl	sub_eea44
	ldr	x8, [x19, #2112]
	cbz	x8, Lee324
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
Lee324:
	adrp	x20, #3424256
	ldr	x8, [x20, #2864]
	cbnz	x8, Lee354
	adrp	x8, #3383296
	ldr	x0, [x8, #4064]
	adrp	x8, #3358720
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x20, #2864]
	str	x0, [x20, #2864]
	mov	x0, x8
	bl	imp_objc_release
Lee354:
	adrp	x21, #3424256
	ldr	x8, [x21, #2872]
	cbnz	x8, Lee39c
	adrp	x4, #3080192
	add	x4, x4, #1944
	mov	x0, #0
	mov	w1, #32
	mov	w2, #1
	mov	w3, #33020
	movk	w3, #30, lsl #16
	bl	imp_CFRunLoopObserverCreateWithHandler
	str	x0, [x21, #2872]
	bl	imp_CFRunLoopGetMain
	ldr	x1, [x21, #2872]
	adrp	x8, #3006464
	ldr	x8, [x8, #1024]
	ldr	x2, [x8]
	bl	imp_CFRunLoopAddObserver
Lee39c:
	bl	imp_CACurrentMediaTime
	fmov	d1, #0.50000000
	fadd	d0, d0, d1
	adrp	x8, #3424256
	str	d0, [x8, #2128]
	adrp	x8, #3383296
	ldr	x0, [x8, #3576]
	ldr	x2, [x20, #2864]
	adrp	x8, #3366912
	ldr	x3, [x8, #1584]  // sel tick:
	nop
	ldr	x1, [x8, #1592]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #2112]
	str	x0, [x19, #2112]
	mov	x0, x8
	bl	imp_objc_release
	mov	w8, #1123024896
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x19, #2112]
	adrp	x8, #3366912
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
	ldr	x19, [x19, #2112]
	adrp	x8, #3383296
	ldr	x0, [x8, #3584]
	adrp	x8, #3366912
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3006464
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3366912
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function ee464   
sub_ee464:
	sub	sp, sp, #480
	stp	d15, d14, [sp, #320]
	stp	d13, d12, [sp, #336]
	stp	d11, d10, [sp, #352]
	stp	d9, d8, [sp, #368]
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	mov	x0, x1
	add	x19, sp, #208
	adrp	x8, #3006464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	bl	imp_objc_retain
	adrp	x8, #3362816
	ldr	x1, [x8, #2224]  // sel CGContext
	str	x0, [sp, #8]
	bl	imp_objc_msgSend
	mov	x20, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	adrp	x8, #1515520
	nop
	ldr	q2, [x8, #2224]
	adrp	x8, #1892352
	add	x8, x8, #1288
	ldp	q0, q1, [x8]
	stp	q0, q1, [x19]
	ldp	q0, q1, [x8, #32]
	str	q0, [x19, #32]
	stp	q1, q2, [x19, #48]
	add	x1, sp, #208
	sub	x2, x29, #192
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x22, x0
	adrp	x8, #1519616
	ldr	d2, [x8, #96]
	nop
	ldr	d8, [x8, #552]
	mov	x8, #4639833516098453504
	fmov	d5, x8
	mov	x0, x20
	mov	x1, x22
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	v3.16b, v8.16b
	mov	v4.16b, v8.16b
	mov	w2, #0
	bl	imp_CGContextDrawRadialGradient
	mov	x0, x22
	bl	imp_CGGradientRelease
	add	x8, sp, #112
	stp	xzr, x8, [sp, #112]
	adrp	x9, #1515520
	ldr	d0, [x9, #2280]
	str	d0, [sp, #128]
	mov	w9, #7173
	movk	w9, #41246, lsl #16
	adrp	x10, #3006464
	ldr	x10, [x10, #768]
	str	w9, [sp, #136]
	str	x10, [sp, #72]
	adrp	x9, #1515520
	ldr	d0, [x9, #1600]
	adr	x9, #1152
	nop
	str	d0, [sp, #80]
	adrp	x10, #3080192
	add	x10, x10, #1704
	stp	x9, x10, [sp, #88]
	str	x8, [sp, #104]
	mov	x0, x20
	bl	imp_CGContextSaveGState
	adrp	x25, #3383296
	ldr	x0, [x25, #2696]
	adrp	x8, #3362816
	ldr	x22, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1515520
	ldr	d1, [x8, #1992]
	nop
	ldr	d3, [x8, #1672]
	fmov	d0, #1.00000000
	fmov	d2, #0.50000000
	mov	x1, x22
	str	d3, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3358720
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	adrp	x8, #3006464
	ldr	x8, [x8, #176]
	ldp	d0, d1, [x8]
	fmov	d2, #5.00000000
	mov	x0, x20
	bl	imp_CGContextSetShadowWithColor
	mov	x0, x24
	bl	imp_objc_release
	mov	w26, #0
	mov	x27, #4630263366890291200
	adrp	x8, #1515520
	ldr	d0, [x8, #2032]
	str	d0, [sp, #56]
	nop
	ldr	d0, [x8, #3048]
	str	d0, [sp, #48]
	adrp	x8, #1810432
	ldr	d0, [x8, #2720]
	str	d0, [sp, #24]
	mov	x28, #4636737291354636288
	nop
	ldr	d0, [x8, #2664]
	str	d0, [sp, #40]
	adrp	x8, #1515520
	ldr	d0, [x8, #2960]
	str	d0, [sp, #32]
	adrp	x8, #1519616
	ldr	d0, [x8, #72]
	str	d0, [sp, #64]
	adrp	x19, #1892352
	add	x19, x19, #1352
Lee674:
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	mov	v10.16b, v0.16b
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	mov	v13.16b, v0.16b
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	scvtf	d1, w26
	fmov	d2, x27
	fdiv	d1, d1, d2
	fadd	d1, d1, d1
	ldr	d2, [sp, #56]
	fmul	d1, d1, d2
	ldr	d2, [sp, #48]
	fmul	d2, d10, d2
	fadd	d14, d1, d2
	ldr	d1, [sp, #40]
	fmul	d0, d0, d1
	ldr	d1, [sp, #32]
	fadd	d9, d0, d1
	fadd	d0, d14, d9
	bl	imp___sincos_stret
	mov	v15.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v0.16b, v14.16b
	bl	imp___sincos_stret
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	x0, x20
	bl	imp_CGContextBeginPath
	fsub	d0, d14, d9
	bl	imp___sincos_stret
	fmov	d3, x28
	fmul	d0, d0, d3
	ldr	d4, [sp, #64]
	fmul	d0, d0, d4
	fadd	d2, d0, d8
	fmul	d0, d1, d3
	fmul	d0, d0, d4
	fadd	d0, d0, d8
	mov	x0, x20
	mov	v1.16b, v2.16b
	bl	imp_CGContextMoveToPoint
	fmov	d0, #0.50000000
	fmul	d0, d13, d0
	ldr	d1, [sp, #24]
	fadd	d0, d0, d1
	fmov	d1, x28
	fmul	d0, d0, d1
	fmul	d1, d12, d0
	fadd	d13, d1, d8
	fmul	d0, d11, d0
	fadd	d14, d0, d8
	mov	x0, x20
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	bl	imp_CGContextAddLineToPoint
	fmov	d1, x28
	fmul	d0, d10, d1
	ldr	d2, [sp, #64]
	fmul	d0, d0, d2
	fadd	d0, d0, d8
	fmul	d1, d15, d1
	fmul	d1, d1, d2
	fadd	d1, d1, d8
	mov	x0, x20
	bl	imp_CGContextAddLineToPoint
	mov	x0, x20
	bl	imp_CGContextClosePath
	mov	x0, x20
	bl	imp_CGContextSaveGState
	mov	x0, x20
	bl	imp_CGContextClip
	ldp	q0, q1, [x19]
	stp	q0, q1, [sp, #144]
	ldp	q0, q1, [x19, #32]
	stp	q0, q1, [sp, #176]
	add	x1, sp, #144
	sub	x2, x29, #192
	mov	x0, x21
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x24, x0
	fmov	d1, x28
	fmul	d0, d12, d1
	fadd	d0, d0, d8
	fmul	d1, d11, d1
	fadd	d1, d1, d8
	mov	x0, x20
	mov	x1, x24
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x24
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGContextRestoreGState
	add	w26, w26, #1
	cmp	w26, #36
	b.ne	Lee674
	mov	x0, x20
	bl	imp_CGContextRestoreGState
	mov	w19, #18
	adrp	x8, #1515520
	ldr	d9, [x8, #1616]
	adrp	x8, #1519616
	ldr	d0, [x8, #360]
	str	d0, [sp, #64]
	mov	x26, #4636737291354636288
	adrp	x8, #1515520
	ldr	d11, [x8, #1656]
	nop
	ldr	d10, [x8, #2384]
	adrp	x8, #1519616
	ldr	d12, [x8, #568]
Lee854:
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	mov	v13.16b, v0.16b
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	mov	v14.16b, v0.16b
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	mov	v15.16b, v0.16b
	ldr	x24, [x25, #2696]
	ldr	x8, [sp, #88]
	add	x0, sp, #72
	blr	x8
	fmul	d0, d0, d11
	fadd	d3, d0, d9
	mov	x0, x24
	mov	x1, x22
	fmov	d0, #1.00000000
	mov	v1.16b, v10.16b
	mov	v2.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	imp_CGContextSetFillColorWithColor
	fadd	d0, d13, d13
	ldr	d1, [sp, #56]
	fmul	d13, d0, d1
	fmul	d0, d14, d9
	ldr	d1, [sp, #64]
	fadd	d0, d0, d1
	fmov	d1, x26
	fmul	d14, d0, d1
	fmov	d0, #1.50000000
	fmul	d0, d15, d0
	ldr	d1, [sp, #16]
	fadd	d15, d0, d1
	mov	x0, x24
	bl	imp_objc_release
	mov	v0.16b, v13.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d14
	fadd	d1, d1, d8
	fsub	d2, d1, d15
	fmul	d0, d0, d14
	fadd	d0, d0, d8
	fsub	d1, d0, d15
	fadd	d3, d15, d15
	mov	x0, x20
	mov	v0.16b, v2.16b
	mov	v2.16b, v3.16b
	bl	imp_CGContextFillEllipseInRect
	subs	w19, w19, #1
	b.ne	Lee854
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	add	x0, sp, #72
	bl	imp_objc_release
	add	x0, sp, #112
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #3006464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lee9b8
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	ldp	d9, d8, [sp, #368]
	ldp	d11, d10, [sp, #352]
	ldp	d13, d12, [sp, #336]
	ldp	d15, d14, [sp, #320]
	add	sp, sp, #480
	ret
Lee9b8:
	bl	imp___stack_chk_fail
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
	b	Lee9e0
Lee9e0:
	mov	x19, x0
	add	x0, sp, #112
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ee9fc   
sub_ee9fc:
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	mov	w10, #26125
	movk	w10, #25, lsl #16
	mov	w11, #62303
	movk	w11, #15470, lsl #16
	madd	w9, w9, w10, w11
	str	w9, [x8, #24]
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldr	w8, [x8, #24]
	lsr	w8, w8, #8
	ucvtf	d0, w8
	mov	x8, #4499096027743125504
	fmov	d1, x8
	fmul	d0, d0, d1
	ret

// @function eea44   
sub_eea44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_CACurrentMediaTime
	fmov	d1, #0.50000000
	fadd	d0, d0, d1
	adrp	x8, #3424256
	str	d0, [x8, #2128]
	adrp	x19, #3424256
	ldr	x0, [x19, #2112]
	adrp	x8, #3375104
	ldr	x1, [x8, #536]  // sel isPaused
	bl	imp_objc_msgSend
	cbz	w0, Leea98
	ldr	x0, [x19, #2112]
	adrp	x8, #3375104
	ldr	x1, [x8, #176]  // sel setPaused:
	mov	w2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
Leea98:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function eeaa4   
sub_eeaa4:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #3006464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3424256
	ldr	x0, [x8, #2112]
	cbz	x0, Leebb8
	adrp	x8, #3375104
	ldr	x1, [x8, #536]  // sel isPaused
	bl	imp_objc_msgSend
	cbz	w0, Leebb8
	adrp	x21, #3424256
	strb	wzr, [x21, #2120]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3424256
	ldr	x0, [x8, #2104]
	adrp	x8, #3362816
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3358720
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Leeba0
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
Leeb48:
	mov	x23, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
Leeb54:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Leeb6c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Leeb6c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_daee0
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	Leeb54
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Leeb48
Leeba0:
	mov	x0, x19
	bl	imp_objc_release
Leeba8:
	ldrb	w8, [x21, #2120]
	cmp	w8, #1
	b.ne	Leebb8
	bl	sub_eea44
Leebb8:
	ldur	x8, [x29, #-72]
	adrp	x9, #3006464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Leebec
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
Leebec:
	bl	imp___stack_chk_fail
	b	Leebf8
	b	Leebf8
Leebf8:
	cmp	w1, #1
	b.ne	Leec0c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Leeba8
Leec0c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function eec14   
sub_eec14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Leec38
	mov	x0, x19
	bl	sub_d88e8
Leec38:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function eec48   
sub_eec48:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	str	d3, [sp, #8]
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Leed90
	adrp	x8, #3358720
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #3362816
	ldr	x23, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #3358720
	ldr	x24, [x8, #3008]  // sel bounds
	adrp	x8, #3362816
	adrp	x27, #3383296
	fmov	d12, #-1.00000000
	mov	x22, x19
	ldr	x25, [x8, #1408]
Leeccc:
	ldr	x0, [x27, #3424]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Leed80
	mov	x0, x22
	bl	sub_e7e2c
	cbz	w0, Leed58
	mov	x0, x19
	mov	x1, x23
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	v8.16b, v3.16b
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v4.16b, v12.16b
	mov	v5.16b, v12.16b
	bl	imp_CGRectInset
	mov	v4.16b, v13.16b
	mov	v5.16b, v14.16b
	mov	v6.16b, v15.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectContainsRect
	cbz	w0, Leedd0
Leed58:
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x26
	cbnz	x26, Leeccc
Leed80:
	mov	w20, #0
Leed84:
	mov	x0, x22
	bl	imp_objc_release
	b	Leed94
Leed90:
	mov	w20, #0
Leed94:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #176
	ret
Leedd0:
	mov	w20, #1
	b	Leed84

// @function eedd8   
sub_eedd8:
	stp	d11, d10, [sp, #-96]!
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #3358720
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3362816
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #96
	b	sub_e7c20

// @function eee8c   
sub_eee8c:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #3006464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x19, #3424256
	ldr	x0, [x19, #2064]
	adrp	x8, #3358720
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #3424256
	ldrb	w8, [x8, #2056]
	cmp	x0, #0
	ccmp	w8, #0, #0, ne
	b.ne	Leefa8
	adrp	x21, #3424256
	strb	wzr, [x21, #2080]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	ldr	x0, [x19, #2064]
	adrp	x8, #3362816
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3358720
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Leef90
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
Leef38:
	mov	x23, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
Leef44:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	Leef5c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Leef5c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_d88e8
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	Leef44
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Leef38
Leef90:
	mov	x0, x19
	bl	imp_objc_release
Leef98:
	ldrb	w8, [x21, #2080]
	cmp	w8, #1
	b.ne	Leefa8
	bl	sub_ef004
Leefa8:
	ldur	x8, [x29, #-72]
	adrp	x9, #3006464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Leefdc
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
Leefdc:
	bl	imp___stack_chk_fail
	b	Leefe8
	b	Leefe8
Leefe8:
	cmp	w1, #1
	b.ne	Leeffc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Leef98
Leeffc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ef004   
sub_ef004:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_CACurrentMediaTime
	fmov	d1, #0.50000000
	fadd	d0, d0, d1
	adrp	x8, #3420160
	str	d0, [x8, #2088]
	adrp	x19, #3420160
	ldr	x0, [x19, #2072]
	adrp	x8, #3371008
	ldr	x1, [x8, #536]  // sel isPaused
	bl	imp_objc_msgSend
	cbz	w0, Lef058
	ldr	x0, [x19, #2072]
	adrp	x8, #3371008
	ldr	x1, [x8, #176]  // sel setPaused:
	mov	w2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
Lef058:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function ef064   
sub_ef064:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3354624
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #6.00000000
	fcmp	d2, d0
	fmov	d0, #24.00000000
	fccmp	d2, d0, #0, pl
	b.gt	Lef0e8
	fabd	d0, d2, d3
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.gt	Lef0e8
	adrp	x8, #3358720
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef0e8
	adrp	x8, #3358720
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1511424
	ldr	d1, [x8, #1648]
	fcmp	d0, d1
	b.pl	Lef110
Lef0e8:
	mov	w22, #0
Lef0ec:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
Lef110:
	adrp	x8, #3354624
	ldr	x22, [x8, #2928]  // sel class
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3358720
	ldr	x21, [x8, #616]  // sel containsString:
	adrp	x2, #3162112  // str "Badge"
	add	x2, x2, #3808
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef1c8
	adrp	x2, #3162112  // str "Online"
	add	x2, x2, #3840
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef1c8
	adrp	x2, #3162112  // str "Active"
	add	x2, x2, #3872
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef1c8
	adrp	x2, #3162112  // str "Dot"
	add	x2, x2, #3904
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef1c8
	adrp	x2, #3162112  // str "Mark"
	add	x2, x2, #3936
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef1c8
	adrp	x2, #3162112  // str "Tag"
	add	x2, x2, #3968
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Lef1d8
Lef1c8:
	mov	w22, #1
Lef1cc:
	mov	x0, x20
	bl	imp_objc_release
	b	Lef0ec
Lef1d8:
	stp	xzr, xzr, [sp, #16]
	stp	xzr, xzr, [sp]
	adrp	x8, #3358720
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, Lef2bc
	adrp	x8, #3354624
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3379200
	ldr	x0, [x8, #3376]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3354624
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w22, Lef2b8
	adrp	x8, #3379200
	ldr	x22, [x8, #2696]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3362816
	ldr	x1, [x8, #1424]  // sel fillColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3366912
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x21, x22
	b	Lef2bc
Lef2b8:
	mov	x21, #0
Lef2bc:
	adrp	x8, #3354624
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	w22, #0
	cbz	w0, Lef320
	ldr	d0, [sp]
	adrp	x8, #1511424
	ldr	d1, [x8, #1624]
	fcmp	d0, d1
	b.le	Lef320
	ldr	d0, [sp, #16]
	adrp	x8, #1511424
	ldr	d1, [x8, #1880]
	fcmp	d0, d1
	b.le	Lef320
	ldr	d0, [sp, #8]
	adrp	x8, #1511424
	ldr	d1, [x8, #1576]
	fcmp	d0, d1
	cset	w22, gt
Lef320:
	mov	x0, x21
	bl	imp_objc_release
	b	Lef1cc

// @function ef32c   
sub_ef32c:
	sub	sp, sp, #480
	stp	d13, d12, [sp, #336]
	stp	d11, d10, [sp, #352]
	stp	d9, d8, [sp, #368]
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	adrp	x8, #3002368
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3358720
	ldr	x19, [x8, #1408]  // sel superview
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lef7d0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lef7d0
	mov	x25, x0
	mov	w21, #0
	adrp	x8, #3354624
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #120]
	adrp	x8, #3354624
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	nop
	ldr	x24, [x8, #2984]
	adrp	x8, #3358720
	ldr	x9, [x8, #4040]  // sel mask
	nop
	ldr	x8, [x8, #192]
	stp	x8, x9, [sp, #80]
	adrp	x8, #3354624
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x11, [x8, #3008]
	adrp	x8, #3358720
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x9, [sp, #64]
	adrp	x8, #3366912
	ldr	x8, [x8, #2480]  // sel masksToBounds
	str	x8, [sp, #56]
	adrp	x8, #3358720
	ldr	x8, [x8, #1496]  // sel clipsToBounds
	stp	x19, x8, [sp, #24]
	adrp	x8, #3362816
	ldr	x10, [x8, #1080]  // sel cornerRadius
	adrp	x8, #3354624
	adrp	x9, #3362816
	ldr	x8, [x8, #4016]
	stp	x8, x10, [sp, #8]
	adrp	x8, #3358720
	adrp	x10, #3354624
	ldr	x9, [x9, #1752]
	stp	x11, x9, [sp, #104]
	ldr	x8, [x8, #1304]
	str	x8, [sp]
	fmov	d12, #0.50000000
	ldr	x8, [x10, #2776]
	str	x8, [sp, #96]
Lef454:
	adrp	x8, #3379200
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lef788
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #72]
	adrp	x2, #3162112  // str "cld.mask"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	w27, Lef504
	mov	x0, x25
	mov	w1, #0
	bl	sub_de3cc
	mov	x0, x25
	mov	w1, #1
	bl	sub_e93fc
	b	Lef788
Lef504:
	mov	x0, x28
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #64]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	tbz	w0, #0, Lef560
	mov	x0, x20
	bl	imp_objc_release
	b	Lef57c
Lef560:
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w23, #0, Lef76c
Lef57c:
	mov	x0, x25
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v10.16b
	mov	v7.16b, v11.16b
	bl	imp_CGRectContainsRect
	tbnz	w0, #0, Lef76c
	str	w21, [sp, #52]
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #8]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #112]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	str	x25, [sp, #40]
	mov	x0, x25
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #128
	add	x3, sp, #192
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lef758
	mov	x20, x0
	ldr	x8, [sp, #144]
	ldr	x25, [x8]
Lef658:
	mov	x19, #0
	adrp	x8, #3354624
	ldr	x26, [x8, #2992]  // sel setCornerRadius:
Lef664:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lef67c
	mov	x0, x27
	bl	imp_objc_enumerationMutation
Lef67c:
	ldr	x8, [sp, #136]
	ldr	x23, [x8, x19, lsl #3]
	adrp	x8, #3379200
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x28
	ccmp	w0, #0, #4, ne
	b.eq	Lef72c
	mov	x21, x28
	fcmp	d8, #0.0
	mov	v9.16b, v8.16b
	b.gt	Lef6d0
	mov	x0, x23
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	fmul	d9, d2, d12
Lef6d0:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x28, x21
Lef72c:
	add	x19, x19, #1
	cmp	x19, x20
	b.lo	Lef664
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x27
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, Lef658
Lef758:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x19, [sp, #24]
	ldr	w21, [sp, #52]
	ldr	x25, [sp, #40]
Lef76c:
	mov	x0, x25
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x8, #4638144666238189568
	fmov	d0, x8
	fcmp	d2, d0
	b.gt	Lef7c4
Lef788:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x20, Lef7c8
	add	w8, w21, #1
	mov	x25, x20
	cmp	w21, #3
	mov	x21, x8
	b.lo	Lef454
	b	Lef7c8
Lef7c4:
	mov	x20, x25
Lef7c8:
	mov	x0, x20
	bl	imp_objc_release
Lef7d0:
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #3002368
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lef81c
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	ldp	d9, d8, [sp, #368]
	ldp	d11, d10, [sp, #352]
	ldp	d13, d12, [sp, #336]
	add	sp, sp, #480
	ret
Lef81c:
	bl	imp___stack_chk_fail

// @function ef820   
sub_ef820:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #3002368
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3379200
	ldr	x0, [x8, #2784]
	adrp	x8, #3354624
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3358720
	ldr	x1, [x8, #1304]  // sel subviews
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3354624
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	stp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lef9a8
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
Lef8cc:
	mov	x24, #0
	adrp	x8, #3354624
	ldr	x25, [x8, #2928]  // sel class
	adrp	x8, #3358720
	ldr	x26, [x8, #616]  // sel containsString:
	adrp	x8, #3354624
	ldr	x27, [x8, #3936]  // sel addObject:
Lef8e8:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lef900
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Lef900:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x24, lsl #3]
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x26
	adrp	x2, #3166208  // str "GradientBorderView"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	cbz	w0, Lef944
	mov	x0, x19
	bl	imp_objc_release
	b	Lef970
Lef944:
	adrp	x8, #3399680
	ldr	x1, [x8, #2304]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, Lef980
Lef970:
	mov	x0, x20
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
Lef980:
	add	x24, x24, #1
	cmp	x24, x23
	b.lo	Lef8e8
	add	x2, sp, #32
	add	x3, sp, #96
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lef8cc
Lef9a8:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3002368
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lef9f4
	mov	x0, x20
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
Lef9f4:
	bl	imp___stack_chk_fail

// @function ef9f8   
sub_ef9f8:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #3002368
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, Lefc68
	adrp	x8, #3354624
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, Lefc68
	adrp	x8, #3379200
	ldr	x0, [x8, #2584]
	adrp	x8, #3354624
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3354624
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Lefaa0
	adrp	x8, #3354624
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Lefd04
Lefaa0:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, Lefad0
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	Lefadc
Lefad0:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
Lefadc:
	mov	x23, x0
	cbz	x0, Lefb44
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	Lefc68
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	sub	x1, x29, #128
	mov	x0, x23
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #128
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
Lefb20:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	Lefc74
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	Lefc70
	add	x8, x8, #1
	b	Lefb20
Lefb44:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, Lefc68
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3354624
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3100672  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #3379200
	ldr	x0, [x8, #2592]
	adrp	x8, #3354624
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3354624
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lefc60
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #3358720
Lefbe4:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
Lefbf4:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	Lefc0c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lefc0c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, Lefc8c
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	Lefbf4
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3358720
	cbnz	x0, Lefbe4
Lefc60:
	mov	x0, x22
	bl	imp_objc_release
Lefc68:
	mov	x21, #0
	b	Lefd0c
Lefc70:
	cbz	x12, Lefc7c
Lefc74:
	cmp	w11, #35
	b.ne	Lefcc0
Lefc7c:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	Lefd00
Lefc8c:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, Lefd58
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	Lefd58
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	Lefd5c
Lefcc0:
	sxtb	w8, w11
	sub	w8, w8, #66
	cmp	w8, #49
	mov	w9, #1
	lsl	x8, x9, x8
	mov	x9, #562958543486978
	movk	x9, #33923
	movk	x9, #33942, lsl #32
	and	x8, x8, x9
	ccmp	x8, #0, #4, ls
	b.eq	Lefc68
	adrp	x8, #3358720
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
Lefd00:
	mov	x29, x29
Lefd04:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lefd0c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3002368
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lefd68
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
Lefd58:
	mov	x21, #0
Lefd5c:
	mov	x0, x22
	bl	imp_objc_release
	b	Lefd0c
Lefd68:
	bl	imp___stack_chk_fail
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
	b	Lefd94
Lefd94:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	Lefdb0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lefc68
Lefdb0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function efdb8   
sub_efdb8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3420160
	ldrb	w8, [x8, #2136]
	cmp	w8, #0
	cset	w8, ne
	adrp	x9, #3420160
	ldr	x9, [x9, #2144]
	cmp	x9, #0
	cset	w9, ne
	adrp	x10, #3420160
	ldrb	w10, [x10, #2137]
	eor	w10, w10, #0x1
	orr	w9, w9, w10
	and	w8, w8, w9
	adrp	x20, #3420160
	ldrb	w9, [x20, #2096]
	cmp	w9, #0
	ccmp	w8, #0, #0, eq
	b.eq	Lefe14
	mov	w0, #1
	b	Lefe78
Lefe14:
	bl	imp_CACurrentMediaTime
	adrp	x8, #3420160
	ldr	d1, [x8, #2936]
	fsub	d1, d0, d1
	fmov	d2, #3.00000000
	fcmp	d1, d2
	b.le	Lefe6c
	str	d0, [x8, #2936]
	adrp	x8, #3379200
	ldr	x0, [x8, #2928]
	adrp	x8, #3354624
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3371008
	ldr	x1, [x8, #184]  // sel anyFrames
	bl	imp_objc_msgSend
	strb	w0, [x20, #2096]
	mov	x0, x19
	bl	imp_objc_release
Lefe6c:
	ldrb	w8, [x20, #2096]
	cmp	w8, #0
	cset	w0, ne
Lefe78:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	cmp	w1, #1
	b.ne	Lefe98
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lefe6c
Lefe98:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function efea0   
sub_efea0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3399680
	ldr	x1, [x8, #2424]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3358720
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.ne	Leff08
	mov	x0, x21
	bl	imp_objc_release
	b	Leff74
Leff08:
	adrp	x8, #3399680
	ldr	x1, [x8, #2312]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x22, Leff74
	adrp	x8, #3354624
	ldr	x21, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, Leff68
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x1, x0
	b	Leff6c
Leff68:
	mov	x1, #0
Leff6c:
	mov	x0, x19
	bl	sub_ecaa4
Leff74:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	Leffa4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Leff74
Leffa4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function effac   
sub_effac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3358720
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, Lf0018
	ldr	x1, [x20, #32]
	adrp	x0, #3403776
	add	x0, x0, #392
	ldr	x8, [x0]
	blr	x8
	mov	x20, x0
	str	xzr, [x0]
	mov	x0, x19
	mov	w2, #0
	bl	sub_e9d90
	str	xzr, [x20]
Lf0018:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
