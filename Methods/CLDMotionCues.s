// @function 1c1f54 CLDMotionCues +shared @16@0:8
CLDMotionCues_class_shared_1c1f54:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2142208
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #649088
	str	d0, [sp, #16]
	adr	x8, #80
	nop
	adrp	x9, #2142208
	add	x9, x9, #3408
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #4747264
	ldr	x8, [x8, #2448]
	cmn	x8, #1
	b.ne	L1c1fb4
L1c1fa0:
	adrp	x8, #4747264
	ldr	x0, [x8, #2440]
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	b	imp_objc_retainAutoreleaseReturnValue
L1c1fb4:
	adrp	x0, #4747264
	add	x0, x0, #2448
	add	x1, sp, #8
	bl	imp_dispatch_once
	b	L1c1fa0

// @function 1c1ff8 CLDMotionCues -scene @16@0:8
CLDMotionCues_scene_1c1ff8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	adrp	x8, #2138112
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2514944
	ldr	x0, [x8, #2992]
	adrp	x8, #2494464
	ldr	x1, [x8, #944]  // sel sharedApplication
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2494464
	ldr	x1, [x8, #952]  // sel connectedScenes
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2490368
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x19
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c2158
	ldr	x8, [sp, #112]
	ldr	x28, [x8]
	adrp	x9, #2490368
	adrp	x10, #2490368
	adrp	x8, #2494464
	adrp	x27, #2514944
L1c20b8:
	mov	x21, #0
	ldr	x23, [x9, #2928]
	ldr	x24, [x10, #2936]
	mov	x20, x8
	ldr	x25, [x8, #1520]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L1c20d4:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1c20ec
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1c20ec:
	ldr	x8, [sp, #104]
	ldr	x26, [x8, x21, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1c2124
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L1c2258
L1c2124:
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L1c20d4
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x19
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2490368
	adrp	x10, #2490368
	mov	x8, x20
	cbnz	x0, L1c20b8
L1c2158:
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2514944
	ldr	x0, [x8, #2992]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x19
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c2250
	ldr	x8, [sp, #48]
	ldr	x24, [x8]
	adrp	x20, #2490368
	adrp	x26, #2490368
	adrp	x27, #2514944
L1c21d4:
	mov	x28, #0
	ldr	x21, [x20, #2928]
	ldr	x22, [x26, #2936]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1c21e8:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1c2200
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1c2200:
	ldr	x8, [sp, #40]
	ldr	x23, [x8, x28, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c2260
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L1c21e8
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x19
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1c21d4
L1c2250:
	mov	x20, #0
	b	L1c226c
L1c2258:
	mov	x0, x26
	b	L1c2264
L1c2260:
	mov	x0, x23
L1c2264:
	bl	imp_objc_retain
	mov	x20, x0
L1c226c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2138112
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1c22b0
	mov	x0, x20
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L1c22b0:
	bl	imp___stack_chk_fail

// @function 1c22b4 CLDMotionCues -start v16@0:8
CLDMotionCues_start_1c22b4:
	sub	sp, sp, #304
	stp	d15, d14, [sp, #144]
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
	ldr	x8, [x0, #8]
	cbz	x8, L1c231c
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	ldp	d9, d8, [sp, #192]
	ldp	d11, d10, [sp, #176]
	ldp	d13, d12, [sp, #160]
	ldp	d15, d14, [sp, #144]
	add	sp, sp, #304
	ret
L1c231c:
	mov	x23, x0
	adrp	x8, #2510848
	ldr	x1, [x8, #2592]  // sel scene
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1c2944
	adrp	x8, #2519040
	ldr	x0, [x8, #520]
	bl	imp_objc_alloc
	adrp	x8, #2498560
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	str	x19, [sp, #32]
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [x23, #8]
	str	x0, [x23, #8]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2138112
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
	ldr	x0, [x23, #8]
	adrp	x8, #2498560
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	ldr	x0, [x23, #8]
	adrp	x8, #2494464
	ldr	x25, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x22, #2514944
	ldr	x0, [x22, #2696]
	adrp	x8, #2490368
	ldr	x19, [x8, #3280]  // sel clearColor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, #8]
	adrp	x8, #2490368
	ldr	x24, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2514944
	ldr	x0, [x8, #3104]
	adrp	x8, #2490368
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x23, #8]
	adrp	x8, #2498560
	ldr	x1, [x8, #400]  // sel setRootViewController:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, #8]
	adrp	x8, #2494464
	ldr	x26, [x8, #976]  // sel rootViewController
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2490368
	ldr	x27, [x8, #3176]  // sel view
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x24, [sp, #72]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #8]
	str	x26, [sp, #24]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x27, [sp, #16]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, #8]
	adrp	x8, #2490368
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x23, #8]
	adrp	x8, #2490368
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #2514944
	ldr	x0, [x8, #3496]
	adrp	x8, #2490368
	ldr	x1, [x8, #2984]  // sel layer
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #16]
	str	x0, [x23, #16]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #16]
	adrp	x8, #2490368
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d13, xzr
	fmov	d0, xzr
	fmov	d1, xzr
	str	d8, [sp, #64]
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	str	x23, [sp, #88]
	ldr	x0, [x23, #16]
	adrp	x8, #2502656
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	nop
	ldr	d0, #649928
	fmul	d0, d9, d0
	mov	x8, #4633922541587529728
	fmov	d1, x8
	fdiv	d0, d0, d1
	fcvtms	w8, d0
	cmp	w8, #3
	mov	w9, #3
	csel	w8, w8, w9, gt
	str	w8, [sp, #60]
	sub	w8, w8, #1
	scvtf	d0, w8
	fmul	d0, d0, d1
	fsub	d0, d9, d0
	fmov	d1, #0.50000000
	fmul	d14, d0, d1
	ldr	x0, [x22, #2696]
	adrp	x8, #2494464
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1323008
	ldr	d0, [x8, #3280]
	nop
	ldr	d2, #1024168
	nop
	ldr	d3, #1024536
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2490368
	ldr	x20, [x8, #3136]  // sel CGColor
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #2494464
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1323008
	ldr	d1, [x8, #3288]
	fmov	d9, #1.00000000
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_release
	mov	w9, #0
	fmov	d10, #9.00000000
	fmov	d11, #4.50000000
	ldp	x21, x28, [sp, #80]
	ldr	x27, [sp, #72]
	ldp	x24, x19, [sp, #40]
L1c2684:
	str	w9, [sp, #100]
	tst	w9, #0x1
	mov	w8, #40
	mov	w9, #16
	csel	w8, w9, w8, eq
	scvtf	d15, w8
	mov	x8, #4633922541587529728
	fmov	d0, x8
	fmul	d0, d13, d0
	fadd	d12, d14, d0
	adrp	x8, #2498560
	ldr	x9, [x8, #1168]  // sel setBounds:
	adrp	x8, #2490368
	ldr	x8, [x8, #2992]  // sel setCornerRadius:
	stp	x8, x9, [sp, #120]
	adrp	x8, #2490368
	ldr	x9, [x8, #3144]  // sel setBorderColor:
	nop
	ldr	x8, [x8, #3128]
	stp	x8, x9, [sp, #104]
	ldr	d0, [sp, #64]
	fsub	d8, d0, d15
	adrp	x8, #2502656
	ldr	x20, [x8, #3648]  // sel setPosition:
	adrp	x8, #2494464
	ldr	x23, [x8]  // sel addSublayer:
	mov	w25, #1
L1c26f0:
	adrp	x8, #2514944
	ldr	x0, [x8, #3496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x1, [sp, #128]
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #120]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #104]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ands	w26, w25, #0x1
	fcsel	d0, d15, d8, ne
	mov	x0, x22
	mov	x1, x20
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	ldr	x0, [x28, #16]
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	w25, #0
	cbnz	w26, L1c26f0
	fadd	d13, d13, d9
	ldr	w9, [sp, #100]
	add	w9, w9, #1
	ldr	w8, [sp, #60]
	cmp	w9, w8
	b.ne	L1c2684
	ldr	x22, [sp, #88]
	ldr	x0, [x22, #8]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x22, #16]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x22
	ldr	x0, [x19, #24]!
	cbnz	x0, L1c284c
	adrp	x8, #2519040
	ldr	x0, [x8, #512]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x8, [x19]
	str	x0, [x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19]
L1c284c:
	adrp	x8, #2510848
	ldr	x1, [x8, #2272]  // sel isDeviceMotionAvailable
	bl	imp_objc_msgSend
	cbz	w0, L1c2884
	ldr	x0, [x19]
	adrp	x8, #2510848
	ldr	x1, [x8, #2280]  // sel setDeviceMotionUpdateInterval:
	adrp	x8, #1323008
	ldr	d0, [x8, #3232]
	bl	imp_objc_msgSend
	ldr	x0, [x19]
	adrp	x8, #2510848
	ldr	x1, [x8, #2288]  // sel startDeviceMotionUpdates
	bl	imp_objc_msgSend
L1c2884:
	adrp	x8, #2138112
	ldr	x8, [x8, #152]
	ldr	q0, [x8]
	stur	q0, [x22, #88]
	stur	q0, [x22, #72]
	stur	q0, [x22, #56]
	stur	q0, [x22, #40]
	strb	wzr, [x22, #120]
	stp	xzr, xzr, [x22, #104]
	adrp	x8, #2514944
	ldr	x0, [x8, #3576]
	adrp	x8, #2498560
	ldr	x3, [x8, #1544]  // sel step:
	nop
	ldr	x1, [x8, #1592]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #32]
	str	x0, [x22, #32]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2510848
	ldr	x1, [x8, #2600]  // sel pace:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x19, [x22, #32]
	adrp	x8, #2514944
	ldr	x0, [x8, #3584]
	adrp	x8, #2498560
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2138112
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #2498560
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #32]
L1c2944:
	mov	x0, x19
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	ldp	d9, d8, [sp, #192]
	ldp	d11, d10, [sp, #176]
	ldp	d13, d12, [sp, #160]
	ldp	d15, d14, [sp, #144]
	add	sp, sp, #304
	b	imp_objc_release

// @function 1c2978 CLDMotionCues -pace: v20@0:8B16
CLDMotionCues_pace__1c2978:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	cbz	w2, L1c29a0
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	b	L1c29ac
L1c29a0:
	fmov	s0, #10.00000000
	mov	v1.16b, v0.16b
	mov	v2.16b, v0.16b
L1c29ac:
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x19, #32]
	adrp	x8, #2498560
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1c29c8 CLDMotionCues -stop v16@0:8
CLDMotionCues_stop_1c29c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2494464
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	str	xzr, [x19, #32]
	bl	imp_objc_release
	ldr	x0, [x19, #24]
	adrp	x8, #2510848
	ldr	x1, [x8, #2384]  // sel stopDeviceMotionUpdates
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	adrp	x8, #2490368
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	str	xzr, [x19, #8]
	bl	imp_objc_release
	ldr	x0, [x19, #16]
	str	xzr, [x19, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1c2a38 CLDMotionCues -step: v24@0:8@16
CLDMotionCues_step__1c2a38:
	sub	sp, sp, #464
	stp	d15, d14, [sp, #304]
	stp	d13, d12, [sp, #320]
	stp	d11, d10, [sp, #336]
	stp	d9, d8, [sp, #352]
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	mov	x20, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #184]  // sel timestamp
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	d0, [x20, #104]
	fsub	d1, d8, d0
	nop
	ldr	d2, #646116
	fminnm	d1, d1, d2
	fcmp	d0, #0.0
	nop
	ldr	d0, #648772
	fcsel	d12, d1, d0, ne
	str	d8, [x20, #104]
	ldr	x0, [x20, #24]
	adrp	x8, #2510848
	ldr	x1, [x8, #2320]  // sel deviceMotion
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d13, #1.00000000
	cbz	x0, L1c2c48
	adrp	x8, #2510848
	ldr	x21, [x8, #2328]  // sel gravity
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v1.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	bl	sub_1c3034
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	str	d12, [sp, #40]
	mov	v12.16b, v2.16b
	adrp	x8, #2510848
	ldr	x21, [x8, #2608]  // sel userAcceleration
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d0, [sp, #24]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d1, [sp, #16]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d2, [sp, #8]
	fmov	d14, xzr
	fmul	d0, d10, d14
	fadd	d1, d11, d0
	str	d8, [sp, #32]
	fmul	d8, d12, d14
	fadd	d1, d8, d1
	fmul	d2, d10, d1
	fsub	d2, d14, d2
	fmul	d3, d11, d1
	fsub	d3, d13, d3
	fmul	d1, d12, d1
	fsub	d4, d14, d1
	fmul	d13, d11, d14
	fadd	d0, d0, d13
	fsub	d0, d0, d12
	fmul	d1, d10, d0
	fsub	d1, d14, d1
	fmul	d5, d11, d0
	fsub	d5, d14, d5
	fmul	d0, d12, d0
	fmov	d6, #-1.00000000
	fsub	d6, d6, d0
	fadd	d0, d2, d1
	fadd	d1, d3, d5
	fadd	d2, d4, d6
	bl	sub_1c3034
	mov	v15.16b, v0.16b
	mov	v9.16b, v1.16b
	str	d2, [sp]
	fadd	d0, d10, d13
	fmov	d13, #1.00000000
	fadd	d2, d8, d0
	fmul	d0, d10, d2
	fsub	d0, d13, d0
	fmul	d1, d11, d2
	fsub	d1, d14, d1
	fmul	d2, d12, d2
	ldp	d8, d12, [sp, #32]
	fsub	d2, d14, d2
	bl	sub_1c3034
	ldp	d6, d5, [sp, #16]
	fmul	d3, d5, d15
	fmul	d4, d6, d9
	fadd	d3, d3, d4
	ldp	d4, d7, [sp]
	fmul	d4, d7, d4
	fadd	d3, d4, d3
	fmul	d0, d5, d0
	fmul	d1, d6, d1
	fadd	d0, d0, d1
	fmul	d1, d7, d2
	fadd	d1, d1, d0
	fabs	d0, d3
	nop
	ldr	d2, #648820
	fcmp	d0, d2
	fcsel	d0, d14, d3, mi
	fabs	d3, d1
	fcmp	d3, d2
	fcsel	d1, d14, d1, mi
	b	L1c2c50
L1c2c48:
	fmov	d1, xzr
	fmov	d0, xzr
L1c2c50:
	nop
	ldr	d2, #647164
	fdiv	d2, d12, d2
	fmin	d2, d2, d13
	mov	x8, #4633641066610819072
	fmov	d3, x8
	fmul	d3, d12, d3
	nop
	ldr	d4, #645696
	fmul	d3, d3, d4
	fmin	d3, d3, d13
	ldp	d4, d5, [x20, #72]
	fsub	d6, d1, d4
	fmul	d6, d2, d6
	fadd	d4, d4, d6
	str	d4, [x20, #72]
	fsub	d4, d0, d5
	fmul	d2, d2, d4
	fadd	d2, d5, d2
	str	d2, [x20, #80]
	ldp	d2, d4, [x20, #88]
	fsub	d1, d1, d2
	fmul	d1, d3, d1
	fadd	d1, d2, d1
	str	d1, [x20, #88]
	fsub	d0, d0, d4
	fmul	d0, d3, d0
	fadd	d0, d4, d0
	str	d0, [x20, #96]
	fabs	d2, d1
	adrp	x8, #1323008
	ldr	d1, [x8, #3296]
	fcmp	d2, d1
	b.gt	L1c2cf0
	fabs	d0, d0
	fcmp	d0, d1
	b.gt	L1c2cf0
	ldr	d0, [x20, #112]
	fcmp	d0, #0.0
	b.ne	L1c2cf8
L1c2cf0:
	str	d8, [x20, #112]
	mov	v0.16b, v8.16b
L1c2cf8:
	fsub	d10, d8, d0
	fmov	d11, #5.00000000
	fcmp	d10, d11
	cset	w8, mi
	ldrb	w9, [x20, #120]
	cmp	w9, w8
	b.eq	L1c2eb4
	fcmp	d10, d11
	cset	w2, mi
	strb	w8, [x20, #120]
	adrp	x8, #2510848
	ldr	x1, [x8, #2600]  // sel pace:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2514944
	ldr	x0, [x8, #3480]
	adrp	x8, #2494464
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2293760  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #2514944
	ldr	x23, [x25, #2576]
	ldr	x0, [x20, #16]
	adrp	x8, #2498560
	ldr	x24, [x8, #1384]  // sel presentationLayer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, #16]
	cbz	x22, L1c2db0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2504]  // sel opacity
	bl	imp_objc_msgSend
	mov	w26, #1
	b	L1c2dc0
L1c2db0:
	adrp	x8, #2502656
	ldr	x1, [x8, #2504]  // sel opacity
	bl	imp_objc_msgSend
	mov	w26, #0
L1c2dc0:
	adrp	x8, #2502656
	ldr	x1, [x8, #992]  // sel numberWithFloat:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w26, L1c2e04
	mov	x0, x24
	bl	imp_objc_release
L1c2e04:
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d10, d11
	cset	w2, mi
	ldr	x0, [x25, #2576]
	adrp	x8, #2490368
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	nop
	ldr	d0, #645556
	fmov	d1, #0.25000000
	fcsel	d8, d1, d0, mi
	fmov	s0, wzr
	fmov	s1, #1.00000000
	fcsel	s9, s1, s0, mi
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2498560
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2498560
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, #16]
	adrp	x8, #2502656
	ldr	x1, [x8, #3552]  // sel setOpacity:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, #16]
	adrp	x8, #2498560
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #2359296  // str "cld.fade"
	add	x3, x3, #320
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1c2eb4:
	fcmp	d10, d11
	b.pl	L1c2fe8
	nop
	ldr	d0, #647592
	ldp	d1, d2, [x20, #72]
	fmul	d0, d1, d0
	mov	x8, #4630544841867001856
	fmov	d1, x8
	fmin	d0, d0, d1
	mov	x8, #-4592827194987773952
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	adrp	x8, #1323008
	ldr	d1, [x8, #3304]
	fmul	d1, d2, d1
	mov	x8, #4635329916471083008
	fmov	d2, x8
	fmin	d1, d1, d2
	mov	x8, #-4588042120383692800
	fmov	d2, x8
	fmaxnm	d1, d1, d2
	ldp	d2, d3, [x20, #40]
	fsub	d0, d0, d2
	mov	x8, #4629981891913580544
	fmov	d4, x8
	fmul	d0, d0, d4
	adrp	x8, #1323008
	ldr	d5, [x8, #3312]
	ldp	d6, d7, [x20, #56]
	fmul	d16, d6, d5
	fsub	d0, d0, d16
	fmul	d0, d12, d0
	fadd	d0, d6, d0
	fsub	d1, d1, d3
	fmul	d1, d1, d4
	fmul	d4, d7, d5
	fsub	d1, d1, d4
	fmul	d1, d12, d1
	fadd	d1, d7, d1
	stp	d0, d1, [x20, #56]
	fmul	d0, d12, d0
	fadd	d4, d2, d0
	fmul	d0, d12, d1
	fadd	d0, d3, d0
	stp	d4, d0, [x20, #40]
	adrp	x21, #2514944
	ldr	x0, [x21, #2856]
	adrp	x8, #2494464
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2494464
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldp	d0, d1, [x20, #40]
	add	x8, sp, #176
	fmov	d2, xzr
	bl	imp_CATransform3DMakeTranslation
	ldr	x0, [x20, #16]
	ldp	q0, q1, [sp, #240]
	stp	q0, q1, [sp, #112]
	ldp	q0, q1, [sp, #272]
	stp	q0, q1, [sp, #144]
	ldp	q0, q1, [sp, #176]
	stp	q0, q1, [sp, #48]
	ldp	q0, q1, [sp, #208]
	stp	q0, q1, [sp, #80]
	adrp	x8, #2490368
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2494464
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	b	L1c2ffc
L1c2fe8:
	adrp	x8, #2138112
	ldr	x8, [x8, #152]
	ldr	q0, [x8]
	stur	q0, [x20, #56]
	stur	q0, [x20, #40]
L1c2ffc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	ldp	d11, d10, [sp, #336]
	ldp	d13, d12, [sp, #320]
	ldp	d15, d14, [sp, #304]
	add	sp, sp, #464
	ret

// @function 1c3084 CLDMotionCues -sync v16@0:8
CLDMotionCues_sync_1c3084:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2510848
	ldr	x0, [x8, #2568]
	adrp	x8, #2486272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2486272
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2228224  // str "fun.motionCues"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	tbz	w0, #0, L1c3124
	adrp	x8, #2510848
	ldr	x0, [x8, #2992]
	adrp	x8, #2490368
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2490368
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x22, #2
	b.eq	L1c312c
	adrp	x8, #2502656
	add	x8, x8, #3744
	b	L1c3134
L1c3124:
	mov	x0, x20
	bl	imp_objc_release
L1c312c:
	adrp	x8, #2506752
	add	x8, x8, #2616
L1c3134:
	ldr	x1, [x8]
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1c314c CLDMotionCues -.cxx_destruct v16@0:8
CLDMotionCues__cxx_destruct_1c314c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
