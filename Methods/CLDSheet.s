// @function 5a130 CLDSheet +sheetWithTitle:subtitle:fill: @40@0:8@16@24@?32
CLDSheet_class_sheetWithTitle_subtitle_fill__5a130:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x4
	mov	x19, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3964928
	ldr	x19, [x8, #3184]  // sel new
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2392]
	ldr	x21, [x0, x8]
	str	x22, [x0, x8]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2396]
	ldr	x21, [x19, x8]
	str	x23, [x19, x8]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2400]
	ldr	x0, [x19, x8]
	str	x20, [x19, x8]
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	x0, x19
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 5a250 CLDSheet -presentFrom: v24@0:8@16
CLDSheet_presentFrom__5a250:
	adrp	x8, #3973120
	ldr	x1, [x8, #1848]  // sel presentFrom:attempt:
	mov	w3, #0
	b	imp_objc_msgSend

// @function 5a260 CLDSheet -presentFrom:attempt: v28@0:8@16i24
CLDSheet_presentFrom_attempt__5a260:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3964928
	ldr	x25, [x22, #3816]  // sel presentedViewController
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x28, #3969024
	cbz	x0, L5a384
	ldr	x23, [x28, #1296]
	ldr	x24, [x22, #3816]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x22, x19
	tbnz	w27, #0, L5a398
	mov	x22, x19
L5a304:
	mov	x26, x22
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L5a38c
	mov	x25, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x24
	tbz	w27, #0, L5a304
	b	L5a398
L5a384:
	mov	x22, x19
	b	L5a390
L5a38c:
	mov	x26, #0
L5a390:
	mov	x0, x26
	bl	imp_objc_release
L5a398:
	adrp	x8, #3989504
	ldr	x0, [x8, #2728]
	adrp	x8, #3964928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L5a3d4
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2404]
	ldrb	w8, [x22, x8]
	cbnz	w8, L5a3e4
L5a3d4:
	ldr	x1, [x28, #1296]
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L5a3ec
L5a3e4:
	mov	w0, #1
	b	L5a3fc
L5a3ec:
	adrp	x8, #3969024
	ldr	x1, [x8, #1288]  // sel isBeingPresented
	mov	x0, x22
	bl	imp_objc_msgSend
L5a3fc:
	cmp	w21, #24
	b.gt	L5a498
	cbz	w0, L5a498
	add	x0, sp, #56
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #46080
	movk	w1, #1220, lsl #16
	bl	imp_dispatch_time
	mov	x23, x0
	adrp	x8, #3612672
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2121728
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #164
	nop
	adrp	x9, #3678208
	add	x9, x9, #1200
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #40
	add	x1, sp, #56
	mov	x0, x24
	bl	imp_objc_copyWeak
	str	x20, [sp, #32]
	str	w21, [sp, #48]
	adrp	x1, #3612672
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x23
	bl	imp_dispatch_after
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	b	L5a4b4
L5a498:
	adrp	x8, #3964928
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x22
	mov	x2, x20
	mov	w3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
L5a4b4:
	mov	x0, x22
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

// @function 5a530 CLDSheet -dealloc v16@0:8
CLDSheet_dealloc_5a530:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3989504
	ldr	x0, [x8, #2616]
	adrp	x8, #3964928
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3973120
	ldr	x1, [x8, #880]  // sel removeObserver:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x8, [x8, #1344]
	stp	x19, x8, [sp]
	adrp	x8, #3973120
	ldr	x1, [x8, #888]  // sel dealloc
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 5a5a8 CLDSheet -viewDidLoad v16@0:8
CLDSheet_viewDidLoad_5a5a8:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #928
	mov	x20, x0
	adrp	x8, #3612672
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #3993600
	ldr	x8, [x8, #1344]
	str	x0, [sp, #648]
	str	x8, [sp, #656]
	adrp	x8, #3964928
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #648
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3989504
	ldr	x0, [x8, #2640]
	adrp	x8, #3964928
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x23, #3989504
	ldr	x0, [x23, #2696]
	adrp	x8, #3964928
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3964928
	ldr	x22, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x26, #3989504
	ldr	x0, [x26, #2744]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #3008]  // sel bounds
	str	x21, [sp, #640]
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3964928
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldrsw	x27, [x8, #2408]
	ldr	x8, [x20, x27]
	str	x0, [x20, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x27]
	adrp	x8, #3964928
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x19, [x23, #2696]
	adrp	x8, #3969024
	ldr	x21, [x8, #4032]  // sel design
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2121728
	adrp	x23, #2121728
	cmp	x0, #1
	b.ne	L5a710
	mov	x25, x8
	ldr	d1, [x8, #3144]
	b	L5a734
L5a710:
	mov	x25, x8
	adrp	x8, #3973120
	ldr	x1, [x8, #1856]  // sel nothingLight
	mov	x0, x28
	bl	imp_objc_msgSend
	cmp	w0, #0
	ldr	d0, [x23, #1880]
	fmov	d1, #0.50000000
	fcsel	d1, d0, d1, ne
L5a734:
	adrp	x8, #3969024
	ldr	x23, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d0, xzr
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, x27]
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, x27]
	adrp	x8, #3969024
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x19, [x20, x27]
	adrp	x8, #3989504
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #3973120
	ldr	x3, [x8, #1864]  // sel dimTapped
	adrp	x8, #3969024
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x2, [x20, x27]
	adrp	x8, #3964928
	ldr	x24, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #640]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3989504
	ldr	x0, [x8, #3600]
	bl	imp_objc_alloc
	mov	x19, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L5a810
	fmov	d0, #20.00000000
	b	L5a830
L5a810:
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	mov	x8, #4629981891913580544
	fmov	d0, x8
	fmov	d1, #30.00000000
	fcsel	d0, d0, d1, eq
L5a830:
	adrp	x8, #3973120
	ldr	x1, [x8, #1872]  // sel initWithRadius:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldrsw	x19, [x8, #2412]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #3973120
	ldr	x1, [x8, #1880]  // sel setElevated:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #3964928
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	str	x1, [sp, #632]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #3973120
	ldr	x1, [x8, #1888]  // sel setAccessibilityViewIsModal:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x20, x19]
	ldr	x0, [sp, #640]
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x19, [sp, #528]
	ldr	x0, [x20, x19]
	adrp	x8, #3964928
	ldr	x1, [x8, #2968]  // sel contentView
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x26, #2744]
	adrp	x8, #3964928
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #600]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x19, #3964928
	cmp	x0, #2
	str	x24, [sp, #616]
	b.ne	L5a954
	ldr	x1, [x19, #3064]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2121728
	ldr	d0, [x8, #1880]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x24, [sp, #616]
	bl	imp_objc_release
	b	L5a988
L5a954:
	adrp	x8, #3989504
	ldr	x0, [x8, #2696]
	ldr	d1, [x25, #3144]
	fmov	d0, #1.00000000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
L5a988:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #2.50000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #632]
	mov	w2, #0
	bl	imp_objc_msgSend
	str	x27, [sp, #624]
	mov	x0, x27
	mov	x1, x24
	str	x26, [sp, #584]
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #3989504
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #600]
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3993600
	ldrsw	x27, [x8, #2392]
	ldr	x2, [x20, x27]
	adrp	x8, #3964928
	ldr	x22, [x8, #3192]  // sel setText:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	fmov	d0, #19.00000000
	fmov	d1, #16.00000000
	fcsel	d0, d1, d0, eq
	adrp	x8, #3612672
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3964928
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3964928
	ldr	x23, [x8, #3056]  // sel setFont:
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	str	x28, [sp, #592]
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L5aacc
	ldr	x0, [x20, x27]
	adrp	x8, #3969024
	ldr	x1, [x8, #3664]  // sel uppercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L5aacc:
	ldr	x1, [x19, #3064]
	ldr	x27, [sp, #592]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3964928
	ldr	x21, [x8, #3072]  // sel setTextColor:
	mov	x0, x24
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x26, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x24
	mov	x1, x26
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #3612672
	ldr	x8, [x8, #360]
	ldr	x2, [x8]
	adrp	x8, #3973120
	ldr	x1, [x8, #1824]  // sel setAccessibilityTraits:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #632]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x28, [sp, #624]
	mov	x0, x28
	ldr	x1, [sp, #616]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #608]
	adrp	x8, #3993600
	ldrsw	x19, [x8, #2396]
	ldr	x0, [x20, x19]
	adrp	x8, #3964928
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	adrp	x24, #3989504
	cbz	x0, L5ae24
	adrp	x8, #3989504
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #600]
	bl	imp_objc_msgSend
	mov	x25, x0
	str	x0, [sp, #576]
	ldr	x2, [x20, x19]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3612672
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #3964928
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #13.00000000
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #632]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #616]
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x8, [x24, #2712]
	str	x8, [sp, #552]
	adrp	x8, #3964928
	ldr	x1, [x8, #3328]  // sel topAnchor
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #568]
	adrp	x8, #3964928
	ldr	x1, [x8, #3352]  // sel bottomAnchor
	ldr	x0, [sp, #608]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #560]
	adrp	x8, #3964928
	ldr	x24, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #4.00000000
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #544]
	stur	x0, [x29, #-136]
	adrp	x8, #3964928
	ldr	x26, [x8, #3344]  // sel leadingAnchor
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #22.00000000
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-128]
	adrp	x8, #3964928
	ldr	x23, [x8, #3360]  // sel trailingAnchor
	mov	x0, x25
	ldr	x25, [sp, #600]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x28
	mov	x28, x0
	mov	x0, x8
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d0, #-22.00000000
	mov	x0, x28
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-120]
	adrp	x8, #3989504
	ldr	x0, [x8, #2592]
	adrp	x8, #3964928
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #136
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #552]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x23, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	bl	imp_objc_release
	ldr	x0, [sp, #568]
	bl	imp_objc_release
	ldr	x0, [sp, #608]
	bl	imp_objc_release
	b	L5ae38
L5ae24:
	adrp	x8, #3964928
	ldr	x23, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	ldr	x8, [sp, #608]
	str	x8, [sp, #576]
	ldr	x25, [sp, #600]
L5ae38:
	adrp	x8, #3989504
	ldr	x0, [x8, #3608]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2416]
	add	x28, x20, x8
	ldr	x8, [x28]
	str	x0, [x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x28]
	adrp	x8, #3973120
	ldr	x1, [x8, #1896]  // sel setDelaysContentTouches:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x28]
	adrp	x8, #3973120
	ldr	x1, [x8, #1904]  // sel setAlwaysBounceVertical:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x28]
	adrp	x8, #3964928
	ldr	x1, [x8, #4040]  // sel setShowsVerticalScrollIndicator:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x28]
	ldr	x22, [sp, #632]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x28]
	ldr	x0, [sp, #624]
	ldr	x21, [sp, #616]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3989504
	ldr	x0, [x8, #3040]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldrsw	x19, [x8, #2420]
	ldr	x8, [x20, x19]
	str	x0, [x20, x19]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x19]
	adrp	x8, #3969024
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #3969024
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d8, #8.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x28]
	ldr	x2, [x20, x19]
	mov	x25, x19
	str	x19, [sp, #544]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x24, [sp, #528]
	ldr	x0, [x20, x24]
	adrp	x8, #3964928
	ldr	x21, [x8, #3400]  // sel widthAnchor
	mov	x1, x21
	str	x21, [sp, #600]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #640]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x8, #-4591419820104220672
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3973120
	ldr	x19, [x8, #1912]  // sel setPriority:
	adrp	x8, #2125824
	ldr	s9, [x8, #616]
	mov	x0, x27
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x28]
	adrp	x8, #3964928
	ldr	x21, [x8, #3368]  // sel heightAnchor
	mov	x1, x21
	str	x21, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x23
	str	x23, [sp, #568]
	mov	x23, x0
	adrp	x8, #3960832
	ldr	x21, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x22
	mov	x1, x21
	str	x21, [sp, #552]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #560]
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x24]
	adrp	x8, #3960832
	ldr	x19, [x8, #3408]  // sel centerYAnchor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x26, [sp, #640]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, xzr
	mov	x0, x22
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3989504
	ldrsw	x23, [x8, #2424]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3985408
	ldr	x8, [x8, #2712]
	str	x8, [sp, #400]
	ldr	x0, [x20, x24]
	adrp	x8, #3960832
	ldr	x22, [x8, #3384]  // sel centerXAnchor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #512]
	mov	x0, x26
	mov	x25, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #504]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #496]
	str	x0, [sp, #696]
	ldr	x0, [x20, x24]
	adrp	x8, #3960832
	ldr	x21, [x8, #3344]  // sel leadingAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #488]
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #480]
	adrp	x8, #3969024
	ldr	x19, [x8, #1920]  // sel constraintGreaterThanOrEqualToAnchor:constant:
	fmov	d9, #10.00000000
	mov	x0, x26
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #472]
	str	x0, [sp, #704]
	ldr	x0, [x20, x24]
	ldr	x1, [sp, #600]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]
	adrp	x8, #3969024
	ldr	x1, [x8, #1928]  // sel constraintLessThanOrEqualToConstant:
	adrp	x8, #2121728
	ldr	d0, [x8, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]
	str	x0, [sp, #712]
	str	x27, [sp, #536]
	str	x27, [sp, #720]
	ldr	x8, [x20, x23]
	str	x8, [sp, #728]
	ldr	x0, [x20, x24]
	adrp	x8, #3960832
	ldr	x27, [x8, #3352]  // sel bottomAnchor
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #440]
	adrp	x8, #3960832
	ldr	x23, [x8, #3320]  // sel safeAreaLayoutGuide
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #432]
	adrp	x8, #3969024
	ldr	x1, [x8, #1936]  // sel constraintLessThanOrEqualToAnchor:constant:
	fmov	d0, #-10.00000000
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]
	str	x0, [sp, #736]
	ldr	x0, [x20, x24]
	adrp	x8, #3960832
	ldr	x26, [x8, #3328]  // sel topAnchor
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #408]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #392]
	mov	x0, x24
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	str	x0, [sp, #744]
	ldr	x23, [sp, #584]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #376]
	ldr	x24, [sp, #624]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #368]
	mov	x0, x19
	ldr	x25, [sp, #568]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	str	x0, [sp, #752]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #352]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #344]
	mov	x0, x19
	ldr	x1, [sp, #552]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x0, [sp, #760]
	mov	x0, x23
	ldr	x1, [sp, #600]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]
	adrp	x8, #3960832
	ldr	x19, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4630544841867001856
	fmov	d0, x8
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]
	str	x0, [sp, #768]
	mov	x0, x23
	ldr	x23, [sp, #520]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]
	fmov	d0, #5.00000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]
	str	x0, [sp, #776]
	ldr	x22, [sp, #608]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #296]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #288]
	fmov	d0, #24.00000000
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	str	x0, [sp, #784]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #272]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #264]
	fmov	d0, #22.00000000
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	str	x0, [sp, #792]
	adrp	x8, #3960832
	ldr	x19, [x8, #3360]  // sel trailingAnchor
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #248]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #240]
	fmov	d0, #-22.00000000
	mov	x0, x22
	mov	x22, x25
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	str	x0, [sp, #800]
	ldr	x0, [x28]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #224]
	ldr	x0, [sp, #576]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #216]
	fmov	d0, #14.00000000
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	str	x0, [sp, #808]
	ldr	x0, [x28]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #200]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #192]
	fmov	d0, #12.00000000
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	str	x0, [sp, #816]
	ldr	x0, [x28]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #176]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #168]
	fmov	d0, #-12.00000000
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #824]
	ldr	x8, [sp, #560]
	str	x8, [sp, #832]
	ldr	x0, [x28]
	mov	x22, x23
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #152]
	ldr	x0, [sp, #640]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #144]
	adrp	x8, #3969024
	ldr	x1, [x8, #1944]  // sel constraintLessThanOrEqualToAnchor:multiplier:
	adrp	x8, #2117632
	ldr	d0, [x8, #1904]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #840]
	ldr	x23, [sp, #544]
	ldr	x0, [x20, x23]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #120]
	ldr	x0, [x28]
	adrp	x8, #3969024
	ldr	x24, [x8, #1952]  // sel contentLayoutGuide
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	str	x21, [sp, #24]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]
	mov	x0, x22
	ldr	x22, [sp, #552]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #848]
	ldr	x0, [x20, x23]
	mov	x21, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #88]
	ldr	x0, [x28]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x19, [sp, #8]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #80]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #856]
	ldr	x0, [x20, x21]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #56]
	ldr	x0, [x28]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x26, [sp, #16]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #48]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #864]
	ldr	x0, [x20, x21]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #32]
	ldr	x0, [x28]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x27, [sp, #520]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #872]
	ldr	x0, [x20, x21]
	ldr	x19, [sp, #600]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x28, [sp, #528]
	ldr	x0, [x28]
	adrp	x8, #3969024
	ldr	x1, [x8, #1960]  // sel frameLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #880]
	adrp	x8, #3985408
	ldr	x0, [x8, #2592]
	adrp	x8, #3960832
	ldr	x28, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #696
	mov	x1, x28
	mov	w3, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #400]
	str	x1, [sp, #600]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	ldr	x0, [sp, #472]
	bl	imp_objc_release
	ldr	x0, [sp, #480]
	bl	imp_objc_release
	ldr	x0, [sp, #488]
	bl	imp_objc_release
	ldr	x0, [sp, #496]
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
	ldr	x0, [sp, #512]
	bl	imp_objc_release
	adrp	x8, #3989504
	ldrsw	x19, [x8, #2400]
	ldr	x0, [x20, x19]
	cbz	x0, L5bb84
	ldr	x8, [sp, #544]
	ldr	x2, [x20, x8]
	ldr	x8, [x0, #16]
	mov	x1, x20
	blr	x8
	ldr	x0, [x20, x19]
	str	xzr, [x20, x19]
	bl	imp_objc_release
L5bb84:
	adrp	x8, #3989504
	ldrsw	x21, [x8, #2428]
	ldr	x0, [x20, x21]
	cbz	x0, L5bdc8
	ldr	x1, [sp, #632]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x20, x21]
	ldr	x26, [sp, #624]
	mov	x0, x26
	ldr	x1, [sp, #616]
	bl	imp_objc_msgSend
	adrp	x8, #3985408
	ldr	x8, [x8, #2712]
	str	x8, [sp, #632]
	ldr	x0, [x20, x21]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #552]
	ldr	x8, [sp, #528]
	ldr	x0, [x8]
	ldr	x25, [sp, #520]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #616]
	fmov	d8, #12.00000000
	mov	x0, x19
	ldr	x22, [sp, #568]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #512]
	str	x0, [sp, #664]
	ldr	x0, [x20, x21]
	ldr	x19, [sp, #24]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #544]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #528]
	mov	x0, x23
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #504]
	str	x0, [sp, #672]
	ldr	x0, [x20, x21]
	ldr	x19, [sp, #8]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x28
	mov	x28, x0
	fmov	d0, #-12.00000000
	mov	x0, x27
	mov	x1, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #680]
	ldr	x0, [x20, x21]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #-16.00000000
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #688]
	adrp	x8, #3985408
	ldr	x0, [x8, #2592]
	add	x2, sp, #664
	mov	x1, x24
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #632]
	ldr	x1, [sp, #600]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x22, [sp, #512]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	ldr	x21, [sp, #552]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #616]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #504]
	bl	imp_objc_release
	ldr	x0, [sp, #528]
	bl	imp_objc_release
	ldr	x0, [sp, #544]
	bl	imp_objc_release
	b	L5be34
L5bdc8:
	ldr	x8, [sp, #528]
	ldr	x0, [x8]
	ldr	x19, [sp, #520]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x26, [sp, #624]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #-14.00000000
	mov	x0, x21
	ldr	x1, [sp, #568]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
L5be34:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3960832
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x21, [sp, #584]
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3985408
	ldr	x0, [x8, #2616]
	adrp	x8, #3960832
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3969024
	ldr	x3, [x8, #1968]  // sel keyboardWillChange:
	adrp	x8, #3608576
	ldr	x8, [x8, #600]
	ldr	x4, [x8]
	adrp	x8, #3969024
	ldr	x1, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x2, x20
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #560]
	bl	imp_objc_release
	ldr	x0, [sp, #536]
	bl	imp_objc_release
	ldr	x0, [sp, #576]
	bl	imp_objc_release
	ldr	x0, [sp, #608]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #640]
	bl	imp_objc_release
	ldr	x0, [sp, #592]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3608576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L5bf30
	add	sp, sp, #928
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L5bf30:
	bl	imp___stack_chk_fail

// @function 5bf34 CLDSheet -updateGap v16@0:8
CLDSheet_updateGap_5bf34:
	adrp	x8, #3989504
	ldrsw	x8, [x8, #2432]
	ldr	d0, [x0, x8]
	fmov	d1, #-0.50000000
	fmul	d1, d0, d1
	fcmp	d0, #0.0
	fmov	d0, xzr
	adrp	x8, #3989504
	ldrsw	x8, [x8, #2424]
	ldr	x0, [x0, x8]
	fcsel	d0, d1, d0, gt
	adrp	x8, #3969024
	ldr	x1, [x8, #1976]  // sel setConstant:
	b	imp_objc_msgSend

// @function 5bf6c CLDSheet -viewSafeAreaInsetsDidChange v16@0:8
CLDSheet_viewSafeAreaInsetsDidChange_5bf6c:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3989504
	ldr	x8, [x8, #1344]
	stp	x0, x8, [sp]
	adrp	x8, #3969024
	ldr	x1, [x8, #1984]  // sel viewSafeAreaInsetsDidChange
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3969024
	ldr	x1, [x8, #1992]  // sel updateGap
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 5bfbc CLDSheet -viewDidLayoutSubviews v16@0:8
CLDSheet_viewDidLayoutSubviews_5bfbc:
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3989504
	ldr	x8, [x8, #1344]
	stp	x0, x8, [sp]
	adrp	x8, #3964928
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3989504
	ldrsw	x20, [x8, #2416]
	ldr	x0, [x19, x20]
	adrp	x8, #3964928
	ldr	x1, [x8, #168]  // sel contentSize
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	ldr	x0, [x19, x20]
	adrp	x8, #3956736
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fadd	d0, d3, d0
	fcmp	d8, d0
	cset	w2, gt
	ldr	x0, [x19, x20]
	adrp	x8, #3964928
	ldr	x1, [x8, #64]  // sel setScrollEnabled:
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #64
	ret

// @function 5c050 CLDSheet -keyboardWillChange: v24@0:8@16
CLDSheet_keyboardWillChange__5c050:
	sub	sp, sp, #176
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2404]
	ldrb	w8, [x20, x8]
	cbnz	w8, L5c2dc
	adrp	x8, #3956736
	ldr	x23, [x8, #3176]  // sel view
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3964928
	ldr	x21, [x8, #2000]  // sel userInfo
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #592]
	ldr	x2, [x8]
	adrp	x8, #3960832
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #4008]  // sel CGRectValue
	bl	imp_objc_msgSend
	adrp	x8, #3964928
	ldr	x1, [x8, #2008]  // sel convertRect:fromView:
	mov	x0, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x26
	bl	imp_objc_release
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
	adrp	x8, #3956736
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	fsub	d8, d12, d0
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, xzr
	fmaxnm	d0, d8, d0
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2432]
	str	d0, [x20, x8]
	adrp	x8, #3964928
	ldr	x1, [x8, #1992]  // sel updateGap
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2436]
	ldrb	w8, [x20, x8]
	cbz	w8, L5c2dc
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #560]
	ldr	x2, [x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #552]
	ldr	x2, [x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #2016]  // sel unsignedIntegerValue
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3981312
	ldr	x0, [x8, #2744]
	fcmp	d8, #0.0
	fmov	d0, #0.25000000
	fcsel	d0, d8, d0, gt
	mov	w2, #4
	bfi	x2, x23, #16, #48
	adrp	x8, #3604480
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2113536
	ldr	d1, [x8, #1600]
	adr	x8, #100
	nop
	adrp	x9, #3604480
	add	x9, x9, #2368
	str	d1, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #3960832
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x4, #0
	bl	imp_objc_msgSend
L5c2dc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	add	sp, sp, #176
	ret

// @function 5c350 CLDSheet -revealRowsSpring:step:duration: v36@0:8B16d20d28
CLDSheet_revealRowsSpring_step_duration__5c350:
	sub	sp, sp, #464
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
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3981312
	ldr	x0, [x8, #2744]
	adrp	x8, #3604480
	ldr	x8, [x8, #768]
	str	x8, [sp, #136]
	adrp	x8, #2113536
	ldr	d11, [x8, #1600]
	adr	x8, #480
	nop
	adrp	x9, #3604480
	add	x9, x9, #2368
	str	d11, [sp, #144]
	stp	x8, x9, [sp, #152]
	str	x20, [sp, #168]
	adrp	x8, #3960832
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #136
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2420]
	ldr	x0, [x20, x8]
	adrp	x8, #3964928
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3956736
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #176
	stp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L5c548
	mov	x22, x0
	mov	x28, #0
	ldr	x8, [sp, #80]
	ldr	x21, [x8]
	mov	w25, #10
	adrp	x8, #2113536
	ldr	d12, [x8, #1648]
	adr	x26, #360
	nop
	nop
	ldr	d10, [x8, #1568]
L5c460:
	mov	x27, #0
	adrp	x8, #3960832
	ldr	x23, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #3956736
	ldr	x24, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
L5c474:
	add	x20, x28, x27
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L5c490
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L5c490:
	ldr	x8, [sp, #72]
	ldr	x8, [x8, x27, lsl #3]
	cmp	x20, #10
	csel	x9, x20, x25, lt
	scvtf	d0, x9
	fmul	d0, d0, d9
	fadd	d1, d0, d12
	adrp	x9, #3604480
	ldr	x9, [x9, #768]
	str	x9, [sp, #24]
	str	d11, [sp, #32]
	adrp	x9, #3604480
	add	x9, x9, #2368
	stp	x26, x9, [sp, #40]
	str	x8, [sp, #56]
	adrp	x8, #3981312
	ldr	x0, [x8, #2744]
	cbz	w19, L5c4fc
	fmov	d3, xzr
	add	x3, sp, #24
	mov	x1, x24
	mov	v0.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L5c514
L5c4fc:
	add	x3, sp, #24
	mov	x1, x23
	mov	v0.16b, v8.16b
	mov	w2, #131074
	mov	x4, #0
	bl	imp_objc_msgSend
L5c514:
	add	x0, sp, #24
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L5c474
	add	x2, sp, #64
	add	x3, sp, #176
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	add	x28, x28, x27
	cbnz	x0, L5c460
L5c548:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #3604480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L5c594
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	ldp	d11, d10, [sp, #336]
	ldp	d13, d12, [sp, #320]
	add	sp, sp, #464
	ret
L5c594:
	bl	imp___stack_chk_fail

// @function 5c61c CLDSheet -offscreenOffset d16@0:8
CLDSheet_offscreenOffset_5c61c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3985408
	ldrsw	x20, [x8, #2412]
	ldr	x0, [x0, x20]
	adrp	x8, #3964928
	ldr	x1, [x8, #56]  // sel center
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	ldr	x0, [x19, x20]
	adrp	x8, #3956736
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-0.50000000
	fmul	d0, d3, d0
	fadd	d8, d8, d0
	adrp	x8, #3956736
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetHeight
	fsub	d0, d0, d8
	fmov	d1, #24.00000000
	fadd	d8, d0, d1
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 5c6bc CLDSheet -viewWillAppear: v20@0:8B16
CLDSheet_viewWillAppear__5c6bc:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #416
	mov	x21, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, #3985408
	ldr	x8, [x8, #1344]
	stp	x0, x8, [x29, #-248]
	adrp	x8, #3960832
	ldr	x1, [x8, #3112]  // sel viewWillAppear:
	sub	x0, x29, #248
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2436]
	ldrb	w8, [x21, x8]
	cbnz	w8, L5c8b8
	add	x20, sp, #216
	adrp	x8, #3964928
	ldr	x1, [x8, #1992]  // sel updateGap
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3956736
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	d0, [x8, #1672]
	add	x8, sp, #216
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	adrp	x8, #3985408
	ldrsw	x22, [x8, #2412]
	ldr	x0, [x21, x22]
	ldp	q0, q1, [x20]
	stp	q0, q1, [sp, #160]
	ldr	q0, [x20, #32]
	str	q0, [sp, #192]
	adrp	x8, #3956736
	ldr	x19, [x8, #3712]  // sel setTransform:
	add	x2, sp, #160
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #3960832
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2420]
	ldr	x0, [x21, x8]
	adrp	x8, #3964928
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3956736
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #232
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L5c8b0
	mov	x23, x0
	ldr	x8, [sp, #112]
	ldr	x25, [x8]
	fmov	d8, #14.00000000
L5c820:
	mov	x26, #0
L5c824:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L5c83c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L5c83c:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x26, lsl #3]
	fmov	d0, xzr
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	add	x8, sp, #48
	fmov	d0, xzr
	mov	v1.16b, v8.16b
	bl	imp_CGAffineTransformMakeTranslation
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	mov	x2, sp
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L5c824
	add	x2, sp, #96
	sub	x3, x29, #232
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L5c820
L5c8b0:
	mov	x0, x21
	bl	imp_objc_release
L5c8b8:
	ldur	x8, [x29, #-104]
	adrp	x9, #3604480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L5c8f4
	add	sp, sp, #416
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L5c8f4:
	bl	imp___stack_chk_fail

// @function 5c8f8 CLDSheet -viewDidAppear: v20@0:8B16
CLDSheet_viewDidAppear__5c8f8:
	sub	sp, sp, #272
	stp	d9, d8, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x19, x0
	adrp	x8, #3985408
	ldr	x8, [x8, #1344]
	stp	x0, x8, [x29, #-80]
	adrp	x8, #3960832
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	sub	x0, x29, #80
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2436]
	ldrb	w9, [x19, x8]
	cbnz	w9, L5cac8
	mov	w9, #1
	strb	w9, [x19, x8]
	adrp	x8, #3956736
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	d0, [x8, #1672]
	add	x8, sp, #128
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	adrp	x8, #3985408
	ldrsw	x20, [x8, #2412]
	ldr	x0, [x19, x20]
	ldp	q0, q1, [sp, #128]
	stp	q0, q1, [sp, #80]
	ldr	q0, [sp, #160]
	str	q0, [sp, #112]
	adrp	x8, #3956736
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #80
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3960832
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x21, #3981312
	ldr	x0, [x21, #2744]
	adrp	x22, #3604480
	ldr	x22, [x22, #768]
	str	x22, [sp, #40]
	adrp	x8, #2113536
	ldr	d8, [x8, #1600]
	adr	x8, #248
	nop
	adrp	x23, #3604480
	add	x23, x23, #2368
	str	d8, [sp, #48]
	stp	x8, x23, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #3956736
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2117632
	ldr	d2, [x8, #264]
	adrp	x8, #2113536
	ldr	d3, [x8, #1576]
	fmov	d0, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #40
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2744]
	str	x22, [sp]
	adr	x8, #244
	nop
	str	d8, [sp, #8]
	stp	x8, x23, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #3960832
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #2113536
	ldr	d0, [x8, #3144]
	mov	x2, sp
	bl	imp_objc_msgSend
	adrp	x8, #3964928
	ldr	x1, [x8, #2032]  // sel revealRowsSpring:step:duration:
	adrp	x8, #2117632
	ldr	d0, [x8, #592]
	adrp	x8, #2113536
	ldr	d1, [x8, #2352]
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3604480
	ldr	x8, [x8, #344]
	ldr	w0, [x8]
	ldr	x1, [x19, x20]
	bl	imp_UIAccessibilityPostNotification
	adrp	x8, #3985408
	ldrsw	x20, [x8, #2440]
	ldr	x0, [x19, x20]
	cbz	x0, L5cac8
	ldr	x8, [x0, #16]
	blr	x8
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
L5cac8:
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	d9, d8, [sp, #192]
	add	sp, sp, #272
	ret

// @function 5cb54 CLDSheet -closeThen: v24@0:8@?16
CLDSheet_closeThen__5cb54:
	sub	sp, sp, #160
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2404]
	ldrb	w9, [x20, x8]
	cbnz	w9, L5cc74
	mov	w9, #1
	strb	w9, [x20, x8]
	adrp	x8, #3956736
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #2040]  // sel endEditing:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3964928
	ldr	x1, [x8, #2048]  // sel offscreenOffset
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3981312
	ldr	x21, [x8, #2744]
	adrp	x8, #3604480
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x9, #2113536
	ldr	d1, [x9, #1600]
	str	d1, [sp, #64]
	adr	x9, #156
	nop
	adrp	x10, #3670016
	add	x10, x10, #1104
	stp	x9, x10, [sp, #72]
	strb	wzr, [sp, #104]
	str	x20, [sp, #88]
	str	d0, [sp, #96]
	str	x8, [sp, #8]
	adr	x8, #308
	nop
	str	d1, [sp, #16]
	adrp	x9, #3670016
	add	x9, x9, #1248
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3960832
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #2113536
	ldr	d0, [x8, #2352]
	fmov	d1, xzr
	add	x3, sp, #56
	add	x4, sp, #8
	mov	x0, x21
	mov	w2, #4
	movk	w2, #1, lsl #16
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L5cc74:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	add	sp, sp, #160
	ret

// @function 5cd64 CLDSheet -dismissWhenFree:attempt: v28@0:8@?16i24
CLDSheet_dismissWhenFree_attempt__5cd64:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	w20, #599
	b.gt	L5cec4
	cbz	x22, L5cec4
	adrp	x8, #3956736
	ldr	x22, [x8, #3176]  // sel view
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	add	x0, sp, #56
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #49664
	movk	w1, #3051, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2113536
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #160
	nop
	adrp	x9, #3670016
	add	x9, x9, #1296
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, sp, #56
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	str	w20, [sp, #48]
	adrp	x1, #3604480
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	b	L5cedc
L5cec4:
	adrp	x8, #3960832
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	x0, x21
	mov	w2, #0
	mov	x3, x19
	bl	imp_objc_msgSend
L5cedc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function 5cf40 CLDSheet -dimTapped v16@0:8
CLDSheet_dimTapped_5cf40:
	adrp	x8, #3964928
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, #0
	b	imp_objc_msgSend

// @function 5cf50 CLDSheet -accessibilityPerformEscape B16@0:8
CLDSheet_accessibilityPerformEscape_5cf50:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3964928
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	w0, #1
	ldp	x29, x30, [sp], #16
	ret

// @function 5cf74 CLDSheet -pan: v24@0:8@16
CLDSheet_pan__5cf74:
	sub	sp, sp, #240
	stp	d11, d10, [sp, #144]
	stp	d9, d8, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3985408
	ldrsw	x8, [x8, #2404]
	ldrb	w8, [x20, x8]
	cbz	w8, L5cfdc
L5cfb4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	d9, d8, [sp, #160]
	ldp	d11, d10, [sp, #144]
	add	sp, sp, #240
	ret
L5cfdc:
	adrp	x8, #3956736
	ldr	x21, [x8, #3176]  // sel view
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3964928
	ldr	x1, [x8, #2072]  // sel translationInView:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3981312
	ldrsw	x23, [x8, #2412]
	ldr	x0, [x20, x23]
	adrp	x8, #3952640
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d9, #1.00000000
	fmax	d10, d3, d9
	adrp	x8, #3956736
	ldr	x22, [x8, #1400]  // sel state
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x8, x0, #3
	cmp	x8, #2
	b.hs	L5d138
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #2080]  // sel velocityInView:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L5d0cc
	adrp	x8, #2109440
	ldr	d0, [x8, #1880]
	fmul	d0, d10, d0
	fcmp	d8, d0
	b.gt	L5d1c8
	adrp	x8, #2109440
	ldr	d0, [x8, #2952]
	fcmp	d9, d0
	b.gt	L5d1c8
L5d0cc:
	adrp	x8, #3977216
	ldr	x0, [x8, #2744]
	adrp	x8, #3600384
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2109440
	ldr	d0, [x8, #1600]
	adr	x8, #248
	nop
	adrp	x9, #3600384
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	adrp	x8, #3952640
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2109440
	ldr	d0, [x8, #1656]
	nop
	ldr	d2, [x8, #1568]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L5cfb4
L5d138:
	cmp	x0, #2
	b.ne	L5cfb4
	fneg	d0, d8
	fsqrt	d0, d0
	fmov	d1, #-2.00000000
	fmul	d0, d0, d1
	fcmp	d8, #0.0
	fcsel	d8, d8, d0, ge
	fmov	d11, xzr
	add	x8, sp, #96
	fmov	d0, xzr
	mov	v1.16b, v8.16b
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x20, x23]
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #128]
	str	q0, [sp, #80]
	adrp	x8, #3952640
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	bl	imp_objc_msgSend
	fmaxnm	d0, d8, d11
	fdiv	d0, d0, d10
	fmin	d0, d0, d9
	adrp	x8, #2113536
	ldr	d1, [x8, #608]
	fmul	d0, d0, d1
	fadd	d0, d0, d9
	adrp	x8, #3981312
	ldrsw	x8, [x8, #2408]
	ldr	x0, [x20, x8]
	adrp	x8, #3956736
	ldr	x1, [x8, #32]  // sel setAlpha:
	bl	imp_objc_msgSend
	b	L5cfb4
L5d1c8:
	adrp	x8, #3960832
	ldr	x1, [x8, #2064]  // sel closeThen:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L5cfb4

// @function 5d25c CLDSheet -gestureRecognizer:shouldReceiveTouch: B32@0:8@16@24
CLDSheet_gestureRecognizer_shouldReceiveTouch__5d25c:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L5d3a4
	mov	x19, x0
	adrp	x8, #3981312
	ldrsw	x26, [x8, #2412]
	adrp	x8, #3952640
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x22, [x8, #2936]
	adrp	x8, #3960832
	ldr	x8, [x8, #2088]  // sel isScrollEnabled
	str	x8, [sp, #8]
	adrp	x8, #3956736
	adrp	x27, #3977216
	adrp	x28, #3977216
	adrp	x23, #3977216
	ldr	x24, [x8, #1408]
L5d2d8:
	ldr	x8, [x20, x26]
	cmp	x19, x8
	b.eq	L5d38c
	ldr	x0, [x27, #3592]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L5d394
	ldr	x0, [x28, #3232]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L5d394
	ldr	x0, [x23, #3088]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L5d394
	adrp	x8, #3981312
	ldrsw	x8, [x8, #2416]
	ldr	x0, [x20, x8]
	cmp	x19, x0
	b.ne	L5d364
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L5d394
L5d364:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x25
	cbnz	x25, L5d2d8
L5d38c:
	mov	w20, #1
	b	L5d398
L5d394:
	mov	w20, #0
L5d398:
	mov	x0, x19
	bl	imp_objc_release
	b	L5d3a8
L5d3a4:
	mov	w20, #1
L5d3a8:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret

// @function 5d3cc CLDSheet -gestureRecognizerShouldBegin: B24@0:8@16
CLDSheet_gestureRecognizerShouldBegin__5d3cc:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3977216
	ldr	x0, [x8, #3616]
	adrp	x8, #3952640
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3952640
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L5d478
	adrp	x8, #3952640
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #2080]  // sel velocityInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d9, #0.0
	cset	w8, gt
	fabs	d0, d9
	fabs	d1, d8
	fcmp	d0, d1
	cset	w9, gt
	and	w20, w8, w9
	b	L5d47c
L5d478:
	mov	w20, #1
L5d47c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 5d498 CLDSheet +showOptionsFrom:title:options:images:selected:onPick: v64@0:8@16@24@32@40q48@?56
CLDSheet_class_showOptionsFrom_title_options_images_selected_onPick__5d498:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x6
	mov	x6, x5
	adrp	x9, #3960832
	ldr	x1, [x9, #2096]  // sel showOptionsFrom:title:options:swatches:images:selected:onPick:
	str	x7, [sp]
	mov	x5, #0
	mov	x7, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 5d4d0 CLDSheet +showOptionsFrom:title:options:swatches:selected:onPick: v64@0:8@16@24@32@40q48@?56
CLDSheet_class_showOptionsFrom_title_options_swatches_selected_onPick__5d4d0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x8, x6
	adrp	x9, #3960832
	ldr	x1, [x9, #2096]  // sel showOptionsFrom:title:options:swatches:images:selected:onPick:
	str	x7, [sp]
	mov	x6, #0
	mov	x7, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 5d504 CLDSheet +showOptionsFrom:title:options:swatches:images:selected:onPick: v72@0:8@16@24@32@40@48q56@?64
CLDSheet_class_showOptionsFrom_title_options_swatches_images_selected_onPick__5d504:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x26, x7
	mov	x23, x6
	mov	x22, x5
	mov	x21, x4
	mov	x20, x3
	mov	x25, x0
	ldr	x24, [x29, #16]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #6209536
	ldr	x0, [x8, #1104]
	cbz	x0, L5d5bc
	ldr	x8, [x0, #16]
	mov	x1, x19
	mov	x2, x20
	mov	x3, x21
	mov	x4, x22
	mov	x5, x23
	mov	x6, x26
	mov	x7, x24
	blr	x8
	tbnz	w0, #0, L5d69c
L5d5bc:
	adrp	x8, #3952640
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #3600384
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2109440
	ldr	d0, [x8, #1600]
	adr	x8, #264
	nop
	str	d0, [sp, #16]
	adrp	x9, #3665920
	add	x9, x9, #1424
	stp	x8, x9, [sp, #24]
	str	x26, [sp, #72]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x22
	bl	imp_objc_retain
	stp	x0, x27, [sp, #56]
	adrp	x8, #3960832
	ldr	x26, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	add	x4, sp, #8
	mov	x0, x25
	mov	x1, x26
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3960832
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L5d69c:
	mov	x0, x24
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
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret

// @function 5e70c CLDSheet +showSliderFrom:title:min:max:step:value:format:onChange: v64@0:8@16@24f32f36f40f44@?48@?56
CLDSheet_class_showSliderFrom_title_min_max_step_value_format_onChange__5e70c:
	sub	sp, sp, #192
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x5
	mov	x22, x4
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x19, x2
	mov	x20, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3948544
	ldr	x24, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3596288
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2105344
	ldr	d0, [x8, #1600]
	adr	x8, #236
	nop
	adrp	x9, #3661824
	add	x9, x9, #1696
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	stp	s9, s11, [sp, #64]
	stp	s10, s8, [sp, #72]
	stp	x22, x23, [sp, #40]
	str	x21, [sp, #56]
	adrp	x8, #3956736
	ldr	x24, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	add	x4, sp, #8
	mov	x0, x20
	mov	x1, x24
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3956736
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	add	sp, sp, #192
	ret

// @function 5fa14 CLDSheet +showSwitchListFrom:title:subtitle:items:states:emptyText:onToggle: v72@0:8@16@24@32@40@48@56@?64
CLDSheet_class_showSwitchListFrom_title_subtitle_items_states_emptyText_onToggle__5fa14:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x8, x6
	ldr	x9, [x29, #16]
	adrp	x10, #3952640
	ldr	x1, [x10, #2216]  // sel showSwitchListFrom:title:subtitle:items:leads:states:emptyText:onToggle:doneTitle:onDone:
	stp	xzr, xzr, [sp, #16]
	stp	x7, x9, [sp]
	mov	x6, #0
	mov	x7, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	add	sp, sp, #48
	ret

// @function 5fa50 CLDSheet +showSwitchListFrom:title:subtitle:items:leads:states:emptyText:onToggle: v80@0:8@16@24@32@40@48@56@64@?72
CLDSheet_class_showSwitchListFrom_title_subtitle_items_leads_states_emptyText_onToggle__5fa50:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldp	x8, x9, [x29, #16]
	adrp	x10, #3952640
	ldr	x1, [x10, #2216]  // sel showSwitchListFrom:title:subtitle:items:leads:states:emptyText:onToggle:doneTitle:onDone:
	stp	xzr, xzr, [sp, #16]
	stp	x8, x9, [sp]
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	add	sp, sp, #48
	ret

// @function 5fa80 CLDSheet +showSwitchListFrom:title:subtitle:items:states:doneTitle:onDone: v72@0:8@16@24@32@40@48@56@?64
CLDSheet_class_showSwitchListFrom_title_subtitle_items_states_doneTitle_onDone__5fa80:
	sub	sp, sp, #272
	stp	d9, d8, [sp, #160]
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x23, x7
	mov	x24, x6
	mov	x22, x5
	mov	x21, x4
	mov	x20, x3
	str	x0, [sp, #40]
	ldr	x25, [x29, #16]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x19, #3944448
	ldr	x24, [x19, #3520]  // sel count
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.hs	L5fbb4
	adrp	x8, #3944448
	ldr	x27, [x8, #2728]  // sel numberWithBool:
	nop
	ldr	x28, [x8, #3936]
	ldr	x24, [x19, #3520]
	adrp	x20, #3969024
L5fb5c:
	ldr	x0, [x20, #2576]
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.lo	L5fb5c
L5fbb4:
	adrp	x19, #3592192
	ldr	x19, [x19, #768]
	str	x19, [sp, #112]
	adrp	x8, #2101248
	ldr	d8, [x8, #1600]
	str	d8, [sp, #120]
	adr	x8, #264
	nop
	adrp	x9, #3657728
	add	x9, x9, #1744
	stp	x8, x9, [sp, #128]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #144]
	str	x19, [sp, #64]
	str	d8, [sp, #72]
	adr	x8, #324
	nop
	adrp	x9, #3592192
	add	x9, x9, #2560
	stp	x8, x9, [sp, #80]
	stp	x25, x0, [sp, #96]
	adrp	x8, #3952640
	ldr	x19, [x8, #2216]  // sel showSwitchListFrom:title:subtitle:items:leads:states:emptyText:onToggle:doneTitle:onDone:
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	add	x8, sp, #64
	stp	x23, x8, [sp, #16]
	add	x8, sp, #112
	stp	xzr, x8, [sp]
	ldp	x0, x20, [sp, #40]
	mov	x1, x19
	ldr	x19, [sp, #56]
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	mov	x5, x22
	mov	x6, #0
	mov	x7, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x24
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
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	d9, d8, [sp, #160]
	add	sp, sp, #272
	ret

// @function 5fd8c CLDSheet +showSwitchListFrom:title:subtitle:items:leads:states:emptyText:onToggle:doneTitle:onDone: v96@0:8@16@24@32@40@48@56@64@?72@80@?88
CLDSheet_class_showSwitchListFrom_title_subtitle_items_leads_states_emptyText_onToggle_doneTitle_onDone__5fd8c:
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x7
	mov	x21, x6
	mov	x22, x4
	mov	x23, x3
	mov	x25, x2
	str	x0, [sp, #32]
	ldp	x28, x20, [x29, #32]
	ldp	x27, x24, [x29, #16]
	mov	x0, x5
	bl	imp_objc_retain
	str	x0, [sp, #8]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3944448
	ldr	x19, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #16]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3592192
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #2101248
	ldr	d0, [x8, #1600]
	adr	x8, #372
	nop
	adrp	x9, #3657728
	add	x9, x9, #1872
	str	d0, [sp, #48]
	stp	x8, x9, [sp, #56]
	ldp	x25, x20, [sp]
	stp	x20, x27, [sp, #72]
	stp	x26, x25, [sp, #88]
	stp	x24, x28, [sp, #104]
	str	x19, [sp, #120]
	adrp	x8, #3952640
	ldr	x21, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #24]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x4, sp, #40
	ldr	x0, [sp, #32]
	mov	x1, x21
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3952640
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x0, x21
	ldr	x22, [sp, #16]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	add	sp, sp, #224
	ret

// @function 60908 CLDSheet +showTextFieldFrom:title:placeholder:text:onDone: v56@0:8@16@24@32@40@?48
CLDSheet_class_showTextFieldFrom_title_placeholder_text_onDone__60908:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x6
	mov	x21, x5
	mov	x22, x4
	mov	x23, x2
	mov	x19, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3940352
	ldr	x21, [x8, #3992]  // sel copy
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3588096
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2097152
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #244
	nop
	adrp	x9, #3653632
	add	x9, x9, #1968
	stp	x8, x9, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x0, [sp, #48]
	adrp	x8, #3948544
	ldr	x27, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x24, x0
	mov	x4, sp
	mov	x0, x19
	mov	x1, x27
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3948544
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 6133c CLDSheet +showActionsFrom:title:subtitle:actions:symbols:destructive:onPick: v72@0:8@16@24@32@40@48q56@?64
CLDSheet_class_showActionsFrom_title_subtitle_actions_symbols_destructive_onPick__6133c:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x7
	mov	x20, x6
	mov	x22, x4
	mov	x23, x3
	mov	x24, x2
	mov	x19, x0
	ldr	x25, [x29, #16]
	mov	x0, x5
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3936256
	ldr	x28, [x8, #3992]  // sel copy
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #3584000
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2093056
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #236
	nop
	adrp	x9, #3649536
	add	x9, x9, #2096
	stp	x8, x9, [sp, #16]
	stp	x26, x27, [sp, #32]
	stp	x0, x21, [sp, #48]
	adrp	x8, #3944448
	ldr	x24, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x4, sp
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 61b6c CLDSheet +showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm: v64@0:8@16@24@32@40@48@?56
CLDSheet_class_showConfirmFrom_title_message_confirmTitle_cancelTitle_onConfirm__61b6c:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x7
	mov	x20, x6
	mov	x22, x4
	mov	x23, x3
	mov	x24, x2
	mov	x19, x0
	mov	x0, x5
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3936256
	ldr	x27, [x8, #3992]  // sel copy
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3584000
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2093056
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #240
	nop
	adrp	x9, #3649536
	add	x9, x9, #2192
	stp	x8, x9, [sp, #24]
	stp	x25, x0, [sp, #40]
	str	x26, [sp, #56]
	adrp	x8, #3944448
	ldr	x27, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	add	x4, sp, #8
	mov	x0, x19
	mov	x1, x27
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3944448
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 622a0 CLDSheet +showPhotoPickerFrom:title:subtitle:thumbURLs:doneTitle:onDone: v64@0:8@16@24@32@40@48@?56
CLDSheet_class_showPhotoPickerFrom_title_subtitle_thumbURLs_doneTitle_onDone__622a0:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x23, x7
	mov	x20, x6
	mov	x21, x4
	mov	x22, x3
	mov	x25, x2
	mov	x19, x0
	mov	x0, x5
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3932160
	ldr	x27, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3956736
	ldr	x0, [x8, #3632]
	adrp	x8, #3940352
	ldr	x1, [x8, #2320]  // sel indexSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3579904
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2088960
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #268
	nop
	adrp	x9, #3645440
	add	x9, x9, #1968
	stp	x8, x9, [sp, #16]
	stp	x24, x26, [sp, #32]
	stp	x0, x23, [sp, #48]
	adrp	x8, #3940352
	ldr	x27, [x8, #2128]  // sel sheetWithTitle:subtitle:fill:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x4, sp
	mov	x0, x19
	mov	x1, x27
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3940352
	ldr	x1, [x8, #2136]  // sel presentFrom:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 632c8 CLDSheet -.cxx_destruct v16@0:8
CLDSheet__cxx_destruct_632c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2440]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2400]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2424]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2428]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2420]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2416]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2412]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2408]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2396]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3956736
	ldrsw	x8, [x8, #2392]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
