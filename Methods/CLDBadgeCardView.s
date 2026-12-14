// @function 13f9d4 CLDBadgeCardView -initWithDefs:index:frame: @64@0:8@16Q24{CGRect={CGPoint=dd}{CGSize=dd}}32
CLDBadgeCardView_initWithDefs_index_frame__13f9d4:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #560
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x21, x3
	mov	x22, x2
	mov	x19, x0
	adrp	x8, #2674688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3055616
	ldr	x8, [x8, #1504]
	stp	x19, x8, [sp, #224]
	adrp	x8, #3026944
	ldr	x19, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #224
	mov	x1, x19
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x23, x0
	cbz	x0, L140534
	str	x20, [sp, #40]
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3480]
	add	x0, x23, x8
	mov	x1, x22
	bl	imp_objc_storeStrong
	adrp	x8, #3055616
	ldrsw	x8, [x8, #3484]
	str	x21, [x23, x8]
	adrp	x8, #3026944
	ldr	x21, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x23
	mov	x1, x21
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2744]
	mov	x26, x8
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldrsw	x22, [x8, #3488]
	ldr	x8, [x23, x22]
	str	x0, [x23, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3035136
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x23, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2696]
	adrp	x8, #3031040
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1183744
	ldr	d1, [x8, #1656]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, x22]
	adrp	x8, #3026944
	ldr	x19, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [x23, x22]
	adrp	x8, #3051520
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #3043328
	ldr	x3, [x8, #2360]  // sel dismiss
	adrp	x8, #3031040
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	str	x1, [sp, #80]
	mov	x2, x23
	str	x3, [sp, #32]
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3031040
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x21
	str	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x2, [x23, x22]
	adrp	x8, #3026944
	ldr	x25, [x8, #3032]  // sel addSubview:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2640]
	adrp	x8, #3026944
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #48]
	ldr	x0, [x26, #2744]
	adrp	x8, #3026944
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldrsw	x22, [x8, #3492]
	ldr	x8, [x23, x22]
	str	x0, [x23, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, x22]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, x22]
	adrp	x8, #3026944
	ldr	x19, [x8, #2984]  // sel layer
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #88]
	fmov	d0, #30.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2674688
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	ldr	x0, [x23, x22]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x23, x22]
	adrp	x8, #3026944
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x23, x22]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2832]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3055616
	ldrsw	x20, [x8, #3496]
	ldr	x8, [x23, x20]
	str	x0, [x23, x20]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2674688
	ldr	x8, [x8, #920]
	ldr	x2, [x8]
	ldr	x0, [x23, x20]
	adrp	x8, #3043328
	ldr	x1, [x8, #1240]  // sel setType:
	bl	imp_objc_msgSend
	ldr	x0, [x23, x20]
	adrp	x8, #3026944
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	str	x1, [sp, #24]
	fmov	d0, #0.50000000
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x23, x20]
	adrp	x8, #3026944
	ldr	x28, [x8, #4080]  // sel setEndPoint:
	adrp	x8, #1183744
	ldr	d0, [x8, #2016]
	nop
	ldr	d1, [x8, #1672]
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x23, x22]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x2, [x23, x20]
	adrp	x8, #3031040
	ldr	x26, [x8]  // sel addSublayer:
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x0, [x8, #2744]
	ldr	x24, [sp, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldrsw	x21, [x8, #3500]
	ldr	x8, [x23, x21]
	str	x0, [x23, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, x21]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x8, #4630544841867001856
	fmov	d0, x8
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x23, x21]
	ldr	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2832]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3055616
	ldrsw	x20, [x8, #3504]
	ldr	x8, [x23, x20]
	str	x0, [x23, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, x20]
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	ldr	x0, [x23, x20]
	fmov	d0, #1.00000000
	mov	x1, x28
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	ldr	x0, [x23, x21]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x23, x20]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3051520
	ldr	x0, [x8, #2648]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldrsw	x20, [x8, #3508]
	ldr	x8, [x23, x20]
	str	x0, [x23, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, x20]
	adrp	x8, #3026944
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2696]
	adrp	x8, #3031040
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, x20]
	adrp	x8, #3026944
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, x21]
	ldr	x2, [x23, x20]
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x22, [sp, #88]
	ldr	x0, [x23, x22]
	ldr	x2, [x23, x21]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldr	x0, [x8, #2656]
	mov	x21, x8
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3055616
	ldrsw	x9, [x8, #3512]
	ldr	x8, [x23, x9]
	str	x0, [x23, x9]
	mov	x22, x9
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2674688
	ldr	x8, [x8, #504]
	ldr	d1, [x8]
	adrp	x8, #3026944
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #24.00000000
	ldr	x20, [sp, #48]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, x22]
	adrp	x8, #3026944
	ldr	x26, [x8, #3056]  // sel setFont:
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x27, x22
	str	x22, [sp, #56]
	ldr	x0, [x23, x22]
	adrp	x8, #3026944
	ldr	x22, [x8, #3072]  // sel setTextColor:
	mov	x1, x22
	str	x22, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x23, x27]
	adrp	x8, #3022848
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	str	x1, [sp, #16]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2656]
	mov	x1, x24
	mov	x19, x24
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldrsw	x28, [x8, #3516]
	ldr	x8, [x23, x28]
	str	x0, [x23, x28]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #3022848
	ldr	x21, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x23, x28]
	mov	x1, x26
	mov	x27, x26
	str	x26, [sp]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3022848
	ldr	x1, [x8, #3240]  // sel textMuted
	str	x1, [sp, #24]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x23, x28]
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x23, x28]
	adrp	x8, #3022848
	ldr	x26, [x8, #3312]  // sel setNumberOfLines:
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x23, x28]
	ldr	x22, [sp, #16]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldr	x0, [x8, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldrsw	x19, [x8, #3520]
	ldr	x8, [x23, x19]
	str	x0, [x23, x19]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	fmov	d0, #13.00000000
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x23, x19]
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3022848
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x23, x19]
	ldr	x27, [sp, #8]
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x23, x19]
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x23, x19]
	mov	x1, x22
	mov	x24, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldrsw	x22, [x8, #3524]
	ldr	x8, [x23, x22]
	str	x0, [x23, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	fmov	d0, #12.00000000
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, x22]
	ldr	x1, [sp]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, x22]
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, x22]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	ldr	x8, [sp, #56]
	ldr	x8, [x23, x8]
	str	x8, [sp, #384]
	ldr	x8, [x23, x28]
	str	x8, [sp, #392]
	ldr	x8, [x23, x19]
	str	x8, [sp, #400]
	ldr	x8, [x23, x22]
	str	x8, [sp, #408]
	adrp	x26, #3047424
	ldr	x0, [x26, #2592]
	adrp	x8, #3022848
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #384
	mov	x1, x19
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3022848
	ldr	x27, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #256
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L140348
	mov	x24, x0
	ldr	x8, [sp, #176]
	ldr	x20, [x8]
L1402e8:
	mov	x22, #0
L1402ec:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L140304
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L140304:
	ldr	x8, [sp, #168]
	ldr	x2, [x8, x22, lsl #3]
	ldr	x8, [sp, #88]
	ldr	x0, [x23, x8]
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	L1402ec
	add	x2, sp, #160
	sub	x3, x29, #256
	mov	x0, x21
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1402e8
L140348:
	mov	x22, x23
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x20, #3047424
	ldr	x0, [x20, #2576]
	adrp	x8, #3026944
	ldr	x21, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x1, x21
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #240]
	ldr	x0, [x20, #2576]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #248]
	ldr	x0, [x26, #2592]
	add	x2, sp, #240
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x2, sp, #96
	add	x3, sp, #256
	str	x19, [sp, #64]
	mov	x0, x19
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1404cc
	mov	x21, x0
	ldr	x8, [sp, #112]
	ldr	x23, [x8]
	str	x27, [sp, #56]
L14040c:
	mov	x20, #0
	adrp	x8, #3039232
	ldr	x24, [x8, #2368]  // sel swipe:
	adrp	x8, #3031040
	ldr	x25, [x8, #2016]  // sel unsignedIntegerValue
	nop
	ldr	x27, [x8, #3360]
L140428:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L140440
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L140440:
	ldr	x8, [sp, #104]
	ldr	x28, [x8, x20, lsl #3]
	adrp	x8, #3047424
	ldr	x0, [x8, #3736]
	bl	imp_objc_alloc
	ldr	x1, [sp, #80]
	mov	x19, x22
	mov	x2, x22
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x8, [sp, #88]
	ldr	x0, [x22, x8]
	ldr	x1, [sp, #72]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x21
	b.lo	L140428
	add	x2, sp, #96
	add	x3, sp, #256
	ldp	x1, x0, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L14040c
L1404cc:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x23, x22
	ldr	x8, [sp, #88]
	ldr	x19, [x22, x8]
	adrp	x8, #3047424
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	ldr	x1, [sp, #80]
	mov	x2, x22
	ldr	x3, [sp, #32]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #2264]  // sel fill
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x20, [sp, #40]
L140534:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2670592
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L140580
	mov	x0, x23
	add	sp, sp, #560
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L140580:
	bl	imp___stack_chk_fail

// @function 140584 CLDBadgeCardView -fill v16@0:8
CLDBadgeCardView_fill_140584:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2670592
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3480]
	ldr	x0, [x0, x8]
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3484]
	ldr	x2, [x19, x8]
	adrp	x8, #3022848
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x23, #3047424
	ldr	x21, [x23, #2640]
	adrp	x8, #3026944
	ldr	x1, [x8, #2672]  // sel c1
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3026944
	ldr	x22, [x8, #2680]  // sel colorFromHex:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x23, [x23, #2640]
	adrp	x8, #3035136
	ldr	x1, [x8, #1800]  // sel c2
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	adrp	x8, #3022848
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	adrp	x21, #3047424
	ldr	x0, [x21, #2592]
	adrp	x8, #3022848
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3504]
	ldr	x0, [x19, x8]
	adrp	x8, #3022848
	ldr	x25, [x8, #4064]  // sel setColors:
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3022848
	ldr	x27, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1179648
	ldr	d0, [x8, #1632]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	stp	x22, x0, [sp]
	fmov	d0, xzr
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	ldr	x0, [x21, #2592]
	add	x2, sp, #8
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3496]
	ldr	x0, [x19, x8]
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3508]
	ldr	x0, [x19, x8]
	mov	x1, x20
	bl	sub_13e374
	adrp	x8, #3026944
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3512]
	ldr	x0, [x19, x8]
	adrp	x8, #3022848
	ldr	x23, [x8, #3192]  // sel setText:
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x25, [x8, #2664]  // sel desc
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L140834
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w26, #0
	mov	w21, #1
	b	L14084c
L140834:
	adrp	x0, #2846720  // str "\u041a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436 skytok."
	add	x0, x0, #2144
	bl	sub_38ac0
	mov	x25, x0
	mov	w21, #0
	mov	w26, #1
L14084c:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3516]
	ldr	x0, [x19, x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w26, L140878
	mov	x0, x25
	bl	imp_objc_release
L140878:
	cbz	w21, L140884
	mov	x0, x25
	bl	imp_objc_release
L140884:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3047424
	ldr	x0, [x8, #2784]
	adrp	x8, #3022848
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3026944
	ldr	x26, [x8, #2656]  // sel grantedAt
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cbz	x25, L1409fc
	adrp	x8, #3047424
	ldr	x0, [x8, #2864]
	adrp	x8, #3022848
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3047424
	ldr	x0, [x8, #3392]
	adrp	x8, #3031040
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #2781184  // str "ru_RU"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3031040
	ldr	x1, [x8, #128]  // sel setLocale:
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3026944
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2846720  // str "d MMMM yyyy"
	add	x2, x2, #2176
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x0, #2846720  // str "\u0414\u0430\u0442\u0430: "
	add	x0, x0, #2208
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #344]  // sel stringFromDate:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x28
	mov	x28, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	mov	x28, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1409fc:
	adrp	x8, #3035136
	ldr	x1, [x8, #712]  // sel external
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L140a44
	adrp	x0, #2846720  // str "\u0417\u043d\u0430\u0447\u043e\u043a \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043c\u043e\u0434\u0430"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3520]
	ldr	x0, [x19, x8]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	b	L140ac8
L140a44:
	adrp	x8, #3022848
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, L140a80
	adrp	x8, #3022848
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2768896  // str "\n"
	add	x2, x2, #1024
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w26, #0
	mov	w21, #1
	b	L140a98
L140a80:
	adrp	x0, #2846720  // str "\u0412\u044b\u0434\u0430\u043d \u0434\u043e \u043f\u043e\u044f\u0432\u043b\u0435\u043d\u0438\u044f \u0438\u0441\u0442\u043e\u0440\u0438\u0438 \u0432\u044b\u0434\u0430\u0447\u0438"
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x25, x0
	mov	w21, #0
	mov	w26, #1
L140a98:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3520]
	ldr	x0, [x19, x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w26, L140ac4
	mov	x0, x25
	bl	imp_objc_release
L140ac4:
	cbz	w21, L140ad0
L140ac8:
	mov	x0, x25
	bl	imp_objc_release
L140ad0:
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3524]
	ldr	x0, [x19, x8]
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3031040
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2670592
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L140b50
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L140b50:
	bl	imp___stack_chk_fail

// @function 140b54 CLDBadgeCardView -layoutSubviews v16@0:8
CLDBadgeCardView_layoutSubviews_140b54:
	sub	sp, sp, #208
	stp	d15, d14, [sp, #48]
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
	mov	x19, x0
	adrp	x8, #3051520
	ldr	x8, [x8, #1504]
	stp	x0, x8, [sp, #32]
	adrp	x8, #3026944
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #32
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3022848
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x8, #-4591419820104220672
	fmov	d0, x8
	fadd	d1, d2, d0
	adrp	x8, #1556480
	ldr	d2, [x8, #1920]
	fminnm	d8, d1, d2
	fadd	d9, d8, d0
	mov	x8, #-4588323595360403456
	fmov	d0, x8
	fadd	d0, d8, d0
	fmov	d14, #0.50000000
	fmul	d0, d0, d14
	adrp	x8, #3051520
	ldrsw	x23, [x8, #3500]
	ldr	x0, [x19, x23]
	adrp	x8, #3022848
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x8, #4635048441494372352
	fmov	d2, x8
	fmov	d1, #30.00000000
	mov	x1, x21
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3022848
	ldr	x28, [x8, #2984]  // sel layer
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, xzr
	mov	x20, x1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #3022848
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	str	x1, [sp, #16]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	str	x22, [sp, #24]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldrsw	x27, [x8, #3504]
	ldr	x0, [x19, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldrsw	x26, [x8, #3508]
	ldr	x0, [x19, x26]
	adrp	x8, #3026944
	ldr	x25, [x8, #256]  // sel tag
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L140d50
	ldr	x0, [x19, x26]
	adrp	x8, #3022848
	ldr	x1, [x8, #3592]  // sel image
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x28
	mov	x28, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #2136]  // sel CGImage
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	mov	x28, x24
	bl	imp_objc_release
	cbz	x22, L140d50
	ldr	x0, [x19, x27]
	adrp	x8, #3022848
	ldr	x24, [x8, #3160]  // sel setHidden:
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	adrp	x8, #3026944
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L140e8c
	mov	x0, x23
	bl	imp_objc_retain
	b	L140ea4
L140d50:
	ldr	x0, [x19, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w2, eq
	ldr	x0, [x19, x27]
	adrp	x8, #3022848
	ldr	x22, [x8, #3160]  // sel setHidden:
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	adrp	x8, #3026944
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	ldr	x24, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d0, d2, d14
	ldr	x0, [x19, x27]
	mov	x27, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x0, [x19, x23]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x22, #2
	b.eq	L140df0
	fmov	d4, #19.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
L140df0:
	ldr	x0, [x19, x26]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #2
	mov	w8, #1
	cinc	x2, x8, eq
	ldr	x0, [x19, x26]
	adrp	x8, #3022848
	ldr	x1, [x8, #3016]  // sel setContentMode:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	ldr	x1, [sp, #16]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d10, xzr
	cmp	x0, #2
	b.ne	L140e64
	ldr	x0, [x19, x26]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #1179648
	ldr	d0, [x8, #3144]
	fmul	d10, d2, d0
L140e64:
	ldr	x0, [x19, x26]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	b	L140f50
L140e8c:
	adrp	x8, #3047424
	ldr	x0, [x8, #3496]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L140ea4:
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	ldr	x20, [sp, #24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3026944
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x8, [x8, #944]
	ldr	x2, [x8]
	adrp	x8, #3031040
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x27, x20
	adrp	x8, #3026944
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
L140f50:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3051520
	ldrsw	x8, [x8, #3512]
	ldr	x0, [x19, x8]
	mov	x8, #4638426141214900224
	fmov	d1, x8
	fmov	d10, #24.00000000
	fmov	d3, #30.00000000
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3051520
	ldrsw	x23, [x8, #3516]
	ldr	x0, [x19, x23]
	adrp	x8, #3026944
	ldr	x22, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d11, x8
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	v12.16b, v1.16b
	ldr	x0, [x19, x23]
	mov	x8, #4639833516098453504
	fmov	d13, x8
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #14.00000000
	fadd	d0, d12, d0
	fadd	d12, d0, d13
	adrp	x8, #3051520
	ldrsw	x23, [x8, #3520]
	ldr	x0, [x19, x23]
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	v11.16b, v1.16b
	ldr	x0, [x19, x23]
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x23, [x8, #3524]
	ldr	x0, [x19, x23]
	adrp	x8, #3018752
	ldr	x22, [x8, #3600]  // sel text
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	fmov	d0, #12.00000000
	fmov	d1, #26.00000000
	fcsel	d0, d1, d0, eq
	fadd	d0, d11, d0
	fadd	d10, d12, d0
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1410a8
	ldr	x0, [x19, x23]
	fmov	d0, #24.00000000
	fmov	d3, #16.00000000
	mov	x1, x21
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x8, #4629981891913580544
	fmov	d0, x8
	fadd	d10, d10, d0
L1410a8:
	adrp	x8, #3047424
	ldrsw	x22, [x8, #3492]
	ldr	x0, [x19, x22]
	adrp	x8, #3026944
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d8, d2, d14
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d1, d3, d14
	ldr	x0, [x19, x22]
	adrp	x8, #3022848
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3496]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #208
	ret

// @function 141154 CLDBadgeCardView -swipe: v24@0:8@16
CLDBadgeCardView_swipe__141154:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3047424
	ldrsw	x22, [x8, #3480]
	ldr	x0, [x20, x22]
	adrp	x8, #3018752
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L1412ac
	adrp	x8, #3035136
	ldr	x1, [x8, #2376]  // sel direction
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x23, [x8, #3484]
	ldr	x24, [x20, x23]
	cmp	x0, #2
	b.ne	L1411d4
	fmov	d8, #-24.00000000
	mov	w8, #1
	b	L1411e8
L1411d4:
	ldr	x0, [x20, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	fmov	d8, #24.00000000
L1411e8:
	add	x24, x8, x24
	ldr	x0, [x20, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	udiv	x8, x24, x0
	msub	x8, x8, x0, x24
	str	x8, [x20, x23]
	adrp	x8, #3043328
	ldr	x0, [x8, #2720]
	adrp	x8, #3018752
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3018752
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3043328
	ldr	x0, [x8, #2744]
	adrp	x8, #2666496
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x9, #1175552
	ldr	d0, [x9, #1600]
	str	d0, [sp, #56]
	adr	x9, #128
	nop
	adrp	x10, #2666496
	add	x10, x10, #3360
	stp	x9, x10, [sp, #64]
	str	x20, [sp, #80]
	str	d8, [sp, #88]
	str	x8, [sp]
	str	d0, [sp, #8]
	adr	x8, #216
	nop
	adrp	x9, #2740224
	add	x9, x9, #3512
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	str	d8, [sp, #40]
	adrp	x8, #3022848
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	adrp	x8, #1175552
	ldr	d0, [x8, #2976]
	add	x2, sp, #48
	mov	x3, sp
	bl	imp_objc_msgSend
L1412ac:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #176
	ret

// @function 1414b8 CLDBadgeCardView -present v16@0:8
CLDBadgeCardView_present_1414b8:
	sub	sp, sp, #400
	stp	d9, d8, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x19, x0
	add	x21, sp, #128
	adrp	x8, #3022848
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3488]
	ldr	x0, [x19, x8]
	adrp	x8, #3022848
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3047424
	ldrsw	x22, [x8, #3492]
	ldr	x0, [x19, x22]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1175552
	ldr	d0, [x8, #1992]
	sub	x8, x29, #112
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, x22]
	ldp	q0, q1, [x21, #144]
	stp	q0, q1, [x21, #96]
	ldr	q0, [x21, #176]
	str	q0, [x21, #128]
	adrp	x8, #3018752
	ldr	x20, [x8, #3712]  // sel setTransform:
	sub	x2, x29, #160
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1175552
	ldr	d0, [x8, #1576]
	add	x8, sp, #176
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3500]
	ldr	x0, [x19, x8]
	ldp	q0, q1, [x21, #48]
	str	q0, [sp, #128]
	ldr	q0, [x21, #80]
	stp	q1, q0, [x21, #16]
	add	x2, sp, #128
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3043328
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3022848
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3022848
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x21, #3043328
	ldr	x0, [x21, #2744]
	adrp	x22, #2666496
	ldr	x22, [x22, #768]
	str	x22, [sp, #88]
	adrp	x8, #1175552
	ldr	d8, [x8, #1600]
	adr	x8, #232
	nop
	adrp	x23, #2666496
	add	x23, x23, #2368
	str	d8, [sp, #96]
	stp	x8, x23, [sp, #104]
	str	x19, [sp, #120]
	adrp	x8, #3022848
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #88
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2744]
	str	x22, [sp, #48]
	adr	x8, #208
	nop
	str	d8, [sp, #56]
	stp	x8, x23, [sp, #64]
	str	x19, [sp, #80]
	adrp	x8, #3018752
	ldr	x20, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1175552
	ldr	d2, [x8, #2304]
	fmov	d0, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #48
	mov	x1, x20
	mov	v3.16b, v0.16b
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2744]
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #244
	nop
	stp	x8, x23, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #1175552
	ldr	d0, [x8, #1624]
	nop
	ldr	d1, [x8, #1712]
	nop
	ldr	d2, [x8, #1616]
	nop
	ldr	d3, [x8, #1568]
	add	x3, sp, #8
	mov	x1, x20
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	d9, d8, [sp, #320]
	add	sp, sp, #400
	ret

// @function 1417b4 CLDBadgeCardView -dismiss v16@0:8
CLDBadgeCardView_dismiss_1417b4:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3043328
	ldr	x8, [x8, #2744]
	adrp	x9, #2666496
	ldr	x9, [x9, #768]
	stp	x0, x9, [sp, #32]
	adrp	x10, #1175552
	ldr	d0, [x10, #1600]
	str	d0, [sp, #48]
	adr	x10, #96
	nop
	adrp	x11, #2666496
	add	x11, x11, #2368
	stp	x10, x11, [sp, #56]
	str	x0, [sp, #72]
	str	x9, [sp]
	adr	x9, #236
	nop
	adrp	x10, #2666496
	add	x10, x10, #3584
	str	d0, [sp, #8]
	stp	x9, x10, [sp, #16]
	adrp	x9, #3022848
	ldr	x1, [x9, #1256]  // sel animateWithDuration:animations:completion:
	adrp	x9, #1175552
	ldr	d0, [x9, #1792]
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	add	sp, sp, #96
	ret

// @function 1418f8 CLDBadgeCardView -.cxx_destruct v16@0:8
CLDBadgeCardView__cxx_destruct_1418f8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3524]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3520]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3516]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3512]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3508]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3496]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3504]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3500]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3492]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3488]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3047424
	ldrsw	x8, [x8, #3480]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
