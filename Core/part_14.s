// @function 1412d0   
sub_1412d0:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3047424
	ldrsw	x20, [x9, #3492]
	ldr	x0, [x8, x20]
	adrp	x8, #3022848
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	add	x8, sp, #48
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x20]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3018752
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 14134c   
sub_14134c:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3022848
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3022848
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fneg	d0, d0
	sub	x8, x29, #64
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x8, [x19, #32]
	adrp	x9, #3047424
	ldrsw	x9, [x9, #3492]
	ldr	x0, [x8, x9]
	ldp	q0, q1, [x29, #-64]
	stp	q0, q1, [sp, #48]
	ldur	q0, [x29, #-32]
	str	q0, [sp, #80]
	adrp	x8, #3018752
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	adrp	x8, #3043328
	ldr	x0, [x8, #2744]
	adrp	x8, #2666496
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1175552
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #96
	nop
	adrp	x9, #2666496
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x8, [x19, #32]
	str	x8, [sp, #40]
	adrp	x8, #3018752
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1175552
	ldr	d0, [x8, #1664]
	nop
	ldr	d2, [x8, #3016]
	nop
	ldr	d3, [x8, #1576]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	add	sp, sp, #176
	ret

// @function 141444   
sub_141444:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3047424
	ldrsw	x20, [x9, #3492]
	ldr	x0, [x8, x20]
	adrp	x8, #3022848
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x20]
	adrp	x8, #2666496
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3018752
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1416d0   
sub_1416d0:
	ldr	x8, [x0, #32]
	adrp	x9, #3047424
	ldrsw	x9, [x9, #3488]
	ldr	x0, [x8, x9]
	adrp	x8, #3022848
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 1416f0   
sub_1416f0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3047424
	ldrsw	x20, [x9, #3492]
	ldr	x0, [x8, x20]
	adrp	x8, #3022848
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x20]
	adrp	x8, #2666496
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3018752
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 141764   
sub_141764:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #3047424
	ldrsw	x9, [x9, #3500]
	ldr	x0, [x8, x9]
	adrp	x8, #2666496
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3018752
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 141840   
sub_141840:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3047424
	ldrsw	x9, [x9, #3488]
	ldr	x0, [x8, x9]
	adrp	x8, #3022848
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #3047424
	ldrsw	x21, [x9, #3492]
	ldr	x0, [x8, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1175552
	ldr	d0, [x8, #2384]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3018752
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1418e8   
sub_1418e8:
	ldr	x0, [x0, #32]
	adrp	x8, #3022848
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 143770   
sub_143770:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3039232
	ldrsw	x9, [x9, #3532]
	ldr	x0, [x8, x9]
	adrp	x8, #3014656
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d8, #1.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #3039232
	ldrsw	x9, [x9, #3536]
	ldr	x0, [x8, x9]
	mov	x1, x20
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 1437d4   
sub_1437d4:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #3039232
	ldrsw	x9, [x9, #3536]
	ldr	x0, [x8, x9]
	adrp	x8, #2658304
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3010560
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1438b0   
sub_1438b0:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #3039232
	ldrsw	x9, [x9, #3532]
	ldr	x0, [x8, x9]
	adrp	x8, #3014656
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #3039232
	ldrsw	x21, [x9, #3536]
	ldr	x0, [x8, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1171456
	ldr	d0, [x8, #600]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3010560
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 143958   
sub_143958:
	ldr	x0, [x0, #32]
	adrp	x8, #3014656
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 14465c   
sub_14465c:
	sub	sp, sp, #144
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x8, x1
	mov	x20, x0
	adrp	x9, #2654208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #24]
	adrp	x9, #3010560
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3018752
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	ldp	d2, d3, [x20, #56]
	bl	sub_144860
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x19
	bl	imp_CGContextSaveGState
	ldr	d1, [x20, #64]
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_CGContextTranslateCTM
	fmov	d12, #1.00000000
	fmov	d13, #-1.00000000
	mov	x0, x19
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	bl	imp_CGContextScaleCTM
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGContextClipToMask
	mov	x0, x19
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	bl	imp_CGContextScaleCTM
	ldr	d0, [x20, #64]
	fneg	d1, d0
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_CGContextTranslateCTM
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	ldr	x0, [x20, #40]
	bl	imp_objc_retainAutorelease
	adrp	x8, #3006464
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [x20, #48]
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #3031040
	ldr	x0, [x8, #2592]
	adrp	x8, #3006464
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x22
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x23, x0
	ldp	d2, d3, [x20, #56]
	adrp	x8, #2654208
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	x0, x19
	mov	x1, x23
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGGradientRelease
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	mov	x0, x19
	bl	imp_CGContextRestoreGState
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #2654208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14485c
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	add	sp, sp, #144
	ret
L14485c:
	bl	imp___stack_chk_fail

// @function 144860   
sub_144860:
	mov	v5.16b, v0.16b
	fmov	d0, xzr
	fcmp	d5, #0.0
	b.ls	L1448b4
	fcmp	d1, #0.0
	fmov	d4, xzr
	b.ls	L1448b8
	fdiv	d0, d2, d5
	fdiv	d4, d3, d1
	fcmp	d0, d4
	fcsel	d0, d0, d4, mi
	fmul	d5, d5, d0
	fmul	d1, d1, d0
	fsub	d0, d2, d5
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	fsub	d3, d3, d1
	fmul	d4, d3, d2
	mov	v2.16b, v5.16b
	mov	v3.16b, v1.16b
	b	L1448b8
L1448b4:
	fmov	d4, xzr
L1448b8:
	mov	v1.16b, v4.16b
	ret

// @function 1448c0   
sub_1448c0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3031040
	ldr	x0, [x8, #2768]
	adrp	x8, #3006464
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3076096
	ldr	x8, [x9, #560]
	str	x0, [x9, #560]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 1448f4   
sub_1448f4:
	sub	sp, sp, #288
	stp	d15, d14, [sp, #128]
	stp	d13, d12, [sp, #144]
	stp	d11, d10, [sp, #160]
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x8, x1
	mov	x19, x0
	adrp	x9, #3010560
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x27, x0
	ldr	d8, [x19, #40]
	fmov	d13, #0.50000000
	adrp	x26, #3031040
	ldr	x0, [x26, #2696]
	adrp	x8, #3006464
	ldr	x20, [x8, #4008]  // sel blackColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3010560
	ldr	x25, [x8, #2256]  // sel setFill
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3006464
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2826240  // str "cld:poop"
	add	x2, x2, #2912
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L144dc4
	adrp	x28, #3031040
	ldr	x0, [x28, #3200]
	adrp	x8, #3010560
	ldr	x22, [x8, #2232]  // sel bezierPath
	mov	x1, x22
	str	x22, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x28, #3200]
	ldr	d4, [x19, #40]
	adrp	x8, #1163264
	ldr	d9, [x8, #2968]
	fmul	d0, d4, d9
	nop
	ldr	d8, [x8, #1904]
	fmul	d1, d4, d8
	adrp	x8, #1167360
	ldr	d2, [x8, #792]
	fmul	d2, d4, d2
	adrp	x8, #1163264
	ldr	d3, [x8, #1880]
	fmul	d3, d4, d3
	nop
	ldr	d5, [x8, #1888]
	fmul	d4, d4, d5
	adrp	x8, #3014656
	ldr	x20, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3014656
	ldr	x24, [x8, #928]  // sel appendPath:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	ldr	d4, [x19, #40]
	adrp	x8, #1163264
	ldr	d10, [x8, #3152]
	fmul	d0, d4, d10
	nop
	ldr	d11, [x8, #1576]
	fmul	d1, d4, d11
	adrp	x8, #1167360
	ldr	d2, [x8, #80]
	fmul	d2, d4, d2
	adrp	x8, #1540096
	ldr	d12, [x8, #1928]
	fmul	d3, d4, d12
	nop
	ldr	d5, [x8, #2024]
	fmul	d4, d4, d5
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	ldr	d4, [x19, #40]
	fmul	d0, d4, d12
	adrp	x8, #1540096
	ldr	d1, [x8, #1944]
	fmul	d1, d4, d1
	nop
	ldr	d2, [x8, #1936]
	fmul	d2, d4, d2
	nop
	ldr	d3, [x8, #2032]
	fmul	d3, d4, d3
	nop
	ldr	d5, [x8, #2040]
	fmul	d4, d4, d5
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	d1, [x19, #40]
	adrp	x8, #1167360
	ldr	d0, [x8, #248]
	fmul	d0, d1, d0
	adrp	x8, #1163264
	ldr	d12, [x8, #3040]
	fmul	d1, d1, d12
	adrp	x8, #3010560
	ldr	x25, [x8, #2240]  // sel moveToPoint:
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d3, [x19, #40]
	adrp	x8, #1458176
	ldr	d0, [x8, #1824]
	fmul	d0, d3, d0
	adrp	x8, #1163264
	ldr	d1, [x8, #2960]
	fmul	d1, d3, d1
	fmul	d2, d3, d11
	fmul	d3, d3, d9
	adrp	x8, #3014656
	ldr	x26, [x8, #936]  // sel addQuadCurveToPoint:controlPoint:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	d3, [x19, #40]
	fmul	d0, d3, d8
	fmul	d1, d3, d12
	adrp	x8, #1458176
	ldr	d2, [x8, #1936]
	fmul	d2, d3, d2
	fmul	d3, d3, d10
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x20, [x8, #2264]  // sel fill
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	w1, #16
	bl	imp_CGContextSetBlendMode
	ldr	d1, [x19, #40]
	adrp	x8, #1540096
	ldr	d0, [x8, #2048]
	fmul	d10, d1, d0
	ldr	x0, [x28, #3200]
	adrp	x8, #1458176
	ldr	d0, [x8, #1672]
	fmul	d0, d1, d0
	fsub	d0, d0, d10
	nop
	ldr	d11, [x8, #2712]
	fmul	d1, d1, d11
	fsub	d1, d1, d10
	fadd	d8, d10, d10
	adrp	x8, #3010560
	ldr	x24, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	x1, x24
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x27
	mov	x27, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	ldr	d1, [x19, #40]
	adrp	x8, #1540096
	ldr	d0, [x8, #2056]
	fmul	d0, d1, d0
	fsub	d0, d0, d10
	fmul	d1, d1, d11
	fsub	d1, d1, d10
	mov	x1, x24
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x28, #3200]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	d1, [x19, #40]
	adrp	x8, #1163264
	ldr	d0, [x8, #3064]
	fmul	d0, d1, d0
	adrp	x8, #1167360
	ldr	d8, [x8, #88]
	fmul	d1, d1, d8
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d3, [x19, #40]
	adrp	x8, #1167360
	ldr	d0, [x8, #272]
	fmul	d0, d3, d0
	fmul	d1, d3, d8
	fmul	d2, d3, d13
	adrp	x8, #1163264
	ldr	d4, [x8, #1992]
	fmul	d3, d3, d4
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d0, d0, d9
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	adrp	x8, #3010560
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x1, [x8, #952]  // sel setLineCapStyle:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	w1, #0
	bl	imp_CGContextSetBlendMode
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
L144d94:
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	ldp	d13, d12, [sp, #144]
	ldp	d15, d14, [sp, #128]
	add	sp, sp, #288
	b	imp_objc_release
L144dc4:
	ldr	x0, [x19, #32]
	adrp	x2, #2826240  // str "cld:net"
	add	x2, x2, #2080
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L144df4
	ldr	x0, [x19, #32]
	adrp	x2, #2830336  // str "cld:net2"
	add	x2, x2, #256
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L145380
L144df4:
	str	x27, [sp, #16]
	ldr	x0, [x26, #2696]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	d0, [x19, #40]
	adrp	x8, #1163264
	ldr	d1, [x8, #1712]
	str	d1, [sp, #56]
	fmul	d1, d0, d1
	nop
	ldr	d2, [x8, #1984]
	fmaxnm	d1, d1, d2
	str	d1, [sp, #24]
	adrp	x8, #1540096
	ldr	d1, [x8, #1936]
	fmul	d9, d0, d1
	adrp	x8, #1163264
	ldr	d1, [x8, #1576]
	fmul	d10, d0, d1
	adrp	x8, #1540096
	ldr	d1, [x8, #1944]
	fmul	d11, d0, d1
	adrp	x8, #2654208
	ldr	x8, [x8, #768]
	str	x8, [sp, #64]
	adrp	x8, #1163264
	ldr	d1, [x8, #1808]
	str	d1, [sp, #72]
	adr	x8, #2528
	nop
	adrp	x9, #2732032
	add	x9, x9, #880
	stp	x8, x9, [sp, #80]
	stp	d9, d10, [sp, #96]
	str	d11, [sp, #112]
	adrp	x8, #1540096
	ldr	d1, [x8, #1952]
	fmul	d1, d11, d1
	fadd	d8, d9, d1
	nop
	ldr	d1, [x8, #1960]
	fmul	d1, d11, d1
	fadd	d12, d10, d1
	nop
	ldr	d1, [x8, #1968]
	fmul	d1, d11, d1
	fadd	d1, d9, d1
	str	d1, [sp, #48]
	nop
	ldr	d1, [x8, #1976]
	fmul	d1, d11, d1
	fadd	d13, d10, d1
	adrp	x8, #1163264
	ldr	d1, [x8, #4072]
	fmul	d15, d0, d1
	nop
	ldr	d1, [x8, #1568]
	str	d1, [sp, #8]
	fmul	d14, d0, d1
	str	x21, [sp, #40]
	adrp	x28, #3031040
	ldr	x0, [x28, #3200]
	adrp	x8, #3010560
	ldr	x23, [x8, #2232]  // sel bezierPath
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3010560
	ldr	x24, [x8, #2240]  // sel moveToPoint:
	mov	x1, x24
	mov	v0.16b, v8.16b
	ldr	d8, [sp, #24]
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	adrp	x8, #1167360
	ldr	d1, [x8, #560]
	fmul	d2, d0, d1
	adrp	x8, #1163264
	ldr	d1, [x8, #1880]
	fmul	d3, d0, d1
	adrp	x8, #3014656
	ldr	x20, [x8, #936]  // sel addQuadCurveToPoint:controlPoint:
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	adrp	x8, #1163264
	ldr	d12, [x8, #2008]
	fmul	d2, d0, d12
	nop
	ldr	d1, [x8, #1992]
	fmul	d3, d0, d1
	mov	x0, x21
	mov	x1, x20
	ldr	d0, [sp, #48]
	mov	v1.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x1, [x8, #80]  // sel addArcWithCenter:radius:startAngle:endAngle:clockwise:
	adrp	x8, #1540096
	ldr	d3, [x8, #1984]
	nop
	ldr	d4, [x8, #1992]
	mov	x0, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	adrp	x8, #3010560
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1163264
	ldr	d1, [x8, #1656]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3006464
	ldr	x1, [x8, #2264]  // sel fill
	str	x21, [sp, #32]
	mov	x0, x21
	bl	imp_objc_msgSend
	fmul	d0, d8, d12
	adrp	x8, #3006464
	ldr	x25, [x8, #2288]  // sel setLineWidth:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #960]  // sel setLineJoinStyle:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x27, [x8, #2296]  // sel stroke
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x28, #3200]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1536000
	ldr	d0, [x8, #2000]
	fmul	d0, d11, d0
	fadd	d0, d9, d0
	nop
	ldr	d1, [x8, #2008]
	fmul	d1, d11, d1
	fadd	d1, d10, d1
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	adrp	x8, #1454080
	ldr	d1, [x8, #1832]
	fmul	d2, d0, d1
	nop
	ldr	d1, [x8, #2712]
	fmul	d3, d0, d1
	mov	x0, x26
	mov	x1, x20
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x28, #3200]
	fsub	d0, d9, d11
	fsub	d1, d10, d11
	fadd	d2, d11, d11
	adrp	x8, #3006464
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	ldr	d1, [sp, #56]
	fmul	d9, d0, d1
	adrp	x8, #1159168
	ldr	d1, [x8, #2384]
	fmul	d10, d0, d1
	ldr	x8, [sp, #80]
	adrp	x9, #1536000
	ldr	d0, [x9, #2016]
	add	x0, sp, #64
	blr	x8
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	x22, x28
	ldr	x0, [x28, #3200]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	stp	d10, d9, [sp, #48]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x28, [x8, #2280]  // sel addLineToPoint:
	mov	x0, x20
	mov	x1, x28
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #1.25000000
	fmul	d0, d8, d0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #952]  // sel setLineCapStyle:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	ldp	x19, x1, [sp, #32]
	adrp	x2, #2826240  // str "cld:net2"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	cbz	w0, L145328
	str	x26, [sp]
	ldr	x0, [sp, #16]
	mov	w1, #16
	bl	imp_CGContextSetBlendMode
	ldr	d0, [sp, #56]
	fsub	d13, d11, d0
	ldr	d0, [sp, #48]
	fsub	d12, d12, d0
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	bl	imp_hypot
	mov	v11.16b, v0.16b
	fdiv	d0, d13, d0
	fdiv	d12, d12, d11
	fmul	d14, d8, d12
	str	d0, [sp, #40]
	fmul	d15, d8, d0
	adrp	x8, #1159168
	ldr	d0, [x8, #1632]
	fmul	d0, d8, d0
	ldr	d1, [sp, #8]
	fmaxnm	d8, d0, d1
	mov	w8, #1
	adrp	x9, #1159168
	ldr	d0, [x9, #3448]
	nop
	ldr	d9, [x9, #1624]
L145284:
	mov	x26, x8
	fmul	d0, d11, d0
	ldr	d1, [sp, #40]
	fmul	d1, d1, d0
	ldr	d2, [sp, #56]
	fadd	d10, d2, d1
	fmul	d0, d12, d0
	ldr	d1, [sp, #48]
	fadd	d13, d1, d0
	ldr	x0, [x22, #3200]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fsub	d0, d10, d14
	fadd	d1, d15, d13
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d0, d14, d10
	fsub	d1, d13, d15
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	w8, #0
	mov	v0.16b, v9.16b
	tbnz	w26, #0, L145284
	ldr	x0, [sp, #16]
	mov	w1, #0
	bl	imp_CGContextSetBlendMode
	ldr	x26, [sp]
	ldr	x19, [sp, #32]
L145328:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x0, sp, #64
	bl	imp_objc_release
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	ldp	d13, d12, [sp, #144]
	ldp	d15, d14, [sp, #128]
	add	sp, sp, #288
	ret
L145380:
	fmul	d8, d8, d13
	ldr	x0, [x19, #32]
	adrp	x2, #2822144  // str "cld:helper"
	add	x2, x2, #3488
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x25, #3026944
	ldr	x0, [x25, #3200]
	adrp	x8, #3006464
	ldr	x21, [x8, #2232]  // sel bezierPath
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	tbz	w22, #0, L1456a4
	ldr	d0, [x19, #40]
	adrp	x8, #1536000
	ldr	d1, [x8, #1464]
	fmul	d1, d0, d1
	adrp	x8, #1159168
	ldr	d2, [x8, #1576]
	fmul	d14, d0, d2
	fsub	d15, d1, d14
	adrp	x23, #3006464
	ldr	x22, [x23, #2280]  // sel addLineToPoint:
	adrp	x26, #3006464
	ldr	x24, [x26, #2240]  // sel moveToPoint:
	fmov	d11, xzr
	mov	w27, #161
	mov	x28, #4639833516098453504
	nop
	ldr	d9, [x8, #2032]
	fmov	d12, #8.00000000
L14540c:
	fmov	d0, x28
	fdiv	d0, d11, d0
	fadd	d0, d0, d0
	mov	v13.16b, v9.16b
	fmul	d9, d0, d9
	fmul	d0, d9, d12
	bl	imp_cos
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fadd	d0, d0, d1
	fmul	d1, d0, d0
	fadd	d0, d0, d0
	fmov	d2, #3.00000000
	fsub	d0, d2, d0
	fmul	d0, d1, d0
	fmul	d0, d15, d0
	mov	v10.16b, v12.16b
	fadd	d12, d14, d0
	mov	v0.16b, v9.16b
	mov	v9.16b, v13.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d12
	fadd	d2, d8, d1
	fmul	d0, d0, d12
	mov	v12.16b, v10.16b
	fadd	d1, d8, d0
	cmp	w27, #161
	csel	x1, x24, x22, eq
	mov	x0, x20
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fadd	d11, d11, d0
	subs	w27, w27, #1
	b.ne	L14540c
	adrp	x8, #3010560
	ldr	x24, [x8, #88]  // sel closePath
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x25, #3200]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x27, [x23, #2280]
	ldr	x23, [x26, #2240]
	fmov	d14, xzr
	mov	w26, #161
	mov	x28, #4639833516098453504
	adrp	x8, #1536000
	ldr	d11, [x8, #1928]
	adrp	x8, #1454080
	ldr	d15, [x8, #2664]
L1454e8:
	fmov	d0, x28
	fdiv	d0, d14, d0
	fadd	d0, d0, d0
	fmul	d9, d0, d13
	fmul	d0, d9, d12
	bl	imp_cos
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fadd	d0, d0, d1
	fmul	d1, d0, d0
	fadd	d0, d0, d0
	fmov	d2, #3.00000000
	fsub	d0, d2, d0
	fmul	d0, d1, d0
	ldr	d1, [x19, #40]
	fmul	d2, d1, d11
	fmul	d1, d1, d15
	fmul	d0, d1, d0
	fadd	d12, d2, d0
	mov	v0.16b, v9.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d12
	fadd	d2, d8, d1
	fmul	d0, d0, d12
	mov	v12.16b, v10.16b
	fadd	d1, d8, d0
	cmp	w26, #161
	csel	x1, x23, x27, eq
	mov	x0, x22
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fadd	d14, d14, d0
	subs	w26, w26, #1
	b.ne	L1454e8
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #1680]  // sel setUsesEvenOddFillRule:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x24, [x8, #2264]  // sel fill
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	adrp	x8, #1159168
	ldr	d1, [x8, #1792]
	fmul	d11, d0, d1
	ldr	x0, [x25, #3200]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fsub	d9, d8, d11
	mov	x1, x23
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	fadd	d10, d8, d11
	adrp	x8, #1159168
	ldr	d0, [x8, #3152]
	fmul	d0, d11, d0
	fadd	d11, d8, d0
	fsub	d12, d8, d0
	adrp	x8, #3010560
	ldr	x21, [x8, #936]  // sel addQuadCurveToPoint:controlPoint:
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	b	L145858
L1456a4:
	adrp	x8, #3006464
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x22, [x8, #2240]
	fmov	d10, xzr
	mov	w23, #181
	adrp	x8, #1159168
	ldr	d11, [x8, #3336]
	nop
	ldr	d12, [x8, #2032]
	nop
	ldr	d14, [x8, #2960]
	nop
	ldr	d13, [x8, #3456]
L1456dc:
	fdiv	d0, d10, d11
	fadd	d0, d0, d0
	fmul	d9, d0, d12
	ldr	d15, [x19, #40]
	fmov	d0, #12.00000000
	fmul	d0, d9, d0
	bl	imp_cos
	fmul	d0, d0, d14
	fadd	d0, d0, d13
	fmul	d15, d15, d0
	mov	v0.16b, v9.16b
	bl	imp___sincos_stret
	fmul	d1, d1, d15
	fadd	d2, d8, d1
	fmul	d0, d0, d15
	fadd	d1, d8, d0
	cmp	w23, #181
	csel	x1, x22, x21, eq
	mov	x0, x20
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fadd	d10, d10, d0
	subs	w23, w23, #1
	b.ne	L1456dc
	adrp	x8, #3010560
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #2264]  // sel fill
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3026944
	ldr	x0, [x8, #2840]
	ldr	d0, [x19, #40]
	adrp	x8, #1159168
	ldr	d1, [x8, #3448]
	fmul	d0, d0, d1
	adrp	x8, #3006464
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, #3026944
	ldr	x0, [x23, #2664]
	adrp	x8, #3006464
	ldr	x22, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #2822144  // str "paintbrush.pointed.fill"
	add	x2, x2, #3040
	mov	x1, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1457d4
	mov	x22, x21
	fmov	d9, #0.50000000
	b	L14580c
L1457d4:
	ldr	x0, [x23, #2664]
	adrp	x2, #2756608  // str "pencil"
	add	x2, x2, #1120
	mov	x1, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x22
	fmov	d9, #0.50000000
	cbz	x22, L14584c
L14580c:
	adrp	x8, #3006464
	ldr	x1, [x8, #696]  // sel size
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v2.16b, v0.16b
	mov	v3.16b, v1.16b
	fmul	d0, d0, d9
	fsub	d0, d8, d0
	fmul	d1, d1, d9
	fsub	d1, d8, d1
	adrp	x8, #3014656
	ldr	x1, [x8, #2424]  // sel drawInRect:blendMode:alpha:
	fmov	d4, #1.00000000
	mov	x0, x21
	mov	w2, #23
	bl	imp_objc_msgSend
L14584c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
L145858:
	bl	imp_objc_release
	mov	x0, x20
	b	L144d94

// @function 145864   
sub_145864:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1159168
	ldr	d1, [x8, #2032]
	fmul	d0, d0, d1
	nop
	ldr	d1, [x8, #3336]
	fdiv	d0, d0, d1
	ldr	d8, [x0, #32]
	ldr	d9, [x0, #48]
	bl	imp___sincos_stret
	fmul	d1, d1, d9
	fadd	d2, d8, d1
	ldr	d1, [x19, #40]
	fmul	d0, d0, d9
	fadd	d1, d1, d0
	mov	v0.16b, v2.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1458c4   
sub_1458c4:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x21, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L145c48
	adrp	x8, #3006464
	ldr	x1, [x8, #1864]  // sel accessibilityIdentifier
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x21, #32]
	adrp	x8, #3002368
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L145c48
	ldr	x0, [x21, #40]
	adrp	x8, #3018752
	ldr	x1, [x8, #2336]  // sel hasTint
	bl	imp_objc_msgSend
	cbz	w0, L1459e8
	ldr	x0, [x21, #40]
	adrp	x8, #3018752
	ldr	x1, [x8, #2344]  // sel tintHex
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3072000
	ldr	x8, [x8, #584]
	cmn	x8, #1
	b.ne	L145c74
L145984:
	adrp	x8, #3026944
	ldr	x0, [x8, #2632]
	adrp	x8, #3006464
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x21, x24, [sp]
	adrp	x2, #2826240  // str "%p|%06x"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x28, #3072000
	ldr	x0, [x28, #576]
	adrp	x8, #3002368
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L145a28
	mov	x0, x23
	bl	imp_objc_retain
	mov	x24, x0
	b	L145b84
L1459e8:
	adrp	x8, #3014656
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L145bb8
L145a28:
	adrp	x8, #3026944
	ldr	x0, [x8, #2936]
	adrp	x8, #3006464
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3026944
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x26, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #696]  // sel size
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #2650112
	ldr	x8, [x8, #760]
	str	x8, [sp, #16]
	adrp	x8, #1159168
	ldr	d0, [x8, #1776]
	str	d0, [sp, #24]
	adr	x8, #504
	nop
	adrp	x9, #2727936
	add	x9, x9, #944
	stp	x8, x9, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #48]
	str	w24, [sp, #56]
	adrp	x8, #3006464
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #16
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3014656
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x27, L145b60
	ldr	x0, [x28, #576]
	adrp	x8, #3002368
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x27
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x26, x27
L145b60:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L145b84:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_autorelease
	mov	x2, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x20
	bl	imp_objc_msgSend
L145bb8:
	adrp	x8, #3002368
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3010560
	ldr	x23, [x8, #848]  // sel setNeedsLayout
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L145c48:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	b	imp_objc_release
L145c74:
	adrp	x0, #3072000
	add	x0, x0, #584
	adrp	x1, #2727936
	add	x1, x1, #912
	bl	imp_dispatch_once
	b	L145984

// @function 145c8c   
sub_145c8c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3026944
	ldr	x0, [x8, #2768]
	adrp	x8, #3002368
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3072000
	ldr	x8, [x9, #576]
	str	x0, [x9, #576]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 145cc0   
sub_145cc0:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x8, [x8, #152]
	ldp	d8, d9, [x8]
	ldr	x0, [x0, #32]
	adrp	x8, #3006464
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	ldr	x0, [x19, #32]
	adrp	x8, #3006464
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3026944
	ldr	x0, [x8, #2640]
	ldr	w2, [x19, #40]
	adrp	x8, #3006464
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	w0, #18
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	b	imp_UIRectFillUsingBlendMode

// @function 145d7c   
sub_145d7c:
	sub	sp, sp, #144
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x8, x1
	mov	x19, x0
	adrp	x9, #2650112
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #24]
	adrp	x9, #3006464
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3014656
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	ldp	d2, d8, [x19, #56]
	mov	v3.16b, v8.16b
	bl	sub_144860
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	fmov	d0, xzr
	mov	x0, x20
	mov	v1.16b, v8.16b
	bl	imp_CGContextTranslateCTM
	fmov	d8, #1.00000000
	fmov	d13, #-1.00000000
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v13.16b
	bl	imp_CGContextScaleCTM
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGContextClipToMask
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v13.16b
	bl	imp_CGContextScaleCTM
	ldr	d0, [x19, #64]
	fneg	d1, d0
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_CGContextTranslateCTM
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	ldr	x0, [x19, #40]
	bl	imp_objc_retainAutorelease
	adrp	x8, #3002368
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [x19, #48]
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #3026944
	ldr	x0, [x8, #2592]
	adrp	x8, #3002368
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x22
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x23, x0
	ldp	d2, d3, [x19, #56]
	adrp	x8, #2650112
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	x0, x20
	mov	x1, x23
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGGradientRelease
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #2650112
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L145f70
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	add	sp, sp, #144
	ret
L145f70:
	bl	imp___stack_chk_fail

// @function 145f74   
sub_145f74:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v0.16b
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3026944
	ldr	x0, [x8, #2744]
	adrp	x8, #3002368
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L146058
	fcmp	d8, #0.0
	cset	w8, ne
	and	w21, w8, w21
	adrp	x8, #3047424
	ldr	x22, [x8, #2864]
	b.le	L146034
	adrp	x8, #3026944
	ldr	x0, [x8, #2576]
	adrp	x8, #3002368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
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
	b	L146048
L146034:
	mov	x0, x19
	mov	x1, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L146048:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	sub_14607c
L146058:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 14607c   
sub_14607c:
	sub	sp, sp, #496
	stp	d11, d10, [sp, #368]
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x20, x2
	mov	x22, x1
	adrp	x8, #2646016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3022848
	ldr	x0, [x8, #2744]
	adrp	x8, #2998272
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2998272
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1461ac
	adrp	x26, #3043328
	ldr	x1, [x26, #2872]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	w22, L146164
	adrp	x0, #2740224  // str "nick.shimmer"
	add	x0, x0, #832
	bl	sub_146c20
	cbz	w0, L146164
	adrp	x8, #3022848
	ldr	x0, [x8, #2656]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1461fc
	mov	x0, x21
	bl	sub_146880
	cbz	w0, L1461fc
L146164:
	cbz	x25, L14618c
	adrp	x8, #3006464
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x25
	bl	imp_objc_msgSend
	ldr	x1, [x26, #2872]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L14618c:
	adrp	x8, #3067904
	ldr	x0, [x8, #592]
	adrp	x8, #3002368
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x21
	bl	imp_objc_msgSend
L1461a4:
	mov	x0, x25
	bl	imp_objc_release
L1461ac:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2646016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14687c
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	ldp	d11, d10, [sp, #368]
	add	sp, sp, #496
	ret
L1461fc:
	adrp	x20, #3067904
	ldr	x8, [x20, #592]
	cbnz	x8, L146234
	adrp	x8, #3022848
	ldr	x0, [x8, #3640]
	adrp	x8, #3006464
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #592]
	str	x0, [x20, #592]
	mov	x0, x8
	bl	imp_objc_release
L146234:
	str	x21, [sp, #48]
	cbz	x25, L1462b8
	adrp	x8, #3006464
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2998272
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x23, x24
	b.eq	L1463b0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3002368
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x25
	bl	imp_objc_msgSend
	b	L1463a8
L1462b8:
	adrp	x8, #3022848
	ldr	x0, [x8, #3496]
	adrp	x8, #2998272
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2822144  // str "cld.sheen"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3022848
	ldr	x0, [x8, #2832]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d8, #0.50000000
	fmov	d0, xzr
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d0, #1.00000000
	mov	x0, x22
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3002368
	ldr	x24, [x8]  // sel addSublayer:
	mov	x0, x25
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x1, [x26, #2872]
	mov	x0, x21
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1463a8:
	mov	x0, x22
	bl	imp_objc_release
L1463b0:
	adrp	x8, #3002368
	ldr	x1, [x8, #184]  // sel sublayers
	str	x25, [sp, #32]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #3560]  // sel firstObject
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3022848
	ldr	x0, [x8, #2784]
	adrp	x8, #2998272
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #2998272
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #1
	str	x19, [sp, #40]
	csel	x0, x19, x8, hi
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	add	x3, sp, #224
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L146584
	mov	x22, x0
	ldr	x8, [sp, #144]
	ldr	x21, [x8]
	adrp	x8, #1536000
	ldr	d0, [x8, #1280]
	neg	v8.2s, v0.2s
	movi	d9, #0x0000ff000000ff
	mov	x8, #246290604621824
	movk	x8, #16495, lsl #48
	dup	v0.2d, x8
	str	q0, [sp, #64]
	adrp	x8, #1155072
	ldr	d10, [x8, #3168]
	mov	x19, #4607182418800017408
L1464b0:
	mov	x28, #0
	adrp	x8, #3010560
	ldr	x25, [x8, #472]  // sel unsignedIntValue
	adrp	x8, #2998272
	ldr	x24, [x8, #3936]  // sel addObject:
L1464c4:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1464dc
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1464dc:
	ldr	x8, [sp, #136]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x25
	bl	imp_objc_msgSend
	dup	v0.2s, w0
	ushl	v0.2s, v0.2s, v8.2s
	and	v0.8b, v0.8b, v9.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	ldr	q1, [sp, #64]
	fdiv	v0.2d, v0.2d, v1.2d
	str	q0, [sp, #192]
	and	w8, w0, #0xff
	ucvtf	d0, w8
	fdiv	d0, d0, d10
	str	d0, [sp, #208]
	str	x19, [sp, #216]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	add	x1, sp, #192
	bl	imp_CGColorCreate
	mov	x26, x0
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	cbz	x26, L146558
	mov	x0, x23
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L146558:
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L1464c4
	add	x2, sp, #128
	add	x3, sp, #224
	mov	x0, x27
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1464b0
L146584:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	L1465f0
	adrp	x8, #3006464
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	ldr	x25, [sp, #32]
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3043328
	ldr	x1, [x8, #2872]
	ldr	x21, [sp, #48]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3067904
	ldr	x0, [x8, #592]
	adrp	x8, #3002368
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x26, [sp, #24]
	b	L146864
L1465f0:
	adrp	x8, #3022848
	ldr	x0, [x8, #2784]
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3002368
	ldr	x22, [x8, #1504]  // sel addObjectsFromArray:
	mov	w19, #3
	ldr	x21, [sp, #48]
	ldr	x26, [sp, #24]
L146620:
	mov	x0, x24
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	subs	w19, w19, #1
	b.ne	L146620
	mov	x0, x23
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2998272
	ldr	x22, [x8, #3936]  // sel addObject:
	mov	x0, x24
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x1, [x8, #2560]  // sel colors
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #1840]  // sel isEqualToArray:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w25, #0, L1466c0
	adrp	x8, #2998272
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x0, x26
	mov	x2, x24
	bl	imp_objc_msgSend
L1466c0:
	adrp	x19, #3067904
	ldr	x0, [x19, #592]
	adrp	x8, #2998272
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, #592]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w20, #0, L1467b0
	adrp	x8, #3022848
	ldr	x0, [x8, #2896]
	adrp	x8, #3002368
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #2456]  // sel isLowPowerModeEnabled
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w22, #0, L1467b0
	add	x0, sp, #192
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #17920
	movk	w1, #9155, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2646016
	ldr	x8, [x8, #768]
	str	x8, [sp, #88]
	adrp	x8, #1155072
	ldr	d0, [x8, #1600]
	str	d0, [sp, #96]
	adr	x8, #1380
	nop
	adrp	x9, #2646016
	add	x9, x9, #2176
	stp	x8, x9, [sp, #104]
	add	x8, sp, #88
	add	x22, x8, #32
	add	x1, sp, #192
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #2646016
	ldr	x1, [x1, #808]
	add	x2, sp, #88
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #192
	bl	imp_objc_destroyWeak
L1467b0:
	adrp	x19, #3067904
	ldr	x8, [x19, #600]
	ldr	x25, [sp, #32]
	cbnz	x8, L14685c
	adrp	x8, #3022848
	ldr	x0, [x8, #2976]
	adrp	x8, #3014656
	ldr	x1, [x8, #2424]  // sel timerWithTimeInterval:repeats:block:
	adrp	x3, #2723840
	add	x3, x3, #1024
	adrp	x8, #1159168
	ldr	d0, [x8, #280]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #600]
	str	x0, [x19, #600]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #600]
	adrp	x8, #3002368
	ldr	x1, [x8, #840]  // sel setTolerance:
	adrp	x8, #1155072
	ldr	d0, [x8, #1624]
	bl	imp_objc_msgSend
	adrp	x8, #3022848
	ldr	x0, [x8, #3584]
	adrp	x8, #3006464
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #600]
	adrp	x8, #2646016
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3014656
	ldr	x1, [x8, #2432]  // sel addTimer:forMode:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L14685c:
	mov	x0, x24
	bl	imp_objc_release
L146864:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x19, [sp, #40]
	b	L1461a4
L14687c:
	bl	imp___stack_chk_fail

// @function 146880   
sub_146880:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_146978
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x21, sp, #48
	stp	xzr, x21, [sp, #48]
	adrp	x8, #1155072
	ldr	d0, [x8, #2280]
	str	d0, [sp, #64]
	strb	wzr, [sp, #72]
	adrp	x8, #2998272
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2646016
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1155072
	ldr	d0, [x8, #1600]
	adr	x8, #456
	nop
	adrp	x9, #2723840
	add	x9, x9, #976
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x21, [sp, #40]
	adrp	x8, #3014656
	ldr	x1, [x8, #2416]  // sel enumerateSubstringsInRange:options:usingBlock:
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, #0
	mov	w4, #2
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	ldrb	w21, [x8, #24]
	add	x0, sp, #48
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret
	mov	x19, x0
	add	x0, sp, #48
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 146978   
sub_146978:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2998272
	ldr	x21, [x8, #3600]  // sel text
	nop
	ldr	x20, [x8, #2832]
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1469fc
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3022848
	ldr	x0, [x8, #2632]
	adrp	x8, #2998272
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L146a94
	mov	x0, x21
	bl	imp_objc_release
L1469fc:
	adrp	x8, #3002368
	ldr	x21, [x8, #1656]  // sel attributedText
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L146a8c
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3022848
	ldr	x0, [x8, #3120]
	adrp	x8, #2998272
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L146a84
	adrp	x8, #3002368
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L146a94
L146a84:
	mov	x0, x20
	bl	imp_objc_release
L146a8c:
	adrp	x21, #2740224  // str ""
	add	x21, x21, #2368
L146a94:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 146ab0   
sub_146ab0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x6
	mov	x20, x0
	mov	x0, x1
	bl	sub_146af0
	cbz	w0, L146ae4
	ldr	x8, [x20, #32]
	ldr	x8, [x8, #8]
	mov	w9, #1
	strb	w9, [x8, #24]
	strb	w9, [x19]
L146ae4:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 146af0   
sub_146af0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	mov	x23, #0
	adrp	x8, #2998272
	ldr	x20, [x8, #2944]  // sel length
	adrp	x8, #3006464
	ldr	x21, [x8, #600]  // sel characterAtIndex:
	mov	w27, #-9728
	mov	w28, #-8592
	mov	w26, #11008
L146b34:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L146bf4
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	lsr	w8, w0, #10
	add	x24, x23, #1
	cmp	w8, #54
	b.ne	L146ba4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.hs	L146ba4
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	add	w8, w0, w22, lsl #10
	mov	w9, #9216
	movk	w9, #64672, lsl #16
	add	w22, w8, w9
	add	x24, x23, #2
L146ba4:
	mov	w25, #1
	lsr	w8, w22, #12
	cmp	w8, #30
	b.hi	L146bf8
	add	w8, w22, w27
	cmp	w8, #448
	b.lo	L146bf8
	add	w8, w22, w28
	mov	w25, #1
	cmp	w8, #112
	b.lo	L146bf8
	cmp	w22, #174
	b.eq	L146bf8
	cmp	w22, #169
	b.eq	L146bf8
	and	w8, w22, #0xffffff00
	mov	x23, x24
	cmp	w8, w26
	b.ne	L146b34
	b	L146bf8
L146bf4:
	mov	w25, #0
L146bf8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 146c20   
sub_146c20:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3022848
	ldr	x19, [x8, #2568]
	adrp	x8, #2998272
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L146ca8
	adrp	x8, #3002368
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L146cac
L146ca8:
	mov	w20, #1
L146cac:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 146cc8   
sub_146cc8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L146d84
	adrp	x8, #3043328
	ldr	x1, [x8, #2872]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L146d88
	adrp	x8, #3002368
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #2822144  // str "cld.sheen"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x23, L146d88
	mov	x0, x19
	bl	sub_146da8
	b	L146d88
L146d84:
	mov	x20, #0
L146d88:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 146da8   
sub_146da8:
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
	sub	sp, sp, #528
	adrp	x8, #2646016
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x1, [x8, #2872]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L146e50
	adrp	x8, #3002368
	ldr	x21, [x8, #1280]  // sel window
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L146e48
	adrp	x8, #3002368
	ldr	x27, [x8, #1464]  // sel isHidden
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L146ea8
L146e48:
	mov	x0, x22
L146e4c:
	bl	imp_objc_release
L146e50:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2646016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L147e08
	add	sp, sp, #528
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
L146ea8:
	adrp	x8, #3002368
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1155072
	ldr	d0, [x8, #1648]
	fcmp	d8, d0
	b.mi	L146e50
	adrp	x8, #2998272
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3002368
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIntersectsRect
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L146e50
	adrp	x25, #3022848
	ldr	x0, [x25, #2856]
	adrp	x8, #3002368
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2856]
	adrp	x8, #3002368
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	adrp	x8, #3022848
	ldr	x21, [x8, #2632]
	mov	x0, x19
	bl	sub_146978
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3002368
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	d8, d3, [sp, #8]
	str	x23, [sp]
	adrp	x2, #2822144  // str "%@|%.0fx%.0f"
	add	x2, x2, #2656
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x28, #3039232
	ldr	x1, [x28, #2912]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3039232
	ldr	x1, [x8, #2920]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, #2
	b.lt	L147090
	cbnz	w21, L1479ec
L147090:
	str	x24, [sp, #152]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	w23, #0
	fmov	d0, #4.00000000
	fcmp	d2, d0
	b.mi	L147978
	mov	v9.16b, v3.16b
	fcmp	d3, d0
	b.mi	L147978
	mov	v8.16b, v2.16b
	fmul	d0, d2, d9
	adrp	x8, #1531904
	ldr	d1, [x8, #1288]
	fcmp	d0, d1
	b.gt	L147978
	str	x26, [sp, #136]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	str	w0, [sp, #112]
	adrp	x8, #2994176
	ldr	x28, [x8, #3160]  // sel setHidden:
	str	x21, [sp, #160]
	mov	x0, x21
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x24
	str	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #1536]  // sel backgroundColor
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, L147160
	mov	x0, x25
	bl	imp_CGColorRetain
L147160:
	mov	x0, x24
	mov	x23, x24
	ldr	x24, [sp, #144]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2994176
	ldr	x26, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3018752
	ldr	x0, [x8, #2936]
	adrp	x8, #2998272
	ldr	x1, [x8, #704]  // sel preferredFormat
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #720]  // sel setOpaque:
	str	x1, [sp, #96]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2998272
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	str	x1, [sp, #88]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	str	x21, [sp, #128]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #2641920
	ldr	x8, [x8, #760]
	str	x8, [sp, #176]
	adrp	x8, #1150976
	ldr	d12, [x8, #1776]
	str	d12, [sp, #184]
	adr	x8, #9132
	nop
	adrp	x9, #2646016
	add	x9, x9, #80
	stp	x8, x9, [sp, #192]
	str	x23, [sp, #120]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #208]
	adrp	x8, #2998272
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #176
	mov	x0, x27
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	cbz	x25, L1472a8
	mov	x0, x25
	bl	imp_CGColorRelease
L1472a8:
	ldr	x0, [sp, #160]
	mov	x1, x28
	ldr	w2, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	adrp	x8, #2998272
	ldr	x23, [x8, #2136]  // sel CGImage
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1473b8
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	str	x23, [sp, #112]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	add	x26, sp, #256
	add	x0, sp, #256
	mov	w1, #32
	mov	w2, #8
	mov	w3, #8
	mov	w4, #32
	mov	x5, #0
	mov	w6, #7
	bl	imp_CGBitmapContextCreate
	adrp	x28, #3039232
	cbz	x0, L1473d0
	mov	x23, x0
	mov	x8, #4629700416936869888
	fmov	d2, x8
	fmov	d3, #8.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x25
	bl	imp_CGContextDrawImage
	mov	x0, x23
	bl	imp_CGContextRelease
	mov	x10, #0
	mov	w8, #0
	mov	w9, #0
L147378:
	ldrb	w11, [x26, x10]
	cmp	w11, #24
	cinc	w9, w9, hi
	cmp	w11, #230
	cinc	w8, w8, hi
	add	x10, x10, #1
	cmp	x10, #256
	b.ne	L147378
	mov	w23, #0
	adrp	x25, #3018752
	ldr	x24, [sp, #120]
	cbz	w9, L14769c
	cmp	w8, #204
	ldr	x26, [sp, #136]
	b.ls	L1473d8
	b	L14795c
L1473b8:
	mov	w23, #0
	ldr	x26, [sp, #136]
	adrp	x25, #3018752
	adrp	x28, #3039232
	ldr	x24, [sp, #120]
	b	L14795c
L1473d0:
	ldr	x26, [sp, #136]
	ldr	x24, [sp, #120]
L1473d8:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3018752
	ldr	x0, [x8, #2656]
	adrp	x8, #2994176
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x28, #2998272
	tbz	w0, #0, L147688
	mov	x0, x23
	bl	imp_objc_retain
	adrp	x8, #2998272
	ldr	x1, [x8, #1656]  // sel attributedText
	str	x0, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2994176
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x28, [sp, #72]
	cbz	x0, L1476a4
	str	x23, [sp, #64]
	adrp	x8, #3018752
	ldr	x0, [x8, #2784]
	adrp	x8, #2994176
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2641920
	ldr	x8, [x8, #768]
	str	x8, [sp, #216]
	adrp	x8, #1150976
	ldr	d0, [x8, #1600]
	str	d0, [sp, #224]
	adr	x8, #8588
	nop
	adrp	x9, #2719744
	add	x9, x9, #1104
	stp	x8, x9, [sp, #232]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #248]
	adrp	x8, #3010560
	ldr	x1, [x8, #2416]  // sel enumerateSubstringsInRange:options:usingBlock:
	add	x5, sp, #216
	mov	x0, x25
	mov	x2, #0
	mov	x3, x21
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2994176
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L1476bc
	stp	x23, x27, [sp, #48]
	ldr	x23, [sp, #120]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #3022848
	ldr	x0, [x8, #176]
	bl	imp_objc_alloc
	adrp	x8, #3010560
	ldr	x1, [x8, #2472]  // sel initWithAttributedString:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3022848
	ldr	x0, [x8, #184]
	adrp	x8, #2994176
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #3022848
	ldr	x0, [x8, #192]
	bl	imp_objc_alloc
	adrp	x8, #2998272
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #2480]  // sel setLineFragmentPadding:
	fmov	d13, xzr
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #2488]  // sel numberOfLines
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #2496]  // sel setMaximumNumberOfLines:
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #2504]  // sel lineBreakMode
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #2512]  // sel addTextContainer:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #2520]  // sel addLayoutManager:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #2528]  // sel usedRectForTextContainer:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v2.16b
	fsub	d0, d8, d3
	fmov	d15, #0.50000000
	fmul	d14, d0, d15
	adrp	x8, #3010560
	ldr	x21, [x8, #1760]  // sel textAlignment
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	stp	x26, x25, [sp, #32]
	b.ne	L1476d0
	fsub	d0, d9, d11
	fmul	d0, d0, d15
	fsub	d13, d0, d10
	adrp	x23, #3018752
	ldp	x1, x26, [sp, #80]
	adrp	x8, #3018752
	b	L1476f8
L147688:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x21, [sp, #160]
	b	L14785c
L14769c:
	ldr	x26, [sp, #136]
	b	L14795c
L1476a4:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x21, [sp, #160]
	adrp	x28, #2998272
	b	L14784c
L1476bc:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x28, #2998272
	b	L147834
L1476d0:
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	adrp	x23, #3018752
	ldp	x1, x26, [sp, #80]
	adrp	x8, #3018752
	b.ne	L1476f8
	fsub	d0, d9, d11
	fsub	d13, d0, d10
L1476f8:
	ldr	x0, [x8, #2936]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #96]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	ldr	x1, [x8, #1968]  // sel scale
	ldr	x28, [sp, #56]
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2944]
	bl	imp_objc_alloc
	mov	x1, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2641920
	ldr	x8, [x8, #760]
	str	x8, [sp, #256]
	str	d12, [sp, #264]
	adr	x8, #8048
	nop
	adrp	x9, #2719744
	add	x9, x9, #1152
	stp	x8, x9, [sp, #272]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #288]
	stp	d9, d8, [sp, #320]
	ldr	x23, [sp, #48]
	mov	x0, x23
	bl	imp_objc_retain
	ldr	x25, [sp, #32]
	stp	x0, x25, [sp, #296]
	str	x27, [sp, #312]
	stp	d13, d14, [sp, #336]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #256
	mov	x0, x26
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x27
	mov	x27, x28
	adrp	x28, #2998272
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x26, [sp, #136]
L147834:
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x21, [sp, #160]
	ldr	x23, [sp, #64]
L14784c:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L14785c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_autorelease
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2998272
	ldr	x1, [x8, #4040]  // sel mask
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1478b0
	mov	x0, x23
	bl	imp_objc_retain
	b	L1478c8
L1478b0:
	adrp	x8, #3018752
	ldr	x0, [x8, #3496]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1478c8:
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #160]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x1, [x28, #1968]
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	w23, #1
	adrp	x25, #3018752
	adrp	x28, #3039232
L14795c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x21, [sp, #160]
L147978:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3039232
	ldr	x1, [x8, #2920]
	tbz	w23, #0, L147d48
	mov	x0, x24
	mov	x2, x26
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	ldr	x21, [x28, #2912]
	adrp	x8, #3018752
	ldr	x0, [x8, #2576]
	ldr	x8, [sp, #152]
	add	x2, x8, #1
	adrp	x8, #2998272
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
L1479ec:
	adrp	x8, #2998272
	ldr	x1, [x8, #4040]  // sel mask
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L147d58
	adrp	x8, #2998272
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fmax	d9, d2, d0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	adrp	x8, #1150976
	ldr	d0, [x8, #1672]
	fmul	d0, d9, d0
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fmaxnm	d9, d0, d1
	fmov	d11, #3.00000000
	fmul	d2, d9, d11
	adrp	x8, #3002368
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x1, [x8, #400]  // sel setAnchorPoint:
	fmov	d10, #0.50000000
	fmov	d0, xzr
	mov	x0, x23
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	fneg	d9, d9
	fmul	d1, d8, d10
	adrp	x8, #3006464
	ldr	x1, [x8, #3648]  // sel setPosition:
	mov	x0, x23
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2856]
	adrp	x8, #2998272
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #3039232
	ldr	x1, [x8, #2864]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2998272
	ldr	x21, [x8, #648]  // sel doubleValue
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1150976
	ldr	d0, [x8, #1880]
	fcmp	d8, d0
	fcsel	d8, d8, d11, gt
	adrp	x8, #2998272
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #2818048  // str "cld.sheen"
	add	x2, x2, #2528
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x25, #3018752
	ldr	x0, [x25, #3480]
	adrp	x8, #2994176
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L147be4
	adrp	x8, #3002368
	ldr	x1, [x8, #720]  // sel duration
	mov	x0, x22
	bl	imp_objc_msgSend
	fabd	d0, d0, d8
	adrp	x8, #1150976
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.pl	L147be4
	adrp	x8, #3010560
	ldr	x1, [x8, #776]  // sel fromValue
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d10, d9
	b.eq	L147df0
L147be4:
	ldr	x0, [x25, #3480]
	adrp	x8, #2998272
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2801664  // str "position.x"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x25, #3018752
	ldr	x0, [x25, #2576]
	adrp	x8, #2994176
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x25, #2576]
	adrp	x8, #2994176
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3002368
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3002368
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x0, [x8, #3704]
	adrp	x8, #2641920
	ldr	x8, [x8, #1000]
	ldr	x2, [x8]
	adrp	x8, #3002368
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3002368
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x0, [x8, #2568]
	adrp	x8, #2994176
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	cbz	w0, L147d6c
	fmov	s0, #20.00000000
	fmov	s1, #30.00000000
	b	L147d78
L147d48:
	mov	x0, x24
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
L147d58:
	ldr	x0, [x25, #2856]
	adrp	x8, #2998272
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	b	L147e00
L147d6c:
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
L147d78:
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #3002368
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3002368
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2818048  // str "cld.sheen"
	add	x3, x3, #2528
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #1624]  // sel setShouldRasterize:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L147df0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L147e00:
	mov	x0, x26
	b	L146e4c
L147e08:
	bl	imp___stack_chk_fail

// @function 147e0c   
sub_147e0c:
	sub	sp, sp, #272
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	adrp	x8, #2641920
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, #3018752
	ldr	x0, [x8, #2896]
	adrp	x8, #2998272
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #2456]  // sel isLowPowerModeEnabled
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w20, #0, L147f34
	adrp	x0, #2736128  // str "nick.shimmer"
	add	x0, x0, #832
	bl	sub_146c20
	cbz	w0, L147f34
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3063808
	ldr	x0, [x8, #592]
	adrp	x8, #2998272
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2994176
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L147f2c
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
L147ed8:
	mov	x23, #0
L147edc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L147ef4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L147ef4:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_146da8
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	L147edc
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L147ed8
L147f2c:
	mov	x0, x19
	bl	imp_objc_release
L147f34:
	ldur	x8, [x29, #-56]
	adrp	x9, #2641920
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L147f64
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	add	sp, sp, #272
	ret
L147f64:
	bl	imp___stack_chk_fail

// @function 147f68   
sub_147f68:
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
	sub	sp, sp, #624
	mov	x19, x1
	adrp	x8, #2641920
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x0, [x8, #2744]
	adrp	x8, #2994176
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1480b0
	adrp	x25, #3039232
	ldr	x1, [x25, #2880]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2990080
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L148068
	adrp	x0, #2732032  // str "nick.particles"
	add	x0, x0, #864
	bl	sub_146c20
	cbz	w0, L148068
	adrp	x8, #3014656
	ldr	x0, [x8, #2896]
	adrp	x8, #2994176
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #2456]  // sel isLowPowerModeEnabled
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L148104
L148068:
	cbz	x23, L148090
	adrp	x8, #2998272
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x1, [x25, #2880]
	mov	x0, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L148090:
	adrp	x8, #3035136
	ldr	x1, [x8, #2888]
	mov	x0, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1480a8:
	mov	x0, x23
	bl	imp_objc_release
L1480b0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-152]
	adrp	x9, #2637824
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14886c
	add	sp, sp, #624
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
L148104:
	stp	x24, x22, [sp, #48]
	str	x23, [sp, #64]
	add	x19, sp, #208
	adrp	x8, #3014656
	ldr	x0, [x8, #2784]
	adrp	x8, #2990080
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	movi	v0.16b, #0
	stp	q0, q0, [x19, #64]
	stp	q0, q0, [x19, #96]
	str	x21, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	add	x3, sp, #472
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	str	x28, [sp, #88]
	cbz	x0, L1482ac
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	str	x8, [sp, #96]
L148184:
	mov	x20, #0
	adrp	x8, #2994176
	ldr	x25, [x8, #2464]  // sel bid
	nop
	ldr	x28, [x8, #2672]
	nop
	ldr	x27, [x8, #2712]
	nop
	ldr	x26, [x8, #352]
	adrp	x8, #2990080
	ldr	x19, [x8, #3936]  // sel addObject:
L1481b0:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #96]
	cmp	x8, x9
	b.eq	L1481cc
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L1481cc:
	ldr	x8, [sp, #280]
	ldr	x23, [x8, x20, lsl #3]
	adrp	x8, #3014656
	ldr	x24, [x8, #2632]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	adrp	x8, #2732032  // str ""
	add	x8, x8, #2368
	csel	x8, x8, x0, eq
	stp	x21, x8, [sp, #8]
	str	x22, [sp]
	mov	x0, x24
	mov	x1, x26
	adrp	x2, #2813952  // str "%@:%x:%@"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #104]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x8, [sp, #112]
	cmp	x20, x8
	b.lo	L1481b0
	add	x2, sp, #272
	add	x3, sp, #472
	ldp	x1, x28, [sp, #80]
	mov	x0, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	cbnz	x0, L148184
L1482ac:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2990080
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2793472  // str ","
	add	x2, x2, #352
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldp	x22, x23, [sp, #56]
	cbnz	x23, L1483b8
	adrp	x8, #3014656
	ldr	x0, [x8, #3184]
	adrp	x8, #2990080
	ldr	x19, [x8, #2984]  // sel layer
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2813952  // str "cld.particles"
	add	x2, x2, #2592
	bl	imp_objc_msgSend
	adrp	x8, #2637824
	ldr	x8, [x8, #864]
	ldr	x2, [x8]
	adrp	x8, #2994176
	ldr	x1, [x8, #2016]  // sel setEmitterShape:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2637824
	ldr	x8, [x8, #872]
	ldr	x2, [x8]
	adrp	x8, #2994176
	ldr	x1, [x8, #2024]  // sel setEmitterMode:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2637824
	ldr	x8, [x8, #880]
	ldr	x2, [x8]
	adrp	x8, #2994176
	ldr	x1, [x8, #2032]  // sel setRenderMode:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #216]  // sel insertSublayer:atIndex:
	mov	x2, x23
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3035136
	ldr	x1, [x8, #2880]
	mov	x0, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1483b8:
	adrp	x19, #3014656
	ldr	x0, [x19, #2856]
	adrp	x8, #2994176
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #2994176
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #2990080
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2994176
	ldr	x1, [x8, #2096]  // sel setEmitterPosition:
	mov	x0, x23
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fmaxnm	d0, d10, d1
	adrp	x8, #1146880
	ldr	d2, [x8, #1624]
	fmul	d2, d11, d2
	fmaxnm	d1, d2, d1
	adrp	x8, #2994176
	ldr	x1, [x8, #2104]  // sel setEmitterSize:
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #2994176
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x21, #3035136
	ldr	x1, [x21, #2888]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [sp, #48]
	tbnz	w20, #0, L148854
	stp	x23, x26, [sp, #64]
	ldr	x1, [x21, #2888]
	mov	w19, #3
	mov	x0, x22
	mov	x2, x26
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3014656
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #3
	csel	x20, x0, x19, lo
	cbz	x20, L1485e0
	mov	x21, #0
	adrp	x8, #2990080
	ldr	x25, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2994176
	ldr	x19, [x8, #2672]  // sel c1
	adrp	x8, #2990080
	ldr	x26, [x8, #3936]  // sel addObject:
	fmov	d8, #18.00000000
L148540:
	mov	x0, x28
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	v0.16b, v8.16b
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	sub_148a98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_1488a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #112]
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x20, x21
	b.ne	L148540
L1485e0:
	str	x20, [sp, #96]
	movi	v0.16b, #0
	add	x8, sp, #208
	str	q0, [x8, #48]
	stp	q0, q0, [sp, #224]
	str	q0, [sp, #208]
	ldr	x0, [sp, #112]
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #208
	add	x3, sp, #344
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x25, [sp, #48]
	cbz	x0, L1486b8
	mov	x19, x0
	ldr	x8, [sp, #224]
	ldr	x22, [x8]
	adrp	x23, #2994176
	adrp	x8, #1146880
	ldr	d8, [x8, #1672]
L148638:
	mov	x24, #0
	ldr	x20, [x23, #2072]
L148640:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L148658
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L148658:
	ldr	x8, [sp, #216]
	ldr	x21, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	ucvtf	d0, x8
	fdiv	d0, d8, d0
	fcvt	s0, d0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x19
	b.lo	L148640
	add	x2, sp, #208
	add	x3, sp, #344
	mov	x0, x27
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L148638
L1486b8:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2994176
	ldr	x1, [x8, #2048]  // sel setEmitterCells:
	ldr	x19, [sp, #64]
	mov	x0, x19
	mov	x2, x27
	bl	imp_objc_msgSend
	add	x0, sp, #200
	mov	x1, x19
	bl	imp_objc_initWeak
	add	x0, sp, #192
	ldr	x1, [sp, #56]
	bl	imp_objc_initWeak
	ldr	x8, [sp, #96]
	cbz	x8, L148834
	mov	x24, #0
	adrp	x8, #2990080
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #112]
	adrp	x8, #2994176
	ldr	x25, [x8, #2712]  // sel imageURL
	adrp	x8, #2990080
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #80]
	add	x8, sp, #120
	add	x26, x8, #48
	add	x21, x8, #56
	adrp	x8, #1146880
	ldr	d8, [x8, #1600]
	adr	x23, #1268
	nop
	adrp	x22, #2715648
	add	x22, x22, #1056
L148740:
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #112]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L14881c
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2637824
	ldr	x8, [x8, #768]
	str	x8, [sp, #120]
	str	d8, [sp, #128]
	stp	x23, x22, [sp, #136]
	add	x1, sp, #200
	mov	x0, x26
	bl	imp_objc_copyWeak
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	str	x0, [sp, #152]
	add	x1, sp, #192
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x24, [sp, #184]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #160]
	add	x1, sp, #120
	mov	x0, x19
	bl	sub_13ca54
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
L14881c:
	mov	x0, x28
	bl	imp_objc_release
	add	x24, x24, #1
	ldr	x8, [sp, #96]
	cmp	x8, x24
	b.ne	L148740
L148834:
	add	x0, sp, #192
	bl	imp_objc_destroyWeak
	add	x0, sp, #200
	bl	imp_objc_destroyWeak
	mov	x0, x27
	bl	imp_objc_release
	ldp	x22, x23, [sp, #56]
	ldr	x26, [sp, #72]
L148854:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x21, [sp, #40]
	b	L1480a8
L14886c:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x26
	bl	imp_objc_destroyWeak
	b	L14888c
	mov	x19, x0
L14888c:
	add	x0, sp, #192
	bl	imp_objc_destroyWeak
	add	x0, sp, #200
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1488a8   
sub_1488a8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	adrp	x8, #3014656
	ldr	x19, [x8, #3192]
	adrp	x8, #2994176
	ldr	x21, [x8, #2128]  // sel emitterCell
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2994176
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2072]  // sel setBirthRate:
	adrp	x8, #1527808
	ldr	s0, [x8, #1304]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2088]  // sel setLifetime:
	fmov	s0, #2.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #2560]  // sel setLifetimeRange:
	fmov	s0, #0.50000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2080]  // sel setVelocity:
	fmov	d0, #11.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2160]  // sel setVelocityRange:
	fmov	d0, #5.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2168]  // sel setEmissionLongitude:
	adrp	x8, #1146880
	ldr	d0, [x8, #1704]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2176]  // sel setEmissionRange:
	adrp	x8, #1527808
	ldr	d0, [x8, #1296]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2184]  // sel setYAcceleration:
	fmov	d0, #-3.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #712]  // sel setScale:
	adrp	x8, #1146880
	ldr	d0, [x8, #3448]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2192]  // sel setScaleRange:
	adrp	x8, #1146880
	ldr	d0, [x8, #2976]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3006464
	ldr	x1, [x8, #2568]  // sel setScaleSpeed:
	adrp	x8, #1523712
	ldr	d0, [x8, #1560]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2216]  // sel setAlphaSpeed:
	fmov	s0, #-0.50000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2200]  // sel setSpin:
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2208]  // sel setSpinRange:
	adrp	x8, #1146880
	ldr	d0, [x8, #1984]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 148a98   
sub_148a98:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3014656
	ldr	x0, [x8, #2936]
	adrp	x8, #2994176
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x0, [x8, #2696]
	ubfx	w8, w21, #16, #8
	ucvtf	d0, w8
	adrp	x8, #1146880
	ldr	d2, [x8, #3168]
	fdiv	d0, d0, d2
	ubfx	w8, w21, #8, #8
	ucvtf	d1, w8
	fdiv	d1, d1, d2
	and	w8, w21, #0xff
	ucvtf	d3, w8
	adrp	x8, #2994176
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fdiv	d2, d3, d2
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3014656
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2994176
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	fmov	d0, #18.00000000
	mov	v1.16b, v0.16b
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2637824
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1146880
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #3372
	nop
	adrp	x9, #2641920
	add	x9, x9, #976
	stp	x8, x9, [sp, #24]
	stp	x20, x21, [sp, #40]
	mov	x8, #4625759767262920704
	str	x8, [sp, #56]
	adrp	x8, #2994176
	ldr	x23, [x8, #744]  // sel imageWithActions:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #8
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 148c24   
sub_148c24:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x21, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x19, L148e1c
	cbz	x20, L148e1c
	ldr	x23, [x21, #32]
	add	x0, x21, #56
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3035136
	ldr	x1, [x8, #2888]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L148e0c
	ldr	x27, [x21, #64]
	adrp	x8, #3006464
	ldr	x23, [x8, #2440]  // sel emitterCells
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x27, x26
	b.hs	L148e1c
	adrp	x8, #3002368
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x21, #40]
	adrp	x8, #2994176
	ldr	x1, [x8, #2672]  // sel c1
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x24
	bl	sub_148a98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_1488a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x2, [x21, #64]
	adrp	x8, #2990080
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #2448]  // sel birthRate
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2072]  // sel setBirthRate:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x3, [x21, #64]
	adrp	x8, #2994176
	ldr	x1, [x8, #3848]  // sel setObject:atIndexedSubscript:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #2048]  // sel setEmitterCells:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	b	L148e10
L148e0c:
	mov	x0, x24
L148e10:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L148e1c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 148e44   
sub_148e44:
	sub	sp, sp, #416
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x2
	mov	x23, x1
	adrp	x8, #2637824
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3014656
	ldr	x0, [x8, #2744]
	adrp	x8, #2990080
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2990080
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L148ffc
	adrp	x28, #3035136
	ldr	x1, [x28, #2896]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	ccmp	w23, #0, #4, ne
	b.eq	L148fac
	adrp	x8, #2990080
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L148fac
	adrp	x0, #2732032  // str "nick.particles"
	add	x0, x0, #864
	bl	sub_146c20
	cbz	w0, L148fac
	adrp	x8, #3014656
	ldr	x0, [x8, #2896]
	adrp	x8, #2994176
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #2456]  // sel isLowPowerModeEnabled
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbnz	w27, L148fac
	adrp	x8, #2990080
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fcmp	d2, d0
	b.le	L148fac
	str	x26, [sp, #72]
	cbz	x21, L14904c
	adrp	x8, #2990080
	ldr	x27, [x8, #2984]  // sel layer
	b	L1490ec
L148fac:
	cbz	x21, L148fd4
	adrp	x8, #2998272
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x1, [x28, #2896]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L148fd4:
	adrp	x8, #3035136
	ldr	x1, [x8, #2904]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L148fec:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L148ffc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2633728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1495c4
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	add	sp, sp, #416
	ret
L14904c:
	adrp	x8, #3010560
	ldr	x0, [x8, #3184]
	adrp	x8, #2985984
	ldr	x27, [x8, #2984]  // sel layer
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2809856  // str "cld.nickParticles"
	add	x2, x2, #2624
	bl	imp_objc_msgSend
	adrp	x8, #2633728
	ldr	x8, [x8, #848]
	ldr	x2, [x8]
	adrp	x8, #2990080
	ldr	x1, [x8, #2016]  // sel setEmitterShape:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2633728
	ldr	x8, [x8, #856]
	ldr	x2, [x8]
	adrp	x8, #2990080
	ldr	x1, [x8, #2024]  // sel setEmitterMode:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2633728
	ldr	x8, [x8, #880]
	ldr	x2, [x8]
	adrp	x8, #2990080
	ldr	x1, [x8, #2032]  // sel setRenderMode:
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x1, [x28, #2896]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1490ec:
	adrp	x8, #2994176
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cmp	x28, x26
	b.eq	L14918c
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #3376]  // sel insertSublayer:above:
	mov	x0, x26
	mov	x2, x21
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L14918c:
	adrp	x27, #3010560
	ldr	x0, [x27, #2856]
	adrp	x8, #2990080
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x27, #2856]
	adrp	x8, #2990080
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #2990080
	ldr	x26, [x8, #1824]  // sel sizeThatFits:
	adrp	x8, #2985984
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v10.16b, v9.16b
	cbz	w0, L14920c
	mov	x8, #9218868437227405311
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	fcmp	d9, d0
	fcsel	d10, d9, d0, mi
L14920c:
	adrp	x8, #2990080
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2985984
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x22, [sp, #16]
	cbz	w0, L149280
	adrp	x8, #3002368
	ldr	x1, [x8, #1760]  // sel textAlignment
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L1495b4
	cmp	x0, #1
	b.ne	L149280
	fmov	d0, #0.50000000
	fmul	d0, d9, d0
	b	L149288
L149280:
	fmov	d0, #0.50000000
	fmul	d0, d10, d0
L149288:
	adrp	x8, #1142784
	ldr	d1, [x8, #1632]
	fmul	d1, d8, d1
	adrp	x8, #2990080
	ldr	x1, [x8, #2096]  // sel setEmitterPosition:
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fmaxnm	d0, d10, d0
	adrp	x8, #2990080
	ldr	x1, [x8, #2104]  // sel setEmitterSize:
	fmov	d1, #1.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [x27, #2856]
	adrp	x8, #2990080
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2985984
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2789376  // str ","
	add	x2, x2, #352
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x22, #3031040
	ldr	x1, [x22, #2904]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w25, #0, L1495a4
	ldr	x1, [x22, #2904]
	mov	w22, #3
	mov	x0, x19
	str	x26, [sp, #8]
	mov	x2, x26
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3010560
	ldr	x0, [x8, #2784]
	adrp	x8, #2985984
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #3
	csel	x22, x0, x22, lo
	cbz	x22, L1494ac
	mov	x26, #0
	adrp	x8, #2985984
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2998272
	ldr	x8, [x8, #472]  // sel unsignedIntValue
	stp	x8, x9, [sp, #56]
	adrp	x8, #2990080
	ldr	x9, [x8, #712]  // sel setScale:
	nop
	ldr	x8, [x8, #2192]
	stp	x8, x9, [sp, #40]
	adrp	x8, #2990080
	ldr	x9, [x8, #2080]  // sel setVelocity:
	nop
	ldr	x8, [x8, #2088]
	stp	x8, x9, [sp, #24]
	adrp	x8, #1142784
	ldr	d8, [x8, #1664]
	nop
	ldr	d9, [x8, #1712]
	nop
	ldr	s10, [x8, #2048]
	adrp	x8, #2985984
	fmov	d11, #9.00000000
	ldr	x24, [x8, #3936]
L1493ec:
	mov	x0, x20
	ldr	x1, [sp, #64]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, #0
	bl	sub_148a98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_1488a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #48]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #40]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #32]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #24]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #72]
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x22, x26
	b.ne	L1493ec
L1494ac:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14957c
	mov	x26, x0
	ldr	x8, [sp, #96]
	ldr	x25, [x8]
	adrp	x8, #1146880
	ldr	d8, [x8, #568]
L1494f8:
	mov	x22, #0
	adrp	x8, #2990080
	ldr	x27, [x8, #2072]  // sel setBirthRate:
L149504:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L14951c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L14951c:
	ldr	x8, [sp, #88]
	ldr	x28, [x8, x22, lsl #3]
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	ucvtf	d0, x8
	fdiv	d0, d8, d0
	fcvt	s0, d0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x22, x26
	b.lo	L149504
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x24
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1494f8
L14957c:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2990080
	ldr	x1, [x8, #2048]  // sel setEmitterCells:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x26, [sp, #8]
L1495a4:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x22, [sp, #16]
	b	L148fec
L1495b4:
	fmov	d0, #-0.50000000
	fmul	d0, d10, d0
	fadd	d0, d9, d0
	b	L149288
L1495c4:
	bl	imp___stack_chk_fail

// @function 1495c8   
sub_1495c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	ldr	x20, [x0, #32]
	adrp	x8, #2985984
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #2224]  // sel CGContext
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2998272
	ldr	x1, [x8, #3784]  // sel renderInContext:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 149650   
sub_149650:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x3
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	sub_146af0
	cbz	w0, L1496cc
	ldr	x21, [x21, #32]
	adrp	x8, #3010560
	ldr	x0, [x8, #3360]
	adrp	x8, #3002368
	ldr	x1, [x8, #2464]  // sel valueWithRange:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1496cc:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1496dc   
sub_1496dc:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x0
	adrp	x8, #2633728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x19, #32]
	ldp	d2, d3, [x19, #64]
	adrp	x8, #2990080
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #2224]  // sel CGContext
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	w1, #16
	bl	imp_CGContextSetBlendMode
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2985984
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L149858
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	fmov	d8, #-1.50000000
L1497a0:
	mov	x20, #0
	adrp	x8, #3002368
	ldr	x24, [x8, #2536]  // sel rangeValue
	nop
	ldr	x25, [x8, #2544]
	nop
	ldr	x26, [x8, #2552]
L1497bc:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1497d4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1497d4:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x20, lsl #3]
	ldr	x27, [x19, #48]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x3, x1
	mov	x0, x27
	mov	x1, x25
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x3, x1
	ldp	x0, x4, [x19, #48]
	mov	x1, x26
	bl	imp_objc_msgSend
	ldp	d4, d5, [x19, #80]
	bl	imp_CGRectOffset
	mov	v4.16b, v8.16b
	mov	v5.16b, v8.16b
	bl	imp_CGRectInset
	bl	imp_UIRectFill
	add	x20, x20, #1
	cmp	x20, x23
	b.lo	L1497bc
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1497a0
L149858:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2633728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1498a4
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L1498a4:
	bl	imp___stack_chk_fail

// @function 1498a8   
sub_1498a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	cbz	x0, L1498e4
	adrp	x8, #3002368
	ldr	x1, [x8, #552]  // sel renderingMode
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x0, [x19, #32]
	cmp	x8, #1
	b.ne	L149934
	bl	imp_objc_retain
	b	L149950
L1498e4:
	ldr	x0, [x19, #40]
	adrp	x8, #2990080
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	adrp	x8, #3010560
	ldr	x0, [x8, #3200]
	adrp	x8, #2990080
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #5.00000000
	fmov	d2, #8.00000000
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	b	L1499ac
L149934:
	ldr	x2, [x19, #40]
	adrp	x8, #3002368
	ldr	x1, [x8, #304]  // sel imageWithTintColor:renderingMode:
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L149950:
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	ldr	d4, [x19, #48]
	fmov	d2, #1.00000000
	fmaxnm	d3, d0, d2
	fdiv	d3, d4, d3
	fmaxnm	d2, d1, d2
	fdiv	d2, d4, d2
	fcmp	d3, d2
	fcsel	d3, d3, d2, mi
	fmul	d2, d0, d3
	fmul	d3, d1, d3
	fsub	d0, d4, d2
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fsub	d4, d4, d3
	fmul	d1, d4, d1
	adrp	x8, #2990080
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x0, x20
	bl	imp_objc_msgSend
L1499ac:
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 149a08   
sub_149a08:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	sub_3df60
	tbz	w0, #0, L149a48
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L149a48:
	adrp	x26, #3010560
	ldr	x0, [x26, #2616]
	adrp	x8, #2985984
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2711552
	nop
	ldr	x23, [x8, #568]
	adrp	x27, #3010560
	ldr	x0, [x27, #2984]
	adrp	x8, #2990080
	ldr	x20, [x8, #848]  // sel mainQueue
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2985984
	ldr	x21, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x25, #2711552
	add	x25, x25, #1184
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	x3, #0
	mov	x4, x24
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x27, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2752512  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x0, x22
	mov	x1, x21
	mov	x3, #0
	mov	x4, x23
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2699264
	nop
	ldr	x22, [x8, #160]
	ldr	x0, [x27, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x5, #2711552
	add	x5, x5, #1216
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 149bd4   
sub_149bd4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3031040
	ldr	x9, [x8, #2928]
	add	x9, x9, #1
	str	x9, [x8, #2928]
	adrp	x0, #3055616
	add	x0, x0, #616
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L149c70
	adrp	x8, #3031040
	ldr	x1, [x8, #2936]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	sub_149ce4
L149c70:
	bl	imp_CACurrentMediaTime
	adrp	x8, #3055616
	ldr	d1, [x8, #608]
	fsub	d1, d0, d1
	adrp	x9, #1142784
	ldr	d2, [x9, #1624]
	fcmp	d1, d2
	b.mi	L149c98
	str	d0, [x8, #608]
	bl	sub_14bb64
L149c98:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L149cdc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L149c98
	cmp	w1, #1
	b.ne	L149cdc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L149c70
L149cdc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 149ce4   
sub_149ce4:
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
	sub	sp, sp, #1456
	adrp	x8, #2633728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	v8.16b, v0.16b
	adrp	x19, #3031040
	ldr	x1, [x19, #2944]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x20, #2985984
	cbnz	x0, L149d88
	adrp	x8, #3010560
	ldr	x0, [x8, #2576]
	ldr	x1, [x20, #2744]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x19, #2944]
	mov	x0, x25
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L149d88:
	adrp	x8, #2990080
	ldr	x23, [x8, #648]  // sel doubleValue
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	adrp	x19, #3031040
	ldr	x1, [x19, #2936]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L149df4
	fsub	d9, d8, d9
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	fmov	d1, #1.50000000
	fcmp	d9, d1
	adrp	x8, #1142784
	ldr	d1, [x8, #1648]
	fmov	d2, #0.25000000
	fcsel	d1, d1, d2, mi
	fcmp	d0, d1
	b.mi	L14bb04
L149df4:
	str	x21, [sp, #144]
	ldr	x19, [x19, #2936]
	adrp	x8, #3010560
	ldr	x0, [x8, #2576]
	ldr	x20, [x20, #2744]
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, L14a034
	adrp	x1, #2740224  // str "user"
	add	x1, x1, #1920
	mov	x0, x25
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x21, [sp, #144]
	cbz	x0, L14bb00
	str	x0, [sp, #120]
	adrp	x8, #2994176
	ldr	x1, [x8, #2416]  // sel isViewLoaded
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	w0, L14bafc
	str	x22, [sp, #112]
	adrp	x8, #2985984
	ldr	x19, [x8, #3176]  // sel view
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L14a040
	str	x23, [sp, #48]
	adrp	x0, #3055616
	add	x0, x0, #616
	mov	x1, x25
	bl	imp_objc_storeWeak
	adrp	x8, #3010560
	ldr	x0, [x8, #2928]
	adrp	x8, #2985984
	ldr	x27, [x8, #2720]  // sel shared
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #2640]  // sel noteViewedUser:
	ldr	x22, [sp, #120]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_14de70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #2736128  // str "userID"
	add	x1, x1, #1760
	mov	x0, x22
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #1904]  // sel description
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x28, #2985984
	adrp	x26, #3010560
	adrp	x8, #3010560
	adrp	x21, #2985984
	adrp	x24, #2985984
	adrp	x9, #2727936  // str ""
	add	x9, x9, #2368
	str	x22, [sp, #104]
	cbz	x23, L14a04c
	adrp	x8, #3031040
	ldr	x21, [x8, #2952]
	cmp	x22, #0
	csel	x8, x9, x22, eq
	str	x8, [sp, #1280]
	str	x23, [sp, #256]
	str	x23, [sp, #1288]
	adrp	x8, #3010560
	ldr	x0, [x8, #2576]
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #1296]
	ldr	x0, [x26, #2592]
	ldr	x1, [x28, #2768]
	add	x2, sp, #1280
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #2960]
	mov	x0, x25
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	str	xzr, [sp, #64]
	b	L14a2b0
L14a034:
	mov	x0, #0
	ldr	x21, [sp, #144]
	b	L14bb00
L14a040:
	ldr	x22, [sp, #112]
	ldr	x21, [sp, #144]
	b	L14bafc
L14a04c:
	mov	x26, x23
	ldr	x0, [x8, #2568]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x21, #2784]
	adrp	x2, #2723840  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L14a18c
	adrp	x8, #3026944
	ldr	x1, [x8, #2952]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x24, #3520]
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L14a184
	adrp	x8, #2981888
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x22
	mov	x22, x0
	cmp	x8, #0
	adrp	x9, #2723840  // str ""
	add	x9, x9, #2368
	csel	x2, x9, x8, eq
	adrp	x8, #2985984
	ldr	x1, [x8, #904]  // sel isEqual:
	bl	imp_objc_msgSend
	tbz	w0, #0, L14a17c
	mov	x0, x20
	mov	x1, x21
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	fsub	d8, d8, d0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #8.00000000
	fcmp	d8, d0
	b.pl	L14a184
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L14a18c
	str	xzr, [sp, #64]
	str	x21, [sp, #256]
	b	L14a2b0
L14a17c:
	mov	x0, x22
	bl	imp_objc_release
L14a184:
	mov	x0, x20
	bl	imp_objc_release
L14a18c:
	adrp	x22, #3026944
	ldr	x1, [x22, #2960]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x20, #14
	b.gt	L14a2a4
	ldr	x21, [x22, #2960]
	adrp	x8, #3006464
	ldr	x0, [x8, #2576]
	add	x2, x20, #1
	adrp	x8, #2985984
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w8, #1
	str	x8, [sp, #64]
	mov	x0, x25
	mov	x1, x21
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #1304
	mov	x1, x25
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #51712
	movk	w1, #15258, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2629632
	ldr	x8, [x8, #768]
	str	x8, [sp, #648]
	adrp	x8, #1138688
	ldr	d0, [x8, #1600]
	str	d0, [sp, #656]
	adr	x8, #15596
	nop
	adrp	x9, #2629632
	add	x9, x9, #2176
	str	x8, [sp, #664]
	str	x9, [sp, #672]
	add	x8, sp, #648
	add	x21, x8, #32
	add	x1, sp, #1304
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x1, #2629632
	ldr	x1, [x1, #808]
	add	x2, sp, #648
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #1304
	bl	imp_objc_destroyWeak
	str	xzr, [sp, #256]
	b	L14a2b0
L14a2a4:
	str	xzr, [sp, #256]
	mov	w8, #1
	str	x8, [sp, #64]
L14a2b0:
	adrp	x1, #2756608  // str "nickname"
	add	x1, x1, #3136
	ldr	x21, [sp, #120]
	mov	x0, x21
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3006464
	ldr	x0, [x8, #2928]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2008]  // sel usernameFromUser:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x21, #3006464
	ldr	x0, [x21, #2784]
	adrp	x8, #2981888
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3006464
	ldr	x0, [x8, #3368]
	adrp	x8, #2985984
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2981888
	ldr	x1, [x8, #3008]  // sel bounds
	str	x0, [sp, #216]
	str	x1, [sp, #312]
	bl	imp_objc_msgSend
	adrp	x8, #1138688
	ldr	d0, [x8, #1624]
	fmul	d8, d3, d0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #224]
	adrp	x0, #2805760  // str "TTKProfileAvatarContainerView"
	add	x0, x0, #2816
	bl	imp_NSClassFromString
	str	x0, [sp, #304]
	ldr	x0, [x21, #2784]
	adrp	x8, #2985984
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x19, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	xzr, [sp, #272]
	mov	x21, #0
	mov	w19, #0
	ldr	x8, [x24, #3520]
	str	x8, [sp, #176]
	adrp	x8, #2981888
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #320]
	adrp	x8, #1138688
	ldr	d9, [x8, #1856]
	adrp	x24, #3006464
	stp	x27, x25, [sp, #80]
	str	x22, [sp, #136]
L14a408:
	mov	x0, x20
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	lsr	x8, x21, #4
	cmp	x8, #374
	b.hi	L14a6a0
	cbz	x0, L14a6a0
	str	w19, [sp, #232]
	adrp	x8, #3006464
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x8, sp, #448
	movi	v0.16b, #0
	stp	q0, q0, [x8, #240]
	stp	q0, q0, [x8, #272]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #688
	add	x3, sp, #1304
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14a670
	ldr	x8, [sp, #704]
	ldr	x19, [x8]
	str	x27, [sp, #248]
L14a484:
	str	x21, [sp, #240]
	mov	x23, #0
	adrp	x8, #2985984
	ldr	x21, [x8, #1464]  // sel isHidden
	nop
	ldr	x28, [x8, #1472]
	adrp	x8, #2981888
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x9, [x8, #2936]
	adrp	x8, #2985984
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x9, [sp, #328]
	adrp	x8, #2981888
	ldr	x9, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #264]
	adrp	x8, #2985984
	ldr	x8, [x8, #1304]  // sel subviews
	stp	x8, x9, [sp, #288]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
	adrp	x8, #2985984
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #280]
L14a4ec:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L14a504
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L14a504:
	ldr	x8, [sp, #696]
	ldr	x26, [x8, x23, lsl #3]
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14a640
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.mi	L14a640
	ldr	x0, [x24, #3288]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14a640
	mov	x0, x26
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #328]
	mov	x2, #0
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fcmp	d0, d8
	b.gt	L14a640
	mov	x27, x22
	mov	x22, x25
	mov	x0, x26
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x25, L14a5bc
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #264]
	mov	x2, x26
	bl	imp_objc_msgSend
L14a5bc:
	ldr	x8, [sp, #304]
	mov	x25, x22
	cbz	x8, L14a5fc
	ldr	x8, [sp, #272]
	mov	x22, x27
	ldr	x27, [sp, #248]
	cbnz	x8, L14a60c
	mov	x0, x26
	ldr	x1, [sp, #336]
	ldr	x2, [sp, #304]
	bl	imp_objc_msgSend
	cbz	w0, L14a608
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	str	x0, [sp, #272]
	b	L14a60c
L14a5fc:
	mov	x22, x27
	ldr	x27, [sp, #248]
	b	L14a60c
L14a608:
	str	xzr, [sp, #272]
L14a60c:
	mov	x0, x26
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #280]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x24, #3006464
L14a640:
	add	x23, x23, #1
	cmp	x20, x23
	b.ne	L14a4ec
	ldr	x21, [sp, #240]
	add	x21, x20, x21
	add	x2, sp, #688
	add	x3, sp, #1304
	mov	x0, x27
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L14a484
L14a670:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	w19, [sp, #232]
	add	w19, w19, #1
	mov	x20, x25
	cmp	w19, #40
	ldr	x22, [sp, #136]
	adrp	x28, #2981888
	b.ne	L14a408
	b	L14a6a4
L14a6a0:
	mov	x25, x20
L14a6a4:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x20, [sp, #208]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x1, #2732032  // str "userID"
	add	x1, x1, #1760
	ldr	x0, [sp, #120]
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x19, [sp, #72]
	mov	x0, x19
	mov	x1, x21
	bl	sub_df620
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3006464
	ldr	x0, [x8, #2632]
	adrp	x8, #2981888
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L14a774
	mov	x0, x22
	bl	sub_14dfe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L14a778
L14a774:
	mov	x0, #0
L14a778:
	adrp	x19, #3006464
	str	x0, [sp, #232]
	adrp	x8, #3006464
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	movi	v0.16b, #0
	add	x8, sp, #448
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	ldr	x0, [sp, #224]
	bl	imp_objc_retain
	add	x2, sp, #576
	add	x3, sp, #1152
	str	x0, [sp, #224]
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #280]
	cbz	x0, L14abd8
	str	xzr, [sp, #160]
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	str	x8, [sp, #248]
L14a7e4:
	mov	x23, #0
	adrp	x8, #2981888
	ldr	x9, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	nop
	ldr	x8, [x8, #3688]
	stp	x8, x9, [sp, #264]
	adrp	x8, #2981888
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #328]
	ldr	x8, [x28, #2768]
	str	x8, [sp, #240]
	adrp	x8, #2981888
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #2985984
	ldr	x8, [x8, #520]  // sel hasPrefix:
	stp	x8, x9, [sp, #208]
	adrp	x8, #2981888
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #192]
	adrp	x8, #2985984
	ldr	x8, [x8, #3560]  // sel normalizeUsername:
	str	x8, [sp, #168]
L14a83c:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	ldr	x9, [sp, #248]
	cmp	x8, x9
	b.eq	L14a858
	ldr	x0, [sp, #224]
	bl	imp_objc_enumerationMutation
L14a858:
	ldr	x8, [sp, #584]
	ldr	x22, [x8, x23, lsl #3]
	mov	x0, x22
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3006464
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #264]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	cbz	x0, L14ab98
	stp	x22, x23, [sp, #296]
	mov	x0, x28
	bl	sub_14dfe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	add	x8, sp, #448
	movi	v0.16b, #0
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	adrp	x8, #2805760  // str "\u2026"
	add	x8, x8, #2688
	str	x8, [sp, #1008]
	adrp	x8, #2805760  // str "..."
	add	x8, x8, #2720
	str	x8, [sp, #1016]
	ldr	x0, [x19, #2592]
	add	x2, sp, #1008
	ldr	x1, [sp, #240]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #512
	add	x3, sp, #1024
	str	x0, [sp, #336]
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14aa2c
	mov	x20, x0
	mov	x21, #0
	ldr	x8, [sp, #528]
	ldr	x19, [x8]
L14a954:
	mov	x23, #0
	adrp	x8, #2985984
	ldr	x25, [x8, #528]  // sel hasSuffix:
	nop
	ldr	x27, [x8, #624]
L14a968:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L14a980
	ldr	x0, [sp, #336]
	bl	imp_objc_enumerationMutation
L14a980:
	ldr	x8, [sp, #520]
	ldr	x24, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L14a9fc
	mov	x0, x28
	ldr	x26, [sp, #328]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	sub	x2, x22, x0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_14dfe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x21, x24
L14a9fc:
	add	x23, x23, #1
	cmp	x23, x20
	b.lo	L14a968
	add	x2, sp, #512
	add	x3, sp, #1024
	ldr	x0, [sp, #336]
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L14a954
	b	L14aa30
L14aa2c:
	mov	x21, #0
L14aa30:
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x19, [sp, #232]
	mov	x0, x19
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	ldr	x25, [sp, #288]
	cbz	x0, L14ab04
	mov	x0, x25
	ldr	x1, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14aaec
	mov	x0, x25
	ldr	x1, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L14aaa4
	mov	x0, x25
	ldr	x22, [sp, #328]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x8, x20, x0
	cmp	x8, #3
	b.lo	L14aaec
L14aaa4:
	mov	x0, x21
	ldr	x22, [sp, #328]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #4
	mov	w8, #4
	csel	x8, x0, x8, lo
	cmp	x20, x8
	b.lo	L14ab04
	mov	x0, x19
	ldr	x1, [sp, #208]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L14ab04
L14aaec:
	ldp	x0, x1, [sp, #184]
	ldr	x2, [sp, #296]
	bl	imp_objc_msgSend
	adrp	x19, #3006464
	ldr	x23, [sp, #304]
	b	L14ab88
L14ab04:
	ldr	x8, [sp, #200]
	ldp	x24, x23, [sp, #296]
	cbz	x8, L14ab84
	mov	x0, x28
	ldr	x1, [sp, #208]
	adrp	x2, #2732032  // str "@"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	adrp	x19, #3006464
	cbz	w0, L14ab88
	adrp	x8, #3006464
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #168]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #216]
	ldr	x2, [sp, #200]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L14ab88
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	str	x20, [sp, #160]
	b	L14ab88
L14ab84:
	adrp	x19, #3006464
L14ab88:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L14ab98:
	mov	x0, x28
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x8, [sp, #280]
	cmp	x23, x8
	b.lo	L14a83c
	add	x2, sp, #576
	add	x3, sp, #1152
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #2981888
	str	x0, [sp, #280]
	cbnz	x0, L14a7e4
	b	L14abdc
L14abd8:
	str	xzr, [sp, #160]
L14abdc:
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	add	x8, sp, #448
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #448]
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	add	x2, sp, #448
	add	x3, sp, #880
	str	x0, [sp, #336]
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14ad1c
	mov	x20, x0
	ldr	x8, [sp, #464]
	ldr	x19, [x8]
	adrp	x28, #3026944
	adrp	x27, #3026944
L14ac2c:
	mov	x22, #0
	adrp	x8, #2981888
	ldr	x21, [x8, #2728]  // sel numberWithBool:
	nop
	ldr	x23, [x8, #3160]
L14ac40:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L14ac58
	ldr	x0, [sp, #336]
	bl	imp_objc_enumerationMutation
L14ac58:
	ldr	x8, [sp, #456]
	ldr	x24, [x8, x22, lsl #3]
	adrp	x8, #3026944
	ldr	x25, [x8, #2976]
	adrp	x8, #3006464
	ldr	x0, [x8, #2576]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	bl	imp_objc_release
	ldr	x1, [x28, #2984]
	mov	x0, x24
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x1, [x27, #3000]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #256]
	bl	sub_14e23c
	add	x22, x22, #1
	cmp	x22, x20
	b.lo	L14ac40
	add	x2, sp, #448
	add	x3, sp, #880
	ldr	x0, [sp, #336]
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L14ac2c
L14ad1c:
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	adrp	x24, #3026944
	ldp	x23, x25, [sp, #80]
	ldr	x22, [sp, #112]
	ldr	x27, [sp, #136]
	ldr	x28, [sp, #160]
	ldr	x8, [sp, #64]
	tbnz	w8, #0, L14b0b8
	cbz	x28, L14ad5c
	ldr	x0, [sp, #336]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cbz	x0, L14ad5c
	ldr	x1, [x24, #2968]
	b	L14b0c4
L14ad5c:
	adrp	x8, #3026944
	ldr	x1, [x8, #2992]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x26, #12
	b.ne	L14afd4
	str	x26, [sp, #328]
	adrp	x8, #3006464
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #416]
	ldr	x0, [sp, #224]
	bl	imp_objc_retain
	add	x2, sp, #384
	add	x3, sp, #752
	mov	x22, x0
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14aeec
	mov	x25, x0
	ldr	x8, [sp, #400]
	ldr	x19, [x8]
L14adf4:
	mov	x23, #0
	adrp	x8, #2985984
	ldr	x26, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #2981888
	ldr	x27, [x8, #3936]  // sel addObject:
L14ae08:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L14ae20
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L14ae20:
	ldr	x8, [sp, #392]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x21
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cmp	x0, #23
	b.hi	L14aec0
	adrp	x8, #3006464
	ldr	x20, [x8, #2632]
	mov	x0, x28
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stp	x24, x0, [sp]
	mov	x0, x20
	mov	x1, x26
	adrp	x2, #2805760  // str "%@'%@'"
	add	x2, x2, #2752
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L14aec0:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L14ae08
	add	x2, sp, #384
	add	x3, sp, #752
	mov	x0, x22
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L14adf4
L14aeec:
	ldr	x28, [sp, #160]
	cmp	x28, #0
	cset	w24, ne
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3006464
	ldr	x19, [x8, #2560]
	ldr	x0, [sp, #336]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2732032  // str " | "
	add	x2, x2, #1888
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x27, [sp, #136]
	stp	x27, x0, [sp, #24]
	ldr	x8, [sp, #200]
	stp	x24, x8, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2805760  // str "profile badges: nick=%lu handle=%d (@%@ / %@) texts=%@"
	add	x2, x2, #2784
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x19, [x8, #2992]
	adrp	x8, #3006464
	ldr	x0, [x8, #2576]
	adrp	x8, #2981888
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #13
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x25, [sp, #88]
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x22, [sp, #112]
	ldr	x23, [sp, #80]
	adrp	x24, #3026944
	ldr	x26, [sp, #328]
L14afd4:
	cmp	x26, #11
	b.gt	L14b0b8
	adrp	x8, #3026944
	ldr	x19, [x8, #2992]
	adrp	x8, #3006464
	ldr	x0, [x8, #2576]
	add	x2, x26, #1
	adrp	x8, #2985984
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #1304
	mov	x1, x25
	bl	imp_objc_initWeak
	cmp	x26, #6
	mov	w8, #25856
	movk	w8, #7629, lsl #16
	mov	w9, #46080
	movk	w9, #1220, lsl #16
	csel	x1, x9, x8, lt
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x8, [x8, #768]
	str	x8, [sp, #344]
	adrp	x8, #1134592
	ldr	d0, [x8, #1600]
	str	d0, [sp, #352]
	adr	x8, #17100
	nop
	adrp	x9, #2625536
	add	x9, x9, #2176
	stp	x8, x9, [sp, #360]
	add	x8, sp, #344
	add	x20, x8, #32
	add	x1, sp, #1304
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #2625536
	ldr	x1, [x1, #808]
	add	x2, sp, #344
	mov	x0, x19
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #1304
	bl	imp_objc_destroyWeak
L14b0b8:
	ldr	x1, [x24, #2968]
	ldr	x21, [sp, #144]
	cbz	x28, L14b244
L14b0c4:
	ldr	x8, [sp, #104]
	cmp	x8, #0
	adrp	x9, #2719744  // str ""
	add	x9, x9, #2368
	csel	x2, x9, x8, eq
	mov	x0, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3022848
	ldr	x19, [x8, #2976]
	adrp	x8, #3002368
	ldr	x0, [x8, #2576]
	adrp	x8, #2977792
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	sub_14f3a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	adrp	x8, #2981888
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x1, #2727936  // str "userID"
	add	x1, x1, #1760
	ldr	x0, [sp, #120]
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #256]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3002368
	ldr	x0, [x8, #2568]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2719744  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	w24, L14b234
	str	x26, [sp, #256]
	cbz	x21, L14b2dc
	bl	sub_23d1a8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L14b2e4
	ldr	x26, [sp, #256]
L14b234:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x23, x0
	b	L14ba28
L14b244:
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L14b2cc
	ldr	x8, [sp, #104]
	cmp	x8, #0
	adrp	x9, #2719744  // str ""
	add	x9, x9, #2368
	csel	x2, x9, x8, eq
	adrp	x8, #2977792
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14b2cc
	adrp	x8, #3022848
	ldr	x1, [x8, #3000]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x24, #2968]
	mov	x0, x25
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L14b2cc:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x26, [sp, #256]
	b	L14babc
L14b2dc:
	mov	x26, #0
	b	L14b458
L14b2e4:
	mov	x0, x21
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L14b458
	mov	x0, x26
	bl	sub_21bc08
	mov	x24, x0
	adrp	x8, #3006464
	ldr	x0, [x8, #152]
	adrp	x8, #2977792
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2727936  // str "_rec"
	add	x8, x8, #2880
	adrp	x9, #2801664  // str "_notrec"
	add	x9, x9, #2944
	cmp	w24, #0
	csel	x2, x9, x8, ne
	adrp	x8, #2994176
	ldr	x1, [x8, #1960]  // sel setBid:
	adrp	x8, #2801664  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x8, x8, #3008
	adrp	x9, #2801664  // str "\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0443\u0435\u043c\u044b\u0439"
	add	x9, x9, #2976
	csel	x23, x9, x8, ne
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2981888
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2801664  // str "reason"
	add	x2, x2, #3040
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x28, #3002368
	ldr	x0, [x28, #2632]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	str	x26, [sp, #328]
	str	x22, [sp, #304]
	cbz	w0, L14b468
	adrp	x2, #2801664  // str "reason"
	add	x2, x2, #3040
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3002368
	ldr	x0, [x8, #2736]
	adrp	x8, #2977792
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	mov	x0, x27
	mov	x27, x8
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L14b470
L14b458:
	ldr	x0, [sp, #256]
	bl	imp_objc_retain
	mov	x23, x0
	b	L14ba1c
L14b468:
	adrp	x27, #2719744  // str ""
	add	x27, x27, #2368
L14b470:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2977792
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x27
	str	x1, [sp, #296]
	bl	imp_objc_msgSend
	str	x27, [sp, #320]
	cbz	w24, L14b510
	mov	w26, #17722
	movk	w26, #255, lsl #16
	mov	w24, #7710
	movk	w24, #200, lsl #16
	cbz	x0, L14b58c
	mov	x23, x28
	ldr	x28, [x28, #2632]
	adrp	x0, #2801664  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u043f\u043b\u043e\u0445\u043e\u0439. \u041f\u0440\u0438\u0447\u0438\u043d\u0430: \u00ab%@\u00bb."
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x27, [sp]
	mov	x0, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #1968]  // sel setDesc:
	ldr	x27, [sp, #304]
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	b	L14b5c0
L14b510:
	mov	w26, #40948
	movk	w26, #111, lsl #16
	mov	w24, #54169
	movk	w24, #52, lsl #16
	cbz	x0, L14b5cc
	mov	x23, x28
	ldr	x28, [x28, #2632]
	adrp	x0, #2801664  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439. \u041f\u0440\u0438\u0447\u0438\u043d\u0430: \u00ab%@\u00bb."
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x27, [sp]
	mov	x0, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #1968]  // sel setDesc:
	ldr	x27, [sp, #304]
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	b	L14b600
L14b58c:
	adrp	x0, #2801664  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u043f\u043b\u043e\u0445\u043e\u0439."
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #1968]  // sel setDesc:
	ldr	x27, [sp, #304]
	mov	x0, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x28
L14b5c0:
	adrp	x28, #2727936  // str "minus.circle.fill"
	add	x28, x28, #3872
	b	L14b608
L14b5cc:
	adrp	x0, #2801664  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439."
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #1968]  // sel setDesc:
	ldr	x27, [sp, #304]
	mov	x0, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x28
L14b600:
	adrp	x28, #2732032  // str "checkmark.seal.fill"
	add	x28, x28, #0
L14b608:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2994176
	ldr	x1, [x8, #1976]  // sel setSymbol:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #1984]  // sel setC1:
	mov	x0, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #2994176
	ldr	x1, [x8, #1992]  // sel setC2:
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x2, #2777088  // str "byName"
	add	x2, x2, #384
	ldr	x26, [sp, #328]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x23, #2632]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L14b700
	adrp	x2, #2777088  // str "byName"
	add	x2, x2, #384
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x26
	mov	x26, x0
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	cbz	x0, L14b718
	adrp	x2, #2777088  // str "byName"
	add	x2, x2, #384
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2080]  // sel setGrantedBy:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L14b72c
L14b700:
	adrp	x8, #2994176
	ldr	x1, [x8, #2080]  // sel setGrantedBy:
	mov	x0, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L14b738
L14b718:
	adrp	x8, #2994176
	ldr	x1, [x8, #2080]  // sel setGrantedBy:
	mov	x0, x27
	mov	x2, #0
	bl	imp_objc_msgSend
L14b72c:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x26, [sp, #328]
L14b738:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #2723840  // str "at"
	add	x2, x2, #2720
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	ldr	x22, [sp, #48]
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L14b7fc
	adrp	x2, #2723840  // str "at"
	add	x2, x2, #2720
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1134592
	ldr	d0, [x8, #2424]
	fcmp	d12, d0
	b.le	L14b804
	adrp	x8, #3002368
	ldr	x0, [x8, #2872]
	adrp	x8, #2985984
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2088]  // sel setGrantedAt:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
L14b7fc:
	mov	x0, x23
	bl	imp_objc_release
L14b804:
	adrp	x8, #3006464
	ldr	x0, [x8, #160]
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #3536]  // sel setUid:
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #496]  // sel badges
	ldr	x28, [sp, #256]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x22, #2625536
	ldr	x22, [x22, #776]
	ldr	x8, [x22]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	adrp	x8, #2985984
	ldr	x25, [x8, #4072]  // sel arrayByAddingObject:
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2240]  // sel setBadges:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2994176
	ldr	x1, [x8, #2720]  // sel badgeIDs
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [x22]
	cmp	x0, #0
	csel	x26, x8, x0, eq
	adrp	x8, #2981888
	ldr	x1, [x8, #2464]  // sel bid
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x27
	mov	x27, x0
	mov	x0, x26
	ldr	x26, [sp, #328]
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2248]  // sel setBadgeIDs:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2990080
	ldr	x1, [x8, #488]  // sel hasNickColor
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2264]  // sel setHasNickColor:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #440]  // sel nickHex
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2272]  // sel setNickHex:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #456]  // sel nickHex2
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2280]  // sel setNickHex2:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #432]  // sel nickGradient
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2288]  // sel setNickGradient:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x1, [x8, #424]  // sel nickStops
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2994176
	ldr	x1, [x8, #2296]  // sel setNickStops:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x25, [sp, #88]
	ldr	x22, [sp, #112]
	ldr	x27, [sp, #136]
	ldr	x28, [sp, #160]
L14ba1c:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x26, [sp, #256]
L14ba28:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_autorelease
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x19
	bl	sub_14f4dc
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	mov	x8, #9218868437227405311
	fmov	d2, x8
	mov	x0, x25
	mov	x1, x19
	mov	v0.16b, v12.16b
	mov	x2, x23
	mov	x3, x28
	bl	sub_1508d4
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x21, [sp, #144]
L14babc:
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L14bafc:
	ldr	x0, [sp, #120]
L14bb00:
	bl	imp_objc_release
L14bb04:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-152]
	adrp	x9, #2625536
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14bb60
	add	sp, sp, #1456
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
L14bb60:
	bl	imp___stack_chk_fail

// @function 14bb64   
sub_14bb64:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #448
	adrp	x8, #2625536
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #3002368
	ldr	x0, [x8, #2568]
	adrp	x8, #2977792
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2719744  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L14c1e4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	adrp	x8, #3002368
	ldr	x0, [x8, #2992]
	adrp	x8, #2981888
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #960]  // sel windows
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2977792
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	sub	x3, x29, #240
	mov	x0, x24
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14c1dc
	mov	x25, x0
	str	xzr, [sp, #32]
	mov	x23, #0
	ldr	x8, [sp, #256]
	ldr	x26, [x8]
	adrp	x8, #1134592
	ldr	d8, [x8, #1856]
	adrp	x27, #2727936  // str "CLD"
	add	x27, x27, #768
	stp	x26, x24, [sp, #64]
L14bc78:
	mov	x19, #0
	adrp	x8, #2981888
	ldr	x21, [x8, #1464]  // sel isHidden
	nop
	ldr	x28, [x8, #1472]
	adrp	x8, #2977792
	ldr	x9, [x8, #2928]  // sel class
	adrp	x8, #2981888
	ldr	x8, [x8, #520]  // sel hasPrefix:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2981888
	ldr	x9, [x8, #1440]  // sel arrayWithObject:
	adrp	x8, #2977792
	ldr	x8, [x8, #3520]  // sel count
	stp	x8, x9, [sp, #88]
	adrp	x8, #2981888
	ldr	x8, [x8, #1448]  // sel lastObject
	str	x8, [sp, #144]
	stp	x28, x25, [sp, #104]
	str	x21, [sp, #176]
L14bcc8:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L14bce0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L14bce0:
	ldr	x8, [sp, #248]
	ldr	x20, [x8, x19, lsl #3]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14c164
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.mi	L14c164
	mov	x0, x20
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #128]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L14bd4c
	ldr	x21, [sp, #176]
	b	L14c164
L14bd4c:
	adrp	x8, #3002368
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	lsr	x8, x23, #6
	cmp	x8, #124
	ldr	x21, [sp, #176]
	b.hi	L14c144
	mov	w22, #7998
	ldr	x25, [sp, #144]
	cbz	x0, L14c144
	adrp	x8, #2981888
	ldr	x24, [x8, #1456]  // sel removeLastObject
	nop
	ldr	x27, [x8, #1472]
	adrp	x8, #2977792
	ldr	x9, [x8, #2928]  // sel class
	adrp	x8, #2981888
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x8, x9, [sp, #208]
	adrp	x8, #2977792
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #56]
	adrp	x8, #2985984
	ldr	x9, [x8, #848]  // sel setNeedsLayout
	adrp	x8, #2977792
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	stp	x9, x8, [sp, #184]
	adrp	x8, #2981888
	ldr	x9, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #152]
	adrp	x8, #2985984
	ldr	x8, [x8, #2016]  // sel unsignedIntegerValue
	str	x8, [sp, #120]
	adrp	x8, #2977792
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #80]
	adrp	x8, #2994176
	ldr	x8, [x8, #2728]  // sel uidForDisplayName:
	str	x8, [sp, #48]
	adrp	x8, #2977792
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #232]
	str	x24, [sp, #168]
	str	x27, [sp, #200]
L14be20:
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x20, x23, #1
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14c0b0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.mi	L14c0b0
	mov	x0, x28
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	ldr	x1, [sp, #208]
	adrp	x2, #2801664  // str "CommentItemView"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14bf14
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	adrp	x2, #2801664  // str "CommentUsernameView"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14bf14
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	adrp	x2, #2801664  // str "AuthorUserNameButton"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14bf14
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #56]
	adrp	x2, #2801664  // str "AWEPlayInteractionAuthorElement"
	add	x2, x2, #3296
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14bf14
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	adrp	x2, #2801664  // str "AWEIMMessageTitleView"
	add	x2, x2, #3328
	bl	imp_objc_msgSend
	tbnz	w0, #0, L14bf14
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	adrp	x2, #2801664  // str "CommentPanelCell"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	cbz	w0, L14bf20
L14bf14:
	mov	x0, x28
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
L14bf20:
	adrp	x8, #3002368
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	cbz	w0, L14c00c
	mov	x0, x28
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #3016]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14bfc8
	mov	x24, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #3024]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3022848
	ldr	x22, [x8, #2928]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, x22
	ldr	x25, [sp, #144]
	mov	w22, #7998
	b.eq	L14bfc8
	mov	x0, x27
	mov	w1, #0
	bl	sub_150d08
L14bfc8:
	mov	x0, x27
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #2984]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L14c038
	mov	x0, x27
	bl	sub_150fcc
	b	L14c08c
L14c00c:
	mov	x0, x28
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	ldr	x1, [sp, #152]
	mov	x2, x27
	bl	imp_objc_msgSend
	b	L14c09c
L14c038:
	mov	x0, x24
	ldr	x21, [sp, #80]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L14c08c
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #60
	ldr	x21, [sp, #176]
	b.hi	L14c090
	adrp	x8, #3018752
	ldr	x1, [x8, #2976]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14c0d8
	bl	imp_objc_release
	b	L14c090
L14c08c:
	ldr	x21, [sp, #176]
L14c090:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [sp, #168]
L14c09c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x27, [sp, #200]
L14c0b0:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cmp	x23, x22
	b.hi	L14c148
	mov	x23, x20
	cbnz	x0, L14be20
	b	L14c148
L14c0d8:
	adrp	x8, #2998272
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #48]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, L14c134
	mov	x0, x27
	mov	x1, x24
	bl	sub_151a94
	ldr	x8, [sp, #32]
	add	x8, x8, #1
	str	x8, [sp, #32]
L14c134:
	mov	w22, #7998
	ldr	x21, [sp, #176]
	ldr	x25, [sp, #144]
	b	L14c090
L14c144:
	mov	x20, x23
L14c148:
	mov	x0, x26
	bl	imp_objc_release
	mov	x23, x20
	ldp	x26, x24, [sp, #64]
	ldp	x28, x25, [sp, #104]
	adrp	x27, #2723840  // str "CLD"
	add	x27, x27, #768
L14c164:
	add	x19, x19, #1
	cmp	x19, x25
	b.lo	L14bcc8
	add	x2, sp, #240
	sub	x3, x29, #240
	mov	x0, x24
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L14bc78
	mov	x0, x24
	bl	imp_objc_release
	ldr	x11, [sp, #32]
	cbz	x11, L14c1e4
	adrp	x8, #3043328
	ldr	w9, [x8, #896]
	add	w10, w9, #1
	str	w10, [x8, #896]
	cmp	w9, #7
	b.gt	L14c1e4
	adrp	x8, #2998272
	ldr	x0, [x8, #2560]
	adrp	x8, #2973696
	ldr	x1, [x8, #2712]  // sel log:
	stp	x11, x23, [sp]
	adrp	x2, #2797568  // str "badges: %lu name(s) on screen decorated late (%lu views looked at)"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	b	L14c1e4
L14c1dc:
	mov	x0, x24
	bl	imp_objc_release
L14c1e4:
	ldur	x8, [x29, #-112]
	adrp	x9, #2621440
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14c220
	add	sp, sp, #448
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L14c220:
	bl	imp___stack_chk_fail

// @function 14c224   
sub_14c224:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3018752
	ldr	x9, [x8, #2928]
	add	x9, x9, #1
	str	x9, [x8, #2928]
	adrp	x8, #3043328
	ldrb	w9, [x8, #624]
	tbz	w9, #0, L14c250
	ldp	x29, x30, [sp], #16
	ret
L14c250:
	mov	w9, #1
	strb	w9, [x8, #624]
	mov	x0, #0
	mov	w1, #41728
	movk	w1, #4577, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2621440
	ldr	x1, [x1, #808]
	adrp	x2, #2699264
	add	x2, x2, #1248
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 14c280   
sub_14c280:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3043328
	strb	wzr, [x8, #624]
	bl	sub_14bb64
	ldp	x29, x30, [sp], #16
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp], #16
	b	imp_objc_end_catch

// @function 14c2a8   
sub_14c2a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L14c2d0
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L14c2d0:
	adrp	x0, #2433024
	add	x0, x0, #3652
	bl	imp_objc_getClass
	adrp	x8, #2977792
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #968
	nop
	adrp	x3, #3043328
	add	x3, x3, #632
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3417
	bl	imp_objc_getClass
	adr	x2, #1608
	nop
	adrp	x3, #3043328
	add	x3, x3, #640
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3465
	bl	imp_objc_getClass
	adr	x2, #1636
	nop
	adrp	x3, #3043328
	add	x3, x3, #648
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3482
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x21, [x8, #2576]  // sel layoutNameLabel
	adr	x2, #1940
	nop
	adrp	x3, #3043328
	add	x3, x3, #656
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #1980
	nop
	adrp	x3, #3043328
	add	x3, x3, #664
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3502
	bl	imp_objc_getClass
	mov	x20, x0
	adr	x2, #2036
	nop
	adrp	x3, #3043328
	add	x3, x3, #672
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #2076
	nop
	adrp	x3, #3043328
	add	x3, x3, #680
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3525
	bl	imp_objc_getClass
	adr	x2, #2136
	nop
	adrp	x3, #3043328
	add	x3, x3, #688
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3547
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #96]  // sel updateWithModel:
	adr	x2, #2688
	nop
	adrp	x3, #3043328
	add	x3, x3, #696
	bl	imp_MSHookMessageEx
	adrp	x8, #2990080
	ldr	x1, [x8, #2584]  // sel updateAuthorLabel
	adr	x2, #2760
	nop
	adrp	x3, #3043328
	add	x3, x3, #704
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3579
	bl	imp_objc_getClass
	adr	x2, #2788
	nop
	adrp	x3, #3043328
	add	x3, x3, #712
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2039808
	add	x0, x0, #2249
	bl	imp_objc_getClass
	adrp	x8, #2977792
	ldr	x20, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #2808
	nop
	adrp	x3, #3043328
	add	x3, x3, #720
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2039808
	add	x0, x0, #2278
	bl	imp_objc_getClass
	adr	x2, #2836
	nop
	adrp	x3, #3043328
	add	x3, x3, #728
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2428928
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #3192]  // sel setText:
	adr	x2, #2852
	nop
	adrp	x3, #3043328
	add	x3, x3, #736
	bl	imp_MSHookMessageEx
	adrp	x8, #2981888
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	adr	x2, #2992
	nop
	adrp	x3, #3043328
	add	x3, x3, #744
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2990080
	ldr	x1, [x8, #2592]  // sel drawTextInRect:
	adr	x2, #3236
	nop
	adrp	x3, #3043328
	add	x3, x3, #752
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adr	x2, #3732
	nop
	adrp	x3, #3043328
	add	x3, x3, #760
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2973696
	ldr	x1, [x8, #3072]  // sel setTextColor:
	adr	x2, #3956
	nop
	adrp	x3, #3043328
	add	x3, x3, #768
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2977792
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #4440
	nop
	adrp	x3, #3043328
	add	x3, x3, #776
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3618
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #2600]  // sel setAvatarThumb:
	adr	x2, #4544
	nop
	adrp	x3, #3043328
	add	x3, x3, #784
	bl	imp_MSHookMessageEx
	adrp	x8, #2990080
	ldr	x1, [x8, #2608]  // sel setNickname:
	adr	x2, #4680
	nop
	adrp	x3, #3043328
	add	x3, x3, #792
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2990080
	ldr	x1, [x8, #2616]  // sel setUserID:
	adr	x2, #4980
	nop
	adrp	x3, #3043328
	add	x3, x3, #800
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2039808
	add	x0, x0, #1704
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #2624]  // sel prepareForReuse
	adr	x2, #5240
	nop
	adrp	x3, #3043328
	add	x3, x3, #808
	bl	imp_MSHookMessageEx
	adrp	x8, #2990080
	ldr	x1, [x8, #2632]  // sel willDisplayChat:index:
	adr	x2, #5280
	nop
	adrp	x3, #3043328
	add	x3, x3, #816
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adr	x2, #5412
	nop
	adrp	x3, #3043328
	add	x3, x3, #824
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2433024
	add	x0, x0, #2610
	bl	imp_objc_getClass
	adrp	x8, #2977792
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #5432
	nop
	adrp	x3, #3043328
	add	x3, x3, #832
	bl	imp_MSHookMessageEx
	adrp	x0, #2441216
	add	x0, x0, #3631
	bl	imp_objc_getClass
	adr	x2, #5944
	nop
	adrp	x3, #3043328
	add	x3, x3, #840
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function 14c6ac   
sub_14c6ac:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #632]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L14c704
	adrp	x1, #2801664  // str "usernameView"
	add	x1, x1, #96
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L14c708
L14c704:
	mov	x20, #0
L14c708:
	adrp	x8, #2998272
	ldr	x0, [x8, #2744]
	adrp	x8, #2973696
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L14c910
	cbz	x19, L14c794
	adrp	x1, #2785280  // str "comment"
	add	x1, x1, #3744
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14c794
	mov	x22, x0
	adrp	x1, #2785280  // str "author"
	add	x1, x1, #448
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L14c794
	mov	x0, x21
	bl	sub_14de70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L14c8b0
L14c794:
	adrp	x8, #2998272
	ldr	x0, [x8, #2568]
	adrp	x8, #2973696
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2715648  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L14c83c
	adrp	x8, #2998272
	ldr	x0, [x8, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x19, L14c848
	adrp	x1, #2785280  // str "avatarView"
	add	x1, x1, #480
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L14c84c
	adrp	x1, #2723840  // str "userID"
	add	x1, x1, #1760
	mov	x0, x23
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L14c850
L14c83c:
	mov	x21, #0
	mov	x22, #0
	b	L14c8b0
L14c848:
	mov	x23, #0
L14c84c:
	mov	x24, #0
L14c850:
	adrp	x8, #2977792
	ldr	x1, [x8, #1904]  // sel description
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #408]  // sel styleForUID:
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, #0
L14c8b0:
	adrp	x8, #3002368
	ldr	x0, [x8, #208]
	adrp	x8, #2973696
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #2760]  // sel setStyle:
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3018752
	ldr	x1, [x8, #3064]
	mov	x0, x20
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	sub_1540bc
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L14c910:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_end_catch

// @function 14c950   
sub_14c950:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #640]
	blr	x8
	mov	x0, x19
	bl	sub_1540bc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14c990   
sub_14c990:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #648]
	blr	x8
	adrp	x23, #3043328
	ldr	x8, [x23, #912]
	cbnz	x8, L14c9d4
	adrp	x0, #2801664  // str "_TtC17TikTokCommentImpl22TTKCommentUsernameView"
	add	x0, x0, #288
	bl	imp_NSClassFromString
	str	x0, [x23, #912]
L14c9d4:
	adrp	x24, #3043328
	ldr	x8, [x24, #920]
	cbnz	x8, L14c9f0
	adrp	x0, #2801664  // str "AWEPlayInteractionAuthorUserNameButton"
	add	x0, x0, #320
	bl	imp_NSClassFromString
	str	x0, [x24, #920]
L14c9f0:
	adrp	x8, #2977792
	ldr	x19, [x8, #1408]  // sel superview
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14cad0
	mov	x21, x0
	mov	w25, #0
	adrp	x8, #2973696
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
L14ca20:
	ldr	x2, [x23, #912]
	cbz	x2, L14ca44
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L14ca44
	mov	x0, x21
	bl	sub_1540bc
	b	L14cab0
L14ca44:
	ldr	x2, [x24, #920]
	cbz	x2, L14ca78
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L14ca78
	mov	x0, x21
	bl	sub_155ba8
	b	L14cab0
	cmp	w1, #1
	b.ne	L14cae8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L14ca78:
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	w25, #1
	b.hi	L14cab4
	add	w25, w25, #1
	mov	x21, x22
	cbnz	x22, L14ca20
	b	L14cab4
L14cab0:
	mov	x22, x21
L14cab4:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L14cad0:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L14cae8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14caf0   
sub_14caf0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #656]
	blr	x8
	mov	x0, x19
	bl	sub_1561b0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cb30   
sub_14cb30:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #664]
	blr	x8
	adrp	x8, #3018752
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L14cb78
	mov	x0, x19
	bl	sub_1561b0
L14cb78:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cb94   
sub_14cb94:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #672]
	blr	x8
	mov	x0, x19
	bl	sub_1561b0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cbd4   
sub_14cbd4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #680]
	blr	x8
	adrp	x8, #3018752
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L14cc1c
	mov	x0, x19
	bl	sub_1561b0
L14cc1c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cc38   
sub_14cc38:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #688]
	blr	x8
	cbz	x20, L14cc80
	adrp	x1, #2801664  // str "titleLabel"
	add	x1, x1, #416
	mov	x0, x20
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L14cc84
L14cc80:
	mov	x19, #0
L14cc84:
	adrp	x8, #2998272
	ldr	x0, [x8, #2656]
	adrp	x8, #2973696
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L14ce44
	cbz	x20, L14ccf4
	adrp	x1, #2797568  // str "viewModel"
	add	x1, x1, #3584
	mov	x0, x20
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14cdb8
	mov	x21, x0
	adrp	x1, #2801664  // str "avatarUser"
	add	x1, x1, #448
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
L14ccf4:
	cbz	x20, L14cdc0
L14ccf8:
	adrp	x24, #2998272
	ldr	x0, [x24, #2928]
	adrp	x8, #2973696
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2990080
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L14cdc4
	adrp	x8, #2998272
	ldr	x0, [x8, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2715648  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	cbz	w0, L14cdcc
	ldr	x0, [x24, #2928]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #408]  // sel styleForUID:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	b	L14cdd0
L14cdb8:
	mov	x20, #0
	cbnz	x20, L14ccf8
L14cdc0:
	mov	x21, #0
L14cdc4:
	mov	x22, #0
	b	L14cdd8
L14cdcc:
	mov	x22, #0
L14cdd0:
	mov	x0, x23
	bl	imp_objc_release
L14cdd8:
	adrp	x8, #3018752
	ldr	x23, [x8, #2976]
	adrp	x8, #2998272
	ldr	x0, [x8, #2576]
	adrp	x8, #2973696
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	sub_14e23c
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L14ce44:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	b	L14ce68
	b	L14ce68
	b	L14ce68
L14ce68:
	cmp	w1, #1
	b.ne	L14ce88
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_end_catch
L14ce88:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14ce90   
sub_14ce90:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #696]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x21
	bl	sub_1565b8
L14ced4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14ced4

// @function 14cef4   
sub_14cef4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #704]
	blr	x8
	mov	x0, x19
	bl	sub_1565b8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cf34   
sub_14cf34:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #712]
	blr	x8
	mov	x0, x19
	bl	sub_155ba8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cf74   
sub_14cf74:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #720]
	blr	x8
	mov	x0, x19
	bl	sub_149ce4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cfb4   
sub_14cfb4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3043328
	ldr	x8, [x8, #728]
	blr	x8
	mov	x0, x19
	bl	sub_149ce4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14cff4   
sub_14cff4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #736]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x21, #3039232
	ldr	w8, [x21, #928]
	cbnz	w8, L14d07c
	adrp	x8, #3039232
	ldrb	w8, [x8, #856]
	tbnz	w8, #0, L14d07c
	mov	w8, #1
	str	w8, [x21, #928]
	mov	x0, x20
	mov	x1, x19
	bl	sub_151a94
	mov	x0, x20
	mov	w1, #0
	bl	sub_150d08
	mov	x0, x20
	bl	sub_156800
L14d070:
	ldr	w8, [x21, #928]
	sub	w8, w8, #1
	str	w8, [x21, #928]
L14d07c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14d070

// @function 14d09c   
sub_14d09c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #744]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x22, #3039232
	ldr	w8, [x22, #928]
	cbnz	w8, L14d18c
	adrp	x8, #3039232
	ldrb	w8, [x8, #856]
	tbnz	w8, #0, L14d18c
	mov	w8, #1
	str	w8, [x22, #928]
	adrp	x8, #2994176
	ldr	x0, [x8, #3120]
	adrp	x8, #2969600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L14d14c
	adrp	x8, #2973696
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w23, #1
	b	L14d154
L14d14c:
	mov	w23, #0
	mov	x21, #0
L14d154:
	mov	x0, x20
	mov	x1, x21
	bl	sub_151a94
	cbz	w23, L14d16c
	mov	x0, x21
	bl	imp_objc_release
L14d16c:
	mov	x0, x20
	mov	w1, #0
	bl	sub_150d08
	mov	x0, x20
	bl	sub_156800
L14d180:
	ldr	w8, [x22, #928]
	sub	w8, w8, #1
	str	w8, [x22, #928]
L14d18c:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14d180

// @function 14d1b0   
sub_14d1b0:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2994176
	ldr	x0, [x8, #2968]
	adrp	x8, #2973696
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L14d354
	adrp	x8, #3039232
	ldrb	w8, [x8, #856]
	tbnz	w8, #0, L14d354
	adrp	x27, #3039232
	ldr	w8, [x27, #928]
	cbnz	w8, L14d354
	adrp	x8, #3014656
	ldr	x1, [x8, #3016]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x23, #3014656
	cbz	x0, L14d244
	bl	imp_objc_release
	b	L14d264
L14d244:
	ldr	x1, [x23, #2984]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L14d354
L14d264:
	ldr	w8, [x27, #928]
	add	w8, w8, #1
	str	w8, [x27, #928]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x23, #2984]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L14d324
	adrp	x8, #2994176
	ldr	x0, [x8, #2928]
	adrp	x8, #2969600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2711552  // str ""
	add	x8, x8, #2368
	cmp	x22, #0
	csel	x2, x8, x22, eq
	adrp	x8, #2985984
	ldr	x1, [x8, #2728]  // sel uidForDisplayName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w26, #0, L14d324
	mov	x0, x21
	mov	x1, x22
	bl	sub_151a94
L14d324:
	mov	x0, x21
	mov	w1, #0
	bl	sub_150d08
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L14d348:
	ldr	w8, [x27, #928]
	sub	w8, w8, #1
	str	w8, [x27, #928]
L14d354:
	adrp	x8, #3039232
	ldr	x2, [x8, #752]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	br	x2
	b	L14d39c
L14d39c:
	cmp	w1, #1
	b.ne	L14d3b0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14d348
L14d3b0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14d3b8   
sub_14d3b8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #760]
	blr	x8
	adrp	x21, #3039232
	ldr	w8, [x21, #928]
	cbnz	w8, L14d48c
	adrp	x8, #3039232
	ldrb	w8, [x8, #856]
	tbnz	w8, #0, L14d48c
	mov	w8, #1
	str	w8, [x21, #928]
	adrp	x8, #3014656
	ldr	x1, [x8, #2984]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L14d424
	mov	x0, x19
	bl	sub_150fcc
L14d424:
	mov	x0, x19
	mov	w1, #1
	bl	sub_150d08
	adrp	x8, #3014656
	ldr	x1, [x8, #3080]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #416]  // sel obj
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L14d478
	mov	x0, x20
	bl	sub_1540bc
L14d478:
	mov	x0, x20
	bl	imp_objc_release
L14d480:
	ldr	w8, [x21, #928]
	sub	w8, w8, #1
	str	w8, [x21, #928]
L14d48c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	b	L14d4a0
L14d4a0:
	cmp	w1, #1
	b.ne	L14d4b4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14d480
L14d4b4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14d4bc   
sub_14d4bc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #768]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #3039232
	ldrb	w8, [x8, #856]
	tbnz	w8, #0, L14d68c
	adrp	x23, #3039232
	ldr	w8, [x23, #928]
	cbnz	w8, L14d68c
	adrp	x8, #2994176
	ldr	x0, [x8, #2968]
	adrp	x8, #2973696
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L14d68c
	adrp	x8, #3014656
	ldr	x1, [x8, #3016]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L14d68c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2973696
	ldr	x21, [x8, #1408]  // sel superview
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2994176
	ldr	x0, [x8, #2848]
	adrp	x8, #2969600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L14d60c
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	w8, [x23, #928]
	add	w8, w8, #1
	str	w8, [x23, #928]
	cbz	x21, L14d624
	adrp	x8, #2973696
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	ldr	w8, [x23, #928]
	sub	w9, w8, #1
	str	w9, [x23, #928]
	cmp	x22, x20
	b.ne	L14d62c
	b	L14d67c
L14d60c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x21, #0
	ldr	w8, [x23, #928]
	add	w8, w8, #1
	str	w8, [x23, #928]
L14d624:
	sub	w9, w8, #1
	str	w9, [x23, #928]
L14d62c:
	str	w8, [x23, #928]
	cbz	x19, L14d664
	mov	x0, x19
	bl	sub_14fc88
	tbnz	w0, #0, L14d664
	adrp	x8, #3014656
	ldr	x1, [x8, #3008]
	mov	x0, x20
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	mov	x1, x19
	bl	sub_15021c
L14d664:
	mov	x0, x20
	mov	w1, #0
	bl	sub_150d08
L14d670:
	ldr	w8, [x23, #928]
	sub	w8, w8, #1
	str	w8, [x23, #928]
L14d67c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L14d68c:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L14d6b8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14d670
L14d6b8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14d6c0   
sub_14d6c0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #776]
	blr	x8
	adrp	x8, #3014656
	ldr	x1, [x8, #2984]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14d734
	mov	x20, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L14d734
	mov	x0, x19
	bl	sub_150fcc
L14d734:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch

// @function 14d758   
sub_14d758:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #784]
	blr	x8
	cbz	x20, L14d7ec
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2617344
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1126400
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #37164
	nop
	adrp	x9, #2617344
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #2617344
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
L14d7ec:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 14d7fc   
sub_14d7fc:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #792]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #2994176
	ldr	x0, [x8, #2632]
	adrp	x8, #2969600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L14d914
	mov	x0, x19
	bl	sub_12d40c
	cbz	w0, L14d914
	sub	x0, x29, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2969600
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2617344
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1126400
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #37188
	nop
	adrp	x9, #2621440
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
	adrp	x0, #2617344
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
L14d914:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
	mov	x19, x0
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14d948   
sub_14d948:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #800]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #2994176
	ldr	x0, [x8, #2632]
	adrp	x8, #2969600
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L14da60
	adrp	x8, #2994176
	ldr	x0, [x8, #2928]
	adrp	x8, #2969600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #2776]  // sel mayBeStyledUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L14da60
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2617344
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1126400
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #36968
	nop
	adrp	x9, #2617344
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #2617344
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L14da60:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 14da7c   
sub_14da7c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #808]
	blr	x8
	mov	x0, x19
	mov	w1, #1
	bl	sub_156b00
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14dac0   
sub_14dac0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #816]
	blr	x8
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2617344
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1126400
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #38468
	nop
	adrp	x9, #2617344
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #2617344
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 14db5c   
sub_14db5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #824]
	blr	x8
	mov	x0, x19
	mov	w1, #0
	bl	sub_156b00
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 14dba0   
sub_14dba0:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2617344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, #3039232
	ldr	x8, [x8, #832]
	blr	x8
	adrp	x8, #2994176
	ldr	x0, [x8, #2568]
	adrp	x8, #2969600
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2711552  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L14dd80
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x21, #2994176
	ldr	x0, [x21, #2576]
	adrp	x8, #2969600
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	fmov	d0, #0.50000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #72]
	ldr	x0, [x21, #2576]
	fmov	d0, #1.50000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #80]
	adrp	x8, #2994176
	ldr	x0, [x8, #2592]
	adrp	x8, #2969600
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2969600
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #88
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14dd78
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2973696
	adrp	x8, #1126400
	ldr	d8, [x8, #2424]
	adrp	x22, #2617344
	ldr	x22, [x22, #808]
	adrp	x23, #2695168
	add	x23, x23, #1472
L14dd00:
	mov	x27, #0
	ldr	x24, [x26, #648]
L14dd08:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L14dd20
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L14dd20:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x1, x22
	mov	x2, x23
	bl	imp_dispatch_after
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L14dd08
	mov	x2, sp
	add	x3, sp, #88
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L14dd00
L14dd78:
	mov	x0, x19
	bl	imp_objc_release
L14dd80:
	ldur	x8, [x29, #-104]
	adrp	x9, #2617344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14ddbc
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L14ddbc:
	bl	imp___stack_chk_fail

// @function 14ddc0   
sub_14ddc0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3039232
	ldr	x8, [x8, #840]
	blr	x8
	mov	x0, x19
	bl	sub_1571f0
L14dde8:
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2617344
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1126400
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #38776
	nop
	adrp	x9, #2617344
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	sub	x1, x29, #24
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #2617344
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14dde8

// @function 14de70   
sub_14de70:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L14df18
	adrp	x8, #2994176
	ldr	x0, [x8, #2568]
	adrp	x8, #2969600
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2711552  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L14df18
	adrp	x8, #2994176
	ldr	x0, [x8, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #2648]  // sel styleForUser:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L14df1c
L14df18:
	mov	x20, #0
L14df1c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 14df38   
sub_14df38:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L14dfb4
	adrp	x8, #3014656
	ldr	x1, [x8, #2936]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	sub_149ce4
L14dfb4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L14dfdc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14dfb4
L14dfdc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14dfe4   
sub_14dfe4:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2990080
	ldr	x20, [x8, #2880]
	adrp	x8, #2969600
	ldr	x21, [x8, #384]  // sel string
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2613248
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1122304
	ldr	d0, [x8, #1600]
	adr	x8, #6476
	nop
	adrp	x9, #2691072
	add	x9, x9, #1104
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #2981888
	ldr	x23, [x8, #2416]  // sel enumerateSubstringsInRange:options:usingBlock:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x5, sp, #8
	mov	x0, x19
	mov	x1, x23
	mov	x2, #0
	mov	x3, x21
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2969600
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 14e0f4   
sub_14e0f4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2965504
	ldr	x20, [x8, #3600]  // sel text
	nop
	ldr	x21, [x8, #2832]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L14e1f8
	adrp	x8, #2965504
	ldr	x2, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L14e1f8
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L14e160:
	adrp	x8, #2990080
	ldr	x0, [x8, #3120]
	adrp	x8, #2965504
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2965504
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L14e1bc
	adrp	x8, #2969600
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x23
L14e1bc:
	adrp	x8, #2990080
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L14e1fc
L14e1f8:
	mov	x21, #0
L14e1fc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L14e234
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L14e160
L14e234:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14e23c   
sub_14e23c:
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
	sub	sp, sp, #608
	mov	x20, x1
	adrp	x8, #2613248
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2990080
	ldr	x0, [x8, #2744]
	adrp	x8, #2965504
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2965504
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L14f280
	adrp	x8, #2965504
	ldr	x2, [x8, #3072]  // sel setTextColor:
	nop
	ldr	x21, [x8, #2832]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L14f280
	str	x21, [sp, #88]
	str	x20, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	str	x22, [sp, #96]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #488]  // sel hasNickColor
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L14e350
	adrp	x8, #2977792
	ldr	x1, [x8, #432]  // sel nickGradient
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L14e354
L14e350:
	mov	w20, #0
L14e354:
	adrp	x8, #3010560
	ldr	x1, [x8, #3048]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	tbz	w20, #0, L14e3b0
	cbnz	x27, L14e6fc
	adrp	x8, #3010560
	ldr	x8, [x8, #3048]
	str	x8, [sp, #104]
	adrp	x8, #2981888
	ldr	x20, [x8, #2680]  // sel shadowColor
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L14e580
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	str	wzr, [sp, #80]
	b	L14e5a4
L14e3b0:
	cbz	x27, L14e878
	adrp	x8, #2965504
	ldr	x28, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x27
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2990080
	ldr	x0, [x8, #3320]
	adrp	x8, #2969600
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x25, x0
	b.eq	L14e43c
	mov	x0, x27
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x0, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L14e450
L14e43c:
	adrp	x8, #2969600
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x0, x26
	mov	x2, #0
	bl	imp_objc_msgSend
L14e450:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2973696
	ldr	x1, [x8, #2872]  // sel floatValue
	bl	imp_objc_msgSend
	adrp	x8, #2969600
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	adrp	x8, #2969600
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #168]  // sel CGSizeValue
	bl	imp_objc_msgSend
	adrp	x8, #2969600
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #1624]  // sel setShouldRasterize:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x1, [x8, #3048]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L14e878
L14e580:
	adrp	x8, #2990080
	ldr	x0, [x8, #3320]
	adrp	x8, #2969600
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w8, #1
	str	w8, [sp, #80]
L14e5a4:
	str	x0, [sp, #48]
	str	x0, [sp, #232]
	adrp	x28, #2990080
	ldr	x20, [x28, #2576]
	adrp	x8, #2973696
	ldr	x1, [x8, #1096]  // sel shadowOpacity
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2977792
	ldr	x1, [x8, #992]  // sel numberWithFloat:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #240]
	ldr	x20, [x28, #2576]
	adrp	x8, #2981888
	ldr	x1, [x8, #2688]  // sel shadowRadius
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2965504
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #248]
	adrp	x8, #2990080
	ldr	x20, [x8, #3360]
	adrp	x8, #2981888
	ldr	x1, [x8, #2696]  // sel shadowOffset
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2981888
	ldr	x1, [x8, #2672]  // sel valueWithCGSize:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #256]
	ldr	x20, [x28, #2576]
	adrp	x8, #2981888
	ldr	x1, [x8, #2704]  // sel shouldRasterize
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #264]
	adrp	x8, #2990080
	ldr	x0, [x8, #2592]
	adrp	x8, #2965504
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #232
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	ldr	x1, [sp, #104]
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	w8, [sp, #80]
	cbz	w8, L14e6fc
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L14e6fc:
	adrp	x8, #2977792
	ldr	x1, [x8, #440]  // sel nickHex
	mov	x0, x22
	bl	imp_objc_msgSend
	dup	v0.2s, w0
	adrp	x8, #1503232
	ldr	d1, [x8, #1280]
	neg	v1.2s, v1.2s
	ushl	v0.2s, v0.2s, v1.2s
	movi	d1, #0x0000ff000000ff
	and	v0.8b, v0.8b, v1.8b
	ushll	v0.2d, v0.2s, #0
	mov	x8, #246290604621824
	movk	x8, #16495, lsl #48
	dup	v1.2d, x8
	ucvtf	v0.2d, v0.2d
	fdiv	v0.2d, v0.2d, v1.2d
	str	q0, [sp, #192]
	and	w8, w0, #0xff
	ucvtf	d0, w8
	adrp	x8, #1122304
	ldr	d1, [x8, #3168]
	fdiv	d0, d0, d1
	str	d0, [sp, #208]
	mov	x8, #4607182418800017408
	str	x8, [sp, #216]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x25, x0
	add	x1, sp, #192
	bl	imp_CGColorCreate
	mov	x20, x0
	mov	x0, x25
	bl	imp_CGColorSpaceRelease
	adrp	x8, #2969600
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x0, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_CGColorRelease
	adrp	x8, #2969600
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1503232
	ldr	s0, [x8, #1320]
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2965504
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #1122304
	ldr	d0, [x8, #1840]
	fmul	d0, d3, d0
	fmov	d1, #5.00000000
	fmin	d0, d0, d1
	fmov	d1, #2.50000000
	fmaxnm	d0, d0, d1
	adrp	x8, #2969600
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2613248
	ldr	x8, [x8, #176]
	ldp	d0, d1, [x8]
	adrp	x8, #2969600
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2973696
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	x0, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2981888
	ldr	x1, [x8, #1624]  // sel setShouldRasterize:
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2990080
	ldr	x0, [x8, #3368]
	adrp	x8, #2969600
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	adrp	x8, #2981888
	ldr	x1, [x8, #1616]  // sel setRasterizationScale:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L14e878:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L14e898:
	adrp	x8, #2977792
	ldr	x20, [x8, #424]  // sel nickStops
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	adrp	x23, #2990080
	cmp	x0, #2
	str	x20, [sp, #80]
	b.ls	L14e904
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_14fadc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L14e9dc
L14e904:
	mov	x28, x23
	ldr	x23, [x23, #2576]
	adrp	x8, #2977792
	ldr	x27, [x8, #440]  // sel nickHex
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2977792
	ldr	x20, [x8, #448]  // sel numberWithUnsignedInt:
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #176]
	ldr	x28, [x28, #2576]
	adrp	x8, #2977792
	ldr	x1, [x8, #456]  // sel nickHex2
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	cbnz	w0, L14e974
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
L14e974:
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #184]
	adrp	x8, #2990080
	ldr	x0, [x8, #2592]
	adrp	x8, #2965504
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #176
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_14fadc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x23, #2990080
L14e9dc:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2977792
	ldr	x26, [x8, #488]  // sel hasNickColor
	mov	x0, x22
	mov	x1, x26
	str	x27, [sp, #104]
	bl	imp_objc_msgSend
	cbz	w0, L14ea20
	adrp	x8, #2977792
	ldr	x1, [x8, #432]  // sel nickGradient
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L14ea24
L14ea20:
	mov	w20, #0
L14ea24:
	adrp	x8, #2977792
	ldr	x1, [x8, #480]  // sel nickFlow
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x20
	mov	x2, x27
	bl	sub_145f74
L14ea44:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L14ea6c
	adrp	x8, #2977792
	ldr	x1, [x8, #432]  // sel nickGradient
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x1, x0
	b	L14ea70
L14ea6c:
	mov	w1, #0
L14ea70:
	mov	x0, x21
	mov	x2, x27
	bl	sub_148e44
L14ea7c:
	adrp	x28, #3010560
	ldr	x1, [x28, #3008]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3010560
	ldr	x20, [x8, #3016]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x2, x22, xzr, ne
	mov	x0, x21
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3010560
	ldr	x20, [x8, #3024]
	ldr	x0, [x23, #2576]
	nop
	ldr	x2, [x8, #2928]
	adrp	x8, #2969600
	ldr	x1, [x8, #3160]  // sel numberWithUnsignedInteger:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x20, [x8, #3032]
	adrp	x8, #2990080
	ldr	x23, [x8, #3360]
	adrp	x8, #2965504
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v0.16b, v2.16b
	mov	v1.16b, v3.16b
	adrp	x8, #2981888
	ldr	x1, [x8, #2672]  // sel valueWithCGSize:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x20, [x8, #3040]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L14ebbc
	mov	x0, x21
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	b	L14ebd0
L14ebbc:
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
L14ebd0:
	ldr	x1, [sp, #88]
	adrp	x8, #2969600
	ldr	x20, [x8, #1648]  // sel textColor
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L14ec08
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L14ec0c
L14ec08:
	mov	x23, #0
L14ec0c:
	mov	x0, x27
	bl	sub_14fc88
	cbz	w0, L14ec24
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, #0
L14ec24:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L14ed5c
	cbnz	x27, L14ec88
	adrp	x8, #2990080
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L14ec88
	mov	x0, x23
	bl	sub_14fc88
	tbnz	w0, #0, L14ec88
	ldr	x1, [x28, #3008]
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	mov	x1, x23
	bl	sub_15021c
L14ec88:
	adrp	x8, #2977792
	ldr	x1, [x8, #432]  // sel nickGradient
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x20, [sp, #80]
	cbz	w0, L14f1c4
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v1.16b, v3.16b
	adrp	x8, #2969600
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d0, x8
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d9, #2.00000000
	fmax	d8, d0, d9
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	fmax	d0, d2, d9
	fcmp	d8, d0
	fcsel	d8, d8, d0, mi
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	fmax	d9, d3, d9
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x24, [sp, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L14ee28
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.hs	L14ee70
	mov	x25, #0
	mov	x24, x28
	b	L14f1a8
L14ed5c:
	cbnz	x27, L14edb4
	mov	x0, x23
	bl	sub_14fc88
	tbz	w0, #0, L14edb4
	adrp	x8, #3035136
	ldr	x20, [x8, #848]
	mov	x0, x21
	bl	sub_14fd40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L14edc0
L14edb4:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x25, x0
L14edc0:
	mov	x0, x23
	bl	sub_14fc88
	ldr	x22, [sp, #96]
	cbnz	x25, L14ee00
	cbz	w0, L14ee00
	adrp	x8, #2990080
	ldr	x0, [x8, #2696]
	adrp	x8, #2981888
	ldr	x1, [x8, #856]  // sel labelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x20
L14ee00:
	cbz	x25, L14ee10
	mov	x0, x21
	mov	x1, x25
	bl	sub_14fe98
L14ee10:
	ldr	x1, [x28, #3008]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L14f260
L14ee28:
	adrp	x8, #2977792
	ldr	x1, [x8, #440]  // sel nickHex
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #456]  // sel nickHex2
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x0, x20
	bl	sub_1502e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L14f1b8
L14ee70:
	adrp	x8, #3035136
	ldr	x8, [x8, #872]
	cmn	x8, #1
	str	x23, [sp, #48]
	b.ne	L14f2d4
L14ee84:
	frintp	d10, d8
	frintp	d8, d9
	adrp	x8, #2990080
	ldr	x20, [x8, #2632]
	adrp	x8, #2965504
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2768896  // str ","
	add	x2, x2, #352
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp, #16]
	stp	d10, d8, [sp]
	adrp	x2, #2789376  // str "%.0fx%.0f|%@"
	add	x2, x2, #2880
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3035136
	ldr	x0, [x8, #864]
	adrp	x8, #2965504
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14ef2c
	mov	x23, x0
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x23
	mov	x24, x28
	ldr	x23, [sp, #48]
	b	L14f19c
L14ef2c:
	str	x0, [sp, #24]
	str	x20, [sp, #56]
	str	x26, [sp, #40]
	mov	x0, x28
	bl	sub_14fadc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x28, [sp, #32]
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x24
	mov	x24, x20
	bl	imp_objc_msgSend
	cmp	x0, #8
	mov	w8, #8
	csel	x25, x0, x8, lo
	cbz	x25, L14f064
	mov	x28, #0
	adrp	x8, #2965504
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2977792
	ldr	x8, [x8, #472]  // sel unsignedIntValue
	stp	x8, x9, [sp, #80]
	sub	x8, x25, #1
	ucvtf	d9, x8
	add	x8, sp, #336
	add	x26, x8, #24
	adrp	x8, #1503232
	ldr	d0, [x8, #1280]
	neg	v11.2s, v0.2s
	movi	d12, #0x0000ff000000ff
	mov	x8, #246290604621824
	movk	x8, #16495, lsl #48
	dup	v0.2d, x8
	str	q0, [sp, #64]
	adrp	x8, #1122304
	ldr	d13, [x8, #3168]
L14efc8:
	mov	x23, x24
	mov	x0, x24
	ldr	x1, [sp, #88]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	dup	v0.2s, w24
	ushl	v0.2s, v0.2s, v11.2s
	and	v0.8b, v0.8b, v12.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	ldr	q1, [sp, #64]
	fdiv	v0.2d, v0.2d, v1.2d
	and	w8, w24, #0xff
	ucvtf	d1, w8
	stur	q0, [x26, #-24]
	fdiv	d0, d1, d13
	stur	d0, [x26, #-8]
	mov	x8, #4607182418800017408
	str	x8, [x26]
	fmov	d0, xzr
	cmp	x25, #1
	b.eq	L14f048
	ucvtf	d0, x28
	fdiv	d0, d0, d9
L14f048:
	add	x8, sp, #272
	str	d0, [x8, x28, lsl #3]
	add	x28, x28, #1
	add	x26, x26, #32
	cmp	x25, x28
	mov	x24, x23
	b.ne	L14efc8
L14f064:
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	add	x1, sp, #336
	add	x2, sp, #272
	mov	x3, x25
	bl	imp_CGGradientCreateWithColorComponents
	mov	x23, x0
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	cbz	x23, L14f168
	adrp	x8, #2985984
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #1118208
	ldr	d0, [x8, #1800]
	fadd	d0, d10, d0
	adrp	x8, #2965504
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2609152
	ldr	x8, [x8, #760]
	str	x8, [sp, #112]
	adrp	x8, #1118208
	ldr	d0, [x8, #1776]
	str	d0, [sp, #120]
	adr	x8, #5316
	nop
	adrp	x9, #2686976
	add	x9, x9, #1312
	stp	x8, x9, [sp, #128]
	str	x23, [sp, #144]
	stp	d10, d10, [sp, #152]
	str	d8, [sp, #168]
	adrp	x8, #2965504
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #112
	str	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_CGGradientRelease
	ldr	x26, [sp, #40]
	cbz	x20, L14f178
	adrp	x8, #2985984
	ldr	x0, [x8, #2696]
	adrp	x8, #2977792
	ldr	x1, [x8, #2712]  // sel colorWithPatternImage:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_1504c8
	cbz	x0, L14f17c
	adrp	x8, #3031040
	ldr	x0, [x8, #864]
	adrp	x8, #2961408
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x25
	ldr	x3, [sp, #56]
	bl	imp_objc_msgSend
	b	L14f17c
L14f168:
	mov	x25, #0
	ldp	x26, x23, [sp, #40]
	ldr	x28, [sp, #32]
	b	L14f194
L14f178:
	mov	x25, #0
L14f17c:
	ldr	x23, [sp, #48]
	ldr	x28, [sp, #32]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L14f194:
	ldr	x20, [sp, #56]
	ldr	x0, [sp, #24]
L14f19c:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L14f1a8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L14f1b8:
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x25, L14f250
L14f1c4:
	mov	x24, x23
	adrp	x8, #2973696
	ldr	x20, [x8, #440]  // sel nickHex
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x1, x0
	fmov	d0, #4.00000000
	mov	v1.16b, v0.16b
	mov	x0, x23
	bl	sub_1502e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14f214
	mov	x25, x0
	b	L14f24c
L14f214:
	adrp	x8, #2985984
	ldr	x23, [x8, #2640]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_1504c8
L14f24c:
	mov	x23, x24
L14f250:
	mov	x0, x21
	mov	x1, x25
	bl	sub_14fe98
	ldr	x22, [sp, #96]
L14f260:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L14f280:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2609152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14f2ec
	add	sp, sp, #608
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
L14f2d4:
	adrp	x0, #3031040
	add	x0, x0, #872
	adrp	x1, #2686976
	add	x1, x1, #1280
	bl	imp_dispatch_once
	b	L14ee84
L14f2ec:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L14f330
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14ea7c
	cmp	w1, #1
	b.ne	L14f330
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x27, [sp, #104]
	b	L14ea44
	cmp	w1, #1
	b.ne	L14f330
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14e898
L14f330:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14f338   
sub_14f338:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L14f374
	adrp	x8, #3006464
	ldr	x1, [x8, #2936]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	sub_149ce4
L14f374:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L14f398
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14f374
L14f398:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14f3a0   
sub_14f3a0:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2965504
	ldr	x20, [x8, #1408]  // sel superview
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L14f490
	mov	x22, x0
	mov	w24, #0
	adrp	x8, #2961408
	ldr	x21, [x8, #3008]  // sel bounds
	adrp	x8, #1499136
	ldr	d9, [x8, #1312]
L14f3f4:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x22
	bl	sub_14f4dc
	fsub	d0, d8, d0
	fcmp	d0, d9
	b.ge	L14f47c
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L14f47c
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	w24, #2
	b.hi	L14f470
	add	w24, w24, #1
	mov	x22, x23
	cbnz	x23, L14f3f4
L14f470:
	cbz	x23, L14f494
	mov	x0, x23
	b	L14f480
L14f47c:
	mov	x0, x22
L14f480:
	bl	imp_objc_retain
	mov	x20, x0
	mov	x23, x0
	b	L14f4ac
L14f490:
	mov	x23, #0
L14f494:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L14f4ac:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret

// @function 14f4dc   
sub_14f4dc:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2961408
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v1.16b, v3.16b
	adrp	x8, #2965504
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d0, x8
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d8, d0
	fcsel	d0, d8, d0, mi
	fcmp	d0, #0.0
	fcsel	d9, d0, d8, hi
	adrp	x8, #2977792
	ldr	x21, [x8, #1760]  // sel textAlignment
	adrp	x8, #2961408
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	fmov	d0, xzr
	cbz	w0, L14f59c
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d0, d8, d9
	cmp	x0, #1
	b.eq	L14f594
	fmov	d1, xzr
	cmp	x0, #2
	fcsel	d0, d1, d0, ne
	b	L14f59c
L14f594:
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
L14f59c:
	fadd	d0, d9, d0
	adrp	x8, #2965504
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	fmov	d1, xzr
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 14f5e4   
sub_14f5e4:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #2609152
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L14f854
	adrp	x8, #2961408
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L14f854
	adrp	x8, #2985984
	ldr	x0, [x8, #2584]
	adrp	x8, #2961408
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2961408
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L14f68c
	adrp	x8, #2961408
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L14f8f0
L14f68c:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, L14f6bc
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	L14f6c8
L14f6bc:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
L14f6c8:
	mov	x23, x0
	cbz	x0, L14f730
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L14f854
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
L14f70c:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L14f860
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L14f85c
	add	x8, x8, #1
	b	L14f70c
L14f730:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L14f854
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2961408
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2707456  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #2985984
	ldr	x0, [x8, #2592]
	adrp	x8, #2961408
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2961408
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14f84c
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #2965504
L14f7d0:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L14f7e0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L14f7f8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L14f7f8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, L14f878
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L14f7e0
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2965504
	cbnz	x0, L14f7d0
L14f84c:
	mov	x0, x22
	bl	imp_objc_release
L14f854:
	mov	x21, #0
	b	L14f8f8
L14f85c:
	cbz	x12, L14f868
L14f860:
	cmp	w11, #35
	b.ne	L14f8ac
L14f868:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L14f8ec
L14f878:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L14f944
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L14f944
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L14f948
L14f8ac:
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
	b.eq	L14f854
	adrp	x8, #2965504
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L14f8ec:
	mov	x29, x29
L14f8f0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L14f8f8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2609152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14f954
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L14f944:
	mov	x21, #0
L14f948:
	mov	x0, x22
	bl	imp_objc_release
	b	L14f8f8
L14f954:
	bl	imp___stack_chk_fail
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
	b	L14f980
L14f980:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L14f99c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L14f854
L14f99c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 14f9a4   
sub_14f9a4:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2985984
	ldr	x0, [x24, #2736]
	adrp	x8, #2961408
	ldr	x1, [x8, #3880]  // sel alphanumericCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2969600
	ldr	x22, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x25, #9223372036854775807
	cmp	x0, x25
	b.ne	L14faa4
	ldr	x0, [x24, #2736]
	adrp	x8, #2977792
	ldr	x1, [x8, #2656]  // sel symbolCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	x0, x25
	b.ne	L14fa9c
	ldr	x0, [x24, #2736]
	adrp	x8, #2977792
	ldr	x1, [x8, #2664]  // sel punctuationCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x22, x8
	b.ne	L14faac
	b	L14fac0
L14fa9c:
	mov	x0, x23
	bl	imp_objc_release
L14faa4:
	mov	x0, x21
	bl	imp_objc_release
L14faac:
	ldr	x0, [x20, #32]
	adrp	x8, #2965504
	ldr	x1, [x8, #1424]  // sel appendString:
	mov	x2, x19
	bl	imp_objc_msgSend
L14fac0:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 14fadc   
sub_14fadc:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2609152
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2985984
	ldr	x19, [x8, #2784]
	adrp	x8, #2961408
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #288]  // sel arrayWithCapacity:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2961408
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14fc38
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x28, #2985984
L14fb90:
	mov	x21, #0
	adrp	x8, #2973696
	ldr	x23, [x8, #472]  // sel unsignedIntValue
	nop
	ldr	x24, [x8, #448]
	adrp	x8, #2961408
	ldr	x25, [x8, #3936]  // sel addObject:
L14fbac:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L14fbc4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L14fbc4:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x21, lsl #3]
	ldr	x26, [x28, #2576]
	mov	x1, x23
	bl	imp_objc_msgSend
	and	w2, w0, #0xffffff
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x22
	b.lo	L14fbac
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L14fb90
L14fc38:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2609152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14fc84
	mov	x0, x19
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L14fc84:
	bl	imp___stack_chk_fail

// @function 14fc88   
sub_14fc88:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldr	x0, [x8, #2696]
	adrp	x8, #2961408
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2961408
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L14fcf4
	adrp	x8, #3006464
	ldr	x1, [x8, #3056]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L14fcfc
	mov	w21, #1
	b	L14fd1c
L14fcf4:
	mov	w21, #0
	b	L14fd24
L14fcfc:
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #2961408
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	bl	imp_CGColorGetPattern
	cmp	x0, #0
	cset	w21, ne
L14fd1c:
	mov	x0, x20
	bl	imp_objc_release
L14fd24:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 14fd40   
sub_14fd40:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x24, x0
	adrp	x8, #2985984
	ldr	x20, [x8, #2632]
	adrp	x8, #2961408
	ldr	x22, [x8, #2928]  // sel class
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2965504
	ldr	x26, [x8, #1408]  // sel superview
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x23, x0, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2785280  // str "%@/%@/%@"
	add	x2, x2, #2848
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 14fe98   
sub_14fe98:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L1501d0
	adrp	x25, #3031040
	mov	w8, #1
	strb	w8, [x25, #856]
	adrp	x8, #2965504
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2985984
	ldr	x0, [x8, #2848]
	adrp	x8, #2961408
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2961408
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L14ff9c
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L14ffa8
	adrp	x8, #2965504
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x19
	b.ne	L14ffa8
	adrp	x8, #2965504
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x21
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L1501c4
L14ff9c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x21, #0
L14ffa8:
	adrp	x8, #2965504
	ldr	x22, [x8, #1656]  // sel attributedText
	adrp	x8, #2961408
	ldr	x25, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L14fff8
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L14fffc
	cmp	w1, #1
	b.ne	L150214
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L14fff8:
	mov	x22, #0
L14fffc:
	stp	xzr, xzr, [sp, #16]
	adrp	x28, #2981888
	ldr	x0, [x28, #3120]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x26, #0
	cbz	w0, L1500cc
	adrp	x8, #2957312
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1500c8
	adrp	x8, #2605056
	ldr	x8, [x8, #216]
	ldr	x2, [x8]
	adrp	x8, #2969600
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	add	x4, sp, #16
	mov	x0, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1500cc
	adrp	x8, #2961408
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1500cc
	ldr	x8, [sp, #24]
	str	x8, [sp, #8]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x8, [sp, #8]
	cmp	x8, x0
	b.ne	L1500cc
	adrp	x8, #3026944
	strb	wzr, [x8, #856]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L1501c8
L1500c8:
	mov	x26, #0
L1500cc:
	ldr	x0, [x28, #3120]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L150184
	adrp	x8, #2957312
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L150184
	adrp	x8, #2965504
	ldr	x24, [x8, #3328]  // sel setAttributedText:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L150184
	adrp	x8, #2961408
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x8, [x8, #216]
	ldr	x25, [x8]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x5, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x0, x23
	mov	x2, x25
	mov	x3, x20
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
L150178:
	mov	x0, x23
	bl	imp_objc_release
	b	L1501b0
L150184:
	adrp	x8, #2957312
	ldr	x23, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1501b0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
L1501b0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #3026944
L1501c4:
	strb	wzr, [x25, #856]
L1501c8:
	mov	x0, x21
	bl	imp_objc_release
L1501d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret
	cmp	w1, #1
	b.ne	L150214
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L150178
L150214:
	bl	imp__Unwind_Resume
	brk	#0x1
