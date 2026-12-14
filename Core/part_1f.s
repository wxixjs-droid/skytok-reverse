// @function 1f0a10   
sub_1f0a10:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	stur	xzr, [x29, #-8]
	stp	xzr, xzr, [sp, #8]
	mov	x8, #4607182418800017408
	str	x8, [sp]
	adrp	x8, #2306048
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	sub	x2, x29, #8
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	bl	imp_objc_msgSend
	ldur	d0, [x29, #-8]
	nop
	ldr	d1, #460928
	fmul	d0, d0, d1
	ldr	d1, [sp, #16]
	nop
	ldr	d2, #460920
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #8]
	nop
	ldr	d2, #460908
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	nop
	ldr	d1, #458404
	fdiv	d0, d0, d1
	adrp	x8, #2326528
	ldr	x0, [x8, #2696]
	nop
	ldr	d1, #460880
	fcmp	d0, d1
	b.le	L1f0ad0
	adrp	x8, #2306048
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	nop
	ldr	d0, #459152
	nop
	ldr	d1, #459080
	nop
	ldr	d2, #459160
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	b	L1f0adc
L1f0ad0:
	adrp	x8, #2306048
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
L1f0adc:
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #32]
	add	sp, sp, #48
	b	imp_objc_autoreleaseReturnValue

// @function 1f2974   
sub_1f2974:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #24]
	adrp	x8, #2297856
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d8, #1.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	ldr	x0, [x8, #32]
	mov	x1, x20
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 1f29c8   
sub_1f29c8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #32]
	adrp	x8, #1941504
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2293760
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1f2a10   
sub_1f2a10:
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #88]
	cbz	x0, L1f2a28
	adrp	x8, #2301952
	ldr	x1, [x8, #2304]  // sel becomeFirstResponder
	b	imp_objc_msgSend
L1f2a28:
	ret

// @function 1f2c68   
sub_1f2c68:
	ldr	x0, [x0, #32]
	adrp	x8, #2318336
	ldr	x1, [x8, #528]  // sel layout
	b	imp_objc_msgSend

// @function 1f2e04   
sub_1f2e04:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #32]
	adrp	x8, #1941504
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2293760
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1f2f8c   
sub_1f2f8c:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #24]
	adrp	x8, #2297856
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	ldr	x0, [x8, #32]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #451204
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2293760
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1f301c   
sub_1f301c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #16]
	adrp	x8, #2293760
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	cbz	x0, L1f3050
	ldr	x8, [x0, #16]
	blr	x8
L1f3050:
	ldr	x8, [x19, #32]
	ldr	x0, [x8, #128]
	str	xzr, [x8, #128]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1f3128   
sub_1f3128:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x1
	adrp	x8, #1937408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2314240
	ldr	x0, [x8, #2656]
	adrp	x8, #2289664
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1f3364
	adrp	x8, #2289664
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1f3364
	adrp	x25, #4542464
	ldr	x8, [x25, #2976]
	cbnz	x8, L1f31e4
	adrp	x8, #2314240
	ldr	x0, [x8, #3640]
	adrp	x8, #2297856
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #2976]
	str	x0, [x25, #2976]
	mov	x0, x8
	bl	imp_objc_release
L1f31e4:
	adrp	x26, #4542464
	ldr	x8, [x26, #2984]
	cbnz	x8, L1f321c
	adrp	x8, #2314240
	ldr	x0, [x8, #3640]
	adrp	x8, #2297856
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x26, #2984]
	str	x0, [x26, #2984]
	mov	x0, x8
	bl	imp_objc_release
L1f321c:
	adrp	x22, #2334720
	ldr	x1, [x22, #3920]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L1f331c
	ldr	x21, [x22, #3920]
	adrp	x8, #2035712  // str "text"
	add	x8, x8, #1984
	str	x8, [sp, #8]
	adrp	x8, #2289664
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2031616  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2105344  // str "hidden"
	add	x9, x9, #1152
	stp	x9, x8, [sp, #16]
	adrp	x8, #2314240
	ldr	x23, [x8, #2576]
	adrp	x8, #2293760
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
	adrp	x8, #2314240
	ldr	x0, [x8, #2584]
	adrp	x8, #2289664
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1f331c:
	adrp	x8, #2334720
	ldr	x1, [x8, #3928]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	ldr	x0, [x25, #2976]
	adrp	x8, #2289664
	ldr	x21, [x8, #3936]  // sel addObject:
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2984]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	sub_1f33ac
L1f3364:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #1937408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f33a8
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
L1f33a8:
	bl	imp___stack_chk_fail

// @function 1f33ac   
sub_1f33ac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3928]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1f348c
	adrp	x8, #2289664
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L1f3430
	adrp	x8, #2289664
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L1f3430:
	adrp	x8, #2293760
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1f3458
	adrp	x8, #2289664
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
L1f3458:
	adrp	x8, #2293760
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	nop
	ldr	d1, #823636
	fcmp	d0, d1
	b.pl	L1f348c
	adrp	x8, #2293760
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
L1f348c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f34a8   
sub_1f34a8:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #1937408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x24, #4542464
	ldr	x0, [x24, #2984]
	adrp	x8, #2293760
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2289664
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f35a4
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2293760
	adrp	x27, #4542464
L1f3538:
	mov	x28, #0
	ldr	x22, [x26, #3776]
L1f3540:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1f3558
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1f3558:
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x28, lsl #3]
	mov	x0, x23
	bl	sub_1f35f8
	ldr	x0, [x27, #2976]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L1f3540
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1f3538
L1f35a4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x24, #2984]
	adrp	x8, #2293760
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-96]
	adrp	x9, #1937408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f35f4
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1f35f4:
	bl	imp___stack_chk_fail

// @function 1f35f8   
sub_1f35f8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #2334720
	ldr	x1, [x21, #3928]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1f3750
	ldr	x1, [x21, #3928]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x23, #2334720
	ldr	x1, [x23, #3920]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1f3738
	adrp	x8, #2293760
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2035712  // str "text"
	add	x2, x2, #1984
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2314240
	ldr	x0, [x8, #2632]
	adrp	x8, #2289664
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x2, x21, xzr, ne
	adrp	x8, #2289664
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x2, #2105344  // str "hidden"
	add	x2, x2, #1152
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2293760
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x1, [x23, #3920]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	b	L1f3748
L1f3738:
	adrp	x8, #2293760
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x19
	bl	imp_objc_msgSend
L1f3748:
	mov	x0, x20
	bl	imp_objc_release
L1f3750:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1f3768   
sub_1f3768:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #3936]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1f37a8
	mov	x0, x20
	bl	imp_objc_retain
	b	L1f37c0
L1f37a8:
	adrp	x8, #2289664
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1f37c0:
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1f37e8   
sub_1f37e8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L1f3810
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1f3810:
	adrp	x8, #2314240
	ldr	x0, [x8, #2616]
	adrp	x8, #2289664
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2002944
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #2314240
	ldr	x0, [x8, #2984]
	adrp	x8, #2293760
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2023424
	add	x5, x5, #3504
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f38a4   
sub_1f38a4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #1937408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2314240
	ldr	x0, [x8, #2568]
	adrp	x8, #2289664
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2031616  // str "feature.videoMeta"
	add	x2, x2, #1696
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w20, #0, L1f3a08
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x25, #4542464
	ldr	x0, [x25, #2976]
	adrp	x8, #2293760
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2289664
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f3a00
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x27, #4542464
L1f3974:
	mov	x28, #0
	adrp	x8, #2289664
	ldr	x22, [x8, #3928]  // sel containsObject:
	adrp	x8, #2293760
	ldr	x23, [x8, #3776]  // sel removeObject:
L1f3988:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1f39a0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1f39a0:
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x28, lsl #3]
	ldr	x0, [x27, #2984]
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f39d4
	mov	x0, x24
	bl	sub_1f35f8
	ldr	x0, [x25, #2976]
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
L1f39d4:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L1f3988
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1f3974
L1f3a00:
	mov	x0, x19
	bl	imp_objc_release
L1f3a08:
	ldur	x8, [x29, #-96]
	adrp	x9, #1937408
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f3a40
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1f3a40:
	bl	imp___stack_chk_fail

// @function 1f3a44   
sub_1f3a44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #1757184
	add	x0, x0, #3547
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #96]  // sel updateWithModel:
	adr	x2, #272
	nop
	adrp	x3, #4542464
	add	x3, x3, #2992
	bl	imp_MSHookMessageEx
	adrp	x8, #2314240
	ldr	x1, [x8, #560]  // sel updateTimeStampLabel
	adr	x2, #344
	nop
	adrp	x3, #4542464
	add	x3, x3, #3000
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2314240
	ldr	x1, [x8, #568]  // sel layoutTimeStampLabel
	adr	x2, #376
	nop
	adrp	x3, #4542464
	add	x3, x3, #3008
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2306048
	ldr	x1, [x8, #3592]  // sel containerWillDisplay
	adr	x2, #408
	nop
	adrp	x3, #4542464
	add	x3, x3, #3016
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1744896
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #3192]  // sel setText:
	adr	x2, #424
	nop
	adrp	x3, #4542464
	add	x3, x3, #3024
	bl	imp_MSHookMessageEx
	adrp	x8, #2297856
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	adr	x2, #576
	nop
	adrp	x3, #4542464
	add	x3, x3, #3032
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2289664
	ldr	x1, [x8, #3160]  // sel setHidden:
	adr	x2, #988
	nop
	adrp	x3, #4542464
	add	x3, x3, #3040
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1781760
	add	x0, x0, #1820
	bl	imp_objc_getClass
	adrp	x8, #2293760
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #1128
	nop
	adrp	x3, #4542464
	add	x3, x3, #3048
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 1f3b78   
sub_1f3b78:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4542464
	ldr	x8, [x8, #2992]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x21
	bl	sub_1f4150
L1f3bbc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1f3bbc

// @function 1f3bdc   
sub_1f3bdc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4542464
	ldr	x8, [x8, #3000]
	blr	x8
	mov	x0, x19
	bl	sub_1f4150
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f3c1c   
sub_1f3c1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4542464
	ldr	x8, [x8, #3008]
	blr	x8
	mov	x0, x19
	bl	sub_1f4150
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f3c5c   
sub_1f3c5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4542464
	ldr	x8, [x8, #3016]
	blr	x8
	mov	x0, x19
	bl	sub_1f4150
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f3c9c   
sub_1f3c9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4542464
	ldr	x0, [x8, #2976]
	adrp	x8, #2289664
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1f3d18
	adrp	x8, #2334720
	ldr	x1, [x8, #3928]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1f3d1c
	adrp	x8, #2334720
	ldr	x1, [x8, #3936]
	mov	x0, x21
	mov	x2, x19
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x2, x22
	b	L1f3d20
L1f3d18:
	mov	x22, #0
L1f3d1c:
	mov	x2, x19
L1f3d20:
	adrp	x8, #4542464
	ldr	x8, [x8, #3024]
	mov	x0, x21
	mov	x1, x20
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f3d50   
sub_1f3d50:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4542464
	ldr	x0, [x8, #2976]
	adrp	x8, #2289664
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1f3e68
	adrp	x8, #2334720
	ldr	x1, [x8, #3928]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1f3e6c
	adrp	x8, #2334720
	ldr	x23, [x8, #3936]
	adrp	x8, #2293760
	ldr	x24, [x8, #384]  // sel string
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L1f3e6c
	adrp	x8, #2289664
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1f3ea8
	adrp	x8, #2314240
	ldr	x1, [x8, #584]  // sel attributesAtIndex:effectiveRange:
	mov	x0, x19
	mov	x2, #0
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1f3eb8
L1f3e68:
	mov	x22, #0
L1f3e6c:
	adrp	x8, #4542464
	ldr	x8, [x8, #3032]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
L1f3e84:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L1f3ea8:
	adrp	x8, #1937408
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	bl	imp_objc_retain
L1f3eb8:
	mov	x23, x0
	adrp	x8, #4542464
	ldr	x25, [x8, #3032]
	adrp	x8, #2314240
	ldr	x0, [x8, #3120]
	bl	imp_objc_alloc
	adrp	x8, #2297856
	ldr	x1, [x8, #2240]  // sel initWithString:attributes:
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x24
	blr	x25
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L1f3e84

// @function 1f3f0c   
sub_1f3f0c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4542464
	ldr	x3, [x8, #3040]
	cbz	w2, L1f3fa4
	adrp	x8, #4542464
	ldr	x0, [x8, #2976]
	adrp	x8, #2289664
	ldr	x1, [x8, #3520]  // sel count
	str	x3, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x3, [sp, #8]
	cbz	x0, L1f3fa4
	adrp	x8, #2334720
	ldr	x1, [x8, #3928]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	cset	w2, eq
	mov	x0, x20
	mov	x1, x19
	ldr	x3, [sp, #8]
	blr	x3
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
L1f3fa4:
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x3

// @function 1f3fc4   
sub_1f3fc4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x0
	adrp	x8, #1937408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #4542464
	ldr	x8, [x8, #3048]
	blr	x8
	adrp	x20, #4538368
	ldr	x0, [x20, #2976]
	adrp	x8, #2285568
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1f40ec
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	ldr	x0, [x20, #2976]
	adrp	x8, #2289664
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2285568
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f40e4
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
	adrp	x25, #2289664
L1f4070:
	mov	x26, #0
	ldr	x22, [x25, #1552]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1f4080:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1f4098
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1f4098:
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x26, lsl #3]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L1f40bc
	mov	x0, x23
	bl	sub_1f33ac
L1f40bc:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L1f4080
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f4070
L1f40e4:
	mov	x0, x20
	bl	imp_objc_release
L1f40ec:
	ldur	x8, [x29, #-88]
	adrp	x9, #1933312
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f4124
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1f4124:
	bl	imp___stack_chk_fail
	b	L1f4134
	b	L1f4134
	b	L1f4134
L1f4134:
	cmp	w1, #1
	b.ne	L1f4148
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1f40ec
L1f4148:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1f4150   
sub_1f4150:
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #1933312
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #2113536  // str "authorButton"
	add	x1, x1, #480
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #2113536  // str "timeStampLabel"
	add	x1, x1, #512
	mov	x0, x19
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2310144
	ldr	x0, [x8, #2656]
	adrp	x8, #2285568
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2285568
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x21, xzr, ne
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x0, L1f4234
	adrp	x8, #2289664
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L1f4234
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, #0
L1f4234:
	adrp	x8, #2330624
	ldr	x1, [x8, #3944]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	adrp	x23, #2310144
	ldr	x0, [x23, #2568]
	adrp	x8, #2285568
	ldr	x28, [x8, #2720]  // sel shared
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2027520  // str "feature.videoMeta"
	add	x2, x2, #1696
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w27, L1f42d8
	adrp	x1, #2109440  // str "viewModel"
	add	x1, x1, #3584
	mov	x0, x19
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x1, #2043904  // str "model"
	add	x1, x1, #2880
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	b	L1f42dc
L1f42d8:
	mov	x24, #0
L1f42dc:
	adrp	x27, #4538368
	ldr	x2, [x27, #3056]
	cbnz	x2, L1f4300
	adrp	x0, #2117632  // str "AWEAwemeModel"
	add	x0, x0, #1600
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x27, #3056]
	cbz	x0, L1f4310
L1f4300:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f4388
L1f4310:
	cbz	x24, L1f4390
	str	x20, [sp, #88]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x1, #2043904  // str "createTime"
	add	x1, x1, #3360
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2289664
	ldr	x24, [x8, #648]  // sel doubleValue
	adrp	x8, #2285568
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	str	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	str	x27, [sp, #80]
	cbz	w0, L1f437c
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	nop
	ldr	d1, #443912
	fcmp	d0, d1
	b.pl	L1f446c
L1f437c:
	mov	x28, #0
	adrp	x23, #2310144
	b	L1f4b20
L1f4388:
	mov	x0, x24
	bl	imp_objc_release
L1f4390:
	mov	x27, #0
	mov	x28, #0
	adrp	x23, #2310144
L1f439c:
	ldr	x0, [x23, #2744]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1f43c4
	mov	x0, x20
	bl	sub_1f5660
L1f43c4:
	ldr	x23, [sp, #96]
	cbz	x22, L1f43d4
	mov	x0, x22
	bl	sub_1f35f8
L1f43d4:
	cbz	x23, L1f43f8
	mov	x0, x23
	bl	sub_1f35f8
	adrp	x8, #2330624
	ldr	x1, [x8, #3944]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1f43f8:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1933312
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f5220
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	add	sp, sp, #352
	ret
L1f446c:
	adrp	x8, #2310144
	ldr	x27, [x8, #2872]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2293760
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	ldr	x0, [x23, #2568]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2064384  // str "videoMeta.format"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cmp	x28, #1
	str	x20, [sp, #48]
	b.ne	L1f4674
	adrp	x23, #4538368
	ldr	x8, [x23, #3072]
	cbnz	x8, L1f456c
	adrp	x8, #2310144
	ldr	x0, [x8, #2864]
	adrp	x8, #2285568
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x23, #3072]
	str	x0, [x23, #3072]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #3072]
	adrp	x8, #2289664
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2158592  // str "dd.MM.yy"
	add	x2, x2, #3584
	bl	imp_objc_msgSend
	adrp	x8, #2310144
	ldr	x0, [x8, #3392]
	adrp	x8, #2293760
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #2158592  // str "en_US_POSIX"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x23, #3072]
	adrp	x8, #2293760
	ldr	x1, [x8, #128]  // sel setLocale:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1f456c:
	adrp	x23, #4538368
	ldr	x8, [x23, #3080]
	ldr	x27, [sp, #80]
	cbnz	x8, L1f45fc
	adrp	x8, #2310144
	ldr	x0, [x8, #2864]
	adrp	x8, #2285568
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x23, #3080]
	str	x0, [x23, #3080]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #3080]
	adrp	x8, #2289664
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2158592  // str "HH:mm"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
	adrp	x8, #2310144
	ldr	x0, [x8, #3392]
	adrp	x8, #2293760
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #2158592  // str "en_US_POSIX"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x23, #3080]
	adrp	x8, #2293760
	ldr	x1, [x8, #128]  // sel setLocale:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1f45fc:
	adrp	x8, #2310144
	ldr	x0, [x8, #3400]
	adrp	x8, #2293760
	ldr	x1, [x8, #152]  // sel currentCalendar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2306048
	ldr	x1, [x8, #1320]  // sel isDateInToday:
	ldr	x20, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4538368
	add	x8, x8, #3080
	adrp	x9, #4538368
	add	x9, x9, #3072
	cmp	w0, #0
	csel	x8, x8, x9, ne
	ldr	x0, [x8]
	adrp	x8, #2289664
	ldr	x1, [x8, #344]  // sel stringFromDate:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	mov	x0, x24
	bl	imp_objc_release
	b	L1f47ec
L1f4674:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2310144
	ldr	x0, [x8, #2872]
	adrp	x8, #2289664
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fsub	d8, d0, d8
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, xzr
	fmaxnm	d0, d8, d0
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	b.pl	L1f46f4
	mov	x0, #0
	mov	w1, #-1
	bl	sub_1f58a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	ldr	x27, [sp, #80]
	b	L1f47ec
L1f46f4:
	nop
	ldr	d1, #442840
	fcmp	d0, d1
	ldr	x27, [sp, #80]
	b.pl	L1f4728
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fdiv	d0, d0, d1
	fcvtzs	x0, d0
	mov	w1, #0
	bl	sub_1f58a0
	mov	x29, x29
	b	L1f47e4
L1f4728:
	nop
	ldr	d2, #442348
	fcmp	d0, d2
	b.pl	L1f4750
	fdiv	d0, d0, d1
	fcvtzs	x0, d0
	mov	w1, #1
	bl	sub_1f58a0
	mov	x29, x29
	b	L1f47e4
L1f4750:
	adrp	x8, #1155072
	ldr	d1, [x8, #1112]
	fcmp	d0, d1
	b.pl	L1f4778
	fdiv	d0, d0, d2
	fcvtzs	x0, d0
	mov	w1, #2
	bl	sub_1f58a0
	mov	x29, x29
	b	L1f47e4
L1f4778:
	nop
	ldr	d2, #442724
	fcmp	d0, d2
	b.pl	L1f47a0
	fdiv	d0, d0, d1
	fcvtzs	x0, d0
	mov	w1, #3
	bl	sub_1f58a0
	mov	x29, x29
	b	L1f47e4
L1f47a0:
	adrp	x8, #1155072
	ldr	d1, [x8, #1120]
	fcmp	d0, d1
	b.pl	L1f47d0
	fdiv	d0, d0, d2
	fcvtzs	x8, d0
	cmp	x8, #1
	csinc	x0, x8, xzr, gt
	mov	w1, #4
	bl	sub_1f58a0
	mov	x29, x29
	b	L1f47e4
L1f47d0:
	fdiv	d0, d0, d1
	fcvtzs	x0, d0
	mov	w1, #5
	bl	sub_1f58a0
	mov	x29, x29
L1f47e4:
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
L1f47ec:
	mov	x0, x27
	bl	sub_158190
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2310144
	ldr	x0, [x8, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1f48f4
	adrp	x8, #2285568
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1f48f4
	adrp	x8, #2289664
	ldr	x1, [x8, #3664]  // sel uppercaseString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2293760
	ldr	x28, [x8, #600]  // sel characterAtIndex:
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	mov	x1, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x28, #0
	sub	w8, w27, #65
	cmp	w8, #25
	b.hi	L1f48e4
	sub	w8, w0, #65
	and	w8, w8, #0xffff
	cmp	w8, #25
	b.hi	L1f48e4
	mov	w8, #61861
	movk	w8, #1, lsl #16
	add	w9, w27, w8
	add	w8, w0, w8
	stp	w9, w8, [x29, #-120]
	adrp	x8, #2310144
	ldr	x0, [x8, #2632]
	bl	imp_objc_alloc
	adrp	x8, #2306048
	ldr	x1, [x8, #2136]  // sel initWithBytes:length:encoding:
	sub	x2, x29, #120
	mov	w3, #8
	mov	w4, #256
	movk	w4, #39936, lsl #16
	bl	imp_objc_msgSend
	mov	x28, x0
L1f48e4:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x27, [sp, #80]
	b	L1f48f8
L1f48f4:
	mov	x28, #0
L1f48f8:
	str	x28, [sp, #64]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x1, #2097152  // str "author"
	add	x1, x1, #448
	mov	x0, x27
	str	x20, [sp, #32]
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #2031616  // str "uid"
	add	x1, x1, #2048
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1f494c
	mov	x0, x24
	bl	imp_objc_retain
	b	L1f4964
L1f494c:
	adrp	x1, #2035712  // str "userID"
	add	x1, x1, #1760
	mov	x0, x23
	bl	sub_1f5278
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1f4964:
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2310144
	ldr	x0, [x8, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x27, [sp, #24]
	cbz	w0, L1f49a4
	mov	x0, x27
	bl	imp_objc_retain
	b	L1f49d4
L1f49a4:
	adrp	x8, #2289664
	ldr	x24, [x8, #936]  // sel stringValue
	mov	x0, x27
	ldr	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L1f4a1c
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1f49d4:
	mov	x27, x0
	cbz	x0, L1f4a20
	mov	x0, x27
	bl	sub_218e3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2158592  // str "jc"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	b	L1f4a24
L1f4a1c:
	mov	x27, #0
L1f4a20:
	mov	x24, #0
L1f4a24:
	adrp	x8, #2310144
	ldr	x0, [x8, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1f4a80
	mov	x0, x24
	mov	x1, x20
	bl	sub_1578cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L1f4a84
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	str	x28, [sp, #64]
	b	L1f4a84
L1f4a80:
	mov	x28, #0
L1f4a84:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1f4aac:
	ldr	x27, [sp, #80]
	adrp	x23, #2310144
	ldp	x24, x20, [sp, #40]
	ldr	x28, [sp, #64]
	cbz	x28, L1f4aec
	adrp	x8, #2310144
	ldr	x0, [x8, #2632]
	adrp	x8, #2289664
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x24, x28, [sp]
	adrp	x2, #2031616  // str "%@ %@"
	add	x2, x2, #992
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1f4af8
L1f4aec:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
L1f4af8:
	mov	x8, x28
	mov	x28, x0
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1f4b20:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbz	x28, L1f4bc0
	ldr	x0, [x23, #2744]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x20, [sp, #88]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f439c
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x23, #2293760
	str	x0, [sp, #72]
	cbz	x0, L1f4bc8
	mov	x27, x0
	ldr	x0, [sp, #96]
	adrp	x23, #2330624
	cbz	x0, L1f4b94
	bl	sub_1f35f8
	ldr	x1, [x23, #3944]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1f4b94:
	adrp	x23, #2330624
	ldr	x1, [x23, #3920]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L1f4c38
	mov	x25, x27
	b	L1f4f7c
L1f4bc0:
	ldr	x20, [sp, #88]
	b	L1f439c
L1f4bc8:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	stp	x24, x0, [sp, #56]
	adrp	x8, #2330624
	ldr	x1, [x8, #3944]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #1408]  // sel superview
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	cbz	x27, L1f4c7c
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x27, [sp, #80]
	ldp	x24, x26, [sp, #56]
	b	L1f4ff4
L1f4c38:
	ldr	x23, [x23, #3920]
	adrp	x8, #2031616  // str "text"
	add	x8, x8, #1984
	stur	x8, [x29, #-152]
	adrp	x8, #2285568
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x23, [sp, #64]
	mov	x23, x27
	cbz	x0, L1f4ea0
	str	wzr, [sp, #56]
	mov	x24, x25
	b	L1f4ec8
L1f4c7c:
	adrp	x8, #2310144
	ldr	x0, [x8, #2656]
	adrp	x8, #2285568
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2310144
	ldr	x0, [x8, #3112]
	adrp	x8, #1933312
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #2289664
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x23
	str	x23, [sp, #40]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2310144
	ldr	x0, [x8, #2696]
	adrp	x8, #2289664
	ldr	x24, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #440944
	fmov	d8, #1.00000000
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2310144
	ldr	x0, [x8, #2696]
	adrp	x23, #2293760
	nop
	ldr	d1, #440596
	fmov	d0, xzr
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	ldr	x27, [sp, #40]
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2289664
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d0, xzr
	mov	x0, x27
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x1, [x23, #1528]
	mov	x0, x27
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x8, #2289664
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2310144
	ldr	x0, [x8, #3040]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x24, [sp, #48]
	cbz	w0, L1f4f84
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2293760
	ldr	x25, [x8, #2024]  // sel arrangedSubviews
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2289664
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x26, x8
	b.ne	L1f4f94
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #1320]  // sel insertArrangedSubview:atIndex:
	mov	x0, x24
	ldr	x26, [sp, #40]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	b	L1f4fb0
L1f4ea0:
	adrp	x8, #2310144
	ldr	x0, [x8, #3320]
	adrp	x8, #2289664
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w8, #1
	str	w8, [sp, #56]
L1f4ec8:
	adrp	x8, #2101248  // str "hidden"
	add	x8, x8, #1152
	stp	x8, x24, [x29, #-144]
	adrp	x8, #2310144
	ldr	x27, [x8, #2576]
	adrp	x8, #2289664
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-128]
	adrp	x8, #2310144
	ldr	x0, [x8, #2584]
	adrp	x8, #2285568
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #136
	sub	x3, x29, #152
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	ldr	x1, [sp, #64]
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	w8, [sp, #56]
	cbz	w8, L1f4f70
	mov	x0, x24
	bl	imp_objc_release
L1f4f70:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x25, [sp, #72]
L1f4f7c:
	adrp	x23, #2293760
	b	L1f5014
L1f4f84:
	mov	x25, #0
	ldr	x27, [sp, #80]
	ldr	x24, [sp, #56]
	b	L1f4fe4
L1f4f94:
	add	x3, x26, #1
	adrp	x8, #2297856
	ldr	x1, [x8, #1320]  // sel insertArrangedSubview:atIndex:
	mov	x0, x24
	ldr	x26, [sp, #40]
	mov	x2, x26
	bl	imp_objc_msgSend
L1f4fb0:
	ldr	x27, [sp, #80]
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x1, [x8, #3944]
	ldr	x24, [sp, #56]
	mov	x0, x24
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	bl	imp_objc_retain
	mov	x25, x0
L1f4fe4:
	ldr	x26, [sp, #64]
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
L1f4ff4:
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	cbz	x25, L1f5218
L1f5014:
	adrp	x8, #2306048
	ldr	x24, [x8, #576]  // sel setContentCompressionResistancePriority:forAxis:
	adrp	x8, #1150976
	ldr	s8, [x8, #1128]
	mov	x0, x25
	mov	x1, x24
	mov	v0.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2289664
	ldr	x1, [x8, #1808]  // sel setContentHuggingPriority:forAxis:
	mov	x0, x25
	mov	v0.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	w8, #1131413504
	fmov	s0, w8
	mov	x0, x20
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x1, [x23, #1528]
	mov	x0, x25
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	sub_1f5660
	sub	x0, x29, #120
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x23, #1929216
	ldr	x23, [x23, #768]
	str	x23, [sp, #144]
	nop
	ldr	d8, #439716
	str	d8, [sp, #152]
	adr	x8, #1940
	nop
	adrp	x27, #1929216
	add	x27, x27, #2176
	stp	x8, x27, [sp, #160]
	add	x8, sp, #144
	add	x0, x8, #32
	sub	x1, x29, #120
	str	x0, [sp, #64]
	bl	imp_objc_copyWeak
	adrp	x24, #1929216
	ldr	x24, [x24, #808]
	add	x1, sp, #144
	mov	x0, x24
	bl	imp_dispatch_async
	mov	x0, #0
	mov	w1, #49664
	movk	w1, #3051, lsl #16
	bl	imp_dispatch_time
	mov	x26, x0
	str	x23, [sp, #104]
	str	d8, [sp, #112]
	adr	x8, #1904
	nop
	stp	x8, x27, [sp, #120]
	add	x8, sp, #104
	add	x27, x8, #32
	sub	x1, x29, #120
	mov	x0, x27
	bl	imp_objc_copyWeak
	add	x2, sp, #104
	mov	x0, x26
	mov	x1, x24
	bl	imp_dispatch_after
	adrp	x8, #2326528
	ldr	x1, [x8, #3928]
	mov	x0, x25
	mov	x2, x28
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	adrp	x23, #4534272
	ldr	x0, [x23, #2976]
	cbnz	x0, L1f5180
	adrp	x8, #2306048
	ldr	x0, [x8, #3640]
	adrp	x8, #2289664
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #2976]
	str	x0, [x23, #2976]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #2976]
L1f5180:
	adrp	x8, #2281472
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	sub_1f33ac
	adrp	x8, #4534272
	ldr	w9, [x8, #3064]
	add	w10, w9, #1
	str	w10, [x8, #3064]
	cmp	w9, #3
	b.gt	L1f51ec
	adrp	x8, #2306048
	ldr	x0, [x8, #2560]
	adrp	x8, #2154496  // str "our label"
	add	x8, x8, #3552
	adrp	x9, #2154496  // str "TikTok's label"
	add	x9, x9, #3520
	ldr	x10, [sp, #72]
	cmp	x25, x10
	csel	x8, x9, x8, eq
	adrp	x9, #2281472
	ldr	x1, [x9, #2712]  // sel log:
	stp	x28, x8, [sp]
	adrp	x2, #2154496  // str "video meta: \u00ab%@\u00bb (%@)"
	add	x2, x2, #3488
	bl	imp_objc_msgSend
L1f51ec:
	mov	x0, x27
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #64]
	bl	imp_objc_destroyWeak
	sub	x0, x29, #120
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_release
	ldr	x23, [sp, #96]
	ldr	x27, [sp, #80]
	b	L1f43f8
L1f5218:
	ldr	x23, [sp, #96]
	b	L1f43f8
L1f5220:
	bl	imp___stack_chk_fail
	b	L1f5234
	b	L1f5234
	b	L1f5234
	b	L1f5234
L1f5234:
	mov	x24, x0
	cmp	w1, #1
	b.ne	L1f526c
	mov	x0, x24
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1f4aac
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #64]
	bl	imp_objc_destroyWeak
	sub	x0, x29, #120
	bl	imp_objc_destroyWeak
L1f526c:
	mov	x0, x24
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1f5278   
sub_1f5278:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #1929216
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L1f5334
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2281472
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1f5500
	adrp	x8, #2306048
	ldr	x0, [x8, #2584]
	adrp	x8, #2281472
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2281472
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1f533c
	adrp	x8, #2281472
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1f559c
L1f5334:
	mov	x23, #0
	b	L1f55b4
L1f533c:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L1f536c
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L1f5378
L1f536c:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L1f5378:
	mov	x25, x0
	cbz	x0, L1f53e0
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1f5500
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	add	x1, sp, #96
	mov	x0, x25
	mov	w2, #32
	bl	imp_method_getReturnType
	add	x8, sp, #96
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L1f53bc:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L1f550c
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L1f5508
	add	x8, x8, #1
	b	L1f53bc
L1f53e0:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L1f5500
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2281472
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2027520  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #2306048
	ldr	x0, [x8, #2592]
	adrp	x8, #2281472
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2281472
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f54f8
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #2285568
L1f5480:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1f5490:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1f54a8
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L1f54a8:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L1f5524
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L1f5490
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2285568
	cbnz	x0, L1f5480
L1f54f8:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L1f5500:
	mov	x23, #0
	b	L1f55a4
L1f5508:
	cbz	x12, L1f5514
L1f550c:
	cmp	w11, #35
	b.ne	L1f5558
L1f5514:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L1f5598
L1f5524:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L1f5600
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L1f5600
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1f5604
L1f5558:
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
	b.eq	L1f5500
	adrp	x8, #2285568
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L1f5598:
	mov	x29, x29
L1f559c:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L1f55a4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1f55b4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1929216
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f5610
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L1f5600:
	mov	x23, #0
L1f5604:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L1f55a4
L1f5610:
	bl	imp___stack_chk_fail
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
	b	L1f563c
L1f563c:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L1f5658
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1f5500
L1f5658:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1f5660   
sub_1f5660:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x27, #2306048
	ldr	x0, [x27, #2848]
	adrp	x8, #2281472
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2281472
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1f580c
	adrp	x8, #2285568
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1f5810
	adrp	x28, #2326528
	ldr	x1, [x28, #3952]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1f5788
	adrp	x8, #2281472
	ldr	x24, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cmp	x26, x23
	b.ne	L1f5774
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1f5774:
	ldr	x1, [x28, #3952]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1f5788:
	adrp	x8, #2297856
	ldr	x1, [x8, #2504]  // sel lineBreakMode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.eq	L1f57b4
	adrp	x8, #2289664
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	x0, x20
	mov	w2, #4
	bl	imp_objc_msgSend
L1f57b4:
	ldr	x0, [x27, #2848]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1f5800
	adrp	x8, #2297856
	ldr	x1, [x8, #2488]  // sel numberOfLines
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.eq	L1f5800
	adrp	x8, #2281472
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
L1f5800:
	mov	x0, x23
	bl	imp_objc_release
	b	L1f5810
L1f580c:
	mov	x20, #0
L1f5810:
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

// @function 1f5838   
sub_1f5838:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1f585c
	mov	x0, x19
	bl	sub_1f5660
L1f585c:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1f586c   
sub_1f586c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1f5890
	mov	x0, x19
	bl	sub_1f5660
L1f5890:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1f58a0   
sub_1f58a0:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x1
	mov	x20, x0
	adrp	x8, #4534272
	ldr	x8, [x8, #3096]
	cmn	x8, #1
	b.ne	L1f5b74
L1f58d4:
	adrp	x24, #4534272
	ldr	x23, [x24, #3088]
	bl	sub_38454
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2285568
	ldr	x19, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x23
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1f5920
	mov	x0, x23
	bl	imp_objc_retain
	b	L1f593c
L1f5920:
	ldr	x0, [x24, #3088]
	adrp	x2, #2039808  // str "en"
	add	x2, x2, #3168
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1f593c:
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w21, #31, L1f59bc
	mov	w2, w21
	adrp	x8, #2281472
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2281472
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1f59e0
	adrp	x8, #2306048
	ldr	x24, [x8, #2632]
	cmp	x20, #1
	b.ne	L1f5ae0
	mov	x0, x21
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w25, #0
	mov	w23, #1
	b	L1f5afc
L1f59bc:
	adrp	x8, #2281472
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1f5b4c
L1f59e0:
	mov	x0, x21
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x8, #7378697629483820646
	movk	x8, #26215
	smulh	x8, x20, x8
	asr	x9, x8, #2
	add	x8, x9, x8, lsr #63
	mov	w9, #10
	msub	x8, x8, x9, x20
	mov	x9, #55051
	movk	x9, #28835, lsl #16
	movk	x9, #2621, lsl #32
	movk	x9, #41943, lsl #48
	smulh	x9, x20, x9
	add	x9, x9, x20
	asr	x10, x9, #6
	add	x9, x10, x9, lsr #63
	mov	w10, #100
	msub	x10, x9, x10, x20
	cmp	x8, #1
	b.ne	L1f5a8c
	mov	x9, x22
	cmp	x10, #11
	b.ne	L1f5aa0
L1f5a8c:
	sub	x8, x8, #2
	sub	x9, x10, #12
	cmp	x9, #2
	ccmp	x8, #3, #2, hi
	csel	x9, x24, x23, lo
L1f5aa0:
	adrp	x8, #2306048
	ldr	x0, [x8, #2632]
	adrp	x8, #2285568
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x20, x9, [sp]
	adrp	x2, #2039808  // str "%ld %@"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L1f5b3c
L1f5ae0:
	mov	w25, #1
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w23, #0
L1f5afc:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2285568
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x20, x0, [sp]
	adrp	x2, #2039808  // str "%ld %@"
	add	x2, x2, #2464
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w25, L1f5b38
	mov	x0, x22
	bl	imp_objc_release
L1f5b38:
	tbz	w23, #0, L1f5b44
L1f5b3c:
	mov	x0, x22
	bl	imp_objc_release
L1f5b44:
	mov	x0, x21
	bl	imp_objc_release
L1f5b4c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue
L1f5b74:
	adrp	x0, #4534272
	add	x0, x0, #3096
	adrp	x1, #2015232
	add	x1, x1, #3536
	bl	imp_dispatch_once
	b	L1f58d4

// @function 1f5b8c   
sub_1f5b8c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #992
	adrp	x8, #1929216
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2039808  // str "ru"
	add	x8, x8, #2976
	adrp	x9, #2154496  // str "\u043c\u0438\u043d\u0443\u0442\u0430"
	add	x9, x9, #3712
	stur	x8, [x29, #-160]
	adrp	x8, #2154496  // str "\u043c\u0438\u043d\u0443\u0442\u044b"
	add	x8, x8, #3744
	adrp	x10, #2154496  // str "\u043c\u0438\u043d\u0443\u0442"
	add	x10, x10, #3776
	stp	x9, x8, [x29, #-240]
	stur	x10, [x29, #-224]
	adrp	x19, #2306048
	ldr	x0, [x19, #2592]
	adrp	x8, #2281472
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	stur	x0, [x29, #-216]
	adrp	x8, #2154496  // str "\u0447\u0430\u0441"
	add	x8, x8, #3808
	adrp	x9, #2154496  // str "\u0447\u0430\u0441\u0430"
	add	x9, x9, #3840
	str	x8, [sp, #808]
	str	x9, [sp, #816]
	adrp	x8, #2154496  // str "\u0447\u0430\u0441\u043e\u0432"
	add	x8, x8, #3872
	str	x8, [sp, #824]
	ldr	x0, [x19, #2592]
	add	x2, sp, #808
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	stur	x0, [x29, #-208]
	adrp	x22, #2154496  // str "\u0434\u0435\u043d\u044c"
	add	x22, x22, #3904
	adrp	x8, #2154496  // str "\u0434\u043d\u044f"
	add	x8, x8, #3936
	str	x22, [sp, #784]
	str	x8, [sp, #792]
	adrp	x8, #2154496  // str "\u0434\u043d\u0435\u0439"
	add	x8, x8, #3968
	str	x8, [sp, #800]
	ldr	x0, [x19, #2592]
	add	x2, sp, #784
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	stur	x0, [x29, #-200]
	adrp	x8, #2154496  // str "\u043d\u0435\u0434\u0435\u043b\u044f"
	add	x8, x8, #4000
	adrp	x9, #2154496  // str "\u043d\u0435\u0434\u0435\u043b\u0438"
	add	x9, x9, #4032
	str	x8, [sp, #760]
	str	x9, [sp, #768]
	adrp	x8, #2154496  // str "\u043d\u0435\u0434\u0435\u043b\u044c"
	add	x8, x8, #4064
	str	x8, [sp, #776]
	ldr	x0, [x19, #2592]
	add	x2, sp, #760
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	stur	x0, [x29, #-192]
	adrp	x20, #2158592  // str "\u043c\u0435\u0441\u044f\u0446"
	add	x20, x20, #0
	adrp	x8, #2158592  // str "\u043c\u0435\u0441\u044f\u0446\u0430"
	add	x8, x8, #32
	str	x20, [sp, #736]
	str	x8, [sp, #744]
	adrp	x8, #2158592  // str "\u043c\u0435\u0441\u044f\u0446\u0435\u0432"
	add	x8, x8, #64
	str	x8, [sp, #752]
	ldr	x0, [x19, #2592]
	add	x2, sp, #736
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	stur	x0, [x29, #-184]
	adrp	x21, #2158592  // str "\u0433\u043e\u0434"
	add	x21, x21, #96
	adrp	x8, #2158592  // str "\u0433\u043e\u0434\u0430"
	add	x8, x8, #128
	str	x21, [sp, #712]
	str	x8, [sp, #720]
	adrp	x8, #2158592  // str "\u043b\u0435\u0442"
	add	x8, x8, #160
	str	x8, [sp, #728]
	ldr	x0, [x19, #2592]
	add	x2, sp, #712
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	adrp	x8, #2158592  // str "\u0442\u043e\u043b\u044c\u043a\u043e \u0447\u0442\u043e"
	add	x8, x8, #192
	stp	x0, x8, [x29, #-176]
	ldr	x0, [x19, #2592]
	sub	x2, x29, #216
	mov	x1, x24
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #2039808  // str "uk"
	add	x8, x8, #3040
	stur	x0, [x29, #-128]
	stur	x8, [x29, #-152]
	adrp	x8, #2158592  // str "\u0445\u0432\u0438\u043b\u0438\u043d\u0430"
	add	x8, x8, #224
	adrp	x9, #2158592  // str "\u0445\u0432\u0438\u043b\u0438\u043d\u0438"
	add	x9, x9, #256
	str	x8, [sp, #632]
	str	x9, [sp, #640]
	adrp	x8, #2158592  // str "\u0445\u0432\u0438\u043b\u0438\u043d"
	add	x8, x8, #288
	str	x8, [sp, #648]
	ldr	x0, [x19, #2592]
	add	x2, sp, #632
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #656]
	adrp	x8, #2158592  // str "\u0433\u043e\u0434\u0438\u043d\u0430"
	add	x8, x8, #320
	adrp	x9, #2158592  // str "\u0433\u043e\u0434\u0438\u043d\u0438"
	add	x9, x9, #352
	str	x8, [sp, #608]
	str	x9, [sp, #616]
	adrp	x8, #2158592  // str "\u0433\u043e\u0434\u0438\u043d"
	add	x8, x8, #384
	str	x8, [sp, #624]
	ldr	x0, [x19, #2592]
	add	x2, sp, #608
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #664]
	adrp	x23, #2158592  // str "\u0434\u043d\u0456"
	add	x23, x23, #416
	str	x22, [sp, #584]
	str	x23, [sp, #592]
	adrp	x8, #2158592  // str "\u0434\u043d\u0456\u0432"
	add	x8, x8, #448
	str	x8, [sp, #600]
	ldr	x0, [x19, #2592]
	add	x2, sp, #584
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #672]
	adrp	x8, #2158592  // str "\u0442\u0438\u0436\u0434\u0435\u043d\u044c"
	add	x8, x8, #480
	adrp	x9, #2158592  // str "\u0442\u0438\u0436\u043d\u0456"
	add	x9, x9, #512
	str	x8, [sp, #560]
	str	x9, [sp, #568]
	adrp	x8, #2158592  // str "\u0442\u0438\u0436\u043d\u0456\u0432"
	add	x8, x8, #544
	str	x8, [sp, #576]
	ldr	x0, [x19, #2592]
	add	x2, sp, #560
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #680]
	adrp	x8, #2158592  // str "\u043c\u0456\u0441\u044f\u0446\u044c"
	add	x8, x8, #576
	adrp	x9, #2158592  // str "\u043c\u0456\u0441\u044f\u0446\u0456"
	add	x9, x9, #608
	str	x8, [sp, #536]
	str	x9, [sp, #544]
	adrp	x8, #2158592  // str "\u043c\u0456\u0441\u044f\u0446\u0456\u0432"
	add	x8, x8, #640
	str	x8, [sp, #552]
	ldr	x0, [x19, #2592]
	add	x2, sp, #536
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #688]
	adrp	x8, #2158592  // str "\u0440\u0456\u043a"
	add	x8, x8, #672
	adrp	x9, #2158592  // str "\u0440\u043e\u043a\u0438"
	add	x9, x9, #704
	str	x8, [sp, #512]
	str	x9, [sp, #520]
	adrp	x8, #2158592  // str "\u0440\u043e\u043a\u0456\u0432"
	add	x8, x8, #736
	str	x8, [sp, #528]
	ldr	x0, [x19, #2592]
	add	x2, sp, #512
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	adrp	x8, #2158592  // str "\u0449\u043e\u0439\u043d\u043e"
	add	x8, x8, #768
	str	x0, [sp, #696]
	str	x8, [sp, #704]
	ldr	x0, [x19, #2592]
	add	x2, sp, #656
	mov	x1, x24
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x8, #2039808  // str "be"
	add	x8, x8, #3104
	stur	x0, [x29, #-120]
	stur	x8, [x29, #-144]
	adrp	x8, #2158592  // str "\u0445\u0432\u0456\u043b\u0456\u043d\u0430"
	add	x8, x8, #800
	adrp	x9, #2158592  // str "\u0445\u0432\u0456\u043b\u0456\u043d\u044b"
	add	x9, x9, #832
	stp	x8, x9, [sp, #432]
	adrp	x8, #2158592  // str "\u0445\u0432\u0456\u043b\u0456\u043d"
	add	x8, x8, #864
	str	x8, [sp, #448]
	ldr	x0, [x19, #2592]
	add	x2, sp, #432
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #456]
	adrp	x8, #2158592  // str "\u0433\u0430\u0434\u0437\u0456\u043d\u0430"
	add	x8, x8, #896
	adrp	x9, #2158592  // str "\u0433\u0430\u0434\u0437\u0456\u043d\u044b"
	add	x9, x9, #928
	stp	x8, x9, [sp, #408]
	adrp	x8, #2158592  // str "\u0433\u0430\u0434\u0437\u0456\u043d"
	add	x8, x8, #960
	str	x8, [sp, #424]
	ldr	x0, [x19, #2592]
	add	x2, sp, #408
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	str	x0, [sp, #464]
	adrp	x8, #2154496  // str "\u0434\u0437\u0435\u043d\u044c"
	add	x8, x8, #992
	stp	x8, x23, [sp, #384]
	adrp	x8, #2154496  // str "\u0434\u0437\u0451\u043d"
	add	x8, x8, #1024
	str	x8, [sp, #400]
	ldr	x0, [x19, #2592]
	add	x2, sp, #384
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #472]
	adrp	x8, #2154496  // str "\u0442\u044b\u0434\u0437\u0435\u043d\u044c"
	add	x8, x8, #1056
	adrp	x9, #2154496  // str "\u0442\u044b\u0434\u043d\u0456"
	add	x9, x9, #1088
	stp	x8, x9, [sp, #360]
	adrp	x8, #2154496  // str "\u0442\u044b\u0434\u043d\u044f\u045e"
	add	x8, x8, #1120
	str	x8, [sp, #376]
	ldr	x0, [x19, #2592]
	add	x2, sp, #360
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #480]
	adrp	x8, #2154496  // str "\u043c\u0435\u0441\u044f\u0446\u044b"
	add	x8, x8, #1152
	stp	x20, x8, [sp, #336]
	adrp	x8, #2154496  // str "\u043c\u0435\u0441\u044f\u0446\u0430\u045e"
	add	x8, x8, #1184
	str	x8, [sp, #352]
	ldr	x0, [x19, #2592]
	add	x2, sp, #336
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	str	x0, [sp, #488]
	adrp	x8, #2154496  // str "\u0433\u0430\u0434\u044b"
	add	x8, x8, #1216
	stp	x21, x8, [sp, #312]
	adrp	x8, #2154496  // str "\u0433\u0430\u0434\u043e\u045e"
	add	x8, x8, #1248
	str	x8, [sp, #328]
	ldr	x0, [x19, #2592]
	add	x2, sp, #312
	mov	x1, x24
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2154496  // str "\u0442\u043e\u043b\u044c\u043a\u0456 \u0448\u0442\u043e"
	add	x8, x8, #1280
	stp	x0, x8, [sp, #496]
	ldr	x0, [x19, #2592]
	add	x2, sp, #456
	mov	x1, x24
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-112]
	adrp	x8, #2035712  // str "en"
	add	x8, x8, #3168
	adrp	x9, #2129920  // str "minute"
	add	x9, x9, #2784
	stur	x8, [x29, #-136]
	adrp	x8, #2154496  // str "minutes"
	add	x8, x8, #1312
	stp	x9, x8, [sp, #240]
	ldr	x0, [x19, #2592]
	add	x2, sp, #240
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2129920  // str "hour"
	add	x8, x8, #2752
	str	x0, [sp, #256]
	adrp	x9, #2154496  // str "hours"
	add	x9, x9, #1344
	stp	x8, x9, [sp, #224]
	ldr	x0, [x19, #2592]
	add	x2, sp, #224
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2023424  // str "day"
	add	x8, x8, #2912
	str	x0, [sp, #264]
	adrp	x9, #2072576  // str "days"
	add	x9, x9, #800
	stp	x8, x9, [sp, #208]
	ldr	x0, [x19, #2592]
	add	x2, sp, #208
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2154496  // str "week"
	add	x8, x8, #1376
	str	x0, [sp, #272]
	adrp	x9, #2154496  // str "weeks"
	add	x9, x9, #1408
	stp	x8, x9, [sp, #192]
	ldr	x0, [x19, #2592]
	add	x2, sp, #192
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2154496  // str "month"
	add	x8, x8, #1440
	str	x0, [sp, #280]
	adrp	x9, #2154496  // str "months"
	add	x9, x9, #1472
	stp	x8, x9, [sp, #176]
	ldr	x0, [x19, #2592]
	add	x2, sp, #176
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2154496  // str "year"
	add	x8, x8, #1504
	str	x0, [sp, #288]
	adrp	x9, #2154496  // str "years"
	add	x9, x9, #1536
	stp	x8, x9, [sp, #160]
	ldr	x0, [x19, #2592]
	add	x2, sp, #160
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2154496  // str "just now"
	add	x8, x8, #1568
	stp	x0, x8, [sp, #296]
	ldr	x0, [x19, #2592]
	add	x2, sp, #256
	mov	x1, x24
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-104]
	adrp	x8, #2301952
	ldr	x0, [x8, #2584]
	adrp	x8, #2277376
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #128
	sub	x3, x29, #160
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4530176
	ldr	x8, [x9, #3088]
	str	x0, [x9, #3088]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1925120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f6424
	add	sp, sp, #992
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1f6424:
	bl	imp___stack_chk_fail

// @function 1f6428   
sub_1f6428:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L1f6450
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1f6450:
	bl	sub_1f64e8
	adrp	x8, #2301952
	ldr	x0, [x8, #2616]
	adrp	x8, #2277376
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1990656
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #2301952
	ldr	x0, [x8, #2984]
	adrp	x8, #2281472
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2011136
	add	x5, x5, #3568
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f64e8   
sub_1f64e8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #2301952
	ldr	x0, [x23, #2568]
	adrp	x8, #2277376
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2277376
	ldr	x21, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2019328  // str "feature.roundCovers"
	add	x2, x2, #1728
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, L1f6564
	adrp	x8, #2281472
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L1f6568
L1f6564:
	mov	w0, #1
L1f6568:
	adrp	x8, #4530176
	strb	w0, [x8, #3104]
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2019328  // str "covers.radius"
	add	x2, x2, #1760
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2281472
	ldr	x21, [x8, #648]  // sel doubleValue
	adrp	x8, #2277376
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1f65ec
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fmaxnm	d0, d0, d1
	fmov	d1, #24.00000000
	fmin	d0, d0, d1
	b	L1f65f0
L1f65ec:
	fmov	d0, #12.00000000
L1f65f0:
	adrp	x8, #2322432
	str	d0, [x8, #3960]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1f6618   
sub_1f6618:
	sub	sp, sp, #320
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #1925120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x25, #4530176
	ldrb	w19, [x25, #3104]
	adrp	x26, #2322432
	ldr	d8, [x26, #3960]
	bl	sub_1f64e8
	ldrb	w8, [x25, #3104]
	ldr	d0, [x26, #3960]
	cmp	w19, w8
	fccmp	d8, d0, #0, eq
	b.eq	L1f6790
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #4530176
	ldr	x0, [x8, #3112]
	adrp	x8, #2281472
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2277376
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f676c
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x28, [x8]
L1f66cc:
	mov	x27, #0
	adrp	x8, #2277376
	ldr	x22, [x8, #2984]  // sel layer
	nop
	ldr	x23, [x8, #2992]
L1f66e0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1f66f8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1f66f8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	ldrb	w8, [x25, #3104]
	cbz	w8, L1f6738
	ldr	d8, [x26, #3960]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L1f6740
L1f6738:
	mov	w1, #0
	bl	sub_1f67d0
L1f6740:
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L1f66e0
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1f66cc
L1f676c:
	mov	x0, x19
	bl	imp_objc_release
	ldrb	w8, [x25, #3104]
	cbnz	w8, L1f6790
	adrp	x8, #4530176
	ldr	x0, [x8, #3112]
	adrp	x8, #2281472
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
L1f6790:
	ldur	x8, [x29, #-112]
	adrp	x9, #1925120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f67cc
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	add	sp, sp, #320
	ret
L1f67cc:
	bl	imp___stack_chk_fail

// @function 1f67d0   
sub_1f67d0:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x1
	adrp	x8, #1925120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x25, #2322432
	ldr	x1, [x25, #3968]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	tbz	w21, #0, L1f6848
	adrp	x24, #2289664
	cbz	x20, L1f693c
	adrp	x8, #2277376
	ldr	x21, [x8, #2984]  // sel layer
	adrp	x8, #2285568
	ldr	x22, [x8, #1080]  // sel cornerRadius
	b	L1f6a48
L1f6848:
	cbz	x20, L1f6ba0
	adrp	x8, #2277376
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2281472
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2277376
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2281472
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x1, [x25, #3968]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L1f6ba0
L1f693c:
	ldr	x8, [x25, #3968]
	str	x8, [sp]
	adrp	x26, #2301952
	ldr	x25, [x26, #2576]
	adrp	x8, #2277376
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2285568
	ldr	x22, [x8, #1080]  // sel cornerRadius
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2277376
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #8]
	ldr	x26, [x26, #2576]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [x24, #2480]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #16]
	adrp	x8, #2301952
	ldr	x0, [x8, #2592]
	adrp	x8, #2277376
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	ldr	x1, [sp]
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1f6a48:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x22, #2322432
	ldr	d9, [x22, #3960]
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, d9
	b.eq	L1f6ab8
	ldr	d8, [x22, #3960]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1f6ab8:
	adrp	x8, #1925120
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x24, #2480]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L1f6b54
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2285568
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1f6b54:
	adrp	x21, #4530176
	ldr	x0, [x21, #3112]
	cbnz	x0, L1f6b90
	adrp	x8, #2301952
	ldr	x0, [x8, #3640]
	adrp	x8, #2285568
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #3112]
	str	x0, [x21, #3112]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #3112]
L1f6b90:
	adrp	x8, #2277376
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
L1f6ba0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #1925120
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f6bec
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	ret
L1f6bec:
	bl	imp___stack_chk_fail

// @function 1f6bf0   
sub_1f6bf0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #1736704
	add	x0, x0, #600
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #3536]  // sel setImage:
	adr	x2, #244
	nop
	adrp	x3, #4530176
	add	x3, x3, #3120
	bl	imp_MSHookMessageEx
	adrp	x8, #2281472
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #1324
	nop
	adrp	x3, #4530176
	add	x3, x3, #3128
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1769472
	add	x0, x0, #1962
	bl	imp_objc_getClass
	adr	x2, #1396
	nop
	adrp	x3, #4530176
	add	x3, x3, #3136
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1769472
	add	x0, x0, #1992
	bl	imp_objc_getClass
	adr	x2, #1536
	nop
	adrp	x3, #4530176
	add	x3, x3, #3144
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1736704
	add	x0, x0, #3652
	bl	imp_objc_getClass
	adr	x2, #1576
	nop
	adrp	x3, #4530176
	add	x3, x3, #3152
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1736704
	add	x0, x0, #3628
	bl	imp_objc_getClass
	adr	x2, #1688
	nop
	adrp	x3, #4530176
	add	x3, x3, #3160
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1732608
	add	x0, x0, #2311
	bl	imp_objc_getClass
	adr	x2, #1832
	nop
	adrp	x3, #4530176
	add	x3, x3, #3168
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 1f6d08   
sub_1f6d08:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x1
	mov	x20, x0
	adrp	x8, #1925120
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4530176
	ldr	x8, [x8, #3120]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #4530176
	ldrb	w8, [x8, #3104]
	cbz	w8, L1f6ff8
	adrp	x8, #2277376
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.lt	L1f6dcc
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d2, d0
	b.mi	L1f6da8
	nop
	ldr	d0, #432628
	fcmp	d2, d0
	b.le	L1f6dcc
L1f6da8:
	adrp	x8, #2322432
	ldr	x1, [x8, #3976]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1f6ff8
L1f6dcc:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #1736704
	add	x0, x0, #1746
	bl	imp_sel_registerName
	mov	x2, x0
	adrp	x8, #2277376
	ldr	x24, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f6f8c
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #1736704
	add	x0, x0, #1746
	bl	imp_sel_registerName
	cbz	x22, L1f6fdc
	mov	x23, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1f6fdc
	mov	x0, x22
	bl	imp_object_getClass
	mov	x1, x23
	bl	imp_class_getInstanceMethod
	mov	x24, x0
	cbz	x0, L1f6fdc
	mov	x0, x24
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1f6fdc
	stp	xzr, xzr, [sp, #8]
	add	x1, sp, #8
	mov	x0, x24
	mov	w2, #16
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #8]
	cmp	w8, #64
	b.ne	L1f6fdc
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x0, L1f6fdc
	tbnz	x23, #63, L1f6ea0
	mov	x0, x23
	bl	imp_malloc_zone_from_ptr
	cbz	x0, L1f6fdc
L1f6ea0:
	adrp	x8, #2301952
	ldr	x25, [x8, #2792]
	adrp	x8, #2277376
	ldr	x26, [x8, #2928]  // sel class
	mov	x0, x23
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x24, xzr, ne
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L1f6fe8
	adrp	x8, #2281472
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2281472
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2281472
	ldr	x25, [x8, #616]  // sel containsString:
	adrp	x2, #2084864  // str "-avt-"
	add	x2, x2, #3520
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f6f74
	adrp	x2, #2084864  // str "/avatar"
	add	x2, x2, #3552
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f7034
L1f6f74:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	b	L1f6f90
L1f6f8c:
	mov	x0, x21
L1f6f90:
	bl	imp_objc_release
L1f6f94:
	adrp	x23, #2322432
	ldr	x1, [x23, #3976]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1f6ff8
	ldr	x1, [x23, #3976]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	mov	w1, #0
	bl	sub_1f67d0
	b	L1f6ff8
L1f6fdc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x23, #0
L1f6fe8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1f6ff8:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #1921024
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f7138
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L1f7034:
	adrp	x2, #2150400  // str "-p-"
	add	x2, x2, #1600
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f7094
	adrp	x2, #2150400  // str "photomode"
	add	x2, x2, #1632
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f7094
	adrp	x2, #2150400  // str "cropcenter"
	add	x2, x2, #1664
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f7094
	adrp	x2, #2150400  // str "tplv-tiktokx"
	add	x2, x2, #1696
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f7100
L1f7094:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1f70ac:
	adrp	x8, #2318336
	ldr	x21, [x8, #3976]
	adrp	x8, #2297856
	ldr	x0, [x8, #2576]
	adrp	x8, #2273280
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	sub_1f74a4
	b	L1f6ff8
L1f7100:
	adrp	x2, #2150400  // str "tplv-dmt"
	add	x2, x2, #1728
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w25, L1f6f94
	b	L1f70ac
L1f7138:
	bl	imp___stack_chk_fail
	b	L1f7140
L1f7140:
	cmp	w1, #1
	b.ne	L1f7154
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1f6ff8
L1f7154:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1f715c   
sub_1f715c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4526080
	ldr	x8, [x8, #3128]
	blr	x8
	adrp	x8, #4526080
	ldrb	w8, [x8, #3104]
	cbz	w8, L1f71b0
	adrp	x8, #2318336
	ldr	x1, [x8, #3976]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1f71b0
	mov	x0, x19
	bl	sub_1f74a4
L1f71b0:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f71cc   
sub_1f71cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4526080
	ldr	x8, [x8, #3136]
	blr	x8
	adrp	x8, #4526080
	ldrb	w8, [x8, #3104]
	cbz	w8, L1f724c
	adrp	x8, #2273280
	ldr	x1, [x8, #2968]  // sel contentView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d2, d0
	fccmp	d3, d2, #4, ge
	b.le	L1f723c
	mov	x0, x19
	mov	w1, #1
	bl	sub_1f67d0
L1f723c:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1f724c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	b	L1f725c
L1f725c:
	cmp	w1, #1
	b.ne	L1f7274
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch
L1f7274:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1f727c   
sub_1f727c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4526080
	ldr	x8, [x8, #3144]
	blr	x8
	adrp	x8, #4526080
	ldrb	w8, [x8, #3104]
	cbz	w8, L1f72ac
	mov	x0, x19
	bl	sub_1f74a4
L1f72ac:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f72c8   
sub_1f72c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4526080
	ldr	x8, [x8, #3152]
	blr	x8
	adrp	x8, #2297856
	ldr	x0, [x8, #2568]
	adrp	x8, #2273280
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2015232  // str "stickers.round"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	w1, #6
	mov	x2, x21
	bl	sub_1f7820
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch

// @function 1f735c   
sub_1f735c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4526080
	ldr	x8, [x8, #3160]
	blr	x8
	adrp	x8, #2273280
	ldr	x1, [x8, #2968]  // sel contentView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x0, [x8, #2568]
	adrp	x8, #2273280
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2015232  // str "stickers.round"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	w1, #6
	mov	x2, x21
	bl	sub_1f7820
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch

// @function 1f7410   
sub_1f7410:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4526080
	ldr	x8, [x8, #3168]
	blr	x8
	adrp	x8, #2297856
	ldr	x0, [x8, #2568]
	adrp	x8, #2273280
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2015232  // str "stickers.round"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	w1, #6
	mov	x2, x21
	bl	sub_1f7820
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch

// @function 1f74a4   
sub_1f74a4:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4526080
	ldrb	w8, [x8, #3104]
	cbz	w8, L1f77f8
	adrp	x8, #2273280
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d2, d0
	b.mi	L1f77f8
	nop
	ldr	d0, #430732
	fcmp	d2, d0
	b.gt	L1f77f8
	fmov	d0, #1.00000000
	fmaxnm	d0, d2, d0
	fdiv	d0, d3, d0
	nop
	ldr	d1, #432144
	fcmp	d0, d1
	fmov	d1, #2.00000000
	fccmp	d0, d1, #0, pl
	b.gt	L1f77f8
	mov	x0, x19
	bl	imp_objc_retain
	cbz	x0, L1f75c4
	mov	x22, x0
	mov	w27, #0
	adrp	x8, #2273280
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x25, [x8, #2936]
	adrp	x8, #2277376
	ldr	x24, [x8, #1408]  // sel superview
	adrp	x28, #2297856
	mov	x20, x0
L1f7568:
	ldr	x0, [x28, #3072]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f75cc
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	w27, #5
	b.hi	L1f75bc
	add	w27, w27, #1
	mov	x20, x26
	cbnz	x26, L1f7568
L1f75bc:
	mov	x0, x26
	bl	imp_objc_release
L1f75c4:
	mov	x20, #0
	b	L1f77f0
L1f75cc:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1f76e0
	mov	x25, x0
	mov	w27, #0
	adrp	x8, #2277376
	ldr	x26, [x8, #616]  // sel containsString:
L1f75f4:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	adrp	x2, #2150400  // str "IMMessage"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f77d4
	mov	x0, x28
	mov	x1, x26
	adrp	x2, #2084864  // str "AWEIM"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f77d4
	mov	x0, x28
	mov	x1, x26
	adrp	x2, #2150400  // str "TikTokIM"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f77d4
	mov	x0, x28
	mov	x1, x26
	adrp	x2, #2088960  // str "Comment"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f77d4
	mov	x0, x28
	mov	x1, x26
	adrp	x2, #2084864  // str "Sticker"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f77d4
	mov	x0, x28
	mov	x1, x26
	adrp	x2, #2084864  // str "Emoji"
	add	x2, x2, #2624
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f77d4
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	cmp	w27, #12
	b.hi	L1f76d8
	add	w27, w27, #1
	mov	x25, x28
	cbnz	x28, L1f75f4
L1f76d8:
	mov	x0, x28
	bl	imp_objc_release
L1f76e0:
	mov	x0, x22
	mov	w1, #1
	bl	sub_1f67d0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #2273280
	ldr	x23, [x8, #2968]  // sel contentView
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	v8.16b, v3.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v11.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x22
	bl	imp_objc_release
	fabd	d1, d10, d11
	fmov	d0, #3.00000000
	fcmp	d1, d0
	b.pl	L1f77f0
	fabd	d1, d8, d9
	fcmp	d1, d0
	b.pl	L1f77f0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w1, #1
	bl	sub_1f67d0
	mov	x0, x21
	bl	imp_objc_release
	b	L1f77f0
L1f77d4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	mov	w1, #0
	bl	sub_1f67d0
L1f77f0:
	mov	x0, x20
	bl	imp_objc_release
L1f77f8:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	b	imp_objc_release

// @function 1f7820   
sub_1f7820:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #416
	mov	x19, x2
	str	w1, [sp, #188]
	adrp	x8, #1921024
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	str	w19, [sp, #184]
	tbnz	w19, #0, L1f7878
	adrp	x8, #4526080
	ldrb	w8, [x8, #3176]
	cmp	w8, #1
	b.ne	L1f7d4c
L1f7878:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #2277376
	ldr	x1, [x8, #1304]  // sel subviews
	str	x0, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2273280
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	sub	x3, x29, #240
	mov	x21, x0
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f7d40
	mov	x24, x0
	adrp	x8, #1921024
	ldr	x8, [x8, #840]
	ldr	w9, [sp, #188]
	sub	w22, w9, #1
	ldr	x9, [sp, #208]
	ldr	x26, [x9]
	ldr	x8, [x8]
	stp	x8, x21, [sp, #80]
	str	w22, [sp, #132]
L1f78e8:
	mov	x20, #0
	adrp	x8, #2273280
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	nop
	ldr	x19, [x8, #3008]
	nop
	ldr	x9, [x8, #3632]
	adrp	x8, #2277376
	ldr	x8, [x8, #648]  // sel doubleValue
	stp	x8, x9, [sp, #104]
	adrp	x8, #2273280
	ldr	x9, [x8, #2984]  // sel layer
	nop
	ldr	x10, [x8, #2992]
	adrp	x8, #2277376
	ldr	x8, [x8, #856]  // sel boolValue
	str	x8, [sp, #96]
	adrp	x8, #2281472
	ldr	x8, [x8, #1752]  // sel setMasksToBounds:
	stp	x8, x9, [sp, #152]
	adrp	x8, #2281472
	ldr	x8, [x8, #1080]  // sel cornerRadius
	stp	x10, x8, [sp, #136]
	adrp	x8, #2273280
	ldr	x9, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #2285568
	ldr	x8, [x8, #2480]  // sel masksToBounds
	stp	x8, x9, [sp, #64]
	adrp	x8, #2273280
	ldr	x9, [x8, #2728]  // sel numberWithBool:
	nop
	ldr	x8, [x8, #2768]
	stp	x8, x9, [sp, #48]
	adrp	x8, #2273280
	ldr	x8, [x8, #3000]  // sel setCornerCurve:
	str	x8, [sp, #120]
	str	x19, [sp, #168]
L1f7984:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1f799c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f799c:
	ldr	x8, [sp, #200]
	ldr	x23, [x8, x20, lsl #3]
	adrp	x8, #2297856
	ldr	x0, [x8, #2648]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L1f7a00
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d2, d0
	b.lt	L1f7a00
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d3, d0
	b.ge	L1f7a2c
L1f7a00:
	ldr	w8, [sp, #188]
	cmp	w8, #1
	b.lt	L1f7a1c
	mov	x0, x23
	mov	x1, x22
	ldr	w2, [sp, #184]
	bl	sub_1f7820
L1f7a1c:
	add	x20, x20, #1
	cmp	x20, x24
	b.lo	L1f7984
	b	L1f7d20
L1f7a2c:
	adrp	x8, #2318336
	ldr	x1, [x8, #3984]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	w8, [sp, #184]
	cbz	w8, L1f7c2c
	adrp	x8, #4526080
	mov	w9, #1
	strb	w9, [x8, #3176]
	ldr	x19, [sp, #160]
	str	x0, [sp, #176]
	cbnz	x0, L1f7b58
	adrp	x8, #2318336
	ldr	x21, [x8, #3984]
	adrp	x25, #2297856
	ldr	x22, [x25, #2576]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	str	x0, [sp, #256]
	ldr	x22, [x25, #2576]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #264]
	adrp	x8, #2297856
	ldr	x0, [x8, #2592]
	add	x2, sp, #256
	ldr	x1, [sp, #48]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x21
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	ldr	x21, [sp, #88]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L1f7b58:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x25, x19
	adrp	x19, #2318336
	ldr	d9, [x19, #3960]
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d9
	b.eq	L1f7bc8
	ldr	d8, [x19, #3960]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #136]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1f7bc8:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #120]
	ldr	x2, [sp, #80]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #152]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	w22, [sp, #132]
	ldr	x19, [sp, #168]
	b	L1f7d14
L1f7c2c:
	cbz	x0, L1f7d18
	str	x0, [sp, #176]
	ldr	x19, [sp, #112]
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	ldr	x21, [sp, #160]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #136]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #152]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #168]
	ldr	x21, [sp, #88]
	bl	imp_objc_release
	mov	x0, x22
	ldr	w22, [sp, #132]
	bl	imp_objc_release
	adrp	x8, #2318336
	ldr	x1, [x8, #3984]
	mov	x0, x23
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1f7d14:
	ldr	x0, [sp, #176]
L1f7d18:
	bl	imp_objc_release
	b	L1f7a1c
L1f7d20:
	add	x2, sp, #192
	sub	x3, x29, #240
	mov	x0, x21
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1f78e8
L1f7d40:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
L1f7d4c:
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1921024
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f7d8c
	add	sp, sp, #416
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1f7d8c:
	bl	imp___stack_chk_fail

// @function 1f7dd0   
sub_1f7dd0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2301952
	ldr	x0, [x8, #848]
	adrp	x8, #2273280
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4526080
	ldr	x8, [x9, #3184]
	str	x0, [x9, #3184]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 1f7fac   
sub_1f7fac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L1f7fcc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1f7fcc:
	adrp	x0, #1765376
	add	x0, x0, #2070
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2297856
	ldr	x1, [x8, #592]  // sel makeDataControllerWithConfiguration:
	adr	x2, #172
	nop
	adrp	x3, #4526080
	add	x3, x3, #3200
	bl	imp_MSHookMessageEx
	adrp	x8, #2297856
	ldr	x1, [x8, #600]  // sel firstWithConfiguration:completion:
	adr	x2, #260
	nop
	adrp	x3, #4521984
	add	x3, x3, #3208
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2293760
	ldr	x1, [x8, #608]  // sel globalUnreadCountWithCompletion:
	adr	x2, #352
	nop
	adrp	x3, #4521984
	add	x3, x3, #3216
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1724416
	add	x0, x0, #3220
	bl	imp_objc_getClass
	adrp	x8, #2273280
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #404
	nop
	adrp	x3, #4521984
	add	x3, x3, #3224
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1761280
	add	x0, x0, #2107
	bl	imp_objc_getClass
	adr	x2, #920
	nop
	adrp	x3, #4521984
	add	x3, x3, #3232
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 1f8090   
sub_1f8090:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #4521984
	add	x0, x0, #3240
	mov	x1, x20
	bl	imp_objc_storeWeak
	adrp	x8, #4521984
	ldr	x8, [x8, #3200]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1f8104   
sub_1f8104:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4521984
	add	x0, x0, #3240
	mov	x1, x21
	bl	imp_objc_storeWeak
	adrp	x8, #4521984
	ldr	x8, [x8, #3208]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f8180   
sub_1f8180:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #4521984
	add	x0, x0, #3240
	mov	x1, x20
	bl	imp_objc_storeWeak
	adrp	x8, #4521984
	ldr	x8, [x8, #3216]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1f81e0   
sub_1f81e0:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4521984
	ldr	x8, [x8, #3224]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2293760
	ldr	x0, [x8, #2568]
	adrp	x8, #2269184
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2011136  // str "feature.readAll"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	str	w0, [sp, #28]
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2273280
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x19, [sp, #8]
	cbz	x0, L1f8394
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x23, #2084864  // str "TabBarButton"
	add	x23, x23, #3840
	adrp	x24, #2084864  // str "Plus"
	add	x24, x24, #3808
L1f82d0:
	mov	x22, #0
	adrp	x8, #2269184
	ldr	x25, [x8, #2928]  // sel class
	adrp	x8, #2273280
	ldr	x26, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1f82ec:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1f8304
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f8304:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x22, lsl #3]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1f8364
	mov	x0, x28
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f8364
	mov	x0, x27
	bl	sub_1fa4f4
	cbz	w0, L1f8364
	mov	x0, x27
	ldr	w1, [sp, #28]
	bl	sub_1fa934
L1f8364:
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x20, x22
	b.ne	L1f82ec
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x21
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f82d0
L1f8394:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x19, [sp, #8]
	mov	x0, x19
	ldr	w1, [sp, #28]
	mov	w2, #4
	bl	sub_1faa3c
	mov	x0, x19
	bl	imp_objc_release
L1f83b8:
	ldur	x8, [x29, #-96]
	adrp	x9, #1916928
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f83f0
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L1f83f0:
	bl	imp___stack_chk_fail
	b	L1f83fc
	b	L1f83fc
L1f83fc:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1f83b8

// @function 1f8408   
sub_1f8408:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4521984
	ldr	x8, [x8, #3232]
	blr	x8
	mov	x0, x19
	mov	w1, #6
	bl	sub_1fac38
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f844c   
sub_1f844c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2293760
	ldr	x0, [x8, #2560]
	adrp	x8, #2269184
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2146304  // str "read all: confirmed"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1916928
	ldr	x1, [x1, #808]
	adrp	x2, #2002944
	add	x2, x2, #3664
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 1f8498   
sub_1f8498:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1664
	adrp	x8, #1916928
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	fmov	d0, #8.00000000
	bl	sub_ce110
	adrp	x8, #2293760
	ldr	x0, [x8, #2784]
	adrp	x8, #2269184
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	adrp	x0, #2146304  // str "TTKNoticeUnreadCountManager"
	add	x0, x0, #1984
	bl	sub_1fa05c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2293760
	ldr	x0, [x8, #3936]
	adrp	x8, #2281472
	ldr	x1, [x8, #2176]  // sel orderedSet
	str	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	adrp	x1, #2146304  // str "countService"
	add	x1, x1, #2048
	mov	x0, x28
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #2146304  // str "inboxFilterGroupsDict"
	add	x1, x1, #3072
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2293760
	ldr	x0, [x8, #2584]
	adrp	x8, #2269184
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	str	x1, [sp, #224]
	bl	imp_objc_msgSend
	adrp	x23, #2269184
	stp	x22, x28, [sp, #160]
	str	x24, [sp, #152]
	cbz	w0, L1f877c
	movi	v0.16b, #0
	str	q0, [sp, #1312]
	str	q0, [sp, #1296]
	str	q0, [sp, #1280]
	str	q0, [sp, #1264]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x1, [x23, #2776]
	add	x2, sp, #1264
	sub	x3, x29, #224
	str	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f8768
	ldr	x8, [sp, #1280]
	ldr	x28, [x8]
	adrp	x22, #2293760
L1f85f0:
	mov	x27, #0
	adrp	x8, #2269184
	ldr	x25, [x8, #2944]  // sel length
	adrp	x8, #2277376
	ldr	x9, [x8, #576]  // sel scannerWithString:
	adrp	x8, #2293760
	ldr	x8, [x8, #672]  // sel scanInteger:
	stp	x8, x9, [sp, #208]
	adrp	x8, #2269184
	ldr	x8, [x8, #2824]  // sel integerValue
	str	x8, [sp, #200]
	adrp	x8, #2273280
	ldr	x8, [x8, #928]  // sel numberWithInteger:
	str	x8, [sp, #184]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	adrp	x8, #2269184
	ldr	x19, [x8, #3936]  // sel addObject:
L1f8638:
	ldr	x8, [sp, #1280]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1f8650
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1f8650:
	ldr	x8, [sp, #1272]
	ldr	x23, [x8, x27, lsl #3]
	ldr	x0, [x22, #2576]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f868c
	ldr	x0, [sp, #192]
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L1f8740
L1f868c:
	adrp	x8, #2293760
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8740
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L1f8740
	adrp	x8, #2293760
	ldr	x0, [x8, #3448]
	ldr	x1, [sp, #216]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #208]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w21, L1f8740
	ldr	x24, [x22, #2576]
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #192]
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1f8740:
	add	x27, x27, #1
	cmp	x26, x27
	b.ne	L1f8638
	add	x2, sp, #1264
	sub	x3, x29, #224
	mov	x0, x20
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f85f0
L1f8768:
	mov	x0, x20
	bl	imp_objc_release
	ldp	x22, x28, [sp, #160]
	adrp	x23, #2269184
	ldr	x24, [sp, #152]
L1f877c:
	adrp	x1, #2146304  // str "inboxFilterGroupsArray"
	add	x1, x1, #3104
	mov	x0, x22
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2293760
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8900
	movi	v0.16b, #0
	str	q0, [sp, #1184]
	str	q0, [sp, #1168]
	str	q0, [sp, #1152]
	str	q0, [sp, #1136]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x21, [x23, #2776]
	add	x2, sp, #1136
	add	x3, sp, #1392
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #216]
	cbz	x0, L1f88e8
	ldr	x8, [sp, #1152]
	ldr	x25, [x8]
	adrp	x26, #2269184
	adrp	x27, #2293760
	adrp	x22, #2146304  // str "filterType"
	add	x22, x22, #3136
L1f8814:
	mov	x28, #0
	ldr	x23, [x26, #3936]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1f8824:
	ldr	x8, [sp, #1152]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1f883c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1f883c:
	ldr	x8, [sp, #1144]
	ldr	x24, [x8, x28, lsl #3]
	ldr	x0, [x27, #2576]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8870
	mov	x0, x24
	bl	imp_objc_retain
	b	L1f8884
L1f8870:
	mov	x0, x24
	mov	x1, x22
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1f8884:
	mov	x24, x0
	ldr	x0, [x27, #2576]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f88b8
	ldr	x0, [sp, #192]
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
L1f88b8:
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x20, x28
	b.ne	L1f8824
	add	x2, sp, #1136
	add	x3, sp, #1392
	mov	x0, x19
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f8814
L1f88e8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x22, x28, [sp, #160]
	adrp	x23, #2269184
	ldr	x24, [sp, #152]
	ldr	x20, [sp, #216]
L1f8900:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cbz	x28, L1f8aa0
	adrp	x8, #2293760
	ldr	x20, [x8, #616]  // sel markReadForFilter:
	adrp	x8, #2269184
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1f8aa0
	adrp	x8, #2269184
	ldr	x19, [x8, #3520]  // sel count
	ldr	x0, [sp, #192]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L1f8aa0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #656]
	stp	q0, q0, [sp, #624]
	ldr	x0, [sp, #192]
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x22, [x23, #2776]
	add	x2, sp, #624
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f8a20
	ldr	x8, [sp, #640]
	ldr	x24, [x8]
	adrp	x25, #2281472
L1f899c:
	mov	x26, #0
	ldr	x23, [x25, #4032]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1f89ac:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1f89c4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f89c4:
	ldr	x8, [sp, #632]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
L1f89e4:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L1f89ac
	b	L1f8a04
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257690
	b	L1f89e4
L1f8a04:
	add	x2, sp, #624
	sub	x3, x29, #224
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f899c
L1f8a20:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2293760
	ldr	x22, [x8, #2632]
	adrp	x0, #2146304  // str "\u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f (%lu)"
	add	x0, x0, #2016
	bl	sub_38ac0
	adrp	x23, #2269184
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2273280
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1f8aa0:
	adrp	x1, #2146304  // str "countService"
	add	x1, x1, #2048
	mov	x0, x28
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x1, #2146304  // str "countModelDict"
	add	x1, x1, #2080
	str	x0, [sp, #176]
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #2293760
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8d80
	adrp	x8, #2293760
	ldr	x2, [x8, #624]  // sel markReadNotice:
	adrp	x8, #2269184
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x28
	stp	x2, x1, [sp, #208]
	bl	imp_objc_msgSend
	cbz	w0, L1f8d80
	movi	v0.16b, #0
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #560]
	adrp	x8, #2273280
	ldr	x1, [x8, #3728]  // sel allKeys
	ldr	x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x23, #2776]
	add	x2, sp, #560
	add	x3, sp, #1392
	str	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f8d78
	mov	w22, #0
	adrp	x8, #2293760
	ldr	x25, [x8, #632]  // sel getNoticeUnreadCountWithGroup:
	ldr	x8, [sp, #576]
	ldr	x19, [x8]
	adrp	x26, #2293760
L1f8b74:
	mov	x27, #0
	adrp	x8, #2277376
	ldr	x8, [x8, #576]  // sel scannerWithString:
	str	x8, [sp, #200]
	adrp	x8, #2293760
	ldr	x8, [x8, #640]  // sel scanLongLong:
	str	x8, [sp, #184]
	adrp	x8, #2281472
	ldr	x28, [x8, #4032]  // sel longLongValue
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1f8ba0:
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1f8bb8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f8bb8:
	ldr	x8, [sp, #568]
	ldr	x23, [x8, x27, lsl #3]
	ldr	x0, [x26, #2576]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8bf8
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	tbz	x23, #63, L1f8c70
	b	L1f8cb0
L1f8bf8:
	adrp	x8, #2293760
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8cb0
	adrp	x8, #2293760
	ldr	x0, [x8, #3448]
	ldr	x1, [sp, #200]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #184]
	mov	x2, #0
	bl	imp_objc_msgSend
	cbz	w0, L1f8c60
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	b	L1f8c64
L1f8c60:
	mov	x23, #-1
L1f8c64:
	mov	x0, x24
	bl	imp_objc_release
	tbnz	x23, #63, L1f8cb0
L1f8c70:
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #216]
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L1f8c9c
	ldr	x0, [sp, #176]
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1f8cb0
L1f8c9c:
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #208]
	mov	x2, x23
	bl	imp_objc_msgSend
	add	w22, w22, #1
L1f8cb0:
	add	x27, x27, #1
	cmp	x20, x27
	b.ne	L1f8ba0
	b	L1f8ce0
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257670
	b	L1f8c9c
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257650
	b	L1f8cb0
L1f8ce0:
	add	x2, sp, #560
	add	x3, sp, #1392
	mov	x0, x21
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f8b74
	mov	x0, x21
	bl	imp_objc_release
	ldr	x28, [sp, #168]
	adrp	x23, #2269184
	cbz	w22, L1f8d80
	adrp	x8, #2293760
	ldr	x20, [x8, #2632]
	adrp	x0, #2146304  // str "\u0433\u0440\u0443\u043f\u043f\u044b \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439 (%d)"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x22, [sp]
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	b	L1f8d7c
L1f8d78:
	mov	x0, x21
L1f8d7c:
	bl	imp_objc_release
L1f8d80:
	adrp	x1, #2146304  // str "entranceCountModelDict"
	add	x1, x1, #2144
	ldr	x0, [sp, #176]
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	adrp	x0, #2146304  // str "markReadEntranceID:subEntranceKey:"
	add	x0, x0, #2176
	bl	imp_NSSelectorFromString
	str	x0, [sp, #152]
	adrp	x8, #2293760
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f92ac
	adrp	x8, #2269184
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x28
	ldr	x2, [sp, #152]
	bl	imp_objc_msgSend
	cbz	w0, L1f92ac
	adrp	x8, #2293760
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #528]
	adrp	x8, #2277376
	ldr	x20, [x8, #32]  // sel allValues
	ldr	x0, [sp, #80]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x23, #2776]
	add	x2, sp, #496
	add	x3, sp, #1264
	str	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f8f5c
	ldr	x8, [sp, #512]
	ldr	x24, [x8]
	adrp	x27, #2273280
L1f8e58:
	mov	x28, #0
	adrp	x8, #2269184
	ldr	x22, [x8, #3936]  // sel addObject:
	ldr	x25, [x27, #1504]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1f8e70:
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1f8e88
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f8e88:
	ldr	x8, [sp, #504]
	ldr	x23, [x8, x28, lsl #3]
	adrp	x8, #2293760
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8ee8
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L1f8f34
L1f8ee8:
	adrp	x8, #2293760
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f8f20
	mov	x0, x19
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L1f8f34
L1f8f20:
	cbz	x23, L1f8f34
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
L1f8f34:
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1f8e70
	add	x2, sp, #496
	add	x3, sp, #1264
	mov	x0, x21
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f8e58
L1f8f5c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2293760
	ldr	x0, [x8, #3096]
	adrp	x8, #2273280
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	ldr	x28, [sp, #168]
	adrp	x23, #2269184
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #464]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #432
	add	x3, sp, #1136
	str	x0, [sp, #216]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x19, [sp, #216]
	cbz	x0, L1f9294
	str	xzr, [sp, #200]
	ldr	x8, [sp, #448]
	ldr	x23, [x8]
	adrp	x24, #2293760
L1f8fd0:
	mov	x28, #0
	adrp	x8, #2273280
	ldr	x8, [x8, #352]  // sel stringWithFormat:
	str	x8, [sp, #208]
	adrp	x8, #2269184
	ldr	x21, [x8, #3928]  // sel containsObject:
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #160]
	adrp	x8, #2281472
	ldr	x8, [x8, #4032]  // sel longLongValue
	str	x8, [sp, #184]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1f9008:
	ldr	x8, [sp, #448]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1f9020
	ldr	x0, [sp, #216]
	bl	imp_objc_enumerationMutation
L1f9020:
	ldr	x8, [sp, #440]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x19
	adrp	x1, #2142208  // str "entranceID"
	add	x1, x1, #2208
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1f9058
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L1f907c
L1f9058:
	mov	x0, x19
	adrp	x1, #2142208  // str "entranceId"
	add	x1, x1, #2240
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_objc_release
L1f907c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #2576]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f91e0
	mov	x0, x19
	adrp	x1, #2142208  // str "subEntranceKey"
	add	x1, x1, #2272
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2289664
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f90f0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, #0
L1f90f0:
	adrp	x8, #2289664
	ldr	x0, [x8, #2632]
	cmp	x20, #0
	adrp	x8, #2007040  // str ""
	add	x8, x8, #2368
	csel	x8, x8, x20, eq
	stp	x22, x8, [sp]
	ldr	x1, [sp, #208]
	adrp	x2, #2019328  // str "%@|%@"
	add	x2, x2, #3904
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	mov	x1, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1f91d0
	mov	x0, x26
	ldr	x1, [sp, #160]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	adrp	x1, #2084864  // str "unreadCount"
	add	x1, x1, #352
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x24, #2576]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f919c
	mov	x0, x19
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1f91c8
L1f919c:
	mov	x0, x22
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #152]
	mov	x3, x20
	bl	imp_objc_msgSend
	ldr	x8, [sp, #200]
	add	w8, w8, #1
	str	x8, [sp, #200]
L1f91c8:
	mov	x0, x19
	bl	imp_objc_release
L1f91d0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1f91e0:
	mov	x0, x22
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L1f9008
	b	L1f9208
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257630
	b	L1f91c8
L1f9208:
	add	x2, sp, #432
	add	x3, sp, #1136
	ldr	x0, [sp, #216]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f8fd0
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x28, [sp, #168]
	adrp	x23, #2265088
	ldr	x21, [sp, #200]
	cbz	w21, L1f929c
	adrp	x8, #2289664
	ldr	x20, [x8, #2632]
	adrp	x0, #2142208  // str "\u0440\u0430\u0437\u0434\u0435\u043b\u044b \u0432\u0445\u043e\u0434\u044f\u0449\u0438\u0445 (%d)"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x21, [sp]
	mov	x0, x20
	ldr	x1, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #160]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1f9294:
	mov	x0, x19
	bl	imp_objc_release
L1f929c:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
L1f92ac:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	adrp	x8, #2142208  // str "TTKInboxNewFollowersPreloadManager"
	add	x8, x8, #2336
	adrp	x9, #2142208  // str "TTKInboxActivityPreloadManager"
	add	x9, x9, #2368
	stp	q0, q0, [sp, #368]
	str	x8, [sp, #992]
	str	x9, [sp, #1000]
	adrp	x8, #2289664
	ldr	x0, [x8, #2592]
	adrp	x8, #2265088
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #992
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x23, #2776]
	add	x2, sp, #368
	add	x3, sp, #1008
	str	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #208]
	cbz	x0, L1f9420
	ldr	x8, [sp, #384]
	ldr	x24, [x8]
	adrp	x25, #2289664
	adrp	x20, #2142208  // str "markReadForCachedNoticeIfNeeded"
	add	x20, x20, #2400
L1f9330:
	mov	x26, #0
	ldr	x21, [x25, #648]
	adrp	x8, #2265088
	ldr	x8, [x8, #2832]  // sel respondsToSelector:
	str	x8, [sp, #216]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1f934c:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1f9364
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1f9364:
	ldr	x8, [sp, #376]
	ldr	x0, [x8, x26, lsl #3]
	bl	imp_NSClassFromString
	mov	x22, x0
	ldr	x1, [sp, #216]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1f93a8
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_objc_release
	b	L1f93ac
L1f93a8:
	mov	x22, #0
L1f93ac:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x23, x0
	mov	x0, x22
	ldr	x1, [sp, #216]
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L1f93d8
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
L1f93d8:
	mov	x0, x22
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L1f934c
	b	L1f9400
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257610
	b	L1f93d8
L1f9400:
	add	x2, sp, #368
	add	x3, sp, #1008
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f9330
	b	L1f942c
L1f9420:
	adrp	x8, #2265088
	ldr	x8, [x8, #2832]  // sel respondsToSelector:
	str	x8, [sp, #216]
L1f942c:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2142208  // str "IESIMIMSDKInstanceManager"
	add	x0, x0, #2432
	bl	imp_NSClassFromString
	ldr	x27, [sp, #208]
	mov	x19, x0
	adrp	x8, #2289664
	ldr	x2, [x8, #656]  // sel sharedInstance
	ldr	x1, [sp, #216]
	str	x2, [sp, #72]
	bl	imp_objc_msgSend
	cbz	w0, L1f9484
	mov	x0, x19
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L1f9488
L1f9484:
	mov	x19, #0
L1f9488:
	adrp	x1, #2142208  // str "currentSDK"
	add	x1, x1, #2464
	str	x19, [sp, #48]
	mov	x0, x19
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x1, #2142208  // str "sdkProxy"
	add	x1, x1, #2496
	str	x0, [sp, #64]
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #2142208  // str "conversationsWithInboxes:"
	add	x0, x0, #2528
	bl	imp_NSSelectorFromString
	mov	x26, x0
	adrp	x8, #2289664
	ldr	x0, [x8, #3936]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	mov	x0, x25
	ldr	x1, [sp, #216]
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L1f9938
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	adrp	x22, #2289664
	ldr	x0, [x22, #2576]
	adrp	x8, #2265088
	ldr	x23, [x8, #2736]  // sel numberWithInt:
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #840]
	adrp	x8, #2289664
	ldr	x0, [x8, #2592]
	add	x2, sp, #840
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #848]
	ldr	x0, [x22, #2576]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #816]
	ldr	x0, [x22, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #824]
	ldr	x0, [x22, #2576]
	mov	x1, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #832]
	adrp	x8, #2289664
	ldr	x0, [x8, #2592]
	add	x2, sp, #816
	mov	x1, x27
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #856]
	adrp	x8, #2289664
	ldr	x0, [x8, #2592]
	add	x2, sp, #848
	mov	x1, x27
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #304
	add	x3, sp, #864
	str	x27, [sp, #144]
	mov	x0, x27
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1f9930
	ldr	x8, [sp, #320]
	ldr	x19, [x8]
	stp	x26, x25, [sp, #112]
	str	x19, [sp, #104]
L1f9664:
	mov	x20, #0
	adrp	x8, #2265088
	ldr	x8, [x8, #3520]  // sel count
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
	stp	x22, x8, [sp, #128]
L1f967c:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1f9694
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
L1f9694:
	ldr	x8, [sp, #312]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L1f96b4:
	adrp	x8, #2289664
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f98d8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #240
	add	x3, sp, #688
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x23, x20, [sp, #152]
	cbz	x0, L1f98ac
	ldr	x8, [sp, #256]
	ldr	x19, [x8]
L1f9714:
	mov	x20, #0
	adrp	x8, #2265088
	ldr	x28, [x8, #2944]  // sel length
	adrp	x8, #2277376
	ldr	x25, [x8, #4032]  // sel longLongValue
	adrp	x8, #2265088
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #208]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1f973c:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1f9754
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1f9754:
	ldr	x8, [sp, #248]
	ldr	x24, [x8, x20, lsl #3]
	mov	x0, x24
	adrp	x1, #2105344  // str "identifier"
	add	x1, x1, #2112
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1f978c
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	b	L1f97e8
L1f978c:
	mov	x0, x24
	adrp	x1, #2105344  // str "conversationID"
	add	x1, x1, #2016
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L1f97bc
	mov	x0, x27
	bl	imp_objc_retain
	mov	x23, x0
	b	L1f97e0
L1f97bc:
	mov	x0, x24
	adrp	x1, #2105344  // str "conversationId"
	add	x1, x1, #2048
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_release
L1f97e0:
	mov	x0, x27
	bl	imp_objc_release
L1f97e8:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	adrp	x1, #2084864  // str "unreadCount"
	add	x1, x1, #352
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2289664
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L1f9874
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L1f9874
	mov	x0, x22
	ldr	x1, [sp, #216]
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L1f9868
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1f9874
L1f9868:
	ldp	x0, x1, [sp, #200]
	mov	x2, x23
	bl	imp_objc_msgSend
L1f9874:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x26, x20
	b.ne	L1f973c
	add	x2, sp, #240
	add	x3, sp, #688
	mov	x0, x21
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f9714
L1f98ac:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	ldp	x20, x28, [sp, #160]
	ldp	x26, x25, [sp, #112]
	ldr	x19, [sp, #104]
	ldr	x22, [sp, #128]
	ldr	x23, [sp, #152]
	cbnz	x0, L1f9928
L1f98d8:
	mov	x0, x23
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x22
	b.ne	L1f967c
	b	L1f9908
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_2575f0
	mov	x23, #0
	ldr	x28, [sp, #168]
	b	L1f96b4
L1f9908:
	add	x2, sp, #304
	add	x3, sp, #864
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1f9664
	b	L1f9930
L1f9928:
	mov	x0, x21
	bl	imp_objc_release
L1f9930:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
L1f9938:
	adrp	x0, #2142208  // str "AWEIMMessageAddedReadManager"
	add	x0, x0, #2560
	bl	imp_NSClassFromString
	mov	x19, x0
	ldr	x1, [sp, #216]
	ldr	x2, [sp, #72]
	bl	imp_objc_msgSend
	cbz	w0, L1f997c
	mov	x0, x19
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L1f9980
L1f997c:
	mov	x19, #0
L1f9980:
	adrp	x0, #2142208  // str "batchMarkConversationsAsReadWithConversationIDs:completion:"
	add	x0, x0, #2592
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #200]
	str	x1, [sp, #184]
	bl	imp_objc_msgSend
	cbz	x0, L1f9a68
	mov	x0, x19
	ldr	x1, [sp, #216]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1f9a68
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #1998848
	add	x3, x3, #3696
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2289664
	ldr	x21, [x8, #2632]
	adrp	x0, #2142208  // str "\u043d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u0435 \u0447\u0430\u0442\u044b (%lu)"
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	adrp	x8, #2269184
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1f9a68:
	adrp	x24, #2289664
	ldr	x20, [x24, #2560]
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cmp	x25, #0
	cset	w8, ne
	ldr	x9, [sp, #64]
	cmp	x9, #0
	cset	w9, ne
	cmp	x19, #0
	cset	w10, ne
	adrp	x11, #2265088
	ldr	x26, [x11, #2712]  // sel log:
	stp	x0, x10, [sp, #16]
	stp	x9, x8, [sp]
	adrp	x2, #2142208  // str "read all: IM sdk %d proxy %d \u00b7 unread chats %lu \u00b7 batch reader %d"
	add	x2, x2, #2688
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	bl	sub_ce13c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2142208  // str "clientMarkAllConversationsAsReadWithSendToServer:"
	add	x0, x0, #2720
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x0, #2142208  // str "markAllReadWithCompletion:"
	add	x0, x0, #2752
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x0, #4517888
	add	x0, x0, #3240
	bl	imp_objc_loadWeakRetained
	str	x0, [sp, #208]
	cbz	x19, L1f9bb4
	mov	x0, x19
	ldr	x1, [sp, #216]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1f9bb4
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x21, x0
L1f9b50:
	adrp	x8, #2289664
	ldr	x22, [x8, #2632]
	adrp	x0, #2142208  // str "\u0447\u0430\u0442\u044b (%lld)"
	add	x0, x0, #2784
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x21, [sp]
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1f9c0c
L1f9bb4:
	ldr	x8, [sp, #208]
	cbz	x8, L1f9c14
	ldp	x0, x1, [sp, #208]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1f9c14
	adrp	x2, #1998848
	add	x2, x2, #3728
	ldr	x0, [sp, #208]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x0, #2142208  // str "\u0447\u0430\u0442\u044b"
	add	x0, x0, #2848
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
L1f9c0c:
	mov	x0, x20
	bl	imp_objc_release
L1f9c14:
	adrp	x0, #2142208  // str "TTKInboxEntranceUnreadCountItem"
	add	x0, x0, #2880
	bl	sub_1fa05c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2289664
	ldr	x21, [x8, #664]  // sel markReadAllCount
	str	x0, [sp, #200]
	ldr	x1, [sp, #216]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1f9c84
	ldr	x0, [sp, #200]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x0, #2142208  // str "\u0437\u043d\u0430\u0447\u043e\u043a"
	add	x0, x0, #2912
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1f9c84:
	ldr	x22, [x24, #2560]
	adrp	x1, #2142208  // str "entranceCountModelDict"
	add	x1, x1, #2144
	ldr	x0, [sp, #176]
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2289664
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1f9d10
	adrp	x1, #2142208  // str "entranceCountModelDict"
	add	x1, x1, #2144
	ldr	x0, [sp, #176]
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	str	x0, [sp]
	adrp	x2, #2142208  // str "read all: entrances=%lu"
	add	x2, x2, #2944
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L1f9d28
L1f9d10:
	str	xzr, [sp]
	adrp	x2, #2142208  // str "read all: entrances=%lu"
	add	x2, x2, #2944
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
L1f9d28:
	cmp	x28, #0
	cset	w27, ne
	mov	x0, x21
	bl	imp_objc_release
	ldr	x23, [x24, #2560]
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2265088
	ldr	x21, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2068480  // str ","
	add	x2, x2, #352
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #2023424  // str ", "
	add	x2, x2, #288
	ldr	x0, [sp, #96]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x19, #0
	mov	x20, x19
	mov	x19, x26
	cset	w26, ne
	ldr	x8, [sp, #208]
	cmp	x8, #0
	cset	w28, ne
	bl	imp_objc_retain
	mov	x25, x0
	stp	x28, x0, [sp, #24]
	ldr	x28, [sp, #168]
	stp	x24, x26, [sp, #8]
	str	x27, [sp]
	adrp	x2, #2142208  // str "read all: notices manager=%d filters=%@ \u00b7 read operator=%d list flow=%d \u00b7 done: %@"
	add	x2, x2, #2976
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2289664
	ldr	x0, [x8, #3872]
	adrp	x8, #2277376
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cbz	x0, L1f9e78
	adrp	x0, #2142208  // str "\u0412\u0441\u0451 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043e"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2019328  // str " \u00b7 "
	add	x2, x2, #2880
	ldr	x0, [sp, #96]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1f9ea4
L1f9e78:
	adrp	x0, #2142208  // str "TikTok \u0435\u0449\u0451 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b \u0432\u0445\u043e\u0434\u044f\u0449\u0438\u0435 \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0445 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
L1f9ea4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
L1f9efc:
	ldur	x8, [x29, #-96]
	adrp	x9, #1912832
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1f9f34
	add	sp, sp, #1664
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1f9f34:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257590
	mov	x21, #0
	ldr	x28, [sp, #168]
	b	L1f9b50
	b	L1f9fd4
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_2575b0
	ldr	x28, [sp, #168]
	b	L1f9c14
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_257570
	ldr	x28, [sp, #168]
	b	L1f9c84
	cmp	w1, #1
	b.ne	L1f9fd4
	bl	sub_2575d0
	ldr	x28, [sp, #168]
	b	L1f9a68
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
	b	L1f9fd4
L1f9fd4:
	cmp	w1, #1
	b.ne	L1fa040
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2289664
	ldr	x20, [x8, #2560]
	adrp	x8, #2269184
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2138112  // str "read all failed: %@"
	add	x2, x2, #1952
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1f9efc
L1fa040:
	mov	x19, x0
	b	L1fa050
	mov	x19, x0
	bl	imp_objc_end_catch
L1fa050:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1fa05c   
sub_1fa05c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_NSClassFromString
	mov	x19, x0
	adrp	x8, #2285568
	ldr	x20, [x8, #656]  // sel sharedInstance
	adrp	x8, #2260992
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1fa0a4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1fa0a8
L1fa0a4:
	mov	x0, #0
L1fa0a8:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1fa0b4   
sub_1fa0b4:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #1908736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L1fa170
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1fa33c
	adrp	x8, #2285568
	ldr	x0, [x8, #2584]
	adrp	x8, #2260992
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1fa178
	adrp	x8, #2260992
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1fa3d8
L1fa170:
	mov	x23, #0
	b	L1fa3f0
L1fa178:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L1fa1a8
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L1fa1b4
L1fa1a8:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L1fa1b4:
	mov	x25, x0
	cbz	x0, L1fa21c
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1fa33c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	add	x1, sp, #96
	mov	x0, x25
	mov	w2, #32
	bl	imp_method_getReturnType
	add	x8, sp, #96
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L1fa1f8:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L1fa348
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L1fa344
	add	x8, x8, #1
	b	L1fa1f8
L1fa21c:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L1fa33c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2260992
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2007040  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #2285568
	ldr	x0, [x8, #2592]
	adrp	x8, #2260992
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fa334
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #2265088
L1fa2bc:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1fa2cc:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1fa2e4
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L1fa2e4:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L1fa360
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L1fa2cc
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2265088
	cbnz	x0, L1fa2bc
L1fa334:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L1fa33c:
	mov	x23, #0
	b	L1fa3e0
L1fa344:
	cbz	x12, L1fa350
L1fa348:
	cmp	w11, #35
	b.ne	L1fa394
L1fa350:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L1fa3d4
L1fa360:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L1fa43c
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L1fa43c
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1fa440
L1fa394:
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
	b.eq	L1fa33c
	adrp	x8, #2265088
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L1fa3d4:
	mov	x29, x29
L1fa3d8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L1fa3e0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1fa3f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1908736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fa44c
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L1fa43c:
	mov	x23, #0
L1fa440:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L1fa3e0
L1fa44c:
	bl	imp___stack_chk_fail
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
	b	L1fa478
L1fa478:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L1fa494
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1fa33c
L1fa494:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1fa49c   
sub_1fa49c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2285568
	ldr	x0, [x8, #2560]
	adrp	x8, #2260992
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2138112  // str "read all: batch of chats read"
	add	x2, x2, #2624
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	ret

// @function 1fa4c8   
sub_1fa4c8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2285568
	ldr	x0, [x8, #2560]
	adrp	x8, #2260992
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2138112  // str "read all: chat list flow finished"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	ret

// @function 1fa4f4   
sub_1fa4f4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	adrp	x8, #1908736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x1, #2072576  // str "contentView"
	add	x1, x1, #768
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2080768  // str "textLabel"
	add	x1, x1, #160
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x1, x0
	mov	x0, x19
	mov	x19, x1
	bl	imp_objc_release
	adrp	x25, #2285568
	ldr	x0, [x25, #2656]
	adrp	x8, #2260992
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2260992
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1fa5b8
	adrp	x8, #2260992
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1fa5bc
L1fa5b8:
	mov	x0, #0
L1fa5bc:
	adrp	x8, #2260992
	ldr	x1, [x8, #2944]  // sel length
	str	x1, [sp, #80]
	str	x0, [sp, #56]
	bl	imp_objc_msgSend
	stp	x19, x20, [sp]
	cbnz	x0, L1fa648
	adrp	x8, #2285568
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1fa648
	adrp	x8, #2265088
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #56]
	ldr	x20, [sp, #8]
L1fa648:
	ldr	x21, [sp, #56]
	mov	x0, x21
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbnz	x0, L1fa858
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	adrp	x8, #2265088
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x20
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2260992
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	str	x0, [sp, #16]
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	cbz	x0, L1fa84c
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	str	x8, [sp, #32]
L1fa6b8:
	mov	x19, #0
	adrp	x8, #2260992
	ldr	x8, [x8, #3600]  // sel text
	str	x8, [sp, #24]
L1fa6c8:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]
	cmp	x8, x9
	b.eq	L1fa6e4
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L1fa6e4:
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x19, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #96
	add	x3, sp, #224
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fa814
	str	x19, [sp, #64]
	ldr	x8, [sp, #112]
	ldr	x27, [x8]
L1fa730:
	mov	x28, #0
	adrp	x8, #2260992
	ldr	x26, [x8, #3600]  // sel text
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1fa744:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1fa75c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1fa75c:
	ldr	x8, [sp, #104]
	ldr	x22, [x8, x28, lsl #3]
	ldr	x0, [x25, #2656]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1fa7c0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x21, x25
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x25, #3
	mov	x25, x21
	b.hs	L1fa7ec
L1fa7c0:
	add	x28, x28, #1
	cmp	x24, x28
	b.ne	L1fa744
	add	x2, sp, #96
	add	x3, sp, #224
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1fa730
	b	L1fa810
L1fa7ec:
	mov	x0, x22
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	str	x19, [sp, #56]
L1fa810:
	ldr	x19, [sp, #64]
L1fa814:
	mov	x0, x20
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #48]
	cmp	x19, x8
	b.lo	L1fa6c8
	add	x2, sp, #160
	sub	x3, x29, #224
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	cbnz	x0, L1fa6b8
L1fa84c:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x21, [sp, #56]
L1fa858:
	adrp	x8, #2265088
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2002944  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	adrp	x8, #2265088
	ldr	x20, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2076672  // str "\u0432\u0445\u043e\u0434"
	add	x2, x2, #3392
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fa8cc
	mov	w20, #1
	b	L1fa8e4
L1fa8cc:
	adrp	x2, #2076672  // str "inbox"
	add	x2, x2, #3424
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
L1fa8e4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1908736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fa930
	mov	x0, x20
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1fa930:
	bl	imp___stack_chk_fail

// @function 1fa934   
sub_1fa934:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2306048
	ldr	x1, [x23, #3992]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L1faa08
	cbz	w20, L1faa24
	adrp	x8, #2285568
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #2289664
	ldr	x0, [x8, #848]
	adrp	x8, #2260992
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2265088
	ldr	x3, [x8, #3872]  // sel pressed:
	nop
	ldr	x1, [x8, #3880]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2265088
	ldr	x1, [x8, #3888]  // sel setMinimumPressDuration:
	fmov	d0, #0.50000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2265088
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x1, [x23, #3992]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1faa08:
	adrp	x8, #2265088
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1faa24:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1faa3c   
sub_1faa3c:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x2
	str	w1, [sp, #28]
	adrp	x8, #1908736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x26, #4513792
	ldr	x8, [x26, #3248]
	cbnz	x8, L1faa9c
	adrp	x0, #2138112  // str "CLDM3Item"
	add	x0, x0, #3168
	bl	imp_NSClassFromString
	str	x0, [x26, #3248]
	cbz	x0, L1fabf4
L1faa9c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2265088
	ldr	x1, [x8, #1304]  // sel subviews
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fabe8
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
	sub	w8, w19, #1
	str	w8, [sp, #24]
L1faafc:
	mov	x24, #0
	adrp	x8, #2260992
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	nop
	ldr	x28, [x8, #2928]
L1fab10:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1fab28
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1fab28:
	ldr	x8, [sp, #40]
	ldr	x21, [x8, x24, lsl #3]
	ldr	x2, [x26, #3248]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1faba8
	mov	x0, x21
	adrp	x1, #2138112  // str "source"
	add	x1, x1, #3200
	bl	sub_1fa0b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2285568
	ldr	x0, [x8, #2744]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1fab9c
	mov	x0, x23
	bl	sub_1fa4f4
	cbz	w0, L1fab9c
	mov	x0, x21
	ldr	w1, [sp, #28]
	bl	sub_1fa934
L1fab9c:
	mov	x0, x23
	bl	imp_objc_release
	b	L1fabbc
L1faba8:
	cmp	w19, #1
	b.lt	L1fabbc
	mov	x0, x21
	ldp	w2, w1, [sp, #24]
	bl	sub_1faa3c
L1fabbc:
	add	x24, x24, #1
	cmp	x24, x25
	b.lo	L1fab10
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1faafc
L1fabe8:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L1fabf4:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1908736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fac34
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L1fac34:
	bl	imp___stack_chk_fail

// @function 1fac38   
sub_1fac38:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x1
	adrp	x8, #1908736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #4513792
	ldr	x2, [x21, #3256]
	cbnz	x2, L1fac94
	adrp	x0, #2138112  // str "_UITabButton"
	add	x0, x0, #3232
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x21, #3256]
	cbz	x0, L1facd0
L1fac94:
	adrp	x8, #2260992
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1facd0
	mov	x0, x19
	mov	w1, #5
	bl	sub_1faeb4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1fad8c
	mov	w23, #0
	mov	x0, x21
	b	L1fadbc
L1facd0:
	subs	w20, w20, #1
	b.lt	L1fae74
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2265088
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2260992
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fad84
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
L1fad2c:
	mov	x25, #0
L1fad30:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1fad48
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1fad48:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_1fac38
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1fad30
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1fad2c
L1fad84:
	mov	x0, x21
	b	L1fae70
L1fad8c:
	adrp	x8, #2265088
	ldr	x1, [x8, #1856]  // sel accessibilityLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2002944  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	mov	w23, #1
L1fadbc:
	adrp	x8, #2265088
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w23, L1fade0
	mov	x0, x22
	bl	imp_objc_release
L1fade0:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2265088
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2076672  // str "\u0432\u0445\u043e\u0434"
	add	x2, x2, #3392
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fae20
	adrp	x2, #2076672  // str "inbox"
	add	x2, x2, #3424
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1fae6c
L1fae20:
	adrp	x8, #2285568
	ldr	x0, [x8, #2568]
	adrp	x8, #2260992
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2002944  // str "feature.readAll"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	sub_1fa934
L1fae6c:
	mov	x0, x20
L1fae70:
	bl	imp_objc_release
L1fae74:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #1908736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1faeb0
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L1faeb0:
	bl	imp___stack_chk_fail

// @function 1faeb4   
sub_1faeb4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #1908736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2285568
	ldr	x0, [x8, #2656]
	adrp	x8, #2260992
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1faf78
	adrp	x8, #2260992
	ldr	x21, [x8, #3600]  // sel text
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #3
	b.lo	L1faf78
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1fb05c
L1faf78:
	subs	w20, w20, #1
	b.lt	L1fb04c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2265088
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2260992
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fb044
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
L1fafd0:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1fafdc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1faff4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1faff4:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_1faeb4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x0, L1fb054
	mov	x0, x23
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1fafdc
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1fafd0
L1fb044:
	mov	x0, x21
	bl	imp_objc_release
L1fb04c:
	mov	x23, #0
	b	L1fb05c
L1fb054:
	mov	x0, x21
	bl	imp_objc_release
L1fb05c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #1904640
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fb0a0
	mov	x0, x23
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L1fb0a0:
	bl	imp___stack_chk_fail

// @function 1fb0a4   
sub_1fb0a4:
	mov	x29, x29
	b	imp_objc_retainAutoreleasedReturnValue

// @function 1fb0ac   
sub_1fb0ac:
	sub	sp, sp, #240
	stp	d13, d12, [sp, #96]
	stp	d11, d10, [sp, #112]
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x27, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1fb358
	adrp	x28, #2281472
	ldr	x0, [x28, #2664]
	adrp	x8, #2256896
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2256896
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1fb26c
	adrp	x8, #2273280
	ldr	x20, [x8, #808]  // sel images
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x26, #2256896
	ldr	x23, [x26, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #2
	b.lo	L1fb26c
	str	x27, [sp, #8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #720]  // sel duration
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2281472
	ldr	x0, [x8, #2784]
	adrp	x8, #2256896
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1fb254
	mov	x27, #0
	adrp	x8, #2256896
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	x24, [x8, #3936]
	ldr	x25, [x26, #3520]
	adrp	x28, #2281472
	nop
	ldr	d9, #414928
L1fb1e4:
	ldr	x26, [x28, #2576]
	fcmp	d8, #0.0
	mov	v0.16b, v9.16b
	b.le	L1fb208
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	fdiv	d0, d8, d0
L1fb208:
	mov	x0, x26
	mov	x1, x22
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
	add	x27, x27, #1
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x23, x25
	cmp	x27, x0
	b.lo	L1fb1e4
L1fb254:
	ldr	x22, [sp, #8]
	cbz	x22, L1fb6a8
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	str	x0, [x22]
	b	L1fb6a8
L1fb26c:
	adrp	x0, #2134016  // str "animatedImageFrameCount"
	add	x0, x0, #3264
	bl	imp_NSSelectorFromString
	mov	x25, x0
	adrp	x0, #2134016  // str "frameCount"
	add	x0, x0, #3296
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x0, #2134016  // str "animatedImageFrameAtIndex:"
	add	x0, x0, #3328
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x0, #2134016  // str "frameAtIndex:"
	add	x0, x0, #3360
	bl	imp_NSSelectorFromString
	mov	x23, x0
	adrp	x0, #2134016  // str "animatedImageDurationAtIndex:"
	add	x0, x0, #3392
	bl	imp_NSSelectorFromString
	str	x0, [sp, #64]
	adrp	x8, #2256896
	ldr	x26, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L1fb31c
	mov	x0, x19
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fb31c
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L1fb358
	mov	x24, x0
	str	x26, [sp, #32]
	str	x27, [sp, #8]
	fmov	d8, xzr
	mov	w8, #1
	str	w8, [sp, #92]
	b	L1fb3ac
L1fb31c:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L1fb358
	mov	x0, x19
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fb358
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.hs	L1fb360
L1fb358:
	mov	x20, #0
	b	L1fb6b0
L1fb360:
	mov	x24, x0
	str	x27, [sp, #8]
	adrp	x8, #2260992
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2134016  // str "allFramesDuration"
	add	x2, x2, #3424
	mov	x0, x19
	str	x26, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	str	wzr, [sp, #92]
L1fb3ac:
	adrp	x26, #2281472
	ldr	x0, [x26, #2784]
	adrp	x8, #2256896
	ldr	x25, [x8, #3920]  // sel array
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	ldr	x0, [x26, #2784]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	cmp	x24, #600
	mov	w8, #600
	csel	x8, x24, x8, lo
	str	x8, [sp, #80]
	cbz	x8, L1fb664
	mov	x27, #0
	ldr	w8, [sp, #92]
	cmp	w8, #0
	csel	x8, x20, x23, ne
	str	x8, [sp, #72]
	adrp	x8, #2260992
	ldr	x20, [x8, #1664]  // sel valueForKey:
	nop
	ldr	x8, [x8, #648]
	str	x8, [sp, #56]
	adrp	x8, #2256896
	ldr	x9, [x8, #3936]  // sel addObject:
	ucvtf	d0, x24
	fdiv	d11, d8, d0
	nop
	ldr	x8, [x8, #2744]
	stp	x8, x9, [sp, #16]
	adrp	x8, #1126400
	ldr	d12, [x8, #1136]
	nop
	ldr	d13, #414308
	ldr	x25, [sp, #24]
L1fb454:
	bl	imp_objc_autoreleasePoolPush
	mov	x23, x0
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x28, #2664]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x26, xzr, ne
	bl	imp_objc_retain
	mov	x24, x0
	fmov	d9, xzr
	ldr	w8, [sp, #92]
	cbz	w8, L1fb4d8
	mov	x0, x19
	ldr	x1, [sp, #32]
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	cbz	w0, L1fb4d8
	mov	x0, x19
	ldr	x1, [sp, #64]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
L1fb4d8:
	cbz	x26, L1fb57c
	cbnz	x24, L1fb57c
	mov	x0, x26
	mov	x1, x20
	adrp	x2, #2068480  // str "image"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L1fb500:
	mov	x0, x26
	mov	x1, x20
	adrp	x2, #2093056  // str "duration"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x28
	bl	imp_objc_release
	mov	v9.16b, v10.16b
L1fb538:
	fcmp	d9, #0.0
	b.hi	L1fb578
	mov	x0, x26
	mov	x1, x20
	adrp	x2, #2134016  // str "delay"
	add	x2, x2, #3456
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x28
	bl	imp_objc_release
	mov	v9.16b, v10.16b
L1fb578:
	adrp	x28, #2281472
L1fb57c:
	ldr	x0, [x28, #2664]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1fb5f8
	ldr	x0, [sp, #48]
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	fcmp	d9, d12
	fcsel	d0, d9, d13, gt
	fcmp	d8, #0.0
	adrp	x8, #2281472
	ldr	x0, [x8, #2576]
	fccmp	d9, d12, #0, gt
	fcsel	d0, d0, d11, gt
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #40]
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	adrp	x28, #2281472
	bl	imp_objc_release
L1fb5f8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_autoreleasePoolPop
	add	x27, x27, #1
	ldr	x8, [sp, #80]
	cmp	x8, x27
	b.ne	L1fb454
	b	L1fb664
	cmp	w1, #1
	b.ne	L1fb708
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1fb578
	cmp	w1, #1
	b.ne	L1fb708
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x24, #0
	b	L1fb500
	cmp	w1, #1
	b.ne	L1fb708
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1fb538
L1fb664:
	ldr	x20, [sp, #8]
	ldr	x22, [sp, #40]
	cbz	x20, L1fb67c
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	str	x0, [x20]
L1fb67c:
	adrp	x8, #2256896
	ldr	x1, [x8, #3520]  // sel count
	ldr	x21, [sp, #48]
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	csel	x0, x21, xzr, hi
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
L1fb6a8:
	mov	x0, x21
	bl	imp_objc_release
L1fb6b0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	ldp	d11, d10, [sp, #112]
	ldp	d13, d12, [sp, #96]
	add	sp, sp, #240
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L1fb708
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	str	wzr, [sp, #92]
	fmov	d8, xzr
	adrp	x28, #2281472
	b	L1fb3ac
L1fb708:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1fb710   
sub_1fb710:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x22, #1904640
	ldr	x22, [x22, #768]
	str	x22, [sp, #104]
	nop
	ldr	d8, #413420
	str	d8, [sp, #112]
	adr	x8, #388
	nop
	adrp	x9, #1978368
	add	x9, x9, #224
	stp	x8, x9, [sp, #120]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #136]
	str	x22, [sp, #56]
	adr	x8, #492
	nop
	str	d8, [sp, #64]
	adrp	x9, #1990656
	add	x9, x9, #3760
	stp	x8, x9, [sp, #72]
	strb	w21, [sp, #96]
	add	x0, sp, #104
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #88]
	adrp	x8, #2273280
	ldr	x1, [x8, #1008]  // sel isFileURL
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1fb834
	mov	w0, #25
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #8380
	nop
	adrp	x9, #1904640
	add	x9, x9, #2560
	stp	x8, x9, [sp, #24]
	add	x0, sp, #56
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	add	x1, sp, #8
	mov	x0, x23
	bl	imp_dispatch_async
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	b	L1fb890
L1fb834:
	adrp	x8, #2281472
	ldr	x0, [x8, #2800]
	adrp	x8, #2256896
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2256896
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x22, sp, #56
	add	x3, sp, #56
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2256896
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
L1fb890:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #224
	ret

// @function 1fb8e0   
sub_1fb8e0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	adrp	x8, #1904640
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #412988
	adr	x8, #80
	nop
	str	d0, [sp, #8]
	adrp	x9, #1974272
	add	x9, x9, #848
	stp	x8, x9, [sp, #16]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x0, #1904640
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1fb958   
sub_1fb958:
	ldr	x8, [x0, #32]
	ldrb	w1, [x0, #40]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1fb96c   
sub_1fb96c:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #592
	mov	x19, x3
	mov	x20, x2
	str	x0, [sp, #88]
	adrp	x8, #1904640
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	bl	imp_objc_autoreleasePoolPush
	str	x0, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2256896
	ldr	x19, [x8, #2944]  // sel length
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.hs	L1fba08
	mov	w21, #0
	b	L1fba50
L1fba08:
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	adrp	x8, #2269184
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	ldr	w8, [x0, #4]
	mov	w9, #29798
	movk	w9, #28793, lsl #16
	cmp	w8, w9
	b.eq	L1fba4c
	ldr	w8, [x0]
	mov	w9, #18759
	movk	w9, #14406, lsl #16
	cmp	w8, w9
	mov	w8, #2
	cinc	w21, w8, ne
	b	L1fba50
L1fba4c:
	mov	w21, #1
L1fba50:
	add	x23, sp, #288
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2281472
	ldr	x20, [x8, #2560]
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x19, [sp, #88]
	ldrb	w8, [x19, #40]
	adrp	x9, #2093056  // str "video"
	add	x9, x9, #1248
	adrp	x10, #2056192  // str "gif"
	add	x10, x10, #1312
	cmp	w8, #0
	csel	x8, x10, x9, eq
	adrp	x9, #2256896
	ldr	x22, [x9, #2712]  // sel log:
	stp	x21, x8, [sp, #8]
	str	x0, [sp]
	adrp	x2, #2134016  // str "sticker save: %lu bytes, kind %d, as %@"
	add	x2, x2, #3488
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	w21, #2
	str	x27, [sp, #96]
	b.eq	L1fbb30
	cmp	w21, #1
	b.eq	L1fbae0
	cbnz	w21, L1fbb38
	ldr	x0, [x19, #32]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
	b	L1fc85c
L1fbae0:
	adrp	x0, #2056192  // str "mp4"
	add	x0, x0, #1344
	bl	sub_1fc8c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2260992
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x27
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fc094
	ldrb	w8, [x19, #40]
	cbz	w8, L1fc334
	ldr	x2, [x19, #32]
	mov	x0, x24
	mov	w1, #1
	bl	sub_1fc9a8
	b	L1fc854
L1fbb30:
	ldrb	w8, [x19, #40]
	cbz	w8, L1fc0f0
L1fbb38:
	str	x22, [sp, #24]
	mov	x0, x27
	mov	x1, #0
	bl	imp_CGImageSourceCreateWithData
	cbz	x0, L1fbec0
	mov	x21, x0
	bl	imp_CGImageSourceGetCount
	cmp	x0, #600
	mov	w8, #600
	csel	x22, x0, x8, lo
	adrp	x20, #2281472
	ldr	x0, [x20, #2784]
	adrp	x8, #2256896
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x20, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	cbz	x22, L1fbea4
	mov	x24, #0
	adrp	x8, #2265088
	ldr	x8, [x8, #680]  // sel imageWithCGImage:
	str	x8, [sp, #136]
	adrp	x8, #2256896
	ldr	x26, [x8, #3936]  // sel addObject:
	adrp	x8, #1904640
	ldr	x8, [x8, #1048]
	ldr	x8, [x8]
	str	x8, [sp, #128]
	adrp	x8, #1904640
	ldr	x8, [x8, #1064]
	ldr	x9, [x8]
	adrp	x8, #2256896
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x8, x9, [sp, #112]
	adrp	x8, #2256896
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #160]
	adrp	x8, #2256896
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	str	x8, [sp, #104]
	nop
	ldr	d9, #412540
	adrp	x8, #1126400
	ldr	d10, [x8, #1136]
	stp	x21, x25, [sp, #72]
	stp	x26, x22, [sp, #56]
L1fbc10:
	mov	x0, x21
	mov	x1, x24
	mov	x2, #0
	bl	imp_CGImageSourceCreateImageAtIndex
	cbz	x0, L1fbe98
	mov	x19, x0
	adrp	x8, #2281472
	ldr	x0, [x8, #2664]
	ldr	x1, [sp, #136]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_CGImageRelease
	mov	x0, x21
	mov	x1, x24
	mov	x2, #0
	bl	imp_CGImageSourceCopyPropertiesAtIndex
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [x23, #32]
	ldr	x9, [sp, #128]
	ldp	x1, x8, [sp, #112]
	stp	x9, x8, [sp, #416]
	adrp	x8, #2093056  // str "{WebP}"
	add	x8, x8, #992
	str	x8, [sp, #432]
	adrp	x8, #2281472
	ldr	x0, [x8, #2592]
	add	x2, sp, #416
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #288
	add	x3, sp, #440
	str	x0, [sp, #176]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	v8.16b, v9.16b
	cbz	x0, L1fbe50
	str	x24, [sp, #152]
	ldr	x8, [sp, #304]
	ldr	x21, [x8]
L1fbce8:
	mov	x22, #0
	adrp	x8, #2260992
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2256896
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x8, #2260992
	ldr	x8, [x8, #648]  // sel doubleValue
	str	x8, [sp, #168]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1fbd18:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1fbd30
	ldr	x0, [sp, #176]
	bl	imp_objc_enumerationMutation
L1fbd30:
	ldr	x8, [sp, #296]
	ldr	x2, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	adrp	x2, #2093056  // str "UnclampedDelayTime"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L1fbd7c
	mov	x0, x28
	bl	imp_objc_retain
	b	L1fbd98
L1fbd7c:
	mov	x0, x26
	mov	x1, x25
	adrp	x2, #2093056  // str "DelayTime"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1fbd98:
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2281472
	ldr	x0, [x8, #2576]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1fbddc
	mov	x0, x24
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.gt	L1fbe1c
L1fbddc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x20, x22
	b.ne	L1fbd18
	add	x2, sp, #288
	add	x3, sp, #440
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1fbce8
	mov	v8.16b, v9.16b
	b	L1fbe3c
L1fbe1c:
	mov	x0, x24
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1fbe3c:
	ldr	x27, [sp, #96]
	ldp	x21, x25, [sp, #72]
	add	x23, sp, #288
	ldp	x26, x22, [sp, #56]
	ldr	x24, [sp, #152]
L1fbe50:
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	adrp	x8, #2281472
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #104]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #144]
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1fbe98:
	add	x24, x24, #1
	cmp	x24, x22
	b.ne	L1fbc10
L1fbea4:
	mov	x0, x21
	bl	imp_CFRelease
	ldr	x0, [sp, #144]
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	bl	imp_objc_release
	b	L1fbec8
L1fbec0:
	mov	x19, #0
	mov	x25, #0
L1fbec8:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2256896
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	L1fc1b0
	str	xzr, [sp, #224]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #176]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	adrp	x8, #2134016  // str "BDImage"
	add	x8, x8, #3680
	stp	q0, q0, [x23, #32]
	adrp	x9, #2134016  // str "YYImage"
	add	x9, x9, #3712
	adrp	x10, #2134016  // str "SDAnimatedImage"
	add	x10, x10, #3744
	stp	x8, x9, [sp, #416]
	str	x10, [sp, #432]
	adrp	x8, #2281472
	ldr	x0, [x8, #2592]
	adrp	x8, #2256896
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #416
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2256896
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	add	x3, sp, #440
	str	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fc13c
	mov	x19, x22
	str	x26, [sp, #160]
	str	x25, [sp, #80]
	ldr	x8, [sp, #304]
	ldr	x26, [x8]
L1fbf88:
	mov	x21, #0
	adrp	x8, #2256896
	ldr	x22, [x8, #3968]  // sel imageWithData:
	nop
	ldr	x23, [x8, #2832]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1fbfa4:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1fbfbc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1fbfbc:
	ldr	x8, [sp, #296]
	ldr	x25, [x8, x21, lsl #3]
	mov	x0, x25
	bl	imp_NSClassFromString
	cbz	x0, L1fc038
	mov	x24, x0
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L1fc038
	mov	x0, x24
	mov	x1, x22
	ldr	x2, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
L1fc000:
	add	x1, sp, #224
	mov	x0, x28
	bl	sub_1fb0ac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	L1fc0a8
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1fc038:
	add	x21, x21, #1
	cmp	x27, x21
	b.ne	L1fbfa4
	b	L1fc060
	cmp	w1, #1
	b.ne	L1fc8c0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x28, #0
	b	L1fc000
L1fc060:
	add	x2, sp, #288
	add	x3, sp, #440
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1fbf88
	mov	x24, #0
	ldr	x27, [sp, #96]
	ldr	x25, [sp, #80]
	ldr	x26, [sp, #160]
	mov	x22, x19
	b	L1fc140
L1fc094:
	ldr	x0, [x19, #32]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
	b	L1fc854
L1fc0a8:
	adrp	x8, #2277376
	ldr	x21, [x8, #2560]
	mov	x0, x24
	mov	x22, x19
	mov	x1, x19
	bl	imp_objc_msgSend
	stp	x0, x25, [sp]
	adrp	x2, #2129920  // str "sticker save: %lu frames via %@"
	add	x2, x2, #3776
	mov	x0, x21
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x27, [sp, #96]
	ldr	x25, [sp, #80]
	ldr	x26, [sp, #160]
	b	L1fc140
L1fc0f0:
	adrp	x0, #2052096  // str "gif"
	add	x0, x0, #1312
	bl	sub_1fc8c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2256896
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x27
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fc378
	ldr	x8, [sp, #88]
	ldr	x2, [x8, #32]
	mov	x0, x19
	mov	w1, #0
	bl	sub_1fc9a8
	b	L1fc38c
L1fc13c:
	mov	x24, #0
L1fc140:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L1fc1a0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x25, x20
	mov	x26, x21
L1fc1a0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1fc1b0:
	adrp	x8, #2277376
	ldr	x19, [x8, #2560]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x0, [sp]
	adrp	x2, #2129920  // str "sticker save: %lu frames in the file"
	add	x2, x2, #3520
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	L1fc264
	adrp	x8, #2277376
	ldr	x0, [x8, #2664]
	adrp	x8, #2252800
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1fc2f4
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	ldr	w8, [x0]
	mov	w9, #20617
	movk	w9, #18254, lsl #16
	cmp	w8, w9
	cset	w22, ne
	ldrb	w8, [x0]
	cmp	w8, #255
	b.eq	L1fc30c
	adrp	x0, #2048000  // str "png"
	add	x0, x0, #4032
	bl	sub_1fc8c8
	mov	x29, x29
	b	L1fc3a4
L1fc264:
	ldr	x10, [sp, #88]
	ldrb	w8, [x10, #40]
	cbz	w8, L1fc2c0
	adrp	x8, #1900544
	ldr	x8, [x8, #768]
	str	x8, [sp, #184]
	nop
	ldr	d0, #410560
	adr	x8, #5624
	nop
	str	d0, [sp, #192]
	adrp	x9, #1970176
	add	x9, x9, #3328
	stp	x8, x9, [sp, #200]
	ldr	x0, [x10, #32]
	bl	imp_objc_retain
	str	x0, [sp, #216]
	add	x2, sp, #184
	mov	x0, x25
	mov	x1, x26
	bl	sub_1fce1c
	ldr	x19, [sp, #216]
	b	L1fc49c
L1fc2c0:
	mov	x0, x25
	mov	x1, x26
	bl	sub_1fca7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1fc2f4
	ldr	x8, [sp, #88]
	ldr	x2, [x8, #32]
	mov	x0, x19
	mov	w1, #0
	bl	sub_1fc9a8
	b	L1fc49c
L1fc2f4:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, #32]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
	b	L1fc49c
L1fc30c:
	ldrb	w8, [x0, #1]
	cmp	w8, #216
	b.ne	L1fc394
	adrp	x0, #2052096  // str "jpg"
	add	x0, x0, #32
	bl	sub_1fc8c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1fc3c4
L1fc334:
	adrp	x8, #2277376
	ldr	x0, [x8, #3984]
	adrp	x8, #2265088
	ldr	x1, [x8, #2896]  // sel URLAssetWithURL:options:
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1fc4b4
	adrp	x8, #2260992
	ldr	x1, [x8, #720]  // sel duration
	add	x8, sp, #440
	mov	x0, x25
	bl	imp_objc_msgSend
	b	L1fc4bc
L1fc378:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, #32]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
L1fc38c:
	mov	x0, x19
	b	L1fc858
L1fc394:
	adrp	x0, #2048000  // str "png"
	add	x0, x0, #4032
	bl	sub_1fc8c8
	mov	x29, x29
L1fc3a4:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	w22, L1fc3c4
	mov	x0, x19
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1fc3cc
L1fc3c4:
	mov	x0, x21
	bl	imp_objc_retain
L1fc3cc:
	mov	x21, x0
	cbz	x0, L1fc478
	adrp	x8, #2256896
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x21
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fc478
	adrp	x8, #2277376
	ldr	x22, [x8, #2560]
	adrp	x8, #2256896
	ldr	x23, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2256896
	ldr	x24, [x8, #1968]  // sel scale
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d9, d8, d0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d0, d8, d0
	stp	d9, d0, [sp]
	adrp	x2, #2129920  // str "sticker save: a still, %.0fx%.0f, as a photo"
	add	x2, x2, #3552
	mov	x0, x22
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #88]
	ldr	x2, [x8, #32]
	mov	x0, x20
	mov	w1, #0
	bl	sub_1fc9a8
	b	L1fc48c
L1fc478:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, #32]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
L1fc48c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1fc49c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	b	L1fc858
L1fc4b4:
	stp	xzr, xzr, [sp, #440]
	str	xzr, [sp, #456]
L1fc4bc:
	add	x0, sp, #440
	bl	imp_CMTimeGetSeconds
	fmov	d1, #10.00000000
	fmin	d9, d0, d1
	fcmp	d9, #0.0
	b.le	L1fc7d0
	adrp	x8, #2281472
	ldr	x0, [x8, #856]
	adrp	x8, #2277376
	ldr	x1, [x8, #688]  // sel assetImageGeneratorWithAsset:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #696]  // sel setAppliesPreferredTrackTransform:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2277376
	ldr	x1, [x8, #704]  // sel setMaximumSize:
	mov	x8, #4647151865492930560
	fmov	d0, x8
	mov	x0, x26
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	nop
	ldr	d0, #412344
	add	x8, sp, #288
	mov	w0, #600
	bl	imp_CMTimeMakeWithSeconds
	ldr	q0, [sp, #288]
	str	q0, [x23, #128]
	ldr	x8, [sp, #304]
	str	x8, [sp, #432]
	adrp	x8, #2277376
	ldr	x1, [x8, #712]  // sel setRequestedTimeToleranceAfter:
	add	x2, sp, #416
	mov	x0, x26
	bl	imp_objc_msgSend
	ldr	q0, [sp, #288]
	str	q0, [sp, #256]
	ldr	x8, [sp, #304]
	str	x8, [sp, #272]
	adrp	x8, #2277376
	ldr	x1, [x8, #720]  // sel setRequestedTimeToleranceBefore:
	add	x2, sp, #256
	mov	x0, x26
	bl	imp_objc_msgSend
	fmov	d8, #15.00000000
	fmul	d0, d9, d8
	fcvtzu	x8, d0
	cmp	x8, #1
	csinc	x20, x8, xzr, hi
	adrp	x0, #2052096  // str "gif"
	add	x0, x0, #1312
	bl	sub_1fc8c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1900544
	ldr	x8, [x8, #744]
	ldr	x0, [x8]
	adrp	x8, #2277376
	ldr	x1, [x8, #728]  // sel identifier
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x20
	mov	x3, #0
	bl	imp_CGImageDestinationCreateWithURL
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L1fc7d8
	str	x23, [sp, #176]
	adrp	x8, #1900544
	ldr	x8, [x8, #1048]
	ldr	x19, [x8]
	str	x19, [sp, #400]
	adrp	x8, #1900544
	ldr	x8, [x8, #1056]
	ldr	x8, [x8]
	str	x8, [sp, #384]
	adrp	x8, #2277376
	ldr	x0, [x8, #2576]
	adrp	x8, #2252800
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #392]
	adrp	x28, #2277376
	ldr	x0, [x28, #2584]
	adrp	x8, #2252800
	ldr	x22, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #392
	add	x3, sp, #384
	mov	x1, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #408]
	ldr	x0, [x28, #2584]
	add	x2, sp, #408
	add	x3, sp, #400
	mov	x1, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_CGImageDestinationSetProperties
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1900544
	ldr	x8, [x8, #1040]
	str	x19, [sp, #368]
	ldr	x8, [x8]
	str	x8, [sp, #352]
	adrp	x8, #2277376
	ldr	x0, [x8, #2576]
	adrp	x8, #2252800
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1122304
	ldr	d0, [x8, #1144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #360]
	ldr	x0, [x28, #2584]
	add	x2, sp, #360
	add	x3, sp, #352
	mov	x1, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #376]
	ldr	x0, [x28, #2584]
	add	x2, sp, #376
	add	x3, sp, #368
	mov	x1, x22
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x28, #0
	mov	x19, #0
	adrp	x8, #2277376
	ldr	x23, [x8, #736]  // sel copyCGImageAtTime:actualTime:error:
L1fc754:
	ucvtf	d0, x28
	fdiv	d0, d0, d8
	add	x8, sp, #232
	mov	w0, #600
	bl	imp_CMTimeMakeWithSeconds
	add	x2, sp, #232
	mov	x0, x26
	mov	x1, x23
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	cbz	x0, L1fc7a4
	mov	x27, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	imp_CGImageDestinationAddImage
	mov	x0, x27
	bl	imp_CGImageRelease
	add	x19, x19, #1
L1fc7a4:
	add	x28, x28, #1
	cmp	x20, x28
	b.ne	L1fc754
	cbz	x19, L1fc7e0
	mov	x0, x21
	bl	imp_CGImageDestinationFinalize
	cmp	w0, #0
	ldr	x23, [sp, #176]
	csel	x20, x23, xzr, ne
	ldr	x27, [sp, #96]
	b	L1fc7ec
L1fc7d0:
	mov	x20, #0
	b	L1fc81c
L1fc7d8:
	mov	x20, #0
	b	L1fc80c
L1fc7e0:
	mov	x20, #0
	ldr	x27, [sp, #96]
	ldr	x23, [sp, #176]
L1fc7ec:
	mov	x0, x21
	bl	imp_CFRelease
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x19, [sp, #88]
L1fc80c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1fc81c:
	mov	x0, x25
	bl	imp_objc_release
	cbz	x20, L1fc83c
	ldr	x2, [x19, #32]
	mov	x0, x20
	mov	w1, #0
	bl	sub_1fc9a8
	b	L1fc84c
L1fc83c:
	ldr	x0, [x19, #32]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
L1fc84c:
	mov	x0, x20
	bl	imp_objc_release
L1fc854:
	mov	x0, x24
L1fc858:
	bl	imp_objc_release
L1fc85c:
	ldr	x0, [sp, #32]
	bl	imp_objc_autoreleasePoolPop
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-136]
	adrp	x9, #1900544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fc8bc
	add	sp, sp, #592
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1fc8bc:
	bl	imp___stack_chk_fail
L1fc8c0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1fc8c8   
sub_1fc8c8:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2277376
	ldr	x20, [x8, #2792]
	bl	imp_objc_retain
	mov	x21, x0
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2277376
	ldr	x22, [x8, #2632]
	bl	imp_arc4random
	adrp	x8, #2256896
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x0, x21, [sp]
	adrp	x2, #2129920  // str "sticker-%u.%@"
	add	x2, x2, #3616
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2252800
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2265088
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 1fc9a8   
sub_1fc9a8:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2277376
	ldr	x22, [x8, #3968]
	adrp	x8, #1900544
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #408656
	str	d0, [sp, #16]
	adr	x8, #4748
	nop
	adrp	x9, #1986560
	add	x9, x9, #3904
	stp	x8, x9, [sp, #24]
	strb	w20, [sp, #56]
	stp	x0, x21, [sp, #40]
	adrp	x8, #2265088
	ldr	x20, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x3, sp, #8
	mov	x0, x22
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 1fca7c   
sub_1fca7c:
	sub	sp, sp, #256
	stp	d9, d8, [sp, #144]
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x20, x1
	adrp	x8, #1900544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x8, #2252800
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1fcdb4
	adrp	x0, #2052096  // str "gif"
	add	x0, x0, #1312
	bl	sub_1fc8c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1900544
	ldr	x8, [x8, #744]
	ldr	x0, [x8]
	adrp	x8, #2277376
	ldr	x1, [x8, #728]  // sel identifier
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	mov	x3, #0
	bl	imp_CGImageDestinationCreateWithURL
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, L1fcdbc
	str	x20, [sp]
	adrp	x8, #1900544
	ldr	x8, [x8, #1048]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	str	x8, [sp, #112]
	adrp	x8, #1900544
	ldr	x8, [x8, #1056]
	ldr	x8, [x8]
	str	x8, [sp, #96]
	adrp	x8, #2277376
	ldr	x0, [x8, #2576]
	adrp	x8, #2252800
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #104]
	adrp	x20, #2277376
	ldr	x0, [x20, #2584]
	adrp	x8, #2252800
	ldr	x24, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #104
	add	x3, sp, #96
	mov	x1, x24
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #120]
	ldr	x0, [x20, #2584]
	add	x2, sp, #120
	add	x3, sp, #112
	mov	x1, x24
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x1, x0
	str	x23, [sp, #48]
	mov	x0, x23
	bl	imp_CGImageDestinationSetProperties
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1fcd84
	mov	x25, #0
	adrp	x8, #2252800
	ldr	x26, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2256896
	ldr	x8, [x8, #648]  // sel doubleValue
	str	x8, [sp, #8]
	adrp	x8, #2256896
	adrp	x9, #1900544
	ldr	x9, [x9, #1040]
	ldr	x10, [x8, #2136]
	ldr	x8, [x9]
	stp	x8, x10, [sp, #24]
	adrp	x8, #2252800
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	str	x8, [sp, #16]
	nop
	ldr	d9, #408352
	adrp	x21, #2277376
L1fcc60:
	ldr	x0, [sp, #56]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v9.16b
	cmp	x25, x0
	b.hs	L1fcca8
	ldr	x0, [sp, #56]
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
L1fcca8:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x8, [sp, #40]
	str	x8, [sp, #80]
	ldp	x1, x8, [sp, #16]
	str	x8, [sp, #64]
	adrp	x8, #2277376
	ldr	x0, [x8, #2576]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #72]
	ldr	x0, [x21, #2584]
	add	x2, sp, #72
	add	x3, sp, #64
	mov	x1, x24
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #88]
	ldr	x0, [x21, #2584]
	add	x2, sp, #88
	add	x3, sp, #80
	mov	x1, x24
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #48]
	mov	x1, x23
	bl	imp_CGImageDestinationAddImage
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x25, x25, #1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.lo	L1fcc60
L1fcd84:
	ldr	x20, [sp, #48]
	mov	x0, x20
	bl	imp_CGImageDestinationFinalize
	mov	x21, x0
	mov	x0, x20
	bl	imp_CFRelease
	cmp	w21, #0
	ldr	x20, [sp]
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	b	L1fcdc0
L1fcdb4:
	mov	x21, #0
	b	L1fcdc8
L1fcdbc:
	mov	x21, #0
L1fcdc0:
	mov	x0, x20
	bl	imp_objc_release
L1fcdc8:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1900544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fce18
	mov	x0, x21
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #256
	b	imp_objc_autoreleaseReturnValue
L1fce18:
	bl	imp___stack_chk_fail

// @function 1fce1c   
sub_1fce1c:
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
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #1900544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2252800
	ldr	x21, [x8, #3520]  // sel count
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1fd1b4
	adrp	x8, #2252800
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2256896
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, d9
	fcsel	d10, d9, d8, mi
	adrp	x0, #2052096  // str "mp4"
	add	x0, x0, #1344
	bl	sub_1fc8c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2281472
	ldr	x0, [x8, #864]
	adrp	x8, #1900544
	ldr	x8, [x8, #16]
	ldr	x3, [x8]
	str	xzr, [sp, #336]
	adrp	x8, #2277376
	ldr	x1, [x8, #744]  // sel assetWriterWithURL:fileType:error:
	add	x4, sp, #336
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #336]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x23, L1fd1c8
	str	x21, [sp, #152]
	stp	x19, x20, [sp, #24]
	adrp	x8, #1122304
	ldr	d0, [x8, #1152]
	fdiv	d0, d0, d10
	fmov	d1, #1.00000000
	fmin	d0, d0, d1
	fmul	d1, d8, d0
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	frintm	d1, d1
	fadd	d1, d1, d1
	fmov	d3, #16.00000000
	fmaxnm	d8, d1, d3
	fmul	d0, d9, d0
	fmul	d0, d0, d2
	frintm	d0, d0
	fadd	d0, d0, d0
	fmaxnm	d9, d0, d3
	adrp	x8, #2281472
	adrp	x9, #1900544
	ldr	x9, [x9, #80]
	ldr	x21, [x8, #872]
	ldr	x20, [x9]
	adrp	x8, #1900544
	ldr	x8, [x8, #104]
	adrp	x9, #1900544
	ldr	x9, [x9, #112]
	ldr	x8, [x8]
	ldr	x9, [x9]
	stur	x9, [x29, #-192]
	adrp	x9, #1900544
	ldr	x9, [x9, #128]
	ldr	x9, [x9]
	stp	x8, x9, [x29, #-216]
	adrp	x24, #2277376
	ldr	x0, [x24, #2576]
	adrp	x8, #2252800
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-184]
	adrp	x8, #1900544
	ldr	x8, [x8, #120]
	ldr	x8, [x8]
	stur	x8, [x29, #-200]
	ldr	x0, [x24, #2576]
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x23, [sp, #40]
	mov	x23, x0
	stur	x0, [x29, #-176]
	adrp	x8, #2273280
	ldr	x0, [x8, #2584]
	adrp	x8, #2248704
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #192
	sub	x3, x29, #216
	str	x1, [sp, #144]
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2273280
	ldr	x1, [x8, #752]  // sel assetWriterInputWithMediaType:outputSettings:
	mov	x0, x21
	mov	x2, x20
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	ldr	x23, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2277376
	ldr	x0, [x8, #880]
	adrp	x8, #2273280
	ldr	x1, [x8, #760]  // sel assetWriterInputPixelBufferAdaptorWithAssetWriterInput:sourcePixelBufferAttributes:
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #2273280
	ldr	x1, [x8, #768]  // sel addInput:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #2273280
	ldr	x1, [x8, #776]  // sel startWriting
	mov	x0, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fd1dc
	add	x22, sp, #272
	adrp	x8, #2273280
	ldr	x1, [x8, #784]  // sel startSessionAtSourceTime:
	adrp	x8, #1896448
	ldr	x8, [x8, #1104]
	ldr	q0, [x8]
	str	q0, [x22, #240]
	ldr	x8, [x8, #16]
	stur	x8, [x29, #-224]
	sub	x2, x29, #240
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x20, [sp, #152]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2248704
	adrp	x23, #2273280
	adrp	x24, #2248704
	cmp	x0, #1
	b.ne	L1fd1f4
	ldr	x20, [x8, #3632]
	mov	x0, x25
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-256]
	mov	x0, x25
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-248]
	ldr	x0, [x23, #2592]
	ldr	x1, [x24, #2768]
	sub	x2, x29, #256
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldr	x20, [sp, #152]
	bl	imp_objc_release
	b	L1fd200
L1fd1b4:
	ldr	x8, [x28, #16]
	mov	x0, x28
	mov	x1, #0
	blr	x8
	b	L1fd81c
L1fd1c8:
	ldr	x8, [x28, #16]
	mov	x0, x28
	mov	x1, #0
	blr	x8
	b	L1fd804
L1fd1dc:
	ldr	x8, [x28, #16]
	mov	x0, x28
	mov	x1, #0
	blr	x8
	ldr	x20, [sp, #32]
	b	L1fd7f0
L1fd1f4:
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #136]
L1fd200:
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1fd290
	adrp	x21, #2273280
	ldr	x0, [x21, #2576]
	fmov	d10, #1.50000000
	mov	x1, x19
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #480]
	ldr	x0, [x21, #2576]
	mov	x1, x19
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #488]
	ldr	x0, [x23, #2592]
	ldr	x1, [x24, #2768]
	add	x2, sp, #480
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L1fd29c
L1fd290:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x19, x0
L1fd29c:
	movi	v0.16b, #0
	stp	q0, q0, [x22, #32]
	stp	q0, q0, [sp, #272]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2248704
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	add	x3, sp, #352
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x27, x25, [sp, #8]
	str	x28, [sp]
	cbz	x0, L1fd388
	mov	x21, x0
	ldr	x8, [sp, #288]
	ldr	x20, [x8]
	fmov	d10, xzr
L1fd2ec:
	mov	x23, #0
	adrp	x8, #2252800
	ldr	x22, [x8, #648]  // sel doubleValue
L1fd2f8:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1fd310
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1fd310:
	ldr	x8, [sp, #280]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x22
	bl	imp_objc_msgSend
	fadd	d10, d10, d0
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	L1fd2f8
	add	x2, sp, #272
	add	x3, sp, #352
	mov	x0, x24
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1fd2ec
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d10, #0.0
	ldr	x21, [sp, #152]
	b.le	L1fd3a0
	fmov	d0, #3.00000000
	fdiv	d0, d0, d10
	fcvtps	w8, d0
	cmp	w8, #10
	mov	w9, #10
	csel	w8, w8, w9, lt
	cmp	w8, #1
	csinc	w8, w8, wzr, gt
	b	L1fd3a4
L1fd388:
	mov	x0, x24
	bl	imp_objc_release
	mov	w8, #1
	str	w8, [sp, #48]
	ldr	x21, [sp, #152]
	b	L1fd3a8
L1fd3a0:
	mov	w8, #1
L1fd3a4:
	str	w8, [sp, #48]
L1fd3a8:
	ldr	x22, [sp, #136]
	mov	w10, #0
	adrp	x8, #2273280
	ldr	x8, [x8, #792]  // sel isReadyForMoreMediaData
	str	x8, [sp, #128]
	adrp	x8, #1896448
	ldr	x8, [x8, #1152]
	adrp	x9, #1896448
	ldr	x9, [x9, #1144]
	ldr	x11, [x8]
	ldr	x8, [x9]
	stp	x8, x11, [sp, #112]
	adrp	x8, #1896448
	ldr	x8, [x8, #1016]
	fcvtzu	x9, d8
	str	x9, [sp, #160]
	ldr	x8, [x8]
	str	x8, [sp, #104]
	fcvtzu	x19, d9
	fmov	d10, xzr
	nop
	ldr	d12, #406396
L1fd400:
	str	w10, [sp, #52]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1fd70c
	mov	x27, #0
	adrp	x8, #2248704
	ldr	x28, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x25, [x8, #2728]
	adrp	x8, #2252800
	ldr	x9, [x8, #104]  // sel whiteColor
	adrp	x8, #2248704
	ldr	x8, [x8, #3136]  // sel CGColor
	stp	x8, x9, [sp, #64]
	adrp	x8, #2252800
	ldr	x8, [x8, #2136]  // sel CGImage
	str	x8, [sp, #56]
	adrp	x8, #2273280
	ldr	x8, [x8, #800]  // sel appendPixelBuffer:withPresentationTime:
	str	x8, [sp, #96]
	adrp	x8, #2252800
	ldr	x8, [x8, #648]  // sel doubleValue
	str	x8, [sp, #80]
L1fd460:
	mov	x23, x24
	mov	x0, x26
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fd494
	adrp	x8, #2273280
	ldr	x21, [x8, #792]  // sel isReadyForMoreMediaData
L1fd47c:
	mov	w0, #2000
	bl	imp_usleep
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1fd47c
L1fd494:
	mov	x0, x22
	mov	x1, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x22, x0
	str	xzr, [sp, #344]
	ldr	x8, [sp, #120]
	stur	x8, [x29, #-168]
	adrp	x20, #2273280
	ldr	x0, [x20, #2576]
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-240]
	ldr	x8, [sp, #112]
	stur	x8, [x29, #-160]
	ldr	x0, [x20, #2576]
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-232]
	adrp	x8, #2273280
	ldr	x0, [x8, #2584]
	sub	x2, x29, #240
	sub	x3, x29, #168
	ldr	x1, [sp, #144]
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x5, sp, #344
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #160]
	mov	x2, x19
	mov	w3, #32
	mov	x4, x21
	bl	imp_CVPixelBufferCreate
	mov	x24, #0
	cbnz	w0, L1fd658
	ldr	x0, [sp, #344]
	mov	x1, #0
	bl	imp_CVPixelBufferLockBaseAddress
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	ldr	x0, [sp, #344]
	bl	imp_CVPixelBufferGetBaseAddress
	mov	x24, x0
	ldr	x0, [sp, #344]
	bl	imp_CVPixelBufferGetBytesPerRow
	mov	x4, x0
	mov	x0, x24
	ldr	x1, [sp, #160]
	mov	x2, x19
	mov	w3, #8
	mov	x5, x20
	mov	w6, #6
	bl	imp_CGBitmapContextCreate
	mov	x24, x0
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	cbz	x24, L1fd648
	adrp	x8, #2273280
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x24
	bl	imp_CGContextSetFillColorWithColor
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x24
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGContextFillRect
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x1, x0
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x24
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGContextDrawImage
	mov	x0, x24
	bl	imp_CGContextRelease
L1fd648:
	ldr	x0, [sp, #344]
	mov	x1, #0
	bl	imp_CVPixelBufferUnlockBaseAddress
	ldr	x24, [sp, #344]
L1fd658:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L1fd69c
	add	x8, sp, #248
	mov	v0.16b, v10.16b
	mov	w0, #600
	bl	imp_CMTimeMakeWithSeconds
	add	x3, sp, #248
	ldp	x0, x1, [sp, #88]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_CVPixelBufferRelease
L1fd69c:
	mov	x24, x23
	mov	x0, x23
	ldr	x21, [sp, #152]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v11.16b, v12.16b
	cmp	x27, x0
	ldr	x22, [sp, #136]
	b.hs	L1fd6f0
	mov	x0, x24
	mov	x1, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
L1fd6f0:
	fadd	d10, d10, d11
	add	x27, x27, #1
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.lo	L1fd460
L1fd70c:
	ldp	w8, w10, [sp, #48]
	add	w10, w10, #1
	cmp	w10, w8
	b.ne	L1fd400
	adrp	x8, #2273280
	ldr	x1, [x8, #808]  // sel markAsFinished
	mov	x0, x26
	bl	imp_objc_msgSend
	add	x8, sp, #224
	mov	v0.16b, v10.16b
	mov	w0, #600
	bl	imp_CMTimeMakeWithSeconds
	adrp	x8, #2273280
	ldr	x1, [x8, #816]  // sel endSessionAtSourceTime:
	add	x2, sp, #224
	ldr	x23, [sp, #40]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	ldr	x8, [x8, #768]
	str	x8, [sp, #168]
	nop
	ldr	d0, #405212
	str	d0, [sp, #176]
	adr	x8, #1776
	nop
	adrp	x9, #1970176
	add	x9, x9, #1288
	stp	x8, x9, [sp, #184]
	ldr	x28, [sp]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #200]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #208]
	ldr	x20, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #216]
	adrp	x8, #2273280
	ldr	x1, [x8, #824]  // sel finishWritingWithCompletionHandler:
	add	x2, sp, #168
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x27, x25, [sp, #8]
L1fd7f0:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x19, [sp, #24]
L1fd804:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1fd81c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-152]
	adrp	x9, #1896448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1fd878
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
L1fd878:
	bl	imp___stack_chk_fail

// @function 1fd87c   
sub_1fd87c:
	cbz	x1, L1fd890
	ldr	x2, [x0, #32]
	mov	x0, x1
	mov	w1, #1
	b	sub_1fc9a8
L1fd890:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	br	x2

// @function 1fd89c   
sub_1fd89c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2273280
	ldr	x8, [x8, #2888]
	ldp	x19, x2, [x0, #32]
	adrp	x9, #2256896
	ldr	x1, [x9, #352]  // sel dataWithContentsOfURL:
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	mov	x3, #0
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1fd8f8   
sub_1fd8f8:
	sub	sp, sp, #272
	stp	d9, d8, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x21, x3
	mov	x22, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x25, #1896448
	ldr	x25, [x25, #768]
	str	x25, [sp, #88]
	nop
	ldr	d8, #404720
	str	d8, [sp, #96]
	adr	x8, #416
	nop
	adrp	x9, #1970176
	add	x9, x9, #224
	stp	x8, x9, [sp, #104]
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #120]
	adrp	x8, #2248704
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.hi	L1fd9dc
	add	x22, sp, #88
	str	x25, [sp, #128]
	str	d8, [sp, #136]
	adr	x8, #464
	nop
	adrp	x9, #1966080
	add	x9, x9, #848
	stp	x8, x9, [sp, #144]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #160]
	strb	wzr, [sp, #168]
	adrp	x0, #1896448
	ldr	x0, [x0, #808]
	add	x1, sp, #128
	bl	imp_dispatch_async
	ldr	x0, [sp, #160]
	b	L1fdaac
L1fd9dc:
	adrp	x8, #2273280
	ldr	x24, [x8, #2560]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2048000  // str "gif"
	add	x8, x8, #1312
	adrp	x9, #2084864  // str "video"
	add	x9, x9, #1248
	cmp	w22, #0
	csel	x8, x9, x8, ne
	adrp	x9, #2248704
	ldr	x1, [x9, #2712]  // sel log:
	stp	x0, x8, [sp]
	adrp	x2, #2125824  // str "sticker save: %lu animated frames from the view, as %@"
	add	x2, x2, #3584
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	w0, #25
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x25, [sp, #24]
	adr	x8, #324
	nop
	str	d8, [sp, #32]
	adrp	x9, #1982464
	add	x9, x9, #3808
	stp	x8, x9, [sp, #40]
	strb	w22, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #64]
	add	x0, sp, #88
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #72]
	add	x1, sp, #24
	mov	x0, x23
	bl	imp_dispatch_async
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
L1fdaac:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #272
	ret

// @function 1fdaf8   
sub_1fdaf8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	adrp	x8, #1896448
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #404260
	adr	x8, #80
	nop
	str	d0, [sp, #8]
	adrp	x9, #1966080
	add	x9, x9, #848
	stp	x8, x9, [sp, #16]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x0, #1896448
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1fdb70   
sub_1fdb70:
	ldr	x8, [x0, #32]
	ldrb	w1, [x0, #40]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1fdb84   
sub_1fdb84:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	bl	imp_objc_autoreleasePoolPush
	mov	x19, x0
	ldrb	w8, [x20, #56]
	ldp	x21, x22, [x20, #32]
	cbz	w8, L1fdc00
	adrp	x8, #1896448
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #404096
	adr	x8, #160
	nop
	str	d0, [sp, #16]
	adrp	x9, #1966080
	add	x9, x9, #3328
	stp	x8, x9, [sp, #24]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x2, sp, #8
	mov	x0, x21
	mov	x1, x22
	bl	sub_1fce1c
	ldr	x0, [sp, #40]
	b	L1fdc44
L1fdc00:
	mov	x0, x21
	mov	x1, x22
	bl	sub_1fca7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1fdc30
	ldr	x2, [x20, #48]
	mov	x0, x21
	mov	w1, #0
	bl	sub_1fc9a8
	b	L1fdc40
L1fdc30:
	ldr	x0, [x20, #48]
	ldr	x8, [x0, #16]
	mov	w1, #0
	blr	x8
L1fdc40:
	mov	x0, x21
L1fdc44:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_autoreleasePoolPop
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1fdc64   
sub_1fdc64:
	cbz	x1, L1fdc78
	ldr	x2, [x0, #32]
	mov	x0, x1
	mov	w1, #1
	b	sub_1fc9a8
L1fdc78:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	br	x2

// @function 1fdc84   
sub_1fdc84:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	sub	x8, x1, #3
	cmp	x8, #2
	b.lo	L1fdcd0
	ldr	x0, [x19, #32]
	ldr	x2, [x0, #16]
	mov	w1, #0
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	br	x2
L1fdcd0:
	adrp	x8, #2273280
	ldr	x0, [x8, #3968]
	adrp	x8, #2260992
	ldr	x1, [x8, #2824]  // sel sharedPhotoLibrary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #1896448
	ldr	x21, [x21, #768]
	str	x21, [sp, #48]
	nop
	ldr	d8, #403776
	adr	x8, #156
	nop
	adrp	x9, #1896448
	add	x9, x9, #3824
	str	d8, [sp, #56]
	stp	x8, x9, [sp, #64]
	ldrb	w8, [x19, #48]
	strb	w8, [sp, #88]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	str	x21, [sp, #8]
	adr	x8, #208
	nop
	str	d8, [sp, #16]
	adrp	x9, #1982464
	add	x9, x9, #3856
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2260992
	ldr	x1, [x8, #2848]  // sel performChanges:completionHandler:
	add	x2, sp, #48
	add	x3, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret

// @function 1fdda0   
sub_1fdda0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2273280
	ldr	x0, [x8, #3992]
	adrp	x8, #2265088
	ldr	x1, [x8, #936]  // sel creationRequestForAsset
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldrb	w8, [x19, #40]
	cmp	w8, #0
	mov	w8, #1
	cinc	x2, x8, ne
	ldr	x3, [x19, #32]
	adrp	x8, #2273280
	ldr	x1, [x8, #680]  // sel addResourceWithType:fileURL:options:
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1fde04   
sub_1fde04:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	tbnz	w1, #0, L1fde40
	adrp	x8, #2273280
	ldr	x0, [x8, #2560]
	adrp	x8, #2248704
	ldr	x1, [x8, #2712]  // sel log:
	str	x2, [sp]
	adrp	x2, #2125824  // str "sticker save: %@"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
L1fde40:
	ldr	x0, [x20, #32]
	ldr	x2, [x0, #16]
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	br	x2

// @function 1fde5c   
sub_1fde5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	ldp	x19, x0, [x0, #32]
	adrp	x8, #2260992
	ldr	x1, [x8, #1872]  // sel status
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1fde8c
	ldr	x1, [x20, #48]
	b	L1fde90
L1fde8c:
	mov	x1, #0
L1fde90:
	ldr	x2, [x19, #16]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 1fded4   
sub_1fded4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbnz	w0, #0, L1fdf20
	adrp	x0, #1736704
	add	x0, x0, #1481
	bl	imp_objc_getClass
	cbz	x0, L1fdf20
	adrp	x0, #1736704
	add	x0, x0, #1481
	bl	imp_objc_getClass
	adrp	x8, #2252800
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #32
	nop
	adrp	x3, #4501504
	add	x3, x3, #3264
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx
L1fdf20:
	ldp	x29, x30, [sp], #16
	ret

// @function 1fdf28   
sub_1fdf28:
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
	adrp	x8, #4501504
	ldr	x8, [x8, #3264]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2273280
	ldr	x0, [x8, #2568]
	adrp	x8, #2248704
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1990656  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w20, #0, L1fe600
	adrp	x1, #2125824  // str "shareBtn"
	add	x1, x1, #3808
	mov	x0, x27
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x1, #2125824  // str "favBtn"
	add	x1, x1, #3840
	mov	x0, x27
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2273280
	ldr	x0, [x8, #2744]
	adrp	x8, #2248704
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x28
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	adrp	x8, #2248704
	str	x19, [sp, #136]
	cbz	w0, L1fe03c
	ldr	x1, [x8, #1408]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	b	L1fe040
L1fe03c:
	str	xzr, [sp, #144]
L1fe040:
	adrp	x8, #2289664
	ldr	x1, [x8, #4000]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1fe2e4
L1fe060:
	adrp	x0, #2105344  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3936
	bl	sub_38ac0
	str	x19, [sp, #80]
	str	x28, [sp, #48]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #2269184
	ldr	x20, [x8, #2784]
	adrp	x8, #2244608
	ldr	x1, [x8, #3176]  // sel view
	str	x27, [sp, #72]
	mov	x0, x27
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w27, #0
	adrp	x8, #2244608
	ldr	x21, [x8, #3520]  // sel count
	nop
	ldr	x20, [x8, #3560]
	adrp	x8, #2248704
	ldr	x25, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x19, [x8, #1464]
	adrp	x8, #2244608
	ldr	x9, [x8, #3600]  // sel text
	nop
	ldr	x8, [x8, #3512]
	stp	x8, x9, [sp, #88]
	adrp	x8, #2248704
	ldr	x8, [x8, #1304]  // sel subviews
	str	x8, [sp, #112]
	adrp	x8, #2248704
	ldr	x26, [x8, #1504]  // sel addObjectsFromArray:
	nop
	ldr	x8, [x8, #1408]
	str	x8, [sp, #64]
	adrp	x8, #2244608
	ldr	x9, [x8, #3008]  // sel bounds
	nop
	ldr	x8, [x8, #3160]
	stp	x8, x9, [sp, #32]
L1fe140:
	ldr	x22, [sp, #136]
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w27, #399
	b.hi	L1fe2c0
	cbz	x0, L1fe2c0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #144]
	cmp	x8, x23
	b.eq	L1fe2b0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fe2b0
	adrp	x8, #2269184
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	w0, L1fe270
	mov	x0, x23
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #88]
	ldr	x2, [sp, #104]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L1fe270
	mov	x0, x23
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1fe2a8
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x24, x0
	b.eq	L1fe2a0
	mov	x22, x0
	mov	x0, x24
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d8, d0
	b.pl	L1fe2a8
	mov	x0, x24
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1fe2a8
L1fe270:
	mov	x0, x23
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	b	L1fe2ac
L1fe2a0:
	mov	x0, x24
	bl	imp_objc_release
L1fe2a8:
	mov	x0, x24
L1fe2ac:
	bl	imp_objc_release
L1fe2b0:
	mov	x0, x23
	bl	imp_objc_release
	add	w27, w27, #1
	b	L1fe140
L1fe2c0:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x27, [sp, #72]
	ldr	x28, [sp, #48]
	b	L1fe5e8
L1fe2e4:
	adrp	x8, #4497408
	ldr	w9, [x8, #3272]
	add	w10, w9, #1
	str	w10, [x8, #3272]
	cmp	w9, #2
	b.gt	L1fe3d4
	adrp	x8, #2269184
	ldr	x19, [x8, #2560]
	ldr	x0, [sp, #144]
	cbz	x0, L1fe350
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w23, #1
	cbz	x28, L1fe360
L1fe32c:
	mov	x0, x28
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w24, #1
	b	L1fe36c
L1fe350:
	mov	w23, #0
	adrp	x20, #1986560  // str "-"
	add	x20, x20, #4000
	cbnz	x28, L1fe32c
L1fe360:
	mov	w24, #0
	adrp	x21, #1986560  // str "-"
	add	x21, x21, #4000
L1fe36c:
	ldr	x0, [sp, #136]
	cbz	x0, L1fe394
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w25, #1
	b	L1fe3a0
L1fe394:
	mov	w25, #0
	adrp	x22, #1986560  // str "-"
	add	x22, x22, #4000
L1fe3a0:
	adrp	x8, #2244608
	ldr	x1, [x8, #2712]  // sel log:
	stp	x21, x22, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2121728  // str "sticker sheet: row %@, share %@, fav %@"
	add	x2, x2, #3872
	mov	x0, x19
	bl	imp_objc_msgSend
	cbnz	w25, L1fe4a4
	cbnz	w24, L1fe4b0
L1fe3c8:
	cbz	w23, L1fe3d4
L1fe3cc:
	mov	x0, x20
	bl	imp_objc_release
L1fe3d4:
	adrp	x8, #2269184
	ldr	x0, [x8, #3040]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	ldr	x22, [sp, #136]
	cbz	w0, L1fe5e8
	mov	x0, x27
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x1, #2088960  // str "stickerUrl"
	add	x1, x1, #1888
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_1fef9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x24, L1fe534
	adrp	x1, #2088960  // str "stickerModel"
	add	x1, x1, #1440
	mov	x0, x23
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2088960  // str "stickerUrl"
	add	x1, x1, #1888
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1fef9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L1fe4c0
	mov	x24, x21
	b	L1fe534
L1fe4a4:
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L1fe3c8
L1fe4b0:
	mov	x0, x21
	bl	imp_objc_release
	cbnz	w23, L1fe3cc
	b	L1fe3d4
L1fe4c0:
	adrp	x1, #2068480  // str "viewModel"
	add	x1, x1, #3584
	mov	x0, x23
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2088960  // str "stickerModel"
	add	x1, x1, #1440
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #2088960  // str "stickerUrl"
	add	x1, x1, #1888
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_1fef9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1fe534:
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L1fe5c4
	adrp	x8, #2273280
	ldr	x0, [x8, #888]
	adrp	x8, #2248704
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2244608
	ldr	x1, [x8, #3608]  // sel setUrl:
	str	x0, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2269184
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	adrp	x21, #2248704
	cbz	w0, L1fe62c
	ldr	x1, [x21, #64]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	L1fe760
L1fe5c4:
	adrp	x8, #2269184
	ldr	x0, [x8, #2560]
	adrp	x8, #2244608
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2121728  // str "sticker sheet: no sticker file"
	add	x2, x2, #3904
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1fe5e8:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1fe600:
	mov	x0, x27
	bl	imp_objc_release
L1fe608:
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	add	sp, sp, #320
	ret
L1fe62c:
	adrp	x8, #2269184
	ldr	x0, [x8, #2784]
	adrp	x8, #2248704
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2244608
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	stp	x25, x24, [sp, #96]
	str	x23, [sp, #112]
	str	x28, [sp, #48]
	str	x27, [sp, #72]
	cbz	x0, L1fe740
	mov	w27, #0
	adrp	x8, #2244608
	ldr	x21, [x8, #3560]  // sel firstObject
	adrp	x8, #2248704
	ldr	x22, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x23, [x8, #1304]
	nop
	ldr	x24, [x8, #1504]
	adrp	x28, #2269184
L1fe69c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x28, #2656]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fe744
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x26, #0
	cmp	w27, #18
	b.hi	L1fe744
	add	w27, w27, #1
	cbnz	x0, L1fe69c
	b	L1fe744
L1fe740:
	mov	x26, #0
L1fe744:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x27, [sp, #72]
	ldr	x28, [sp, #48]
	ldp	x24, x23, [sp, #104]
	ldr	x25, [sp, #96]
	adrp	x21, #2248704
L1fe760:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x0, #2105344  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	ldr	x0, [sp, #80]
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1fe7cc
	mov	w22, #0
	mov	x20, x19
	b	L1fe800
L1fe7cc:
	adrp	x8, #2269184
	ldr	x0, [x8, #3112]
	adrp	x8, #1892352
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2248704
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #1
L1fe800:
	ldr	x1, [x21, #64]
	ldr	x0, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1fe83c
	mov	x0, x20
	bl	imp_objc_release
L1fe83c:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x1, [x8, #1648]  // sel textColor
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1fe870
	mov	w21, #0
	mov	x20, x19
	b	L1fe894
L1fe870:
	adrp	x8, #2269184
	ldr	x0, [x8, #2696]
	adrp	x8, #2260992
	ldr	x1, [x8, #856]  // sel labelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w21, #1
L1fe894:
	adrp	x8, #2248704
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	ldr	x0, [sp, #80]
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	cbz	w21, L1fe8b8
	mov	x0, x20
	bl	imp_objc_release
L1fe8b8:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2244608
	ldr	x19, [x8, #2984]  // sel layer
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2252800
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [sp, #80]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2269184
	ldr	x1, [x8, #832]  // sel cornerCurve
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #80]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2244608
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	ldr	x0, [sp, #80]
	mov	w2, #1
	bl	imp_objc_msgSend
	sub	x0, x29, #112
	ldr	x21, [sp, #80]
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #2269184
	ldr	x20, [x8, #3144]
	adrp	x8, #1892352
	ldr	x8, [x8, #768]
	str	x8, [sp, #152]
	nop
	ldr	d0, #400436
	str	d0, [sp, #160]
	adr	x8, #700
	nop
	adrp	x9, #1957888
	add	x9, x9, #3264
	stp	x8, x9, [sp, #168]
	add	x8, sp, #152
	add	x19, x8, #32
	sub	x1, x29, #112
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x8, #2248704
	ldr	x1, [x8, #1776]  // sel actionWithHandler:
	add	x2, sp, #152
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #1784]  // sel addAction:forControlEvents:
	mov	x0, x21
	mov	x2, x20
	mov	w3, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2252800
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x22, x8
	csinc	x3, xzr, x22, eq
	adrp	x8, #2256896
	ldr	x1, [x8, #1320]  // sel insertArrangedSubview:atIndex:
	mov	x0, x20
	ldr	x2, [sp, #80]
	bl	imp_objc_msgSend
	adrp	x8, #2269184
	ldr	x1, [x8, #840]  // sel distribution
	mov	x0, x20
	bl	imp_objc_msgSend
	cbnz	x0, L1feb04
	adrp	x8, #2252800
	ldr	x1, [x8, #2184]  // sel setDistribution:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
L1feb04:
	adrp	x8, #2289664
	ldr	x1, [x8, #4000]
	mov	x0, x23
	ldr	x2, [sp, #80]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2269184
	ldr	x21, [x8, #2560]
	adrp	x8, #2248704
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2121728  // str "sticker sheet: download button added (%@)"
	add	x2, x2, #4000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #112
	bl	imp_objc_destroyWeak
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x19, [sp, #80]
	b	L1fe060
	b	L1feb9c
	b	L1febe4
L1feb9c:
	mov	x20, x1
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #112
	bl	imp_objc_destroyWeak
	b	L1febec
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
	b	L1febe4
L1febe4:
	mov	x20, x1
	mov	x21, x0
L1febec:
	mov	x0, x21
	cmp	w20, #1
	b.ne	L1fec04
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1fe608
L1fec04:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1fec0c   
sub_1fec0c:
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
	cbz	x19, L1feca0
	adrp	x8, #2244608
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1feca0
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2244608
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1feca0
	adrp	x8, #2248704
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L1feca4
	cmp	w1, #1
	b.ne	L1fecc8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1feca0:
	mov	x21, #0
L1feca4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L1fecc8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1fecd0   
sub_1fecd0:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x21, x20, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L1fee8c
	adrp	x8, #2248704
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1fee8c
	adrp	x8, #2248704
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2269184
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2248704
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2244608
	ldr	x23, [x8, #3656]  // sel url
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2252800
	ldr	x1, [x8, #2504]  // sel pathExtension
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2244608
	ldr	x24, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2043904  // str "mp4"
	add	x2, x2, #1344
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L1fee0c
	mov	w24, #1
	b	L1fee24
L1fee0c:
	adrp	x2, #2043904  // str "mov"
	add	x2, x2, #1376
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
L1fee24:
	adrp	x8, #1892352
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #399372
	str	d0, [sp, #16]
	adr	x8, #148
	nop
	adrp	x9, #1957888
	add	x9, x9, #2960
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x25, x8, #32
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x2, sp, #8
	mov	x0, x23
	mov	x1, x24
	bl	sub_1fb710
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
L1fee8c:
	mov	x0, x20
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
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1feed0   
sub_1feed0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1fef88
	adrp	x8, #2248704
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2121728  // str "\u041d\u0435 \u0432\u044b\u0448\u043b\u043e"
	add	x8, x8, #3968
	adrp	x9, #2121728  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"
	add	x9, x9, #3936
	cmp	w20, #0
	csel	x0, x9, x8, ne
	mov	w8, #2
	csel	x20, xzr, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2269184
	ldr	x0, [x8, #3240]
	adrp	x8, #2244608
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2248704
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1fef88:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1fef9c   
sub_1fef9c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #480
	adrp	x8, #1892352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2269184
	ldr	x0, [x23, #2792]
	adrp	x8, #2244608
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2244608
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ff014
	mov	x0, x19
	bl	imp_objc_retain
	b	L1ff070
L1ff014:
	adrp	x22, #2265088
	ldr	x0, [x22, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ff078
	adrp	x8, #2244608
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2043904  // str "http"
	add	x2, x2, #640
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1ff078
	ldr	x0, [x23, #2792]
	adrp	x8, #2240512
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1ff070:
	mov	x20, x0
	b	L1ff2d0
L1ff078:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	adrp	x8, #2043904  // str "originURLList"
	add	x8, x8, #1728
	stp	q0, q0, [sp, #112]
	adrp	x9, #2043904  // str "URLList"
	add	x9, x9, #608
	adrp	x10, #2048000  // str "urlList"
	add	x10, x10, #2144
	stp	x8, x9, [x29, #-248]
	stur	x10, [x29, #-232]
	adrp	x8, #2265088
	ldr	x0, [x8, #2592]
	adrp	x8, #2240512
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #248
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2240512
	ldr	x27, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ff280
	ldr	x8, [sp, #128]
	ldr	x26, [x8]
	stp	x24, x19, [sp, #24]
	str	x27, [sp, #40]
	str	x26, [sp]
L1ff100:
	mov	x23, #0
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	str	x28, [sp, #8]
L1ff110:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1ff128
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1ff128:
	ldr	x8, [sp, #120]
	ldr	x1, [x8, x23, lsl #3]
	mov	x0, x19
	bl	sub_1fec0c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2265088
	ldr	x0, [x8, #2592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ff250
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	str	x25, [sp, #16]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #48
	add	x3, sp, #184
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ff23c
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
L1ff1a4:
	mov	x25, #0
	adrp	x8, #2244608
	ldr	x27, [x8, #520]  // sel hasPrefix:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1ff1b8:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1ff1d0
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1ff1d0:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x25, lsl #3]
	ldr	x0, [x22, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ff210
	mov	x0, x28
	mov	x1, x27
	adrp	x2, #2043904  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1ff290
L1ff210:
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L1ff1b8
	add	x2, sp, #48
	add	x3, sp, #184
	mov	x0, x26
	ldr	x27, [sp, #40]
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1ff1a4
L1ff23c:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x24, x19, [sp, #24]
	ldp	x26, x28, [sp]
	ldr	x25, [sp, #16]
L1ff250:
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x28
	b.ne	L1ff110
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x24
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1ff100
L1ff280:
	mov	x0, x24
	bl	imp_objc_release
	mov	x20, #0
	b	L1ff2d0
L1ff290:
	adrp	x8, #2265088
	ldr	x0, [x8, #2792]
	adrp	x8, #2240512
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x19, [sp, #32]
L1ff2d0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1888256
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ff314
	mov	x0, x20
	add	sp, sp, #480
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L1ff314:
	bl	imp___stack_chk_fail

// @function 1ff318   
sub_1ff318:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L1ff330
	ldp	x29, x30, [sp], #16
	ret
L1ff330:
	adrp	x0, #1306624
	add	x0, x0, #1704
	bl	imp_objc_getClass
	adrp	x8, #2244608
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #24
	nop
	adrp	x3, #4493312
	add	x3, x3, #3280
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 1ff35c   
sub_1ff35c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4493312
	ldr	x8, [x8, #3280]
	blr	x8
	mov	x0, x19
	mov	x1, x19
	mov	w2, #8
	bl	sub_1ff3a4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1ff3a4   
sub_1ff3a4:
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
	sub	sp, sp, #752
	mov	x24, x2
	mov	x19, x0
	adrp	x8, #1888256
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #368]
	adrp	x8, #2244608
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	add	x3, sp, #480
	str	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ffc88
	mov	x20, x0
	sub	w27, w24, #1
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	str	x8, [sp, #216]
	fmov	d13, #6.00000000
	fmov	d14, #22.00000000
	fmov	d8, #2.00000000
	adrp	x28, #2265088
	fmov	d15, #0.50000000
	nop
	ldr	d0, #397832
	str	d0, [sp, #24]
	nop
	ldr	d0, #397732
	str	d0, [sp, #16]
	nop
	ldr	d0, #399296
	str	d0, [sp, #8]
	str	w24, [sp, #92]
	stp	x26, x25, [sp, #72]
	str	w27, [sp, #68]
L1ff49c:
	mov	x19, #0
	adrp	x8, #2240512
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #296]
	adrp	x8, #2244608
	ldr	x8, [x8, #1464]  // sel isHidden
	str	x8, [sp, #144]
	adrp	x8, #2240512
	ldr	x9, [x8, #2928]  // sel class
	adrp	x8, #2244608
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x9, x8, [sp, #120]
	adrp	x8, #2244608
	ldr	x9, [x8, #1536]  // sel backgroundColor
	adrp	x8, #2240512
	ldr	x10, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x10, [sp, #48]
	adrp	x8, #2248704
	ldr	x10, [x8, #1424]  // sel fillColor
	adrp	x8, #2252800
	ldr	x8, [x8, #2568]  // sel colorWithCGColor:
	stp	x8, x10, [sp, #32]
	adrp	x8, #2240512
	ldr	x8, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	stp	x8, x9, [sp, #96]
	adrp	x8, #2244608
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp, #192]
	str	x20, [sp, #112]
L1ff518:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #216]
	cmp	x8, x9
	b.eq	L1ff534
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1ff534:
	ldr	x8, [sp, #344]
	str	x19, [sp, #272]
	ldr	x0, [x8, x19, lsl #3]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	fcmp	d2, d13
	fccmp	d2, d14, #0, pl
	fabd	d0, d2, d3
	fccmp	d0, d8, #0, le
	b.le	L1ff598
L1ff564:
	mov	x0, x19
	bl	imp_objc_release
L1ff56c:
	cmp	w24, #1
	b.lt	L1ff584
	mov	x0, x19
	mov	x1, x25
	mov	x2, x27
	bl	sub_1ff3a4
L1ff584:
	ldr	x19, [sp, #272]
	add	x19, x19, #1
	cmp	x19, x20
	b.lo	L1ff518
	b	L1ffc68
L1ff598:
	mov	x0, x19
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1ff564
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #128]
	adrp	x2, #2048000  // str "Online"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1ff5f0
	mov	x0, x20
	ldr	x1, [sp, #128]
	adrp	x2, #2117632  // str "ActiveStatus"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	tbz	w0, #0, L1ffafc
L1ff5f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1ff600:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	str	x20, [sp, #208]
	ccmp	x0, x20, #4, ne
	b.ne	L1ff650
	mov	x20, x21
	b	L1ffad4
L1ff650:
	adrp	x8, #2244608
	ldr	x9, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #2240512
	ldr	x8, [x8, #2984]  // sel layer
	str	x8, [sp, #312]
	adrp	x8, #2244608
	ldr	x8, [x8, #4040]  // sel mask
	stp	x8, x9, [sp, #256]
	adrp	x8, #2244608
	ldr	x9, [x8, #192]  // sel name
	adrp	x8, #2240512
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	stp	x8, x9, [sp, #240]
	adrp	x8, #2240512
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #152]
	adrp	x8, #2244608
	ldr	x8, [x8, #4064]  // sel setMask:
	str	x8, [sp, #136]
	adrp	x8, #2252800
	ldr	x8, [x8, #2480]  // sel masksToBounds
	str	x8, [sp, #232]
	adrp	x8, #2244608
	ldr	x8, [x8, #1496]  // sel clipsToBounds
	str	x8, [sp, #200]
	adrp	x8, #2248704
	ldr	x9, [x8, #1080]  // sel cornerRadius
	adrp	x8, #2240512
	ldr	x8, [x8, #4016]  // sel setClipsToBounds:
	stp	x8, x9, [sp, #176]
	mov	x9, x21
	adrp	x8, #2248704
	ldr	x8, [x8, #1752]  // sel setMasksToBounds:
	str	x8, [sp, #304]
	ldr	x19, [sp, #296]
	ldr	x24, [sp, #192]
	ldr	x25, [sp, #208]
	mov	x27, x21
L1ff6f0:
	str	x9, [sp, #280]
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #264]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x23
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #240]
	adrp	x2, #2048000  // str "cld.mask"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	cbz	w0, L1ff7a4
	mov	x0, x23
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
	tbz	w0, #0, L1ffa60
L1ff7a4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1ff7b4:
	mov	x0, x26
	bl	imp_objc_release
L1ff7bc:
	mov	x0, x23
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1ff7ec
	mov	x0, x20
	bl	imp_objc_release
	b	L1ff808
L1ff7ec:
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L1ffa18
L1ff808:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v4.16b, v9.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v12.16b
	bl	imp_CGRectContainsRect
	tbnz	w0, #0, L1ffa18
	mov	x0, x23
	ldr	x19, [sp, #312]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #176]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #304]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #416]
	str	x23, [sp, #224]
	mov	x0, x23
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #416
	add	x3, sp, #608
	str	x0, [sp, #328]
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ffa00
	mov	x20, x0
	ldr	x8, [sp, #432]
	ldr	x19, [x8]
L1ff8e4:
	mov	x24, #0
	adrp	x8, #2240512
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	nop
	ldr	x8, [x8, #2992]
	str	x8, [sp, #320]
L1ff904:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1ff91c
	ldr	x0, [sp, #328]
	bl	imp_objc_enumerationMutation
L1ff91c:
	ldr	x8, [sp, #424]
	ldr	x21, [x8, x24, lsl #3]
	ldr	x0, [x28, #2648]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x27, x21
	ccmp	w0, #0, #4, ne
	b.eq	L1ff9d4
	mov	x26, x27
	mov	x27, x28
	fcmp	d9, #0.0
	mov	v10.16b, v9.16b
	b.gt	L1ff970
	mov	x0, x21
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	fmul	d10, d2, d15
L1ff970:
	mov	x0, x21
	ldr	x25, [sp, #312]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #320]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #304]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x28, x27
	mov	x27, x26
L1ff9d4:
	add	x24, x24, #1
	cmp	x24, x20
	b.lo	L1ff904
	add	x2, sp, #416
	add	x3, sp, #608
	ldr	x0, [sp, #328]
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L1ff8e4
L1ffa00:
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x19, [sp, #296]
	ldr	x24, [sp, #192]
	ldr	x25, [sp, #208]
	ldr	x23, [sp, #224]
L1ffa18:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x23, L1ffac4
	mov	x9, x20
	cmp	x23, x25
	b.ne	L1ff6f0
	b	L1ffac4
L1ffa60:
	ldr	x0, [x28, #2648]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w21, #0, L1ff7bc
	mov	x0, x23
	ldr	x1, [sp, #312]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #136]
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L1ff7b4
L1ffac4:
	ldr	w24, [sp, #92]
	ldp	x26, x25, [sp, #72]
	mov	x21, x27
	ldr	w27, [sp, #68]
L1ffad4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [sp, #112]
	b	L1ff584
L1ffafc:
	str	xzr, [sp, #608]
	stp	xzr, xzr, [sp, #408]
	str	xzr, [sp, #400]
	mov	x0, x19
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L1ffbcc
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2265088
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L1ffbc8
	adrp	x8, #2265088
	ldr	x22, [x8, #2696]
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x21, x22
	b	L1ffbcc
L1ffbc8:
	mov	x21, #0
L1ffbcc:
	add	x2, sp, #608
	add	x3, sp, #416
	add	x4, sp, #408
	add	x5, sp, #400
	mov	x0, x21
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	w0, L1ffc50
	ldp	d12, d10, [sp, #400]
	ldr	d11, [sp, #416]
	ldr	d9, [sp, #608]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	d0, [sp, #24]
	fcmp	d9, d0
	ldr	x20, [sp, #112]
	b.pl	L1ff56c
	ldr	d0, [sp, #16]
	fcmp	d12, d0
	b.le	L1ff56c
	ldr	d0, [sp, #24]
	fcmp	d11, d0
	b.le	L1ff56c
	fcmp	d10, d15
	b.le	L1ff56c
	ldr	d0, [sp, #8]
	fcmp	d9, d0
	b.gt	L1ff600
	b	L1ff56c
L1ffc50:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #112]
	b	L1ff564
L1ffc68:
	add	x2, sp, #336
	add	x3, sp, #480
	mov	x0, x26
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L1ff49c
L1ffc88:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1888256
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ffce0
	add	sp, sp, #752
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
L1ffce0:
	bl	imp___stack_chk_fail

// @function 1ffce4   
sub_1ffce4:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #1888256
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	sub_3df60
	tbnz	w0, #0, L1ffe40
	adrp	x0, #1699840
	add	x0, x0, #723
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x0, #1732608
	add	x0, x0, #3398
	bl	imp_objc_getClass
	cbz	x20, L1ffe40
	mov	x19, x0
	cbz	x0, L1ffe40
	adrp	x0, #2117632  // str "didSelectItemWithModel:atIndex:bizIndex:"
	add	x0, x0, #4064
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	mov	x19, x0
	adrp	x0, #2121728  // str "didTapNode:context:"
	add	x0, x0, #0
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceMethod
	cbz	x19, L1ffe40
	cbz	x0, L1ffe40
	mov	x0, x19
	bl	imp_method_getNumberOfArguments
	cmp	w0, #5
	b.ne	L1ffe40
	mov	w20, #3
	adrp	x21, #1732608
	add	x21, x21, #3490
L1ffd90:
	stp	xzr, xzr, [sp, #8]
	add	x2, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	w3, #16
	bl	imp_method_getArgumentType
	ldrsb	w1, [sp, #8]
	mov	x0, x21
	mov	w2, #7
	bl	imp_memchr
	cbz	x0, L1ffe1c
	add	w20, w20, #1
	cmp	w20, #5
	b.ne	L1ffd90
	adrp	x0, #1699840
	add	x0, x0, #723
	bl	imp_objc_getClass
	adrp	x8, #2265088
	ldr	x1, [x8, #848]  // sel didTapNode:context:
	adr	x2, #148
	nop
	adrp	x3, #4493312
	add	x3, x3, #3288
	bl	imp_MSHookMessageEx
	adrp	x0, #1732608
	add	x0, x0, #3398
	bl	imp_objc_getClass
	adrp	x8, #2265088
	ldr	x1, [x8, #856]  // sel didSelectItemWithModel:atIndex:bizIndex:
	adr	x2, #244
	nop
	adrp	x3, #4493312
	add	x3, x3, #3296
	bl	imp_MSHookMessageEx
	b	L1ffe40
L1ffe1c:
	adrp	x8, #2265088
	ldr	x0, [x8, #2560]
	adrp	x8, #2240512
	ldr	x1, [x8, #2712]  // sel log:
	add	x8, sp, #8
	str	x8, [sp]
	adrp	x2, #2121728  // str "skylight tap: index type %s, fix off"
	add	x2, x2, #32
	bl	imp_objc_msgSend
L1ffe40:
	ldr	x8, [sp, #24]
	adrp	x9, #1888256
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ffe6c
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
L1ffe6c:
	bl	imp___stack_chk_fail

// @function 1ffe70   
sub_1ffe70:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4493312
	add	x0, x0, #3304
	mov	x1, x21
	bl	imp_objc_storeWeak
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #4493312
	str	d0, [x8, #3312]
	nop
	ldr	x8, [x8, #3288]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1ffef8   
sub_1ffef8:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x24, x4
	mov	x23, x3
	mov	x20, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4493312
	add	x0, x0, #3304
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	str	x20, [sp, #112]
	cbz	x0, L1fffb8
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #4493312
	ldr	d1, [x8, #3312]
	fsub	d8, d0, d1
	adrp	x0, #4493312
	add	x0, x0, #3304
	mov	x1, #0
	bl	imp_objc_storeWeak
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.pl	L1fffc8
	adrp	x1, #2121728  // str "inboxModel"
	add	x1, x1, #64
	mov	x0, x21
	bl	sub_2001d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x1, #2121728  // str "cellIndex"
	add	x1, x1, #96
	mov	x0, x21
	bl	sub_2001d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stur	x0, [x29, #-104]
	b	L1fffd0
L1fffb8:
	adrp	x0, #4493312
	add	x0, x0, #3304
	mov	x1, #0
	bl	imp_objc_storeWeak
L1fffc8:
	stur	xzr, [x29, #-104]
	mov	x25, #0
L1fffd0:
	cmp	x25, #0
	cset	w20, ne
	csel	x0, x19, x25, eq
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x1, #2121728  // str "p_viewIndexForSkylightModel:"
	add	x1, x1, #128
	mov	x0, x22
	mov	x2, x27
	bl	sub_200250
	mov	x28, x0
	adrp	x1, #2121728  // str "p_bizIndexForSkylightModel:"
	add	x1, x1, #160
	str	x22, [sp, #96]
	mov	x0, x22
	mov	x2, x27
	bl	sub_200250
	mov	x22, x0
	cmp	x25, x19
	cset	w8, ne
	cmp	x28, x23
	str	x23, [sp, #104]
	b.eq	L200038
	tbnz	x28, #63, L200038
	mov	w23, #1
	b	L20004c
L200038:
	cmp	x22, #0
	cset	w9, ge
	cmp	x22, x24
	cset	w10, ne
	and	w23, w9, w10
L20004c:
	and	w26, w8, w20
	adrp	x8, #4489216
	ldr	w9, [x8, #3320]
	add	w10, w9, #1
	str	w10, [x8, #3320]
	cmp	w9, #30
	b.ge	L2000bc
	stp	x21, x24, [sp, #80]
	adrp	x8, #2260992
	ldr	x8, [x8, #2560]
	str	x8, [sp, #72]
	mov	x0, x19
	bl	sub_20038c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x9, #1978368  // str "-"
	add	x9, x9, #4000
	cbz	x25, L2000ec
	mov	x0, x25
	mov	x20, x9
	bl	sub_20038c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x9, x20
	mov	x20, x0
	mov	w24, #1
	b	L2000f4
L2000bc:
	orr	w9, w26, w23
	adrp	x8, #4489216
	ldr	x8, [x8, #3296]
	ldp	x26, x1, [sp, #104]
	tbz	w9, #0, L200174
L2000d0:
	cmp	x28, #0
	csel	x3, x28, x26, ge
	cmp	x22, #0
	csel	x4, x22, x24, ge
	ldr	x0, [sp, #96]
	mov	x2, x27
	b	L200184
L2000ec:
	mov	w24, #0
	mov	x20, x9
L2000f4:
	ldur	x8, [x29, #-104]
	cmp	x8, #0
	csel	x8, x9, x8, eq
	orr	w23, w26, w23
	adrp	x9, #1978368  // str ""
	add	x9, x9, #2368
	adrp	x10, #2117632  // str " \u2192 corrected"
	add	x10, x10, #224
	cmp	w23, #0
	csel	x9, x10, x9, ne
	adrp	x10, #2236416
	ldr	x1, [x10, #2712]  // sel log:
	stp	x22, x9, [sp, #48]
	stp	x8, x28, [sp, #32]
	adrp	x2, #2117632  // str "skylight tap: given %@ #%ld/%ld \u00b7 cell %@ #%@ \u00b7 TikTok finds #%ld/%ld%@"
	add	x2, x2, #192
	ldr	x8, [sp, #88]
	stp	x8, x20, [sp, #16]
	ldr	x26, [sp, #104]
	stp	x21, x26, [sp]
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	cbz	w24, L200158
	mov	x0, x20
	bl	imp_objc_release
L200158:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4489216
	ldr	x8, [x8, #3296]
	ldp	x21, x24, [sp, #80]
	ldr	x1, [sp, #112]
	cbnz	w23, L2000d0
L200174:
	ldr	x0, [sp, #96]
	mov	x2, x19
	mov	x3, x26
	mov	x4, x24
L200184:
	blr	x8
	mov	x0, x27
	bl	imp_objc_release
	ldur	x0, [x29, #-104]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	b	imp_objc_release
