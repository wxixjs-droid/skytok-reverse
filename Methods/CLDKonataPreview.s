// @function 1d0d10 CLDKonataPreview -plate: @24@0:8d16
CLDKonataPreview_plate__1d0d10:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #2457600
	ldr	x0, [x8, #2744]
	adrp	x8, #2433024
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2457600
	ldr	x0, [x8, #2696]
	adrp	x8, #2437120
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d0, #1.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	adrp	x8, #2433024
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1d0df4 CLDKonataPreview -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDKonataPreview_initWithFrame__1d0df4:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2080768
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	adrp	x8, #2461696
	ldr	x8, [x8, #1592]
	stp	x0, x8, [sp, #16]
	adrp	x8, #2433024
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #16
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1d149c
	adrp	x8, #2433024
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #22.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldr	x0, [x8, #2832]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2465792
	ldrsw	x26, [x8, #272]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2457600
	ldr	x0, [x8, #2696]
	mov	x21, x8
	adrp	x8, #2437120
	ldr	x23, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	nop
	ldr	d0, #587748
	nop
	ldr	d1, #589100
	nop
	ldr	d9, #587820
	fmov	d8, #1.00000000
	mov	x1, x23
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #2433024
	ldr	x25, [x8, #3136]  // sel CGColor
	mov	x1, x25
	str	x25, [sp]
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	ldr	x0, [x21, #2696]
	nop
	ldr	d0, #587516
	nop
	ldr	d1, #588820
	nop
	ldr	d2, #587564
	mov	x1, x23
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	adrp	x28, #2457600
	ldr	x0, [x28, #2592]
	adrp	x8, #2433024
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #56
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x19, x26]
	adrp	x8, #2433024
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x2, [x19, x26]
	adrp	x8, #2433024
	ldr	x1, [x8]  // sel addSublayer:
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x24, [x8, #3552]  // sel plate:
	nop
	ldr	d0, #587272
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2461696
	ldrsw	x9, [x8, #276]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2461696
	ldrsw	x9, [x8, #280]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	fmov	d9, #0.25000000
	mov	x0, x19
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #32]
	mov	x0, x19
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #40]
	mov	x0, x19
	mov	x1, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #48]
	ldr	x0, [x28, #2592]
	add	x2, sp, #32
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2461696
	ldrsw	x9, [x8, #284]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	fmov	d0, xzr
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2461696
	ldrsw	x22, [x8, #288]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x21, #2453504
	ldr	x0, [x21, #2640]
	adrp	x8, #2428928
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2428928
	ldr	x24, [x8, #3096]  // sel accentBright
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2428928
	ldr	x25, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #589940
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2428928
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x21, #2640]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	nop
	ldr	d0, #586672
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	ldr	x28, [sp]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x0, [x19, x22]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x0, [x8, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2461696
	ldrsw	x21, [x8, #292]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #2428928
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2297856  // str "cld.wave"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	adrp	x8, #2453504
	ldr	x0, [x8, #2696]
	adrp	x8, #2428928
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x21]
	adrp	x8, #2437120
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	nop
	ldr	d0, #586452
	bl	sub_1c5c84
	ldr	x0, [x19, x21]
	adrp	x8, #2433024
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	nop
	ldr	d0, #588436
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x21]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x0, [x8, #2784]
	adrp	x8, #2428928
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2461696
	ldrsw	x9, [x8, #296]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x0, [x8, #3616]
	bl	imp_objc_alloc
	adrp	x8, #2449408
	ldr	x3, [x8, #2936]  // sel pan:
	adrp	x8, #2433024
	ldr	x20, [x8, #3880]  // sel initWithTarget:action:
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2433024
	ldr	x22, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2449408
	ldr	x3, [x8, #424]  // sel reset
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3560]  // sel setNumberOfTapsRequired:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1d149c:
	ldr	x8, [sp, #72]
	adrp	x9, #2076672
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d14dc
	mov	x0, x19
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #192
	ret
L1d14dc:
	bl	imp___stack_chk_fail

// @function 1d14e0 CLDKonataPreview -setCount: v24@0:8q16
CLDKonataPreview_setCount__1d14e0:
	adrp	x8, #2461696
	ldrsw	x8, [x8, #300]
	str	x2, [x0, x8]
	adrp	x8, #2437120
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	b	imp_objc_msgSend

// @function 1d14f8 CLDKonataPreview -setOffset: v24@0:8d16
CLDKonataPreview_setOffset__1d14f8:
	adrp	x8, #1261568
	ldr	d1, [x8, #3368]
	fmaxnm	d0, d0, d1
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fmin	d0, d0, d1
	adrp	x8, #2461696
	ldrsw	x8, [x8, #304]
	str	d0, [x0, x8]
	adrp	x8, #2437120
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	b	imp_objc_msgSend

// @function 1d1528 CLDKonataPreview -layoutSubviews v16@0:8
CLDKonataPreview_layoutSubviews_1d1528:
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
	mov	x19, x0
	adrp	x8, #2076672
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #2457600
	ldr	x8, [x8, #1592]
	stp	x0, x8, [sp, #96]
	adrp	x8, #2433024
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	add	x0, sp, #96
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2428928
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v13.16b, v2.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	nop
	ldr	d0, #586104
	adrp	x20, #2453504
	ldr	x0, [x20, #2856]
	adrp	x8, #2433024
	ldr	x1, [x8, #216]  // sel begin
	fdiv	d8, d3, d0
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #2433024
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldrsw	x8, [x8, #272]
	ldr	x0, [x19, x8]
	adrp	x8, #2428928
	ldr	x23, [x8, #3120]  // sel setFrame:
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d0, #14.00000000
	fmul	d9, d8, d0
	adrp	x8, #1261568
	ldr	d0, [x8, #3480]
	fmul	d1, d8, d0
	fmov	d14, #0.50000000
	fmul	d2, d13, d14
	fmov	d0, #9.00000000
	fmul	d10, d8, d0
	adrp	x8, #2461696
	ldrsw	x20, [x8, #276]
	ldr	x0, [x19, x20]
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #1261568
	ldr	d0, [x8, #3488]
	fmul	d1, d8, d0
	nop
	ldr	d0, #588448
	fmul	d2, d13, d0
	adrp	x8, #2461696
	ldrsw	x21, [x8, #280]
	ldr	x0, [x19, x21]
	str	x23, [sp, #8]
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	ldr	x9, [x19, x20]
	ldr	x8, [x19, x21]
	stp	x9, x8, [sp, #160]
	adrp	x8, #2453504
	ldr	x0, [x8, #2592]
	adrp	x8, #2428928
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #160
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2428928
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #176
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1d1788
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
L1d16ec:
	mov	x28, #0
	adrp	x8, #2428928
	ldr	x25, [x8, #2984]  // sel layer
	nop
	ldr	x26, [x8, #2992]
L1d1700:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1d1718
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1d1718:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d9, d3, d14
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L1d1700
	add	x2, sp, #32
	add	x3, sp, #176
	mov	x0, x21
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1d16ec
L1d1788:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2461696
	ldrsw	x20, [x8, #284]
	ldr	x0, [x19, x20]
	adrp	x27, #2428928
	ldr	x21, [x27, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x9, #2428928
	cbz	x0, L1d18c0
	mov	x23, #0
	mov	x25, #0
	mov	x8, #-4591982770057641984
	fmov	d0, x8
	fmul	d0, d8, d0
	fadd	d9, d13, d0
	mov	x8, #4629700416936869888
	fmov	d0, x8
	fmul	d10, d8, d0
	ldr	x26, [x9, #3632]
	fmov	d0, #16.00000000
	fmul	d11, d8, d0
	adrp	x8, #2428928
	ldr	x9, [x8, #2984]  // sel layer
	nop
	ldr	x8, [x8, #2992]
	stp	x8, x9, [sp, #16]
	ldr	x21, [x27, #3520]
	fmov	d15, #7.00000000
	ldr	x24, [sp, #8]
L1d1804:
	ucvtf	d0, x23
	fadd	d0, d0, d15
	fmul	d12, d8, d0
	ldr	x0, [x19, x20]
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	mov	v0.16b, v9.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #16]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x25, x25, #1
	ldr	x0, [x19, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x23, x23, #56
	cmp	x25, x0
	b.lo	L1d1804
	mov	x25, x24
	ldp	x23, x24, [sp, #16]
	b	L1d18d4
L1d18c0:
	adrp	x8, #2428928
	ldr	x24, [x8, #2984]  // sel layer
	nop
	ldr	x23, [x8, #2992]
	ldr	x25, [sp, #8]
L1d18d4:
	fmov	d0, #12.00000000
	fmul	d0, d8, d0
	adrp	x8, #1261568
	ldr	d1, [x8, #3496]
	fmul	d1, d8, d1
	fmov	d2, #-24.00000000
	fmul	d2, d8, d2
	fadd	d2, d13, d2
	mov	x8, #4632796641680687104
	fmov	d3, x8
	fmul	d3, d8, d3
	adrp	x8, #2461696
	ldrsw	x20, [x8, #288]
	ldr	x0, [x19, x20]
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d0, #27.00000000
	fmul	d9, d8, d0
	ldr	x0, [x19, x20]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2461696
	ldrsw	x8, [x8, #304]
	ldr	d0, [x19, x8]
	adrp	x8, #1261568
	ldr	d1, [x8, #3504]
	fadd	d0, d0, d1
	str	d8, [sp, #24]
	fmul	d15, d8, d0
	adrp	x8, #2453504
	ldr	x0, [x8, #3200]
	adrp	x8, #2433024
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	fmov	d10, xzr
	fmov	d0, xzr
	mov	v1.16b, v15.16b
	bl	imp_objc_msgSend
	fcmp	d13, #0.0
	b.lt	L1d19fc
	adrp	x8, #2433024
	ldr	x24, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	d8, #584836
	nop
	ldr	d9, #585268
	fmov	d11, #3.50000000
	fmov	d12, #2.00000000
L1d19c8:
	fdiv	d0, d10, d8
	fadd	d0, d0, d0
	fmul	d0, d0, d9
	bl	imp_sin
	fmul	d0, d0, d11
	fadd	d1, d15, d0
	mov	x0, x23
	mov	x1, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d10, d10, d12
	fcmp	d10, d13
	b.ls	L1d19c8
L1d19fc:
	mov	v8.16b, v15.16b
	adrp	x8, #2461696
	ldrsw	x20, [x8, #292]
	ldr	x0, [x19, x20]
	nop
	ldr	d0, #584776
	bl	sub_1c5c84
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	adrp	x8, #2433024
	ldr	x1, [x8, #4048]  // sel CGPath
	str	x0, [sp]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	adrp	x8, #2433024
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	adrp	x8, #2453504
	ldr	x0, [x8, #2856]
	adrp	x8, #2433024
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldrsw	x22, [x8, #296]
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldrsw	x20, [x8, #300]
	ldr	x8, [x19, x20]
	cmp	x0, x8
	b.ge	L1d1b44
	adrp	x8, #2428928
	ldr	x23, [x8, #3088]  // sel initWithImage:
	nop
	ldr	x24, [x8, #3016]
	nop
	ldr	x25, [x8, #3032]
	nop
	ldr	x26, [x8, #3936]
L1d1ab8:
	adrp	x8, #2453504
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x27, x0
	bl	sub_1c5ae4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x8, [x19, x20]
	cmp	x0, x8
	b.lt	L1d1ab8
L1d1b44:
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x8, [x19, x20]
	cmp	x0, x8
	b.le	L1d1bc0
	adrp	x8, #2433024
	ldr	x23, [x8, #1448]  // sel lastObject
	nop
	ldr	x24, [x8, #1248]
	nop
	ldr	x25, [x8, #1456]
L1d1b74:
	ldr	x0, [x19, x22]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x8, [x19, x20]
	cmp	x0, x8
	b.gt	L1d1b74
L1d1bc0:
	adrp	x8, #1261568
	ldr	q0, [x8, #3536]
	nop
	ldr	q1, [x8, #3552]
	stp	q0, q1, [sp, #112]
	mov	x8, #211106232532992
	movk	x8, #16464, lsl #48
	str	x8, [sp, #144]
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d13, [sp, #16]
	ldr	x28, [sp, #8]
	cbz	x0, L1d1cec
	mov	x23, #0
	adrp	x8, #2428928
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x20, #-3689348814741910324
	movk	x20, #52429
	mov	x26, #-40
	add	x27, sp, #112
	nop
	ldr	d15, #584200
	nop
	ldr	d13, #586808
	nop
	ldr	d9, #585776
L1d1c2c:
	umulh	x8, x23, x20
	lsr	x8, x8, #2
	madd	x8, x8, x26, x27
	ldr	d0, [x8, x23, lsl #3]
	ldr	d1, [sp, #24]
	fmul	d10, d1, d0
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #5
	fmov	d0, #1.00000000
	fcsel	d0, d15, d0, hi
	fmul	d10, d10, d0
	ucvtf	d0, x23
	fadd	d0, d0, d14
	fmul	d11, d0, d13
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	fdiv	d0, d11, d0
	fadd	d0, d0, d9
	ldr	d1, [sp, #16]
	fmul	d0, d1, d0
	fmul	d1, d10, d14
	fsub	d11, d0, d1
	fsub	d12, d8, d10
	ldr	x0, [x19, x22]
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x28
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x0, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L1d1c2c
L1d1cec:
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2076672
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d1d3c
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
L1d1d3c:
	bl	imp___stack_chk_fail

// @function 1d1d40 CLDKonataPreview -pan: v24@0:8@16
CLDKonataPreview_pan__1d1d40:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #584108
	adrp	x8, #2433024
	ldr	x21, [x8, #1400]  // sel state
	fdiv	d8, d3, d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x24, #2461696
	cmp	x0, #1
	b.ne	L1d1dbc
	ldrsw	x8, [x24, #304]
	ldr	x9, [x20, x8]
	adrp	x8, #2461696
	ldrsw	x8, [x8, #308]
	str	x9, [x20, x8]
	b	L1d1dc4
L1d1dbc:
	adrp	x8, #2461696
	ldrsw	x8, [x8, #308]
L1d1dc4:
	ldr	d9, [x20, x8]
	adrp	x8, #2437120
	ldr	x1, [x8, #2072]  // sel translationInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #584088
	fmax	d0, d8, d0
	fdiv	d0, d1, d0
	fadd	d0, d9, d0
	adrp	x8, #2449408
	ldr	x1, [x8, #3568]  // sel setOffset:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1d1e1c
	mov	w21, #1
	b	L1d1e30
L1d1e1c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #4
	cset	w21, eq
L1d1e30:
	adrp	x8, #2449408
	ldr	x22, [x8, #3576]  // sel onOffset
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L1d1e8c
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldrsw	x8, [x24, #304]
	ldr	d0, [x20, x8]
	ldr	x8, [x0, #16]
	mov	x1, x21
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
L1d1e8c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 1d1ea8 CLDKonataPreview -reset v16@0:8
CLDKonataPreview_reset_1d1ea8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #3568]  // sel setOffset:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #2453504
	ldr	x0, [x8, #2720]
	adrp	x8, #2428928
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x20, [x8, #3576]  // sel onOffset
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1d1f5c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x0, #16]
	fmov	d0, xzr
	mov	w1, #1
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1d1f5c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1d1fa8 CLDKonataPreview -.cxx_destruct v16@0:8
CLDKonataPreview__cxx_destruct_1d1fa8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2461696
	ldrsw	x8, [x8, #312]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2461696
	ldrsw	x8, [x8, #296]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2461696
	ldrsw	x8, [x8, #292]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2461696
	ldrsw	x8, [x8, #284]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2457600
	ldrsw	x8, [x8, #288]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2457600
	ldrsw	x8, [x8, #280]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2457600
	ldrsw	x8, [x8, #276]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2457600
	ldrsw	x8, [x8, #272]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
