// @function 11186c CLDM3TabBar -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDM3TabBar_initWithFrame__11186c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3244032
	ldr	x8, [x8, #1472]
	stp	x0, x8, [sp]
	adrp	x8, #3215360
	ldr	x20, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	mov	x1, x20
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L111bb8
	adrp	x8, #3239936
	ldr	x0, [x8, #2784]
	adrp	x8, #3215360
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3244032
	ldrsw	x9, [x8, #3096]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3100]
	mov	x9, #-1
	str	x9, [x19, x8]
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3104]
	str	x9, [x19, x8]
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3108]
	mov	x9, #9221120237041090560
	str	x9, [x19, x8]
	adrp	x8, #3239936
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldrsw	x20, [x8, #3112]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	adrp	x8, #3215360
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x2, [x19, x20]
	adrp	x8, #3215360
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3239936
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	adrp	x8, #3219456
	ldr	x3, [x8, #3872]  // sel pressed:
	nop
	ldr	x1, [x8, #3880]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldrsw	x20, [x8, #3116]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	adrp	x8, #3219456
	ldr	x1, [x8, #3888]  // sel setMinimumPressDuration:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3231744
	ldr	x1, [x8, #1248]  // sel setAllowableMovement:
	mov	x8, #9218868437227405311
	fmov	d0, x8
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3219456
	ldr	x1, [x8, #3912]  // sel setCancelsTouchesInView:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3231744
	ldr	x1, [x8, #1256]  // sel setDelaysTouchesBegan:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3231744
	ldr	x1, [x8, #1264]  // sel setDelaysTouchesEnded:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #3215360
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x2, [x19, x20]
	adrp	x8, #3219456
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2863104
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	adrp	x8, #3215360
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3239936
	ldr	x0, [x8, #2696]
	adrp	x8, #3215360
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, #0.25000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #4.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L111bb8:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 111bd4 CLDM3TabBar -gestureRecognizer:shouldRecognizeSimultaneouslyWithGestureRecognizer: B32@0:8@16@24
CLDM3TabBar_gestureRecognizer_shouldRecognizeSimultaneouslyWithGestureRecognizer__111bd4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3116]
	ldr	x8, [x0, x8]
	cmp	x8, x2
	b.eq	L111bf8
	mov	w0, #1
	b	L111c08
L111bf8:
	mov	x1, x0
	mov	x0, x3
	bl	sub_111c10
	eor	w0, w0, #0x1
L111c08:
	ldp	x29, x30, [sp], #16
	ret

// @function 111ccc CLDM3TabBar -gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer: B32@0:8@16@24
CLDM3TabBar_gestureRecognizer_shouldBeRequiredToFailByGestureRecognizer__111ccc:
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3116]
	ldr	x8, [x0, x8]
	cmp	x8, x2
	b.eq	L111ce8
	mov	w0, #0
	ret
L111ce8:
	mov	x1, x0
	mov	x0, x3
	b	sub_111c10

// @function 111cf4 CLDM3TabBar -gestureRecognizerShouldBegin: B24@0:8@16
CLDM3TabBar_gestureRecognizerShouldBegin__111cf4:
	stp	d11, d10, [sp, #-96]!
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3116]
	ldr	x8, [x20, x8]
	cmp	x8, x0
	b.eq	L111d3c
	mov	w20, #1
	b	L111e14
L111d3c:
	adrp	x8, #3231744
	ldr	x1, [x8, #1272]  // sel selectedItem
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3239936
	ldr	x0, [x8, #2568]
	adrp	x8, #3215360
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2957312  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x21, #0
	ccmp	x23, #1, #0, ne
	b.eq	L111dac
	mov	w20, #0
	b	L111e0c
L111dac:
	adrp	x8, #3219456
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d4, #-2.00000000
	fmov	d5, #-8.00000000
	bl	imp_CGRectInset
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3219456
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectContainsPoint
	mov	x20, x0
L111e0c:
	mov	x0, x21
	bl	imp_objc_release
L111e14:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #96
	ret

// @function 111e3c CLDM3TabBar -buildStyle v16@0:8
CLDM3TabBar_buildStyle_111e3c:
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
	mov	x25, x0
	adrp	x8, #2863104
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #3239936
	ldr	x0, [x8, #2568]
	adrp	x8, #3215360
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2957312  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #3
	csel	x10, x21, xzr, lo
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3104]
	ldr	x9, [x25, x8]
	cmp	x10, x9
	b.eq	L11288c
	str	x10, [x25, x8]
	adrp	x19, #3244032
	adrp	x27, #3244032
	adrp	x26, #3244032
	cmp	x10, #1
	str	x10, [sp, #40]
	b.ne	L111f10
	adrp	x8, #3244032
	ldrsw	x28, [x8, #3120]
	ldr	x8, [x25, x28]
	str	x28, [sp, #32]
	cbz	x8, L111f44
	adrp	x8, #3244032
	ldrsw	x20, [x8, #3124]
	b	L1121f0
L111f10:
	adrp	x8, #3231744
	ldr	x1, [x8, #1296]  // sel endDrop
	mov	x0, x25
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3244032
	ldrsw	x8, [x8, #3124]
	ldr	x0, [x25, x8]
	cbz	x0, L112440
	str	wzr, [sp, #48]
	b	L112464
L111f44:
	adrp	x8, #3244032
	ldr	x0, [x8, #88]
	bl	imp_objc_alloc
	adrp	x8, #3215360
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2863104
	ldr	x8, [x8, #168]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
	str	x1, [sp, #56]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldrsw	x20, [x8, #3124]
	ldr	x8, [x25, x20]
	str	x0, [x25, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, x20]
	adrp	x8, #3215360
	ldr	x24, [x8, #4016]  // sel setClipsToBounds:
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2863104
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	ldr	x0, [x25, x20]
	adrp	x8, #3215360
	ldr	x22, [x8, #2984]  // sel layer
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x25
	mov	x25, x0
	adrp	x8, #3215360
	ldr	x23, [x8, #3000]  // sel setCornerCurve:
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3239936
	ldr	x0, [x8, #2744]
	adrp	x8, #3211264
	ldr	x25, [x8, #3184]  // sel new
	mov	x1, x25
	bl	imp_objc_msgSend
	ldrsw	x27, [x27, #3128]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	adrp	x8, #3215360
	ldr	x26, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	adrp	x8, #3227648
	ldr	x1, [x8, #1280]  // sel live
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11214c
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #3235840
	ldr	x0, [x8, #3520]
	bl	imp_objc_alloc
	mov	x27, x0
	adrp	x8, #3235840
	ldr	x0, [x8, #2640]
	adrp	x8, #3219456
	ldr	x1, [x8, #1048]  // sel glassEffectTint:clear:interactive:
	mov	x2, #0
	mov	w3, #1
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1056]  // sel initWithEffect:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3239936
	ldrsw	x27, [x8, #3132]
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x28
	ldr	x28, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [x19, x27]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L11214c:
	adrp	x8, #3235840
	ldr	x0, [x8, #2744]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3239936
	ldr	x0, [x8, #96]
	bl	imp_objc_alloc
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x26, #3239936
	ldrsw	x9, [x26, #3136]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x25, x19
	adrp	x19, #3239936
	adrp	x27, #3239936
L1121f0:
	ldr	x0, [x25, x20]
	cbnz	x0, L112204
	adrp	x8, #3239936
	ldrsw	x8, [x8, #3132]
	ldr	x0, [x25, x8]
L112204:
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3235840
	ldr	x0, [x8, #2784]
	adrp	x8, #3211264
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldrsw	x8, [x19, #3140]
	ldr	x0, [x25, x8]
	bl	imp_objc_retain
	mov	x22, x0
	stur	x0, [x29, #-168]
	sub	x8, x29, #168
	add	x24, x8, #8
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	stur	x0, [x29, #-160]
	ldrsw	x8, [x27, #3128]
	ldr	x0, [x25, x8]
	bl	imp_objc_retain
	stur	x0, [x29, #-152]
	ldrsw	x8, [x26, #3136]
	ldr	x0, [x25, x8]
	bl	imp_objc_retain
	stur	x0, [x29, #-144]
	adrp	x8, #3239936
	ldrsw	x26, [x8, #3112]
	ldr	x0, [x25, x26]
	bl	imp_objc_retain
	mov	x19, #0
	stur	x0, [x29, #-136]
	adrp	x8, #3211264
	ldr	x23, [x8, #3936]  // sel addObject:
	cbz	x22, L1122ac
L11229c:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
L1122ac:
	cmp	x19, #32
	b.eq	L1122c4
	ldr	x22, [x24, x19]
	add	x19, x19, #8
	cbnz	x22, L11229c
	b	L1122ac
L1122c4:
	str	x26, [sp, #24]
	adrp	x19, #3211264
	ldr	x28, [x19, #3520]  // sel count
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L112404
	mov	x22, #0
	adrp	x8, #3215360
	ldr	x9, [x8, #1304]  // sel subviews
	adrp	x8, #3211264
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3219456
	ldr	x8, [x8, #1016]  // sel insertSubview:atIndex:
	stp	x8, x9, [sp, #48]
	ldr	x26, [x19, #3520]
L112304:
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hs	L1123a8
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x25
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cmp	x19, x25
	mov	x25, x23
	b.ne	L1123b0
	b	L1123e8
L1123a8:
	mov	x0, x27
	bl	imp_objc_release
L1123b0:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L1123e8:
	add	x22, x22, #1
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x28, x26
	cmp	x22, x0
	b.lo	L112304
L112404:
	ldr	x26, [sp, #32]
	ldr	x0, [x25, x26]
	adrp	x8, #3215360
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x27, [sp, #24]
	ldr	x8, [x25, x27]
	cmp	x0, x8
	b.eq	L112480
	mov	x0, x22
	bl	imp_objc_release
	b	L1124d4
L112440:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w8, #1
	str	w8, [sp, #48]
L112464:
	str	x0, [sp, #8]
	str	x0, [sp, #128]
	ldrsw	x8, [x27, #3128]
	ldr	x22, [x25, x8]
	cbz	x22, L112524
	str	wzr, [sp, #32]
	b	L11254c
L112480:
	adrp	x8, #3215360
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x24, [x25, x26]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x24, x23
	b.eq	L1124ec
L1124d4:
	ldr	x0, [x25, x27]
	ldr	x2, [x25, x26]
	adrp	x8, #3219456
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x3, #0
	bl	imp_objc_msgSend
L1124ec:
	adrp	x8, #3227648
	ldr	x1, [x8, #1288]  // sel didMoveToWindowForWorth
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	w19, #32
	sub	x22, x29, #168
L112504:
	ldr	x0, [x22, x19]
	bl	imp_objc_release
	sub	x19, x19, #8
	cmn	x19, #8
	b.ne	L112504
	mov	x0, x21
	bl	imp_objc_release
	b	L1127e8
L112524:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w8, #1
	str	w8, [sp, #32]
L11254c:
	str	x22, [sp, #136]
	ldrsw	x8, [x19, #3140]
	ldr	x23, [x25, x8]
	cbz	x23, L112564
	str	wzr, [sp, #24]
	b	L11258c
L112564:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w8, #1
	str	w8, [sp, #24]
L11258c:
	str	x23, [sp, #144]
	ldrsw	x8, [x26, #3136]
	ldr	x24, [x25, x8]
	cbz	x24, L1125a4
	str	wzr, [sp, #20]
	b	L1125cc
L1125a4:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w8, #1
	str	w8, [sp, #20]
L1125cc:
	str	x24, [sp, #152]
	adrp	x8, #3239936
	ldrsw	x8, [x8, #3132]
	str	x25, [sp, #56]
	ldr	x25, [x25, x8]
	cbz	x25, L1125ec
	mov	w28, #0
	b	L112610
L1125ec:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w28, #1
L112610:
	str	x25, [sp, #160]
	adrp	x8, #3239936
	ldrsw	x8, [x8, #3120]
	ldr	x9, [sp, #56]
	ldr	x26, [x9, x8]
	cbz	x26, L112630
	mov	w19, #0
	b	L112654
L112630:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w19, #1
L112654:
	str	x26, [sp, #168]
	adrp	x8, #3239936
	ldrsw	x8, [x8, #3144]
	ldr	x9, [sp, #56]
	ldr	x27, [x9, x8]
	cbz	x27, L112674
	mov	w21, #0
	b	L112698
L112674:
	adrp	x8, #3235840
	ldr	x0, [x8, #3320]
	adrp	x8, #3215360
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w21, #1
L112698:
	str	x27, [sp, #176]
	adrp	x8, #3235840
	ldr	x0, [x8, #2592]
	adrp	x8, #3211264
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #128
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	w21, L1128cc
	cbnz	w19, L1128d8
L1126cc:
	cbz	w28, L1126d8
L1126d0:
	mov	x0, x25
	bl	imp_objc_release
L1126d8:
	ldr	w8, [sp, #20]
	cbz	w8, L1126e8
	mov	x0, x24
	bl	imp_objc_release
L1126e8:
	ldr	x25, [sp, #56]
	ldr	w8, [sp, #24]
	cbz	w8, L1126fc
	mov	x0, x23
	bl	imp_objc_release
L1126fc:
	ldr	w8, [sp, #32]
	cbz	w8, L11270c
	mov	x0, x22
	bl	imp_objc_release
L11270c:
	ldr	w8, [sp, #48]
	cbz	w8, L11271c
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L11271c:
	adrp	x8, #3211264
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #184
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1127e8
	mov	x22, x0
	ldr	x8, [sp, #80]
	ldr	x19, [x8]
	adrp	x28, #3235840
L112750:
	mov	x27, #0
	adrp	x8, #3211264
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #3215360
	ldr	x25, [x8, #1248]  // sel removeFromSuperview
L11276c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L112784
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L112784:
	ldr	x8, [sp, #72]
	ldr	x26, [x8, x27, lsl #3]
	ldr	x0, [x28, #2744]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1127b8
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
L1127b8:
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L11276c
	add	x2, sp, #64
	add	x3, sp, #184
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L112750
	ldr	x25, [sp, #56]
L1127e8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3211264
	ldr	x19, [x8, #2984]  // sel layer
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x9, [sp, #40]
	cmp	x9, #2
	adrp	x8, #1662976
	ldr	s0, [x8, #1736]
	fmov	s1, #0.25000000
	fcsel	s0, s0, s1, eq
	fmov	d1, #12.00000000
	fmov	d2, #6.00000000
	fcsel	d1, d2, d1, eq
	cmp	x9, #1
	fmov	s2, wzr
	fcsel	s0, s2, s0, eq
	adrp	x8, #3215360
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	d2, xzr
	fcsel	d8, d2, d1, eq
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L11288c:
	ldur	x8, [x29, #-128]
	adrp	x9, #2859008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1128e8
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
L1128cc:
	mov	x0, x27
	bl	imp_objc_release
	cbz	w19, L1126cc
L1128d8:
	mov	x0, x26
	bl	imp_objc_release
	cbnz	w28, L1126d0
	b	L1126d8
L1128e8:
	bl	imp___stack_chk_fail

// @function 1128ec CLDM3TabBar -selectedItem @16@0:8
CLDM3TabBar_selectedItem_1128ec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3239936
	ldrsw	x22, [x8, #3100]
	ldr	x20, [x0, x22]
	tbnz	x20, #63, L112970
	mov	x19, x0
	adrp	x8, #3239936
	ldrsw	x23, [x8, #3096]
	ldr	x0, [x0, x23]
	adrp	x8, #3211264
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.ge	L112970
	ldr	x0, [x19, x23]
	ldr	x2, [x19, x22]
	adrp	x8, #3211264
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3227648
	ldr	x1, [x8, #1304]  // sel plus
	bl	imp_objc_msgSend
	tbz	w0, #0, L112978
	mov	x19, #0
	b	L112998
L112970:
	mov	x19, #0
	b	L1129a0
L112978:
	ldr	x0, [x19, x23]
	ldr	x2, [x19, x22]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	mov	x19, x0
L112998:
	mov	x0, x20
	bl	imp_objc_release
L1129a0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1129b8 CLDM3TabBar -checkWorth v16@0:8
CLDM3TabBar_checkWorth_1129b8:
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
	mov	x19, x0
	adrp	x8, #2859008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3235840
	ldr	x0, [x8, #2568]
	adrp	x8, #3211264
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2953216  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L1130e0
	adrp	x8, #3215360
	ldr	x20, [x8, #1280]  // sel window
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L112a7c
	adrp	x25, #3215360
	ldr	x1, [x25, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L112ac8
L112a7c:
	ldur	x8, [x29, #-160]
	adrp	x9, #2859008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L113154
	mov	x0, x21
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
	b	imp_objc_release
L112ac8:
	adrp	x28, #3215360
	ldr	x1, [x28, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1368064
	ldr	d14, [x8, #1856]
	fcmp	d8, d14
	b.mi	L1130e0
	adrp	x8, #3235840
	ldr	x0, [x8, #2992]
	adrp	x8, #3215360
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x22, L1130e0
	adrp	x8, #3215360
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_113158
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3215360
	ldr	x1, [x8, #992]  // sel selectedViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3211264
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	adrp	x8, #3215360
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	str	x1, [sp, #80]
	mov	x2, #0
	bl	imp_objc_msgSend
	fmov	d4, #-8.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	adrp	x23, #3239936
	cbz	x20, L112cbc
	adrp	x8, #3239936
	ldrsw	x20, [x8, #3100]
	ldr	x21, [x19, x20]
	tbnz	x21, #63, L112ccc
	adrp	x8, #3239936
	ldrsw	x22, [x8, #3096]
	ldr	x0, [x19, x22]
	adrp	x8, #3211264
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.ge	L112cd8
	ldr	x0, [x19, x22]
	ldr	x2, [x19, x20]
	adrp	x8, #3211264
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #2312]  // sel label
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_113314
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x24, #2
	b.hs	L112cd8
L112cbc:
	adrp	x8, #3239936
	ldrsw	x8, [x8, #3148]
	add	x8, x19, x8
	b	L113094
L112ccc:
	adrp	x8, #3211264
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #120]
L112cd8:
	adrp	x8, #3235840
	ldr	x0, [x8, #2784]
	adrp	x8, #3215360
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x26, [sp, #72]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3239936
	ldr	x0, [x8, #48]
	adrp	x8, #3211264
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x24
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	x0, L113058
	mov	x27, #0
	adrp	x8, #3211264
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x8, [x25, #1464]
	stp	x8, x9, [sp, #104]
	ldr	x8, [x28, #1472]
	str	x8, [sp, #96]
	adrp	x8, #3211264
	ldr	x12, [x8, #2984]  // sel layer
	nop
	adrp	x9, #3215360
	ldr	x21, [x8, #2936]
	nop
	adrp	x10, #3211264
	ldr	x13, [x9, #184]
	nop
	adrp	x11, #3215360
	ldr	x8, [x8, #2776]
	stp	x8, x12, [sp, #56]
	adrp	x8, #3215360
	ldr	x10, [x10, #3592]
	str	x10, [sp, #8]
	ldr	x9, [x9, #616]
	stp	x9, x13, [sp, #16]
	ldr	x9, [x11, #1304]
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #32]
	ldp	x28, x25, [sp, #80]
L112d9c:
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L113028
	mov	x0, x22
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	fcmp	d0, d14
	b.mi	L113028
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v13.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v10.16b
	mov	v7.16b, v11.16b
	bl	imp_CGRectIntersectsRect
	eor	w8, w0, #0x1
	cbz	x27, L112e1c
	tbnz	w8, #0, L113028
L112e1c:
	mov	x9, #4630826316843712512
	fmov	d0, x9
	fcmp	d13, d0
	cset	w9, lt
	fcmp	d12, d0
	b.lt	L112ff8
	orr	w8, w9, w8
	tbnz	w8, #0, L112ff8
	mov	x0, x22
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w23, #0, L113068
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	mov	x0, x22
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x20
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L112f38
	ldr	x8, [sp, #144]
	ldr	x23, [x8]
L112ed4:
	mov	x28, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L112ee0:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L112ef8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L112ef8:
	ldr	x8, [sp, #136]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L113060
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L112ee0
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x20
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L112ed4
L112f38:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3235840
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	ldp	x28, x25, [sp, #80]
	cbz	w0, L112f88
	mov	x0, x22
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L113068
L112f88:
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x23, [sp, #16]
	mov	x1, x23
	adrp	x2, #3022848  // str "Player"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	tbnz	w0, #0, L113060
	mov	x0, x20
	mov	x1, x23
	adrp	x2, #3026944  // str "VideoView"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	tbnz	w0, #0, L113060
	mov	x0, x20
	mov	x1, x23
	adrp	x2, #3026944  // str "RenderView"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	cbnz	w0, L113060
	mov	x0, x20
	bl	imp_objc_release
	adrp	x23, #3239936
L112ff8:
	mov	x0, x22
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	ldr	x1, [sp, #32]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L113028:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	w20, #0
	cmp	x27, #698
	b.hi	L113078
	add	x27, x27, #1
	cmp	x27, x0
	b.lo	L112d9c
	b	L113078
L113058:
	mov	w20, #0
	b	L113078
L113060:
	mov	x0, x20
	bl	imp_objc_release
L113068:
	mov	x0, x22
	bl	imp_objc_release
	mov	w20, #1
	adrp	x23, #3235840
L113078:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3148]
	add	x8, x19, x8
	ldr	x26, [sp, #72]
	cbz	w20, L113128
L113094:
	str	xzr, [x8]
	mov	w8, #1
L11309c:
	adrp	x9, #3235840
	ldrsw	x9, [x9, #3156]
	ldrb	w11, [x19, x9]
	ldrsw	x10, [x23, #3152]
	cmp	w11, w8
	b.ne	L1130bc
	ldrb	w11, [x19, x10]
	cbnz	w11, L1130d8
L1130bc:
	strb	w8, [x19, x9]
	mov	w8, #1
	strb	w8, [x19, x10]
	adrp	x8, #3223552
	ldr	x1, [x8, #1312]  // sel applyMaterial
	mov	x0, x19
	bl	imp_objc_msgSend
L1130d8:
	mov	x0, x26
	bl	imp_objc_release
L1130e0:
	ldur	x8, [x29, #-160]
	adrp	x9, #2854912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L113154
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
L113128:
	ldr	x9, [x8]
	add	x10, x9, #1
	str	x10, [x8]
	cmp	x9, #1
	b.gt	L11314c
	ldrsw	x8, [x23, #3152]
	ldrb	w8, [x19, x8]
	cbnz	w8, L1130d8
	b	L11309c
L11314c:
	mov	w8, #0
	b	L11309c
L113154:
	bl	imp___stack_chk_fail

// @function 1136f4 CLDM3TabBar -applyMaterial v16@0:8
CLDM3TabBar_applyMaterial_1136f4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3152]
	ldrb	w8, [x0, x8]
	cbz	w8, L113734
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3156]
	ldrb	w8, [x19, x8]
	cmp	w8, #0
	cset	w22, ne
	b	L113738
L113734:
	mov	w22, #1
L113738:
	eor	w20, w22, #0x1
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3124]
	ldr	x0, [x19, x8]
	adrp	x8, #3207168
	ldr	x21, [x8, #3160]  // sel setHidden:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3140]
	ldr	x0, [x19, x8]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3136]
	ldr	x0, [x19, x8]
	adrp	x8, #3223552
	ldr	x1, [x8, #1320]  // sel setPlain:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3160]
	ldrb	w8, [x19, x8]
	adrp	x9, #3231744
	ldr	x0, [x9, #2696]
	adrp	x9, #3211264
	ldr	x1, [x9, #24]  // sel colorWithWhite:alpha:
	cbz	w8, L1137d0
	adrp	x8, #1363968
	ldr	d0, [x8, #4072]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w24, #0
	mov	w23, #1
	b	L1137ec
L1137d0:
	adrp	x8, #1363968
	ldr	d0, [x8, #3048]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w23, #0
	mov	w24, #1
L1137ec:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	w22, #0
	adrp	x8, #1740800
	ldr	d0, [x8, #1672]
	nop
	ldr	d1, [x8, #1680]
	fcsel	d0, d1, d0, ne
	adrp	x8, #3207168
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3128]
	ldr	x0, [x19, x8]
	adrp	x8, #3207168
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w24, L113854
	mov	x0, x20
	bl	imp_objc_release
L113854:
	cbz	w23, L113870
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L113870:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 113884 CLDM3TabBar -worthTick: v24@0:8@16
CLDM3TabBar_worthTick__113884:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1138dc
	adrp	x8, #3223552
	ldr	x1, [x8, #1328]  // sel checkWorth
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L113900
L1138dc:
	adrp	x8, #3211264
	ldr	x1, [x8, #1208]  // sel invalidate
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3164]
	ldr	x0, [x20, x8]
	str	xzr, [x20, x8]
	bl	imp_objc_release
L113900:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L113900

// @function 113920 CLDM3TabBar -didMoveToWindowForWorth v16@0:8
CLDM3TabBar_didMoveToWindowForWorth_113920:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #3235840
	ldrsw	x23, [x8, #3164]
	ldr	x0, [x0, x23]
	adrp	x8, #3211264
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	str	xzr, [x19, x23]
	bl	imp_objc_release
	adrp	x8, #3211264
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L113a98
	adrp	x8, #3231744
	ldr	x0, [x8, #2568]
	adrp	x8, #3207168
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2949120  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x22, #1
	b.ne	L113a80
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #3231744
	ldr	x21, [x8, #2976]
	adrp	x8, #2854912
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1363968
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #220
	nop
	adrp	x9, #2928640
	add	x9, x9, #3464
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x8, #3211264
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	fmov	d0, #1.00000000
	mov	x3, sp
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #3211264
	ldr	x1, [x8, #840]  // sel setTolerance:
	adrp	x8, #1363968
	ldr	d0, [x8, #1880]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L113a80:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
L113a98:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_release
	b	L113ab8
L113ab8:
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 113b28 CLDM3TabBar -styleLayout v16@0:8
CLDM3TabBar_styleLayout_113b28:
	sub	sp, sp, #224
	stp	d13, d12, [sp, #80]
	stp	d11, d10, [sp, #96]
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x0
	adrp	x8, #2854912
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	adrp	x8, #3231744
	ldr	x0, [x8, #2568]
	adrp	x8, #3207168
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2949120  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #3
	csel	x20, x21, xzr, lo
	adrp	x8, #3207168
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	cmp	x20, #1
	b.eq	L113c58
	cmp	x20, #2
	b.ne	L113ff8
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	fmov	d1, #20.00000000
	fminnm	d8, d0, d1
	adrp	x8, #3207168
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [sp, #72]
	adrp	x9, #2854912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1140a8
	mov	x0, x19
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	ldp	d11, d10, [sp, #96]
	ldp	d13, d12, [sp, #80]
	add	sp, sp, #224
	b	imp_objc_release
L113c58:
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3124]
	ldr	x0, [x19, x8]
	cbnz	x0, L113c80
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3132]
	ldr	x0, [x19, x8]
L113c80:
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #40]
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3128]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3235840
	ldrsw	x28, [x8, #3140]
	ldr	x0, [x19, x28]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3136]
	str	x8, [sp, #16]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	adrp	x8, #3211264
	ldr	x9, [x8, #160]  // sel frame
	adrp	x8, #3207168
	ldr	x8, [x8, #3120]  // sel setFrame:
	stp	x8, x9, [sp, #24]
	adrp	x8, #3207168
	ldr	x22, [x8, #2984]  // sel layer
	adrp	x8, #3215360
	ldr	x23, [x8, #1080]  // sel cornerRadius
	adrp	x8, #3207168
	mov	w24, #8
	add	x21, sp, #40
	ldr	x8, [x8, #2992]
	str	x8, [sp, #8]
L113d04:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	cbz	x0, L113e24
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	v4.16b, v9.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L113d54
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
L113d54:
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d12, d0
	b.eq	L113e14
	ldr	x8, [x19, x28]
	cmp	x25, x8
	b.eq	L113e14
	ldr	x8, [sp, #16]
	ldr	x20, [x19, x8]
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cmp	x25, x20
	b.eq	L113e24
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #8]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
L113e14:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L113e24:
	mov	x0, x25
	bl	imp_objc_release
	cmp	x24, #32
	b.eq	L113e40
	ldr	x25, [x21, x24]
	add	x24, x24, #8
	b	L113d04
L113e40:
	ldr	x21, [x19, x28]
	adrp	x8, #3211264
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_113158
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #992]  // sel selectedViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3223552
	ldr	x1, [x8, #1344]  // sel updateForBar:page:
	mov	x0, x21
	mov	x2, x19
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3168]
	ldr	x8, [x19, x8]
	cbnz	x8, L113fdc
	adrp	x8, #3223552
	ldr	x1, [x8, #1272]  // sel selectedItem
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	cset	w2, eq
	adrp	x8, #3235840
	ldrsw	x8, [x8, #3120]
	ldr	x0, [x19, x8]
	adrp	x8, #3207168
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	cbz	x21, L113fd4
	adrp	x8, #3235840
	ldrsw	x24, [x8, #3108]
	ldr	d8, [x19, x24]
	fcmp	d8, d8
	b.vs	L113f9c
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fabd	d0, d8, d0
	fmov	d8, #0.50000000
	fcmp	d0, d8
	b.le	L113f9c
	adrp	x8, #3211264
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L113f9c
	mov	x22, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w23, #0, L11403c
L113f9c:
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	str	d0, [x19, x24]
	adrp	x8, #3223552
	ldr	x1, [x8, #1376]  // sel placeRestDrop
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3223552
	add	x8, x8, #1384
L113fc8:
	ldr	x1, [x8]
	mov	x0, x19
	bl	imp_objc_msgSend
L113fd4:
	mov	x0, x21
	bl	imp_objc_release
L113fdc:
	mov	w19, #24
	add	x20, sp, #40
L113fe4:
	ldr	x0, [x20, x19]
	bl	imp_objc_release
	sub	x19, x19, #8
	cmn	x19, #8
	b.ne	L113fe4
L113ff8:
	ldr	x8, [sp, #72]
	adrp	x9, #2854912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1140a8
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	ldp	d11, d10, [sp, #96]
	ldp	d13, d12, [sp, #80]
	add	sp, sp, #224
	ret
L11403c:
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3172]
	ldrb	w8, [x19, x8]
	cbnz	w8, L11409c
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3176]
	ldrb	w8, [x19, x8]
	cbnz	w8, L11409c
	ldr	d9, [x19, x24]
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fabd	d9, d9, d0
	adrp	x8, #3219456
	ldr	x1, [x8, #1352]  // sel slotWidth
	mov	x0, x19
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcmp	d9, d0
	b.le	L11409c
	adrp	x8, #3219456
	add	x8, x8, #1360
	b	L113fc8
L11409c:
	adrp	x8, #3219456
	add	x8, x8, #1368
	b	L113fc8
L1140a8:
	bl	imp___stack_chk_fail

// @function 1140ac CLDM3TabBar -itemAtX: @24@0:8d16
CLDM3TabBar_itemAtX__1140ac:
	sub	sp, sp, #320
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	v8.16b, v0.16b
	adrp	x8, #2850816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3096]
	ldr	x0, [x0, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1141d0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
	adrp	x25, #3207168
	adrp	x26, #3207168
L114134:
	mov	x27, #0
	ldr	x21, [x25, #1464]
	ldr	x22, [x26, #160]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L114148:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L114160
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L114160:
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1141a8
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fcmp	d0, d8
	b.hi	L1141a8
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fcmp	d0, d8
	b.ge	L1141d8
L1141a8:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L114148
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L114134
L1141d0:
	mov	x20, #0
	b	L1141e4
L1141d8:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
L1141e4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2850816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L11422c
	mov	x0, x20
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L11422c:
	bl	imp___stack_chk_fail

// @function 114230 CLDM3TabBar -tabNearX: @24@0:8d16
CLDM3TabBar_tabNearX__114230:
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
	mov	v8.16b, v0.16b
	adrp	x8, #2850816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3096]
	ldr	x0, [x0, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L114388
	mov	x22, x0
	mov	x21, #0
	ldr	x8, [sp, #16]
	mov	x9, #9218868437227405311
	ldr	x27, [x8]
	fmov	d9, x9
L1142c4:
	mov	x28, #0
	adrp	x8, #3207168
	ldr	x23, [x8, #1464]  // sel isHidden
	adrp	x8, #3219456
	ldr	x24, [x8, #1304]  // sel plus
	adrp	x8, #3207168
	ldr	x25, [x8, #160]  // sel frame
L1142e0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1142f8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1142f8:
	ldr	x8, [sp, #8]
	ldr	x26, [x8, x28, lsl #3]
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L114358
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L114358
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fabd	d10, d0, d8
	fcmp	d10, d9
	b.pl	L114358
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	v9.16b, v10.16b
	mov	x21, x26
L114358:
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L1142e0
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1142c4
	b	L11438c
L114388:
	mov	x21, #0
L11438c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2850816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1143d8
	mov	x0, x21
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	ldp	d11, d10, [sp, #208]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L1143d8:
	bl	imp___stack_chk_fail

// @function 1143dc CLDM3TabBar -clampToTabs: d24@0:8d16
CLDM3TabBar_clampToTabs__1143dc:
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
	mov	v8.16b, v0.16b
	adrp	x8, #2850816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3096]
	ldr	x0, [x0, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L114530
	mov	x21, x0
	ldr	x8, [sp, #16]
	mov	x9, #9218868437227405311
	fmov	d9, x9
	mov	x9, #-4503599627370497
	ldr	x26, [x8]
	fmov	d10, x9
	adrp	x27, #3207168
L114478:
	mov	x28, #0
	adrp	x8, #3207168
	ldr	x22, [x8, #1464]  // sel isHidden
	adrp	x8, #3219456
	ldr	x23, [x8, #1304]  // sel plus
	ldr	x24, [x27, #160]
L114490:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1144a8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1144a8:
	ldr	x8, [sp, #8]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L114500
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L114500
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fcmp	d9, d0
	fcsel	d9, d9, d0, mi
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fcmp	d10, d0
	fcsel	d10, d0, d10, mi
L114500:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L114490
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L114478
	b	L114540
L114530:
	mov	x8, #9218868437227405311
	fmov	d9, x8
	mov	x8, #-4503599627370497
	fmov	d10, x8
L114540:
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d9, d8
	fcsel	d0, d9, d8, gt
	fcmp	d0, d10
	fcsel	d0, d0, d10, mi
	fcmp	d9, d10
	fcsel	d0, d8, d0, gt
	ldur	x8, [x29, #-128]
	adrp	x9, #2850816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1145a0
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
L1145a0:
	bl	imp___stack_chk_fail

// @function 1145a4 CLDM3TabBar -slotWidth d16@0:8
CLDM3TabBar_slotWidth_1145a4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x0
	adrp	x8, #2850816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3096]
	ldr	x0, [x0, x8]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3203072
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L114694
	mov	x22, x0
	mov	x24, #0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #3207168
L11462c:
	mov	x27, #0
	ldr	x23, [x26, #1464]
L114634:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L11464c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L11464c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	eor	w8, w0, #0x1
	add	x24, x24, x8
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L114634
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L11462c
	b	L114698
L114694:
	mov	x24, #0
L114698:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3203072
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x24, L1146c4
	fmov	d0, #-8.00000000
	fadd	d0, d2, d0
	ucvtf	d1, x24
	fdiv	d2, d0, d1
L1146c4:
	ldur	x8, [x29, #-88]
	adrp	x9, #2850816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L114700
	mov	v0.16b, v2.16b
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L114700:
	bl	imp___stack_chk_fail

// @function 114704 CLDM3TabBar -restRectAt: {CGRect={CGPoint=dd}{CGSize=dd}}24@0:8d16
CLDM3TabBar_restRectAt__114704:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1352]  // sel slotWidth
	bl	imp_objc_msgSend
	fmov	d1, #-4.00000000
	fadd	d0, d0, d1
	fmov	d10, #20.00000000
	fmaxnm	d9, d0, d10
	adrp	x8, #3203072
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d0, d3, d0
	fmaxnm	d10, d0, d10
	fmov	d11, #0.50000000
	fmul	d0, d9, d11
	fsub	d8, d8, d0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	fmul	d1, d10, d11
	fsub	d1, d0, d1
	mov	v0.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	ret

// @function 1147a0 CLDM3TabBar -placeRestDrop v16@0:8
CLDM3TabBar_placeRestDrop_1147a0:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3108]
	ldr	d0, [x0, x8]
	fcmp	d0, d0
	b.vs	L1148e4
	mov	x19, x0
	adrp	x8, #3219456
	ldr	x1, [x8, #1392]  // sel restRectAt:
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x21, #3227648
	ldr	x0, [x21, #2856]
	adrp	x8, #3207168
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3207168
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3231744
	ldrsw	x22, [x8, #3120]
	ldr	x0, [x19, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d8, d11, d0
	ldr	x0, [x19, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3203072
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3180]
	ldr	d0, [x19, x8]
	fmov	d1, #1.00000000
	fsub	d0, d1, d0
	ldr	x0, [x19, x22]
	adrp	x8, #3207168
	ldr	x1, [x8, #32]  // sel setAlpha:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3207168
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #3219456
	ldr	x1, [x8, #1400]  // sel placeLens
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_msgSend
L1148e4:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	ret

// @function 1148fc CLDM3TabBar -placeLens v16@0:8
CLDM3TabBar_placeLens_1148fc:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #3227648
	ldr	x0, [x8, #2568]
	adrp	x8, #3203072
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3203072
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2945024  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L114a04
	adrp	x8, #3231744
	ldrsw	x24, [x8, #3108]
	ldr	d0, [x19, x24]
	fcmp	d0, d0
	b.vs	L114a04
	adrp	x8, #3207168
	ldr	x20, [x8, #1280]  // sel window
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L114a04
	mov	x22, x0
	adrp	x8, #3207168
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L114a60
	adrp	x8, #3219456
	ldr	x1, [x8, #1272]  // sel selectedItem
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L114a68
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3180]
	ldr	d0, [x19, x8]
	adrp	x8, #1359872
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	cset	w25, mi
	b	L114a6c
L114a04:
	adrp	x8, #3231744
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x19, x8]
L114a10:
	adrp	x8, #3203072
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3219456
	ldr	x1, [x8, #1408]  // sel cutLens:
	adrp	x8, #2850816
	ldr	x8, [x8, #160]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	b	imp_objc_msgSend
L114a60:
	mov	w25, #1
	b	L114a70
L114a68:
	mov	w25, #1
L114a6c:
	bl	imp_objc_release
L114a70:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3231744
	ldrsw	x27, [x8, #3144]
	ldr	x0, [x19, x27]
	tbnz	w25, #0, L114a10
	cbnz	x0, L114acc
	adrp	x8, #3231744
	ldr	x0, [x8, #104]
	bl	imp_objc_alloc
	adrp	x8, #3203072
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2850816
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	bl	imp_objc_msgSend
	ldr	x8, [x19, x27]
	str	x0, [x19, x27]
	mov	x0, x8
	bl	imp_objc_release
L114acc:
	ldr	d0, [x19, x24]
	adrp	x8, #3219456
	ldr	x1, [x8, #1392]  // sel restRectAt:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3231744
	ldrsw	x28, [x8, #3180]
	ldr	d5, [x19, x28]
	fmov	d4, #-12.00000000
	fmul	d4, d5, d4
	fmov	d6, #-16.00000000
	fmul	d5, d5, d6
	bl	imp_CGRectInset
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L114bdc
	mov	x22, x0
	adrp	x8, #3207168
	ldr	x23, [x8, #1496]  // sel clipsToBounds
	adrp	x8, #3203072
	ldr	x24, [x8, #4016]  // sel setClipsToBounds:
	adrp	x8, #3207168
	ldr	x25, [x8, #1840]  // sel tabBar
L114b44:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cmp	x22, x26
	b.eq	L114bd4
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L114b88
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
L114b88:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cmp	x22, x26
	b.eq	L114bd4
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x26
	cbnz	x26, L114b44
L114bd4:
	mov	x0, x22
	bl	imp_objc_release
L114bdc:
	adrp	x21, #3227648
	ldr	x0, [x21, #2856]
	adrp	x8, #3207168
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3207168
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3207168
	ldr	x20, [x8, #1464]  // sel isHidden
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, xzr
	tbnz	w0, #0, L114c30
	adrp	x8, #3207168
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
L114c30:
	ldr	x0, [x19, x27]
	adrp	x8, #3219456
	ldr	x1, [x8, #1416]  // sel setFade:
	bl	imp_objc_msgSend
	adrp	x8, #3219456
	ldr	x1, [x8, #1424]  // sel syncTwin
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	ldr	d5, [x19, x28]
	adrp	x8, #1359872
	ldr	d0, [x8, #1888]
	fmul	d0, d5, d0
	fmov	d1, #1.00000000
	fadd	d4, d0, d1
	adrp	x8, #3219456
	ldr	x1, [x8, #1432]  // sel placeOverBar:rect:magnify:strength:
	mov	x2, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L114cac
	ldr	d0, [x19, x28]
	fmov	d1, #0.25000000
	fcmp	d0, d1
	b.pl	L114cbc
L114cac:
	adrp	x8, #2850816
	ldr	x8, [x8, #160]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
L114cbc:
	adrp	x8, #3219456
	ldr	x1, [x8, #1408]  // sel cutLens:
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #3207168
	ldr	x1, [x8, #248]  // sel commit
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	b	imp_objc_msgSend

// @function 114d0c CLDM3TabBar -cutLens: v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDM3TabBar_cutLens__114d0c:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x19, x0
	bl	imp_CGRectIsNull
	cbz	w0, L114dc4
	adrp	x8, #3231744
	ldrsw	x23, [x8, #3112]
	ldr	x0, [x19, x23]
	adrp	x8, #3203072
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L114de0
	ldr	x0, [x19, x23]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L114fb0
L114dc4:
	adrp	x8, #3231744
	ldrsw	x24, [x8, #3184]
	ldr	x8, [x19, x24]
	cbz	x8, L114e00
	adrp	x8, #3203072
	ldr	x20, [x8, #2984]  // sel layer
	b	L114e4c
L114de0:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	ret
L114e00:
	adrp	x8, #3227648
	ldr	x0, [x8, #3376]
	adrp	x8, #3203072
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2850816
	ldr	x8, [x8, #912]
	ldr	x2, [x8]
	ldr	x0, [x19, x24]
	adrp	x8, #3215360
	ldr	x1, [x8, #3000]  // sel setFillRule:
	bl	imp_objc_msgSend
L114e4c:
	adrp	x8, #3231744
	ldrsw	x25, [x8, #3112]
	ldr	x0, [x19, x25]
	adrp	x8, #3203072
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #3203072
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
	adrp	x23, #3227648
	ldr	x22, [x23, #3200]
	ldr	x0, [x19, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-4582131145872769024
	fmov	d4, x8
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #3211264
	ldr	x1, [x8, #1672]  // sel bezierPathWithRect:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, #3200]
	fmov	d0, #0.50000000
	fmul	d4, d8, d0
	adrp	x8, #3211264
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3211264
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x24]
	adrp	x8, #3207168
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x26, [x19, x24]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, x26
	b.eq	L114fb0
	ldr	x22, [x19, x24]
	ldr	x0, [x19, x25]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L114fb0:
	mov	x0, x21
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function 114fd4 CLDM3TabBar -syncTwin v16@0:8
CLDM3TabBar_syncTwin_114fd4:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #992
	mov	x27, x0
	adrp	x8, #2846720
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #3227648
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x0, x8]
	adrp	x8, #3215360
	ldr	x1, [x8, #1440]  // sel twinHost
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L116368
	adrp	x8, #3227648
	ldrsw	x26, [x8, #3188]
	ldr	x8, [x27, x26]
	cbnz	x8, L115074
	adrp	x8, #3223552
	ldr	x0, [x8, #2784]
	adrp	x8, #3198976
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x27, x26]
	str	x0, [x27, x26]
	mov	x0, x8
	bl	imp_objc_release
L115074:
	adrp	x8, #3227648
	ldrsw	x8, [x8, #3192]
	add	x21, x27, x8
	ldr	x0, [x21]
	adrp	x23, #3198976
	cbnz	x0, L1150f0
	adrp	x8, #3223552
	ldr	x0, [x8, #2744]
	adrp	x8, #3198976
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x21]
	str	x0, [x21]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2846720
	ldr	x8, [x8, #840]
	ldr	x19, [x8]
	ldr	x0, [x21]
	ldr	x1, [x23, #2984]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21]
L1150f0:
	adrp	x8, #3203072
	ldr	x24, [x8, #1408]  // sel superview
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x28
	b.eq	L115130
	ldr	x2, [x21]
	adrp	x8, #3207168
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x28
	mov	x3, #0
	bl	imp_objc_msgSend
L115130:
	adrp	x8, #3227648
	ldrsw	x22, [x8, #3120]
	ldr	x0, [x27, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #160]  // sel frame
	str	x1, [sp, #376]
	bl	imp_objc_msgSend
	ldr	x0, [x21]
	adrp	x8, #3198976
	ldr	x1, [x8, #3120]  // sel setFrame:
	str	x1, [sp, #352]
	bl	imp_objc_msgSend
	ldr	x0, [x27, x22]
	ldr	x20, [x23, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #1080]  // sel cornerRadius
	str	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [x21]
	str	x20, [sp, #432]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #248]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #1536]  // sel backgroundColor
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x21]
	adrp	x8, #3198976
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #232]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #1472]  // sel alpha
	str	x1, [sp, #328]
	bl	imp_objc_msgSend
	ldr	x0, [x21]
	adrp	x8, #3203072
	ldr	x1, [x8, #32]  // sel setAlpha:
	str	x1, [sp, #320]
	bl	imp_objc_msgSend
	ldr	x0, [x27, x22]
	adrp	x8, #3203072
	ldr	x1, [x8, #1464]  // sel isHidden
	str	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x21]
	adrp	x8, #3198976
	ldr	x1, [x8, #3160]  // sel setHidden:
	str	x1, [sp, #440]
	bl	imp_objc_msgSend
	ldr	x0, [x27, x26]
	adrp	x21, #3198976
	ldr	x22, [x21, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3227648
	ldrsw	x25, [x8, #3096]
	ldr	x0, [x27, x25]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x20, #3198976
	cmp	x19, x0
	str	x27, [sp, #344]
	stp	x25, x28, [sp, #384]
	str	x26, [sp, #360]
	str	x24, [sp, #216]
	b.hs	L1154f4
	adrp	x8, #3198976
	ldr	x8, [x8, #3184]  // sel new
	str	x8, [sp, #424]
	adrp	x8, #3203072
	ldr	x8, [x8, #40]  // sel setUserInteractionEnabled:
	str	x8, [sp, #408]
	adrp	x8, #2846720
	ldr	x8, [x8, #840]
	ldr	x8, [x8]
	str	x8, [sp, #400]
	adrp	x8, #3198976
	ldr	x8, [x8, #3000]  // sel setCornerCurve:
	str	x8, [sp, #336]
	adrp	x8, #3198976
	ldr	x9, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x25, [x8, #2776]
	ldr	x8, [x20, #3032]
	stp	x8, x9, [sp, #304]
	adrp	x8, #3198976
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #296]
	ldr	x22, [x21, #3520]
	str	x22, [sp, #368]
L11530c:
	adrp	x19, #3223552
	ldr	x0, [x19, #2744]
	ldr	x22, [sp, #424]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x1, [sp, #408]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #336]
	ldr	x2, [sp, #400]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3223552
	ldr	x0, [x8, #2648]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x19, #3223552
	ldr	x0, [x19, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x0, [x19, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #656]
	str	x21, [sp, #816]
	stp	x26, x23, [sp, #448]
	str	x23, [sp, #824]
	str	x26, [sp, #832]
	str	x0, [sp, #840]
	adrp	x8, #3223552
	ldr	x0, [x8, #2592]
	add	x2, sp, #816
	ldr	x1, [sp, #312]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #624
	sub	x3, x29, #256
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L115468
	mov	x26, x0
	ldr	x8, [sp, #640]
	ldr	x22, [x8]
L115408:
	mov	x23, #0
	ldr	x27, [x20, #3032]
L115410:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L115428
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L115428:
	ldr	x8, [sp, #632]
	ldr	x2, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	add	x23, x23, #1
	cmp	x23, x26
	b.lo	L115410
	add	x2, sp, #624
	sub	x3, x29, #256
	mov	x0, x19
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L115408
L115468:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	ldr	x1, [sp, #304]
	mov	x2, x28
	bl	imp_objc_msgSend
	ldr	x27, [sp, #344]
	ldr	x26, [sp, #360]
	ldr	x0, [x27, x26]
	ldr	x1, [sp, #296]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	ldr	x0, [sp, #456]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x27, x26]
	ldr	x22, [sp, #368]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x8, [sp, #384]
	ldr	x0, [x27, x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.lo	L11530c
	ldr	x24, [sp, #216]
	ldr	x25, [sp, #384]
L1154f4:
	ldr	x0, [x27, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [x27, x25]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	mov	x21, x22
	b.ls	L11558c
	adrp	x8, #3203072
	ldr	x19, [x8, #1448]  // sel lastObject
	nop
	ldr	x23, [x8, #1248]
	nop
	ldr	x28, [x8, #1456]
L115534:
	ldr	x0, [x27, x26]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, x26]
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x27, x26]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x0, [x27, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hi	L115534
L11558c:
	ldr	x0, [x27, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x28, [sp, #392]
	cbz	x0, L116368
	mov	x22, #0
	adrp	x8, #3198976
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #400]
	ldr	x8, [x20, #3032]
	str	x8, [sp, #224]
	adrp	x8, #3198976
	ldr	x9, [x8, #3008]  // sel bounds
	adrp	x8, #3207168
	ldr	x8, [x8, #1168]  // sel setBounds:
	stp	x8, x9, [sp, #200]
	adrp	x8, #3207168
	ldr	x9, [x8, #56]  // sel center
	adrp	x8, #3203072
	ldr	x8, [x8, #200]  // sel setCenter:
	stp	x8, x9, [sp, #184]
	adrp	x8, #3198976
	ldr	x8, [x8, #3720]  // sel transform
	str	x8, [sp, #64]
	adrp	x8, #3198976
	ldr	x9, [x8, #3712]  // sel setTransform:
	adrp	x8, #3203072
	ldr	x8, [x8, #1304]  // sel subviews
	stp	x8, x9, [sp, #168]
	adrp	x8, #3215360
	ldr	x9, [x8, #1448]  // sel pill
	adrp	x8, #3203072
	ldr	x8, [x8, #184]  // sel sublayers
	stp	x8, x9, [sp, #152]
	adrp	x8, #3198976
	ldr	x9, [x8, #3560]  // sel firstObject
	nop
	ldr	x8, [x8, #2776]
	str	x8, [sp, #456]
	adrp	x8, #3207168
	ldr	x8, [x8, #216]  // sel insertSublayer:atIndex:
	str	x8, [sp, #8]
	adrp	x8, #3215360
	ldr	x10, [x8, #392]  // sel zPosition
	adrp	x8, #3203072
	ldr	x8, [x8, #240]  // sel setZPosition:
	stp	x8, x10, [sp, #24]
	adrp	x8, #3215360
	ldr	x8, [x8, #1064]  // sel icon
	stp	x8, x9, [sp, #136]
	adrp	x8, #3198976
	ldr	x9, [x8, #3592]  // sel image
	nop
	ldr	x8, [x8, #3536]
	str	x8, [sp, #56]
	adrp	x8, #3211264
	ldr	x8, [x8, #208]  // sel tintColor
	str	x8, [sp, #264]
	adrp	x8, #3203072
	ldr	x8, [x8, #904]  // sel isEqual:
	stp	x8, x9, [sp, #120]
	adrp	x8, #3198976
	ldr	x8, [x8, #3104]  // sel setTintColor:
	str	x8, [sp, #40]
	adrp	x8, #3215360
	ldr	x9, [x8, #1200]  // sel contentMode
	adrp	x8, #3198976
	ldr	x8, [x8, #3016]  // sel setContentMode:
	stp	x8, x9, [sp, #104]
	adrp	x8, #3203072
	ldr	x10, [x8, #4040]  // sel mask
	adrp	x8, #3198976
	ldr	x11, [x8, #2928]  // sel class
	nop
	adrp	x9, #3203072
	ldr	x8, [x8, #2936]
	stp	x8, x11, [sp, #272]
	ldr	x11, [x9, #4064]
	adrp	x8, #3203072
	ldr	x8, [x8, #2000]  // sel path
	str	x8, [sp, #48]
	adrp	x8, #3203072
	ldr	x8, [x8, #4056]  // sel setPath:
	str	x8, [sp, #16]
	adrp	x8, #3207168
	ldr	x8, [x8, #2312]  // sel label
	stp	x8, x10, [sp, #88]
	adrp	x8, #3215360
	ldr	x8, [x8, #1456]  // sel badge
	stp	x11, x8, [sp, #72]
	str	x21, [sp, #368]
L1156f8:
	ldr	x0, [x27, x25]
	ldr	x19, [sp, #400]
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]
	ldr	x0, [x27, x26]
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x28
	b.eq	L115764
	mov	x0, x28
	ldr	x1, [sp, #224]
	mov	x2, x23
	bl	imp_objc_msgSend
L115764:
	ldr	x20, [sp, #448]
	mov	x0, x20
	ldr	x19, [sp, #416]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #440]
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L116340
	str	x22, [sp, #312]
	mov	x0, x20
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cbz	x20, L1157e4
	add	x8, sp, #576
	mov	x0, x20
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	b	L1157f0
L1157e4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #592]
	str	q0, [sp, #576]
L1157f0:
	ldp	q0, q1, [sp, #576]
	stp	q0, q1, [sp, #528]
	ldr	q0, [sp, #608]
	str	q0, [sp, #560]
	add	x2, sp, #528
	mov	x0, x23
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x24, [sp, #328]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x25, [sp, #320]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x28, x20
	ldr	x21, [sp, #168]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x20, [sp, #400]
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	mov	x0, x19
	bl	imp_objc_release
	str	x23, [sp, #304]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x26, [sp, #160]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #232]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x20, [sp, #432]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #248]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #440]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	str	x22, [sp, #336]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x23, [sp, #152]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #464]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #464
	add	x3, sp, #688
	mov	x0, x26
	ldr	x1, [sp, #456]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L115d0c
	mov	x21, x0
	mov	x25, #0
	ldr	x8, [sp, #480]
	ldr	x27, [x8]
L115b68:
	mov	x28, #0
	adrp	x8, #3203072
	ldr	x19, [x8, #192]  // sel name
	adrp	x8, #3198976
	ldr	x24, [x8, #3512]  // sel isEqualToString:
L115b7c:
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L115b94
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L115b94:
	ldr	x8, [sp, #472]
	ldr	x23, [x8, x28, lsl #3]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	adrp	x2, #3014656  // str "cld.plusEdge"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w20, L115bec
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x20
L115bec:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L115b7c
	add	x2, sp, #464
	add	x3, sp, #688
	mov	x0, x26
	ldr	x1, [sp, #456]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L115b68
	mov	x0, x26
	bl	imp_objc_release
	ldr	x27, [sp, #344]
	ldr	x28, [sp, #392]
	ldr	x23, [sp, #376]
	cbz	x25, L115d1c
	ldp	x24, x26, [sp, #128]
	ldr	x21, [sp, #448]
	ldr	x20, [sp, #408]
	cbnz	x20, L115c90
	adrp	x8, #3223552
	ldr	x0, [x8, #3496]
	ldr	x19, [sp, #432]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #336]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #8]
	mov	x2, x20
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L115c90:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	str	x20, [sp, #408]
	mov	x0, x20
	ldr	x1, [sp, #440]
	mov	w2, #0
	bl	imp_objc_msgSend
	b	L115d38
L115d0c:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x28, [sp, #392]
	ldr	x23, [sp, #376]
L115d1c:
	ldr	x0, [sp, #408]
	ldr	x1, [sp, #440]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x25, #0
	ldp	x24, x26, [sp, #128]
	ldr	x21, [sp, #448]
L115d38:
	ldr	x22, [sp, #424]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectEqualToRect
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w20, #0, L115de0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L115de0:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x21
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x19, x21
	b.eq	L115e90
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L115e90:
	mov	x0, x22
	mov	x24, x22
	ldr	x21, [sp, #264]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #120]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w22, #0, L115f58
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	ldr	x1, [sp, #40]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L115f58:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #320]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #440]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x23
	mov	x21, x0
	ldr	x22, [sp, #432]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x23, [sp, #96]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3219456
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	cbz	w0, L1160c4
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	ldr	x22, [sp, #432]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L1160c8
L1160c4:
	mov	x26, #0
L1160c8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [sp, #424]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x26, L116184
	adrp	x8, #3219456
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1161c0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x21, L116228
	b	L1161d4
L116184:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x23, [sp, #304]
	cbz	x24, L116294
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #72]
	mov	x2, #0
	b	L116284
L1161c0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x21, #0
L1161d4:
	adrp	x8, #3219456
	ldr	x0, [x8, #3376]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #72]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x21, x19
L116228:
	mov	x0, x26
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x20, [sp, #48]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x19, x0
	ldr	x23, [sp, #304]
	b.eq	L116288
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #16]
L116284:
	bl	imp_objc_msgSend
L116288:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [sp, #424]
L116294:
	ldr	x20, [sp, #448]
	mov	x0, x20
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x22, [sp, #296]
	mov	x0, x22
	mov	x1, x19
	bl	sub_1163b4
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x24, [sp, #288]
	mov	x0, x24
	mov	x1, x19
	bl	sub_1163b4
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldp	x26, x21, [sp, #360]
	ldr	x24, [sp, #216]
	ldr	x25, [sp, #384]
	ldr	x22, [sp, #312]
L116340:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x0, [x27, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lo	L1156f8
L116368:
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2842624
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1163b0
	add	sp, sp, #992
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1163b0:
	bl	imp___stack_chk_fail

// @function 1168d4 CLDM3TabBar -lensView @16@0:8
CLDM3TabBar_lensView_1168d4:
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x0, x8]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 1168e4 CLDM3TabBar -setHidden: v20@0:8B16
CLDM3TabBar_setHidden__1168e4:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #3223552
	ldr	x8, [x8, #1472]
	stp	x0, x8, [sp]
	adrp	x8, #3194880
	ldr	x20, [x8, #3160]  // sel setHidden:
	mov	x0, sp
	mov	x1, x20
	bl	imp_objc_msgSendSuper2
	cbz	w21, L116940
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L116950
L116940:
	adrp	x8, #3211264
	ldr	x1, [x8, #1400]  // sel placeLens
	mov	x0, x19
	bl	imp_objc_msgSend
L116950:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 116964 CLDM3TabBar -setAlpha: v24@0:8d16
CLDM3TabBar_setAlpha__116964:
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #3223552
	ldr	x8, [x8, #1472]
	stp	x0, x8, [sp]
	adrp	x8, #3198976
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3223552
	ldrsw	x20, [x8, #3144]
	ldr	x8, [x19, x20]
	cbz	x8, L116a10
	adrp	x8, #3198976
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	fmov	d0, xzr
	fcsel	d0, d0, d8, ne
	ldr	x0, [x19, x20]
	adrp	x8, #3211264
	ldr	x1, [x8, #1416]  // sel setFade:
	bl	imp_objc_msgSend
	adrp	x8, #1351680
	ldr	d0, [x8, #1856]
	fcmp	d8, d0
	b.le	L1169fc
	adrp	x8, #3211264
	ldr	x1, [x8, #1400]  // sel placeLens
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L116a10
L1169fc:
	ldr	x0, [x19, x20]
	adrp	x8, #3194880
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
L116a10:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #64
	ret

// @function 116a24 CLDM3TabBar -removeFromSuperview v16@0:8
CLDM3TabBar_removeFromSuperview_116a24:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x0, x8]
	adrp	x8, #3198976
	ldr	x20, [x8, #1248]  // sel removeFromSuperview
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3223552
	ldr	x8, [x8, #1472]
	stp	x19, x8, [sp]
	mov	x0, sp
	mov	x1, x20
	bl	imp_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 116a7c CLDM3TabBar -didMoveToWindow v16@0:8
CLDM3TabBar_didMoveToWindow_116a7c:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3223552
	ldr	x8, [x8, #1472]
	stp	x0, x8, [sp]
	adrp	x8, #3198976
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3198976
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L116ae4
	adrp	x8, #3211264
	ldr	x1, [x8, #1400]  // sel placeLens
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L116b68
L116ae4:
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x19, x8]
	adrp	x8, #3194880
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3223552
	ldrsw	x20, [x8, #3168]
	ldr	x0, [x19, x20]
	adrp	x8, #3198976
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3172]
	strb	wzr, [x19, x8]
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3176]
	strb	wzr, [x19, x8]
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3180]
	str	xzr, [x19, x8]
	adrp	x8, #3211264
	ldr	x1, [x8, #1408]  // sel cutLens:
	adrp	x8, #2842624
	ldr	x8, [x8, #160]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, x19
	bl	imp_objc_msgSend
L116b68:
	adrp	x8, #3211264
	ldr	x1, [x8, #1288]  // sel didMoveToWindowForWorth
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 116b88 CLDM3TabBar -paintGlyphs v16@0:8
CLDM3TabBar_paintGlyphs_116b88:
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
	adrp	x8, #2842624
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3196]
	str	x8, [sp, #88]
	ldr	x8, [x0, x8]
	cbz	x8, L116ffc
	mov	x21, x0
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3200]
	str	x8, [sp, #80]
	ldr	x8, [x0, x8]
	cbz	x8, L116ffc
	adrp	x8, #3211264
	ldr	x1, [x8, #1352]  // sel slotWidth
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	adrp	x8, #3223552
	ldrsw	x8, [x8, #3096]
	ldr	x0, [x21, x8]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #272
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L116ff4
	mov	x22, x0
	fmov	d9, #1.00000000
	fmaxnm	d8, d8, d9
	ldr	x8, [sp, #160]
	ldr	x24, [x8]
	fmov	d10, xzr
	fmov	d11, #20.00000000
	fmov	d12, #0.50000000
	stp	x20, x21, [sp, #64]
L116c68:
	mov	x19, #0
	adrp	x8, #3198976
	ldr	x23, [x8, #1464]  // sel isHidden
	adrp	x8, #3211264
	ldr	x26, [x8, #1304]  // sel plus
	adrp	x8, #3198976
	ldr	x8, [x8, #160]  // sel frame
	str	x8, [sp, #96]
	adrp	x8, #3198976
	ldr	x9, [x8, #1808]  // sel getRed:green:blue:alpha:
	nop
	ldr	x8, [x8, #1816]
	str	x8, [sp, #16]
	adrp	x8, #3203072
	ldr	x10, [x8, #1696]  // sel avatar
	adrp	x8, #3211264
	ldr	x11, [x8, #1064]  // sel icon
	adrp	x8, #3207168
	ldr	x8, [x8, #208]  // sel tintColor
	stp	x8, x11, [sp, #48]
	adrp	x8, #3198976
	ldr	x11, [x8, #904]  // sel isEqual:
	adrp	x8, #3194880
	ldr	x8, [x8, #3104]  // sel setTintColor:
	stp	x8, x9, [sp, #24]
	adrp	x8, #3203072
	ldr	x8, [x8, #2312]  // sel label
	stp	x8, x11, [sp, #128]
	adrp	x8, #3198976
	ldr	x8, [x8, #1648]  // sel textColor
	stp	x8, x10, [sp, #104]
	adrp	x8, #3194880
	ldr	x8, [x8, #3072]  // sel setTextColor:
	str	x8, [sp, #40]
	str	x26, [sp, #120]
L116cf4:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L116d0c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L116d0c:
	ldr	x8, [sp, #152]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L116fbc
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L116fbc
	adrp	x8, #3223552
	ldrsw	x20, [x8, #3108]
	ldr	d0, [x21, x20]
	fcmp	d0, d0
	b.vs	L116fcc
	mov	x0, x25
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	ldr	d1, [x21, x20]
	fabd	d0, d0, d1
	fdiv	d0, d0, d8
	fsub	d0, d9, d0
	fmaxnm	d0, d0, d10
L116d6c:
	fmul	d0, d0, d11
	frinta	d0, d0
	ldr	x8, [sp, #88]
	ldr	x0, [x21, x8]
	ldr	x8, [sp, #80]
	ldr	x26, [x21, x8]
	fdiv	d13, d0, d11
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	fcmp	d13, #0.0
	b.ls	L116e64
	fcmp	d13, d9
	b.ge	L116e6c
	stp	xzr, xzr, [sp, #256]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #240]
	stp	xzr, xzr, [sp, #224]
	stp	x8, xzr, [sp, #208]
	add	x2, sp, #264
	add	x3, sp, #256
	add	x4, sp, #248
	add	x5, sp, #240
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	w0, L116e74
	add	x2, sp, #232
	add	x3, sp, #224
	add	x4, sp, #216
	add	x5, sp, #208
	mov	x0, x26
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	tbz	w0, #0, L116e74
	adrp	x8, #3219456
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #264]
	ldp	d2, d1, [sp, #224]
	fsub	d1, d1, d0
	fmul	d1, d13, d1
	fadd	d0, d0, d1
	ldr	d1, [sp, #256]
	fsub	d2, d2, d1
	fmul	d2, d13, d2
	fadd	d1, d1, d2
	ldr	d2, [sp, #248]
	ldp	d4, d3, [sp, #208]
	fsub	d3, d3, d2
	fmul	d3, d13, d3
	fadd	d2, d2, d3
	ldr	d3, [sp, #240]
	fsub	d4, d4, d3
	fmul	d4, d13, d4
	fadd	d3, d3, d4
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L116e80
L116e64:
	mov	x0, x21
	b	L116e7c
L116e6c:
	mov	x0, x26
	b	L116e7c
L116e74:
	fcmp	d13, d12
	csel	x0, x21, x26, mi
L116e7c:
	bl	imp_objc_retain
L116e80:
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_autorelease
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L116f30
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w20, #0, L116f30
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #24]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L116f30:
	mov	x0, x25
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w27, #0, L116fac
	mov	x0, x25
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L116fac:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x20, x21, [sp, #64]
	ldr	x26, [sp, #120]
L116fbc:
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L116cf4
	b	L116fd4
L116fcc:
	fmov	d0, xzr
	b	L116d6c
L116fd4:
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L116c68
L116ff4:
	mov	x0, x20
	bl	imp_objc_release
L116ffc:
	ldur	x8, [x29, #-144]
	adrp	x9, #2838528
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L117040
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
L117040:
	bl	imp___stack_chk_fail

// @function 117044 CLDM3TabBar -startTrip v16@0:8
CLDM3TabBar_startTrip_117044:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3215360
	ldr	x0, [x8, #2568]
	adrp	x8, #3190784
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2932736  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L1170c4
	adrp	x8, #3219456
	ldrsw	x21, [x8, #3108]
	ldr	d0, [x19, x21]
	fcmp	d0, d0
	b.vs	L1170c4
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3172]
	ldrb	w8, [x19, x8]
	cbz	w8, L1170d4
L1170c4:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1170d4:
	adrp	x8, #3194880
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1170c4
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3176]
	mov	w9, #1
	strb	w9, [x19, x8]
	bl	imp_CACurrentMediaTime
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3204]
	str	d0, [x19, x8]
	ldr	x8, [x19, x21]
	adrp	x9, #3219456
	ldrsw	x9, [x9, #3208]
	str	x8, [x19, x9]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3180]
	ldr	x8, [x19, x8]
	adrp	x9, #3219456
	ldrsw	x9, [x9, #3212]
	str	x8, [x19, x9]
	adrp	x8, #3207168
	ldr	x1, [x8, #1368]  // sel kickDrop
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 11715c CLDM3TabBar -kickDrop v16@0:8
CLDM3TabBar_kickDrop_11715c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3215360
	ldr	x0, [x8, #2568]
	adrp	x8, #3190784
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2932736  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L1171ec
	adrp	x8, #3194880
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1171ec
	adrp	x8, #3219456
	ldrsw	x20, [x8, #3168]
	ldr	x8, [x19, x20]
	cbz	x8, L1171fc
L1171ec:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1171fc:
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3216]
	str	xzr, [x19, x8]
	adrp	x8, #3215360
	ldr	x0, [x8, #3576]
	adrp	x8, #3207168
	ldr	x3, [x8, #1464]  // sel dropTick:
	adrp	x8, #3198976
	ldr	x1, [x8, #1592]  // sel displayLinkWithTarget:selector:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	mov	w8, #1114636288
	fmov	s0, w8
	mov	w8, #1123024896
	fmov	s1, w8
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x19, x20]
	adrp	x8, #3198976
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
	ldr	x19, [x19, x20]
	adrp	x8, #3215360
	ldr	x0, [x8, #3584]
	adrp	x8, #3198976
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2838528
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3198976
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1172c0 CLDM3TabBar -endDrop v16@0:8
CLDM3TabBar_endDrop_1172c0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3219456
	ldrsw	x20, [x8, #3168]
	ldr	x0, [x0, x20]
	adrp	x8, #3194880
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	str	xzr, [x19, x20]
	bl	imp_objc_release
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3172]
	strb	wzr, [x19, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3180]
	str	xzr, [x19, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3176]
	strb	wzr, [x19, x8]
	adrp	x8, #3215360
	ldr	x0, [x8, #2568]
	adrp	x8, #3190784
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2932736  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.eq	L1173a0
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3144]
	ldr	x0, [x19, x8]
	adrp	x8, #3190784
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3207168
	ldr	x1, [x8, #1408]  // sel cutLens:
	adrp	x8, #2838528
	ldr	x8, [x8, #160]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	mov	x0, x19
	bl	imp_objc_msgSend
L1173a0:
	adrp	x8, #3207168
	ldr	x1, [x8, #1472]  // sel styleLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1173bc CLDM3TabBar -dropTick: v24@0:8@16
CLDM3TabBar_dropTick__1173bc:
	stp	d15, d14, [sp, #-128]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L11748c
	adrp	x8, #3215360
	ldr	x0, [x8, #2568]
	adrp	x8, #3190784
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2932736  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x22, #1
	b.ne	L117494
	bl	imp_CACurrentMediaTime
	mov	v9.16b, v0.16b
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3216]
	ldr	d0, [x19, x8]
	fcmp	d0, #0.0
	b.le	L1174c4
	fsub	d0, d9, d0
	adrp	x9, #1347584
	ldr	d1, [x9, #1696]
	fmaxnm	d0, d0, d1
	adrp	x9, #1724416
	ldr	d1, [x9, #1688]
	fmin	d11, d0, d1
	b	L1174cc
L11748c:
	mov	x0, x20
	bl	imp_objc_release
L117494:
	adrp	x8, #3207168
	ldr	x1, [x8, #1296]  // sel endDrop
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #128
	b	imp_objc_msgSend
L1174c4:
	adrp	x9, #1351680
	ldr	d11, [x9, #224]
L1174cc:
	str	d9, [x19, x8]
	adrp	x8, #3219456
	ldrsw	x22, [x8, #3172]
	ldrb	w8, [x19, x22]
	fmov	d10, #4.00000000
	cbz	w8, L117500
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3220]
	ldr	d0, [x19, x8]
	fsub	d0, d9, d0
	fcmp	d0, d10
	b.le	L117500
	strb	wzr, [x19, x22]
L117500:
	adrp	x8, #3207168
	ldr	x1, [x8, #1272]  // sel selectedItem
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldrb	w8, [x19, x22]
	adrp	x21, #3219456
	cbz	w8, L117538
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3224]
L117530:
	ldr	d8, [x19, x8]
	b	L117554
L117538:
	cbz	x20, L117850
	adrp	x8, #3194880
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x20
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
L117554:
	ldrsw	x21, [x21, #3108]
	ldr	d13, [x19, x21]
	fcmp	d13, d13
	b.vs	L117858
L117564:
	fcmp	d8, d8
	b.vs	L117864
	fsub	d14, d8, d13
	fneg	d0, d11
	ldrb	w24, [x19, x22]
	cmp	w24, #0
	cset	w8, eq
	adrp	x9, #1724416
	add	x9, x9, #1792
	ldr	d1, [x9, w8, uxtw #3]
	fdiv	d0, d0, d1
	bl	imp_exp
	fmov	d12, #1.00000000
	fsub	d0, d12, d0
	fmul	d0, d14, d0
	fadd	d0, d13, d0
	str	d0, [x19, x21]
	adrp	x8, #3219456
	ldrsw	x23, [x8, #3176]
	ldrb	w8, [x19, x23]
	cbz	w8, L11764c
	cbnz	w24, L11764c
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3204]
	ldr	d0, [x19, x8]
	fsub	d9, d9, d0
	adrp	x8, #3219456
	ldrsw	x22, [x8, #3208]
	ldr	d0, [x19, x22]
	fabd	d11, d8, d0
	adrp	x8, #3207168
	ldr	x1, [x8, #1352]  // sel slotWidth
	mov	x0, x19
	bl	imp_objc_msgSend
	fmaxnm	d0, d0, d12
	fdiv	d0, d11, d0
	fmaxnm	d0, d0, d12
	fmin	d0, d0, d10
	adrp	x8, #1347584
	ldr	d13, [x8, #2968]
	fmul	d0, d0, d13
	nop
	ldr	d1, [x8, #2352]
	fadd	d11, d0, d1
	adrp	x8, #1724416
	ldr	d0, [x8, #1696]
	fadd	d14, d9, d0
	fdiv	d0, d14, d11
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fmin	d0, d0, d12
	fmov	d15, #0.50000000
	fcmp	d0, d15
	b.pl	L1176dc
	fmul	d1, d0, d10
	fmul	d1, d0, d1
	fmul	d0, d0, d1
	b	L1176fc
L11764c:
	ucvtf	d9, w24
	adrp	x8, #3219456
	ldrsw	x23, [x8, #3180]
	ldr	d10, [x19, x23]
	fsub	d13, d9, d10
	adrp	x8, #1724416
	ldr	d0, [x8, #1704]
	fdiv	d0, d11, d0
	bl	imp_exp
	fsub	d0, d12, d0
	fmul	d0, d0, d13
	fadd	d0, d10, d0
	str	d0, [x19, x23]
	ldr	d1, [x19, x21]
	fabd	d1, d8, d1
	fmov	d2, #0.50000000
	fcmp	d1, d2
	b.gt	L1177b4
	fabd	d0, d9, d0
	adrp	x8, #1347584
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.gt	L1177b4
	str	d8, [x19, x21]
	str	d9, [x19, x23]
	adrp	x8, #3207168
	ldr	x1, [x8, #1376]  // sel placeRestDrop
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3207168
	ldr	x1, [x8, #1384]  // sel paintGlyphs
	mov	x0, x19
	bl	imp_objc_msgSend
	ldrb	w8, [x19, x22]
	cbnz	w8, L117828
	b	L117804
L1176dc:
	fadd	d0, d0, d0
	fmov	d1, #2.00000000
	fsub	d0, d1, d0
	fmov	d1, #3.00000000
	bl	imp_pow
	fmov	d1, #-0.50000000
	fmul	d0, d0, d1
	fadd	d0, d0, d12
L1176fc:
	ldr	d1, [x19, x22]
	fsub	d2, d8, d1
	fmul	d0, d0, d2
	fadd	d0, d1, d0
	str	d0, [x19, x21]
	fadd	d10, d11, d13
	fcmp	d9, d10
	adrp	x22, #1347584
	b.pl	L11775c
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3212]
	ldr	d11, [x19, x8]
	fsub	d13, d12, d11
	adrp	x8, #1347584
	ldr	d0, [x8, #3160]
	fdiv	d0, d9, d0
	fmin	d0, d0, d12
	fsub	d0, d12, d0
	fmov	d1, #3.00000000
	bl	imp_pow
	fsub	d0, d12, d0
	fmul	d0, d0, d13
	fadd	d0, d11, d0
	b	L117798
L11775c:
	fsub	d0, d14, d11
	ldr	d1, [x22, #1840]
	fdiv	d0, d0, d1
	fmin	d0, d0, d12
	fadd	d1, d0, d0
	fcmp	d0, d15
	fmov	d2, #2.00000000
	fsub	d2, d2, d1
	fmul	d2, d2, d2
	fmov	d3, #-0.50000000
	fmul	d2, d2, d3
	fadd	d2, d2, d12
	fmul	d0, d0, d1
	fcsel	d0, d2, d0, pl
	fsub	d0, d12, d0
L117798:
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3180]
	str	d0, [x19, x8]
	ldr	d0, [x22, #1840]
	fadd	d0, d10, d0
	fcmp	d9, d0
	b.ge	L1177d8
L1177b4:
	adrp	x8, #3207168
	ldr	x1, [x8, #1376]  // sel placeRestDrop
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3207168
	ldr	x1, [x8, #1384]  // sel paintGlyphs
L1177cc:
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L117828
L1177d8:
	strb	wzr, [x19, x23]
	str	d8, [x19, x21]
	str	xzr, [x19, x8]
	adrp	x8, #3207168
	ldr	x1, [x8, #1376]  // sel placeRestDrop
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3207168
	ldr	x1, [x8, #1384]  // sel paintGlyphs
	mov	x0, x19
	bl	imp_objc_msgSend
L117804:
	adrp	x8, #3219456
	ldrsw	x21, [x8, #3168]
	ldr	x0, [x19, x21]
	adrp	x8, #3194880
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	str	xzr, [x19, x21]
	bl	imp_objc_release
L117828:
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #128
	b	imp_objc_release
L117850:
	ldrsw	x8, [x21, #3108]
	b	L117530
L117858:
	str	d8, [x19, x21]
	mov	v13.16b, v8.16b
	b	L117564
L117864:
	adrp	x8, #3207168
	ldr	x1, [x8, #1296]  // sel endDrop
	b	L1177cc

// @function 117870 CLDM3TabBar -pressed: v24@0:8@16
CLDM3TabBar_pressed__117870:
	sub	sp, sp, #128
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3215360
	ldr	x0, [x8, #2568]
	adrp	x8, #3190784
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2932736  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #1
	b.ne	L117bdc
	adrp	x8, #3194880
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3190784
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	bl	imp_CACurrentMediaTime
	adrp	x8, #3219456
	ldrsw	x23, [x8, #3220]
	str	d0, [x20, x23]
	adrp	x8, #3194880
	ldr	x1, [x8, #1400]  // sel state
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L117a50
	cmp	x0, #2
	b.eq	L117b0c
	cmp	x0, #1
	b.ne	L117b94
	adrp	x8, #3207168
	ldr	x1, [x8, #1272]  // sel selectedItem
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3228]
	add	x22, x20, x8
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeWeak
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L117bdc
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3176]
	strb	wzr, [x20, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3172]
	mov	w9, #1
	strb	w9, [x20, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3232]
	strb	wzr, [x20, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3236]
	str	d8, [x20, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3224]
	str	d8, [x20, x8]
	adrp	x8, #3207168
	ldr	x1, [x8, #1368]  // sel kickDrop
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	d0, [x20, x23]
	adrp	x8, #3260416
	ldr	d1, [x8, #16]
	fsub	d1, d0, d1
	mov	x9, #4633641066610819072
	fmov	d2, x9
	fcmp	d1, d2
	b.le	L117bdc
	str	d0, [x8, #16]
	adrp	x8, #3215360
	ldr	x0, [x8, #2560]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3100]
	ldr	x8, [x20, x8]
	adrp	x9, #3190784
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3006464  // str "lg drop: held on tab %ld"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	b	L117bdc
L117a50:
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3172]
	ldrb	w9, [x20, x8]
	cbz	w9, L117bdc
	strb	wzr, [x20, x8]
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3224]
	ldr	d0, [x20, x8]
	adrp	x8, #3207168
	ldr	x1, [x8, #1480]  // sel itemAtX:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3228]
	add	x0, x20, x8
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #1368]  // sel kickDrop
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x21, x22
	b.eq	L117bb4
	cbz	x21, L117bb4
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3232]
	ldrb	w8, [x20, x8]
	cbz	w8, L117bb4
	adrp	x8, #3207168
	ldr	x1, [x8, #1304]  // sel plus
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L117bcc
	adrp	x8, #3219456
	ldrsw	x23, [x8, #3240]
	mov	w8, #1
	strb	w8, [x20, x23]
	adrp	x8, #3198976
	ldr	x1, [x8, #1536]  // sel tapped:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	strb	wzr, [x20, x23]
	b	L117bcc
L117b0c:
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3172]
	ldrb	w8, [x20, x8]
	cbz	w8, L117bdc
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3236]
	ldr	d0, [x20, x8]
	fabd	d0, d8, d0
	fmov	d1, #8.00000000
	fcmp	d0, d1
	b.le	L117b48
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3232]
	mov	w9, #1
	strb	w9, [x20, x8]
L117b48:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinX
	mov	v13.16b, v0.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxX
	fcmp	d0, d8
	fcsel	d0, d0, d8, mi
	fcmp	d13, d0
	fcsel	d0, d0, d13, mi
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3224]
	str	d0, [x20, x8]
	b	L117ba0
L117b94:
	adrp	x8, #3219456
	ldrsw	x8, [x8, #3172]
	strb	wzr, [x20, x8]
L117ba0:
	adrp	x8, #3207168
	ldr	x1, [x8, #1368]  // sel kickDrop
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L117bdc
L117bb4:
	cbz	x22, L117bcc
	adrp	x8, #3198976
	ldr	x1, [x8, #1536]  // sel tapped:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
L117bcc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L117bdc:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release

// @function 117c04 CLDM3TabBar -makeItem @16@0:8
CLDM3TabBar_makeItem_117c04:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	str	x0, [sp, #8]
	adrp	x8, #2838528
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3219456
	ldr	x0, [x8, #112]
	adrp	x8, #3190784
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3215360
	ldr	x0, [x8, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #1488]  // sel setPill:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3207168
	ldr	x21, [x8, #1448]  // sel pill
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3194880
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2838528
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3215360
	ldr	x0, [x8, #2648]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #1184]  // sel setIcon:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3207168
	ldr	x1, [x8, #1064]  // sel icon
	str	x1, [sp]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x19, #3215360
	ldr	x0, [x19, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #1496]  // sel setLabel:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x22, #3215360
	ldr	x0, [x22, #3112]
	adrp	x8, #2838528
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #3194880
	ldr	x25, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #17.00000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3198976
	ldr	x23, [x8, #2312]  // sel label
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3190784
	ldr	x26, [x8, #3056]  // sel setFont:
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	fmov	d0, #0.75000000
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3207168
	ldr	x1, [x8, #1504]  // sel setBadge:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x22, #3112]
	adrp	x8, #2838528
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	fmov	d0, #11.00000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3207168
	ldr	x24, [x8, #1456]  // sel badge
	mov	x0, x20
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
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3215360
	ldr	x0, [x8, #2696]
	adrp	x8, #3194880
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3190784
	ldr	x26, [x8, #4016]  // sel setClipsToBounds:
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #80]
	mov	x0, x20
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #88]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #96]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #104]
	adrp	x8, #3211264
	ldr	x0, [x8, #2592]
	adrp	x8, #3186688
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3186688
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11813c
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x19, [x8]
	adrp	x25, #3186688
L1180dc:
	mov	x26, #0
	ldr	x24, [x25, #3032]
L1180e4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1180fc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1180fc:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L1180e4
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1180dc
L11813c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3194880
	ldr	x3, [x8, #1536]  // sel tapped:
	adrp	x8, #3190784
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	ldr	x2, [sp, #8]
	mov	w4, #64
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-96]
	adrp	x9, #2834432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1181a0
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L1181a0:
	bl	imp___stack_chk_fail

// @function 1181a4 CLDM3TabBar -plusItem @16@0:8
CLDM3TabBar_plusItem_1181a4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #2834432
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3215360
	ldrsw	x8, [x8, #3096]
	ldr	x0, [x0, x8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3186688
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L118288
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #3203072
L118220:
	mov	x25, #0
	ldr	x21, [x24, #1304]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L118230:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L118248
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L118248:
	ldr	x8, [sp, #8]
	ldr	x22, [x8, x25, lsl #3]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L118290
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L118230
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L118220
L118288:
	mov	x20, #0
	b	L11829c
L118290:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
L11829c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2834432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1182e0
	mov	x0, x20
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L1182e0:
	bl	imp___stack_chk_fail

// @function 1182e4 CLDM3TabBar -hitTest:withEvent: @40@0:8{CGPoint=dd}16@32
CLDM3TabBar_hitTest_withEvent__1182e4:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3215360
	ldr	x8, [x8, #1472]
	stp	x0, x8, [sp]
	adrp	x8, #3190784
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, x19
	b.eq	L118340
	adrp	x8, #3215360
	ldrsw	x8, [x8, #3112]
	ldr	x8, [x19, x8]
	cmp	x20, x8
	csel	x0, xzr, x20, eq
	b	L118344
L118340:
	mov	x0, #0
L118344:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 118368 CLDM3TabBar -tapped: v24@0:8@16
CLDM3TabBar_tapped__118368:
	sub	sp, sp, #400
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x1, [x8, #1512]  // sel source
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1188c4
	adrp	x8, #3215360
	ldrsw	x27, [x8, #3096]
	ldr	x0, [x21, x27]
	adrp	x8, #3190784
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3203072
	ldr	x22, [x8, #1304]  // sel plus
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x25, #9223372036854775807
	cmp	x24, x25
	ccmp	w0, #0, #0, ne
	b.ne	L118538
	adrp	x8, #3215360
	ldrsw	x8, [x8, #3100]
	ldr	x8, [x21, x8]
	cmp	x24, x8
	b.ne	L118538
	bl	imp_CACurrentMediaTime
	adrp	x8, #1343488
	ldr	d1, [x8, #2000]
	fadd	d0, d0, d1
	adrp	x8, #3215360
	ldrsw	x8, [x8, #3244]
	str	d0, [x21, x8]
	adrp	x8, #3211264
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3190784
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3190784
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3186688
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #3024]  // sel removeAllAnimations
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3211264
	ldr	x21, [x8, #2744]
	adrp	x22, #2834432
	ldr	x22, [x22, #768]
	stur	x22, [x29, #-152]
	adrp	x8, #1343488
	ldr	d8, [x8, #1600]
	stur	d8, [x29, #-144]
	adr	x8, #1096
	nop
	adrp	x9, #2834432
	add	x9, x9, #2368
	stp	x8, x9, [x29, #-136]
	mov	x0, x19
	bl	imp_objc_retain
	stur	x0, [x29, #-120]
	str	x22, [sp, #192]
	str	d8, [sp, #200]
	adr	x8, #1148
	nop
	adrp	x9, #2834432
	add	x9, x9, #3584
	stp	x8, x9, [sp, #208]
	bl	imp_objc_retain
	str	x0, [sp, #224]
	adrp	x8, #3190784
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #1343488
	ldr	d0, [x8, #3136]
	fmov	d1, xzr
	sub	x3, x29, #152
	add	x4, sp, #192
	mov	x0, x21
	mov	w2, #131074
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	sub_118a38
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldur	x0, [x29, #-120]
	b	L118830
L118538:
	adrp	x8, #3211264
	ldr	x0, [x8, #2720]
	adrp	x8, #3186688
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x24, x25
	ccmp	w0, #0, #0, ne
	b.ne	L118668
	adrp	x8, #3215360
	ldrsw	x25, [x8, #3100]
	ldr	x23, [x21, x25]
	cmp	x24, x23
	b.eq	L118668
	tbnz	x23, #63, L118668
	bl	imp_CACurrentMediaTime
	adrp	x8, #3215360
	ldrsw	x8, [x8, #3248]
	str	d0, [x21, x8]
	str	x24, [x21, x25]
	adrp	x8, #3190784
	ldr	x24, [x8, #1840]  // sel tabBar
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L118600
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_118ad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	b	L118604
L118600:
	mov	x24, #0
L118604:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3186688
	ldr	x25, [x8, #3520]  // sel count
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x0, [x21, x27]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.ne	L11864c
	adrp	x8, #3203072
	ldr	x1, [x8, #1520]  // sel fill:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
L11864c:
	adrp	x8, #3203072
	ldr	x1, [x8, #1528]  // sel switchFrom:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L118668:
	adrp	x8, #3211264
	ldr	x0, [x8, #2568]
	adrp	x8, #3186688
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2928640  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, #3
	csel	x24, x24, xzr, lo
	cmp	x24, #2
	b.eq	L1186dc
	cmp	x24, #1
	b.ne	L1186f0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L118838
	mov	x0, x20
	bl	sub_118f7c
	b	L118840
L1186dc:
	adrp	x8, #1343488
	ldr	d10, [x8, #1864]
	nop
	ldr	d8, [x8, #1712]
	b	L118700
L1186f0:
	adrp	x8, #1343488
	ldr	d10, [x8, #2384]
	nop
	ldr	d8, [x8, #2976]
L118700:
	adrp	x8, #3211264
	ldr	x23, [x8, #2744]
	adrp	x25, #2834432
	ldr	x25, [x25, #768]
	str	x25, [sp, #96]
	adrp	x8, #1343488
	ldr	d9, [x8, #1600]
	str	d9, [sp, #104]
	adr	x8, #3244
	nop
	adrp	x9, #2834432
	add	x9, x9, #3360
	stp	x8, x9, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #128]
	str	d10, [sp, #136]
	str	x25, [sp, #48]
	adr	x8, #3292
	nop
	str	d9, [sp, #56]
	adrp	x9, #2908160
	add	x9, x9, #3512
	stp	x8, x9, [sp, #64]
	str	x24, [sp, #88]
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #80]
	adrp	x8, #3190784
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	add	x2, sp, #96
	add	x3, sp, #48
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1187a8
	mov	x0, x20
	bl	sub_118f7c
	b	L1187b0
L1187a8:
	mov	x0, x20
	bl	sub_118a38
L1187b0:
	add	x0, sp, #184
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #61568
	movk	w1, #762, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	str	x25, [sp, #8]
	str	d9, [sp, #16]
	adr	x8, #3608
	nop
	adrp	x9, #2834432
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	add	x1, sp, #184
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #2834432
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
L118830:
	bl	imp_objc_release
	b	L1188c4
L118838:
	mov	x0, x20
	bl	sub_118a38
L118840:
	add	x0, sp, #184
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #61568
	movk	w1, #762, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #2834432
	ldr	x8, [x8, #768]
	str	x8, [sp, #144]
	adrp	x8, #1343488
	ldr	d0, [x8, #1600]
	str	d0, [sp, #152]
	adr	x8, #2844
	nop
	adrp	x9, #2834432
	add	x9, x9, #2176
	stp	x8, x9, [sp, #160]
	add	x8, sp, #144
	add	x22, x8, #32
	add	x1, sp, #184
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #2834432
	ldr	x1, [x1, #808]
	add	x2, sp, #144
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
L1188c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	add	sp, sp, #400
	ret

// @function 119628 CLDM3TabBar -sync: v20@0:8B16
CLDM3TabBar_sync__119628:
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x21, x0
	adrp	x8, #3186688
	ldr	x1, [x8, #1840]  // sel tabBar
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L119c90
	mov	x0, x26
	bl	sub_118ad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3182592
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L119c88
	str	x26, [sp, #8]
	adrp	x8, #3211264
	ldrsw	x26, [x8, #3096]
	ldr	x0, [x21, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.hs	L119744
	adrp	x8, #3198976
	ldr	x23, [x8, #1544]  // sel makeItem
	adrp	x8, #3182592
	ldr	x24, [x8, #3032]  // sel addSubview:
	nop
	ldr	x25, [x8, #3936]
	adrp	x8, #3211264
	ldrsw	x27, [x8, #3112]
L1196e0:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x21, x27]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, x26]
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.lo	L1196e0
L119744:
	ldr	x0, [x21, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.ls	L1197d8
	adrp	x8, #3186688
	ldr	x23, [x8, #1448]  // sel lastObject
	nop
	ldr	x24, [x8, #1248]
	nop
	ldr	x25, [x8, #1456]
L119780:
	ldr	x0, [x21, x26]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, x26]
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x0, [x21, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.hi	L119780
L1197d8:
	adrp	x8, #3198976
	ldr	x1, [x8, #1552]  // sel selectionIn:
	str	x21, [sp, #16]
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x19, #3211264
	tbz	x0, #63, L119918
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L119908
	mov	x24, #0
	adrp	x8, #3182592
	ldr	x27, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x23, [x8, #2928]
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #3198976
	ldr	x8, [x8, #848]  // sel isSelected
	stp	x8, x20, [sp, #24]
	adrp	x25, #3207168
L119838:
	mov	x0, x20
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, #3056]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1198e0
	mov	x0, x20
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x21
	mov	x21, x27
	mov	x27, x28
	mov	x28, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x20, x23
	mov	x23, x0
	mov	x0, x28
	mov	x28, x27
	mov	x27, x21
	mov	x21, x25
	adrp	x25, #3207168
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	w23, #0
	mov	x23, x20
	ldr	x20, [sp, #32]
	csel	x28, x24, x28, ne
	b	L1198e8
L1198e0:
	mov	x0, x19
	bl	imp_objc_release
L1198e8:
	add	x24, x24, #1
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	L119838
	adrp	x19, #3211264
	tbz	x28, #63, L119918
L119908:
	ldrsw	x8, [x19, #3100]
	ldr	x9, [sp, #16]
	ldr	x8, [x9, x8]
	bic	x28, x8, x8, asr #63
L119918:
	ldrsw	x23, [x19, #3100]
	ldr	x8, [sp, #16]
	ldr	x8, [x8, x23]
	tbnz	x8, #63, L1199b8
	cmp	x28, x8
	b.eq	L1199b8
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3252]
	ldp	x26, x1, [sp, #8]
	ldrb	w9, [x1, x8]
	cbnz	w9, L119c88
	mov	w9, #1
	strb	w9, [x1, x8]
	sub	x0, x29, #88
	bl	imp_objc_initWeak
	adrp	x8, #2830336
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	adrp	x8, #1339392
	ldr	d0, [x8, #1600]
	str	d0, [sp, #88]
	adr	x8, #844
	nop
	adrp	x9, #2830336
	add	x9, x9, #2176
	stp	x8, x9, [sp, #96]
	add	x8, sp, #80
	add	x19, x8, #32
	sub	x1, x29, #88
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #2830336
	ldr	x0, [x0, #808]
	add	x1, sp, #80
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #88
	bl	imp_objc_destroyWeak
	b	L119c88
L1199b8:
	adrp	x24, #3227648
	ldr	x19, [x24, #2688]
	cmp	x19, x28
	b.eq	L119a4c
	tbz	x8, #63, L119a4c
	tbnz	x19, #63, L119a4c
	ldr	x8, [sp, #16]
	ldr	x0, [x8, x26]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.ge	L119a4c
	ldr	x21, [sp, #16]
	ldr	x0, [x21, x26]
	ldr	x2, [x24, #2688]
	adrp	x8, #3182592
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #1304]  // sel plus
	bl	imp_objc_msgSend
	cbz	w0, L119a28
	mov	x0, x19
	bl	imp_objc_release
	b	L119a4c
L119a28:
	adrp	x8, #3182592
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	bl	imp_CGRectIsEmpty
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w22, #0, L119c10
L119a4c:
	ldr	x21, [sp, #16]
	ldr	x19, [x21, x23]
	str	x28, [x21, x23]
	str	x28, [x24, #2688]
	adrp	x8, #3198976
	ldr	x1, [x8, #1520]  // sel fill:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3256]
	ldrb	w8, [x21, x8]
	ldr	x26, [sp, #8]
	cbnz	w8, L119c88
	cmp	x19, #0
	cset	w23, lt
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3260]
	add	x19, x21, x8
	adrp	x8, #3182592
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	ldp	d0, d1, [x19]
	ldp	d2, d3, [x19, #16]
	bl	imp_CGRectEqualToRect
	eor	w8, w0, #0x1
	orr	w23, w23, w8
	adrp	x25, #3211264
	adrp	x24, #3211264
	tbnz	w23, #0, L119b00
	ldrsw	x8, [x24, #3264]
	ldr	x0, [x21, x8]
	cbz	x0, L119b00
	ldrsw	x8, [x25, #3268]
	ldr	x2, [x21, x8]
	adrp	x8, #3182592
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	tbnz	w0, #0, L119c88
L119b00:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	stp	d0, d1, [x19]
	stp	d2, d3, [x19, #16]
	ldrsw	x8, [x25, #3268]
	ldr	x1, [x21, x8]
	ldrsw	x8, [x24, #3264]
	add	x0, x21, x8
	bl	imp_objc_storeStrong
	cbz	w23, L119b50
	adrp	x8, #3198976
	ldr	x1, [x8, #1560]  // sel layoutItems
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1568]  // sel showSelection
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L119c88
L119b50:
	bl	imp_CACurrentMediaTime
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3244]
	ldr	d1, [x21, x8]
	fcmp	d0, d1
	b.mi	L119c88
	adrp	x23, #3207168
	ldr	x0, [x23, #2744]
	adrp	x8, #3198976
	ldr	x1, [x8, #1576]  // sel areAnimationsEnabled
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [x23, #2744]
	adrp	x8, #3198976
	ldr	x22, [x8, #1584]  // sel setAnimationsEnabled:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2744]
	adrp	x8, #2830336
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #1339392
	ldr	d0, [x8, #1600]
	adr	x8, #740
	nop
	adrp	x9, #2830336
	add	x9, x9, #2368
	str	d0, [sp, #48]
	stp	x8, x9, [sp, #56]
	str	x21, [sp, #72]
	adrp	x8, #3182592
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1339392
	ldr	d0, [x8, #1632]
	nop
	ldr	d2, [x8, #1608]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #40
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2744]
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L119c88
L119c10:
	ldr	x8, [x24, #2688]
	ldr	x21, [sp, #16]
	str	x8, [x21, x23]
	adrp	x8, #3198976
	ldr	x19, [x8, #1520]  // sel fill:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1560]  // sel layoutItems
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1568]  // sel showSelection
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x22, [x21, x23]
	str	x28, [x21, x23]
	str	x28, [x24, #2688]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x1, [x8, #1528]  // sel switchFrom:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x26, [sp, #8]
L119c88:
	mov	x0, x20
	bl	imp_objc_release
L119c90:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	add	sp, sp, #224
	ret

// @function 119ecc CLDM3TabBar -showSelection v16@0:8
CLDM3TabBar_showSelection_119ecc:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	adrp	x8, #3211264
	ldrsw	x26, [x8, #3096]
	ldr	x0, [x0, x26]
	adrp	x23, #3182592
	ldr	x1, [x23, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L11a074
	mov	x20, #0
	adrp	x8, #3182592
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3198976
	ldr	x24, [x8, #1304]  // sel plus
	adrp	x8, #3182592
	ldr	x9, [x8, #2720]  // sel shared
	nop
	ldr	x8, [x8, #2808]
	stp	x8, x9, [sp, #32]
	adrp	x8, #3198976
	ldr	x9, [x8, #1448]  // sel pill
	adrp	x8, #3186688
	ldr	x8, [x8, #32]  // sel setAlpha:
	stp	x8, x9, [sp, #16]
	adrp	x8, #3190784
	ldr	x8, [x8, #2312]  // sel label
	stp	x24, x8, [sp]
	ldr	x27, [x23, #3520]
	ldr	x28, [sp, #16]
L119f60:
	ldr	x0, [x19, x26]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a054
	adrp	x8, #3211264
	ldrsw	x8, [x8, #3100]
	ldr	x8, [x19, x8]
	cmp	x20, x8
	mov	x22, x21
	cset	w21, eq
	adrp	x8, #3207168
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #32]
	adrp	x2, #2924544  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #1
	cset	w25, eq
	cset	w8, ne
	and	w8, w21, w8
	ucvtf	d8, w8
	mov	x0, x23
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	orr	w8, w21, w25
	mov	x21, x22
	ucvtf	d8, w8
	mov	x0, x23
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x24, [sp]
	bl	imp_objc_release
L11a054:
	mov	x0, x23
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x0, [x19, x26]
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.lo	L119f60
L11a074:
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	ret

// @function 11a098 CLDM3TabBar -selectionIn: q24@0:8@16
CLDM3TabBar_selectionIn__11a098:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3182592
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_113158
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x21, L11a3f0
	adrp	x8, #3178496
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L11a1c0
	mov	x23, #0
	adrp	x8, #3178496
	ldr	x25, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3182592
	ldr	x24, [x8, #992]  // sel selectedViewController
	adrp	x26, #2994176  // str "viewController"
	add	x26, x26, #4032
L11a13c:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x26
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x27, L11a19c
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	cmp	x27, x28
	b.eq	L11a3f8
L11a19c:
	mov	x0, x27
	bl	imp_objc_release
	add	x23, x23, #1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L11a13c
	b	L11a1c8
L11a1c0:
	adrp	x8, #3182592
	ldr	x24, [x8, #992]  // sel selectedViewController
L11a1c8:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	cbz	x0, L11a3ec
	stp	x20, x0, [sp, #8]
	mov	w24, #0
	adrp	x8, #3178496
	ldr	x20, [x8, #2928]  // sel class
	adrp	x8, #3182592
	adrp	x9, #3178496
	ldr	x26, [x8, #616]
	adrp	x8, #3194880
	adrp	x10, #3178496
	ldr	x11, [x9, #2936]
	adrp	x9, #3186688
	ldr	x12, [x8, #1800]
	mov	w28, #3
	ldr	x8, [x10, #3560]
	stp	x8, x11, [sp, #40]
	ldr	x8, [x9, #2920]
	stp	x8, x12, [sp, #24]
	mov	x23, x0
	str	x20, [sp, #56]
L11a230:
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	adrp	x2, #2990080  // str "Profile"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a420
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2990080  // str "Inbox"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a404
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2990080  // str "Notification"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a404
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2990080  // str "Message"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a404
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2994176  // str "Friend"
	add	x2, x2, #4064
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a414
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2998272  // str "Following"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a414
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2998272  // str "Shop"
	add	x2, x2, #32
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a40c
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2998272  // str "Mall"
	add	x2, x2, #64
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a40c
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2998272  // str "ECM"
	add	x2, x2, #96
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a40c
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2990080  // str "Feed"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a41c
	mov	x0, x27
	mov	x1, x26
	adrp	x2, #2998272  // str "Home"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a41c
	adrp	x8, #3203072
	ldr	x0, [x8, #3008]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	tbz	w0, #0, L11a388
	mov	x0, x23
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L11a398
L11a388:
	mov	x0, x23
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
L11a398:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cmp	w24, #1
	ldr	x20, [sp, #56]
	b.hi	L11a3e0
	add	w24, w24, #1
	mov	x23, x25
	cbnz	x25, L11a230
L11a3e0:
	mov	x0, x25
	bl	imp_objc_release
	ldp	x20, x0, [sp, #8]
L11a3ec:
	bl	imp_objc_release
L11a3f0:
	mov	x23, #-1
	b	L11a4c0
L11a3f8:
	mov	x0, x27
	bl	imp_objc_release
	b	L11a4c0
L11a404:
	mov	w28, #2
	b	L11a420
L11a40c:
	mov	w28, #4
	b	L11a420
L11a414:
	mov	w28, #1
	b	L11a420
L11a41c:
	mov	x28, #0
L11a420:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L11a4b8
	mov	x23, #0
	adrp	x8, #3178496
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
L11a454:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_11dc78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_113314
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x26, x28
	b.eq	L11a4bc
	add	x23, x23, #1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L11a454
L11a4b8:
	mov	x23, #-1
L11a4bc:
	ldr	x20, [sp, #8]
L11a4c0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbz	x23, #63, L11a5c8
	adrp	x25, #3178496
	ldr	x1, [x25, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L11a5c4
	mov	x23, #0
	adrp	x8, #3178496
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x21, [x8, #2928]
	nop
	ldr	x22, [x8, #2936]
	adrp	x8, #3194880
	ldr	x8, [x8, #848]  // sel isSelected
	str	x8, [sp, #56]
	adrp	x24, #3203072
	ldr	x25, [x25, #3520]
L11a528:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x24, #3056]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L11a5a4
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	tbz	w28, #0, L11a5ac
	b	L11a5c8
L11a5a4:
	mov	x0, x26
	bl	imp_objc_release
L11a5ac:
	add	x23, x23, #1
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L11a528
L11a5c4:
	mov	x23, #-1
L11a5c8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 11a5f4 CLDM3TabBar -fill: v24@0:8@16
CLDM3TabBar_fill__11a5f4:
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
	sub	sp, sp, #2032
	mov	x22, x0
	adrp	x8, #2826240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #936]
	adrp	x8, #3207168
	ldrsw	x8, [x8, #3100]
	ldr	x23, [x22, x8]
	adrp	x8, #3203072
	ldr	x0, [x8, #2568]
	adrp	x8, #3178496
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2920448  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #3
	csel	x24, x20, xzr, lo
	adrp	x8, #3194880
	ldr	x1, [x8, #1592]  // sel buildStyle
	str	x22, [sp, #1056]
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3203072
	ldr	x0, [x8, #2640]
	str	x21, [sp, #520]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #952]
	adrp	x8, #1335296
	ldr	d8, [x8, #2968]
	nop
	ldr	d1, [x8, #3016]
	mov	v0.16b, v8.16b
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1335296
	ldr	d0, [x8, #1648]
	nop
	ldr	d1, [x8, #1864]
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1335296
	ldr	d0, [x8, #3144]
	nop
	ldr	d1, [x8, #1664]
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3186688
	adrp	x19, #3207168
	adrp	x26, #3178496
	adrp	x28, #1335296
	adrp	x27, #3178496
	cmp	x24, #1
	str	x23, [sp, #920]
	str	x24, [sp, #1080]
	b.ne	L11a820
	str	x25, [sp, #1168]
	tbnz	x23, #63, L11a7cc
	ldr	x1, [x27, #3520]
	ldr	x22, [sp, #936]
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ge	L11a7cc
	adrp	x8, #3178496
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_11dc78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_113314
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x24, #2
	b.hs	L11d998
L11a7cc:
	mov	w27, #0
L11a7d0:
	ldrsw	x24, [x19, #3160]
	ldr	x25, [sp, #1056]
	ldrb	w8, [x25, x24]
	adrp	x23, #3207168
	cmp	w8, w27
	b.ne	L11a864
	ldrsw	x8, [x23, #3120]
	ldr	x0, [x25, x8]
	adrp	x8, #3182592
	ldr	x1, [x8, #1536]  // sel backgroundColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L11a864
	mov	x19, x28
	adrp	x8, #3178496
	ldr	x23, [x8, #2976]  // sel setBackgroundColor:
	b	L11aa20
L11a820:
	cmp	x24, #2
	b.ne	L11a93c
	ldr	x1, [x8, #1856]
	ldr	x0, [sp, #952]
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #3203072
	ldr	x0, [x9, #2696]
	adrp	x9, #3182592
	ldr	x1, [x9, #24]  // sel colorWithWhite:alpha:
	str	x25, [sp, #1168]
	tbz	w8, #0, L11abe0
	adrp	x8, #1339392
	ldr	d0, [x8, #560]
	adrp	x8, #1335296
	ldr	d1, [x8, #2984]
	b	L11abf0
L11a864:
	strb	w27, [x25, x24]
	cmp	w27, #0
	mov	w8, #1
	cinc	x2, x8, eq
	adrp	x8, #3207168
	ldrsw	x24, [x8, #3132]
	ldr	x0, [x25, x24]
	adrp	x8, #3190784
	ldr	x1, [x8, #1560]  // sel setOverrideUserInterfaceStyle:
	bl	imp_objc_msgSend
	ldr	x8, [x25, x24]
	cbz	x8, L11a8f8
	adrp	x8, #3203072
	ldr	x0, [x8, #2640]
	adrp	x8, #3186688
	ldr	x1, [x8, #976]  // sel hasNativeGlass
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11a8f8
	adrp	x8, #3203072
	ldr	x0, [x8, #3440]
	cmp	w27, #0
	mov	w8, #16
	mov	w9, #11
	csel	x2, x9, x8, ne
	adrp	x8, #3186688
	ldr	x1, [x8, #472]  // sel effectWithStyle:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x25, x24]
	adrp	x8, #3186688
	ldr	x1, [x8, #1072]  // sel setEffect:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L11a8f8:
	adrp	x8, #3194880
	ldr	x1, [x8, #1312]  // sel applyMaterial
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3203072
	ldr	x0, [x8, #2696]
	adrp	x8, #3182592
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	cbz	w27, L11a9c0
	adrp	x8, #1712128
	ldr	d1, [x8, #1632]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w25, #0
	mov	w24, #1
	b	L11a9dc
L11a93c:
	mov	x28, x21
	mov	x21, x25
	adrp	x8, #3178496
	ldr	x22, [x8, #2984]  // sel layer
	ldr	x26, [sp, #1056]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1335296
	ldr	d8, [x8, #1792]
	nop
	ldr	d1, [x8, #2384]
	mov	v0.16b, v8.16b
	bl	sub_11de3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x25, #3178496
	cbz	x0, L11af38
	ldr	x1, [x25, #2976]
	mov	x0, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L11af6c
L11a9c0:
	adrp	x8, #1712128
	ldr	d1, [x8, #1712]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w24, #0
	mov	w25, #1
L11a9dc:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldrsw	x8, [x23, #3120]
	ldr	x9, [sp, #1056]
	ldr	x0, [x9, x8]
	adrp	x8, #3178496
	ldr	x23, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w25, L11aa10
	mov	x0, x22
	bl	imp_objc_release
L11aa10:
	mov	x19, x28
	cbz	w24, L11aa20
	mov	x0, x22
	bl	imp_objc_release
L11aa20:
	adrp	x28, #3203072
	ldr	x0, [x28, #2696]
	adrp	x8, #3178496
	ldr	x22, [x8, #3280]  // sel clearColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x25, [sp, #1056]
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #2696]
	tbz	w27, #0, L11aab4
	adrp	x8, #3182592
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d1, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	b	L11aac0
L11aab4:
	adrp	x8, #3182592
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
L11aac0:
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1335296
	ldr	d0, [x8, #1992]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #928]
	mov	x0, x20
	bl	imp_objc_release
	str	xzr, [sp, #1872]
	str	xzr, [sp, #1680]
	str	xzr, [sp, #1392]
	mov	x8, #4607182418800017408
	str	x8, [sp, #1328]
	adrp	x8, #3203072
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x21, [x26, #3096]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #1872
	add	x3, sp, #1680
	add	x4, sp, #1392
	add	x5, sp, #1328
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	d1, [sp, #1680]
	ldr	d0, [x19, #1712]
	fcmp	d1, d0
	b.pl	L11abac
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x27, #3178496
	b	L11adb4
L11abac:
	ldr	x0, [x28, #2696]
	ldr	d0, [sp, #1872]
	adrp	x8, #1335296
	ldr	d2, [x8, #1656]
	fmaxnm	d1, d1, d2
	fmov	d3, #1.00000000
	fmin	d1, d1, d3
	ldr	d3, [sp, #1392]
	cbz	w27, L11ad78
	fmaxnm	d2, d3, d2
	fmov	d3, #0.75000000
	fmin	d2, d2, d3
	b	L11ad84
L11abe0:
	adrp	x8, #1630208
	ldr	d0, [x8, #1840]
	adrp	x8, #1339392
	ldr	d1, [x8, #600]
L11abf0:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x26, [sp, #1056]
	mov	x0, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3182592
	ldr	x1, [x8, #2392]  // sel hairline
	ldr	x25, [sp, #952]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1335296
	ldr	d0, [x8, #1616]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #904]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x21, [x8, #3112]  // sel bg
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #928]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #912]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #1168]
	bl	imp_objc_release
	str	x20, [sp, #592]
	mov	x0, x20
	bl	imp_objc_release
	mov	x22, x19
	b	L11af30
L11ad78:
	adrp	x8, #1335296
	ldr	d2, [x8, #2304]
	fmaxnm	d2, d3, d2
L11ad84:
	adrp	x27, #3178496
	adrp	x8, #3178496
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x25
L11adb4:
	mov	x0, x20
	bl	imp_objc_release
	str	xzr, [sp, #1872]
	str	xzr, [sp, #1680]
	str	xzr, [sp, #1392]
	mov	x8, #4607182418800017408
	str	x8, [sp, #1328]
	str	xzr, [sp, #1840]
	str	xzr, [sp, #1808]
	str	xzr, [sp, #1320]
	str	x8, [sp, #1312]
	adrp	x8, #3203072
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3182592
	ldr	x26, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #1872
	add	x3, sp, #1680
	add	x4, sp, #1392
	add	x5, sp, #1328
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x2, sp, #1840
	add	x3, sp, #1808
	add	x4, sp, #1320
	add	x5, sp, #1312
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x0, [x28, #2696]
	ldr	d0, [sp, #1872]
	ldr	d1, [sp, #1840]
	fsub	d1, d1, d0
	adrp	x8, #1335296
	ldr	d2, [x8, #1576]
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #1680]
	ldr	d3, [sp, #1808]
	fsub	d3, d3, d1
	fmul	d3, d3, d2
	fadd	d1, d1, d3
	ldr	d3, [sp, #1392]
	ldr	d4, [sp, #1320]
	fsub	d4, d4, d3
	fmul	d2, d4, d2
	fadd	d2, d3, d2
	adrp	x8, #3182592
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #912]
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3207168
	ldrsw	x8, [x8, #3196]
	ldr	x26, [sp, #1056]
	add	x0, x26, x8
	mov	x1, x24
	bl	imp_objc_storeStrong
	adrp	x8, #3207168
	ldrsw	x8, [x8, #3200]
	add	x0, x26, x8
	mov	x1, x20
	bl	imp_objc_storeStrong
	ldr	x0, [x28, #2696]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #592]
	ldr	x0, [sp, #1168]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x8, [sp, #928]
	str	x8, [sp, #904]
	mov	x28, x19
	adrp	x22, #3207168
L11af30:
	adrp	x23, #3186688
	b	L11b040
L11af38:
	adrp	x8, #1335296
	ldr	d1, [x8, #3072]
	mov	v0.16b, v8.16b
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x25, #2976]
	mov	x0, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L11af6c:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1335296
	ldr	d0, [x8, #2296]
	fmov	d1, #1.00000000
	bl	sub_11de3c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L11afa0
	mov	w26, #0
	mov	x24, x23
	b	L11afc4
L11afa0:
	adrp	x8, #1335296
	ldr	d0, [x8, #3152]
	nop
	ldr	d1, [x8, #1880]
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w26, #1
L11afc4:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	adrp	x8, #3178496
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x0, [sp, #1056]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w26, L11b018
	mov	x0, x24
	bl	imp_objc_release
L11b018:
	mov	x0, x23
	bl	imp_objc_release
	str	x21, [sp, #592]
	str	x20, [sp, #912]
	str	x20, [sp, #928]
	str	x28, [sp, #904]
	ldr	x26, [sp, #1056]
	mov	x22, x19
	adrp	x23, #3182592
	adrp	x28, #1331200
L11b040:
	adrp	x8, #2990080  // str "house"
	add	x8, x8, #2592
	adrp	x9, #2949120  // str "person.2"
	add	x9, x9, #4000
	str	x8, [sp, #1632]
	str	x9, [sp, #1640]
	adrp	x8, #2990080  // str "envelope"
	add	x8, x8, #2624
	adrp	x9, #2928640  // str "person"
	add	x9, x9, #2784
	str	x8, [sp, #1648]
	str	x9, [sp, #1656]
	adrp	x8, #2990080  // str "bag"
	add	x8, x8, #2656
	adrp	x19, #2969600  // str "magnifyingglass"
	add	x19, x19, #1536
	str	x8, [sp, #1664]
	str	x19, [sp, #1672]
	adrp	x20, #3198976
	ldr	x0, [x20, #2592]
	adrp	x8, #3174400
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1632
	mov	x1, x21
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]
	adrp	x8, #2990080  // str "house.fill"
	add	x8, x8, #2688
	adrp	x9, #2990080  // str "person.2.fill"
	add	x9, x9, #2720
	str	x8, [sp, #1584]
	str	x9, [sp, #1592]
	adrp	x8, #2990080  // str "envelope.fill"
	add	x8, x8, #2752
	adrp	x9, #2990080  // str "person.fill"
	add	x9, x9, #2784
	str	x8, [sp, #1600]
	str	x9, [sp, #1608]
	adrp	x8, #2990080  // str "bag.fill"
	add	x8, x8, #2816
	str	x8, [sp, #1616]
	str	x19, [sp, #1624]
	ldr	x0, [x20, #2592]
	add	x2, sp, #1584
	str	x21, [sp, #1136]
	mov	x1, x21
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	adrp	x8, #3198976
	ldr	x19, [x8, #2880]
	adrp	x8, #3244032
	ldr	x8, [x8, #24]
	cmp	x8, #0
	cset	w21, ne
	bl	sub_11df00
	mov	v8.16b, v0.16b
	bl	sub_3841c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x23, #1856]
	ldr	x0, [sp, #952]
	bl	imp_objc_msgSend
	ldrsw	x8, [x22, #3160]
	str	x8, [sp, #648]
	ldrb	w8, [x26, x8]
	adrp	x9, #3178496
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x0, x8, [sp, #40]
	ldr	x22, [sp, #1080]
	stp	x20, x22, [sp, #24]
	adrp	x2, #2990080  // str "%ld|%d|%.3f|%@|d%ld%d%d"
	add	x2, x2, #2848
	str	d8, [sp, #16]
	ldr	x8, [sp, #920]
	stp	x8, x21, [sp]
	mov	x0, x19
	str	x1, [sp, #528]
	bl	imp_objc_msgSend
	mov	x29, x29
	str	x0, [sp, #296]
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #896]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x24, [x27, #3520]
	ldr	x20, [sp, #936]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L11d75c
	mov	x23, #0
	adrp	x8, #3203072
	ldrsw	x25, [x8, #3096]
	adrp	x9, #3174400
	adrp	x11, #3190784
	adrp	x12, #3174400
	adrp	x13, #3178496
	adrp	x8, #3174400
	adrp	x10, #3174400
	adrp	x17, #2822144
	ldr	x17, [x17, #536]
	adrp	x14, #3190784
	adrp	x15, #3190784
	adrp	x16, #3178496
	ldr	d8, [x17]
	adrp	x2, #2822144
	ldr	x2, [x2, #520]
	adrp	x17, #3182592
	adrp	x0, #3182592
	adrp	x1, #3174400
	ldr	d9, [x2]
	adrp	x6, #2822144
	ldr	x6, [x6, #176]
	adrp	x5, #3174400
	adrp	x2, #3190784
	adrp	x3, #3174400
	adrp	x4, #3174400
	ldp	d10, d11, [x6]
	adrp	x6, #3178496
	adrp	x7, #1335296
	ldr	d0, [x7, #600]
	str	d0, [sp, #368]
	ldr	d0, [x28, #1712]
	str	d0, [sp, #336]
	adrp	x7, #1331200
	ldr	d0, [x7, #2384]
	str	d0, [sp, #328]
	nop
	ldr	d14, [x7, #1576]
	adrp	x7, #3178496
	adrp	x19, #1331200
	ldr	d0, [x19, #2976]
	str	d0, [sp, #288]
	adrp	x19, #3178496
	adrp	x20, #1331200
	ldr	d0, [x20, #1624]
	str	d0, [sp, #280]
	adrp	x20, #3174400
	adrp	x21, #1331200
	ldr	d0, [x21, #3152]
	str	d0, [sp, #272]
	cmp	x22, #1
	nop
	ldr	d0, [x21, #2280]
	str	d0, [sp, #208]
	mov	w21, #4
	adrp	x22, #1331200
	ldr	d0, [x22, #1808]
	str	d0, [sp, #200]
	csinc	x21, x21, xzr, ne
	str	x21, [sp, #872]
	adrp	x21, #1331200
	ldr	d0, [x21, #1600]
	str	d0, [sp, #192]
	adrp	x21, #3174400
	nop
	ldr	d0, [x22, #1776]
	str	d0, [sp, #144]
	adrp	x22, #3174400
	ldr	x9, [x9, #3632]
	str	x9, [sp, #888]
	fmov	d13, #3.00000000
	ldr	x9, [x11, #1600]
	str	x9, [sp, #864]
	fmov	d12, #1.00000000
	ldr	x9, [x12, #2928]
	str	x9, [sp, #944]
	ldr	x9, [x13, #616]
	str	x9, [sp, #856]
	ldr	x8, [x8, #2944]
	str	x8, [sp, #1024]
	ldr	x8, [x10, #2824]
	str	x8, [sp, #1168]
	ldr	x8, [x14, #1608]
	str	x8, [sp, #848]
	ldr	x8, [x15, #1304]
	str	x8, [sp, #1088]
	ldr	x8, [x16, #40]
	str	x8, [sp, #880]
	ldr	x8, [x17, #3936]
	str	x8, [sp, #840]
	ldr	x8, [x0, #2312]
	str	x8, [sp, #1064]
	ldr	x8, [x1, #3600]
	str	x8, [sp, #832]
	ldr	x8, [x5, #3192]
	str	x8, [sp, #992]
	ldr	x8, [x2, #1448]
	str	x8, [sp, #1032]
	ldr	x8, [x3, #2976]
	str	x8, [sp, #1016]
	ldr	x8, [x4, #3072]
	str	x8, [sp, #824]
	ldr	x8, [x6, #1632]
	str	x8, [sp, #816]
	ldr	x8, [x7, #1608]
	str	x8, [sp, #808]
	ldr	x8, [x19, #904]
	str	x8, [sp, #800]
	ldr	x8, [x20, #3056]
	str	x8, [sp, #568]
	ldr	x20, [sp, #936]
	ldr	x8, [x21, #3040]
	str	x8, [sp, #792]
	ldr	x8, [x22, #2984]
	str	x8, [sp, #960]
	mov	x22, x23
	adrp	x8, #3178496
	ldr	x8, [x8, #1720]  // sel setShadowOpacity:
	str	x8, [sp, #784]
	adrp	x8, #3178496
	ldr	x8, [x8, #1728]  // sel setShadowRadius:
	str	x8, [sp, #776]
	adrp	x8, #3178496
	ldr	x8, [x8, #1736]  // sel setShadowOffset:
	str	x8, [sp, #768]
	adrp	x8, #3190784
	ldr	x8, [x8, #1064]  // sel icon
	str	x8, [sp, #1040]
	adrp	x8, #3178496
	ldr	x8, [x8, #3960]  // sel mainScreen
	str	x8, [sp, #760]
	adrp	x8, #3178496
	ldr	x8, [x8, #1968]  // sel scale
	str	x8, [sp, #752]
	adrp	x8, #3190784
	ldr	x8, [x8, #1616]  // sel setRasterizationScale:
	str	x8, [sp, #744]
	adrp	x8, #3190784
	ldr	x8, [x8, #1624]  // sel setShouldRasterize:
	str	x8, [sp, #736]
	adrp	x8, #3174400
	ldr	x8, [x8, #3624]  // sel setAccessibilityLabel:
	str	x8, [sp, #728]
	adrp	x8, #3182592
	ldr	x8, [x8, #1824]  // sel setAccessibilityTraits:
	str	x8, [sp, #720]
	adrp	x8, #3182592
	ldr	x8, [x8, #1696]  // sel avatar
	str	x8, [sp, #560]
	adrp	x8, #3174400
	ldr	x8, [x8, #2800]  // sel objectForKey:
	str	x8, [sp, #216]
	adrp	x8, #3178496
	ldr	x9, [x8, #2232]  // sel bezierPath
	adrp	x8, #3182592
	ldr	x8, [x8, #1680]  // sel setUsesEvenOddFillRule:
	stp	x8, x9, [sp, #176]
	adrp	x8, #3178496
	ldr	x9, [x8, #704]  // sel preferredFormat
	nop
	ldr	x8, [x8, #720]
	stp	x8, x9, [sp, #160]
	adrp	x8, #3178496
	ldr	x8, [x8, #728]  // sel initWithSize:format:
	str	x8, [sp, #152]
	adrp	x8, #3178496
	ldr	x9, [x8, #744]  // sel imageWithActions:
	adrp	x8, #3186688
	ldr	x8, [x8, #2432]  // sel imageWithRenderingMode:
	stp	x8, x9, [sp, #128]
	adrp	x8, #3174400
	ldr	x8, [x8, #2848]  // sel setObject:forKey:
	str	x8, [sp, #112]
	adrp	x8, #3174400
	ldr	x8, [x8, #3536]  // sel setImage:
	str	x8, [sp, #672]
	adrp	x8, #3174400
	ldr	x8, [x8, #3104]  // sel setTintColor:
	str	x8, [sp, #640]
	adrp	x8, #3174400
	ldr	x9, [x8, #3112]  // sel bg
	adrp	x8, #3178496
	ldr	x8, [x8, #104]  // sel whiteColor
	str	x8, [sp, #320]
	adrp	x8, #3174400
	ldr	x8, [x8, #4008]  // sel blackColor
	str	x8, [sp, #248]
	adrp	x8, #3174400
	ldr	x8, [x8, #3064]  // sel textPrimary
	stp	x8, x9, [sp, #256]
	adrp	x8, #3178496
	ldr	x9, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	x8, [x8, #184]
	str	x8, [sp, #552]
	adrp	x8, #3174400
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #1160]
	adrp	x8, #3182592
	ldr	x8, [x8, #192]  // sel removeFromSuperlayer
	stp	x8, x9, [sp, #440]
	adrp	x8, #3174400
	ldr	x9, [x8, #4088]  // sel setName:
	adrp	x8, #3182592
	ldr	x8, [x8, #216]  // sel insertSublayer:atIndex:
	stp	x8, x9, [sp, #304]
	adrp	x8, #3174400
	ldr	x8, [x8, #3096]  // sel accentBright
	str	x8, [sp, #544]
	adrp	x8, #3178496
	ldr	x9, [x8, #1808]  // sel getRed:green:blue:alpha:
	nop
	ldr	x8, [x8, #1816]
	stp	x8, x9, [sp, #424]
	adrp	x8, #3174400
	ldr	x8, [x8, #3136]  // sel CGColor
	str	x8, [sp, #416]
	adrp	x8, #3174400
	ldr	x8, [x8, #3560]  // sel firstObject
	str	x8, [sp, #712]
	adrp	x8, #3178496
	ldr	x8, [x8, #856]  // sel boolValue
	str	x8, [sp, #1112]
	adrp	x8, #3178496
	ldr	x8, [x8, #1448]  // sel lastObject
	str	x8, [sp, #704]
	adrp	x8, #3174400
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x9, [x8, #2936]
	adrp	x8, #3190784
	ldr	x8, [x8, #1456]  // sel badge
	str	x8, [sp, #1048]
	adrp	x8, #3174400
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #984]
	adrp	x8, #3178496
	ldr	x8, [x8, #2760]  // sel systemRedColor
	stp	x9, x8, [sp, #400]
	adrp	x8, #3190784
	ldr	x8, [x8, #1632]  // sel nothingRed
	str	x8, [sp, #632]
	adrp	x8, #3178496
	ldr	x8, [x8, #152]  // sel viewWithTag:
	str	x8, [sp, #696]
	adrp	x8, #3174400
	ldr	x9, [x8, #3184]  // sel new
	nop
	ldr	x8, [x8, #4000]
	stp	x8, x9, [sp, #232]
	adrp	x8, #3174400
	ldr	x8, [x8, #3032]  // sel addSubview:
	str	x8, [sp, #224]
	adrp	x8, #3178496
	ldr	x8, [x8, #424]  // sel appendFormat:
	str	x8, [sp, #688]
	ldr	x8, [x27, #3520]
	str	x8, [sp, #680]
	add	x8, sp, #1328
	add	x8, x8, #24
	str	x8, [sp, #120]
	ldr	x19, [sp, #1056]
	str	x25, [sp, #1000]
	str	x21, [sp, #536]
L11b5e8:
	ldr	x0, [x19, x25]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x8, [sp, #1000]
	cmp	x22, x0
	b.hs	L11d760
	ldr	x0, [x19, x8]
	ldr	x19, [sp, #888]
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x23, [sp, #1104]
	mov	x0, x23
	ldr	x1, [sp, #864]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	sub_11dc78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x19, [sp, #1072]
	mov	x0, x19
	ldr	x1, [sp, #944]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #856]
	adrp	x2, #2990080  // str "Plus"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	str	x22, [sp, #1008]
	str	x20, [sp, #1096]
	tbz	w0, #0, L11b6c4
	mov	w20, #1
	ldr	x24, [sp, #920]
	b	L11b74c
L11b6c4:
	mov	x0, x20
	ldr	x1, [sp, #1024]
	bl	imp_objc_msgSend
	ldr	x24, [sp, #920]
	cbz	x0, L11b6e0
	mov	w20, #0
	b	L11b74c
L11b6e0:
	ldr	x23, [sp, #1072]
	mov	x0, x23
	adrp	x20, #2994176  // str "type"
	add	x20, x20, #192
	mov	x1, x20
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L11b73c
	mov	x0, x23
	mov	x1, x20
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #1168]
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w20, eq
	mov	x0, x23
	bl	imp_objc_release
	b	L11b740
L11b73c:
	mov	w20, #0
L11b740:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #1008]
L11b74c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x23, [sp, #1096]
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #1072]
	bl	imp_objc_release
	ldr	x19, [sp, #1104]
	mov	x0, x19
	ldr	x1, [sp, #848]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x20, [sp, #1088]
	mov	x1, x20
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	mov	x0, x19
	ldr	x1, [sp, #880]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	sub_113314
	mov	x26, x0
	cmp	x0, #3
	cset	w8, eq
	adrp	x9, #3244032
	ldr	x9, [x9, #24]
	cmp	x9, #0
	cset	w9, ne
	and	w2, w8, w9
	mov	x0, x19
	ldr	x1, [sp, #840]
	bl	imp_objc_msgSend
	cmp	x22, x24
	b.ne	L11b7ec
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	eor	w27, w0, #0x1
	b	L11b7f0
L11b7ec:
	mov	w27, #0
L11b7f0:
	ldr	x19, [sp, #1056]
	ldr	x25, [sp, #832]
	bl	imp_CACurrentMediaTime
	adrp	x8, #3203072
	ldrsw	x8, [x8, #3244]
	ldr	d1, [x19, x8]
	fcmp	d0, d1
	ldr	x24, [sp, #1104]
	b.pl	L11b8a8
	mov	x0, x24
	ldr	x23, [sp, #1064]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #1024]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L11b8a4
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #1096]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #1096]
L11b8a4:
	ldr	x20, [sp, #1088]
L11b8a8:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L11b8c8
	mov	w22, #0
	mov	x19, #0
	ldr	x20, [sp, #1064]
	b	L11b91c
L11b8c8:
	ldr	x19, [sp, #1096]
	mov	x0, x19
	ldr	x1, [sp, #1024]
	bl	imp_objc_msgSend
	ldr	x20, [sp, #1064]
	cbz	x0, L11b8e8
	mov	w22, #0
	b	L11b91c
L11b8e8:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w22, #1
	str	x0, [sp, #576]
L11b91c:
	ldr	x0, [sp, #1104]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #992]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L11b95c
	ldr	x0, [sp, #576]
	bl	imp_objc_release
	ldr	x0, [sp, #584]
	bl	imp_objc_release
L11b95c:
	ldr	x20, [sp, #1104]
	mov	x0, x20
	ldr	x1, [sp, #1088]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11b99c
	mov	x0, x20
	ldr	x1, [sp, #1032]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #1016]
	ldr	x2, [sp, #592]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L11b99c:
	cmp	w27, #0
	ldr	x8, [sp, #912]
	ldr	x9, [sp, #904]
	csel	x23, x8, x9, ne
	ldr	x22, [sp, #1080]
	cmp	x22, #1
	ldr	x8, [sp, #928]
	csel	x19, x23, x8, eq
	mov	x0, x20
	ldr	x1, [sp, #1064]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #824]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3198976
	ldr	x0, [x8, #3112]
	cmp	x22, #1
	str	x23, [sp, #1128]
	b.ne	L11ba0c
	ldr	x1, [sp, #816]
	fmov	d0, #10.50000000
	mov	v1.16b, v9.16b
	b	L11ba18
L11ba0c:
	ldr	x1, [sp, #816]
	fmov	d0, #17.00000000
	mov	v1.16b, v8.16b
L11ba18:
	bl	imp_objc_msgSend
	str	w27, [sp, #1144]
	str	x26, [sp, #1152]
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
	ldr	x24, [sp, #1104]
	mov	x0, x24
	ldr	x23, [sp, #1064]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #808]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #800]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x20, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w22, #0, L11babc
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #568]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L11babc:
	str	x25, [sp, #976]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #792]
	ldr	x2, [sp, #872]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x23, [sp, #960]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x20
	mov	x20, x0
	fmov	s0, wzr
	ldr	x25, [sp, #784]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x26, [sp, #776]
	mov	x1, x26
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x27, [sp, #768]
	mov	x1, x27
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x28, [sp, #1040]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	s0, wzr
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x26
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x27
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3198976
	ldr	x0, [x8, #3368]
	ldr	x1, [sp, #760]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #752]
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x25, [sp, #744]
	mov	x1, x25
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x22, [sp, #736]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #1096]
	mov	x0, x19
	ldr	x1, [sp, #1024]
	bl	imp_objc_msgSend
	mov	x2, x19
	ldr	x19, [sp, #1088]
	cbnz	x0, L11be4c
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #2990080  // str "\u0421\u043e\u0437\u0434\u0430\u0442\u044c"
	add	x8, x8, #2880
	csel	x2, x8, xzr, ne
L11be4c:
	mov	x0, x24
	ldr	x1, [sp, #728]
	bl	imp_objc_msgSend
	adrp	x8, #2822144
	ldr	x8, [x8, #352]
	ldr	x8, [x8]
	adrp	x9, #2822144
	ldr	x9, [x9, #368]
	ldr	x9, [x9]
	ldr	w25, [sp, #1144]
	cmp	w25, #0
	csel	x9, x9, xzr, ne
	orr	x2, x9, x8
	mov	x0, x24
	ldr	x1, [sp, #720]
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L11bf34
	adrp	x0, #2990080  // str "plus"
	add	x0, x0, #2912
	fmov	d0, #22.00000000
	mov	w1, #6
	bl	sub_11df94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #1040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #672]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #1080]
	cmp	x8, #1
	b.ne	L11bf74
	ldr	x8, [sp, #1056]
	ldr	x9, [sp, #648]
	ldrb	w8, [x8, x9]
	adrp	x9, #3198976
	ldr	x0, [x9, #2696]
	cbz	w8, L11c048
	ldr	x1, [sp, #320]
	bl	imp_objc_msgSend
	mov	w23, #0
	mov	w24, #0
	mov	w25, #0
	mov	w22, #1
	str	x0, [sp, #504]
	b	L11c064
L11bf34:
	mov	x0, x24
	ldr	x1, [sp, #560]
	bl	imp_objc_msgSend
	cbz	w0, L11bfa0
	adrp	x8, #3244032
	ldr	x19, [x8, #24]
	mov	x0, x24
	ldr	x1, [sp, #1040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #672]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L11ce70
L11bf74:
	cmp	x8, #2
	b.ne	L11bfb8
	ldr	x0, [sp, #952]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	w22, #0
	mov	w23, #0
	mov	w25, #0
	mov	w24, #1
	str	x0, [sp, #480]
	b	L11c064
L11bfa0:
	ldr	x8, [sp, #1080]
	cmp	x8, #2
	ldr	x24, [sp, #1152]
	b.ne	L11bfd8
	mov	x26, #0
	b	L11cda0
L11bfb8:
	ldp	d1, d0, [sp, #272]
	bl	sub_11db9c
	mov	w22, #0
	mov	w23, #0
	mov	w24, #0
	mov	w25, #1
	str	x0, [sp, #472]
	b	L11c064
L11bfd8:
	adrp	x8, #2637824
	add	x8, x8, #2056
	str	x8, [sp, #1840]
	adrp	x8, #2637824
	add	x8, x8, #2312
	str	x8, [sp, #1848]
	adrp	x8, #2637824
	add	x8, x8, #2822
	str	x8, [sp, #1856]
	adrp	x8, #2637824
	add	x8, x8, #3101
	str	x8, [sp, #1864]
	adrp	x8, #2633728
	add	x8, x8, #3349
	str	x8, [sp, #1808]
	adrp	x8, #2633728
	add	x8, x8, #3666
	str	x8, [sp, #1816]
	adrp	x8, #2637824
	add	x8, x8, #304
	str	x8, [sp, #1824]
	adrp	x8, #2637824
	add	x8, x8, #576
	str	x8, [sp, #1832]
	cmp	x24, #3
	b.ls	L11c4dc
	mov	x22, #0
	b	L11cd78
L11c048:
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	w22, #0
	mov	w24, #0
	mov	w25, #0
	mov	w23, #1
	str	x0, [sp, #456]
L11c064:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #640]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w25, L11c0a4
	ldr	x0, [sp, #472]
	bl	imp_objc_release
L11c0a4:
	cbz	w24, L11c0b0
	ldr	x0, [sp, #480]
	bl	imp_objc_release
L11c0b0:
	ldr	x19, [sp, #1056]
	cbz	w23, L11c0c0
	ldr	x0, [sp, #456]
	bl	imp_objc_release
L11c0c0:
	cbz	w22, L11c0cc
	ldr	x0, [sp, #504]
	bl	imp_objc_release
L11c0cc:
	ldr	x8, [sp, #1080]
	cmp	x8, #1
	b.ne	L11c110
	ldr	x8, [sp, #648]
	ldrb	w8, [x19, x8]
	adrp	x9, #3194880
	ldr	x0, [x9, #2696]
	cbz	w8, L11c160
	ldr	x1, [sp, #448]
	ldp	d1, d0, [sp, #328]
	bl	imp_objc_msgSend
	mov	w23, #0
	mov	w24, #0
	mov	w25, #0
	mov	w22, #1
	str	x0, [sp, #512]
	b	L11c184
L11c110:
	cmp	x8, #2
	b.ne	L11c13c
	ldr	x0, [sp, #952]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	w22, #0
	mov	w23, #0
	mov	w25, #0
	mov	w24, #1
	str	x0, [sp, #496]
	b	L11c184
L11c13c:
	ldr	d0, [sp, #288]
	ldr	d1, [sp, #368]
	bl	sub_11db9c
	mov	w22, #0
	mov	w23, #0
	mov	w24, #0
	mov	w25, #1
	str	x0, [sp, #488]
	b	L11c184
L11c160:
	ldr	x1, [sp, #448]
	mov	v0.16b, v12.16b
	ldr	d1, [sp, #368]
	bl	imp_objc_msgSend
	mov	w22, #0
	mov	w24, #0
	mov	w25, #0
	mov	w23, #1
	str	x0, [sp, #464]
L11c184:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1032]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #1016]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w25, L11c1c4
	ldr	x0, [sp, #488]
	bl	imp_objc_release
L11c1c4:
	cbz	w24, L11c1d0
	ldr	x0, [sp, #496]
	bl	imp_objc_release
L11c1d0:
	ldr	x19, [sp, #1104]
	cbz	w23, L11c1e0
	ldr	x0, [sp, #464]
	bl	imp_objc_release
L11c1e0:
	cbz	w22, L11c1ec
	ldr	x0, [sp, #512]
	bl	imp_objc_release
L11c1ec:
	movi	v0.16b, #0
	str	q0, [sp, #1264]
	str	q0, [sp, #1248]
	str	q0, [sp, #1232]
	str	q0, [sp, #1216]
	mov	x0, x19
	ldr	x1, [sp, #1032]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #960]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #552]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x2, sp, #1216
	add	x3, sp, #1456
	mov	x0, x19
	ldr	x1, [sp, #1160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11c34c
	mov	x20, x0
	mov	x21, #0
	ldr	x8, [sp, #1232]
	ldr	x25, [x8]
L11c27c:
	mov	x27, #0
	adrp	x8, #3174400
	ldr	x22, [x8, #192]  // sel name
	adrp	x8, #3170304
	ldr	x24, [x8, #3512]  // sel isEqualToString:
L11c290:
	ldr	x8, [sp, #1232]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L11c2a8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L11c2a8:
	ldr	x8, [sp, #1224]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	adrp	x2, #2985984  // str "cld.plusEdge"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	w26, L11c300
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x23
L11c300:
	add	x27, x27, #1
	cmp	x27, x20
	b.lo	L11c290
	add	x2, sp, #1216
	add	x3, sp, #1456
	mov	x0, x19
	ldr	x1, [sp, #1160]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L11c27c
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #1080]
	cmp	x8, #1
	b.ne	L11c4bc
	mov	x26, x21
	cbnz	x21, L11c3dc
	b	L11c360
L11c34c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #1080]
	cmp	x8, #1
	b.ne	L11c4c4
L11c360:
	adrp	x8, #3194880
	ldr	x0, [x8, #3496]
	ldr	x20, [sp, #960]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #312]
	adrp	x2, #2985984  // str "cld.plusEdge"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1032]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #304]
	mov	x2, x26
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L11c3dc:
	str	xzr, [sp, #1872]
	str	xzr, [sp, #1680]
	str	xzr, [sp, #1392]
	mov	x8, #4607182418800017408
	str	x8, [sp, #1328]
	ldr	x8, [sp, #1056]
	ldr	x9, [sp, #648]
	ldrb	w8, [x8, x9]
	eor	w8, w8, #0x1
	ucvtf	d15, w8
	ldr	x0, [sp, #952]
	ldr	x1, [sp, #544]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #1872
	add	x3, sp, #1680
	add	x4, sp, #1392
	add	x5, sp, #1328
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3194880
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #1872]
	fsub	d1, d15, d0
	fmul	d1, d1, d14
	fadd	d0, d0, d1
	ldr	d1, [sp, #1680]
	fsub	d2, d15, d1
	fmul	d2, d2, d14
	fadd	d1, d1, d2
	ldr	d2, [sp, #1392]
	fsub	d3, d15, d2
	fmul	d3, d3, d14
	fadd	d2, d2, d3
	ldr	x1, [sp, #424]
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #1016]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #1072]
	ldr	x21, [sp, #536]
	b	L11ce74
L11c4bc:
	mov	x26, x21
	b	L11c4c8
L11c4c4:
	mov	x26, #0
L11c4c8:
	ldr	x21, [sp, #536]
	mov	x0, x26
	ldr	x1, [sp, #440]
	bl	imp_objc_msgSend
	b	L11ce70
L11c4dc:
	cmp	w25, #0
	add	x8, sp, #1840
	add	x9, sp, #1808
	csel	x8, x8, x9, ne
	ldr	x22, [x8, x24, lsl #3]
	adrp	x8, #3239936
	ldr	x8, [x8, #344]
	cmn	x8, #1
	b.ne	L11d6e4
L11c500:
	adrp	x8, #3194880
	ldr	x0, [x8, #2632]
	mov	x8, #4627448617123184640
	stp	x22, x8, [sp]
	ldr	x1, [sp, #528]
	adrp	x2, #2990080  // str "%p|%.1f"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3239936
	ldr	x0, [x8, #336]
	ldr	x1, [sp, #216]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L11c560
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	b	L11cd68
L11c560:
	adrp	x8, #3194880
	ldr	x0, [x8, #3200]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #176]
	mov	w2, #0
	bl	imp_objc_msgSend
	str	xzr, [sp, #1328]
	add	x9, sp, #1328
	str	x9, [sp, #1336]
	ldr	d0, [sp, #208]
	str	d0, [sp, #1344]
	str	x22, [sp, #1352]
	adrp	x10, #2818048
	ldr	x10, [x10, #768]
	str	x10, [sp, #1872]
	ldr	d0, [sp, #200]
	str	d0, [sp, #1880]
	adr	x8, #42120
	nop
	str	x8, [sp, #1888]
	adrp	x8, #2891776
	add	x8, x8, #3944
	str	x8, [sp, #1896]
	mov	x8, #-7378697629483820647
	movk	x8, #39322
	movk	x8, #16281, lsl #48
	str	x8, [sp, #1904]
	str	x10, [sp, #1680]
	ldr	d0, [sp, #192]
	str	d0, [sp, #1688]
	adr	x8, #42096
	nop
	str	x8, [sp, #1696]
	adrp	x8, #2891776
	add	x8, x8, #3976
	str	x8, [sp, #1704]
	str	x9, [sp, #1712]
	ldrb	w8, [x22]
	cbz	w8, L11cc48
	mov	w19, #0
	mov	w20, #0
	adrp	x9, #3174400
	ldr	x11, [x9, #2280]  // sel addLineToPoint:
	nop
	ldr	x9, [x9, #2240]
	str	x9, [sp, #80]
	fmov	d15, xzr
	ldr	x9, [sp, #120]
	fmov	d0, xzr
	str	d0, [sp, #1120]
	adrp	x10, #3178496
	ldr	x10, [x10, #936]  // sel addQuadCurveToPoint:controlPoint:
	stp	x10, x11, [sp, #88]
	fmov	d0, xzr
	str	d0, [sp, #968]
	fmov	d0, xzr
	str	d0, [sp, #656]
	adrp	x10, #3178496
	ldr	x10, [x10, #88]  // sel closePath
	str	x10, [sp, #360]
	fmov	d0, xzr
	str	d0, [sp, #352]
	fmov	d0, xzr
	str	d0, [sp, #104]
	adrp	x10, #3174400
	ldr	x10, [x10, #2248]  // sel addCurveToPoint:controlPoint1:controlPoint2:
	str	x10, [sp, #56]
	fmov	d0, xzr
	str	d0, [sp, #64]
	fmov	d0, xzr
	str	d0, [sp, #72]
L11c68c:
	add	x10, x22, #1
L11c690:
	and	w11, w8, #0xff
	cmp	w11, #32
	b.eq	L11c6a4
	cmp	w11, #44
	b.ne	L11c6b0
L11c6a4:
	str	x10, [x9]
	ldrb	w8, [x10], #1
	b	L11c690
L11c6b0:
	cbz	w11, L11cc48
	and	w8, w8, #0xffffffdf
	sub	w8, w8, #65
	and	w8, w8, #0xff
	cmp	w8, #25
	b.hi	L11c6d4
	str	x10, [x9]
	ldurb	w19, [x10, #-1]
	b	L11c6e0
L11c6d4:
	tst	w19, #0xff
	b.eq	L11cc48
	sub	x10, x10, #1
L11c6e0:
	sxtb	w23, w19
	sub	w8, w19, #32
	cmp	w23, #96
	csel	w22, w8, w19, gt
	and	w8, w22, #0xff
	sub	w11, w8, #76
	cmp	w11, #2
	b.lo	L11c738
	cmp	w8, #84
	b.eq	L11c738
	cmp	w8, #90
	b.ne	L11c7dc
	mov	x0, x28
	ldr	x1, [sp, #360]
	bl	imp_objc_msgSend
	mov	w8, #0
	mov	w20, #90
	ldr	d0, [sp, #656]
	str	d0, [sp, #1120]
	ldr	d15, [sp, #968]
	tbz	w8, #0, L11cab4
	b	L11cc48
L11c738:
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1392
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1320
	blr	x8
	cbz	w0, L11ca38
	cmp	w23, #97
	b.lt	L11c784
	ldr	d0, [sp, #1392]
	fadd	d0, d15, d0
	str	d0, [sp, #1392]
	ldr	d0, [sp, #1320]
	ldr	d1, [sp, #1120]
	fadd	d0, d1, d0
	str	d0, [sp, #1320]
L11c784:
	and	w8, w22, #0xff
	cmp	w8, #76
	b.eq	L11c88c
	cmp	w8, #77
	b.ne	L11c8b4
	ldr	d0, [sp, #1392]
	ldr	d1, [sp, #1320]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	mov	x0, x28
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	ldr	d0, [sp, #1392]
	str	d0, [sp, #968]
	ldr	d0, [sp, #1320]
	str	d0, [sp, #656]
	cmp	w23, #96
	mov	w22, #76
	mov	w8, #108
	csel	w19, w8, w22, gt
	b	L11ca9c
L11c7dc:
	and	w8, w22, #0xff
	cmp	w8, #80
	b.le	L11c868
	cmp	w8, #81
	b.eq	L11c8f0
	cmp	w8, #83
	b.eq	L11c9a8
	cmp	w8, #86
	b.ne	L11c878
L11c800:
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1392
	blr	x8
	cbz	w0, L11ca38
	and	w8, w22, #0xff
	ldr	d0, [sp, #1392]
	fadd	d1, d15, d0
	cmp	w23, #96
	fcsel	d3, d1, d0, gt
	ldr	d1, [sp, #1120]
	fadd	d2, d1, d0
	fcsel	d0, d2, d0, gt
	cmp	w8, #72
	fcsel	d1, d1, d0, eq
	fcsel	d15, d3, d15, eq
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	mov	v0.16b, v15.16b
	str	d1, [sp, #1120]
	blr	x8
	mov	x0, x28
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	w8, #0
	b	L11caac
L11c868:
	cmp	w8, #67
	b.eq	L11c980
	cmp	w8, #72
	b.eq	L11c800
L11c878:
	mov	w8, #0
	add	x10, x10, #1
	str	x10, [x9]
	tbz	w8, #0, L11cab4
	b	L11cc48
L11c88c:
	ldr	d0, [sp, #1392]
	ldr	d1, [sp, #1320]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	mov	x0, x28
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	w22, #76
	b	L11ca9c
L11c8b4:
	and	w8, w20, #0xff
	cmp	w8, #84
	b.eq	L11c8c8
	cmp	w8, #81
	b.ne	L11ca44
L11c8c8:
	fadd	d0, d15, d15
	ldr	d1, [sp, #352]
	fsub	d1, d0, d1
	str	d1, [sp, #352]
	ldr	d0, [sp, #1120]
	fadd	d0, d0, d0
	ldr	d1, [sp, #104]
	fsub	d1, d0, d1
	str	d1, [sp, #104]
	b	L11ca50
L11c8f0:
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1392
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1320
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1312
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1304
	blr	x8
	cbz	w0, L11ca38
	cmp	w23, #96
	b.le	L11cb00
	ldr	d0, [sp, #1392]
	fadd	d0, d15, d0
	str	d0, [sp, #1392]
	ldr	d0, [sp, #1320]
	ldr	d2, [sp, #1120]
	fadd	d0, d2, d0
	str	d0, [sp, #1320]
	ldr	d0, [sp, #1312]
	fadd	d0, d15, d0
	str	d0, [sp, #1312]
	ldr	d1, [sp, #1304]
	fadd	d1, d2, d1
	str	d1, [sp, #1304]
	b	L11cb08
L11c980:
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1392
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1320
	blr	x8
	cbz	w0, L11ca38
L11c9a8:
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1312
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1304
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1296
	blr	x8
	cbz	w0, L11ca38
	ldr	x8, [sp, #1696]
	add	x0, sp, #1680
	add	x1, sp, #1288
	blr	x8
	cbz	w0, L11ca38
	and	w8, w22, #0xff
	cmp	w8, #83
	b.ne	L11cac8
	orr	w8, w20, #0x10
	and	w8, w8, #0xff
	cmp	w8, #83
	b.ne	L11cb70
	fadd	d0, d15, d15
	ldr	d1, [sp, #64]
	fsub	d0, d0, d1
	str	d0, [sp, #1392]
	ldr	d0, [sp, #1120]
	fadd	d0, d0, d0
	ldr	d1, [sp, #72]
	fsub	d0, d0, d1
	b	L11cb78
L11ca38:
	mov	w8, #1
	tbz	w8, #0, L11cab4
	b	L11cc48
L11ca44:
	ldr	d0, [sp, #1120]
	str	d0, [sp, #104]
	str	d15, [sp, #352]
L11ca50:
	ldr	d0, [sp, #1392]
	ldr	d1, [sp, #1320]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	str	d1, [sp, #1120]
	mov	v15.16b, v0.16b
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	ldr	d0, [sp, #352]
	ldr	d1, [sp, #104]
	blr	x8
	mov	v2.16b, v0.16b
	mov	v3.16b, v1.16b
	mov	x0, x28
	ldr	x1, [sp, #88]
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #1120]
	bl	imp_objc_msgSend
L11ca9c:
	mov	w8, #0
	ldr	d15, [sp, #1392]
	ldr	d0, [sp, #1320]
	str	d0, [sp, #1120]
L11caac:
	mov	x20, x22
	tbnz	w8, #0, L11cc48
L11cab4:
	ldr	x9, [sp, #1336]
	ldr	x22, [x9, #24]!
	ldrb	w8, [x22]
	cbnz	w8, L11c68c
	b	L11cc48
L11cac8:
	cmp	w23, #97
	b.lt	L11cbb8
	ldr	d0, [sp, #1392]
	fadd	d0, d15, d0
	str	d0, [sp, #1392]
	ldr	d0, [sp, #1320]
	ldr	d1, [sp, #1120]
	fadd	d0, d1, d0
	str	d0, [sp, #1320]
	ldr	d0, [sp, #1312]
	fadd	d0, d15, d0
	str	d0, [sp, #1312]
	ldr	d0, [sp, #1304]
	b	L11cb98
L11cb00:
	ldr	d0, [sp, #1312]
	ldr	d1, [sp, #1304]
L11cb08:
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	str	d1, [sp, #1120]
	mov	v15.16b, v0.16b
	ldr	d0, [sp, #1392]
	ldr	d1, [sp, #1320]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	mov	v2.16b, v0.16b
	mov	v3.16b, v1.16b
	mov	x0, x28
	ldr	x1, [sp, #88]
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #1120]
	bl	imp_objc_msgSend
	mov	w8, #0
	ldr	d0, [sp, #1392]
	str	d0, [sp, #352]
	ldr	d0, [sp, #1320]
	str	d0, [sp, #104]
	ldr	d15, [sp, #1312]
	mov	w20, #81
	ldr	d0, [sp, #1304]
	b	L11cc40
L11cb70:
	str	d15, [sp, #1392]
	ldr	d0, [sp, #1120]
L11cb78:
	str	d0, [sp, #1320]
	cmp	w23, #97
	b.lt	L11cbb8
	ldr	d0, [sp, #1312]
	fadd	d0, d15, d0
	str	d0, [sp, #1312]
	ldr	d0, [sp, #1304]
	ldr	d1, [sp, #1120]
L11cb98:
	fadd	d0, d1, d0
	str	d0, [sp, #1304]
	ldr	d0, [sp, #1296]
	fadd	d0, d15, d0
	str	d0, [sp, #1296]
	ldr	d0, [sp, #1288]
	fadd	d0, d1, d0
	str	d0, [sp, #1288]
L11cbb8:
	ldr	d0, [sp, #1296]
	ldr	d1, [sp, #1288]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	str	d0, [sp, #1120]
	str	d1, [sp, #72]
	ldr	d0, [sp, #1392]
	ldr	d1, [sp, #1320]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	str	d1, [sp, #64]
	mov	v15.16b, v0.16b
	ldr	d0, [sp, #1312]
	ldr	d1, [sp, #1304]
	ldr	x8, [sp, #1888]
	add	x0, sp, #1872
	blr	x8
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	x0, x28
	ldr	x1, [sp, #56]
	ldr	d0, [sp, #1120]
	ldp	d3, d1, [sp, #64]
	mov	v2.16b, v15.16b
	bl	imp_objc_msgSend
	mov	w8, #0
	ldr	d1, [sp, #1312]
	ldr	d0, [sp, #1304]
	stp	d1, d0, [sp, #64]
	ldr	d15, [sp, #1296]
	mov	x20, x22
	ldr	d0, [sp, #1288]
L11cc40:
	str	d0, [sp, #1120]
	tbz	w8, #0, L11cab4
L11cc48:
	adrp	x8, #3194880
	ldr	x0, [x8, #2936]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #160]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3194880
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	ldr	x1, [sp, #152]
	fmov	d0, #24.00000000
	mov	v1.16b, v0.16b
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2818048
	ldr	x8, [x8, #760]
	str	x8, [sp, #1392]
	ldr	d0, [sp, #144]
	str	d0, [sp, #1400]
	adr	x8, #40552
	nop
	str	x8, [sp, #1408]
	adrp	x8, #2822144
	add	x8, x8, #80
	str	x8, [sp, #1416]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #1424]
	add	x2, sp, #1392
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #128]
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L11cd34
	adrp	x8, #3239936
	ldr	x0, [x8, #336]
	ldr	x1, [sp, #112]
	mov	x2, x22
	mov	x3, x26
	bl	imp_objc_msgSend
L11cd34:
	ldr	x0, [sp, #1424]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x0, sp, #1680
	bl	imp_objc_release
	add	x0, sp, #1872
	bl	imp_objc_release
	add	x0, sp, #1328
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x20
	bl	imp_objc_release
L11cd68:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L11cd78:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, L11cda0
	mov	w22, #0
	mov	w23, #0
	mov	x19, x26
	ldr	x24, [sp, #1128]
	b	L11ce00
L11cda0:
	tbnz	x24, #63, L11cdd0
	cmp	w25, #0
	ldp	x9, x8, [sp, #384]
	csel	x0, x9, x8, ne
	ldr	x1, [sp, #888]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w22, #1
	str	x0, [sp, #344]
	b	L11cddc
L11cdd0:
	mov	w22, #0
	adrp	x0, #2936832  // str "circle"
	add	x0, x0, #864
L11cddc:
	ldr	x24, [sp, #1128]
	fmov	d0, #22.00000000
	mov	w1, #4
	bl	sub_11df94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w23, #1
	str	x0, [sp, #376]
L11ce00:
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #672]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w23, L11ce38
	ldr	x0, [sp, #376]
	bl	imp_objc_release
L11ce38:
	cbz	w22, L11ce44
	ldr	x0, [sp, #344]
	bl	imp_objc_release
L11ce44:
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #640]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L11ce70:
	ldr	x19, [sp, #1072]
L11ce74:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3215360
	ldr	x1, [x8, #2696]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #712]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #1112]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #968]
	mov	x0, x20
	ldr	x1, [sp, #704]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #1168]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w8, #34463
	movk	w8, #1, lsl #16
	add	x8, x8, #1
	cmp	x20, x8
	csel	x26, xzr, x20, hi
	ldr	x8, [sp, #1152]
	cmp	x8, #2
	b.ne	L11d37c
	cbz	w22, L11d37c
	cbnz	x26, L11d37c
	str	x22, [sp, #656]
	bl	imp_CACurrentMediaTime
	adrp	x8, #3239936
	ldr	d1, [x8, #360]
	fsub	d1, d0, d1
	fcmp	d1, d12
	b.pl	L11cf40
	adrp	x8, #3239936
	ldr	x26, [x8, #352]
	b	L11d378
L11cf40:
	str	d0, [x8, #360]
	adrp	x0, #2990080  // str "AWEIMInboxDataManager"
	add	x0, x0, #288
	bl	imp_NSClassFromString
	mov	x19, x0
	adrp	x0, #2928640  // str "sharedInstance"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L11cf94
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L11cf98
L11cf94:
	mov	x20, #0
L11cf98:
	adrp	x0, #2990080  // str "getAllChatModels"
	add	x0, x0, #320
	bl	imp_NSSelectorFromString
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L11cfd8
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L11cfdc
L11cfd8:
	mov	x19, #0
L11cfdc:
	adrp	x8, #3194880
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #944]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #400]
	bl	imp_objc_msgSend
	cbz	w0, L11d35c
	add	x8, sp, #1328
	movi	v0.16b, #0
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #64]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #1392
	add	x3, sp, #1680
	str	x0, [sp, #1120]
	ldr	x1, [sp, #1160]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x19, x20, [sp, #352]
	mov	x26, #0
	cbz	x0, L11d34c
	ldr	x8, [sp, #1408]
	ldr	x8, [x8]
	str	x8, [sp, #1128]
L11d048:
	mov	x27, #0
	adrp	x8, #3170304
	ldr	x8, [x8, #1664]  // sel valueForKey:
	str	x8, [sp, #1152]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #1144]
L11d064:
	ldr	x8, [sp, #1408]
	ldr	x8, [x8]
	ldr	x9, [sp, #1128]
	cmp	x8, x9
	b.eq	L11d080
	ldr	x0, [sp, #1120]
	bl	imp_objc_enumerationMutation
L11d080:
	ldr	x8, [sp, #1400]
	ldr	x24, [x8, x27, lsl #3]
	add	x8, sp, #1328
	movi	v0.16b, #0
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	adrp	x8, #2985984  // str "unreadCount"
	add	x8, x8, #352
	str	x8, [sp, #1840]
	adrp	x8, #2985984  // str "unreadMessageCount"
	add	x8, x8, #384
	str	x8, [sp, #1848]
	adrp	x8, #2985984  // str "badgeCount"
	add	x8, x8, #416
	str	x8, [sp, #1856]
	adrp	x8, #3190784
	ldr	x0, [x8, #2592]
	add	x2, sp, #1840
	ldr	x1, [sp, #1136]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #1328
	add	x3, sp, #1872
	ldr	x1, [sp, #1160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11d1ac
	ldr	x8, [sp, #1344]
	ldr	x28, [x8]
L11d100:
	mov	x22, #0
	adrp	x8, #3170304
	ldr	x19, [x8, #1664]  // sel valueForKey:
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L11d114:
	ldr	x8, [sp, #1344]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L11d12c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L11d12c:
	ldr	x8, [sp, #1336]
	ldr	x23, [x8, x22, lsl #3]
	mov	x0, x23
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L11d184
	mov	x0, x24
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	ldr	x2, [sp, #1168]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11d1bc
	mov	x0, x23
	bl	imp_objc_release
L11d184:
	add	x22, x22, #1
	cmp	x25, x22
	b.ne	L11d114
	add	x2, sp, #1328
	add	x3, sp, #1872
	mov	x0, x20
	ldr	x1, [sp, #1160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L11d100
L11d1ac:
	mov	x0, x20
	bl	imp_objc_release
	mov	x19, #0
	b	L11d1e4
L11d1bc:
	mov	x0, x23
	ldr	x1, [sp, #1168]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x19, #0
	b.gt	L11d2a8
L11d1e4:
	adrp	x0, #2985984  // str "conversation"
	add	x0, x0, #448
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L11d228
	mov	x0, x24
	ldr	x1, [sp, #1152]
	adrp	x2, #2985984  // str "conversation"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L11d22c
L11d228:
	mov	x20, #0
L11d22c:
	adrp	x0, #2985984  // str "unreadCount"
	add	x0, x0, #352
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L11d270
	mov	x0, x20
	ldr	x1, [sp, #1152]
	adrp	x2, #2985984  // str "unreadCount"
	add	x2, x2, #352
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L11d274
L11d270:
	mov	x23, #0
L11d274:
	mov	x0, x23
	mov	x1, x21
	ldr	x2, [sp, #1168]
	bl	imp_objc_msgSend
	cbz	w0, L11d298
	mov	x0, x23
	ldr	x1, [sp, #1168]
	bl	imp_objc_msgSend
	mov	x19, x0
L11d298:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L11d2a8:
	adrp	x0, #2985984  // str "mute"
	add	x0, x0, #480
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, x19
	cbz	w0, L11d308
	mov	x0, x24
	ldr	x1, [sp, #1152]
	adrp	x2, #2985984  // str "mute"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #1112]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	w23, #0
	csel	x8, xzr, x19, ne
L11d308:
	sub	x9, x19, #1
	mov	w10, #34463
	movk	w10, #1, lsl #16
	cmp	x9, x10
	csel	x8, x8, xzr, lo
	add	x26, x8, x26
	add	x27, x27, #1
	ldr	x8, [sp, #1144]
	cmp	x27, x8
	b.ne	L11d064
	add	x2, sp, #1392
	add	x3, sp, #1680
	ldr	x0, [sp, #1120]
	ldr	x1, [sp, #1160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L11d048
L11d34c:
	ldr	x0, [sp, #1120]
	bl	imp_objc_release
	ldp	x19, x20, [sp, #352]
	b	L11d360
L11d35c:
	mov	x26, #0
L11d360:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L11d370:
	adrp	x8, #3235840
	str	x26, [x8, #352]
L11d378:
	ldr	x22, [sp, #656]
L11d37c:
	mov	x25, x22
	eor	w19, w22, #0x1
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1048]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #984]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cmp	x26, #1
	b.lt	L11d3d0
	cmp	x26, #99
	b.le	L11d3dc
	mov	w22, #0
	adrp	x19, #2981888  // str "99+"
	add	x19, x19, #2944
	b	L11d40c
L11d3d0:
	mov	w22, #0
	mov	x19, #0
	b	L11d40c
L11d3dc:
	adrp	x8, #3190784
	ldr	x0, [x8, #2632]
	str	x26, [sp]
	ldr	x1, [sp, #528]
	adrp	x2, #2912256  // str "%ld"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w22, #1
	str	x0, [sp, #624]
L11d40c:
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1048]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #992]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L11d444
	ldr	x0, [sp, #624]
	bl	imp_objc_release
L11d444:
	ldr	x8, [sp, #1080]
	cmp	x8, #2
	b.ne	L11d470
	ldr	x0, [sp, #952]
	ldr	x1, [sp, #632]
	bl	imp_objc_msgSend
	mov	w23, #0
	mov	w24, #0
	mov	w22, #1
	str	x0, [sp, #664]
	b	L11d4d0
L11d470:
	cmp	x8, #1
	b.ne	L11d49c
	adrp	x8, #3190784
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #408]
	bl	imp_objc_msgSend
	mov	w22, #0
	mov	w24, #0
	mov	w23, #1
	str	x0, [sp, #608]
	b	L11d4d0
L11d49c:
	adrp	x8, #3190784
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #616]
	ldr	x1, [sp, #544]
	bl	imp_objc_msgSend
	mov	w22, #0
	mov	w23, #0
	mov	w24, #1
	str	x0, [sp, #600]
L11d4d0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1048]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #1016]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w24, L11d518
	ldr	x0, [sp, #600]
	bl	imp_objc_release
	ldr	x0, [sp, #616]
	bl	imp_objc_release
L11d518:
	cbz	w23, L11d524
	ldr	x0, [sp, #608]
	bl	imp_objc_release
L11d524:
	ldr	x19, [sp, #1104]
	cbz	w22, L11d534
	ldr	x0, [sp, #664]
	bl	imp_objc_release
L11d534:
	mov	x0, x19
	ldr	x1, [sp, #1032]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #696]
	mov	w2, #4242
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #1080]
	cmp	x8, #2
	b.ne	L11d588
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1088]
	bl	imp_objc_msgSend
	tbz	w0, #0, L11d5a4
L11d588:
	mov	x0, x19
	ldr	x1, [sp, #984]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x20, [sp, #936]
	ldr	x22, [sp, #1008]
	b	L11d65c
L11d5a4:
	ldr	x22, [sp, #1008]
	cbnz	x19, L11d618
	adrp	x8, #3190784
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #232]
	mov	w2, #4242
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #880]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #1104]
	ldr	x1, [sp, #1032]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #224]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
L11d618:
	ldr	x0, [sp, #952]
	ldr	x1, [sp, #632]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #1016]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #984]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x20, [sp, #936]
L11d65c:
	ldr	x23, [sp, #1104]
	mov	x0, x23
	ldr	x1, [sp, #1088]
	bl	imp_objc_msgSend
	stp	x25, x26, [sp, #16]
	ldr	x24, [sp, #1096]
	stp	x24, x0, [sp]
	ldr	x0, [sp, #896]
	ldr	x1, [sp, #688]
	adrp	x2, #2981888  // str "|%@%d%d%ld"
	add	x2, x2, #2976
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #968]
	bl	imp_objc_release
	ldr	x0, [sp, #976]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #1072]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x22, x22, #1
	mov	x0, x20
	ldr	x24, [sp, #680]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x22, x0
	ldr	x19, [sp, #1056]
	ldr	x25, [sp, #1000]
	b.lo	L11b5e8
	b	L11d760
L11d6e4:
	adrp	x0, #3235840
	add	x0, x0, #344
	adrp	x1, #2887680
	add	x1, x1, #3912
	bl	imp_dispatch_once
	b	L11c500
	b	L11d710
	b	L11d710
	b	L11d710
	b	L11d710
	b	L11d710
L11d710:
	mov	x19, x0
	mov	x26, #0
	b	L11d744
	b	L11d740
	b	L11d740
	b	L11d740
	b	L11d740
	b	L11d740
	b	L11d740
	b	L11d740
	b	L11d740
	b	L11d740
L11d740:
	mov	x19, x0
L11d744:
	cmp	w1, #1
	b.ne	L11db90
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L11d370
L11d75c:
	ldr	x19, [sp, #1056]
L11d760:
	adrp	x8, #3194880
	ldrsw	x8, [x8, #3268]
	add	x0, x19, x8
	ldr	x1, [sp, #296]
	bl	imp_objc_storeStrong
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3235840
	ldr	x8, [x8, #24]
	cbz	x8, L11d794
L11d78c:
	mov	x0, x19
	b	L11dae0
L11d794:
	movi	v0.16b, #0
	add	x8, sp, #1328
	stp	q0, q0, [x8, #576]
	stp	q0, q0, [x8, #544]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3166208
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #1872
	add	x3, sp, #1680
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11d854
	ldr	x8, [sp, #1888]
	ldr	x24, [x8]
L11d7d8:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L11d7e4:
	ldr	x8, [sp, #1888]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L11d7fc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L11d7fc:
	ldr	x8, [sp, #1880]
	ldr	x0, [x8, x25, lsl #3]
	bl	sub_11dc78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_113314
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #3
	b.eq	L11d860
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L11d7e4
	add	x2, sp, #1872
	add	x3, sp, #1680
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L11d7d8
L11d854:
	mov	x0, x20
	bl	imp_objc_release
	b	L11d78c
L11d860:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x26, #2813952
	ldr	x26, [x26, #768]
	str	x26, [sp, #1176]
	adrp	x8, #1323008
	ldr	d8, [x8, #1600]
	adr	x8, #2164
	nop
	str	d8, [sp, #1184]
	adrp	x9, #2813952
	add	x9, x9, #2368
	str	x8, [sp, #1192]
	str	x9, [sp, #1200]
	ldr	x8, [sp, #1056]
	str	x8, [sp, #1208]
	add	x0, sp, #1176
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3235840
	ldr	x8, [x8, #24]
	cbnz	x8, L11dadc
	adrp	x27, #3235840
	ldrb	w8, [x27, #368]
	tbnz	w8, #0, L11dadc
	adrp	x8, #3190784
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #520]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #416]  // sel currentUserModel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x1, #2973696  // str "avatarThumb"
	add	x1, x1, #1984
	mov	x0, x21
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #2969600  // str "originURLList"
	add	x1, x1, #1728
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3190784
	ldr	x0, [x8, #2592]
	adrp	x8, #3166208
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3166208
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L11d9d4
	adrp	x8, #3166208
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L11d9d8
L11d998:
	adrp	x8, #3174400
	ldr	x1, [x8, #560]  // sel traitCollection
	ldr	x0, [sp, #1056]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3174400
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w27, eq
	mov	x0, x22
	bl	imp_objc_release
	b	L11a7d0
L11d9d4:
	mov	x23, #0
L11d9d8:
	adrp	x8, #3190784
	ldr	x0, [x8, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L11dac4
	mov	w8, #1
	strb	w8, [x27, #368]
	adrp	x8, #3190784
	ldr	x0, [x8, #2800]
	adrp	x8, #3166208
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3190784
	ldr	x0, [x8, #2792]
	adrp	x8, #3166208
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x26, [sp, #1872]
	str	d8, [sp, #1880]
	adr	x8, #37148
	nop
	adrp	x9, #2813952
	add	x9, x9, #3072
	str	x8, [sp, #1888]
	str	x9, [sp, #1896]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #1904]
	adrp	x8, #3166208
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #1872
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #1904]
	bl	imp_objc_release
L11dac4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L11dadc:
	mov	x0, x20
L11dae0:
	bl	imp_objc_release
	ldr	x0, [sp, #896]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #592]
	bl	imp_objc_release
	ldr	x0, [sp, #912]
	bl	imp_objc_release
	ldr	x0, [sp, #928]
	bl	imp_objc_release
	ldr	x0, [sp, #904]
	bl	imp_objc_release
	ldr	x0, [sp, #952]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #2813952
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L11db74
	add	sp, sp, #2032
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
L11db74:
	bl	imp___stack_chk_fail
	b	L11db80
	b	L11db80
L11db80:
	mov	x19, x0
	add	x0, sp, #1328
	mov	w1, #8
	bl	imp__Block_object_dispose
L11db90:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 11e10c CLDM3TabBar -switchFrom: v24@0:8q16
CLDM3TabBar_switchFrom__11e10c:
	sub	sp, sp, #304
	stp	d9, d8, [sp, #192]
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x22, x2
	mov	x20, x0
	adrp	x8, #3190784
	ldrsw	x8, [x8, #3100]
	ldr	x23, [x0, x8]
	adrp	x25, #3190784
	adrp	x24, #3162112
	tbnz	x2, #63, L11e1a4
	ldrsw	x26, [x25, #3096]
	ldr	x0, [x20, x26]
	ldr	x1, [x24, #3520]
	bl	imp_objc_msgSend
	cmp	x0, x22
	b.le	L11e1a4
	ldr	x0, [x20, x26]
	adrp	x8, #3162112
	ldr	x19, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #1304]  // sel plus
	bl	imp_objc_msgSend
	tbz	w0, #0, L11e1b0
	mov	x19, #0
	b	L11e1cc
L11e1a4:
	mov	x19, #0
	tbz	x23, #63, L11e1d8
	b	L11e22c
L11e1b0:
	ldr	x0, [x20, x26]
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
L11e1cc:
	mov	x0, x21
	bl	imp_objc_release
	tbnz	x23, #63, L11e22c
L11e1d8:
	ldrsw	x25, [x25, #3096]
	ldr	x0, [x20, x25]
	ldr	x1, [x24, #3520]
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ge	L11e22c
	ldr	x0, [x20, x25]
	adrp	x8, #3162112
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3178496
	ldr	x1, [x8, #1304]  // sel plus
	bl	imp_objc_msgSend
	tbz	w0, #0, L11e234
	mov	x21, #0
	b	L11e250
L11e22c:
	mov	x21, #0
	b	L11e258
L11e234:
	ldr	x0, [x20, x25]
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L11e250:
	mov	x0, x24
	bl	imp_objc_release
L11e258:
	cmp	x19, x21
	b.ne	L11e26c
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, #0
L11e26c:
	adrp	x8, #3186688
	ldr	x0, [x8, #2568]
	adrp	x8, #3162112
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2904064  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x25, #1
	b.ne	L11e31c
	adrp	x8, #3178496
	ldr	x1, [x8, #1560]  // sel layoutItems
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3178496
	ldr	x1, [x8, #1568]  // sel showSelection
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3190784
	ldrsw	x8, [x8, #3172]
	ldrb	w8, [x20, x8]
	cbnz	w8, L11e2f4
	adrp	x8, #3190784
	ldrsw	x8, [x8, #3240]
	ldrb	w8, [x20, x8]
	cbz	w8, L11e598
L11e2f4:
	adrp	x8, #3178496
	add	x8, x8, #1368
L11e2fc:
	ldr	x1, [x8]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3178496
	ldr	x1, [x8, #1328]  // sel checkWorth
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L11e564
L11e31c:
	adrp	x8, #3178496
	ldr	x1, [x8, #1448]  // sel pill
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3166208
	ldr	x25, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3170304
	ldr	x1, [x8, #2312]  // sel label
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, xzr
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3190784
	ldrsw	x8, [x8, #3256]
	mov	w9, #1
	strb	w9, [x20, x8]
	adrp	x25, #3186688
	ldr	x0, [x25, #2744]
	adrp	x8, #3178496
	ldr	x1, [x8, #1576]  // sel areAnimationsEnabled
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #3186688
	ldr	x0, [x8, #2560]
	adrp	x8, #3162112
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x24, [sp, #8]
	str	x22, [sp]
	adrp	x2, #2977792  // str "m3 tabbar: switch %ld -> %ld (animations were %d)"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2744]
	adrp	x8, #3178496
	ldr	x22, [x8, #1584]  // sel setAnimationsEnabled:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x26, #3186688
	ldr	x0, [x26, #2856]
	adrp	x8, #3166208
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3166208
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2744]
	adrp	x27, #2809856
	ldr	x27, [x27, #768]
	stp	x20, x27, [sp, #136]
	adrp	x8, #1318912
	ldr	d8, [x8, #1600]
	str	d8, [sp, #152]
	adr	x8, #376
	nop
	adrp	x28, #2809856
	add	x28, x28, #2368
	stp	x8, x28, [sp, #160]
	str	x20, [sp, #176]
	str	x27, [sp, #104]
	adr	x8, #364
	nop
	adrp	x9, #2809856
	add	x9, x9, #3584
	str	d8, [sp, #112]
	stp	x8, x9, [sp, #120]
	adrp	x8, #3162112
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1318912
	ldr	d0, [x8, #3448]
	nop
	ldr	d2, [x8, #3016]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #144
	add	x4, sp, #104
	mov	w2, #6
	bl	imp_objc_msgSend
	ldr	x20, [x25, #2744]
	str	x27, [sp, #64]
	str	d8, [sp, #72]
	adr	x8, #312
	nop
	stp	x8, x28, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #96]
	adrp	x8, #3166208
	ldr	x23, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	fmov	d0, #0.25000000
	fmov	d1, xzr
	add	x3, sp, #64
	mov	x0, x20
	mov	x1, x23
	mov	w2, #4
	movk	w2, #2, lsl #16
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x20, [x25, #2744]
	str	x27, [sp, #24]
	str	d8, [sp, #32]
	adr	x8, #364
	nop
	stp	x8, x28, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	str	x21, [sp, #56]
	adrp	x8, #1318912
	ldr	d0, [x8, #1792]
	nop
	ldr	d1, [x8, #2968]
	add	x3, sp, #24
	mov	x0, x20
	mov	x1, x23
	mov	w2, #4
	movk	w2, #2, lsl #16
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3166208
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2744]
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
L11e564:
	mov	x0, x21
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
	add	sp, sp, #304
	ret
L11e598:
	adrp	x8, #3178496
	add	x8, x8, #1360
	b	L11e2fc

// @function 11e6a4 CLDM3TabBar -finishItem: v24@0:8@16
CLDM3TabBar_finishItem__11e6a4:
	sub	sp, sp, #160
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
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3170304
	ldr	x1, [x8, #1696]  // sel avatar
	bl	imp_objc_msgSend
	fmov	d9, #8.00000000
	cbz	w0, L11e7cc
	adrp	x8, #3186688
	ldr	x0, [x8, #3376]
	adrp	x8, #3162112
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x23, #3186688
	ldr	x0, [x23, #2568]
	adrp	x8, #3162112
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2904064  // str "avatar.shape"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3162112
	ldr	x22, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2904064  // str "avatar.spin"
	add	x2, x2, #2624
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L11e86c
	ldr	x0, [x23, #2568]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2904064  // str "feature.avatarShape"
	add	x2, x2, #3168
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x27, #0
	cset	w8, ne
	and	w26, w8, w0
	mov	x0, x23
	bl	imp_objc_release
	b	L11e870
L11e7cc:
	adrp	x8, #3178496
	ldr	x22, [x8, #1064]  // sel icon
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3162112
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3162112
	ldr	x28, [x8, #3120]  // sel setFrame:
	nop
	ldr	x21, [x8, #3008]
	b	L11eaec
L11e86c:
	mov	w26, #0
L11e870:
	str	x20, [sp, #8]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x22, [x8, #1064]  // sel icon
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3162112
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3162112
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x24
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3186688
	ldr	x23, [x8, #3488]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w26, L11e918
	adrp	x8, #3170304
	ldr	x1, [x8, #1768]  // sel spinPathForShape:inRect:
	mov	x0, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	w20, #0
	mov	w23, #1
	b	L11e938
L11e918:
	adrp	x8, #3170304
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
	mov	x0, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	w23, #0
	mov	w20, #1
L11e938:
	mov	x0, x27
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #3166208
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w20, L11e978
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L11e978:
	cbz	w23, L11e98c
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L11e98c:
	adrp	x8, #3186688
	ldr	x0, [x8, #2568]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2904064  // str "avatar.spinSpeed"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3186688
	ldr	x23, [x8, #3488]
	fmov	d0, #30.00000000
	fcmp	d8, d0
	fmov	d0, #1.00000000
	fccmp	d8, d0, #8, ls
	fcsel	d8, d8, d9, ge
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x20, [sp, #8]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3170304
	ldr	x1, [x8, #704]  // sel spinLayer:seconds:on:base:
	mov	x0, x23
	mov	x2, x24
	mov	v0.16b, v8.16b
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x28, [sp]
L11eaec:
	adrp	x8, #3178496
	ldr	x24, [x8, #1456]  // sel badge
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fmov	d8, #16.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	fadd	d9, d0, d9
	mov	x0, x23
	bl	imp_objc_release
	fmaxnm	d9, d9, d8
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3162112
	ldr	x26, [x8, #3600]  // sel text
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x25, #0
	fmov	d13, #9.00000000
	fcsel	d9, d13, d9, eq
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3166208
	ldr	x23, [x8, #160]  // sel frame
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d12, #0.50000000
	fmul	d1, d9, d12
	fsub	d0, d0, d1
	fmov	d1, #-2.00000000
	fadd	d10, d0, d1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fmov	d1, #-4.00000000
	fadd	d11, d0, d1
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x0, #0
	fcsel	d8, d13, d8, eq
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x28
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d8, d3, d12
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #160
	b	imp_objc_release

// @function 11ed24 CLDM3TabBar -layoutGlassItems v16@0:8
CLDM3TabBar_layoutGlassItems_11ed24:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3186688
	ldr	x8, [x8, #2744]
	adrp	x9, #2809856
	ldr	x9, [x9, #760]
	str	x9, [sp, #8]
	adrp	x9, #1318912
	ldr	d0, [x9, #1776]
	adr	x9, #60
	nop
	adrp	x10, #2883584
	add	x10, x10, #3560
	str	d0, [sp, #16]
	stp	x9, x10, [sp, #24]
	str	x0, [sp, #40]
	adrp	x9, #3174400
	ldr	x1, [x9, #336]  // sel performWithoutAnimation:
	add	x2, sp, #8
	mov	x0, x8
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 11ede8 CLDM3TabBar -layoutGlassItemsNow v16@0:8
CLDM3TabBar_layoutGlassItemsNow_11ede8:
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
	sub	sp, sp, #1056
	mov	x21, x0
	adrp	x8, #2809856
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3162112
	ldr	x1, [x8, #3008]  // sel bounds
	str	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	v9.16b, v3.16b
	fmov	d0, #0.50000000
	fmul	d8, d3, d0
	adrp	x8, #3162112
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x21
	str	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #336]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3186688
	ldr	x0, [x8, #2568]
	adrp	x8, #3162112
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2936832  // str "tabbar.plus"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #4
	csel	x28, x20, xzr, lo
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #592]
	adrp	x8, #3190784
	ldrsw	x23, [x8, #3096]
	ldr	x0, [x21, x23]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #592
	add	x3, sp, #912
	str	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11f78c
	mov	x20, x0
	str	x21, [sp, #200]
	mov	x22, #0
	ldr	x8, [sp, #608]
	ldr	x24, [x8]
L11ef24:
	mov	x25, #0
	adrp	x8, #3178496
	ldr	x21, [x8, #1304]  // sel plus
L11ef30:
	ldr	x8, [sp, #608]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L11ef48
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L11ef48:
	cmp	x28, #0
	cset	w26, eq
	ldr	x8, [sp, #600]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x21
	bl	imp_objc_msgSend
	eor	w8, w0, #0x1
	orr	w8, w26, w8
	add	x22, x22, x8
	add	x25, x25, #1
	cmp	x25, x20
	b.lo	L11ef30
	add	x2, sp, #592
	add	x3, sp, #912
	mov	x0, x19
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L11ef24
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L11f794
	movi	v0.16b, #0
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #528]
	ldr	x8, [sp, #200]
	ldr	x0, [x8, x23]
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #528
	add	x3, sp, #784
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11f6cc
	mov	x23, x0
	fmov	d0, #-8.00000000
	fadd	d0, d10, d0
	ucvtf	d1, x22
	fdiv	d10, d0, d1
	adrp	x8, #1695744
	ldr	d0, [x8, #1720]
	fadd	d0, d9, d0
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	frintm	d0, d0
	ldr	x8, [sp, #544]
	ldr	x22, [x8]
	fmul	d12, d10, d2
	fmov	d1, #24.00000000
	str	d0, [sp, #112]
	fadd	d0, d0, d1
	fmov	d1, #2.00000000
	fadd	d3, d0, d1
	fmov	d13, #-4.00000000
	fadd	d0, d10, d13
	stp	d0, d3, [sp, #80]
	fmov	d0, #-12.00000000
	fadd	d0, d10, d0
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fminnm	d3, d0, d1
	fmov	d0, #-18.00000000
	fadd	d0, d9, d0
	fmov	d1, #30.00000000
	fmin	d1, d0, d1
	stp	d1, d3, [sp, #64]
	fsub	d0, d10, d3
	fmul	d3, d0, d2
	fsub	d0, d9, d1
	fmul	d0, d0, d2
	stp	d0, d3, [sp, #48]
	fmov	d0, #-20.00000000
	fadd	d1, d10, d0
	fmul	d1, d1, d2
	fadd	d0, d9, d0
	fmul	d0, d0, d2
	stp	d0, d1, [sp, #32]
	adrp	x8, #2805760
	ldr	x8, [x8, #168]
	ldr	d1, [x8]
	ldr	d0, [x8, #8]
	stp	d0, d1, [sp, #16]
	ldr	d1, [x8, #16]
	ldr	d0, [x8, #24]
	stp	d0, d1, [sp]
	fmov	d14, #4.00000000
	adrp	x8, #2805760
	ldr	x8, [x8, #144]
	ldr	q1, [x8]
	ldr	q0, [x8, #16]
	stp	q0, q1, [sp, #288]
	ldr	q0, [x8, #32]
	str	q0, [sp, #272]
	fmov	d11, #11.00000000
	fmov	d15, #-1.00000000
	stp	x21, x28, [sp, #128]
	str	d8, [sp, #120]
	str	x22, [sp, #104]
	str	d12, [sp, #96]
L11f0dc:
	mov	x24, #0
	adrp	x8, #3174400
	ldr	x25, [x8, #1064]  // sel icon
	adrp	x8, #3158016
	ldr	x9, [x8, #3712]  // sel setTransform:
	adrp	x8, #3166208
	ldr	x8, [x8, #2312]  // sel label
	stp	x9, x8, [sp, #256]
	adrp	x8, #3174400
	ldr	x26, [x8, #1304]  // sel plus
	adrp	x8, #3158016
	ldr	x9, [x8, #3160]  // sel setHidden:
	adrp	x8, #3166208
	ldr	x8, [x8, #1168]  // sel setBounds:
	stp	x8, x9, [sp, #232]
	adrp	x8, #3162112
	ldr	x9, [x8, #200]  // sel setCenter:
	adrp	x8, #3174400
	ldr	x20, [x8, #1448]  // sel pill
	adrp	x8, #3162112
	ldr	x8, [x8, #32]  // sel setAlpha:
	stp	x8, x9, [sp, #216]
	adrp	x8, #3166208
	ldr	x9, [x8, #1696]  // sel avatar
	adrp	x8, #3158016
	ldr	x8, [x8, #3120]  // sel setFrame:
	stp	x8, x20, [sp, #352]
	adrp	x8, #3158016
	ldr	x8, [x8, #4016]  // sel setClipsToBounds:
	stp	x8, x9, [sp, #160]
	adrp	x8, #3162112
	ldr	x8, [x8, #184]  // sel sublayers
	str	x8, [sp, #152]
	adrp	x8, #3174400
	ldr	x8, [x8, #1648]  // sel finishItem:
	str	x8, [sp, #208]
	stp	x25, x23, [sp, #176]
	str	x26, [sp, #248]
L11f174:
	ldr	x8, [sp, #544]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L11f18c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L11f18c:
	cmp	x28, #0
	cset	w20, ne
	ldr	x8, [sp, #536]
	ldr	x27, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	q1, [sp, #304]
	ldr	q0, [sp, #288]
	stp	q1, q0, [sp, #480]
	ldr	q0, [sp, #272]
	str	q0, [sp, #512]
	add	x2, sp, #480
	ldr	x26, [sp, #256]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	q1, [sp, #304]
	ldr	q0, [sp, #288]
	stp	q1, q0, [sp, #432]
	ldr	q0, [sp, #272]
	str	q0, [sp, #464]
	add	x2, sp, #432
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x26, [sp, #248]
	mov	x1, x26
	bl	imp_objc_msgSend
	and	w19, w20, w0
	mov	x0, x27
	ldr	x1, [sp, #240]
	mov	x2, x19
	bl	imp_objc_msgSend
	fmov	d0, xzr
	fmov	d1, xzr
	cbz	w19, L11f27c
	fmov	d2, xzr
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #224]
	mov	v0.16b, v14.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	b	L11f6a0
L11f27c:
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	fadd	d0, d12, d14
	mov	x0, x27
	ldr	x1, [sp, #224]
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x27
	ldr	x26, [sp, #360]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	w20, L11f5a4
	str	x24, [sp, #192]
	mov	x0, x19
	ldr	x1, [sp, #352]
	ldp	d1, d0, [sp, #48]
	ldp	d3, d2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x21, [sp, #144]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #336]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #160]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	str	x27, [sp, #344]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x2, sp, #368
	add	x3, sp, #656
	mov	x0, x19
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11f4f4
	mov	x21, x0
	ldr	x8, [sp, #384]
	ldr	x24, [x8]
L11f3f4:
	mov	x27, #0
	adrp	x8, #3162112
	ldr	x28, [x8, #192]  // sel name
	adrp	x8, #3158016
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #3162112
	ldr	x20, [x8, #240]  // sel setZPosition:
L11f410:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L11f428
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L11f428:
	ldr	x8, [sp, #376]
	ldr	x22, [x8, x27, lsl #3]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	adrp	x2, #2973696  // str "cld.plusEdge"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w25, L11f4c8
	ldr	x0, [sp, #344]
	ldr	x1, [sp, #360]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	fmov	d5, xzr
	mov	v4.16b, v13.16b
	bl	imp_CGRectInset
	mov	x0, x22
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #336]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
L11f4c8:
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L11f410
	add	x2, sp, #368
	add	x3, sp, #656
	mov	x0, x19
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L11f3f4
L11f4f4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x27, [sp, #344]
	mov	x0, x27
	ldr	x1, [sp, #360]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #216]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x25, [sp, #176]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x21, [sp, #352]
	mov	x1, x21
	ldp	d1, d0, [sp, #32]
	fmov	d2, #20.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	ldp	d1, d0, [sp, #16]
	ldp	d3, d2, [sp]
	bl	imp_objc_msgSend
	ldp	x24, x26, [sp, #192]
	ldp	x21, x28, [sp, #128]
	ldr	x23, [sp, #184]
	ldr	x22, [sp, #104]
	b	L11f684
L11f5a4:
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cmp	w0, #0
	fmov	d0, #24.00000000
	fmov	d1, #26.00000000
	fcsel	d12, d1, d0, ne
	fsub	d0, d10, d12
	str	d14, [sp, #344]
	mov	v14.16b, v10.16b
	mov	v10.16b, v9.16b
	fmov	d1, #0.50000000
	fmul	d9, d0, d1
	fmov	d0, #-24.00000000
	fadd	d0, d12, d0
	fmul	d0, d0, d1
	ldr	d1, [sp, #112]
	fsub	d8, d1, d0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x20, [sp, #352]
	mov	x1, x20
	mov	v0.16b, v9.16b
	mov	v9.16b, v10.16b
	mov	v10.16b, v14.16b
	ldr	d14, [sp, #344]
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v12.16b
	ldr	d12, [sp, #96]
	ldr	d8, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	fmov	d0, #2.00000000
	ldp	d2, d1, [sp, #80]
	fmov	d3, #13.00000000
	bl	imp_objc_msgSend
	ldr	x26, [sp, #200]
L11f684:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #208]
	mov	x2, x27
	bl	imp_objc_msgSend
	fadd	d14, d10, d14
L11f6a0:
	add	x24, x24, #1
	cmp	x24, x23
	b.lo	L11f174
	add	x2, sp, #528
	add	x3, sp, #784
	mov	x0, x21
	ldr	x1, [sp, #320]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L11f0dc
L11f6cc:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3174400
	ldr	x1, [x8, #1472]  // sel styleLayout
	ldr	x23, [sp, #200]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3174400
	ldr	x1, [x8, #1656]  // sel plusItem
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x1, [x8, #1512]  // sel source
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L11f784
	adrp	x8, #3162112
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L11f784
	mov	x21, x0
	adrp	x8, #3203072
	ldr	x1, [x8, #2704]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L11f784
	adrp	x8, #3174400
	ldr	x1, [x8, #1664]  // sel plusTargetInBar
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	sub_11f7e0
L11f784:
	mov	x0, x20
	bl	imp_objc_release
L11f78c:
	mov	x0, x19
	bl	imp_objc_release
L11f794:
	ldur	x8, [x29, #-160]
	adrp	x9, #2805760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L11f7dc
	add	sp, sp, #1056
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
L11f7dc:
	bl	imp___stack_chk_fail

// @function 11f9b8 CLDM3TabBar -layoutItems v16@0:8
CLDM3TabBar_layoutItems_11f9b8:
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
	mov	x19, x0
	adrp	x8, #2805760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3182592
	ldr	x0, [x8, #2568]
	adrp	x8, #3158016
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2899968  // str "design.style"
	add	x2, x2, #1120
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L11faa0
	ldur	x8, [x29, #-160]
	adrp	x9, #2805760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1204c0
	adrp	x8, #3174400
	ldr	x1, [x8, #1672]  // sel layoutGlassItems
	mov	x0, x19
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
	b	imp_objc_msgSend
L11faa0:
	adrp	x8, #3158016
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	fmov	d0, #0.50000000
	fmul	d10, d3, d0
	adrp	x8, #3158016
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3158016
	ldr	x25, [x8, #2992]  // sel setCornerRadius:
	mov	x1, x25
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3186688
	ldrsw	x8, [x8, #3096]
	str	x8, [sp, #200]
	ldr	x0, [x19, x8]
	adrp	x8, #3158016
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	str	x0, [sp, #192]
	cbz	x0, L120478
	str	x21, [sp, #144]
	mov	x20, #0
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fcmp	d9, d0
	fmov	d0, #4.00000000
	fmov	d1, #7.00000000
	fcsel	d0, d1, d0, ge
	str	d0, [sp, #56]
	fadd	d10, d0, d0
	fsub	d0, d9, d10
	str	d0, [sp, #160]
	adrp	x8, #3158016
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	stp	xzr, x8, [sp, #176]
	adrp	x8, #3174400
	ldr	x21, [x8, #1304]  // sel plus
	adrp	x8, #3166208
	ldr	x22, [x8, #2312]  // sel label
	adrp	x8, #3158016
	ldr	x8, [x8, #3600]  // sel text
	str	x8, [sp, #168]
	adrp	x8, #3158016
	ldr	x9, [x8, #2944]  // sel length
	adrp	x8, #3162112
	ldr	x8, [x8, #1824]  // sel sizeThatFits:
	stp	x8, x9, [sp, #128]
	fmov	d0, xzr
	str	d0, [sp, #80]
	adrp	x24, #3186688
	mov	x26, #4631389266797133824
	fmov	d9, #22.00000000
	adrp	x8, #1318912
	ldr	d11, [x8, #296]
L11fbac:
	ldr	x8, [sp, #200]
	ldr	x0, [x19, x8]
	ldr	x1, [sp, #184]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L11fca4
	ldrsw	x8, [x24, #3100]
	ldr	x8, [x19, x8]
	cmp	x20, x8
	b.ne	L11fc60
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	x0, L11fc70
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x8, #4641240890982006784
	fmov	d0, x8
	ldr	x1, [sp, #128]
	fmov	d1, #30.00000000
	bl	imp_objc_msgSend
	frintp	d12, d0
	mov	x0, x24
	adrp	x24, #3186688
	bl	imp_objc_release
	b	L11fc74
L11fc60:
	ldr	x8, [sp, #176]
	add	x8, x8, #1
	str	x8, [sp, #176]
	b	L11fca4
L11fc70:
	fmov	d12, xzr
L11fc74:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	fmov	d0, #10.00000000
	fadd	d0, d12, d0
	fmov	d1, x26
	fadd	d0, d0, d1
	fadd	d0, d0, d9
	fcmp	d12, #0.0
	fcsel	d0, d0, d11, ne
	str	d0, [sp, #80]
L11fca4:
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x8, [sp, #192]
	cmp	x8, x20
	b.ne	L11fbac
	adrp	x8, #3182592
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2932736  // str "tabbar.plus"
	add	x2, x2, #1984
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #4
	csel	x8, x21, xzr, lo
	str	x8, [sp, #168]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x8, [sp, #200]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3158016
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #272
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L11fdb8
	mov	x22, x0
	mov	w24, #0
	ldr	x8, [sp, #224]
	ldr	x26, [x8]
	ldr	d11, [sp, #56]
	adrp	x28, #3174400
L11fd54:
	mov	x27, #0
	ldr	x23, [x28, #1304]
L11fd5c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L11fd74
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L11fd74:
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	orr	w24, w24, w0
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L11fd5c
	add	x2, sp, #208
	add	x3, sp, #272
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L11fd54
	b	L11fdc4
L11fdb8:
	mov	w24, #0
	ldr	d11, [sp, #56]
	adrp	x28, #3174400
L11fdc4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #168]
	cmp	x8, #0
	cset	w8, eq
	fsub	d0, d8, d10
	tst	w24, w8
	mov	x8, #4632796641680687104
	fmov	d1, x8
	fmov	d2, xzr
	fcsel	d1, d1, d2, ne
	fsub	d0, d0, d1
	ldr	x8, [sp, #176]
	cbz	x8, L11fe2c
	ldr	d1, [sp, #80]
	fsub	d2, d0, d1
	ucvtf	d1, x8
	fdiv	d12, d2, d1
	mov	x8, #4630826316843712512
	fmov	d2, x8
	fcmp	d12, d2
	adrp	x9, #3186688
	adrp	x10, #3166208
	adrp	x11, #3162112
	b.mi	L11fe3c
	b	L11fe5c
L11fe2c:
	ucvtf	d1, x8
	adrp	x9, #3186688
	adrp	x10, #3166208
	adrp	x11, #3162112
L11fe3c:
	mov	x8, #4630826316843712512
	fmov	d12, x8
	fmul	d1, d1, d12
	fsub	d0, d0, d1
	mov	x8, #4633078116657397760
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	str	d0, [sp, #80]
L11fe5c:
	mov	x27, #0
	ldr	x28, [x28, #1304]
	ldr	x8, [sp, #168]
	cmp	x8, #0
	mov	x8, #4632796641680687104
	fmov	d0, x8
	fmov	d1, xzr
	fcsel	d0, d0, d1, eq
	str	d0, [sp, #128]
	adrp	x8, #3158016
	ldr	x12, [x8, #3160]  // sel setHidden:
	nop
	ldr	x21, [x8, #3120]
	adrp	x8, #3174400
	ldr	x22, [x8, #1448]  // sel pill
	adrp	x8, #3162112
	ldr	x13, [x8, #152]  // sel viewWithTag:
	adrp	x8, #3166208
	ldr	x8, [x8, #1696]  // sel avatar
	stp	x8, x13, [sp, #32]
	adrp	x8, #3174400
	ldr	x8, [x8, #1064]  // sel icon
	stp	x8, x12, [sp, #112]
	ldr	x12, [x10, #2312]
	ldr	x8, [x11, #1824]
	str	x8, [sp, #24]
	fmov	d0, #-2.00000000
	ldr	d1, [sp, #160]
	fadd	d0, d1, d0
	mov	x8, #4631670741773844480
	fmov	d1, x8
	fminnm	d0, d0, d1
	str	d0, [sp, #16]
	adrp	x8, #3162112
	ldr	x8, [x8, #32]  // sel setAlpha:
	str	x8, [sp, #8]
	adrp	x8, #3174400
	ldr	x8, [x8, #1648]  // sel finishItem:
	stp	x8, x12, [sp, #96]
	ldrsw	x8, [x9, #3100]
	str	x8, [sp, #88]
	mov	v8.16b, v11.16b
	str	x19, [sp, #48]
	str	d12, [sp, #136]
L11ff0c:
	ldr	x8, [sp, #200]
	ldr	x0, [x19, x8]
	ldr	x1, [sp, #184]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [sp, #88]
	ldr	x20, [x19, x8]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x24, x0
	cmp	x27, x20
	b.ne	L11ff6c
	eor	w26, w24, #0x1
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	w24, #0
	ldr	d0, [sp, #80]
	fcsel	d0, d12, d0, ne
	mov	x24, x0
	b	L11ff74
L11ff6c:
	mov	w26, #0
	mov	v0.16b, v12.16b
L11ff74:
	ldr	x8, [sp, #168]
	cmp	x8, #0
	cset	w20, ne
	cmp	w24, #0
	ldr	d1, [sp, #128]
	fcsel	d9, d1, d0, ne
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	and	w2, w20, w0
	mov	x0, x23
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	v15.16b, v11.16b
	mov	v1.16b, v11.16b
	str	d9, [sp, #176]
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #160]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v3.16b
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L120110
	ldr	d11, [sp, #16]
	fsub	d0, d10, d11
	fmov	d12, #0.50000000
	fmul	d13, d0, d12
	fmov	d0, #-4.00000000
	fadd	d14, d9, d0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	fmov	d0, #2.00000000
	mov	v1.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #8]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fmov	d1, #-26.00000000
	fadd	d0, d9, d1
	fmul	d9, d0, d12
	fadd	d0, d10, d1
	fmul	d10, d0, d12
	ldr	d12, [sp, #136]
	mov	x0, x23
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	fmov	d2, #26.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	ldr	d9, [sp, #176]
	mov	v11.16b, v15.16b
	b	L120388
L120110:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	v0.16b, v14.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #64]
	adrp	x2, #2895872  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x24, #2
	fmov	d11, #0.50000000
	fmul	d0, d10, d11
	fmov	d1, #14.00000000
	fccmp	d0, d1, #4, eq
	fcsel	d13, d1, d0, gt
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x19, [sp, #144]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x25
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	mov	w2, #4242
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x24, L12026c
	fmov	d0, #-12.00000000
	fadd	d0, d9, d0
	mov	x0, x24
	mov	x1, x21
	fmov	d1, #6.00000000
	fmov	d2, #5.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	fmov	d0, #2.50000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L12026c:
	mov	x0, x23
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cmp	w0, #0
	fmov	d12, #30.00000000
	fmov	d0, #26.00000000
	fcsel	d13, d12, d0, ne
	fsub	d0, d9, d13
	fmul	d0, d0, d11
	cmp	w26, #0
	fmov	d2, #18.00000000
	fcsel	d15, d2, d0, ne
	fsub	d0, d10, d13
	fmul	d14, d0, d11
	mov	x0, x23
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x8, #4641240890982006784
	fmov	d0, x8
	ldr	x1, [sp, #24]
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	frintp	d14, d0
	mov	x0, x20
	bl	imp_objc_release
	fadd	d0, d13, d15
	fmov	d1, #10.00000000
	fadd	d13, d0, d1
	cbz	w26, L120340
	fsub	d0, d9, d13
	fmov	d1, #-18.00000000
	fadd	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fcmp	d14, d0
	fcsel	d14, d14, d0, mi
L120340:
	ldr	x19, [sp, #48]
	ldr	d9, [sp, #176]
	mov	x0, x23
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d1, xzr
	mov	x1, x21
	mov	v0.16b, v13.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	d11, [sp, #56]
	ldr	d12, [sp, #136]
L120388:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
	fadd	d8, d8, d9
	mov	x0, x23
	bl	imp_objc_release
	add	x27, x27, #1
	ldr	x8, [sp, #192]
	cmp	x27, x8
	b.lo	L11ff0c
	adrp	x8, #3170304
	ldr	x1, [x8, #1472]  // sel styleLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3170304
	ldr	x1, [x8, #1656]  // sel plusItem
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3170304
	ldr	x1, [x8, #1512]  // sel source
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L120468
	adrp	x8, #3158016
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L120468
	mov	x22, x0
	adrp	x8, #3198976
	ldr	x1, [x8, #2704]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L120468
	adrp	x8, #3170304
	ldr	x1, [x8, #1664]  // sel plusTargetInBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	sub_11f7e0
L120468:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L120478:
	ldur	x8, [x29, #-160]
	adrp	x9, #2801664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1204c0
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
L1204c0:
	bl	imp___stack_chk_fail

// @function 1204c4 CLDM3TabBar -plusTargetInBar {CGRect={CGPoint=dd}{CGSize=dd}}16@0:8
CLDM3TabBar_plusTargetInBar_1204c4:
	sub	sp, sp, #160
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
	mov	x22, x0
	adrp	x8, #3170304
	ldr	x1, [x8, #1656]  // sel plusItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3178496
	ldr	x0, [x8, #2568]
	adrp	x8, #3153920
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2928640  // str "tabbar.plus"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x23, #4
	csel	x28, x23, xzr, lo
	adrp	x26, #2801664
	ldr	x26, [x26, #168]
	adrp	x27, #3223552
	add	x27, x27, #32
	ldp	q0, q1, [x26]
	stp	q0, q1, [x27]
	cbz	x19, L1206ac
	cbz	x20, L1206ac
	cbz	x28, L120738
	adrp	x8, #3182592
	ldrsw	x21, [x8, #3100]
	ldr	x24, [x22, x21]
	tbnz	x24, #63, L1206ec
	adrp	x8, #3182592
	ldrsw	x23, [x8, #3096]
	ldr	x0, [x22, x23]
	adrp	x8, #3153920
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.ge	L1206ec
	ldr	x0, [x22, x23]
	ldr	x2, [x22, x21]
	adrp	x8, #3153920
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1206f0
	adrp	x8, #3162112
	ldr	x1, [x8, #2312]  // sel label
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_113314
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cmp	x28, #1
	b.eq	L1206f0
	cbnz	x23, L1206f0
	adrp	x8, #3158016
	ldr	x23, [x8, #1280]  // sel window
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L1206f0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	bl	imp_objc_msgSend
	mov	x8, #4632515166703976448
	fmov	d1, x8
	fadd	d8, d0, d1
	cmp	x28, #2
	str	x23, [sp, #8]
	b.ne	L1207ec
	fmov	d0, #14.00000000
	b	L120810
L1206ac:
	adrp	x8, #3170304
	ldr	x1, [x8, #1680]  // sel topPlus
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldp	d8, d9, [x26]
	ldp	d10, d11, [x26, #16]
	b	L1207a0
L1206ec:
	mov	x21, #0
L1206f0:
	adrp	x8, #3170304
	ldr	x1, [x8, #1680]  // sel topPlus
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldp	d8, d9, [x26]
	ldp	d10, d11, [x26, #16]
L12072c:
	mov	x0, x21
	bl	imp_objc_release
	b	L1207a0
L120738:
	adrp	x8, #3170304
	ldr	x1, [x8, #1680]  // sel topPlus
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3158016
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3158016
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
L1207a0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #160
	ret
L1207ec:
	adrp	x8, #3153920
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x23
	bl	imp_objc_msgSend
	fmov	d0, #-14.00000000
	fadd	d0, d2, d0
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d0, d0, d1
L120810:
	adrp	x8, #3162112
	ldr	x1, [x8, #2008]  // sel convertRect:fromView:
	mov	x8, #4630826316843712512
	fmov	d2, x8
	mov	x0, x20
	mov	v1.16b, v8.16b
	mov	v3.16b, v2.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	str	d0, [x27]
	str	d1, [x27, #8]
	str	d2, [x27, #16]
	str	d3, [x27, #24]
	adrp	x8, #3170304
	ldr	x24, [x8, #1680]  // sel topPlus
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	adrp	x26, #3153920
	adrp	x28, #3153920
	adrp	x27, #3153920
	cbnz	x25, L120acc
	adrp	x8, #3178496
	ldr	x0, [x8, #3056]
	adrp	x8, #3153920
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3153920
	ldr	x26, [x8, #2984]  // sel layer
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d12, #20.00000000
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x27, x0
	adrp	x0, #2969600  // str "plus"
	add	x0, x0, #2912
	mov	v0.16b, v12.16b
	mov	w1, #7
	bl	sub_11df94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	str	x0, [sp]
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3153920
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x23
	mov	w2, #7
	bl	imp_objc_msgSend
	adrp	x8, #3153920
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #3178496
	ldr	x0, [x8, #2696]
	adrp	x8, #3153920
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	adrp	x27, #3153920
	bl	imp_objc_release
	mov	x0, x28
	adrp	x28, #3153920
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1310720
	ldr	s0, [x8, #2416]
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #6.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	adrp	x26, #3153920
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #2.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3170304
	ldr	x1, [x8, #1688]  // sel setTopPlus:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L120acc:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cmp	x23, x20
	b.eq	L120b18
	ldr	x1, [x28, #3032]
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
L120b18:
	adrp	x8, #3153920
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3153920
	ldr	x24, [x8, #3120]  // sel setFrame:
	mov	x0, x22
	mov	x1, x24
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #1310720
	ldr	d0, [x8, #1880]
	mov	v1.16b, v0.16b
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1310720
	ldr	d0, [x8, #1792]
	nop
	ldr	d1, [x8, #1656]
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	ldr	x1, [x27, #3136]
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x1, [x26, #2984]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3158016
	ldr	x1, [x8, #152]  // sel viewWithTag:
	mov	x0, x22
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1310720
	ldr	d0, [x8, #2968]
	nop
	ldr	d1, [x8, #1864]
	bl	sub_11db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	fmov	d0, #9.00000000
	fmov	d2, #22.00000000
	mov	x0, x23
	mov	x1, x24
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L12072c

// @function 120c84 CLDM3TabBar -layoutSubviews v16@0:8
CLDM3TabBar_layoutSubviews_120c84:
	sub	sp, sp, #128
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #3182592
	ldr	x8, [x8, #1472]
	stp	x0, x8, [sp]
	adrp	x8, #3158016
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3182592
	ldrsw	x21, [x8, #3112]
	ldr	x0, [x19, x21]
	adrp	x8, #3158016
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3153920
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L120d48
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	adrp	x8, #3153920
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
L120d48:
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3256]
	ldrb	w8, [x19, x8]
	cbnz	w8, L120ee8
	adrp	x8, #3170304
	ldr	x1, [x8, #1560]  // sel layoutItems
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3272]
	add	x23, x19, x8
	ldp	d4, d5, [x23]
	ldp	d6, d7, [x23, #16]
	bl	imp_CGRectEqualToRect
	adrp	x8, #3153920
	ldr	x20, [x8, #2984]  // sel layer
	adrp	x24, #3182592
	tbz	w0, #0, L120dfc
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3162112
	ldr	x21, [x8, #1080]  // sel cornerRadius
	mov	x1, x21
	bl	imp_objc_msgSend
	ldrsw	x8, [x24, #3276]
	ldr	d1, [x19, x8]
	fabd	d12, d0, d1
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1310720
	ldr	d0, [x8, #1856]
	fcmp	d12, d0
	b.gt	L120e04
	b	L120ee8
L120dfc:
	adrp	x8, #3162112
	ldr	x21, [x8, #1080]  // sel cornerRadius
L120e04:
	stp	d8, d9, [x23]
	stp	d10, d11, [x23, #16]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	ldrsw	x8, [x24, #3276]
	str	d0, [x19, x8]
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x23, [x8, #3200]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	adrp	x8, #3162112
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x0, x23
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #1104]  // sel setShadowPath:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L120ee8:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	add	sp, sp, #128
	ret

// @function 120f0c CLDM3TabBar -tabBar @16@0:8
CLDM3TabBar_tabBar_120f0c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3280]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 120f2c CLDM3TabBar -setTabBar: v24@0:8@16
CLDM3TabBar_setTabBar__120f2c:
	mov	x1, x2
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3280]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 120f64 CLDM3TabBar -.cxx_destruct v16@0:8
CLDM3TabBar__cxx_destruct_120f64:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3284]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3280]
	add	x0, x19, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3192]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3188]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3184]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3112]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3164]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3182592
	ldrsw	x8, [x8, #3264]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3268]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3168]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3120]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3200]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3196]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3228]
	add	x0, x19, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3116]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3144]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3136]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3140]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3128]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3124]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3132]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3178496
	ldrsw	x8, [x8, #3096]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
