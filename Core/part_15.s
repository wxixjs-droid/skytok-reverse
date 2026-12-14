// @function 15021c   
sub_15021c:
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
	cbz	x0, L1502c4
	mov	x0, x20
	bl	sub_14fc88
	tbnz	w0, #0, L1502c4
	adrp	x22, #3026944
	ldr	x21, [x22, #848]
	cbnz	x21, L150290
	adrp	x8, #2981888
	ldr	x0, [x8, #2912]
	adrp	x8, #2961408
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #848]
	str	x0, [x22, #848]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x21, [x22, #848]
L150290:
	mov	x0, x19
	bl	sub_14fd40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2961408
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x21
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1502c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1502e0   
sub_1502e0:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	v9.16b, v0.16b
	fmov	d0, #2.00000000
	fcmp	d9, d0
	fccmp	d1, d0, #8, pl
	b.pl	L150318
	mov	x22, #0
	b	L150490
L150318:
	mov	x21, x1
	mov	x22, x0
	mov	v8.16b, v1.16b
	adrp	x8, #3026944
	ldr	x8, [x8, #888]
	cmn	x8, #1
	b.ne	L1504b0
L150334:
	frintp	d9, d9
	frintp	d8, d8
	adrp	x8, #2981888
	ldr	x0, [x8, #2632]
	adrp	x8, #2961408
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x22, x21, [sp, #16]
	str	d8, [sp, #8]
	str	d9, [sp]
	adrp	x2, #2781184  // str "%.0fx%.0f|%x|%x"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, #3026944
	ldr	x0, [x24, #880]
	adrp	x8, #2957312
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1503a8
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L150480
L1503a8:
	and	w22, w22, #0xffffff
	and	w23, w21, #0xffffff
	adrp	x8, #2981888
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #1114112
	ldr	d0, [x8, #1800]
	fadd	d0, d9, d0
	adrp	x8, #2961408
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x8, [x8, #760]
	str	x8, [sp, #32]
	adrp	x8, #1114112
	ldr	d0, [x8, #1776]
	adr	x8, #580
	nop
	str	d0, [sp, #40]
	adrp	x9, #2682880
	add	x9, x9, #1312
	stp	x8, x9, [sp, #48]
	stp	w22, w23, [sp, #88]
	stp	d9, d9, [sp, #64]
	str	d8, [sp, #80]
	adrp	x8, #2961408
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #32
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2981888
	ldr	x0, [x8, #2696]
	adrp	x8, #2973696
	ldr	x1, [x8, #2712]  // sel colorWithPatternImage:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_1504c8
	ldr	x0, [x24, #880]
	adrp	x8, #2957312
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L150480:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L150490:
	mov	x0, x22
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue
L1504b0:
	adrp	x0, #3026944
	add	x0, x0, #888
	adrp	x1, #2682880
	add	x1, x1, #1344
	bl	imp_dispatch_once
	b	L150334

// @function 1504c8   
sub_1504c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L15052c
	adrp	x8, #3002368
	ldr	x20, [x8, #3056]
	adrp	x8, #2981888
	ldr	x0, [x8, #2576]
	adrp	x8, #2957312
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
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
L15052c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 150540   
sub_150540:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2981888
	ldr	x0, [x8, #2768]
	adrp	x8, #2957312
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #3026944
	ldr	x8, [x19, #864]
	str	x0, [x19, #864]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #864]
	adrp	x8, #2957312
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 150590   
sub_150590:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x1
	mov	x19, x0
	adrp	x9, #2961408
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	ldr	x1, [x19, #32]
	ldr	d2, [x19, #40]
	ldr	d0, [x19, #56]
	adrp	x8, #1114112
	ldr	d1, [x8, #1632]
	fmul	d3, d0, d1
	fmov	d0, xzr
	fmov	d1, xzr
	mov	w2, #2
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_CGContextDrawLinearGradient

// @function 1505e4   
sub_1505e4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2981888
	ldr	x0, [x8, #2768]
	adrp	x8, #2957312
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x19, #3026944
	ldr	x8, [x19, #880]
	str	x0, [x19, #880]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #880]
	adrp	x8, #2957312
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #96
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 150634   
sub_150634:
	sub	sp, sp, #368
	stp	d13, d12, [sp, #256]
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	ldr	w8, [x21, #56]
	ubfx	w9, w8, #16, #8
	ucvtf	d0, w9
	adrp	x9, #1114112
	ldr	d1, [x9, #3168]
	ubfx	w9, w8, #8, #8
	ucvtf	d2, w9
	fdiv	d10, d0, d1
	fdiv	d9, d2, d1
	and	w8, w8, #0xff
	ucvtf	d0, w8
	stp	d10, d9, [x29, #-168]
	fdiv	d13, d0, d1
	stur	d13, [x29, #-152]
	mov	x23, #4607182418800017408
	stur	x23, [x29, #-144]
	ldr	w8, [x21, #60]
	ubfx	w9, w8, #16, #8
	ucvtf	d0, w9
	ubfx	w9, w8, #8, #8
	ucvtf	d2, w9
	fdiv	d11, d0, d1
	fdiv	d8, d2, d1
	and	w8, w8, #0xff
	ucvtf	d0, w8
	stp	d11, d8, [x29, #-136]
	fdiv	d12, d0, d1
	stur	d12, [x29, #-120]
	stur	x23, [x29, #-112]
	adrp	x8, #2961408
	ldr	x1, [x8, #2224]  // sel CGContext
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	ldp	w8, w9, [x21, #56]
	cmp	w8, w9
	b.ne	L15075c
	adrp	x8, #1114112
	nop
	ldr	q0, [x8, #2224]
	str	q0, [sp, #32]
	sub	x1, x29, #168
	add	x2, sp, #32
	mov	x0, x20
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x23, x0
	ldr	d2, [x21, #32]
	fmov	d0, xzr
	fmov	d1, xzr
	fmov	d3, xzr
	mov	x0, x22
	mov	x1, x23
	mov	w2, #2
	b	L150878
L15075c:
	add	x8, sp, #160
	ldur	d0, [x29, #-136]
	fadd	d0, d10, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	adrp	x9, #1114112
	ldr	d1, [x9, #1624]
	fmul	d0, d0, d1
	nop
	ldr	d1, [x9, #1576]
	fadd	d0, d0, d1
	fmov	d1, #1.00000000
	fmin	d0, d0, d1
	str	d0, [sp, #160]
	ldur	q0, [x8, #32]
	ldur	q1, [x8, #64]
	fadd	v0.2d, v0.2d, v1.2d
	fmov	v1.2d, #0.50000000
	fmul	v0.2d, v0.2d, v1.2d
	mov	x9, #3689348814741910323
	movk	x9, #16355, lsl #48
	dup	v1.2d, x9
	fmul	v0.2d, v0.2d, v1.2d
	mov	x9, #-7378697629483820647
	movk	x9, #39322
	movk	x9, #16345, lsl #48
	dup	v1.2d, x9
	fadd	v0.2d, v0.2d, v1.2d
	fmov	v1.2d, #1.00000000
	fmin	v0.2d, v0.2d, v1.2d
	stur	q0, [x8, #8]
	stp	d10, d9, [sp, #32]
	str	d13, [sp, #48]
	str	x23, [sp, #56]
	ldr	q0, [sp, #160]
	str	q0, [sp, #64]
	ldr	x8, [sp, #176]
	stp	x8, x23, [sp, #80]
	stp	d11, d8, [sp, #96]
	str	d12, [sp, #112]
	str	x23, [sp, #120]
	adrp	x8, #1114112
	ldr	d0, [x8, #1608]
	fmul	d1, d11, d0
	fmul	d2, d8, d0
	stp	d1, d2, [sp, #128]
	fmul	d0, d12, d0
	str	d0, [sp, #144]
	str	x23, [sp, #152]
	adrp	x8, #1495040
	add	x8, x8, #1328
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	add	x1, sp, #32
	mov	x2, sp
	mov	x0, x20
	mov	w3, #4
	bl	imp_CGGradientCreateWithColorComponents
	mov	x23, x0
	ldr	d0, [x21, #48]
	adrp	x8, #1114112
	ldr	d1, [x8, #4088]
	fmul	d1, d0, d1
	ldr	d2, [x21, #32]
	nop
	ldr	d3, [x8, #2000]
	fmul	d3, d0, d3
	fmov	d0, xzr
	mov	x0, x22
	mov	x1, x23
	mov	w2, #3
L150878:
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #2605056
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1508d0
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	ldp	d13, d12, [sp, #256]
	add	sp, sp, #368
	ret
L1508d0:
	bl	imp___stack_chk_fail

// @function 1508d4   
sub_1508d4:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x3
	mov	x22, x2
	mov	v10.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v8.16b, v0.16b
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x25, #3002368
	ldr	x23, [x25, #3000]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #496]  // sel badges
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2957312
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	x0, L150b28
	adrp	x8, #2981888
	ldr	x0, [x8, #2744]
	adrp	x8, #2957312
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2957312
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	fcmp	d8, #0.0
	b.ls	L150b28
	fcmp	d9, #0.0
	b.ls	L150b28
	cbz	w0, L150b28
	cbnz	x23, L150a14
	adrp	x8, #2981888
	ldr	x0, [x8, #3288]
	bl	imp_objc_alloc
	adrp	x8, #2957312
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2605056
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x1, [x25, #3000]
	mov	x0, x19
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L150a14:
	adrp	x8, #2961408
	ldr	x24, [x8, #1408]  // sel superview
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cmp	x25, x20
	b.eq	L150a54
	adrp	x8, #2957312
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
L150a54:
	adrp	x8, #2961408
	ldr	x1, [x8, #3464]  // sel applyBadges:
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	sub_150c30
	mov	v11.16b, v0.16b
	adrp	x8, #2957312
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	fmov	d0, #-4.00000000
	fadd	d0, d2, d0
	fcmp	d0, d10
	fcsel	d0, d10, d0, gt
	fmov	d1, #5.00000000
	fadd	d10, d8, d1
	fsub	d1, d0, d10
	adrp	x8, #2961408
	ldr	x1, [x8, #3472]  // sel widthForHeight:maxWidth:
	mov	x0, x23
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.ls	L150b28
	mov	v2.16b, v0.16b
	fmov	d0, #-0.50000000
	fmul	d0, d11, d0
	fadd	d0, d9, d0
	frinta	d1, d0
	adrp	x8, #2957312
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x23
	mov	v0.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x26, x0
	cbz	x0, L150bf0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x25
	b.eq	L150b8c
	bl	imp_objc_release
	b	L150bf0
L150b28:
	adrp	x8, #2957312
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
L150b3c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L150b8c:
	adrp	x8, #2961408
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2961408
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cmp	x27, x23
	b.eq	L150bf0
	adrp	x8, #2961408
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
L150bf0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2957312
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2961408
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	mov	v8.16b, v0.16b
	b	L150b3c

// @function 150c30   
sub_150c30:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2961408
	ldr	x20, [x8, #1608]  // sel font
	adrp	x8, #2957312
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L150c74
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L150c78
L150c74:
	mov	x0, #0
L150c78:
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2981888
	ldr	x0, [x8, #3112]
	adrp	x8, #2957312
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2957312
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L150ce0
	adrp	x8, #2965504
	ldr	x1, [x8, #480]  // sel lineHeight
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #1114112
	ldr	d1, [x8, #1864]
	fmul	d0, d0, d1
	fmov	d1, #14.00000000
	fmaxnm	d0, d0, d1
	fmov	d1, #22.00000000
	fmin	d0, d0, d1
	frinta	d8, d0
	b	L150ce4
L150ce0:
	fmov	d8, #20.00000000
L150ce4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 150d08   
sub_150d08:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x23, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3002368
	ldr	x1, [x8, #3016]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L150fa0
	mov	x0, x19
	bl	sub_151e84
	cbz	w0, L150d98
	mov	x0, x19
	mov	x1, #0
	bl	sub_14e23c
	adrp	x8, #3002368
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2957312
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L150f98
L150d98:
	adrp	x24, #3002368
	ldr	x1, [x24, #3040]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x21, L150e4c
	mov	x0, x22
	mov	x1, x21
	bl	sub_151ff8
	tbz	w0, #0, L150e4c
	adrp	x8, #2957312
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L150e08
	ldr	x1, [x24, #3040]
	mov	x0, x19
	mov	x2, x22
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
L150e08:
	adrp	x8, #3002368
	ldr	x1, [x8, #3024]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #2016]  // sel unsignedIntegerValue
	bl	imp_objc_msgSend
	adrp	x8, #3002368
	ldr	x8, [x8, #2928]
	cmp	x0, x8
	b.ne	L150e58
	mov	x0, x25
	bl	imp_objc_release
	b	L150f14
L150e4c:
	mov	x0, x19
	mov	x1, #0
	b	L150f8c
L150e58:
	adrp	x8, #2961408
	ldr	x24, [x8, #2408]  // sel uid
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2957312
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbz	x27, L150f14
	adrp	x8, #2981888
	ldr	x0, [x8, #2928]
	adrp	x8, #2957312
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #408]  // sel styleForUID:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x25
	bl	sub_14e23c
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L150f70
L150f14:
	cbz	w23, L150f84
	adrp	x8, #3002368
	ldr	x1, [x8, #3032]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L150f7c
	adrp	x8, #2973696
	ldr	x1, [x8, #168]  // sel CGSizeValue
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x8, #2957312
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d9, d2
	b.ne	L150f7c
	fcmp	d8, d3
	b.ne	L150f7c
L150f70:
	mov	x0, x23
	bl	imp_objc_release
	b	L150f90
L150f7c:
	mov	x0, x23
	bl	imp_objc_release
L150f84:
	mov	x0, x19
	mov	x1, x20
L150f8c:
	bl	sub_14e23c
L150f90:
	mov	x0, x22
	bl	imp_objc_release
L150f98:
	mov	x0, x21
	bl	imp_objc_release
L150fa0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_release

// @function 150fcc   
sub_150fcc:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #432
	adrp	x8, #2605056
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x26, #2998272
	ldr	x1, [x26, #2984]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x20, L1512b8
	adrp	x8, #2957312
	ldr	x22, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1512b8
	mov	x23, x0
	adrp	x8, #2957312
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L151274
	mov	x24, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2976]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x25, L1512b8
	adrp	x8, #2977792
	ldr	x0, [x8, #2928]
	adrp	x8, #2953216
	ldr	x27, [x8, #2720]  // sel shared
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2728]  // sel uidForDisplayName:
	mov	x0, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2953216
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L151280
	stp	x25, x24, [sp, #80]
	str	x27, [sp, #72]
	mov	x0, x19
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	mov	x1, x27
	bl	sub_15263c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x27, x28, [sp, #96]
	cbz	x0, L151324
	mov	x28, x24
	mov	x24, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x23, x25
L1511a4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x25, [sp, #96]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	tbz	w27, #0, L151298
L1511ec:
	adrp	x8, #2977792
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #408]  // sel styleForUID:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	bl	sub_14e23c
	cbz	x23, L15125c
	adrp	x8, #2953216
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.pl	L1515ec
L15125c:
	adrp	x8, #2953216
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L151a34
L151274:
	mov	x0, x23
	bl	imp_objc_release
	b	L1512b8
L151280:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
L151294:
	bl	imp_objc_release
L151298:
	ldr	x1, [x26, #2984]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	mov	x1, #0
	bl	sub_14e23c
L1512b8:
	adrp	x8, #2953216
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
L1512cc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2600960
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L151a90
	add	sp, sp, #432
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L151324:
	str	x0, [sp, #48]
	str	x25, [sp, #64]
	mov	x25, x24
	mov	x0, x24
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x24, x0
	cbz	x0, L151574
	mov	w10, #0
	adrp	x8, #2953216
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x8, x24, [sp, #24]
	adrp	x8, #2953216
	adrp	x9, #2957312
	ldr	x8, [x8, #2776]
	str	x8, [sp, #56]
	ldr	x8, [x9, #1592]
	str	x8, [sp, #8]
	mov	x0, x24
	str	x25, [sp, #40]
L151374:
	str	w10, [sp, #20]
	str	x0, [sp, #120]
	bl	sub_152ea0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L151a40
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2711552  // str "model"
	add	x9, x8, #2880
	adrp	x8, #2777088  // str "viewModel"
	add	x8, x8, #3584
	stp	x9, x8, [sp, #200]
	adrp	x8, #2777088  // str "item"
	add	x9, x8, #3616
	nop
	add	x8, x8, #3648
	stp	x9, x8, [sp, #216]
	adrp	x8, #2777088  // str "data"
	add	x9, x8, #3680
	adrp	x8, #2764800  // str "comment"
	add	x8, x8, #3744
	stp	x9, x8, [sp, #232]
	adrp	x8, #2744320  // str "chat"
	add	x9, x8, #2912
	adrp	x8, #2707456  // str "user"
	add	x8, x8, #1920
	stp	x9, x8, [sp, #248]
	adrp	x8, #2764800  // str "author"
	add	x9, x8, #448
	adrp	x8, #2777088  // str "repostUser"
	add	x8, x8, #3776
	stp	x9, x8, [sp, #264]
	adrp	x8, #2777088  // str "repost"
	add	x8, x8, #3808
	str	x8, [sp, #280]
	adrp	x8, #2977792
	ldr	x0, [x8, #2592]
	add	x2, sp, #200
	ldr	x1, [sp, #24]
	mov	w3, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #128
	sub	x3, x29, #256
	str	x0, [sp, #112]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x24, [sp, #120]
	cbz	x0, L151520
	ldr	x8, [sp, #144]
	ldr	x23, [x8]
L151458:
	mov	x26, #0
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L151464:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L15147c
	ldr	x0, [sp, #112]
	bl	imp_objc_enumerationMutation
L15147c:
	ldr	x8, [sp, #136]
	ldr	x1, [x8, x26, lsl #3]
	mov	x0, x24
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L1514f0
	mov	x0, x28
	bl	sub_152ea0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L1516f0
	mov	x0, x28
	adrp	x1, #2711552  // str "model"
	add	x1, x1, #2880
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_152ea0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x24
	ldr	x24, [sp, #120]
	bl	imp_objc_release
	cbnz	x25, L1516f4
L1514f0:
	mov	x0, x28
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L151464
	add	x2, sp, #128
	sub	x3, x29, #256
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L151458
L151520:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	w10, [sp, #20]
	cmp	w10, #12
	adrp	x26, #2998272
	ldp	x24, x25, [sp, #32]
	ldp	x27, x28, [sp, #96]
	b.hi	L15156c
	add	w10, w10, #1
	mov	x0, x23
	cbnz	x23, L151374
L15156c:
	mov	x0, x23
	b	L151578
L151574:
	mov	x0, x24
L151578:
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2957312
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2703360  // str "@"
	add	x2, x2, #2912
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	x23, [sp, #64]
	tbz	w0, #0, L151764
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x28, x25
	b	L1511ec
L1515ec:
	stp	x25, x23, [sp, #112]
	str	x28, [sp, #40]
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L151898
	mov	x25, x0
	adrp	x8, #2953216
	ldr	x26, [x8, #2928]  // sel class
	adrp	x8, #2957312
	ldr	x27, [x8, #616]  // sel containsString:
	adrp	x8, #2953216
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
L151628:
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x27
	adrp	x2, #2777088  // str "NavigationBarTitle"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	tbnz	w0, #0, L151810
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2777088  // str "NavBar"
	add	x2, x2, #3552
	bl	imp_objc_msgSend
	tbnz	w0, #0, L151810
	adrp	x8, #2981888
	ldr	x0, [x8, #200]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	w0, L151810
	adrp	x8, #2977792
	ldr	x0, [x8, #3424]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w23, #0, L151890
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x23
	cbnz	x23, L151628
	b	L151898
L1516f0:
	bl	imp_objc_release
L1516f4:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x23, [sp, #32]
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x22, [sp, #96]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	adrp	x26, #2998272
	b	L151298
L151764:
	str	x25, [sp, #40]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x28, x0
	cbz	x24, L15183c
	mov	w25, #0
	adrp	x8, #2953216
	ldr	x9, [x8, #2928]  // sel class
	adrp	x8, #2957312
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x8, x9, [sp, #112]
	adrp	x8, #2957312
	ldr	x22, [x8, #1408]  // sel superview
L151798:
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #112]
	adrp	x2, #2777088  // str "Repost"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L151874
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	w27, #0
	cmp	w25, #28
	b.hi	L15187c
	add	w25, w25, #1
	mov	x28, x23
	cbnz	x23, L151798
	b	L15187c
L151810:
	adrp	x8, #2953216
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x23, [sp, #120]
	b	L151a34
L15183c:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	b	L151a84
L151874:
	mov	w27, #1
	mov	x23, x28
L15187c:
	mov	x0, x23
	bl	imp_objc_release
	ldp	x28, x24, [sp, #40]
	ldr	x23, [sp, #64]
	b	L1511a4
L151890:
	mov	x0, x25
	bl	imp_objc_release
L151898:
	ldr	x26, [sp, #40]
	mov	x0, x26
	bl	sub_14f3a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #2957312
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x26
	mov	x1, x25
	bl	sub_14f4dc
	stur	d0, [x29, #-256]
	mov	x0, x26
	mov	x1, x25
	bl	sub_1521a4
	mov	v8.16b, v0.16b
	fmov	d0, #0.50000000
	fmul	d0, d9, d0
	fmov	d1, #12.00000000
	fminnm	d0, d0, d1
	fmov	d1, #6.00000000
	fmax	d9, d0, d1
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d2, #30.00000000
	sub	x3, x29, #256
	mov	x1, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	w2, #2
	bl	sub_152394
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x25, x0
	mov	w8, #1
	mov	x26, x24
L151968:
	mov	x28, x8
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L1519bc
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	w8, #0
	mov	x26, x27
	tbnz	w28, #0, L151968
	mov	x26, x27
L1519bc:
	sub	x4, x29, #256
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	w3, #5
	bl	sub_153870
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	d10, [x29, #-256]
	mov	x0, x24
	mov	x1, x25
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	sub_15258c
	mov	v2.16b, v0.16b
	mov	x0, x25
	mov	x1, x24
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	ldr	x23, [sp, #120]
	mov	x2, x23
	mov	x3, x25
	bl	sub_1508d4
	mov	x0, x24
	bl	imp_objc_release
L151a34:
	mov	x0, x23
	bl	imp_objc_release
	b	L1512cc
L151a40:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x28
L151a84:
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	b	L151294
L151a90:
	bl	imp___stack_chk_fail

// @function 151a94   
sub_151a94:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2977792
	ldr	x0, [x8, #2968]
	adrp	x8, #2957312
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L151d24
	adrp	x8, #2977792
	ldr	x0, [x8, #2568]
	adrp	x8, #2953216
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2953216
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2695168  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L151d24
	adrp	x8, #2953216
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L151c00
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #60
	b.hi	L151c00
	adrp	x8, #2977792
	ldr	x0, [x8, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2969600
	ldr	x1, [x8, #2728]  // sel uidForDisplayName:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L151c04
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2998272
	ldr	x1, [x8, #2976]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L151bcc
L151bc4:
	bl	imp_objc_release
	b	L151bf0
L151bcc:
	adrp	x8, #2969600
	ldr	x1, [x8, #2488]  // sel numberOfLines
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.gt	L151bf0
	mov	x0, x22
	bl	sub_151e84
	tbz	w0, #0, L151d54
L151bf0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L151c00:
	mov	x21, #0
L151c04:
	adrp	x23, #2998272
	ldr	x1, [x23, #2984]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x21, L151c28
	cbz	x22, L151d14
L151c28:
	ldr	x1, [x23, #2984]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	x21, L151cb0
	add	x0, sp, #56
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2600960
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #1110016
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #9252
	nop
	adrp	x9, #2600960
	add	x9, x9, #2176
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x23, x8, #32
	add	x1, sp, #56
	mov	x0, x23
	bl	imp_objc_copyWeak
	adrp	x0, #2600960
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	b	L151d14
L151cb0:
	adrp	x8, #2998272
	ldr	x1, [x8, #2976]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L151ce0
	mov	x0, x19
	mov	x1, #0
	bl	sub_14e23c
L151ce0:
	adrp	x8, #2998272
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2953216
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L151d14:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L151d24:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L151d54:
	adrp	x8, #2957312
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x22
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L151e68
	mov	x24, x0
	mov	w27, #0
	adrp	x8, #2953216
	ldr	x25, [x8, #2928]  // sel class
	adrp	x8, #2957312
	ldr	x26, [x8, #616]  // sel containsString:
	nop
	ldr	x8, [x8, #520]
	str	x8, [sp]
	adrp	x8, #2953216
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
L151da0:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	adrp	x2, #2781184  // str "Edit"
	add	x2, x2, #32
	bl	imp_objc_msgSend
	cbz	w0, L151de8
	mov	x0, x23
	mov	x1, x26
	adrp	x2, #2781184  // str "EditLabel"
	add	x2, x2, #64
	bl	imp_objc_msgSend
	cbz	w0, L151e74
L151de8:
	mov	x0, x23
	ldr	x1, [sp]
	adrp	x2, #2703360  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	tbnz	w0, #0, L151e74
	adrp	x8, #2977792
	ldr	x0, [x8, #3088]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	w0, L151e74
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	w27, #8
	b.hi	L151e60
	add	w27, w27, #1
	mov	x24, x23
	cbnz	x23, L151da0
L151e60:
	mov	x0, x23
	bl	imp_objc_release
L151e68:
	mov	x0, x22
	bl	imp_objc_release
	b	L151c04
L151e74:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	b	L151bc4

// @function 151e84   
sub_151e84:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2957312
	ldr	x20, [x8, #1408]  // sel superview
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L151fc4
	mov	x19, x0
	mov	w26, #0
	adrp	x8, #2953216
	ldr	x21, [x8, #2928]  // sel class
	adrp	x8, #2957312
	ldr	x22, [x8, #616]  // sel containsString:
	adrp	x8, #2953216
	adrp	x23, #2777088  // str "Mention"
	add	x23, x23, #3424
	ldr	x24, [x8, #2936]
	adrp	x25, #2777088  // str "AtUser"
	add	x25, x25, #3456
L151eec:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L151fb4
	mov	x0, x27
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L151fb4
	mov	x0, x27
	mov	x1, x22
	adrp	x2, #2777088  // str "AtFriend"
	add	x2, x2, #3488
	bl	imp_objc_msgSend
	cbnz	w0, L151fb4
	adrp	x8, #2977792
	ldr	x0, [x8, #3424]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L151fcc
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	w26, #12
	b.hi	L151fa8
	add	w26, w26, #1
	mov	x19, x27
	cbnz	x27, L151eec
L151fa8:
	mov	w20, #0
	mov	x19, x27
	b	L151fd0
L151fb4:
	mov	x0, x27
	bl	imp_objc_release
	mov	w20, #1
	b	L151fd0
L151fc4:
	mov	w20, #0
	b	L151fd8
L151fcc:
	mov	w20, #0
L151fd0:
	mov	x0, x19
	bl	imp_objc_release
L151fd8:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 151ff8   
sub_151ff8:
	stp	x24, x23, [sp, #-64]!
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
	adrp	x23, #2973696
	ldr	x0, [x23, #2632]
	adrp	x8, #2949120
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2949120
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L152098
	ldr	x0, [x23, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L152098
	adrp	x8, #2949120
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1520c4
	mov	w23, #1
	b	L15209c
L152098:
	mov	w23, #0
L15209c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L1520c4:
	mov	x0, x19
	bl	sub_14dfe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	sub_14dfe4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2949120
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L152180
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L152180
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x24, x0
	csel	x24, x21, x22, hi
	csel	x21, x22, x21, hi
	adrp	x8, #2953216
	ldr	x1, [x8, #520]  // sel hasPrefix:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L152188
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	sub	x8, x22, x0
	cmp	x8, #3
	cset	w23, lo
	b	L15218c
L152180:
	mov	w23, #0
	b	L152190
L152188:
	mov	w23, #0
L15218c:
	mov	x22, x24
L152190:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L15209c

// @function 1521a4   
sub_1521a4:
	stp	d13, d12, [sp, #-112]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2949120
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2953216
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2953216
	ldr	x20, [x8, #1608]  // sel font
	adrp	x8, #2949120
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L15224c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L152250
L15224c:
	mov	x0, #0
L152250:
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2973696
	ldr	x0, [x8, #2656]
	adrp	x8, #2949120
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2949120
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L152348
	adrp	x8, #2973696
	ldr	x0, [x8, #3112]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L152348
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fmax	d0, d2, d0
	adrp	x8, #2953216
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d12, d8, d1, mi
	adrp	x8, #2957312
	ldr	x21, [x8, #480]  // sel lineHeight
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #1105920
	ldr	d1, [x8, #2000]
	fmul	d13, d0, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	mov	v8.16b, v0.16b
	fcmp	d12, d13
	b.ls	L152360
	fmov	d9, #0.50000000
	fmul	d0, d12, d9
	fsub	d8, d8, d0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d0, d9
	fadd	d8, d8, d0
	b	L152360
L152348:
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	mov	v8.16b, v0.16b
L152360:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #112
	ret

// @function 152394   
sub_152394:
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
	mov	v8.16b, v2.16b
	mov	x20, x3
	mov	x22, x2
	mov	v9.16b, v1.16b
	mov	v10.16b, v0.16b
	mov	x21, x1
	adrp	x8, #2596864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2973696
	ldr	x0, [x8, #2784]
	adrp	x8, #2949120
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	x2, x22
	mov	x3, x23
	mov	x4, #0
	bl	sub_1530f0
	adrp	x8, #2953216
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #2674688
	add	x2, x2, #1408
	mov	x0, x23
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2949120
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L152528
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	mov	x27, #9218868437227405311
L152494:
	mov	x28, #0
	adrp	x8, #2965504
	ldr	x24, [x8, #2744]  // sel CGPointValue
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1524a8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1524c0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1524c0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d2, x27
	fcmp	d8, d2
	b.pl	L1524f0
	ldr	d2, [x20]
	fadd	d3, d2, d8
	fcmp	d0, d3
	b.le	L1524f4
	b	L152528
L1524f0:
	ldr	d2, [x20]
L1524f4:
	fcmp	d2, d1
	fcsel	d0, d1, d2, mi
	str	d0, [x20]
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1524a8
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L152494
L152528:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2596864
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L152588
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	ldp	d11, d10, [sp, #208]
	add	sp, sp, #336
	ret
L152588:
	bl	imp___stack_chk_fail

// @function 15258c   
sub_15258c:
	sub	sp, sp, #96
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v0.16b
	mov	x19, x0
	adrp	x8, #2949120
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	str	d2, [sp, #8]
	add	x4, sp, #8
	mov	x0, x22
	mov	x1, x22
	mov	x2, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	w3, #4
	bl	sub_153cac
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	d0, [sp, #8]
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #96
	ret

// @function 15263c   
sub_15263c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1056
	mov	x19, x1
	adrp	x8, #2596864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2949120
	ldr	x1, [x8, #2944]  // sel length
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	x0, L152934
	adrp	x8, #2973696
	ldr	x0, [x8, #2784]
	adrp	x8, #2949120
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #2949120
	adrp	x8, #2949120
	stp	x27, x26, [sp, #40]
	cbz	x0, L15293c
	mov	w10, #0
	adrp	x9, #2949120
	ldr	x25, [x9, #3936]  // sel addObject:
	adrp	x9, #2953216
	ldr	x11, [x20, #2768]
	adrp	x27, #2707456  // str "model"
	add	x27, x27, #2880
	ldr	x22, [x8, #2776]
	ldr	x8, [x9, #1592]
	stp	x8, x11, [sp, #64]
	mov	x23, x19
	str	x22, [sp, #88]
L152704:
	str	w10, [sp, #80]
	mov	x0, x24
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	str	x27, [sp, #776]
	adrp	x8, #2772992  // str "viewModel"
	add	x8, x8, #3584
	str	x8, [sp, #784]
	adrp	x8, #2707456  // str "aweme"
	add	x8, x8, #2912
	str	x8, [sp, #792]
	adrp	x8, #2707456  // str "awemeModel"
	add	x8, x8, #2944
	str	x8, [sp, #800]
	adrp	x8, #2772992  // str "item"
	add	x8, x8, #3616
	str	x8, [sp, #808]
	adrp	x8, #2772992  // str "cellModel"
	add	x8, x8, #3648
	str	x8, [sp, #816]
	adrp	x8, #2772992  // str "data"
	add	x8, x8, #3680
	str	x8, [sp, #824]
	adrp	x8, #2760704  // str "comment"
	add	x8, x8, #3744
	str	x8, [sp, #832]
	adrp	x8, #2760704  // str "commentModel"
	add	x8, x8, #3776
	str	x8, [sp, #840]
	adrp	x8, #2740224  // str "chat"
	add	x8, x8, #2912
	str	x8, [sp, #848]
	adrp	x8, #2772992  // str "detailCell"
	add	x8, x8, #3712
	str	x8, [sp, #856]
	adrp	x8, #2703360  // str "user"
	add	x8, x8, #1920
	str	x8, [sp, #864]
	adrp	x8, #2772992  // str "userModel"
	add	x8, x8, #3744
	str	x8, [sp, #872]
	adrp	x8, #2760704  // str "author"
	add	x8, x8, #448
	str	x8, [sp, #880]
	adrp	x8, #2772992  // str "repostUser"
	add	x8, x8, #3776
	str	x8, [sp, #888]
	adrp	x8, #2772992  // str "repost"
	add	x8, x8, #3808
	str	x8, [sp, #896]
	adrp	x8, #2772992  // str "repostModel"
	add	x8, x8, #3840
	str	x8, [sp, #904]
	adrp	x8, #2973696
	ldr	x0, [x8, #2592]
	add	x2, sp, #776
	ldr	x1, [sp, #72]
	mov	w3, #17
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #288
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1528e8
	mov	x21, x0
	ldr	x8, [sp, #304]
	ldr	x28, [x8]
L152830:
	mov	x22, #0
L152834:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L15284c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L15284c:
	ldr	x8, [sp, #296]
	ldr	x1, [x8, x22, lsl #3]
	mov	x0, x23
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L15287c
	mov	x0, x24
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
L15287c:
	mov	x0, x20
	mov	x1, x27
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1528a8
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
L1528a8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x21
	b.lo	L152834
	add	x2, sp, #288
	sub	x3, x29, #224
	mov	x0, x19
	ldr	x22, [sp, #88]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L152830
L1528e8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	w10, [sp, #80]
	cmp	w10, #12
	b.hi	L152928
	add	w10, w10, #1
	mov	x23, x19
	cbnz	x19, L152704
L152928:
	ldp	x27, x26, [sp, #40]
	adrp	x20, #2949120
	b	L152940
L152934:
	mov	x21, #0
	b	L152dc0
L15293c:
	ldr	x22, [x8, #2776]
L152940:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #224
	add	x3, sp, #648
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L152d34
	ldr	x8, [sp, #240]
	adrp	x9, #2953216
	adrp	x10, #2953216
	adrp	x24, #2723840  // str "nickname"
	add	x24, x24, #3136
	ldr	x28, [x8]
	str	x23, [sp, #64]
	str	x28, [sp]
L152990:
	mov	x21, #0
	ldr	x8, [x20, #2768]
	str	x8, [sp, #72]
	ldr	x11, [x9, #520]
	ldr	x8, [x10, #544]
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x11, x8, [sp, #24]
L1529b4:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1529cc
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1529cc:
	ldr	x8, [sp, #232]
	ldr	x0, [x8, x21, lsl #3]
	bl	sub_152ea0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L152cb4
	mov	x25, x0
	str	x21, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	adrp	x8, #2772992  // str "imDisplayName"
	add	x8, x8, #3872
	stp	x24, x8, [sp, #504]
	adrp	x8, #2973696
	ldr	x0, [x8, #2592]
	add	x2, sp, #504
	ldr	x1, [sp, #72]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #160
	add	x3, sp, #520
	str	x0, [sp, #88]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L152b04
	ldr	x8, [sp, #176]
	ldr	x20, [x8]
L152a48:
	mov	x26, x22
	mov	x22, #0
	adrp	x8, #2949120
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L152a68:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L152a80
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L152a80:
	ldr	x8, [sp, #168]
	ldr	x1, [x8, x22, lsl #3]
	mov	x0, x25
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2973696
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L152ad0
	mov	x0, x28
	mov	x1, x27
	bl	sub_151ff8
	tbnz	w0, #0, L152cf0
L152ad0:
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x24, x22
	b.ne	L152a68
	add	x2, sp, #160
	add	x3, sp, #520
	ldr	x0, [sp, #88]
	mov	x22, x26
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L152a48
L152b04:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #24]
	adrp	x2, #2699264  // str "@"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	tbz	w0, #0, L152b40
	mov	x0, x27
	ldr	x1, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L152b48
L152b40:
	mov	x0, x27
	bl	imp_objc_retain
L152b48:
	str	x0, [sp, #88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2768896  // str "uniqueID"
	add	x9, x8, #4032
	nop
	add	x8, x8, #4000
	stp	x9, x8, [sp, #360]
	adrp	x8, #2973696
	ldr	x0, [x8, #2592]
	add	x2, sp, #360
	ldr	x1, [sp, #72]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #96
	add	x3, sp, #376
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L152c80
	ldr	x8, [sp, #112]
	ldr	x20, [x8]
L152bb0:
	mov	x24, #0
	adrp	x8, #2949120
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #2965504
	ldr	x8, [x8, #2736]  // sel caseInsensitiveCompare:
	str	x8, [sp, #80]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L152bd8:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L152bf0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L152bf0:
	ldr	x8, [sp, #104]
	ldr	x1, [x8, x24, lsl #3]
	mov	x0, x25
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2973696
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L152c50
	mov	x0, x23
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	x0, L152c50
	mov	x0, x23
	ldp	x1, x2, [sp, #80]
	bl	imp_objc_msgSend
	cbz	x0, L152d3c
L152c50:
	mov	x0, x23
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	L152bd8
	add	x2, sp, #96
	add	x3, sp, #376
	mov	x0, x28
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L152bb0
L152c80:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldp	x27, x26, [sp, #40]
	adrp	x20, #2949120
	ldr	x23, [sp, #64]
	adrp	x24, #2723840  // str "nickname"
	add	x24, x24, #3136
	ldr	x28, [sp]
	ldr	x21, [sp, #16]
L152cb4:
	add	x21, x21, #1
	ldr	x8, [sp, #32]
	cmp	x21, x8
	b.ne	L1529b4
	add	x2, sp, #224
	add	x3, sp, #648
	mov	x0, x23
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, #0
	adrp	x9, #2953216
	adrp	x10, #2953216
	cbnz	x0, L152990
	b	L152da8
L152cf0:
	adrp	x8, #2973696
	ldr	x0, [x8, #2928]
	adrp	x8, #2949120
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x26, [sp, #48]
	b	L152d84
L152d34:
	mov	x21, #0
	b	L152da8
L152d3c:
	adrp	x8, #2973696
	ldr	x0, [x8, #2928]
	adrp	x8, #2949120
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2965504
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	ldp	x27, x26, [sp, #40]
L152d84:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x23, [sp, #64]
L152da8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L152dc0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2596864
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L152e0c
	mov	x0, x21
	add	sp, sp, #1056
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L152e0c:
	bl	imp___stack_chk_fail

// @function 152e10   
sub_152e10:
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
	cbz	x19, L152e78
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2949120
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L152e78
	mov	x0, x19
	mov	x1, x20
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L152e7c
L152e78:
	mov	x21, #0
L152e7c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 152ea0   
sub_152ea0:
	sub	sp, sp, #320
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2596864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_153050
	cbz	w0, L152eec
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	b	L15300c
L152eec:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	adrp	x8, #2760704  // str "author"
	add	x8, x8, #448
	stp	q0, q0, [sp]
	adrp	x9, #2703360  // str "user"
	add	x9, x9, #1920
	adrp	x10, #2772992  // str "userModel"
	add	x10, x10, #3744
	stp	x8, x9, [sp, #64]
	adrp	x8, #2772992  // str "fromUser"
	add	x8, x8, #3904
	adrp	x9, #2772992  // str "peerUser"
	add	x9, x9, #3936
	stp	x10, x8, [sp, #80]
	str	x9, [sp, #96]
	adrp	x8, #2973696
	ldr	x0, [x8, #2592]
	adrp	x8, #2949120
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2949120
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #104
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L152ff4
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L152f7c:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L152f88:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L152fa0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L152fa0:
	ldr	x8, [sp, #8]
	ldr	x1, [x8, x24, lsl #3]
	mov	x0, x19
	bl	sub_152e10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_153050
	tbnz	w0, #0, L153004
	mov	x0, x22
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L152f88
	mov	x2, sp
	add	x3, sp, #104
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L152f7c
L152ff4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x22, #0
	b	L15300c
L153004:
	mov	x0, x20
	bl	imp_objc_release
L15300c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2592768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15304c
	mov	x0, x22
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L15304c:
	bl	imp___stack_chk_fail

// @function 153050   
sub_153050:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1530b0
	adrp	x8, #2957312
	ldr	x2, [x8, #1896]  // sel nickname
	adrp	x8, #2945024
	ldr	x20, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L1530b0
	adrp	x0, #2695168  // str "userID"
	add	x0, x0, #1760
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1530cc
	mov	w20, #1
	b	L1530b4
L1530b0:
	mov	w20, #0
L1530b4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1530cc:
	adrp	x0, #2691072  // str "uid"
	add	x0, x0, #2048
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L1530b4

// @function 1530f0   
sub_1530f0:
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
	sub	sp, sp, #416
	mov	x20, x4
	mov	x21, x3
	str	w2, [sp, #44]
	str	d1, [sp, #160]
	str	d0, [sp, #176]
	mov	x22, x0
	adrp	x8, #2592768
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #72]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	adrp	x8, #2949120
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x22
	mov	x22, x19
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #272
	str	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15378c
	mov	x26, x0
	ldr	x8, [sp, #224]
	ldr	x21, [x8]
	ldr	d2, [sp, #160]
	fadd	d0, d2, d2
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
	str	d0, [sp, #24]
	ldr	w8, [sp, #44]
	sub	w8, w8, #1
	str	w8, [sp, #12]
	fmov	d0, #4.00000000
	fadd	d0, d2, d0
	str	d0, [sp, #48]
	adrp	x8, #1101824
	ldr	d15, [x8, #1856]
	adrp	x19, #2969600
	fmov	d8, #1.00000000
	nop
	ldr	d9, [x8, #2008]
	str	x22, [sp, #80]
L153210:
	mov	x23, #0
	adrp	x8, #2949120
	ldr	x27, [x8, #1464]  // sel isHidden
	nop
	ldr	x20, [x8, #1472]
	adrp	x8, #2945024
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x9, [x8, #2936]
	nop
	ldr	x8, [x8, #3008]
	stp	x8, x9, [sp, #192]
	adrp	x8, #2949120
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #184]
	adrp	x8, #2945024
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #168]
	adrp	x8, #2957312
	ldr	x9, [x8, #3800]  // sel valueWithCGPoint:
	adrp	x8, #2945024
	ldr	x10, [x8, #3936]  // sel addObject:
	adrp	x8, #2949120
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x8, x10, [sp, #144]
	adrp	x8, #2945024
	ldr	x8, [x8, #3520]  // sel count
	stp	x9, x8, [sp, #128]
	adrp	x8, #2945024
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #2949120
	ldr	x8, [x8, #1536]  // sel backgroundColor
	stp	x8, x9, [sp, #112]
	adrp	x8, #2957312
	ldr	x9, [x8, #2528]  // sel contents
	adrp	x8, #2949120
	ldr	x8, [x8, #184]  // sel sublayers
	stp	x8, x9, [sp, #88]
L1532a8:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1532c0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1532c0:
	ldr	x8, [sp, #216]
	ldr	x25, [x8, x23, lsl #3]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1536f0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d0, d15
	b.mi	L1536f0
	ldr	x0, [x19, #3288]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1536f0
	mov	x0, x25
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #184]
	mov	x2, x22
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.mi	L1536f0
	mov	v13.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v10.16b, v3.16b
	bl	imp_CGRectGetMinX
	mov	v14.16b, v0.16b
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fmul	d0, d2, d9
	fcmp	d14, d0
	b.gt	L1536f0
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #176]
	fabd	d0, d0, d1
	fmov	d1, #0.50000000
	fmul	d1, d10, d1
	ldr	d2, [sp, #160]
	fadd	d1, d1, d2
	fcmp	d0, d1
	b.gt	L1536f0
	mov	x0, x25
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, L15343c
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #176]
	fabd	d0, d0, d1
	ldr	d1, [sp, #160]
	fcmp	d0, d1
	ldr	x22, [sp, #80]
	adrp	x19, #2969600
	b.hi	L1536f0
	mov	x0, x25
	mov	x1, x22
	bl	sub_14f4dc
	fcmp	d0, #0.0
	b.lt	L1536f0
	mov	v14.16b, v0.16b
	adrp	x8, #2969600
	ldr	x19, [x8, #3360]
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinX
	mov	x0, x19
	ldr	x1, [sp, #128]
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1536bc
L15343c:
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #144]
	adrp	x2, #2768896  // str "TagLabel"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, L1534ac
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #176]
	fabd	d0, d0, d1
	ldr	d1, [sp, #48]
	fcmp	d0, d1
	ldr	x22, [sp, #80]
	adrp	x19, #2969600
	b.ls	L15366c
	b	L1536f0
L1534ac:
	adrp	x8, #2969600
	ldr	x0, [x8, #2648]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	w0, L153500
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L15362c
L153500:
	mov	x0, x25
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x8, #4639833516098453504
	fmov	d0, x8
	fcmp	d11, d0
	b.pl	L1535f0
	cbnz	x0, L1535f0
	ldr	d0, [sp, #24]
	fcmp	d10, d0
	b.hi	L1535f0
	str	x19, [sp, #16]
	ldr	x22, [sp, #80]
	adrp	x19, #2969600
	ldr	x0, [sp, #32]
	cbz	x0, L15358c
	bl	imp_CGColorGetAlpha
	fcmp	d0, d15
	b.gt	L1535c4
L15358c:
	mov	x0, x25
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L153700
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L1535c4:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
L1535cc:
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #176]
	fabd	d0, d0, d1
	ldr	d1, [sp, #48]
	b	L153664
L1535f0:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #80]
	adrp	x19, #2969600
L153600:
	ldr	w8, [sp, #44]
	cmp	w8, #1
	b.lt	L1536f0
	mov	x0, x25
	mov	x1, x22
	ldr	d0, [sp, #176]
	ldr	d1, [sp, #160]
	ldr	w2, [sp, #12]
	ldp	x4, x3, [sp, #64]
	bl	sub_1530f0
	b	L1536f0
L15362c:
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fcmp	d11, d1
	ldr	x22, [sp, #80]
	adrp	x19, #2969600
	b.pl	L1536f0
	ldr	d1, [sp, #176]
	fabd	d0, d0, d1
	ldr	d1, [sp, #160]
L153664:
	fcmp	d0, d1
	b.hi	L1536f0
L15366c:
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMaxX
	fcmp	d0, #0.0
	b.lt	L1536f0
	mov	v14.16b, v0.16b
	adrp	x8, #2969600
	ldr	x19, [x8, #3360]
	mov	v0.16b, v13.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinX
	mov	x0, x19
	ldr	x1, [sp, #128]
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x29, x29
L1536bc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #152]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	adrp	x19, #2969600
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #152]
	mov	x2, x25
	bl	imp_objc_msgSend
L1536f0:
	add	x23, x23, #1
	cmp	x23, x26
	b.lo	L1532a8
	b	L15376c
L153700:
	mov	x0, x25
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	str	x0, [sp]
	mov	x0, x22
	ldr	x22, [sp, #80]
	bl	imp_objc_release
	mov	x0, x19
	adrp	x19, #2969600
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x8, [sp]
	cbnz	x8, L1535cc
	b	L153600
L15376c:
	add	x2, sp, #208
	add	x3, sp, #272
	mov	x0, x24
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L153210
L15378c:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2592768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1537f4
	add	sp, sp, #416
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
L1537f4:
	bl	imp___stack_chk_fail

// @function 1537f8   
sub_1537f8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2961408
	ldr	x21, [x8, #2744]  // sel CGPointValue
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d9
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 153870   
sub_153870:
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
	sub	sp, sp, #352
	str	x4, [sp, #56]
	str	w3, [sp, #36]
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2592768
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x1, x0
	mov	x0, x20
	mov	x20, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	adrp	x8, #2949120
	ldr	x1, [x8, #1304]  // sel subviews
	str	x21, [sp, #80]
	mov	x0, x21
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #208
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L153c40
	mov	x28, x0
	ldr	x8, [sp, #160]
	ldr	x21, [x8]
	ldr	w8, [sp, #36]
	sub	w8, w8, #1
	str	w8, [sp, #12]
	adrp	x8, #1101824
	ldr	d14, [x8, #1856]
	adrp	x22, #2969600
	fmov	d15, #0.50000000
	str	x20, [sp, #40]
	str	x25, [sp, #72]
L15396c:
	mov	x26, #0
	adrp	x8, #2949120
	ldr	x24, [x8, #1464]  // sel isHidden
	nop
	ldr	x27, [x8, #1472]
	adrp	x8, #2945024
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #136]
	adrp	x8, #2945024
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	stp	x27, x8, [sp, #112]
	adrp	x8, #2961408
	ldr	x9, [x8, #2752]  // sel rangeOfString:options:
	adrp	x8, #2949120
	ldr	x8, [x8, #1864]  // sel accessibilityIdentifier
	str	x8, [sp, #48]
	adrp	x8, #2949120
	ldr	x8, [x8, #160]  // sel frame
	stp	x8, x9, [sp, #96]
	adrp	x8, #2949120
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #88]
	adrp	x8, #2945024
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #64]
L1539d0:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1539e8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1539e8:
	ldr	x8, [sp, #152]
	ldr	x19, [x8, x26, lsl #3]
	cmp	x19, x23
	b.eq	L153c14
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L153c14
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, d14
	b.mi	L153c14
	ldr	x0, [x22, #3288]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L153c14
	mov	x0, x19
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, #9223372036854775807
	mov	w27, #1
	str	x0, [sp, #128]
	ldr	x25, [sp, #104]
	mov	x1, x25
	adrp	x2, #2768896  // str "Streak"
	add	x2, x2, #4032
	mov	w3, #1
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.ne	L153ae4
	mov	w27, #1
	ldr	x0, [sp, #128]
	mov	x1, x25
	adrp	x2, #2768896  // str "Flame"
	add	x2, x2, #4064
	mov	w3, #1
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.ne	L153ae4
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	adrp	x2, #2772992  // str "streak"
	add	x2, x2, #0
	mov	w3, #1
	bl	imp_objc_msgSend
	cmp	x0, x22
	cset	w27, ne
	mov	x0, x20
	ldr	x20, [sp, #40]
	bl	imp_objc_release
L153ae4:
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	ldp	x0, x1, [sp, #80]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w27, L153ba0
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	bl	imp_CGRectGetMidY
	fabd	d0, d0, d9
	fmul	d1, d13, d15
	fadd	d1, d1, d8
	fcmp	d0, d1
	ldr	x25, [sp, #72]
	b.hi	L153c04
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxX
	ldr	x8, [sp, #56]
	ldr	d1, [x8]
	fcmp	d0, d1
	b.le	L153c04
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMinX
	ldr	x8, [sp, #56]
	ldr	d1, [x8]
	mov	x8, #-4592545720011063296
	fmov	d2, x8
	fadd	d1, d1, d2
	fcmp	d0, d1
	b.lt	L153c04
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxX
	ldr	x8, [sp, #56]
	str	d0, [x8]
	b	L153c04
L153ba0:
	ldr	w8, [sp, #36]
	cmp	w8, #1
	ldr	x25, [sp, #72]
	b.lt	L153c04
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x20
	ldr	x20, [sp, #40]
	bl	imp_objc_release
	cbz	x27, L153c04
	mov	x0, x20
	mov	x1, x19
	mov	x2, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	ldr	w3, [sp, #12]
	ldr	x4, [sp, #56]
	bl	sub_153870
L153c04:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	adrp	x22, #2969600
	ldr	x27, [sp, #112]
L153c14:
	add	x26, x26, #1
	cmp	x26, x28
	b.lo	L1539d0
	add	x2, sp, #144
	add	x3, sp, #208
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L15396c
L153c40:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2592768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L153ca8
	add	sp, sp, #352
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
L153ca8:
	bl	imp___stack_chk_fail

// @function 153cac   
sub_153cac:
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
	str	x4, [sp, #40]
	str	w3, [sp, #48]
	mov	v8.16b, v2.16b
	mov	v9.16b, v1.16b
	str	d0, [sp, #8]
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2592768
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #2949120
	ldr	x1, [x8, #1304]  // sel subviews
	str	x20, [sp, #88]
	mov	x0, x20
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	add	x3, sp, #192
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15401c
	mov	x27, x0
	ldr	x8, [sp, #144]
	ldr	x21, [x8]
	fmov	d0, #1.00000000
	ldr	d1, [sp, #8]
	fadd	d0, d1, d0
	str	d0, [sp, #64]
	ldr	w8, [sp, #48]
	sub	w8, w8, #1
	str	w8, [sp, #4]
	adrp	x8, #1101824
	ldr	d10, [x8, #1856]
	fmov	d15, #0.50000000
	str	x26, [sp, #24]
	str	d9, [sp, #16]
L153db4:
	mov	x20, #0
	adrp	x8, #2949120
	ldr	x28, [x8, #1464]  // sel isHidden
	nop
	ldr	x24, [x8, #1472]
	adrp	x8, #2945024
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #112]
	adrp	x8, #2949120
	ldr	x9, [x8, #160]  // sel frame
	nop
	ldr	x8, [x8, #1544]
	stp	x8, x9, [sp, #96]
	adrp	x8, #2949120
	ldr	x9, [x8, #1552]  // sel isDescendantOfView:
	adrp	x8, #2945024
	ldr	x8, [x8, #3520]  // sel count
	stp	x8, x9, [sp, #72]
L153e04:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L153e1c
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L153e1c:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x20, lsl #3]
	cmp	x19, x23
	b.eq	L153ff0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L153ff0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L153ff0
	adrp	x8, #2969600
	ldr	x0, [x8, #3288]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L153ff0
	mov	x0, x19
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	ldp	x0, x1, [sp, #88]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectGetMidY
	fabd	d0, d0, d9
	fmul	d1, d11, d15
	fadd	d1, d1, d8
	fcmp	d0, d1
	b.gt	L153ff0
	cbz	x23, L153ed4
	mov	x0, x23
	ldr	x1, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L153ed4
	mov	w9, #1
	b	L153ef8
L153ed4:
	mov	v0.16b, v14.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	ldr	d1, [sp, #64]
	fcmp	d0, d1
	b.ge	L153f54
	mov	w9, #0
L153ef8:
	ldr	w8, [sp, #48]
	cmp	w8, #1
	b.lt	L153ff0
	mov	x0, x19
	ldr	x1, [sp, #32]
	str	w9, [sp, #52]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, eq
	ldr	w9, [sp, #52]
	orr	w8, w9, w8
	tbz	w8, #0, L153f9c
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x26, [sp, #24]
	cbnz	x22, L153fcc
	b	L153ff0
L153f54:
	ldr	x19, [sp, #40]
	mov	v9.16b, v8.16b
	mov	v8.16b, v15.16b
	ldr	d15, [x19]
	mov	v0.16b, v14.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fmov	d1, #-4.00000000
	fadd	d0, d0, d1
	fcmp	d15, d0
	fcsel	d0, d15, d0, mi
	mov	v15.16b, v8.16b
	mov	v8.16b, v9.16b
	ldr	d9, [sp, #16]
	str	d0, [x19]
	b	L153ff0
L153f9c:
	mov	v0.16b, v14.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	mov	v11.16b, v0.16b
	mov	x0, x26
	bl	imp_objc_release
	ldr	d0, [sp, #64]
	fcmp	d11, d0
	ldr	x26, [sp, #24]
	b.le	L153ff0
L153fcc:
	mov	x0, x26
	mov	x1, x19
	mov	x2, x23
	ldr	d0, [sp, #8]
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	ldr	w3, [sp, #4]
	ldr	x4, [sp, #40]
	bl	sub_153cac
L153ff0:
	add	x20, x20, #1
	cmp	x20, x27
	b.lo	L153e04
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x25
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L153db4
L15401c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2588672
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L154084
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
L154084:
	bl	imp___stack_chk_fail

// @function 154088   
sub_154088:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1540ac
	mov	x0, x19
	bl	sub_150fcc
L1540ac:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1540bc   
sub_1540bc:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_1541cc
	adrp	x21, #2985984
	ldr	x1, [x21, #3072]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1541b0
	ldr	x20, [x21, #3072]
	adrp	x8, #2965504
	ldr	x0, [x8, #2576]
	adrp	x8, #2940928
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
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
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2588672
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1097728
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #5408
	nop
	adrp	x9, #2588672
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #2588672
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L1541b0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1541cc   
sub_1541cc:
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
	sub	sp, sp, #512
	adrp	x8, #2588672
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldr	x1, [x8, #3064]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x19, x0, [sp, #48]
	adrp	x8, #2985984
	ldr	x1, [x8, #3088]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #320]
	adrp	x8, #2945024
	ldr	x1, [x8, #3800]  // sel allObjects
	str	x0, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2940928
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	add	x3, sp, #360
	str	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L154350
	mov	x21, x0
	ldr	x8, [sp, #304]
	ldr	x25, [x8]
	adrp	x26, #2940928
	adrp	x27, #2940928
	adrp	x28, #2588672
	ldr	x28, [x28, #144]
L1542a8:
	mov	x19, #0
	ldr	x22, [x26, #3720]
	ldr	x23, [x27, #3712]
L1542b4:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1542cc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1542cc:
	ldr	x8, [sp, #296]
	ldr	x24, [x8, x19, lsl #3]
	cbz	x24, L1542ec
	add	x8, sp, #240
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L1542f8
L1542ec:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	str	q0, [sp, #240]
L1542f8:
	add	x0, sp, #240
	bl	imp_CGAffineTransformIsIdentity
	tbnz	w0, #0, L154324
	ldp	q0, q1, [x28]
	stp	q0, q1, [sp, #192]
	ldr	q0, [x28, #32]
	str	q0, [sp, #224]
	add	x2, sp, #192
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
L154324:
	add	x19, x19, #1
	cmp	x19, x21
	b.lo	L1542b4
	add	x2, sp, #288
	add	x3, sp, #360
	mov	x0, x20
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1542a8
L154350:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2945024
	ldr	x1, [x8, #376]  // sel removeAllObjects
	ldr	x19, [sp, #184]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x21, x8, [sp, #48]
	cbz	x8, L15562c
	cbz	x21, L1543a0
	adrp	x1, #2768896  // str "exposedUserNameLabel"
	add	x1, x1, #128
	mov	x0, x21
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1543a4
L1543a0:
	mov	x20, #0
L1543a4:
	mov	x0, x20
	bl	sub_1556f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L154498
	str	x20, [sp, #40]
	adrp	x8, #2985984
	ldr	x19, [x8, #2976]
	adrp	x8, #2965504
	ldr	x0, [x8, #2576]
	adrp	x8, #2940928
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2985984
	ldr	x1, [x20, #3080]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2957312
	ldr	x1, [x8, #416]  // sel obj
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x21
	b.eq	L1544c8
	adrp	x8, #2969600
	ldr	x0, [x8, #216]
	adrp	x8, #2940928
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2957312
	ldr	x1, [x8, #424]  // sel setObj:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x1, [x20, #3080]
	mov	x0, x22
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	str	x19, [sp, #16]
	b	L1544cc
L154498:
	adrp	x8, #2985984
	ldr	x1, [x8, #3000]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2940928
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L155614
L1544c8:
	str	x23, [sp, #16]
L1544cc:
	adrp	x8, #2953216
	ldr	x1, [x8, #3064]  // sel style
	ldr	x0, [sp, #56]
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x19
	bl	sub_14e23c
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	mov	x27, x0
	str	x22, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	fmov	d10, #1.00000000
	adrp	x22, #1097728
	str	x27, [sp, #104]
	tbnz	w0, #0, L154594
	adrp	x8, #2945024
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	d1, [x22, #1856]
	fcmp	d0, d1
	b.le	L154594
	adrp	x8, #2945024
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L15458c
	adrp	x8, #2940928
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	fcmp	d2, d10
	b.ge	L154e7c
L15458c:
	mov	x0, x19
	bl	imp_objc_release
L154594:
	str	x20, [sp, #8]
	adrp	x8, #2588672
	ldr	x8, [x8, #160]
	ldp	d9, d1, [x8]
	ldr	d0, [x8, #16]
	stp	d0, d1, [sp, #120]
	ldr	d0, [x8, #24]
	str	d0, [sp, #112]
	adrp	x8, #2945024
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x27
	str	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	str	xzr, [sp, #160]
	mov	w20, #0
	adrp	x8, #2940928
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #64]
	ldr	d11, [x22, #1856]
L15460c:
	mov	x0, x19
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbz	x0, L154920
	str	w20, [sp, #84]
	adrp	x8, #2965504
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #320]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x28, x0
	add	x2, sp, #288
	add	x3, sp, #360
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1548f4
	mov	x19, x0
	ldr	x8, [sp, #304]
	ldr	x25, [x8]
L154678:
	mov	x26, #0
	adrp	x8, #2945024
	ldr	x20, [x8, #1464]  // sel isHidden
	nop
	ldr	x24, [x8, #1472]
	adrp	x8, #2940928
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	nop
	ldr	x9, [x8, #3008]
	adrp	x8, #2945024
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x9, [sp, #176]
	adrp	x8, #2940928
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #136]
	adrp	x8, #2945024
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #168]
L1546c8:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1546e0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1546e0:
	ldr	x8, [sp, #296]
	ldr	x22, [x8, x26, lsl #3]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15486c
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, d11
	b.mi	L15486c
	adrp	x8, #2965504
	ldr	x0, [x8, #3288]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15486c
	mov	x0, x22
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #176]
	mov	x2, x27
	bl	imp_objc_msgSend
	fcmp	d2, d10
	fccmp	d3, d10, #8, ge
	b.lt	L15483c
	mov	v12.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	mov	x0, x22
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	x0, L154830
	ldr	x8, [sp, #160]
	cbz	x8, L1547c8
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	mov	v0.16b, v9.16b
	ldp	d2, d1, [sp, #120]
	ldr	d3, [sp, #112]
	bl	imp_CGRectGetMinY
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
	fcmp	d8, d0
	b.pl	L1547fc
L1547c8:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x27, [sp, #104]
L1547d4:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	v9.16b, v12.16b
	stp	d14, d13, [sp, #120]
	str	d15, [sp, #112]
	str	x22, [sp, #160]
	b	L15486c
L1547fc:
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	mov	v0.16b, v9.16b
	ldp	d2, d1, [sp, #120]
	ldr	d3, [sp, #112]
	bl	imp_CGRectGetMinY
	fabd	d0, d8, d0
	fcmp	d0, d10
	b.ls	L15487c
L154830:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x27, [sp, #104]
L15483c:
	mov	x0, x22
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #168]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L15486c:
	add	x26, x26, #1
	cmp	x26, x19
	b.lo	L1546c8
	b	L1548d4
L15487c:
	mov	v0.16b, v12.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMinX
	str	d0, [sp, #88]
	mov	v0.16b, v9.16b
	ldp	d2, d1, [sp, #120]
	ldr	d3, [sp, #112]
	bl	imp_CGRectGetMinX
	mov	v8.16b, v10.16b
	mov	v10.16b, v9.16b
	mov	v9.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	ldr	d0, [sp, #88]
	fcmp	d0, d9
	mov	v9.16b, v10.16b
	mov	v10.16b, v8.16b
	ldr	x27, [sp, #104]
	b.mi	L1547d4
	b	L15483c
L1548d4:
	add	x2, sp, #288
	add	x3, sp, #360
	mov	x0, x28
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L154678
L1548f4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	w20, [sp, #84]
	add	w20, w20, #1
	ldr	x0, [sp, #152]
	mov	x19, x0
	cmp	w20, #5
	b.ne	L15460c
	b	L154924
L154920:
	mov	x0, x19
L154924:
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L15492c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x22, [sp, #160]
	cbz	x22, L154a20
	mov	x0, x22
	mov	x1, x27
	bl	sub_1521a4
	mov	v8.16b, v0.16b
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2953216
	ldr	x1, [x8, #496]  // sel badges
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2940928
	ldr	x24, [x8, #3520]  // sel count
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2940928
	ldr	x23, [x8, #3008]  // sel bounds
	fmov	d11, #0.50000000
	fmov	d12, #12.00000000
	fmov	d13, #6.00000000
	ldr	x20, [sp, #40]
	cbz	x21, L1553b4
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2945024
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	fmul	d0, d3, d11
	fminnm	d0, d0, d12
	fmax	d10, d0, d13
	mov	x0, x20
	bl	sub_1556f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x22, x0
	str	x23, [sp, #152]
	b.eq	L154a50
	mov	x0, x22
	mov	x1, x27
	bl	sub_14f4dc
	b	L154a5c
L154a20:
	adrp	x8, #2985984
	ldr	x1, [x8, #3000]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2940928
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1555f4
L154a50:
	mov	x0, x20
	mov	x1, x27
	bl	sub_1557cc
L154a5c:
	mov	v9.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #136]
	adrp	x22, #2965504
	ldr	x0, [x22, #2784]
	adrp	x8, #2940928
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x22, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	str	x21, [sp, #144]
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	w2, #4
	mov	x3, x19
	mov	x4, x27
	bl	sub_1530f0
	ldr	x0, [x22, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	stp	x28, x27, [sp, #176]
	cbz	x0, L154c5c
	mov	x20, #0
	adrp	x8, #2940928
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2957312
	ldr	x23, [x8, #2744]  // sel CGPointValue
	fmov	d0, #-2.00000000
	fadd	d10, d9, d0
	adrp	x8, #2945024
	ldr	x25, [x8, #1552]  // sel isDescendantOfView:
	nop
	ldr	x8, [x8, #3160]
	str	x8, [sp, #168]
	adrp	x8, #2940928
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #128]
L154b6c:
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.hs	L154c5c
	mov	x0, x27
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d0, d10
	ccmp	x28, x26, #4, ge
	b.eq	L154c30
	mov	x0, x26
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L154c30
	mov	x0, x28
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L154c38
	adrp	x8, #2965504
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #168]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x27
	bl	imp_objc_msgSend
L154c30:
	mov	x0, x27
	bl	imp_objc_release
L154c38:
	mov	x0, x26
	bl	imp_objc_release
	add	x20, x20, #1
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x20, x0
	ldp	x28, x27, [sp, #176]
	b.lo	L154b6c
L154c5c:
	adrp	x8, #2588672
	ldr	x8, [x8, #760]
	str	x8, [sp, #240]
	adrp	x8, #1097728
	ldr	d0, [x8, #1776]
	str	d0, [sp, #248]
	adr	x8, #3340
	nop
	adrp	x9, #2666496
	add	x9, x9, #1440
	stp	x8, x9, [sp, #256]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #272]
	adrp	x8, #2945024
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	add	x2, sp, #240
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L154d9c
	str	x20, [sp, #128]
	mov	x20, #0
	adrp	x8, #2940928
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2949120
	ldr	x22, [x8, #2016]  // sel unsignedIntegerValue
	adrp	x8, #2940928
	ldr	x19, [x8, #2944]  // sel length
L154cdc:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L154d60
	mov	x0, x25
	bl	sub_155a80
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, L154d68
	b	L154dac
L154d60:
	mov	x0, x26
	bl	imp_objc_release
L154d68:
	mov	x0, x25
	bl	imp_objc_release
	add	x20, x20, #1
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x20, x0
	ldr	x27, [sp, #184]
	b.lo	L154cdc
L154d8c:
	mov	w19, #0
	ldr	x27, [sp, #104]
	ldp	x25, x26, [sp, #136]
	b	L155364
L154d9c:
	mov	w19, #0
	ldr	x27, [sp, #104]
	ldp	x25, x26, [sp, #136]
	b	L155368
L154dac:
	mov	x0, x25
	bl	imp_objc_release
	tbnz	x20, #63, L154d8c
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #184]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	mov	x0, x25
	bl	imp_objc_release
	cbz	x20, L154f8c
	sub	x25, x20, #1
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #184]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L154ecc
	mov	x0, x27
	bl	imp_objc_release
	b	L154ee4
L154e7c:
	mov	x0, x20
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x20
	mov	x20, x0
	adrp	x8, #2940928
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	mov	x20, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L154594
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #160]
	b	L15492c
L154ecc:
	mov	x0, x26
	bl	sub_155a80
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	tbz	w19, #0, L154f78
L154ee4:
	mov	x0, x26
	bl	imp_objc_release
L154eec:
	mov	x25, #0
	adrp	x8, #2957312
	ldr	x8, [x8, #2744]  // sel CGPointValue
	str	x8, [sp, #168]
	ldr	x19, [sp, #128]
L154f00:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	v10.16b, v1.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	fcmp	d9, d10
	fcsel	d9, d10, d9, mi
	add	x25, x25, #1
	cmp	x20, x25
	b.ne	L154f00
	ldr	x19, [sp, #168]
	b	L154f98
L154f78:
	mov	x0, x26
	bl	imp_objc_release
	cmp	x20, #1
	mov	x20, x25
	b.gt	L154eec
L154f8c:
	mov	x20, #0
	adrp	x8, #2957312
	ldr	x19, [x8, #2744]  // sel CGPointValue
L154f98:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x22, [sp, #120]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #128]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v13.16b, v10.16b
	cmp	x20, x0
	b.hs	L155098
	mov	x25, x20
	str	x19, [sp, #168]
	ldp	x22, x19, [sp, #120]
L15501c:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	v11.16b, v1.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	fcmp	d13, d11
	fcsel	d13, d11, d13, mi
	add	x25, x25, #1
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.lo	L15501c
L155098:
	ldp	x26, x1, [sp, #144]
	mov	x0, x26
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d11, d2, d0
	fsub	d0, d10, d9
	fmov	d12, xzr
	fmaxnm	d0, d0, d12
	fsub	d1, d11, d13
	fmaxnm	d1, d1, d12
	fadd	d15, d0, d1
	mov	x0, x28
	bl	sub_150c30
	fmov	d14, #5.00000000
	fadd	d0, d0, d14
	fmov	d1, #2.00000000
	fadd	d0, d0, d1
	fcmp	d15, d0
	fcsel	d0, d0, d15, mi
	fadd	d2, d9, d0
	mov	x0, x26
	mov	x1, x26
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	ldr	x25, [sp, #136]
	mov	x2, x25
	mov	x3, x28
	bl	sub_1508d4
	fcmp	d0, d9
	b.ls	L155348
	fadd	d0, d0, d14
	fsub	d0, d0, d10
	fmaxnm	d9, d0, d12
	fcmp	d9, #0.0
	b.ls	L155348
	adrp	x25, #2981888
	ldr	x1, [x25, #3088]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbnz	x0, L155178
	adrp	x8, #2961408
	ldr	x0, [x8, #3640]
	adrp	x8, #2945024
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x25, #3088]
	mov	x0, x26
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L155178:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x20, x0
	ldr	x22, [sp, #184]
	mov	x25, x19
	add	x19, sp, #360
	b.hs	L155254
	adrp	x8, #2936832
	ldr	x8, [x8, #3712]  // sel setTransform:
	str	x8, [sp, #168]
	adrp	x8, #2936832
	ldr	x26, [x8, #3936]  // sel addObject:
L1551ac:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	add	x8, sp, #360
	fmov	d1, xzr
	mov	v0.16b, v9.16b
	bl	imp_CGAffineTransformMakeTranslation
	ldp	q0, q1, [x19]
	stp	q0, q1, [sp, #288]
	ldr	q0, [x19, #32]
	str	q0, [sp, #320]
	add	x2, sp, #288
	mov	x0, x28
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.lo	L1551ac
L155254:
	fadd	d0, d13, d9
	fsub	d9, d0, d11
	fcmp	d9, #0.0
	b.le	L155338
	adrp	x8, #2961408
	ldr	x0, [x8, #2656]
	adrp	x8, #2936832
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	cbz	w0, L155338
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fsub	d0, d2, d9
	fmov	d1, #24.00000000
	fcmp	d0, d1
	b.le	L155338
	ldr	x19, [sp, #112]
	mov	x0, x19
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v15.16b, v3.16b
	adrp	x8, #2945024
	ldr	x1, [x8, #56]  // sel center
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v12.16b, v1.16b
	fsub	d2, d11, d9
	adrp	x8, #2945024
	ldr	x1, [x8, #1168]  // sel setBounds:
	mov	x0, x19
	mov	v0.16b, v14.16b
	mov	v1.16b, v10.16b
	mov	v3.16b, v15.16b
	bl	imp_objc_msgSend
	fmov	d0, #-0.50000000
	fmul	d0, d9, d0
	fadd	d0, d13, d0
	adrp	x8, #2940928
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x19
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2945024
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	x0, x19
	mov	w2, #4
	bl	imp_objc_msgSend
L155338:
	mov	x0, x25
	bl	imp_objc_release
	ldp	x25, x26, [sp, #136]
	ldr	x28, [sp, #176]
L155348:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	w19, #1
	ldr	x27, [sp, #104]
	fmov	d11, #0.50000000
	fmov	d12, #12.00000000
	fmov	d13, #6.00000000
L155364:
	ldr	x20, [sp, #128]
L155368:
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x20, [sp, #40]
	ldp	x23, x22, [sp, #152]
	tbnz	w19, #0, L155604
L1553b4:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2940928
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	mov	x0, x21
	bl	sub_1556f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x20, x0
	b.eq	L155424
	mov	x0, x20
	mov	x1, x19
	bl	sub_14f4dc
	b	L155430
L155424:
	mov	x0, x21
	mov	x1, x19
	bl	sub_1557cc
L155430:
	mov	v9.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	str	d9, [sp, #360]
	mov	x0, x20
	mov	x1, x19
	bl	sub_1521a4
	mov	v9.16b, v0.16b
	fmul	d0, d10, d11
	fminnm	d0, d0, d12
	fmax	d10, d0, d13
	mov	x8, #9218868437227405311
	fmov	d2, x8
	add	x3, sp, #360
	mov	x0, x19
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	w2, #4
	bl	sub_152394
	adrp	x26, #3006464
	ldr	x8, [x26, #904]
	cbnz	x8, L15549c
	adrp	x0, #2748416  // str "_TtC17TikTokCommentImpl18TTKCommentItemView"
	add	x0, x0, #3680
	bl	imp_NSClassFromString
	str	x0, [x26, #904]
L15549c:
	adrp	x8, #2940928
	ldr	x24, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L155528
	mov	x25, x0
	mov	x28, x23
	mov	w27, #0
	adrp	x8, #2936832
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
L1554d0:
	ldr	x2, [x26, #904]
	cbz	x2, L1554e8
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	w0, L155530
L1554e8:
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	x22, #0
	cset	w8, ne
	cmp	w27, #2
	b.hi	L155538
	add	w27, w27, #1
	mov	x25, x22
	cbnz	x22, L1554d0
	b	L155538
L155528:
	mov	x22, #0
	b	L155584
L155530:
	mov	w8, #1
	mov	x22, x25
L155538:
	cbz	w8, L155580
	ldr	x2, [x26, #904]
	cbz	x2, L155580
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x28
	cbz	w0, L155584
	mov	x8, #9218868437227405311
	fmov	d2, x8
	add	x3, sp, #360
	mov	x0, x22
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	w2, #5
	bl	sub_152394
	b	L155584
L155580:
	mov	x23, x28
L155584:
	ldr	d9, [sp, #360]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d10, d2, d0
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	x2, x21
	mov	x3, x20
	bl	sub_1508d4
L1555f4:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [sp, #40]
	ldr	x22, [sp, #160]
L155604:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x21, [sp, #48]
	ldp	x19, x22, [sp, #16]
L155614:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L15562c:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #2584576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L155684
	add	sp, sp, #512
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
L155684:
	bl	imp___stack_chk_fail

// @function 155688   
sub_155688:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1556c4
	adrp	x8, #2981888
	ldr	x1, [x8, #3072]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	sub_1541cc
L1556c4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1556e8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1556c4
L1556e8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1556f0   
sub_1556f0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2961408
	ldr	x0, [x23, #2656]
	adrp	x8, #2936832
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2936832
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L155750
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	b	L1557ac
L155750:
	cbz	x19, L155774
	adrp	x1, #2764800  // str "nameLabel"
	add	x1, x1, #160
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L155778
L155774:
	mov	x22, #0
L155778:
	ldr	x0, [x23, #2656]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
L1557ac:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1557cc   
sub_1557cc:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	sub_1556f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L155828
	mov	x0, x21
	mov	x1, x20
	bl	sub_14f4dc
	mov	v8.16b, v0.16b
	b	L15582c
L155828:
	fmov	d8, xzr
L15582c:
	adrp	x8, #2961408
	ldr	x0, [x8, #2656]
	adrp	x8, #2936832
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2936832
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x22, #0
	tbnz	w0, #0, L155884
	cbz	x19, L155884
	adrp	x1, #2764800  // str "iconImageView"
	add	x1, x1, #192
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
L155884:
	adrp	x8, #2961408
	ldr	x0, [x8, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1558e4
	adrp	x8, #2940928
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1558dc
	adrp	x8, #2940928
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L155920
L1558dc:
	mov	x0, x23
	bl	imp_objc_release
L1558e4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret
L155920:
	adrp	x8, #2940928
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1093632
	ldr	d0, [x8, #1856]
	fcmp	d9, d0
	b.le	L1558e4
	adrp	x8, #2936832
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2940928
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
	b	L1558e4

// @function 155980   
sub_155980:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	x22, [x0, #32]
	adrp	x8, #2945024
	ldr	x23, [x8, #2016]  // sel unsignedIntegerValue
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2936832
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2953216
	ldr	x25, [x8, #2744]  // sel CGPointValue
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	ldr	x21, [x21, #32]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, d9
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	ret

// @function 155a80   
sub_155a80:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2940928
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #2760704  // str "TagLabel"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L155ae0
	mov	w21, #1
	b	L155b8c
L155ae0:
	mov	x0, x19
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2961408
	ldr	x0, [x8, #2736]
	adrp	x8, #2940928
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2940928
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2764800  // str "\u00b7"
	add	x2, x2, #224
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L155b6c
	mov	w21, #1
	b	L155b84
L155b6c:
	adrp	x2, #2764800  // str "\u2022"
	add	x2, x2, #256
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
L155b84:
	mov	x0, x20
	bl	imp_objc_release
L155b8c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 155ba8   
sub_155ba8:
	sub	sp, sp, #304
	stp	d13, d12, [sp, #160]
	stp	d11, d10, [sp, #176]
	stp	d9, d8, [sp, #192]
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #3096]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x19, L155c18
	adrp	x1, #2764800  // str "authorLabel"
	add	x1, x1, #352
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	L155c1c
L155c18:
	mov	x28, #0
L155c1c:
	mov	x0, x28
	bl	sub_1556f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #3104]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2981888
	ldr	x1, [x8, #3112]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	sub_14e0f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	str	x26, [sp, #16]
	cbz	x0, L155d70
	cbz	x23, L155ca4
	mov	x0, x26
	mov	x1, x23
	bl	sub_151ff8
	tbnz	w0, #0, L155d70
L155ca4:
	adrp	x8, #2961408
	ldr	x0, [x8, #2568]
	adrp	x8, #2936832
	ldr	x24, [x8, #2720]  // sel shared
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2678784  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	cbz	w0, L155d4c
	cmp	x22, #0
	csel	x0, x19, x22, eq
	mov	x1, x26
	bl	sub_15263c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x21, L1561a8
	adrp	x8, #2961408
	ldr	x0, [x8, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2949120
	ldr	x1, [x8, #408]  // sel styleForUID:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x25, x20
	mov	x20, x26
	b	L155d54
L155d4c:
	mov	x24, #0
	mov	x21, #0
L155d54:
	mov	x0, x25
	bl	imp_objc_release
L155d5c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x20, x24
L155d70:
	cbz	x22, L155db8
	adrp	x8, #2981888
	ldr	x24, [x8, #2976]
	adrp	x8, #2961408
	ldr	x0, [x8, #2576]
	adrp	x8, #2936832
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L155dc0
L155db8:
	mov	x21, x20
	mov	x20, #0
L155dc0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x20
	bl	sub_14e23c
	adrp	x8, #2936832
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d2, d0
	str	x23, [sp, #24]
	b.pl	L155e04
	mov	x0, x20
	bl	imp_objc_release
	b	L155e50
L155e04:
	cbz	x20, L155e50
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2940928
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x28
	mov	x1, x19
	bl	sub_1557cc
	mov	v9.16b, v0.16b
	mov	w23, #1
	b	L155e6c
L155e50:
	mov	x20, #0
	mov	w23, #0
	adrp	x8, #2584576
	ldr	x8, [x8, #168]
	ldp	d8, d10, [x8]
	ldp	d11, d12, [x8, #16]
	fmov	d9, xzr
L155e6c:
	str	x27, [sp, #40]
	cbz	x19, L155e94
	adrp	x1, #2764800  // str "streakBadgeView"
	add	x1, x1, #384
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L155e98
L155e94:
	mov	x25, #0
L155e98:
	adrp	x24, #2940928
	str	x28, [sp, #32]
	str	x25, [sp, #8]
	cbz	w23, L155f34
	adrp	x8, #2961408
	ldr	x0, [x8, #2744]
	adrp	x8, #2936832
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	w0, L155f34
	adrp	x8, #2940928
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L155f34
	ldr	x1, [x24, #1408]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L155f34
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2940928
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fcmp	d9, d0
	fcsel	d9, d0, d9, mi
L155f34:
	ldr	x24, [x24, #1408]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #1093632
	ldr	d0, [x8, #2368]
	fadd	d0, d2, d0
	adrp	x8, #2940928
	ldr	x25, [x8, #1480]  // sel convertPoint:toView:
	fmov	d1, xzr
	mov	x0, x28
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	fmov	d0, #5.00000000
	fadd	d0, d9, d0
	fmov	d2, #20.00000000
	fadd	d0, d0, d2
	fcmp	d13, d0
	fcsel	d2, d0, d13, mi
	mov	x0, x19
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	x2, x20
	mov	x3, x22
	bl	sub_1508d4
	mov	v8.16b, v0.16b
	ldr	x27, [sp, #40]
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L156134
	adrp	x8, #2977792
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	cset	w8, eq
	eor	w9, w23, #0x1
	orr	w8, w9, w8
	tbnz	w8, #0, L1560e8
	adrp	x8, #2936832
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1560e8
	ldr	x23, [sp, #40]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d1, xzr
	mov	x0, x19
	mov	x1, x25
	mov	v0.16b, v8.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2940928
	ldr	x1, [x8, #56]  // sel center
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #-0.50000000
	fmul	d0, d2, d0
	fadd	d0, d9, d0
	fmov	d1, #4.00000000
	fadd	d1, d8, d1
	fsub	d0, d1, d0
	fcmp	d0, #0.0
	b.le	L1560e8
	add	x23, sp, #96
	add	x8, sp, #96
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	b	L156104
L1560e8:
	add	x23, sp, #96
	adrp	x8, #2580480
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #96]
	ldr	q0, [x8, #32]
	str	q0, [sp, #128]
L156104:
	ldp	q0, q1, [x23]
	ldr	q2, [x23, #32]
	stp	q1, q2, [sp, #64]
	str	q0, [sp, #48]
	adrp	x8, #2932736
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	ldr	x27, [sp, #40]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L156134:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	ldp	d9, d8, [sp, #192]
	ldp	d11, d10, [sp, #176]
	ldp	d13, d12, [sp, #160]
	add	sp, sp, #304
	ret
L1561a8:
	mov	x24, #0
	b	L155d5c

// @function 1561b0   
sub_1561b0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_1562c0
	adrp	x21, #2977792
	ldr	x1, [x21, #3072]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1562a4
	ldr	x20, [x21, #3072]
	adrp	x8, #2957312
	ldr	x0, [x8, #2576]
	adrp	x8, #2932736
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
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
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2580480
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1089536
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #756
	nop
	adrp	x9, #2580480
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #2580480
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L1562a4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1562c0   
sub_1562c0:
	sub	sp, sp, #112
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L15632c
	adrp	x1, #2744320  // str "commentModel"
	add	x1, x1, #3776
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L156330
	adrp	x1, #2744320  // str "author"
	add	x1, x1, #448
	mov	x0, x21
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L156334
L15632c:
	mov	x21, #0
L156330:
	mov	x22, #0
L156334:
	mov	x0, x22
	bl	sub_14de70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x19, L15637c
	adrp	x1, #2760704  // str "nameLabel"
	add	x1, x1, #160
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L156380
L15637c:
	mov	x21, #0
L156380:
	mov	x0, x21
	bl	sub_1556f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x19, L1563b8
	adrp	x1, #2744320  // str "contentView"
	add	x1, x1, #768
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1563bc
L1563b8:
	mov	x23, #0
L1563bc:
	adrp	x8, #2957312
	ldr	x0, [x8, #2744]
	adrp	x8, #2932736
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2932736
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x22, L1564d8
	tbz	w0, #0, L1564d8
	mov	x0, x22
	mov	x1, x20
	bl	sub_14e23c
	adrp	x8, #2932736
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2936832
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x22
	mov	x1, x23
	bl	sub_1521a4
	mov	v9.16b, v0.16b
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	fmov	d1, #12.00000000
	fminnm	d0, d0, d1
	fmov	d1, #6.00000000
	fmax	d8, d0, d1
	mov	x0, x21
	mov	x1, x23
	bl	sub_1557cc
	str	d0, [sp, #8]
	fmov	d2, #30.00000000
	add	x3, sp, #8
	mov	x0, x23
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	w2, #5
	bl	sub_152394
	ldr	d10, [sp, #8]
	mov	x0, x23
	mov	x1, #0
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	bl	sub_15258c
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d0, d2, d0
	fcmp	d8, d0
	fcsel	d2, d8, d0, mi
	mov	x0, x19
	mov	x1, x23
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	x2, x20
	mov	x3, x22
	bl	sub_1508d4
	b	L15650c
L1564d8:
	adrp	x8, #2977792
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2932736
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L15650c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 156550   
sub_156550:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L15658c
	adrp	x8, #2977792
	ldr	x1, [x8, #3072]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	sub_1562c0
L15658c:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1565b0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L15658c
L1565b0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1565b8   
sub_1565b8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1565fc
	adrp	x1, #2760704  // str "authorButton"
	add	x1, x1, #480
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L156600
L1565fc:
	mov	x20, #0
L156600:
	adrp	x8, #2957312
	ldr	x0, [x8, #2744]
	adrp	x8, #2932736
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2932736
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1567dc
	cbz	x19, L15669c
	adrp	x1, #2756608  // str "viewModel"
	add	x1, x1, #3584
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1566a0
	adrp	x1, #2691072  // str "model"
	add	x1, x1, #2880
	mov	x0, x24
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1566a0
	mov	x25, x0
	adrp	x1, #2744320  // str "author"
	add	x1, x1, #448
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L1566a4
L15669c:
	mov	x24, #0
L1566a0:
	mov	x23, #0
L1566a4:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2977792
	ldr	x24, [x8, #3096]
	mov	x0, x23
	bl	sub_14de70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
	cbz	x23, L156708
	adrp	x1, #2707456  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x23
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L15670c
L156708:
	mov	x24, #0
L15670c:
	adrp	x8, #2977792
	ldr	x25, [x8, #3112]
	adrp	x8, #2957312
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x2, x24, xzr, ne
	mov	x0, x20
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	cbz	x19, L156770
	adrp	x1, #2760704  // str "timeStampLabel"
	add	x1, x1, #512
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L156774
L156770:
	mov	x25, #0
L156774:
	adrp	x8, #2977792
	ldr	x26, [x8, #3104]
	adrp	x8, #2957312
	ldr	x0, [x8, #2656]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x2, x25, xzr, ne
	mov	x0, x20
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2940928
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1567dc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 156800   
sub_156800:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #3016]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L156838
	bl	imp_objc_release
	b	L1568bc
L156838:
	adrp	x8, #2977792
	ldr	x1, [x8, #2984]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1568bc
	adrp	x8, #2977792
	ldr	x1, [x8, #3008]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L156880
	bl	imp_objc_release
	b	L1568b0
L156880:
	adrp	x8, #2936832
	ldr	x1, [x8, #1648]  // sel textColor
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_14fc88
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L1568bc
L1568b0:
	mov	x0, x19
	mov	x1, #0
	bl	sub_14e23c
L1568bc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1568d0   
sub_1568d0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1569bc
	adrp	x23, #2957312
	ldr	x0, [x23, #2928]
	adrp	x8, #2932736
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2949120
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1569b4
	ldr	x0, [x23, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2940928
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L1569b4
	mov	x0, x19
	mov	x1, x20
	bl	sub_da41c
L1569b4:
	mov	x0, x20
	bl	imp_objc_release
L1569bc:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1569e8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1569bc
L1569e8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1569f0   
sub_1569f0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L156a50
	adrp	x8, #2957312
	ldr	x0, [x8, #2928]
	adrp	x8, #2932736
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x20, #32]
	adrp	x8, #2949120
	ldr	x1, [x8, #2768]  // sel noteNickname:ofUser:
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L156a50:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L156a78
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L156a50
L156a78:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 156a80   
sub_156a80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L156ad4
	adrp	x8, #2957312
	ldr	x0, [x8, #2928]
	adrp	x8, #2932736
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2949120
	ldr	x1, [x8, #2192]  // sel learnUser:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L156ad4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L156af8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L156ad4
L156af8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 156b00   
sub_156b00:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x19, x1
	adrp	x8, #2580480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	str	w19, [sp, #80]
	tbz	w19, #0, L156b58
	str	xzr, [sp, #64]
	mov	x24, #0
	str	xzr, [sp, #8]
	mov	w21, #1
	b	L156d88
L156b58:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L156c38
	adrp	x1, #2723840  // str "chat"
	add	x1, x1, #2912
	mov	x0, x19
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L156c38
	mov	x21, x0
	mov	x25, x20
	adrp	x1, #2756608  // str "peerUser"
	add	x1, x1, #3936
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L156c40
	adrp	x8, #2957312
	ldr	x0, [x8, #2928]
	adrp	x8, #2932736
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2949120
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbnz	x0, L156cf8
	adrp	x1, #2682880  // str "userID"
	add	x1, x1, #1760
	mov	x0, x20
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L156c48
	mov	x0, x24
	bl	imp_objc_retain
	b	L156c60
L156c38:
	mov	x24, #0
	b	L156d28
L156c40:
	mov	x24, #0
	b	L156d24
L156c48:
	adrp	x1, #2678784  // str "uid"
	add	x1, x1, #2048
	mov	x0, x20
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L156c60:
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2957312
	ldr	x0, [x8, #2632]
	adrp	x8, #2932736
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2932736
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L156ca4
	mov	x0, x23
	bl	imp_objc_retain
	b	L156cd8
L156ca4:
	adrp	x8, #2936832
	ldr	x24, [x8, #936]  // sel stringValue
	adrp	x8, #2932736
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L156ce0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L156cd8:
	mov	x24, x0
	b	L156ce4
L156ce0:
	mov	x24, #0
L156ce4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x21, x24
L156cf8:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L156d24:
	mov	x20, x25
L156d28:
	mov	x0, x19
	bl	imp_objc_release
	cbz	x24, L15713c
	adrp	x8, #2957312
	ldr	x0, [x8, #2928]
	adrp	x8, #2932736
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #408]  // sel styleForUID:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x21, [sp, #64]
	cmp	x21, #0
	cset	w21, eq
	str	x24, [sp, #8]
L156d88:
	adrp	x8, #2936832
	ldr	x27, [x8, #1304]  // sel subviews
	str	x20, [sp, #16]
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2936832
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w19, #0
	adrp	x8, #2932736
	ldr	x10, [x8, #3520]  // sel count
	nop
	adrp	x9, #2932736
	ldr	x8, [x8, #3920]
	stp	x8, x10, [sp, #24]
	ldr	w8, [sp, #80]
	orr	w8, w21, w8
	str	w8, [sp, #84]
	ldr	x8, [x9, #2776]
	str	x8, [sp, #48]
	adrp	x21, #2957312
L156df8:
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	x0, L1570e0
	str	w19, [sp, #44]
	adrp	x8, #2957312
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #144
	add	x3, sp, #208
	str	x0, [sp, #120]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	w19, [sp, #84]
	cbz	x0, L1570b4
	mov	x28, x0
	ldr	x8, [sp, #160]
	ldr	x26, [x8]
L156e68:
	mov	x23, #0
	adrp	x8, #2932736
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #128]
	adrp	x8, #2936832
	ldr	x9, [x8, #1504]  // sel addObjectsFromArray:
	adrp	x8, #2932736
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	stp	x8, x9, [sp, #96]
	adrp	x8, #2945024
	ldr	x8, [x8, #488]  // sel hasNickColor
	str	x8, [sp, #72]
	adrp	x8, #2932736
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #88]
	adrp	x8, #2932736
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #56]
	str	x28, [sp, #112]
L156ebc:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L156ed4
	ldr	x0, [sp, #120]
	bl	imp_objc_enumerationMutation
L156ed4:
	ldr	x8, [sp, #152]
	ldr	x20, [x8, x23, lsl #3]
	ldr	x0, [x21, #2656]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbz	w0, L156f80
	mov	x28, x25
	mov	x25, x21
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #3016]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2977792
	ldr	x1, [x8, #2984]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	orr	x8, x20, x0
	cbz	x8, L157064
	cmp	x21, #0
	cset	w8, eq
	orr	w8, w19, w8
	tbz	w8, #0, L156fac
	tbnz	w19, #0, L156fc0
L156f60:
	cbz	x20, L157064
	ldp	x0, x1, [sp, #64]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L157064
	mov	x0, x22
	mov	x1, #0
	bl	sub_14e23c
	b	L157064
L156f80:
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #104]
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L157080
L156fac:
	mov	x0, x21
	ldr	x1, [sp, #96]
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L156f60
L156fc0:
	adrp	x8, #2977792
	ldr	x1, [x8, #2984]
	mov	x0, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	mov	x1, #0
	bl	sub_14e23c
	adrp	x8, #2977792
	ldr	x1, [x8, #3000]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x27
	mov	x27, x24
	mov	x24, x0
	ldr	x1, [sp, #88]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x24, x27
	mov	x27, x19
	ldr	w19, [sp, #84]
	bl	imp_objc_release
	ldr	w8, [sp, #80]
	tbnz	w8, #0, L157064
	adrp	x10, #2998272
	ldr	w8, [x10, #932]
	add	w9, w8, #1
	str	w9, [x10, #932]
	cmp	w8, #5
	b.gt	L157064
	adrp	x8, #2953216
	ldr	x0, [x8, #2560]
	str	x24, [sp]
	ldr	x1, [sp, #56]
	adrp	x2, #2756608  // str "inbox: a name wore another account's style \u2014 cleared (peer %@)"
	add	x2, x2, #544
	bl	imp_objc_msgSend
L157064:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x21, x25
	mov	x25, x28
	ldr	x28, [sp, #112]
L157080:
	mov	x0, x22
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x28
	b.lo	L156ebc
	add	x2, sp, #144
	add	x3, sp, #208
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L156e68
L1570b4:
	ldr	x19, [sp, #120]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w19, [sp, #44]
	add	w19, w19, #1
	mov	x20, x25
	cmp	w19, #10
	b.ne	L156df8
	b	L1570e4
L1570e0:
	mov	x25, x20
L1570e4:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldp	x0, x20, [sp, #8]
L1570f8:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2576384
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L157144
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	ret
L15713c:
	mov	x0, x24
	b	L1570f8
L157144:
	bl	imp___stack_chk_fail

// @function 157148   
sub_157148:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L157170
	mov	x0, x19
	mov	w1, #0
	bl	sub_156b00
L157170:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L157194
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L157170
L157194:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 15719c   
sub_15719c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CACurrentMediaTime
	adrp	x8, #2998272
	ldr	d1, [x8, #936]
	fsub	d1, d0, d1
	adrp	x9, #1085440
	ldr	d2, [x9, #1576]
	fcmp	d1, d2
	b.mi	L1571cc
	str	d0, [x8, #936]
	bl	sub_14bb64
L1571cc:
	ldp	x29, x30, [sp], #16
	ret
	cmp	w1, #1
	b.ne	L1571e8
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp], #16
	b	imp_objc_end_catch
L1571e8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1571f0   
sub_1571f0:
	sub	sp, sp, #144
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #2400256
	add	x1, x1, #264
	bl	sub_1575f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2953216
	ldr	x0, [x8, #2656]
	adrp	x8, #2928640
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L157550
	adrp	x1, #1994752
	add	x1, x1, #3030
	mov	x0, x19
	bl	sub_1575f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1572a4
	adrp	x1, #2682880  // str "user"
	add	x1, x1, #1920
	mov	x0, x21
	bl	sub_14f5e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L1572a8
L1572a4:
	mov	x22, #0
L1572a8:
	mov	x0, x22
	bl	sub_14de70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2973696
	ldr	x24, [x8, #2976]
	adrp	x8, #2953216
	ldr	x0, [x8, #2576]
	adrp	x8, #2928640
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	sub_14e23c
	adrp	x8, #2928640
	ldr	x1, [x8, #2968]  // sel contentView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x23, L157408
	adrp	x8, #2932736
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cbz	x25, L157408
	adrp	x8, #2932736
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1573c8
	cmp	x26, x24
	b.eq	L1573c8
	adrp	x8, #2932736
	ldr	x27, [x8, #1232]  // sel layoutIfNeeded
	mov	x28, x26
L15738c:
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x26, L1573c8
	mov	x28, x26
	cmp	x26, x24
	b.ne	L15738c
L1573c8:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2928640
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.pl	L157440
	adrp	x8, #2973696
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	b	L15741c
L157408:
	adrp	x8, #2973696
	ldr	x1, [x8, #3000]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
L15741c:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	b	L157530
L157440:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2932736
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x20
	mov	x1, x24
	bl	sub_1521a4
	mov	v8.16b, v0.16b
	fmov	d0, #0.50000000
	fmul	d0, d9, d0
	fmov	d1, #12.00000000
	fminnm	d0, d0, d1
	fmov	d1, #6.00000000
	fmax	d9, d0, d1
	mov	x0, x20
	mov	x1, x24
	bl	sub_14f4dc
	str	d0, [sp, #8]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	fmov	d2, #30.00000000
	add	x3, sp, #8
	mov	x1, x24
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	w2, #2
	bl	sub_152394
	mov	x0, x25
	bl	imp_objc_release
	ldr	d10, [sp, #8]
	mov	x0, x24
	mov	x1, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	sub_15258c
	mov	v9.16b, v0.16b
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d0, d2, d0
	fcmp	d9, d0
	fcsel	d2, d9, d0, mi
	mov	x0, x19
	mov	x1, x24
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	x2, x23
	mov	x3, x20
	bl	sub_1508d4
L157530:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L157550:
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
	add	sp, sp, #144
	b	imp_objc_release

// @function 157584   
sub_157584:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2932736
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1575c4
	mov	x0, x19
	bl	sub_1571f0
L1575c4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1575e8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1575c4
L1575e8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1575f0   
sub_1575f0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L157680
	mov	x0, x19
	bl	imp_object_getClass
	mov	x1, x20
	bl	imp_class_getInstanceVariable
	mov	x20, x0
	cbz	x0, L157684
	mov	x0, x20
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L157664
	ldrb	w8, [x0]
	cbz	w8, L157664
	cmp	w8, #64
	b.ne	L157680
	mov	x0, x19
	mov	x1, x20
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L157684
L157664:
	mov	x0, x20
	bl	imp_ivar_getOffset
	ldr	x20, [x19, x0]
	cmp	x20, #256, lsl #12
	b.lo	L157680
	tst	x20, #0x7
	b.eq	L1576a4
L157680:
	mov	x20, #0
L157684:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
L1576a4:
	tbnz	x20, #63, L1576b4
	mov	x0, x20
	bl	imp_malloc_zone_from_ptr
	cbz	x0, L157680
L1576b4:
	adrp	x8, #2953216
	ldr	x21, [x8, #3864]
	adrp	x8, #2928640
	ldr	x22, [x8, #2928]  // sel class
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x23, xzr, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	b	L157684

// @function 15770c   
sub_15770c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L157724
	ldp	x29, x30, [sp], #16
	ret
L157724:
	adrp	x0, #2400256
	add	x0, x0, #292
	bl	imp_objc_getClass
	adrp	x8, #2945024
	ldr	x1, [x8, #2784]  // sel logoImage
	adr	x2, #24
	nop
	adrp	x3, #2998272
	add	x3, x3, #944
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 157750   
sub_157750:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #2953216
	ldr	x0, [x8, #2664]
	adrp	x8, #2932736
	ldr	x1, [x8, #1096]  // sel imageNamed:
	adrp	x2, #2756608  // str "cld_splash_logo_cloud"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1577a0
	mov	x0, x19
	bl	imp_objc_retain
	b	L1577bc
L1577a0:
	adrp	x8, #2998272
	ldr	x8, [x8, #944]
	mov	x0, x21
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1577bc:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1577dc   
sub_1577dc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x22, #2953216
	ldr	x0, [x22, #2568]
	adrp	x8, #2928640
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2670592  // str "region.index"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	sub	x20, x21, #58
	cmp	x20, #6
	b.hi	L1578a4
	ldr	x0, [x22, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2670592  // str "feature.regionSpoof"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	cbz	w0, L1578ac
	adrp	x8, #2953216
	ldr	x0, [x8, #2632]
	lsl	x8, x20, #5
	adrp	x9, #2654208
	add	x9, x9, #1504
	ldr	x2, [x9, x8]
	adrp	x8, #2932736
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	mov	x20, x0
	b	L1578b0
L1578a4:
	mov	x20, #0
	b	L1578b8
L1578ac:
	mov	x20, #0
L1578b0:
	mov	x0, x19
	bl	imp_objc_release
L1578b8:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1578cc   
sub_1578cc:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x25, #0
	adrp	x8, #2932736
	ldr	x22, [x8, #568]  // sel stringWithUTF8String:
	adrp	x8, #2928640
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x26, #2953216
	adrp	x27, #2654208
	add	x27, x27, #1504
L157924:
	ldr	x0, [x26, #2632]
	ldr	x2, [x27, x25]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	w24, L157970
	add	x25, x25, #32
	cmp	x25, #224
	b.ne	L157924
	b	L157a1c
L157970:
	adrp	x8, #2928640
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1579e8
	adrp	x8, #2932736
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x26, #2632]
	add	x8, x27, x25
	ldr	x2, [x8, #24]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	w21, L157a1c
L1579e8:
	ldr	x0, [x26, #2632]
	add	x8, x27, x25
	ldp	x8, x9, [x8, #8]
	adrp	x10, #2932736
	ldr	x1, [x10, #352]  // sel stringWithFormat:
	stp	x9, x8, [sp]
	adrp	x2, #2756608  // str "%s %s"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L157a20
L157a1c:
	mov	x21, #0
L157a20:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 157a54   
sub_157a54:
	mov	w0, #65
	ret

// @function 157a5c   
sub_157a5c:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2576384
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	sub	w8, w0, #58
	cmp	w8, #6
	b.hi	L157b9c
	mov	w20, w8
	adrp	x8, #2953216
	ldr	x0, [x8, #3392]
	adrp	x8, #2936832
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #2686976  // str "ru_RU"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, #2953216
	ldr	x0, [x23, #2632]
	adrp	x8, #2654208
	add	x8, x8, #1504
	add	x25, x8, x20, lsl #5
	ldr	x2, [x25, #24]
	adrp	x8, #2932736
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2932736
	ldr	x1, [x8, #3664]  // sel uppercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #2792]  // sel localizedStringForCountryCode:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2670592  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #2632]
	ldp	x9, x8, [x25, #8]
	adrp	x10, #2932736
	ldr	x1, [x10, #352]  // sel stringWithFormat:
	stp	x9, x24, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2756608  // str "%s %s \u00b7 %@"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	b	L157ea8
L157b9c:
	cmp	w0, #57
	b.ls	L157bb0
	adrp	x23, #2678784  // str "\u2014"
	add	x23, x23, #3296
	b	L157eac
L157bb0:
	adrp	x28, #2953216
	ldr	x8, [x28, #2632]
	mov	w9, w0
	lsl	x9, x9, #5
	adrp	x10, #2654208
	add	x10, x10, #1728
	ldr	x2, [x10, x9]
	adrp	x9, #2932736
	ldr	x1, [x9, #568]  // sel stringWithUTF8String:
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2953216
	ldr	x0, [x8, #2568]
	adrp	x8, #2928640
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2670592  // str "app.language"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2686976  // str "ru"
	add	x8, x8, #2976
	adrp	x9, #2686976  // str "ru_RU"
	add	x9, x9, #3008
	adrp	x10, #2686976  // str "uk"
	add	x10, x10, #3040
	stp	x8, x10, [sp, #32]
	adrp	x8, #2686976  // str "uk_UA"
	add	x8, x8, #3072
	stp	x9, x8, [sp, #56]
	adrp	x8, #2686976  // str "be"
	add	x8, x8, #3104
	adrp	x9, #2686976  // str "be_BY"
	add	x9, x9, #3136
	str	x8, [sp, #48]
	str	x9, [sp, #72]
	adrp	x8, #2953216
	ldr	x0, [x8, #2584]
	adrp	x8, #2928640
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #56
	add	x3, sp, #32
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2953216
	ldr	x22, [x8, #3392]
	adrp	x8, #2932736
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2686976  // str "en_US"
	add	x8, x8, #3200
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2936832
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2932736
	ldr	x24, [x8, #3664]  // sel uppercaseString
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2945024
	ldr	x1, [x8, #2792]  // sel localizedStringForCountryCode:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L157d3c
	mov	x0, x27
	bl	imp_objc_retain
	b	L157d50
L157d3c:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L157d50:
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [x28, #2632]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L157e4c
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2936832
	ldr	x25, [x8, #600]  // sel characterAtIndex:
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	sub	w8, w26, #65
	adrp	x25, #2756608  // str "\ud83c\udff3"
	add	x25, x25, #928
	cmp	w8, #25
	b.hi	L157e40
	sub	w8, w0, #65
	and	w8, w8, #0xffff
	cmp	w8, #25
	b.hi	L157e40
	mov	w8, #55356
	strh	w8, [sp, #80]
	mov	w9, #-8795
	add	w10, w26, w9
	strh	w10, [sp, #82]
	strh	w8, [sp, #84]
	add	w8, w0, w9
	strh	w8, [sp, #86]
	ldr	x0, [x28, #2632]
	adrp	x8, #2945024
	ldr	x1, [x8, #2800]  // sel stringWithCharacters:length:
	add	x2, sp, #80
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
L157e40:
	mov	x0, x24
	bl	imp_objc_release
	b	L157e54
L157e4c:
	adrp	x25, #2756608  // str "\ud83c\udff3"
	add	x25, x25, #928
L157e54:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x25, x22, [sp]
	adrp	x2, #2674688  // str "%@ %@"
	add	x2, x2, #992
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
L157ea8:
	bl	imp_objc_release
L157eac:
	ldr	x8, [sp, #88]
	adrp	x9, #2576384
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L157ee8
	mov	x0, x23
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	b	imp_objc_autoreleaseReturnValue
L157ee8:
	bl	imp___stack_chk_fail

// @function 157eec   
sub_157eec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x21, #2953216
	ldr	x0, [x21, #2568]
	adrp	x8, #2928640
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2670592  // str "feature.regionSpoof"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	adrp	x8, #2998272
	strb	w0, [x8, #952]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2928640
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2670592  // str "region.index"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	sub	x8, x19, #58
	cmp	x8, #6
	b.hi	L157fcc
	mov	x19, #0
	adrp	x9, #2654208
	add	x9, x9, #1504
	add	x8, x9, x8, lsl #5
	ldr	x20, [x8, #24]
	adrp	x21, #2654208
	add	x21, x21, #1728
L157fa8:
	ldr	x0, [x21]
	mov	x1, x20
	bl	imp_strcmp
	cbz	w0, L157fcc
	add	x19, x19, #1
	add	x21, x21, #32
	cmp	x19, #58
	b.ne	L157fa8
	b	L157fdc
L157fcc:
	cmp	x19, #57
	b.hi	L157fdc
	sxtw	x22, w19
	b	L157fe0
L157fdc:
	mov	x22, #0
L157fe0:
	adrp	x21, #2953216
	ldr	x0, [x21, #2632]
	adrp	x23, #2654208
	add	x23, x23, #1728
	add	x20, x23, x22, lsl #5
	ldr	x2, [x20]
	adrp	x8, #2932736
	ldr	x19, [x8, #568]  // sel stringWithUTF8String:
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x24, #2969600
	ldr	x8, [x24, #3120]
	str	x0, [x24, #3120]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x24, #3120]
	adrp	x8, #2928640
	ldr	x1, [x8, #3664]  // sel uppercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2969600
	ldr	x8, [x9, #3128]
	str	x0, [x9, #3128]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #2632]
	ldr	x2, [x20, #8]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	nop
	ldr	x8, [x24, #3136]
	str	x0, [x24, #3136]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x24, #3136]
	adrp	x8, #2924544
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x0, [x24, #3136]
	cmp	x8, #2
	b.ls	L1580bc
	adrp	x8, #2928640
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1580c0
L1580bc:
	bl	imp_objc_retain
L1580c0:
	adrp	x9, #2969600
	ldr	x8, [x9, #3144]
	str	x0, [x9, #3144]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x24, #3136]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L158108
	ldr	x0, [x24, #3136]
	adrp	x8, #2928640
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L158110
L158108:
	adrp	x0, #2666496  // str ""
	add	x0, x0, #2368
L158110:
	adrp	x9, #2969600
	ldr	x8, [x9, #3152]
	str	x0, [x9, #3152]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #2632]
	add	x20, x23, x22, lsl #5
	ldr	x2, [x20, #16]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2969600
	ldr	x8, [x9, #3160]
	str	x0, [x9, #3160]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #2632]
	ldr	x2, [x20, #24]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2969600
	ldr	x8, [x9, #3168]
	str	x0, [x9, #3168]
	mov	x0, x8
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 158190   
sub_158190:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L158204
	adrp	x8, #2994176
	ldr	x20, [x8, #960]
	cbz	x20, L1581d4
	adrp	x0, #2752512  // str "region"
	add	x0, x0, #896
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	blr	x20
	mov	x29, x29
	b	L1581f0
L1581d4:
	adrp	x8, #2928640
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2752512  // str "region"
	add	x2, x2, #896
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
L1581f0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L158208
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L158204:
	mov	x20, #0
L158208:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 158220   
sub_158220:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_157eec
	adrp	x8, #2994176
	ldrb	w8, [x8, #952]
	cbz	w8, L158280
	adrp	x8, #2969600
	ldr	x0, [x8, #3128]
	adrp	x8, #2924544
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L158280
	adrp	x8, #2994176
	ldr	x8, [x8, #984]
	cmn	x8, #1
	b.ne	L158288
L158260:
	adrp	x8, #2994176
	ldr	x8, [x8, #1000]
	cmn	x8, #1
	b.ne	L1582a0
L158270:
	adrp	x8, #2994176
	ldr	x8, [x8, #968]
	cmn	x8, #1
	b.ne	L1582b8
L158280:
	ldp	x29, x30, [sp], #16
	ret
L158288:
	adrp	x0, #2994176
	add	x0, x0, #984
	adrp	x1, #2650112
	add	x1, x1, #3616
	bl	imp_dispatch_once
	b	L158260
L1582a0:
	adrp	x0, #2994176
	add	x0, x0, #1000
	adrp	x1, #2650112
	add	x1, x1, #3648
	bl	imp_dispatch_once
	b	L158270
L1582b8:
	adrp	x0, #2994176
	add	x0, x0, #968
	adrp	x1, #2650112
	add	x1, x1, #3584
	bl	imp_dispatch_once
	b	L158280

// @function 1582d0   
sub_1582d0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #528
	adrp	x8, #2572288
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	adrp	x8, #2752512  // str "TTNetworkManagerChromium"
	add	x8, x8, #992
	adrp	x9, #2727936  // str "TTNetworkManager"
	add	x9, x9, #4000
	stp	x8, x9, [sp, #128]
	adrp	x8, #2949120
	ldr	x0, [x8, #2592]
	adrp	x8, #2924544
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #128
	str	x1, [sp, #24]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2924544
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	add	x3, sp, #144
	mov	x19, x0
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1584c8
	mov	x20, x0
	ldr	x8, [sp, #288]
	ldr	x21, [x8]
L158378:
	mov	x27, #0
	adrp	x8, #2940928
	ldr	x26, [x8, #1232]  // sel instancesRespondToSelector:
	adrp	x8, #2924544
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #48]
L158390:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1583a8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1583a8:
	ldr	x8, [sp, #280]
	ldr	x28, [x8, x27, lsl #3]
	mov	x0, x28
	bl	imp_NSClassFromString
	cbz	x0, L15849c
	mov	x22, x0
	adrp	x0, #2752512  // str "pickCommonParams:"
	add	x0, x0, #1024
	bl	imp_NSSelectorFromString
	mov	x25, x0
	adrp	x0, #2752512  // str "pickCommonParams"
	add	x0, x0, #1056
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x0, #2752512  // str "pickCommonParams:commonParamLevel:"
	add	x0, x0, #1088
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x22
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L158420
	mov	x0, x22
	mov	x1, x25
	adr	x2, #4296
	nop
	adrp	x3, #2994176
	add	x3, x3, #1008
	b	L15844c
L158420:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L158450
	mov	x0, x22
	mov	x1, x24
	adr	x2, #4472
	nop
	adrp	x3, #2994176
	add	x3, x3, #1016
L15844c:
	bl	sub_159430
L158450:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L158480
	mov	x0, x22
	mov	x1, x23
	adr	x2, #4516
	nop
	adrp	x3, #2994176
	add	x3, x3, #1024
	bl	sub_159430
L158480:
	adrp	x8, #2949120
	ldr	x0, [x8, #2560]
	str	x28, [sp]
	ldr	x1, [sp, #48]
	adrp	x2, #2752512  // str "region: installed network hooks on %@"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
L15849c:
	add	x27, x27, #1
	cmp	x27, x20
	b.lo	L158390
	add	x2, sp, #272
	add	x3, sp, #144
	mov	x0, x19
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L158378
L1584c8:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x23, #2396160
	add	x23, x23, #2829
	str	x23, [sp, #272]
	adrp	x0, #2756608  // str "isProhibited"
	add	x0, x0, #384
	bl	imp_NSSelectorFromString
	adr	x8, #8556
	nop
	stp	x0, x8, [sp, #280]
	adrp	x8, #2994176
	add	x8, x8, #1088
	str	x8, [sp, #296]
	strb	wzr, [sp, #304]
	adrp	x8, #2396160
	add	x8, x8, #2862
	adrp	x9, #2392064
	add	x9, x9, #3618
	stp	x8, x9, [sp, #312]
	adrp	x0, #2756608  // str "isGeoBlockedProfile"
	add	x0, x0, #416
	bl	imp_NSSelectorFromString
	adr	x8, #8616
	nop
	stp	x0, x8, [sp, #328]
	adrp	x8, #2994176
	add	x8, x8, #1096
	str	x8, [sp, #344]
	strb	wzr, [sp, #352]
	adrp	x8, #2396160
	add	x8, x8, #2908
	adrp	x9, #2396160
	add	x9, x9, #2945
	stp	x8, x9, [sp, #360]
	adrp	x0, #2756608  // str "isGeoBlocked:"
	add	x0, x0, #448
	bl	imp_NSSelectorFromString
	mov	x27, #0
	adr	x8, #8672
	nop
	stp	x0, x8, [sp, #376]
	adrp	x8, #2994176
	add	x8, x8, #1104
	str	x8, [sp, #392]
	mov	w8, #1
	strb	w8, [sp, #400]
	adrp	x8, #2396160
	add	x8, x8, #2979
	str	x8, [sp, #408]
	adrp	x8, #2928640
	ldr	x20, [x8, #568]  // sel stringWithUTF8String:
	adrp	x28, #2949120
	adrp	x21, #2756608  // str "region: \u0433\u0435\u043e-\u0433\u0435\u0439\u0442 %@ \u2014 \u043a\u043b\u0430\u0441\u0441\u0430 \u043d\u0435\u0442"
	add	x21, x21, #480
	adrp	x8, #2924544
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #8]
	adrp	x22, #2756608  // str "region: \u0433\u0435\u043e-\u0433\u0435\u0439\u0442 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u2014 %@"
	add	x22, x22, #512
	add	x25, sp, #272
L1585bc:
	ldr	x0, [x28, #2632]
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_NSClassFromString
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, L158610
	add	x8, x25, x27
	ldrb	w9, [x8, #32]
	ldp	x26, x24, [x8, #8]
	ldr	x25, [x8, #24]
	cbz	w9, L15864c
	cbz	x26, L158660
	mov	x0, x23
	bl	imp_object_getClass
	b	L158650
L158610:
	adrp	x8, #2949120
	ldr	x24, [x8, #2560]
	ldr	x0, [x28, #2632]
	add	x8, x25, x27
	ldr	x2, [x8, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp]
	mov	x0, x24
	ldr	x1, [sp, #8]
	mov	x2, x21
	b	L15869c
L15864c:
	mov	x0, x23
L158650:
	mov	x1, x26
	mov	x2, x24
	mov	x3, x25
	bl	sub_159430
L158660:
	adrp	x8, #2949120
	ldr	x24, [x8, #2560]
	ldr	x0, [x28, #2632]
	add	x25, sp, #272
	add	x8, x25, x27
	ldr	x2, [x8, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp]
	mov	x0, x24
	ldr	x1, [sp, #8]
	mov	x2, x22
L15869c:
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cmp	x27, #96
	b.eq	L1586c0
	add	x8, x25, x27
	ldr	x23, [x8, #48]
	add	x27, x27, #48
	b	L1585bc
L1586c0:
	adrp	x0, #2756608  // str "_TtC12PNSRegionSDK20PNSRegionServiceImpl"
	add	x0, x0, #544
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2756608  // str "getTTNetHeaders"
	add	x0, x0, #576
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2940928
	ldr	x22, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158720
	adrp	x0, #2756608  // str "getTTNetHeaders"
	add	x0, x0, #576
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #8492
	nop
	adrp	x3, #2994176
	add	x3, x3, #1112
	mov	x0, x20
	bl	sub_159430
L158720:
	adrp	x0, #2756608  // str "_TtC12PNSRegionSDK25PNSPrivacyDataServiceImpl"
	add	x0, x0, #608
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2756608  // str "getHeaderWithKey:"
	add	x0, x0, #640
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L158770
	adr	x2, #8824
	nop
	adrp	x3, #2994176
	add	x3, x3, #1120
	mov	x0, x20
	mov	x1, x21
	bl	sub_159430
L158770:
	adrp	x0, #2756608  // str "getHeadersWithKeys:"
	add	x0, x0, #672
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1587b0
	adr	x2, #9056
	nop
	adrp	x3, #2994176
	add	x3, x3, #1128
	mov	x0, x20
	mov	x1, x21
	bl	sub_159430
L1587b0:
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	adrp	x8, #2756608  // str "BDRegionDataCollector"
	add	x8, x8, #704
	stp	q0, q0, [x29, #-160]
	adrp	x9, #2756608  // str "BDRegionManager"
	add	x9, x9, #736
	stp	x8, x9, [sp, #128]
	adrp	x8, #2949120
	ldr	x0, [x8, #2592]
	add	x2, sp, #128
	ldr	x1, [sp, #24]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	sub	x2, x29, #160
	add	x3, sp, #144
	str	x0, [sp, #16]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	cbz	x0, L158a10
	ldur	x8, [x29, #-144]
	ldr	x8, [x8]
	str	x8, [sp, #32]
	adr	x28, #10256
	nop
	adrp	x21, #2994176
	add	x21, x21, #1144
L15882c:
	mov	x19, #0
L158830:
	ldur	x8, [x29, #-144]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]
	cmp	x8, x9
	b.eq	L15884c
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L15884c:
	ldur	x8, [x29, #-152]
	ldr	x0, [x8, x19, lsl #3]
	bl	imp_NSClassFromString
	cbz	x0, L1589e0
	mov	x20, x0
	str	x19, [sp, #48]
	adrp	x0, #2756608  // str "_deviceRegionParamsDict"
	add	x0, x0, #768
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1588a4
	mov	x0, x20
	mov	x1, x23
	adr	x2, #9512
	nop
	adrp	x3, #2994176
	add	x3, x3, #1136
	bl	sub_159430
L1588a4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #2756608  // str "countryCode"
	add	x9, x8, #800
	nop
	add	x8, x8, #832
	stp	x9, x8, [x29, #-192]
	adrp	x8, #2756608  // str "country"
	add	x9, x8, #864
	adrp	x8, #2752512  // str "region"
	add	x8, x8, #896
	stp	x9, x8, [x29, #-176]
	adrp	x8, #2949120
	ldr	x0, [x8, #2592]
	sub	x2, x29, #192
	ldr	x1, [sp, #24]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #64
	add	x3, sp, #272
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1589d4
	mov	x27, x0
	ldr	x8, [sp, #80]
	ldr	x19, [x8]
L158920:
	mov	x24, #0
	adrp	x8, #2924544
	ldr	x25, [x8, #2832]  // sel respondsToSelector:
L15892c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L158944
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L158944:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x24, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L15897c
	mov	x0, x20
	mov	x1, x23
	mov	x2, x28
	mov	x3, x21
	bl	sub_159430
L15897c:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1589a8
	mov	x0, x20
	bl	imp_object_getClass
	mov	x1, x23
	mov	x2, x28
	mov	x3, x21
	bl	sub_159430
L1589a8:
	add	x24, x24, #1
	cmp	x24, x27
	b.lo	L15892c
	add	x2, sp, #64
	add	x3, sp, #272
	mov	x0, x26
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L158920
L1589d4:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x19, [sp, #48]
L1589e0:
	add	x19, x19, #1
	ldr	x8, [sp, #40]
	cmp	x19, x8
	b.lo	L158830
	sub	x2, x29, #160
	add	x3, sp, #144
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	cbnz	x0, L15882c
L158a10:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	adrp	x8, #2949120
	ldr	x0, [x8, #2560]
	adrp	x2, #2756608  // str "region: PNS/BDRegion \u043a\u0430\u043d\u0430\u043b\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u044b"
	add	x2, x2, #896
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x0, #2756608  // str "CTCarrier"
	add	x0, x0, #1184
	bl	imp_NSClassFromString
	cbz	x0, L158af0
	mov	x20, x0
	adrp	x0, #2756608  // str "mobileCountryCode"
	add	x0, x0, #1248
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #9836
	nop
	adrp	x3, #2994176
	add	x3, x3, #1152
	mov	x0, x20
	bl	sub_159430
	adrp	x0, #2756608  // str "mobileNetworkCode"
	add	x0, x0, #1280
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #9968
	nop
	adrp	x3, #2994176
	add	x3, x3, #1160
	mov	x0, x20
	bl	sub_159430
	adrp	x0, #2756608  // str "isoCountryCode"
	add	x0, x0, #1312
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10100
	nop
	adrp	x3, #2994176
	add	x3, x3, #1168
	mov	x0, x20
	bl	sub_159430
	adrp	x0, #2756608  // str "carrierName"
	add	x0, x0, #1344
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10204
	nop
	adrp	x3, #2994176
	add	x3, x3, #1176
	mov	x0, x20
	bl	sub_159430
	adrp	x2, #2756608  // str "region: CTCarrier \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d (\u0431\u0435\u0437 SIM \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0435 \u0441\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442)"
	add	x2, x2, #1376
	b	L158af8
L158af0:
	adrp	x2, #2756608  // str "region: CTCarrier \u2014 \u043a\u043b\u0430\u0441\u0441\u0430 \u043d\u0435\u0442"
	add	x2, x2, #1216
L158af8:
	adrp	x8, #2949120
	ldr	x0, [x8, #2560]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #2953216
	ldr	x0, [x8, #224]
	adrp	x8, #2924544
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x0, #2756608  // str "systemTimeZone"
	add	x0, x0, #1408
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10272
	nop
	adrp	x3, #2994176
	add	x3, x3, #1184
	mov	x0, x21
	bl	sub_15a7e0
	adrp	x0, #2756608  // str "localTimeZone"
	add	x0, x0, #1440
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10472
	nop
	adrp	x3, #2994176
	add	x3, x3, #1192
	mov	x0, x21
	bl	sub_15a7e0
	adrp	x0, #2678784  // str "name"
	add	x0, x0, #1792
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158bbc
	adrp	x0, #2678784  // str "name"
	add	x0, x0, #1792
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10640
	nop
	adrp	x3, #2994176
	add	x3, x3, #1200
	mov	x0, x21
	bl	sub_159430
L158bbc:
	adrp	x8, #2949120
	ldr	x0, [x8, #3392]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x0, #2756608  // str "currentLocale"
	add	x0, x0, #1472
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10836
	nop
	adrp	x3, #2994176
	add	x3, x3, #1208
	mov	x0, x20
	bl	sub_15a7e0
	adrp	x0, #2756608  // str "autoupdatingCurrentLocale"
	add	x0, x0, #1504
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #10980
	nop
	adrp	x3, #2994176
	add	x3, x3, #1216
	mov	x0, x20
	bl	sub_15a7e0
	adrp	x0, #2756608  // str "countryCode"
	add	x0, x0, #800
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158c68
	adrp	x0, #2756608  // str "countryCode"
	add	x0, x0, #800
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11092
	nop
	adrp	x3, #2994176
	add	x3, x3, #1224
	mov	x0, x20
	bl	sub_159430
L158c68:
	adrp	x0, #2756608  // str "regionCode"
	add	x0, x0, #832
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158cb0
	adrp	x0, #2756608  // str "regionCode"
	add	x0, x0, #832
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11020
	nop
	adrp	x3, #2994176
	add	x3, x3, #1232
	mov	x0, x20
	bl	sub_159430
L158cb0:
	adrp	x0, #2756608  // str "localeIdentifier"
	add	x0, x0, #1536
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158cf8
	adrp	x0, #2756608  // str "localeIdentifier"
	add	x0, x0, #1536
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11096
	nop
	adrp	x3, #2994176
	add	x3, x3, #1240
	mov	x0, x20
	bl	sub_159430
L158cf8:
	adrp	x8, #2949120
	ldr	x0, [x8, #2560]
	adrp	x2, #2756608  // str "region: NSTimeZone/NSLocale \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u044b (\u043f\u043e\u0431\u043e\u0447\u043a\u0430: \u0432\u0440\u0435\u043c\u0435\u043d\u0430 \u0432 \u0437\u043e\u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u043e\u0439 \u0441\u0442\u0440\u0430\u043d\u044b)"
	add	x2, x2, #1568
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x0, #2756608  // str "AWEAwemeModel"
	add	x0, x0, #1600
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2752512  // str "region"
	add	x0, x0, #896
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158d68
	adrp	x0, #2752512  // str "region"
	add	x0, x0, #896
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11172
	nop
	adrp	x3, #2994176
	add	x3, x3, #960
	mov	x0, x20
	bl	sub_159430
L158d68:
	adrp	x0, #2756608  // str "AWEUserModel"
	add	x0, x0, #1632
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2752512  // str "region"
	add	x0, x0, #896
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158dc0
	adrp	x0, #2752512  // str "region"
	add	x0, x0, #896
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11232
	nop
	adrp	x3, #2994176
	add	x3, x3, #1256
	mov	x0, x20
	bl	sub_159430
L158dc0:
	adrp	x0, #2756608  // str "accountRegion"
	add	x0, x0, #1664
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158e08
	adrp	x0, #2756608  // str "accountRegion"
	add	x0, x0, #1664
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11308
	nop
	adrp	x3, #2994176
	add	x3, x3, #1264
	mov	x0, x20
	bl	sub_159430
L158e08:
	adrp	x0, #2756608  // str "passport_region"
	add	x0, x0, #1696
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L158e50
	adrp	x0, #2756608  // str "passport_region"
	add	x0, x0, #1696
	bl	imp_NSSelectorFromString
	mov	x1, x0
	adr	x2, #11384
	nop
	adrp	x3, #2994176
	add	x3, x3, #1272
	mov	x0, x20
	bl	sub_159430
L158e50:
	adrp	x8, #2949120
	ldr	x0, [x8, #2560]
	adrp	x2, #2756608  // str "region: \u043f\u043e\u043b\u044f \u0440\u0435\u0433\u0438\u043e\u043d\u0430 \u043c\u043e\u0434\u0435\u043b\u0435\u0439 \u043f\u043e\u0434\u043c\u0435\u043d\u0435\u043d\u044b (cross-border \u0444\u0438\u043a\u0441)"
	add	x2, x2, #1728
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #2756608  // str "AWENetworkCommonParamUtilites"
	add	x8, x8, #1760
	adrp	x9, #2756608  // str "AWENetworkCommonParamNonSensitive"
	add	x9, x9, #1792
	stp	x8, x9, [sp, #128]
	adrp	x8, #2949120
	ldr	x0, [x8, #2592]
	add	x2, sp, #128
	ldr	x1, [sp, #24]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2756608  // str "commonParams"
	add	x0, x0, #1824
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #2924544
	ldr	x25, [x8, #3520]  // sel count
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x24, [sp, #32]
	cbz	x0, L158ffc
	mov	x23, #0
	adrp	x8, #2924544
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adr	x19, #11648
	nop
	nop
	ldr	x8, [x8, #2832]
	str	x8, [sp, #40]
L158eec:
	mov	x0, x24
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_NSClassFromString
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x26, L158fe4
	cmp	x23, #0
	adr	x8, #11484
	nop
	csel	x8, x8, x19, eq
	str	x8, [sp, #48]
	adrp	x8, #2994176
	add	x8, x8, #1304
	adrp	x9, #2994176
	add	x9, x9, #1296
	csel	x28, x9, x8, eq
	mov	x0, x26
	ldr	x1, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	x20, L158fbc
	cbz	w0, L158fbc
	cmp	x23, #0
	mov	x24, x25
	adr	x8, #11324
	nop
	adr	x9, #11224
	nop
	csel	x25, x9, x8, eq
	mov	x27, x19
	mov	x19, x21
	adrp	x8, #2994176
	add	x8, x8, #1288
	adrp	x9, #2994176
	add	x9, x9, #1280
	csel	x21, x9, x8, eq
	mov	x0, x26
	bl	imp_object_getClass
	mov	x1, x20
	mov	x2, x25
	mov	x25, x24
	ldr	x24, [sp, #32]
	mov	x3, x21
	mov	x21, x19
	mov	x19, x27
	bl	sub_159430
L158fbc:
	mov	x0, x26
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L158fe4
	mov	x0, x26
	mov	x1, x20
	ldr	x2, [sp, #48]
	mov	x3, x28
	bl	sub_159430
L158fe4:
	add	x23, x23, #1
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L158eec
L158ffc:
	adrp	x0, #2756608  // str "TTKBDUploadClientService"
	add	x0, x0, #1856
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2752512  // str "p_customedParameter:"
	add	x0, x0, #1888
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L15904c
	adr	x2, #11396
	nop
	adrp	x3, #2990080
	add	x3, x3, #1312
	mov	x0, x20
	mov	x1, x21
	bl	sub_159430
L15904c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2752512  // str "TTReachability"
	add	x8, x8, #1920
	adrp	x9, #2752512  // str "BDNetworkReachabilityManager"
	add	x9, x9, #1952
	stp	x8, x9, [x29, #-160]
	adrp	x8, #2752512  // str "AWENetworkReachabilityManager"
	add	x8, x8, #1984
	adrp	x9, #2752512  // str "AFNetworkReachabilityManager"
	add	x9, x9, #2016
	stp	x8, x9, [x29, #-144]
	adrp	x8, #2752512  // str "TTNetReachability"
	add	x8, x8, #2048
	stur	x8, [x29, #-128]
	adrp	x8, #2945024
	ldr	x0, [x8, #2592]
	sub	x2, x29, #160
	ldr	x1, [sp, #24]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #272
	add	x3, sp, #144
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1592a0
	mov	x25, x0
	ldr	x8, [sp, #288]
	ldr	x26, [x8]
	adrp	x21, #2990080
	add	x21, x21, #1336
L1590dc:
	mov	x24, #0
	adrp	x8, #2920448
	ldr	x27, [x8, #2832]  // sel respondsToSelector:
L1590e8:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L159100
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L159100:
	ldr	x8, [sp, #280]
	ldr	x0, [x8, x24, lsl #3]
	bl	imp_NSClassFromString
	cbz	x0, L159274
	mov	x28, x0
	adrp	x0, #2752512  // str "isReachable"
	add	x0, x0, #2080
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L159154
	mov	x0, x28
	mov	x1, x23
	adr	x2, #11336
	nop
	adrp	x3, #2990080
	add	x3, x3, #1320
	bl	sub_159430
L159154:
	mov	x0, x28
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	x23, L15918c
	cbz	w0, L15918c
	mov	x0, x28
	bl	imp_object_getClass
	mov	x1, x23
	adr	x2, #11280
	nop
	adrp	x3, #2990080
	add	x3, x3, #1320
	bl	sub_159430
L15918c:
	adrp	x0, #2752512  // str "isNetworkConnected"
	add	x0, x0, #2112
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1591cc
	mov	x0, x28
	mov	x1, x23
	adr	x2, #11224
	nop
	adrp	x3, #2990080
	add	x3, x3, #1328
	bl	sub_159430
L1591cc:
	mov	x0, x28
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	x23, L159204
	cbz	w0, L159204
	mov	x0, x28
	bl	imp_object_getClass
	mov	x1, x23
	adr	x2, #11168
	nop
	adrp	x3, #2990080
	add	x3, x3, #1328
	bl	sub_159430
L159204:
	adrp	x0, #2752512  // str "currentReachabilityStatus"
	add	x0, x0, #2144
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L159240
	mov	x0, x28
	mov	x1, x23
	adr	x2, #11112
	nop
	mov	x3, x21
	bl	sub_159430
L159240:
	mov	x0, x28
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	x23, L159274
	cbz	w0, L159274
	mov	x0, x28
	bl	imp_object_getClass
	mov	x1, x23
	adr	x2, #11060
	nop
	mov	x3, x21
	bl	sub_159430
L159274:
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	L1590e8
	add	x2, sp, #272
	add	x3, sp, #144
	mov	x0, x20
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1590dc
L1592a0:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2945024
	ldr	x0, [x8, #2560]
	adrp	x2, #2752512  // str "region: commonParams/reachability \u043a\u0430\u043d\u0430\u043b\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u044b (parity)"
	add	x2, x2, #2176
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2568192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L159300
	add	sp, sp, #528
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L159300:
	bl	imp___stack_chk_fail

// @function 159304   
sub_159304:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #2949120
	ldr	x0, [x21, #224]
	adrp	x8, #2965504
	ldr	x2, [x8, #3168]
	adrp	x8, #2936832
	ldr	x20, [x8, #2808]  // sel timeZoneWithName:
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L159350
	mov	x0, x19
	bl	imp_objc_retain
	b	L15936c
L159350:
	ldr	x0, [x21, #224]
	adrp	x2, #2748416  // str "America/New_York"
	add	x2, x2, #864
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15936c:
	adrp	x9, #2990080
	ldr	x8, [x9, #976]
	str	x0, [x9, #976]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 159394   
sub_159394:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2945024
	ldr	x0, [x8, #3392]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2945024
	ldr	x0, [x8, #2632]
	adrp	x8, #2965504
	ldr	x8, [x8, #3128]
	adrp	x9, #2924544
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #2748416  // str "en_%@"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2678784  // str "en_US"
	add	x8, x8, #3200
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2936832
	ldr	x1, [x8, #2816]  // sel initWithLocaleIdentifier:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x9, #2990080
	ldr	x8, [x9, #992]
	str	x0, [x9, #992]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 159430   
sub_159430:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	cbz	x0, L1594c0
	mov	x21, x1
	cbz	x1, L1594c0
	mov	x19, x3
	mov	x20, x2
	mov	x22, x0
	mov	x1, x21
	bl	imp_class_getInstanceMethod
	cbz	x0, L1594c0
	mov	x23, x0
	bl	imp_method_getTypeEncoding
	mov	x24, x0
	mov	x0, x23
	bl	imp_method_getImplementation
	cmp	x0, x20
	b.eq	L1594c0
	ldr	x8, [x19]
	cbz	x8, L159494
	cmp	x8, x0
	b.ne	L1594c0
L159494:
	str	x0, [x19]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x24
	bl	imp_class_addMethod
	tbnz	w0, #0, L1594c0
	mov	x0, x23
	mov	x1, x20
	bl	imp_method_setImplementation
	str	x0, [x19]
L1594c0:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1594d4   
sub_1594d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x8, [x8, #1008]
	cbz	x8, L15952c
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L159530
L15952c:
	mov	x21, #0
L159530:
	mov	x0, x20
	bl	sub_1596f8
	mov	x22, x0
	mov	x0, x20
	mov	x1, x22
	bl	sub_159988
	cbz	w22, L15956c
	cbz	x21, L159584
	adrp	x8, #2924544
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	bl	sub_15a150
	b	L159588
L15956c:
	adrp	x8, #2924544
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	b	L159588
L159584:
	mov	x22, #0
L159588:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1595b4   
sub_1595b4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2990080
	ldr	x8, [x8, #1016]
	cbz	x8, L1595e0
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L1595e4
L1595e0:
	mov	x19, #0
L1595e4:
	adrp	x8, #2924544
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 159610   
sub_159610:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x3
	mov	x20, x2
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2990080
	ldr	x8, [x8, #1024]
	cbz	x8, L159670
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	mov	x3, x21
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L159674
L159670:
	mov	x21, #0
L159674:
	mov	x0, x20
	bl	sub_1596f8
	mov	x22, x0
	mov	x0, x20
	mov	x1, x22
	bl	sub_159988
	cbz	w22, L1596b0
	cbz	x21, L1596c8
	adrp	x8, #2924544
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	bl	sub_15a150
	b	L1596cc
L1596b0:
	adrp	x8, #2924544
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	b	L1596cc
L1596c8:
	mov	x22, #0
L1596cc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1596f8   
sub_1596f8:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #2568192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2945024
	ldr	x0, [x8, #2792]
	adrp	x8, #2920448
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2920448
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L159780
	adrp	x8, #2932736
	ldr	x1, [x8, #4064]  // sel absoluteString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1597ac
L159780:
	adrp	x8, #2945024
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retain
L1597ac:
	mov	x20, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1597f0
	adrp	x8, #2924544
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #2666496  // str "?"
	add	x2, x2, #1152
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.ne	L1597f8
	mov	w23, #0
	mov	x22, x20
	b	L15981c
L1597f0:
	mov	w23, #0
	b	L159920
L1597f8:
	mov	x2, x0
	adrp	x8, #2924544
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w23, #1
L15981c:
	adrp	x8, #2924544
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	w23, L159844
	mov	x0, x22
	bl	imp_objc_release
L159844:
	adrp	x8, #2990080
	ldr	x8, [x8, #1040]
	cmn	x8, #1
	b.ne	L15996c
L159854:
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2990080
	ldr	x0, [x8, #1032]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2920448
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L159904
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2924544
L15989c:
	mov	x27, #0
	ldr	x24, [x26, #616]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1598ac:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1598c4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1598c4:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x27, lsl #3]
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15990c
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L1598ac
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L15989c
L159904:
	mov	w23, #1
	b	L159910
L15990c:
	mov	w23, #0
L159910:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L159920:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2568192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L159984
	mov	x0, x23
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L15996c:
	adrp	x0, #2990080
	add	x0, x0, #1040
	adrp	x1, #2646016
	add	x1, x1, #3680
	bl	imp_dispatch_once
	b	L159854
L159984:
	bl	imp___stack_chk_fail

// @function 159988   
sub_159988:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2990080
	ldrb	w8, [x8, #952]
	cmp	w8, #0
	ccmp	w20, #0, #4, ne
	b.eq	L159b80
	adrp	x22, #2965504
	ldr	x0, [x22, #3128]
	adrp	x8, #2920448
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L159b80
	adrp	x8, #2990080
	ldrb	w9, [x8, #1052]
	tbnz	w9, #0, L159a54
	mov	w9, #1
	strb	w9, [x8, #1052]
	adrp	x8, #2945024
	ldr	x21, [x8, #2560]
	ldr	x23, [x22, #3128]
	adrp	x8, #2965504
	ldr	x0, [x8, #3120]
	bl	sub_159c88
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2662400  // str "-"
	add	x8, x8, #4000
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2965504
	ldr	x9, [x9, #3168]
	adrp	x10, #2920448
	ldr	x1, [x10, #2712]  // sel log:
	stp	x8, x9, [sp, #8]
	str	x23, [sp]
	adrp	x2, #2748416  // str "region: \u043f\u043e\u0434\u043c\u0435\u043d\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u2014 %@, \u044f\u0437\u044b\u043a %@, tz %@"
	add	x2, x2, #1504
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L159a54:
	adrp	x24, #2990080
	ldr	w8, [x24, #1048]
	cmp	w8, #9
	b.gt	L159b80
	adrp	x23, #2945024
	ldr	x0, [x23, #2792]
	adrp	x8, #2920448
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2920448
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L159aa4
	mov	x0, x19
	bl	imp_objc_retain
	b	L159ae4
L159aa4:
	adrp	x8, #2945024
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L159aec
	ldr	x0, [x23, #2792]
	adrp	x8, #2920448
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L159ae4:
	mov	x21, x0
	b	L159af0
L159aec:
	mov	x21, #0
L159af0:
	adrp	x8, #2924544
	ldr	x22, [x8, #2000]  // sel path
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x20, L159b78
	ldr	w8, [x24, #1048]
	add	w8, w8, #1
	str	w8, [x24, #1048]
	adrp	x8, #2945024
	ldr	x20, [x8, #2560]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2748416  // str "region: \u2192 \u043f\u043e\u0434\u043c\u0435\u043d\u0430 %@"
	add	x2, x2, #1536
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L159b78:
	mov	x0, x21
	bl	imp_objc_release
L159b80:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_release

// @function 159b9c   
sub_159b9c:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #2568192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	adrp	x9, #2748416  // str "/passport/"
	add	x9, x9, #1152
	stur	x8, [x29, #-8]
	adrp	x8, #2748416  // str "/account/"
	add	x8, x8, #1184
	adrp	x10, #2748416  // str "login"
	add	x10, x10, #1216
	stp	x9, x8, [sp]
	adrp	x8, #2748416  // str "/captcha"
	add	x8, x8, #1248
	adrp	x9, #2748416  // str "verify"
	add	x9, x9, #1280
	stp	x10, x8, [sp, #16]
	adrp	x8, #2748416  // str "/sec_"
	add	x8, x8, #1312
	adrp	x10, #2748416  // str "risk"
	add	x10, x10, #1344
	stp	x9, x8, [sp, #32]
	adrp	x8, #2748416  // str "device_register"
	add	x8, x8, #1376
	adrp	x9, #2748416  // str "/service/2/"
	add	x9, x9, #1408
	stp	x10, x8, [sp, #48]
	adrp	x8, #2748416  // str "/commit/follow/"
	add	x8, x8, #1440
	adrp	x10, #2748416  // str "/relation/"
	add	x10, x10, #1472
	stp	x9, x8, [sp, #64]
	str	x10, [sp, #80]
	adrp	x8, #2945024
	ldr	x0, [x8, #2592]
	adrp	x8, #2920448
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2990080
	ldr	x8, [x9, #1032]
	str	x0, [x9, #1032]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #2568192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L159c84
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	ret
L159c84:
	bl	imp___stack_chk_fail

// @function 159c88   
sub_159c88:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2990080
	ldr	x20, [x8, #1064]
	bl	imp_objc_retain
	mov	x19, x0
	cmn	x20, #1
	b.ne	L159ce8
L159cac:
	adrp	x8, #2990080
	ldr	x0, [x8, #1056]
	adrp	x8, #2924544
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue
L159ce8:
	adrp	x0, #2990080
	add	x0, x0, #1064
	adrp	x1, #2646016
	add	x1, x1, #3712
	bl	imp_dispatch_once
	b	L159cac

// @function 159d00   
sub_159d00:
	stp	x28, x27, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	sub	sp, sp, #944
	adrp	x8, #2568192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #2748416  // str "us"
	add	x8, x8, #672
	adrp	x9, #2748416  // str "gb"
	add	x9, x9, #1568
	stp	x8, x9, [sp, #8]
	adrp	x8, #2678784  // str "en"
	add	x8, x8, #3168
	stp	x8, x8, [sp, #472]
	adrp	x9, #2748416  // str "nl"
	add	x9, x9, #1600
	adrp	x10, #2748416  // str "de"
	add	x10, x10, #1632
	stp	x9, x10, [sp, #24]
	stp	x9, x10, [sp, #488]
	adrp	x10, #2744320  // str "fr"
	add	x10, x10, #320
	adrp	x9, #2748416  // str "es"
	add	x9, x9, #1664
	stp	x10, x9, [sp, #40]
	stp	x10, x9, [sp, #504]
	adrp	x10, #2748416  // str "it"
	add	x10, x10, #1696
	adrp	x11, #2748416  // str "se"
	add	x11, x11, #1728
	stp	x10, x11, [sp, #56]
	adrp	x11, #2748416  // str "sv"
	add	x11, x11, #1760
	str	x10, [sp, #520]
	str	x11, [sp, #528]
	adrp	x10, #2748416  // str "no"
	add	x10, x10, #1792
	adrp	x11, #2748416  // str "nb"
	add	x11, x11, #1824
	adrp	x12, #2748416  // str "dk"
	add	x12, x12, #1856
	stp	x10, x12, [sp, #72]
	adrp	x10, #2748416  // str "da"
	add	x10, x10, #1888
	str	x11, [sp, #536]
	str	x10, [sp, #544]
	adrp	x10, #2748416  // str "fi"
	add	x10, x10, #1920
	adrp	x11, #2748416  // str "pl"
	add	x11, x11, #1952
	stp	x10, x11, [sp, #88]
	str	x10, [sp, #552]
	str	x11, [sp, #560]
	adrp	x10, #2748416  // str "cz"
	add	x10, x10, #1984
	adrp	x11, #2748416  // str "cs"
	add	x11, x11, #2016
	adrp	x12, #2748416  // str "sk"
	add	x12, x12, #2048
	stp	x10, x12, [sp, #104]
	str	x11, [sp, #568]
	str	x12, [sp, #576]
	adrp	x10, #2748416  // str "hu"
	add	x10, x10, #2080
	adrp	x11, #2748416  // str "ro"
	add	x11, x11, #2112
	stp	x10, x11, [sp, #120]
	str	x10, [sp, #584]
	str	x11, [sp, #592]
	adrp	x10, #2666496  // str "bg"
	add	x10, x10, #704
	adrp	x12, #2748416  // str "gr"
	add	x12, x12, #2144
	stp	x10, x12, [sp, #136]
	adrp	x12, #2748416  // str "el"
	add	x12, x12, #2176
	str	x10, [sp, #600]
	str	x12, [sp, #608]
	adrp	x10, #2748416  // str "ua"
	add	x10, x10, #2208
	adrp	x12, #2678784  // str "uk"
	add	x12, x12, #3040
	adrp	x13, #2748416  // str "md"
	add	x13, x13, #2240
	stp	x10, x13, [sp, #152]
	str	x12, [sp, #616]
	str	x11, [sp, #624]
	adrp	x10, #2748416  // str "lt"
	add	x10, x10, #2272
	adrp	x11, #2748416  // str "lv"
	add	x11, x11, #2304
	stp	x10, x11, [sp, #168]
	str	x10, [sp, #632]
	str	x11, [sp, #640]
	adrp	x10, #2748416  // str "ee"
	add	x10, x10, #2336
	adrp	x11, #2748416  // str "et"
	add	x11, x11, #2368
	adrp	x12, #2744320  // str "by"
	add	x12, x12, #64
	stp	x10, x12, [sp, #184]
	adrp	x10, #2678784  // str "ru"
	add	x10, x10, #2976
	str	x11, [sp, #648]
	str	x10, [sp, #656]
	adrp	x11, #2748416  // str "tr"
	add	x11, x11, #2400
	adrp	x12, #2748416  // str "kz"
	add	x12, x12, #2432
	stp	x11, x12, [sp, #200]
	str	x11, [sp, #664]
	str	x10, [sp, #672]
	adrp	x11, #2748416  // str "ge"
	add	x11, x11, #2464
	adrp	x12, #2748416  // str "ka"
	add	x12, x12, #2496
	adrp	x13, #2748416  // str "am"
	add	x13, x13, #2528
	stp	x11, x13, [sp, #216]
	adrp	x11, #2748416  // str "hy"
	add	x11, x11, #2560
	str	x12, [sp, #680]
	str	x11, [sp, #688]
	adrp	x11, #2748416  // str "az"
	add	x11, x11, #2592
	adrp	x12, #2748416  // str "tj"
	add	x12, x12, #2624
	stp	x11, x12, [sp, #232]
	str	x11, [sp, #696]
	str	x10, [sp, #704]
	adrp	x11, #2748416  // str "kg"
	add	x11, x11, #2656
	adrp	x12, #2748416  // str "ca"
	add	x12, x12, #2688
	stp	x11, x12, [sp, #248]
	str	x10, [sp, #712]
	str	x8, [sp, #720]
	adrp	x10, #2748416  // str "mx"
	add	x10, x10, #2720
	adrp	x11, #2748416  // str "br"
	add	x11, x11, #2752
	stp	x10, x11, [sp, #264]
	adrp	x10, #2748416  // str "pt"
	add	x10, x10, #2784
	str	x9, [sp, #728]
	str	x10, [sp, #736]
	adrp	x10, #2748416  // str "ar"
	add	x10, x10, #2816
	adrp	x11, #2748416  // str "cl"
	add	x11, x11, #2848
	stp	x10, x11, [sp, #280]
	str	x9, [sp, #744]
	str	x9, [sp, #752]
	adrp	x11, #2748416  // str "co"
	add	x11, x11, #2880
	adrp	x12, #2748416  // str "pe"
	add	x12, x12, #2912
	stp	x11, x12, [sp, #296]
	str	x9, [sp, #760]
	str	x9, [sp, #768]
	adrp	x9, #2748416  // str "au"
	add	x9, x9, #2944
	adrp	x11, #2748416  // str "nz"
	add	x11, x11, #2976
	stp	x9, x11, [sp, #312]
	str	x8, [sp, #776]
	str	x8, [sp, #784]
	adrp	x9, #2748416  // str "jp"
	add	x9, x9, #3008
	adrp	x11, #2748416  // str "ja"
	add	x11, x11, #3040
	adrp	x12, #2748416  // str "kr"
	add	x12, x12, #3072
	stp	x9, x12, [sp, #328]
	adrp	x9, #2748416  // str "ko"
	add	x9, x9, #3104
	str	x11, [sp, #792]
	str	x9, [sp, #800]
	adrp	x9, #2748416  // str "cn"
	add	x9, x9, #3136
	adrp	x11, #2748416  // str "zh"
	add	x11, x11, #3168
	adrp	x12, #2748416  // str "in"
	add	x12, x12, #3200
	stp	x9, x12, [sp, #344]
	adrp	x9, #2748416  // str "hi"
	add	x9, x9, #3232
	str	x11, [sp, #808]
	str	x9, [sp, #816]
	adrp	x9, #2748416  // str "id"
	add	x9, x9, #3264
	adrp	x11, #2744320  // str "vn"
	add	x11, x11, #3296
	stp	x9, x11, [sp, #360]
	adrp	x11, #2744320  // str "vi"
	add	x11, x11, #3328
	str	x9, [sp, #824]
	str	x11, [sp, #832]
	adrp	x9, #2744320  // str "th"
	add	x9, x9, #3360
	adrp	x11, #2744320  // str "ph"
	add	x11, x11, #3392
	stp	x9, x11, [sp, #376]
	str	x9, [sp, #840]
	str	x8, [sp, #848]
	adrp	x9, #2744320  // str "my"
	add	x9, x9, #3424
	adrp	x11, #2744320  // str "ms"
	add	x11, x11, #3456
	adrp	x12, #2744320  // str "sg"
	add	x12, x12, #3488
	stp	x9, x12, [sp, #392]
	str	x11, [sp, #856]
	str	x8, [sp, #864]
	adrp	x9, #2744320  // str "pk"
	add	x9, x9, #3520
	adrp	x11, #2744320  // str "ur"
	add	x11, x11, #3552
	adrp	x12, #2744320  // str "bd"
	add	x12, x12, #3584
	stp	x9, x12, [sp, #408]
	adrp	x9, #2744320  // str "bn"
	add	x9, x9, #3616
	str	x11, [sp, #872]
	str	x9, [sp, #880]
	adrp	x9, #2744320  // str "ae"
	add	x9, x9, #3648
	adrp	x11, #2744320  // str "sa"
	add	x11, x11, #3680
	stp	x9, x11, [sp, #424]
	str	x10, [sp, #888]
	str	x10, [sp, #896]
	adrp	x9, #2744320  // str "il"
	add	x9, x9, #3712
	adrp	x11, #2744320  // str "he"
	add	x11, x11, #3744
	adrp	x12, #2744320  // str "eg"
	add	x12, x12, #3776
	stp	x9, x12, [sp, #440]
	str	x11, [sp, #904]
	str	x10, [sp, #912]
	adrp	x9, #2744320  // str "za"
	add	x9, x9, #3808
	adrp	x10, #2707456  // str "ng"
	add	x10, x10, #2784
	stp	x9, x10, [sp, #456]
	str	x8, [sp, #920]
	str	x8, [sp, #928]
	adrp	x8, #2940928
	ldr	x0, [x8, #2584]
	adrp	x8, #2916352
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #472
	add	x3, sp, #8
	mov	w4, #58
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2985984
	ldr	x8, [x9, #1056]
	str	x0, [x9, #1056]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #2564096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15a14c
	add	sp, sp, #944
	ldp	x29, x30, [sp, #16]
	ldp	x28, x27, [sp], #32
	ret
L15a14c:
	bl	imp___stack_chk_fail

// @function 15a150   
sub_15a150:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	adrp	x8, #2564096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15a504
	adrp	x20, #2961408
	ldr	x0, [x20, #3128]
	adrp	x8, #2916352
	ldr	x23, [x8, #2944]  // sel length
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x19, L15a504
	cbz	x0, L15a504
	ldr	x0, [x20, #3128]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2985984
	ldr	x8, [x8, #1080]
	cmn	x8, #1
	b.ne	L15a544
L15a1d0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2985984
	ldr	x0, [x8, #1072]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2916352
	ldr	x27, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #2920448
	cbz	x0, L15a280
	mov	x22, x0
	ldr	x8, [sp, #112]
	ldr	x25, [x8]
L15a21c:
	mov	x26, #0
	ldr	x24, [x28, #656]
L15a224:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L15a23c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L15a23c:
	ldr	x8, [sp, #104]
	ldr	x3, [x8, x26, lsl #3]
	mov	x0, x19
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x22
	b.lo	L15a224
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x21
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L15a21c
L15a280:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #2961408
	ldr	x0, [x21, #3136]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L15a2b4
	ldr	x2, [x21, #3136]
	ldr	x1, [x28, #656]
	adrp	x3, #2748416  // str "mcc_mnc"
	add	x3, x3, #96
	mov	x0, x19
	bl	imp_objc_msgSend
L15a2b4:
	adrp	x8, #2961408
	ldr	x0, [x8, #3120]
	bl	sub_159c88
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L15a2e8
	ldr	x1, [x28, #656]
	adrp	x3, #2748416  // str "content_language"
	add	x3, x3, #128
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L15a2e8:
	str	x21, [sp]
	adrp	x24, #2961408
	ldr	x0, [x24, #3168]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L15a39c
	ldr	x2, [x24, #3168]
	ldr	x21, [x28, #656]
	adrp	x3, #2748416  // str "tz_name"
	add	x3, x3, #160
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2940928
	ldr	x22, [x8, #2576]
	adrp	x8, #2945024
	ldr	x0, [x8, #224]
	ldr	x2, [x24, #3168]
	adrp	x8, #2932736
	ldr	x1, [x8, #2808]  // sel timeZoneWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2932736
	ldr	x1, [x8, #2824]  // sel secondsFromGMT
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2748416  // str "tz_offset"
	add	x3, x3, #192
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L15a39c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2920448
	ldr	x1, [x8, #3728]  // sel allKeys
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15a4ec
	mov	x25, x0
	ldr	x8, [sp, #48]
	adrp	x24, #2748416  // str "account_region"
	add	x24, x24, #224
	ldr	x22, [x8]
	adrp	x26, #2748416  // str "user_region"
	add	x26, x26, #256
	str	x27, [sp, #8]
L15a3fc:
	mov	x27, #0
	adrp	x8, #2916352
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #2920448
	ldr	x9, [x8, #528]  // sel hasSuffix:
	ldr	x8, [x28, #656]
	stp	x8, x9, [sp, #16]
L15a418:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L15a430
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L15a430:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x27, lsl #3]
	mov	x0, x28
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15a4bc
	mov	x0, x28
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15a4bc
	mov	x0, x28
	mov	x1, x21
	adrp	x2, #2748416  // str "home_region"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15a4bc
	mov	x0, x28
	mov	x1, x21
	adrp	x2, #2748416  // str "device_region"
	add	x2, x2, #320
	bl	imp_objc_msgSend
	tbnz	w0, #0, L15a4bc
	mov	x0, x28
	ldr	x1, [sp, #24]
	adrp	x2, #2748416  // str "_region"
	add	x2, x2, #352
	bl	imp_objc_msgSend
	cbz	w0, L15a4bc
	mov	x0, x19
	ldr	x1, [sp, #16]
	mov	x2, x20
	mov	x3, x28
	bl	imp_objc_msgSend
L15a4bc:
	add	x27, x27, #1
	cmp	x27, x25
	b.lo	L15a418
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x28, #2920448
	cbnz	x0, L15a3fc
L15a4ec:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L15a504:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2564096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15a55c
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L15a544:
	adrp	x0, #2985984
	add	x0, x0, #1080
	adrp	x1, #2641920
	add	x1, x1, #3744
	bl	imp_dispatch_once
	b	L15a1d0
L15a55c:
	bl	imp___stack_chk_fail

// @function 15a560   
sub_15a560:
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #2564096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #2744320  // str "carrier_region"
	add	x8, x8, #3840
	adrp	x9, #2744320  // str "carrier_region1"
	add	x9, x9, #3872
	stp	x8, x9, [sp, #8]
	adrp	x8, #2744320  // str "sys_region"
	add	x8, x8, #3904
	adrp	x9, #2744320  // str "sim_region"
	add	x9, x9, #3936
	stp	x8, x9, [sp, #24]
	adrp	x8, #2744320  // str "region"
	add	x8, x8, #896
	adrp	x9, #2744320  // str "residence"
	add	x9, x9, #3968
	stp	x8, x9, [sp, #40]
	adrp	x8, #2744320  // str "op_region"
	add	x8, x8, #4000
	adrp	x9, #2744320  // str "current_region"
	add	x9, x9, #4032
	stp	x8, x9, [sp, #56]
	adrp	x8, #2744320  // str "network_sim_region"
	add	x8, x8, #4064
	adrp	x9, #2748416  // str "system_region"
	add	x9, x9, #0
	stp	x8, x9, [sp, #72]
	adrp	x8, #2748416  // str "app_region"
	add	x8, x8, #32
	adrp	x9, #2748416  // str "priority_region"
	add	x9, x9, #64
	stp	x8, x9, [sp, #88]
	adrp	x8, #2940928
	ldr	x0, [x8, #2592]
	adrp	x8, #2916352
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #12
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2985984
	ldr	x8, [x9, #1072]
	str	x0, [x9, #1072]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #2564096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15a650
	ldp	x29, x30, [sp, #112]
	add	sp, sp, #128
	ret
L15a650:
	bl	imp___stack_chk_fail

// @function 15a654   
sub_15a654:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15a690
	adrp	x8, #2961408
	ldr	x0, [x8, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbnz	x0, L15a6b0
L15a690:
	adrp	x8, #2985984
	ldr	x8, [x8, #1088]
	cbz	x8, L15a6b0
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x20, x0
	b	L15a6b4
L15a6b0:
	mov	w20, #0
L15a6b4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 15a6cc   
sub_15a6cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15a708
	adrp	x8, #2961408
	ldr	x0, [x8, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbnz	x0, L15a728
L15a708:
	adrp	x8, #2985984
	ldr	x8, [x8, #1096]
	cbz	x8, L15a728
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x20, x0
	b	L15a72c
L15a728:
	mov	w20, #0
L15a72c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 15a744   
sub_15a744:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15a794
	adrp	x8, #2961408
	ldr	x0, [x8, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbnz	x0, L15a7b8
L15a794:
	adrp	x8, #2985984
	ldr	x8, [x8, #1104]
	cbz	x8, L15a7b8
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blr	x8
	mov	x21, x0
	b	L15a7bc
L15a7b8:
	mov	w21, #0
L15a7bc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 15a7e0   
sub_15a7e0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	cbz	x0, L15a824
	mov	x21, x1
	cbz	x1, L15a824
	mov	x19, x3
	mov	x20, x2
	bl	imp_object_getClass
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	sub_159430
L15a824:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 15a834   
sub_15a834:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldr	x8, [x8, #1112]
	cbz	x8, L15a87c
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L15a880
L15a87c:
	mov	x20, #0
L15a880:
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15a8c8
	adrp	x23, #2961408
	ldr	x0, [x23, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15a8c8
	adrp	x8, #2920448
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x0, L15a8d8
	mov	x0, x22
	bl	imp_objc_retain
	b	L15a8f4
L15a8c8:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x20
	b	L15a9a4
L15a8d8:
	adrp	x8, #2940928
	ldr	x0, [x8, #2912]
	adrp	x8, #2920448
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15a8f4:
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x23, #3128]
	adrp	x8, #2920448
	ldr	x22, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2748416  // str "rpc-persist-pns-region-1"
	add	x3, x3, #928
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x2, [x23, #3128]
	adrp	x3, #2748416  // str "rpc-persist-pns-region-2"
	add	x3, x3, #960
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x2, [x23, #3128]
	adrp	x3, #2748416  // str "rpc-persist-pns-region-3"
	add	x3, x3, #992
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x23, #2748416  // str "0"
	add	x23, x23, #1024
	adrp	x3, #2748416  // str "rpc-persist-pyxis-policy-1"
	add	x3, x3, #1056
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x3, #2748416  // str "rpc-persist-pyxis-policy-v-tnc"
	add	x3, x3, #1088
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2916352
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L15a9a4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 15a9cc   
sub_15a9cc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15aa9c
	adrp	x23, #2961408
	ldr	x0, [x23, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15aa9c
	adrp	x8, #2940928
	ldr	x0, [x8, #2632]
	adrp	x8, #2916352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L15aa9c
	adrp	x8, #2920448
	ldr	x22, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2748416  // str "rpc-persist-pns-region"
	add	x2, x2, #1120
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L15aa78
	ldr	x0, [x23, #3128]
	bl	imp_objc_retain
	b	L15aac0
L15aa78:
	adrp	x2, #2748416  // str "rpc-persist-pyxis-policy"
	add	x2, x2, #1152
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L15aa9c
	adrp	x21, #2748416  // str "0"
	add	x21, x21, #1024
	b	L15aacc
L15aa9c:
	adrp	x8, #2985984
	ldr	x8, [x8, #1120]
	cbz	x8, L15aac8
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15aac0:
	mov	x21, x0
	b	L15aacc
L15aac8:
	mov	x21, #0
L15aacc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 15aaf4   
sub_15aaf4:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x2
	mov	x19, x1
	adrp	x8, #2564096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2985984
	ldr	x8, [x8, #1128]
	cbz	x8, L15ab6c
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L15ab70
L15ab6c:
	mov	x22, #0
L15ab70:
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15abc0
	adrp	x8, #2961408
	ldr	x0, [x8, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15abc0
	adrp	x8, #2920448
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	str	x21, [sp, #24]
	str	x22, [sp, #8]
	cbz	x0, L15abd0
	mov	x0, x19
	bl	imp_objc_retain
	b	L15abec
L15abc0:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x22
	b	L15ad60
L15abd0:
	adrp	x8, #2940928
	ldr	x0, [x8, #2912]
	adrp	x8, #2920448
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15abec:
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	str	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15ad30
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x27, [x8]
	adrp	x26, #2940928
L15ac44:
	mov	x22, #0
	adrp	x8, #2916352
	ldr	x19, [x8, #2928]  // sel class
	nop
	ldr	x20, [x8, #2936]
	adrp	x8, #2920448
	ldr	x21, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x24, [x8, #656]
L15ac68:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L15ac80
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L15ac80:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x22, lsl #3]
	ldr	x0, [x26, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L15ad04
	mov	x0, x28
	mov	x1, x21
	adrp	x2, #2748416  // str "rpc-persist-pns-region"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	cbz	w0, L15acd4
	adrp	x8, #2961408
	ldr	x2, [x8, #3128]
	ldr	x0, [sp, #40]
	mov	x1, x24
	b	L15acfc
L15acd4:
	mov	x0, x28
	mov	x1, x21
	adrp	x2, #2748416  // str "rpc-persist-pyxis-policy"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	cbz	w0, L15ad04
	ldr	x0, [sp, #40]
	mov	x1, x24
	adrp	x2, #2748416  // str "0"
	add	x2, x2, #1024
L15acfc:
	mov	x3, x28
	bl	imp_objc_msgSend
L15ad04:
	add	x22, x22, #1
	cmp	x22, x25
	b.lo	L15ac68
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L15ac44
L15ad30:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x1, [x8, #3992]  // sel copy
	ldr	x20, [sp, #40]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldp	x20, x21, [sp, #16]
	ldr	x22, [sp, #8]
L15ad60:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2564096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15adb4
	mov	x0, x19
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L15adb4:
	bl	imp___stack_chk_fail

// @function 15adb8   
sub_15adb8:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x20, x1
	adrp	x8, #2564096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2985984
	ldr	x8, [x8, #1136]
	cbz	x8, L15ae1c
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L15ae20
L15ae1c:
	mov	x20, #0
L15ae20:
	adrp	x8, #2985984
	ldrb	w8, [x8, #952]
	cbz	w8, L15ae6c
	adrp	x26, #2961408
	ldr	x0, [x26, #3128]
	adrp	x8, #2916352
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15ae6c
	adrp	x8, #2920448
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	str	x19, [sp, #8]
	cbz	x0, L15ae7c
	mov	x0, x22
	bl	imp_objc_retain
	b	L15ae98
L15ae6c:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x20
	b	L15afdc
L15ae7c:
	adrp	x8, #2940928
	ldr	x0, [x8, #2912]
	adrp	x8, #2920448
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15ae98:
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	adrp	x8, #2744320  // str "carrier_region"
	add	x8, x8, #3840
	stp	q0, q0, [sp, #16]
	adrp	x9, #2744320  // str "sys_region"
	add	x9, x9, #3904
	adrp	x10, #2744320  // str "sim_region"
	add	x10, x10, #3936
	stp	x8, x9, [sp, #88]
	adrp	x8, #2744320  // str "network_sim_region"
	add	x8, x8, #4064
	adrp	x9, #2744320  // str "current_region"
	add	x9, x9, #4032
	stp	x10, x8, [sp, #104]
	adrp	x8, #2744320  // str "region"
	add	x8, x8, #896
	adrp	x10, #2748416  // str "priority_region"
	add	x10, x10, #64
	stp	x9, x8, [sp, #120]
	str	x10, [sp, #136]
	adrp	x8, #2940928
	ldr	x0, [x8, #2592]
	adrp	x8, #2916352
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2916352
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15afb4
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x28, #2920448
L15af50:
	mov	x19, #0
	ldr	x25, [x28, #656]
L15af58:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L15af70
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L15af70:
	ldr	x8, [sp, #24]
	ldr	x3, [x8, x19, lsl #3]
	ldr	x2, [x26, #3128]
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L15af58
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L15af50
L15afb4:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x19, [sp, #8]
L15afdc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2564096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15b028
	mov	x0, x22
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L15b028:
	bl	imp___stack_chk_fail

// @function 15b02c   
sub_15b02c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b078
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b078
	ldr	x0, [x21, #3128]
	bl	imp_objc_retain
	b	L15b098
L15b078:
	adrp	x8, #2981888
	ldr	x8, [x8, #1144]
	cbz	x8, L15b0a0
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b098:
	mov	x20, x0
	b	L15b0a4
L15b0a0:
	mov	x20, #0
L15b0a4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15b0c0   
sub_15b0c0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b124
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L15b124
	adrp	x22, #2957312
	ldr	x0, [x22, #3144]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L15b124
	ldr	x0, [x22, #3144]
	bl	imp_objc_retain
	b	L15b144
L15b124:
	adrp	x8, #2981888
	ldr	x8, [x8, #1152]
	cbz	x8, L15b14c
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b144:
	mov	x20, x0
	b	L15b150
L15b14c:
	mov	x20, #0
L15b150:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15b16c   
sub_15b16c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b1d0
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L15b1d0
	adrp	x22, #2957312
	ldr	x0, [x22, #3152]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L15b1d0
	ldr	x0, [x22, #3152]
	bl	imp_objc_retain
	b	L15b1f0
L15b1d0:
	adrp	x8, #2981888
	ldr	x8, [x8, #1160]
	cbz	x8, L15b1f8
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b1f0:
	mov	x20, x0
	b	L15b1fc
L15b1f8:
	mov	x20, #0
L15b1fc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15b218   
sub_15b218:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b264
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b264
	adrp	x8, #2957312
	ldr	x0, [x8, #3120]
	bl	imp_objc_retain
	b	L15b284
L15b264:
	adrp	x8, #2981888
	ldr	x8, [x8, #1168]
	cbz	x8, L15b28c
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b284:
	mov	x20, x0
	b	L15b290
L15b28c:
	mov	x20, #0
L15b290:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 15b2a8   
sub_15b2a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b30c
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L15b30c
	adrp	x22, #2957312
	ldr	x0, [x22, #3160]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L15b30c
	ldr	x0, [x22, #3160]
	bl	imp_objc_retain
	b	L15b32c
L15b30c:
	adrp	x8, #2981888
	ldr	x8, [x8, #1176]
	cbz	x8, L15b334
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b32c:
	mov	x20, x0
	b	L15b338
L15b334:
	mov	x20, #0
L15b338:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15b354   
sub_15b354:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b3e4
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b3e4
	adrp	x21, #2981888
	ldr	d0, [x21, #1248]
	fcmp	d0, #0.0
	b.ne	L15b3b4
	bl	imp_CFAbsoluteTimeGetCurrent
	fmov	d1, #15.00000000
	fadd	d0, d0, d1
	str	d0, [x21, #1248]
L15b3b4:
	bl	imp_CFAbsoluteTimeGetCurrent
	ldr	d1, [x21, #1248]
	fcmp	d0, d1
	b.pl	L15b3e4
	adrp	x8, #2981888
	ldr	x8, [x8, #984]
	cmn	x8, #1
	b.ne	L15b42c
L15b3d4:
	adrp	x8, #2981888
	ldr	x0, [x8, #976]
	bl	imp_objc_retain
	b	L15b404
L15b3e4:
	adrp	x8, #2981888
	ldr	x8, [x8, #1184]
	cbz	x8, L15b40c
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b404:
	mov	x20, x0
	b	L15b410
L15b40c:
	mov	x20, #0
L15b410:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L15b42c:
	adrp	x0, #2981888
	add	x0, x0, #984
	adrp	x1, #2637824
	add	x1, x1, #3616
	bl	imp_dispatch_once
	b	L15b3d4

// @function 15b444   
sub_15b444:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b4d4
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b4d4
	adrp	x21, #2981888
	ldr	d0, [x21, #1248]
	fcmp	d0, #0.0
	b.ne	L15b4a4
	bl	imp_CFAbsoluteTimeGetCurrent
	fmov	d1, #15.00000000
	fadd	d0, d0, d1
	str	d0, [x21, #1248]
L15b4a4:
	bl	imp_CFAbsoluteTimeGetCurrent
	ldr	d1, [x21, #1248]
	fcmp	d0, d1
	b.pl	L15b4d4
	adrp	x8, #2981888
	ldr	x8, [x8, #984]
	cmn	x8, #1
	b.ne	L15b51c
L15b4c4:
	adrp	x8, #2981888
	ldr	x0, [x8, #976]
	bl	imp_objc_retain
	b	L15b4f4
L15b4d4:
	adrp	x8, #2981888
	ldr	x8, [x8, #1192]
	cbz	x8, L15b4fc
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b4f4:
	mov	x20, x0
	b	L15b500
L15b4fc:
	mov	x20, #0
L15b500:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L15b51c:
	adrp	x0, #2981888
	add	x0, x0, #984
	adrp	x1, #2637824
	add	x1, x1, #3616
	bl	imp_dispatch_once
	b	L15b4c4

// @function 15b534   
sub_15b534:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b5c4
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b5c4
	adrp	x21, #2981888
	ldr	d0, [x21, #1248]
	fcmp	d0, #0.0
	b.ne	L15b594
	bl	imp_CFAbsoluteTimeGetCurrent
	fmov	d1, #15.00000000
	fadd	d0, d0, d1
	str	d0, [x21, #1248]
L15b594:
	bl	imp_CFAbsoluteTimeGetCurrent
	ldr	d1, [x21, #1248]
	fcmp	d0, d1
	b.pl	L15b5c4
	adrp	x8, #2981888
	ldr	x8, [x8, #984]
	cmn	x8, #1
	b.ne	L15b61c
L15b5b4:
	adrp	x8, #2981888
	ldr	x8, [x8, #976]
	cmp	x8, x19
	b.eq	L15b60c
L15b5c4:
	adrp	x8, #2981888
	ldr	x8, [x8, #1200]
	cbz	x8, L15b5ec
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b5e4:
	mov	x20, x0
	b	L15b5f0
L15b5ec:
	mov	x20, #0
L15b5f0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L15b60c:
	adrp	x8, #2957312
	ldr	x0, [x8, #3168]
	bl	imp_objc_retain
	b	L15b5e4
L15b61c:
	adrp	x0, #2981888
	add	x0, x0, #984
	adrp	x1, #2637824
	add	x1, x1, #3616
	bl	imp_dispatch_once
	b	L15b5b4

// @function 15b634   
sub_15b634:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b690
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b690
	adrp	x8, #2981888
	ldr	x8, [x8, #1000]
	cmn	x8, #1
	b.ne	L15b6d4
L15b680:
	adrp	x8, #2981888
	ldr	x0, [x8, #992]
	bl	imp_objc_retain
	b	L15b6b0
L15b690:
	adrp	x8, #2981888
	ldr	x8, [x8, #1208]
	cbz	x8, L15b6b8
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b6b0:
	mov	x20, x0
	b	L15b6bc
L15b6b8:
	mov	x20, #0
L15b6bc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue
L15b6d4:
	adrp	x0, #2981888
	add	x0, x0, #1000
	adrp	x1, #2637824
	add	x1, x1, #3648
	bl	imp_dispatch_once
	b	L15b680

// @function 15b6ec   
sub_15b6ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b748
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b748
	adrp	x8, #2981888
	ldr	x8, [x8, #1000]
	cmn	x8, #1
	b.ne	L15b78c
L15b738:
	adrp	x8, #2981888
	ldr	x0, [x8, #992]
	bl	imp_objc_retain
	b	L15b768
L15b748:
	adrp	x8, #2981888
	ldr	x8, [x8, #1216]
	cbz	x8, L15b770
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b768:
	mov	x20, x0
	b	L15b774
L15b770:
	mov	x20, #0
L15b774:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue
L15b78c:
	adrp	x0, #2981888
	add	x0, x0, #1000
	adrp	x1, #2637824
	add	x1, x1, #3648
	bl	imp_dispatch_once
	b	L15b738

// @function 15b7a4   
sub_15b7a4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b7f0
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b7f0
	ldr	x0, [x21, #3128]
	bl	imp_objc_retain
	b	L15b810
L15b7f0:
	adrp	x8, #2981888
	ldr	x8, [x8, #1224]
	cbz	x8, L15b818
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b810:
	mov	x20, x0
	b	L15b81c
L15b818:
	mov	x20, #0
L15b81c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15b838   
sub_15b838:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b8a8
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b8a8
	adrp	x8, #2936832
	ldr	x0, [x8, #2632]
	ldr	x8, [x21, #3128]
	adrp	x9, #2916352
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #2740224  // str "en_%@"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L15b8c4
L15b8a8:
	adrp	x8, #2981888
	ldr	x8, [x8, #1240]
	cbz	x8, L15b8d0
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
L15b8c4:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L15b8d4
L15b8d0:
	mov	x20, #0
L15b8d4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 15b8f4   
sub_15b8f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b940
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b940
	ldr	x0, [x21, #3128]
	bl	imp_objc_retain
	b	L15b960
L15b940:
	adrp	x8, #2981888
	ldr	x8, [x8, #960]
	cbz	x8, L15b968
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b960:
	mov	x20, x0
	b	L15b96c
L15b968:
	mov	x20, #0
L15b96c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15b988   
sub_15b988:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15b9d4
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15b9d4
	ldr	x0, [x21, #3128]
	bl	imp_objc_retain
	b	L15b9f4
L15b9d4:
	adrp	x8, #2981888
	ldr	x8, [x8, #1256]
	cbz	x8, L15b9fc
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15b9f4:
	mov	x20, x0
	b	L15ba00
L15b9fc:
	mov	x20, #0
L15ba00:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15ba1c   
sub_15ba1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15ba68
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15ba68
	ldr	x0, [x21, #3128]
	bl	imp_objc_retain
	b	L15ba88
L15ba68:
	adrp	x8, #2981888
	ldr	x8, [x8, #1264]
	cbz	x8, L15ba90
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15ba88:
	mov	x20, x0
	b	L15ba94
L15ba90:
	mov	x20, #0
L15ba94:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15bab0   
sub_15bab0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15bafc
	adrp	x21, #2957312
	ldr	x0, [x21, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15bafc
	ldr	x0, [x21, #3128]
	bl	imp_objc_retain
	b	L15bb1c
L15bafc:
	adrp	x8, #2981888
	ldr	x8, [x8, #1272]
	cbz	x8, L15bb24
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L15bb1c:
	mov	x20, x0
	b	L15bb28
L15bb24:
	mov	x20, #0
L15bb28:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15bb44   
sub_15bb44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2981888
	ldr	x8, [x8, #1280]
	cbz	x8, L15bb70
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L15bb74
L15bb70:
	mov	x19, #0
L15bb74:
	mov	x0, x19
	bl	sub_15bdcc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 15bba0   
sub_15bba0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2981888
	ldr	x8, [x8, #1288]
	cbz	x8, L15bbcc
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L15bbd0
L15bbcc:
	mov	x19, #0
L15bbd0:
	mov	x0, x19
	bl	sub_15bdcc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 15bbfc   
sub_15bbfc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2981888
	ldr	x8, [x8, #1296]
	cbz	x8, L15bc28
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L15bc2c
L15bc28:
	mov	x19, #0
L15bc2c:
	mov	x0, x19
	bl	sub_15bdcc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 15bc58   
sub_15bc58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2981888
	ldr	x8, [x8, #1304]
	cbz	x8, L15bc84
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L15bc88
L15bc84:
	mov	x19, #0
L15bc88:
	mov	x0, x19
	bl	sub_15bdcc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 15bcb4   
sub_15bcb4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2981888
	ldr	x8, [x8, #1312]
	cbz	x8, L15bd0c
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L15bd10
L15bd0c:
	mov	x21, #0
L15bd10:
	adrp	x8, #2936832
	ldr	x0, [x8, #2584]
	adrp	x8, #2912256
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L15bd50
	mov	x0, x21
	bl	sub_15bdcc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L15bd58
L15bd50:
	mov	x0, x21
	bl	imp_objc_retain
L15bd58:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15bd88   
sub_15bd88:
	mov	w0, #1
	ret

// @function 15bd90   
sub_15bd90:
	mov	w0, #1
	ret

// @function 15bd98   
sub_15bd98:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2981888
	ldr	x8, [x8, #1336]
	cbz	x8, L15bdc0
	blr	x8
	cmp	x0, #0
	mov	w8, #2
	csel	x0, x8, x0, eq
	b	L15bdc4
L15bdc0:
	mov	w0, #2
L15bdc4:
	ldp	x29, x30, [sp], #16
	ret

// @function 15bdcc   
sub_15bdcc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2981888
	ldrb	w8, [x8, #952]
	cbz	w8, L15be6c
	adrp	x8, #2957312
	ldr	x0, [x8, #3128]
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L15be6c
	adrp	x8, #2936832
	ldr	x0, [x8, #2584]
	adrp	x8, #2912256
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L15be6c
	adrp	x8, #2916352
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	bl	sub_15a150
	adrp	x8, #2912256
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L15be78
L15be6c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
L15be78:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 15be94   
sub_15be94:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_15bf20
	adrp	x8, #2936832
	ldr	x0, [x8, #2904]
	adrp	x8, #2916352
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2744320  // str "cld.lock.pass"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w21, ne
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 15bf20   
sub_15bf20:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	adrp	x8, #2560000
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2936832
	ldr	x0, [x8, #2904]
	adrp	x8, #2916352
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2744320  // str "cld.lock.pass"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2912256
	ldr	x23, [x8, #2944]  // sel length
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L15bfcc
	adrp	x8, #2981888
	ldrb	w9, [x8, #1512]
	tbnz	w9, #0, L15c2ac
	mov	w9, #1
	strb	w9, [x8, #1512]
	bl	sub_15c634
	b	L15c2ac
L15bfcc:
	bl	sub_164d1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2936832
	ldr	x0, [x8, #2576]
	adrp	x8, #2912256
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x8, [x8, #1296]
	ldr	x3, [x8]
	adrp	x8, #2912256
	ldr	x22, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2555904
	ldr	x8, [x8, #1280]
	ldr	x2, [x8]
	adrp	x8, #2555904
	ldr	x8, [x8, #1272]
	ldr	x3, [x8]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	str	xzr, [sp, #96]
	add	x1, sp, #96
	mov	x0, x20
	bl	imp_SecItemCopyMatching
	cbnz	w0, L15c2a4
	ldr	x21, [sp, #96]
	cbz	x21, L15c2a4
	adrp	x8, #2932736
	ldr	x0, [x8, #3912]
	adrp	x8, #2924544
	ldr	x1, [x8, #3360]  // sel propertyListWithData:options:format:error:
	mov	x2, x21
	mov	x3, #0
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2932736
	ldr	x0, [x8, #2584]
	adrp	x8, #2908160
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L15c294
	adrp	x8, #2912256
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x24, #2740224  // str "cld.lock.pass"
	add	x24, x24, #2208
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x23, L15c294
	stp	x21, x20, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2740224  // str "cld.lock.salt"
	add	x8, x8, #3616
	adrp	x9, #2740224  // str "cld.lock.kind"
	add	x9, x9, #2336
	stp	x8, x24, [x29, #-136]
	adrp	x8, #2740224  // str "cld.lock.len"
	add	x8, x8, #2368
	adrp	x10, #2740224  // str "cld.lock.word"
	add	x10, x10, #2240
	stp	x9, x8, [x29, #-120]
	stur	x10, [x29, #-104]
	adrp	x8, #2932736
	ldr	x0, [x8, #2592]
	adrp	x8, #2908160
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #136
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #104
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15c26c
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
L15c1b0:
	mov	x24, #0
	adrp	x8, #2912256
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2908160
	ldr	x27, [x8, #2848]  // sel setObject:forKey:
L15c1c4:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L15c1dc
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L15c1dc:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x24, lsl #3]
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L15c240
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x27
	mov	x2, x21
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L15c240:
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	L15c1c4
	add	x2, sp, #32
	add	x3, sp, #104
	mov	x0, x23
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L15c1b0
L15c26c:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x0, [x8, #2560]
	adrp	x8, #2908160
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2740224  // str "lock: put back from the Keychain copy"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	ldp	x21, x20, [sp, #8]
L15c294:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L15c2a4:
	mov	x0, x20
	bl	imp_objc_release
L15c2ac:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2555904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15c2ec
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
L15c2ec:
	bl	imp___stack_chk_fail

// @function 15c2f0   
sub_15c2f0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2932736
	ldr	x0, [x8, #2904]
	adrp	x8, #2912256
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2908160
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L15c43c
	mov	x0, x19
	bl	sub_15c91c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2908160
	ldr	x23, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2740224  // str "cld.lock.pass"
	add	x3, x3, #2208
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x27, #2932736
	cmp	x0, #4
	b.lo	L15c4b4
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x24, #2654208  // str "text"
	add	x24, x24, #1984
	cmp	x0, #8
	b.hi	L15c4bc
	ldr	x0, [x27, #2736]
	adrp	x8, #2920448
	ldr	x1, [x8, #2976]  // sel decimalDigitCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2916352
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #2740224  // str "digits"
	add	x8, x8, #2304
	mov	x9, #9223372036854775807
	cmp	x0, x9
	csel	x24, x8, x24, eq
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L15c4bc
L15c43c:
	adrp	x8, #2912256
	ldr	x22, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2740224  // str "cld.lock.pass"
	add	x2, x2, #2208
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x2, #2740224  // str "cld.lock.word"
	add	x2, x2, #2240
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2932736
	ldr	x0, [x8, #2568]
	adrp	x8, #2908160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2740224  // str "privacy.lock"
	add	x3, x3, #2272
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	bl	sub_15c634
	b	L15c604
L15c4b4:
	adrp	x24, #2654208  // str "text"
	add	x24, x24, #1984
L15c4bc:
	adrp	x3, #2740224  // str "cld.lock.kind"
	add	x3, x3, #2336
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2740224  // str "cld.lock.len"
	add	x3, x3, #2368
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2912256
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x27, #2736]
	adrp	x8, #2908160
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L15c5a8
	mov	x0, x24
	bl	sub_15c91c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2740224  // str "cld.lock.word"
	add	x3, x3, #2240
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L15c5a8:
	adrp	x8, #2932736
	ldr	x0, [x8, #2568]
	adrp	x8, #2908160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2740224  // str "privacy.lock"
	add	x3, x3, #2272
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2916352
	ldr	x1, [x8, #280]  // sel synchronize
	mov	x0, x21
	bl	imp_objc_msgSend
	bl	sub_15c634
	mov	x0, x24
	bl	imp_objc_release
L15c604:
	mov	x0, x21
	bl	imp_objc_release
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

// @function 15c634   
sub_15c634:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #2555904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2932736
	ldr	x0, [x8, #2904]
	adrp	x8, #2912256
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2932736
	ldr	x0, [x8, #2912]
	adrp	x8, #2912256
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	adrp	x8, #2740224  // str "cld.lock.salt"
	add	x8, x8, #3616
	stp	q0, q0, [sp, #48]
	adrp	x9, #2740224  // str "cld.lock.pass"
	add	x9, x9, #2208
	adrp	x10, #2740224  // str "cld.lock.kind"
	add	x10, x10, #2336
	stp	x8, x9, [x29, #-136]
	adrp	x8, #2740224  // str "cld.lock.len"
	add	x8, x8, #2368
	adrp	x9, #2740224  // str "cld.lock.word"
	add	x9, x9, #2240
	stp	x10, x8, [x29, #-120]
	stur	x9, [x29, #-104]
	adrp	x8, #2932736
	ldr	x0, [x8, #2592]
	adrp	x8, #2908160
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #136
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #88
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L15c7d4
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
L15c738:
	mov	x22, #0
	adrp	x8, #2908160
	ldr	x24, [x8, #2800]  // sel objectForKey:
	adrp	x8, #2912256
	ldr	x25, [x8, #656]  // sel setObject:forKeyedSubscript:
L15c74c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L15c764
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L15c764:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L15c7a0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x27
	mov	x3, x26
	bl	imp_objc_msgSend
L15c7a0:
	mov	x0, x27
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L15c74c
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L15c738
L15c7d4:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x0, [x8, #3912]
	adrp	x8, #2920448
	ldr	x1, [x8, #1856]  // sel dataWithPropertyList:format:options:error:
	mov	x2, x20
	mov	w3, #200
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_164d1c
	bl	imp_SecItemDelete
	adrp	x8, #2912256
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2740224  // str "cld.lock.pass"
	add	x2, x2, #2208
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x21, L15c8c8
	cbz	x22, L15c8c8
	bl	sub_164d1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2555904
	ldr	x8, [x8, #1304]
	ldr	x3, [x8]
	adrp	x8, #2912256
	ldr	x22, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2555904
	ldr	x8, [x8, #1184]
	ldr	x2, [x8]
	adrp	x8, #2555904
	ldr	x8, [x8, #1168]
	ldr	x3, [x8]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, #0
	bl	imp_SecItemAdd
	mov	x0, x23
	bl	imp_objc_release
L15c8c8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2555904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15c918
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L15c918:
	bl	imp___stack_chk_fail

// @function 15c91c   
sub_15c91c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #2555904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L15cb30
	adrp	x25, #2932736
	ldr	x0, [x25, #2904]
	adrp	x8, #2912256
	ldr	x22, [x8, #496]  // sel standardUserDefaults
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2740224  // str "cld.lock.salt"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cbnz	x0, L15ca44
	adrp	x8, #2932736
	ldr	x0, [x8, #3024]
	adrp	x8, #2912256
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2912256
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2904]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2908160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2740224  // str "cld.lock.salt"
	add	x3, x3, #3616
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x24
L15ca44:
	adrp	x8, #2908160
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2440]  // sel dataUsingEncoding:
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #2920448
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x1, x0
	add	x25, sp, #8
	add	x2, sp, #8
	mov	x0, x23
	bl	imp_CC_SHA256
	adrp	x8, #2932736
	ldr	x0, [x8, #2880]
	adrp	x8, #2912256
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x26, #0
	adrp	x8, #2912256
	ldr	x23, [x8, #424]  // sel appendFormat:
	adrp	x24, #2740224  // str "%02x"
	add	x24, x24, #3648
L15caf8:
	ldrb	w8, [x25, x26]
	str	x8, [sp]
	mov	x0, x20
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, #32
	b.ne	L15caf8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L15cb34
L15cb30:
	mov	x20, #0
L15cb34:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2555904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L15cb74
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue
L15cb74:
	bl	imp___stack_chk_fail

// @function 15cb78   
sub_15cb78:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2936832
	ldr	x0, [x8, #240]
	adrp	x8, #2908160
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	str	xzr, [sp, #8]
	adrp	x8, #2924544
	ldr	x1, [x8, #2832]  // sel canEvaluatePolicy:error:
	add	x3, sp, #8
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 15cbd8   
sub_15cbd8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2936832
	ldr	x0, [x8, #240]
	adrp	x8, #2908160
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2924544
	ldr	x1, [x8, #2832]  // sel canEvaluatePolicy:error:
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2924544
	ldr	x1, [x8, #2840]  // sel biometryType
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2740224  // str "Face ID"
	add	x8, x8, #2400
	adrp	x9, #2682880  // str "Touch ID"
	add	x9, x9, #3168
	cmp	x0, #1
	csel	x0, x9, x8, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 15d394   
sub_15d394:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2928640
	ldr	x0, [x8, #2696]
	adrp	x8, #2908160
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1060864
	ldr	d1, [x8, #3448]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #2904064
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 15d4a0   
sub_15d4a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2928640
	ldr	x0, [x8, #2696]
	adrp	x8, #2908160
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1060864
	ldr	d1, [x8, #2976]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #2904064
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
