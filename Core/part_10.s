// @function 100024   
sub_100024:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3350528
	ldr	x8, [x8, #3664]
	blr	x8
	mov	x19, x0
	adrp	x0, #3350528
	add	x0, x0, #3616
	mov	x1, x19
	bl	imp_objc_storeWeak
	adrp	x8, #3350528
	strb	wzr, [x8, #3624]
	nop
	ldr	x0, [x8, #3632]
	adrp	x8, #3289088
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 10007c   
sub_10007c:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x19, x0
	adrp	x8, #3350528
	ldr	x8, [x8, #3672]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L100450
	adrp	x27, #3330048
	ldr	x1, [x27, #2624]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x21, L100458
	adrp	x8, #3313664
	ldr	x0, [x8, #56]
	adrp	x8, #3289088
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3309568
	ldr	x0, [x8, #2840]
	adrp	x8, #3289088
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #12.00000000
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x24, #3309568
	ldr	x0, [x24, #2664]
	adrp	x8, #3289088
	ldr	x23, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3100672  // str "translate"
	add	x2, x2, #256
	mov	x1, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L100190
	mov	x0, x22
	bl	imp_objc_retain
	b	L1001b0
L100190:
	ldr	x0, [x24, #2664]
	adrp	x2, #3100672  // str "character.bubble"
	add	x2, x2, #288
	mov	x1, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1001b0:
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3297280
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x23, [x8, #1688]  // sel setImage:forState:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	mov	w3, #4
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x1, [x8, #1040]  // sel setAdjustsImageWhenHighlighted:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3284992
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2932736
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x0, #3100672  // str "\u041f\u0435\u0440\u0435\u0432\u0435\u0441\u0442\u0438 \u0432\u0441\u0435 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438"
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3350528
	ldrb	w2, [x8, #3624]
	adrp	x8, #3301376
	ldr	x1, [x8, #864]  // sel setSelected:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x1, [x8, #872]  // sel cldRestyle
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x3, [x8, #1048]  // sel cldTap
	adrp	x8, #3289088
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x2, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #3284992
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3284992
	ldr	x1, [x8, #3400]  // sel widthAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3284992
	ldr	x24, [x8, #3376]  // sel constraintEqualToConstant:
	fmov	d8, #28.00000000
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3289088
	ldr	x26, [x8, #1184]  // sel setActive:
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3284992
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3297280
	ldr	x1, [x8, #1320]  // sel insertArrangedSubview:atIndex:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	fmov	d0, #7.00000000
	add	x8, sp, #48
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3284992
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x27, #2624]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L100450:
	mov	x0, x20
	bl	imp_objc_release
L100458:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	ret

// @function 100484   
sub_100484:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3350528
	ldr	x8, [x8, #3680]
	blr	x8
	adrp	x8, #3350528
	ldrb	w8, [x8, #3624]
	cbz	w8, L1004d4
	adrp	x1, #3096576  // str "commentModel"
	add	x1, x1, #3776
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1017b8
	mov	x0, x20
	bl	imp_objc_release
L1004d4:
	adrp	x8, #3284992
	ldr	x1, [x8, #2968]  // sel contentView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_101b3c
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1004d4
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 100520   
sub_100520:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	v8.16b, v0.16b
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3309568
	ldr	x0, [x8, #2568]
	adrp	x8, #3284992
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3026944  // str "comments.expandAll"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbz	w24, #0, L1005ac
	mov	w21, #0
	b	L1005d0
L1005ac:
	adrp	x8, #3350528
	ldr	x8, [x8, #3688]
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v8.16b
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x21, x0
L1005d0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret

// @function 1005fc   
sub_1005fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3309568
	ldr	x0, [x8, #2568]
	adrp	x8, #3284992
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3026944  // str "comments.expandAll"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L10066c
	mov	w0, #1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L10066c:
	adrp	x8, #3350528
	ldr	x2, [x8, #3696]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 10068c   
sub_10068c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #464
	mov	x19, x0
	adrp	x8, #2932736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3350528
	ldr	x8, [x8, #3704]
	blr	x8
	adrp	x1, #3096576  // str "comment"
	add	x1, x1, #3744
	str	x19, [sp, #8]
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x1, #3096576  // str "author"
	add	x1, x1, #448
	str	x0, [sp, #16]
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #3309568
	ldr	x0, [x8, #2784]
	adrp	x8, #3284992
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3059712  // str "nickname"
	add	x8, x8, #3136
	adrp	x9, #3100672  // str "customID"
	add	x9, x9, #416
	stp	x8, x9, [x29, #-240]
	adrp	x8, #3309568
	ldr	x0, [x8, #2592]
	adrp	x8, #3284992
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10086c
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
	adrp	x23, #3309568
L10079c:
	mov	x22, #0
	adrp	x8, #3284992
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	nop
	ldr	x28, [x8, #2944]
	nop
	ldr	x19, [x8, #3936]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L1007c8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1007e0
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1007e0:
	ldr	x8, [sp, #120]
	ldr	x1, [x8, x22, lsl #3]
	ldr	x0, [sp, #40]
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L10083c
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L10083c
	ldr	x0, [sp, #32]
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L10083c:
	mov	x0, x20
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	L1007c8
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L10079c
L10086c:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3284992
	ldr	x25, [x8, #3520]  // sel count
	ldr	x0, [sp, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L1009c4
	adrp	x27, #3350528
	ldr	x8, [x27, #3760]
	cbnz	x8, L1008c0
	adrp	x8, #3309568
	ldr	x0, [x8, #2784]
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x27, #3760]
	str	x0, [x27, #3760]
	mov	x0, x8
	bl	imp_objc_release
L1008c0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x0, [sp, #32]
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10097c
	ldr	x8, [sp, #64]
	ldr	x21, [x8]
	adrp	x22, #3289088
L1008fc:
	mov	x23, #0
	ldr	x19, [x22, #3776]
	adrp	x8, #3284992
	ldr	x20, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L100914:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L10092c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L10092c:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x23, lsl #3]
	ldr	x0, [x27, #3760]
	mov	x1, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x0, [x27, #3760]
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	add	x23, x23, #1
	cmp	x28, x23
	b.ne	L100914
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x24
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1008fc
L10097c:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #3760]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #201
	b.lo	L1009c4
	adrp	x8, #3289088
	ldr	x19, [x8, #1032]  // sel removeObjectAtIndex:
L1009a0:
	ldr	x0, [x27, #3760]
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x27, #3760]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.hi	L1009a0
L1009c4:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	sub_1017b8
	ldr	x0, [sp, #8]
	bl	sub_101b3c
	ldr	x0, [sp, #16]
	bl	imp_objc_release
L1009ec:
	ldur	x8, [x29, #-96]
	adrp	x9, #2932736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L100a24
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L100a24:
	bl	imp___stack_chk_fail
	b	L100a3c
	b	L100a3c
	b	L100a3c
	b	L100a3c
	b	L100a3c
L100a3c:
	cmp	w1, #1
	b.ne	L100a50
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1009ec
L100a50:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 100a58   
sub_100a58:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x25, #3350528
	ldrb	w8, [x25, #3785]
	cbz	w8, L100ae0
L100a94:
	mov	x22, x21
	mov	x0, x21
	bl	sub_101fec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldrb	w8, [x25, #3785]
	adrp	x9, #3100672  // str "pasteboard (op)"
	add	x9, x9, #448
	adrp	x10, #3100672  // str "pasteboard"
	add	x10, x10, #480
	cmp	w8, #0
	csel	x0, x10, x9, eq
	mov	x1, x21
	mov	x2, x22
	bl	sub_10274c
	b	L100b98
L100ae0:
	adrp	x8, #3309568
	ldr	x0, [x8, #2968]
	adrp	x8, #3289088
	ldr	x1, [x8, #824]  // sel isMainThread
	mov	x22, x21
	bl	imp_objc_msgSend
	mov	x22, x21
	cbz	w0, L100b98
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3309568
	ldr	x0, [x8, #2632]
	adrp	x8, #3284992
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L100b90
	adrp	x8, #3284992
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.lo	L100b90
	adrp	x8, #3293184
	ldr	x1, [x8, #600]  // sel characterAtIndex:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	cmp	w0, #64
	b.ne	L100b90
	adrp	x8, #3289088
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #3100672  // str ": "
	add	x2, x2, #512
	mov	x0, x22
	bl	imp_objc_msgSend
	sub	x8, x0, #2
	cmp	x8, #62
	b.ls	L100bd4
L100b90:
	mov	x0, x22
	bl	imp_objc_release
L100b98:
	adrp	x8, #3350528
	ldr	x8, [x8, #3712]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L100bd4:
	adrp	x8, #3350528
	ldr	x23, [x8, #3760]
	sub	x3, x0, #1
	adrp	x8, #3297280
	ldr	x1, [x8, #3120]  // sel substringWithRange:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbnz	w23, L100a94
	b	L100b98
	cmp	w1, #1
	b.ne	L100c44
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L100b98
L100c44:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 100c4c   
sub_100c4c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #512
	stp	x0, x1, [sp, #8]
	adrp	x8, #2932736
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3350528
	ldrb	w8, [x8, #3785]
	cbz	w8, L100f50
	adrp	x8, #3309568
	ldr	x0, [x8, #2592]
	adrp	x8, #3284992
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3284992
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x19
	cbz	w0, L100f54
	adrp	x8, #3309568
	ldr	x0, [x8, #2784]
	adrp	x8, #3284992
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	str	x19, [sp]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3284992
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #224
	str	x0, [sp, #88]
	str	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L100f34
	mov	x23, x0
	ldr	x8, [sp, #192]
	ldr	x24, [x8]
	adrp	x25, #3309568
	stp	x22, x20, [sp, #40]
	stp	x24, x21, [sp, #24]
L100d48:
	mov	x26, #0
	adrp	x8, #3284992
	ldr	x27, [x8, #3936]  // sel addObject:
	adrp	x8, #3289088
	ldr	x9, [x8, #680]  // sel mutableCopy
	nop
	ldr	x8, [x8, #3728]
	stp	x8, x9, [sp, #56]
	stp	x27, x23, [sp, #72]
L100d6c:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L100d84
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L100d84:
	ldr	x8, [sp, #184]
	ldr	x19, [x8, x26, lsl #3]
	ldr	x0, [x25, #2584]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L100ef8
	str	x26, [sp, #96]
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #112
	add	x3, sp, #240
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L100eb8
	mov	x19, x0
	ldr	x8, [sp, #128]
	ldr	x28, [x8]
L100e08:
	mov	x26, #0
	adrp	x8, #3289088
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x22, [x8, #656]
L100e1c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L100e34
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L100e34:
	ldr	x8, [sp, #120]
	ldr	x24, [x8, x26, lsl #3]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1028a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x27
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, x19
	b.lo	L100e1c
	add	x2, sp, #112
	add	x3, sp, #240
	mov	x0, x25
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L100e08
L100eb8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x22, [sp, #40]
	mov	x0, x22
	ldr	x27, [sp, #72]
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [sp, #48]
	ldp	x24, x21, [sp, #24]
	ldr	x23, [sp, #80]
	adrp	x25, #3309568
	ldr	x26, [sp, #96]
	b	L100f08
L100ef8:
	mov	x0, x22
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
L100f08:
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L100d6c
	add	x2, sp, #176
	sub	x3, x29, #224
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L100d48
L100f34:
	ldr	x19, [sp, #88]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp]
	b	L100f54
L100f50:
	mov	x22, x19
L100f54:
	adrp	x8, #3350528
	ldr	x8, [x8, #3720]
	ldp	x0, x1, [sp, #8]
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2932736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L100fb0
	add	sp, sp, #512
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L100fb0:
	bl	imp___stack_chk_fail

// @function 100fb4   
sub_100fb4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3350528
	ldr	x8, [x8, #3728]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L101020
	mov	x0, x19
	bl	sub_102d98
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L101028
	mov	x0, x19
	bl	sub_102ed0
	b	L101028
L101020:
	mov	x0, x20
	bl	imp_objc_release
L101028:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L101050
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L101028
L101050:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 101058   
sub_101058:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3346432
	ldr	x8, [x8, #3736]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1010c4
	mov	x0, x19
	bl	sub_102d98
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L1010cc
	mov	x0, x19
	bl	sub_102ed0
	b	L1010cc
L1010c4:
	mov	x0, x20
	bl	imp_objc_release
L1010cc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1010f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1010cc
L1010f4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1010fc   
sub_1010fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3346432
	ldr	x8, [x8, #3744]
	blr	x8
	mov	x0, x19
	mov	w1, #6
	bl	sub_1030d4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 101140   
sub_101140:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #3346432
	ldr	x2, [x21, #3768]
	cbnz	x2, L101178
	adrp	x0, #3092480  // str "_TtC17TikTokCommentImpl18TTKCommentItemView"
	add	x0, x0, #3680
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x21, #3768]
L101178:
	adrp	x20, #3346432
	ldr	x8, [x20, #3776]
	cbnz	x8, L10119c
	adrp	x0, #3092480  // str "AWECommentPanelBaseCell"
	add	x0, x0, #3712
	bl	imp_NSClassFromString
	mov	x8, x0
	str	x0, [x20, #3776]
	ldr	x2, [x21, #3768]
L10119c:
	adrp	x21, #3280896
	cbz	x2, L1011f4
	ldr	x1, [x21, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L1011f0
	adrp	x1, #3092480  // str "comment"
	add	x1, x1, #3744
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L10122c
	adrp	x8, #3305472
	ldr	x0, [x8, #3320]
	adrp	x8, #3284992
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L101258
L1011f0:
	ldr	x8, [x20, #3776]
L1011f4:
	cbz	x8, L101238
	ldr	x1, [x21, #2936]
	mov	x0, x19
	mov	x2, x8
	bl	imp_objc_msgSend
	cbz	w0, L101238
	adrp	x1, #3092480  // str "commentModel"
	add	x1, x1, #3776
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L101240
L10122c:
	mov	x0, x21
	bl	imp_objc_retain
	b	L10125c
L101238:
	mov	x20, #0
	b	L101268
L101240:
	adrp	x8, #3305472
	ldr	x0, [x8, #3320]
	adrp	x8, #3284992
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
L101258:
	bl	imp_objc_retainAutoreleasedReturnValue
L10125c:
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
L101268:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 101284   
sub_101284:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #2928640
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L101340
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3280896
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L10150c
	adrp	x8, #3305472
	ldr	x0, [x8, #2584]
	adrp	x8, #3280896
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3280896
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L101348
	adrp	x8, #3280896
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1015a8
L101340:
	mov	x23, #0
	b	L1015c0
L101348:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L101378
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L101384
L101378:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L101384:
	mov	x25, x0
	cbz	x0, L1013ec
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L10150c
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
L1013c8:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L101518
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L101514
	add	x8, x8, #1
	b	L1013c8
L1013ec:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L10150c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3280896
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3026944  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #3305472
	ldr	x0, [x8, #2592]
	adrp	x8, #3280896
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3280896
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L101504
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #3284992
L10148c:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L10149c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1014b4
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L1014b4:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L101530
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L10149c
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3284992
	cbnz	x0, L10148c
L101504:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L10150c:
	mov	x23, #0
	b	L1015b0
L101514:
	cbz	x12, L101520
L101518:
	cmp	w11, #35
	b.ne	L101564
L101520:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L1015a4
L101530:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L10160c
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L10160c
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L101610
L101564:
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
	b.eq	L10150c
	adrp	x8, #3284992
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L1015a4:
	mov	x29, x29
L1015a8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L1015b0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1015c0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2928640
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10161c
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L10160c:
	mov	x23, #0
L101610:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L1015b0
L10161c:
	bl	imp___stack_chk_fail
	b	L101648
	b	L101648
	b	L101648
	b	L101648
	b	L101648
	b	L101648
	b	L101648
	b	L101648
	b	L101648
	b	L101648
L101648:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L101664
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10150c
L101664:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10166c   
sub_10166c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3284992
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2928640
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3280896
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1016d0   
sub_1016d0:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #3305472
	adrp	x20, #2928640
	ldr	x20, [x20, #768]
	ldr	x19, [x8, #2744]
	str	x20, [sp, #40]
	adrp	x8, #1437696
	ldr	d8, [x8, #1600]
	adr	x8, #148
	nop
	str	d8, [sp, #48]
	adrp	x9, #2928640
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x20, [sp]
	str	d8, [sp, #8]
	adr	x8, #124
	nop
	adrp	x9, #2928640
	add	x9, x9, #3584
	stp	x8, x9, [sp, #16]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #3284992
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #1437696
	ldr	d1, [x8, #4080]
	fmov	d0, #0.25000000
	add	x3, sp, #40
	mov	x4, sp
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #128
	ret

// @function 101794   
sub_101794:
	ldr	x0, [x0, #32]
	adrp	x8, #3284992
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 1017a8   
sub_1017a8:
	ldr	x0, [x0, #32]
	adrp	x8, #3284992
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 1017b8   
sub_1017b8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L10197c
	adrp	x8, #3346432
	ldrb	w8, [x8, #3624]
	cbz	w8, L10197c
	adrp	x1, #3092480  // str "commentID"
	add	x1, x1, #3808
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3284992
	ldr	x20, [x8, #1904]  // sel description
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L101830
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	b	L101868
L101830:
	adrp	x1, #3092480  // str "cid"
	add	x1, x1, #3840
	mov	x0, x19
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
L101868:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3280896
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L101974
	adrp	x21, #3346432
	ldr	x0, [x21, #3632]
	adrp	x8, #3280896
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L101974
	ldr	x8, [x21, #3632]
	cbnz	x8, L1018dc
	adrp	x8, #3305472
	ldr	x0, [x8, #3096]
	adrp	x8, #3284992
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #3632]
	str	x0, [x21, #3632]
	mov	x0, x8
	bl	imp_objc_release
L1018dc:
	adrp	x22, #3346432
	ldr	x8, [x22, #3752]
	cbnz	x8, L101914
	adrp	x8, #3305472
	ldr	x0, [x8, #2784]
	adrp	x8, #3280896
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #3752]
	str	x0, [x22, #3752]
	mov	x0, x8
	bl	imp_objc_release
L101914:
	ldr	x0, [x21, #3632]
	adrp	x8, #3280896
	ldr	x21, [x8, #3936]  // sel addObject:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x22, #3752]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3346432
	ldrb	w9, [x8, #3784]
	tbnz	w9, #0, L101974
	mov	w9, #1
	strb	w9, [x8, #3784]
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2928640
	ldr	x1, [x1, #808]
	adrp	x2, #3002368
	add	x2, x2, #2856
	bl	imp_dispatch_after
L101974:
	mov	x0, x20
	bl	imp_objc_release
L10197c:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 101994   
sub_101994:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3346432
	strb	wzr, [x8, #3784]
	adrp	x0, #3346432
	add	x0, x0, #3616
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3092480  // str "_translateComments:skipRefresh:forceTranslate:extraParams:"
	add	x0, x0, #3040
	bl	imp_NSSelectorFromString
	adrp	x8, #3346432
	ldrb	w8, [x8, #3624]
	adrp	x23, #3346432
	cbz	w8, L101a88
	mov	x22, x0
	ldr	x0, [x23, #3752]
	adrp	x8, #3280896
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L101a88
	mov	x0, x19
	mov	x1, x22
	bl	sub_fc660
	tbz	w0, #0, L101a88
	ldr	x0, [x23, #3752]
	adrp	x8, #3280896
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x23, #3752]
	adrp	x8, #3284992
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	mov	w3, #0
	mov	w4, #1
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3305472
	ldr	x22, [x8, #2560]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3280896
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3092480  // str "translate-all: sent %lu comments"
	add	x2, x2, #3872
	mov	x0, x22
	bl	imp_objc_msgSend
L101a7c:
	mov	x0, x20
	bl	imp_objc_release
	b	L101a98
L101a88:
	ldr	x0, [x23, #3752]
	adrp	x8, #3284992
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
L101a98:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
	mov	x21, x0
	cmp	w1, #1
	b.ne	L101b30
	mov	x0, x21
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3305472
	ldr	x22, [x8, #2560]
	adrp	x8, #3284992
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3280896
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3092480  // str "translate-all failed: %@"
	add	x2, x2, #3904
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L101a7c
	mov	x21, x0
	bl	imp_objc_end_catch
L101b30:
	mov	x0, x21
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 101b3c   
sub_101b3c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #544
	adrp	x8, #2928640
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #3284992
	ldr	x19, [x8, #1304]  // sel subviews
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3284992
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #0
	adrp	x8, #3280896
	ldr	x10, [x8, #3520]  // sel count
	nop
	adrp	x9, #3280896
	ldr	x8, [x8, #3920]
	stp	x8, x10, [sp, #8]
	ldr	x8, [x9, #2776]
	str	x8, [sp, #104]
	mov	x25, #4633641066610819072
	str	x19, [sp, #72]
L101bcc:
	mov	x0, x20
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	cbz	x0, L101fa4
	str	w21, [sp, #28]
	adrp	x8, #3305472
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #144
	add	x3, sp, #272
	str	x0, [sp, #112]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #136]
	cbz	x0, L101f78
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	str	x8, [sp, #120]
	str	x28, [sp, #96]
L101c40:
	mov	x26, #0
	adrp	x8, #3280896
	ldr	x21, [x8, #3008]  // sel bounds
	nop
	ldr	x20, [x8, #2928]
	nop
	ldr	x24, [x8, #2936]
	nop
	ldr	x9, [x8, #2984]
	adrp	x8, #3284992
	ldr	x8, [x8, #184]  // sel sublayers
	stp	x8, x9, [sp, #80]
	adrp	x8, #3284992
	ldr	x9, [x8, #3880]  // sel initWithTarget:action:
	nop
	ldr	x8, [x8, #1664]
	stp	x8, x9, [sp, #56]
	adrp	x8, #3280896
	ldr	x9, [x8, #3296]  // sel setDelegate:
	adrp	x8, #3284992
	ldr	x8, [x8, #40]  // sel setUserInteractionEnabled:
	stp	x8, x9, [sp, #40]
	adrp	x8, #3284992
	ldr	x8, [x8, #3896]  // sel addGestureRecognizer:
	str	x8, [sp, #32]
	adrp	x8, #3284992
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #128]
L101cb0:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]
	cmp	x8, x9
	b.eq	L101ccc
	ldr	x0, [sp, #112]
	bl	imp_objc_enumerationMutation
L101ccc:
	ldr	x8, [sp, #152]
	ldr	x23, [x8, x26, lsl #3]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, x25
	fcmp	d2, d0
	b.lt	L101f1c
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, x25
	fcmp	d3, d0
	b.lt	L101f1c
	adrp	x8, #3305472
	ldr	x0, [x8, #2648]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L101e30
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	mov	x0, x23
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x22
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L101e04
	ldr	x8, [sp, #224]
	ldr	x19, [x8]
L101d8c:
	mov	x28, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L101d98:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L101db0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L101db0:
	ldr	x8, [sp, #216]
	ldr	x27, [x8, x28, lsl #3]
	adrp	x8, #3309568
	ldr	x0, [x8, #48]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L101e1c
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L101d98
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x22
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L101d8c
L101e04:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x19, [sp, #72]
	mov	x25, #4633641066610819072
	ldr	x28, [sp, #96]
	b	L101f1c
L101e1c:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x19, [sp, #72]
	mov	x25, #4633641066610819072
	ldr	x28, [sp, #96]
L101e30:
	adrp	x8, #3325952
	ldr	x1, [x8, #2632]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbnz	x22, L101f1c
	adrp	x8, #3305472
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x28, #3096576  // str "CLDPhotoSaver"
	add	x28, x28, #352
	mov	x0, x28
	bl	imp_NSClassFromString
	mov	x27, x0
	adrp	x0, #3096576  // str "pressShared:"
	add	x0, x0, #384
	bl	imp_NSSelectorFromString
	mov	x3, x0
	mov	x0, x22
	ldr	x1, [sp, #64]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	ldr	x28, [sp, #96]
	bl	imp_NSClassFromString
	ldr	x1, [sp, #56]
	adrp	x2, #3043328  // str "shared"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #48]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #40]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #3325952
	ldr	x1, [x8, #2632]
	mov	x0, x23
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
L101f1c:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	ldr	x1, [sp, #128]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	add	x26, x26, #1
	ldr	x8, [sp, #136]
	cmp	x26, x8
	b.lo	L101cb0
	add	x2, sp, #144
	add	x3, sp, #272
	ldp	x1, x0, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #136]
	cbnz	x0, L101c40
L101f78:
	ldr	x20, [sp, #112]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w21, [sp, #28]
	add	w21, w21, #1
	mov	x20, x28
	cmp	w21, #7
	b.ne	L101bcc
	b	L101fa8
L101fa4:
	mov	x28, x20
L101fa8:
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2928640
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L101fe8
	add	sp, sp, #544
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L101fe8:
	bl	imp___stack_chk_fail

// @function 101fec   
sub_101fec:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2924544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3301376
	ldr	x0, [x8, #2632]
	adrp	x8, #3276800
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	w0, L102198
	adrp	x19, #3276800
	ldr	x20, [x19, #2944]  // sel length
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L102198
	adrp	x8, #3301376
	ldr	x0, [x8, #2568]
	adrp	x8, #3276800
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3018752  // str "comments.copyNoAt"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L102198
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x9, #3284992
	cbz	x0, L1021f0
	adrp	x8, #3276800
	ldr	x23, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	ldr	x24, [x9, #600]
	adrp	x8, #3289088
	ldr	x25, [x8, #2280]  // sel characterIsMember:
	ldr	x22, [x19, #2944]
	adrp	x19, #3301376
	ldr	x0, [x19, #2736]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, #0
	cbz	w26, L1021f4
	mov	w8, #1
L10212c:
	mov	x21, x8
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.hs	L102190
	ldr	x0, [x19, #2736]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	add	x8, x21, #1
	cbnz	w26, L10212c
L102190:
	mov	x20, x22
	b	L1021f4
L102198:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x20, x0
L1021a4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-96]
	adrp	x9, #2924544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L102748
	mov	x0, x20
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L1021f0:
	mov	x21, #0
L1021f4:
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.hs	L102230
	adrp	x8, #3284992
	ldr	x22, [x8, #600]  // sel characterAtIndex:
	mov	x0, x27
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cmp	w0, #64
	b.ne	L102238
	mov	w19, #1
	b	L102254
L102230:
	mov	w19, #0
	b	L102254
L102238:
	mov	x0, x27
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	w8, #65312
	cmp	w0, w8
	cset	w19, eq
L102254:
	add	x2, x21, x19
	adrp	x8, #3280896
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x27
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x19, x27, [sp, #8]
	cbz	w19, L1023ec
	adrp	x8, #3280896
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #3022848  // str "\n"
	add	x2, x2, #1024
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.ne	L1022b0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
L1022b0:
	cmp	x0, #64
	mov	w8, #64
	csel	x19, x0, x8, lo
	cmp	x19, #2
	b.lo	L1023ec
	adrp	x8, #3284992
	ldr	x23, [x8, #600]  // sel characterAtIndex:
	mov	w24, #1
	mov	w22, #65306
L1022d4:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cmp	w0, w22
	b.eq	L102304
	cmp	w0, #58
	b.eq	L102304
	add	x24, x24, #1
	cmp	x19, x24
	b.ne	L1022d4
	b	L1023ec
L102304:
	add	x19, x24, #1
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.hs	L1023ac
	adrp	x8, #3289088
	ldr	x25, [x8, #2280]  // sel characterIsMember:
	adrp	x22, #3342336
	adrp	x27, #3342336
	mov	x24, x19
L102330:
	ldr	x8, [x22, #3800]
	cmn	x8, #1
	b.ne	L102394
L10233c:
	ldr	x0, [x27, #3792]
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	w26, L1023b0
	add	x24, x24, #1
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	L102330
	b	L1023b0
L102394:
	adrp	x0, #3342336
	add	x0, x0, #3800
	adrp	x1, #2998272
	add	x1, x1, #2888
	bl	imp_dispatch_once
	b	L10233c
L1023ac:
	mov	x24, x19
L1023b0:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x24, x19
	ldr	x27, [sp, #16]
	b.ls	L1023ec
	cmp	x24, x0
	b.hs	L1023ec
	mov	x0, x21
	ldr	x1, [sp]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1026e4
L1023ec:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3342336
	ldr	x0, [x8, #3760]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, #9223372036854775807
	cbz	x0, L1024d8
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	mov	x23, #9223372036854775807
L10243c:
	mov	x25, #0
	adrp	x8, #3280896
	ldr	x27, [x8, #520]  // sel hasPrefix:
L102448:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L102460
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L102460:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	cbz	w0, L1024a8
	cmp	x23, x22
	b.eq	L102498
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, x23
	b.ls	L1024a8
L102498:
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
L1024a8:
	add	x25, x25, #1
	cmp	x25, x26
	b.lo	L102448
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x24
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L10243c
	b	L1024dc
L1024d8:
	mov	x23, #9223372036854775807
L1024dc:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	eor	w22, w8, #0x1
	tbnz	w22, #0, L102544
	mov	x8, #9223372036854775807
	cmp	x23, x8
	b.ne	L102544
	adrp	x8, #3342336
	ldr	x8, [x8, #3800]
	cmn	x8, #1
	b.ne	L102718
L10250c:
	adrp	x8, #3342336
	ldr	x2, [x8, #3792]
	adrp	x8, #3284992
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L1026d8
	mov	x27, x0
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	L1026d8
	cmp	x27, #41
	b.lo	L102554
	b	L1026d8
L102544:
	mov	x8, #9223372036854775807
	mov	x27, x23
	cmp	x23, x8
	b.eq	L1026d8
L102554:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.hs	L1026d8
	adrp	x8, #3342336
	ldr	x8, [x8, #3800]
	cmn	x8, #1
	b.ne	L102730
L102578:
	adrp	x8, #3284992
	adrp	x9, #3342336
	ldr	x0, [x9, #3792]
	ldr	x25, [x8, #600]
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3289088
	ldr	x26, [x8, #2280]  // sel characterIsMember:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w28, L1026d8
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.hs	L102698
	str	wzr, [sp, #24]
	mov	w19, #65306
	mov	x24, x27
L1025e8:
	adrp	x8, #3342336
	ldr	x8, [x8, #3800]
	cmn	x8, #1
	b.ne	L102680
L1025f8:
	adrp	x8, #3342336
	ldr	x0, [x8, #3792]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x21
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	w28, L1026a0
	add	x27, x24, #1
	mov	x0, x21
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	cmp	w0, w19
	b.eq	L10265c
	cmp	w0, #58
	b.ne	L102664
L10265c:
	mov	w8, #1
	str	w8, [sp, #24]
L102664:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x24, x27
	cmp	x27, x0
	b.lo	L1025e8
	b	L1026a4
L102680:
	adrp	x0, #3342336
	add	x0, x0, #3800
	adrp	x1, #2998272
	add	x1, x1, #2888
	bl	imp_dispatch_once
	b	L1025f8
L102698:
	str	wzr, [sp, #24]
	b	L1026a4
L1026a0:
	mov	x27, x24
L1026a4:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.hs	L1026d8
	mov	x8, #9223372036854775807
	cmp	x23, x8
	cset	w8, eq
	ldr	w9, [sp, #24]
	orn	w8, w8, w9
	and	w8, w8, w22
	cmp	w8, #1
	b.ne	L1026f4
L1026d8:
	ldr	x27, [sp, #16]
	mov	x0, x27
	bl	imp_objc_retain
L1026e4:
	mov	x20, x0
L1026e8:
	mov	x0, x21
	bl	imp_objc_release
	b	L1021a4
L1026f4:
	mov	x0, x21
	ldr	x1, [sp]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x27, [sp, #16]
	b	L1026e8
L102718:
	adrp	x0, #3342336
	add	x0, x0, #3800
	adrp	x1, #2998272
	add	x1, x1, #2888
	bl	imp_dispatch_once
	b	L10250c
L102730:
	adrp	x0, #3342336
	add	x0, x0, #3800
	adrp	x1, #2998272
	add	x1, x1, #2888
	bl	imp_dispatch_once
	b	L102578
L102748:
	bl	imp___stack_chk_fail

// @function 10274c   
sub_10274c:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3342336
	ldr	w9, [x8, #3808]
	add	w10, w9, #1
	str	w10, [x8, #3808]
	cmp	w9, #3
	b.gt	L102830
	adrp	x8, #3276800
	ldr	x22, [x8, #2944]  // sel length
	nop
	ldr	x24, [x8, #2832]
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L1027dc
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	b	L1027e0
L1027dc:
	mov	x23, #0
L1027e0:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L102804
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L102808
L102804:
	mov	x0, #0
L102808:
	adrp	x8, #3301376
	ldr	x8, [x8, #2560]
	adrp	x9, #3276800
	ldr	x1, [x9, #2712]  // sel log:
	stp	x23, x0, [sp, #8]
	str	x19, [sp]
	adrp	x2, #3092480  // str "copy-no-at: %@ %lu \u2192 %lu chars"
	add	x2, x2, #576
	mov	x0, x8
	bl	imp_objc_msgSend
L102830:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_release

// @function 10285c   
sub_10285c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3301376
	ldr	x0, [x8, #2736]
	adrp	x8, #3284992
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3092480  // str " :\uff1a\n\u00a0\u200b,"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3342336
	ldr	x8, [x9, #3792]
	str	x0, [x9, #3792]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 1028a0   
sub_1028a0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x0, [x8, #2632]
	adrp	x8, #3276800
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3276800
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L10290c
	mov	x0, x19
	bl	sub_101fec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L102a48
L10290c:
	adrp	x8, #3301376
	ldr	x0, [x8, #3120]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	cbz	w21, L102a48
	adrp	x8, #3280896
	ldr	x22, [x8, #384]  // sel string
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_101fec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x21, x0
	b.eq	L102a20
	adrp	x8, #3276800
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x25
	b.hi	L102a28
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x23, x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #3176]  // sel attributedSubstringFromRange:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L102a30
L102a20:
	mov	x0, x23
	bl	imp_objc_release
L102a28:
	mov	x0, x20
	bl	imp_objc_retain
L102a30:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x22
L102a48:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 102a6c   
sub_102a6c:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2924544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	cbz	x1, L102b0c
	mov	x19, x2
	mov	x20, x1
	mov	x0, x1
	bl	imp_method_getNumberOfArguments
	cmp	w0, w19
	b.ne	L102b0c
	stp	xzr, xzr, [sp, #8]
	add	x1, sp, #8
	mov	x0, x20
	mov	w2, #16
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #8]
	cmp	w8, #118
	b.ne	L102b0c
	cmp	w19, #3
	b.lo	L102b04
	mov	w21, #2
L102ad8:
	add	x2, sp, #8
	mov	x0, x20
	mov	x1, x21
	mov	w3, #16
	bl	imp_method_getArgumentType
	ldrb	w8, [sp, #8]
	cmp	w8, #64
	b.ne	L102b0c
	add	w21, w21, #1
	cmp	w19, w21
	b.ne	L102ad8
L102b04:
	mov	w0, #1
	b	L102b10
L102b0c:
	mov	w0, #0
L102b10:
	ldr	x8, [sp, #24]
	adrp	x9, #2924544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L102b3c
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
L102b3c:
	bl	imp___stack_chk_fail

// @function 102b40   
sub_102b40:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x3
	mov	x20, x2
	mov	x21, x1
	adrp	x8, #3301376
	ldr	x22, [x8, #2968]
	adrp	x8, #3280896
	ldr	x23, [x8, #824]  // sel isMainThread
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x24, #3342336
	strb	w0, [x24, #3785]
	mov	x0, x20
	bl	sub_1028a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3092480  // str "op"
	add	x0, x0, #736
	mov	x1, x20
	mov	x2, x22
	bl	sub_10274c
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3342336
	ldr	x25, [x8, #3816]
	adrp	x0, #3092480  // str "copyContent:identifier:"
	add	x0, x0, #672
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x20
	bl	sub_1028a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	mov	x3, x19
	blr	x25
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	strb	wzr, [x24, #3785]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 102c54   
sub_102c54:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x4
	mov	x20, x3
	mov	x0, x2
	mov	x22, x1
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
	mov	x0, x19
	bl	sub_1028a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, x19
	b.eq	L102cd8
	mov	x0, x20
	bl	sub_1028a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L102ce0
L102cd8:
	mov	x0, x20
	bl	imp_objc_retain
L102ce0:
	mov	x24, x0
	adrp	x0, #3092480  // str "op+token"
	add	x0, x0, #768
	mov	x1, x19
	mov	x2, x23
	bl	sub_10274c
	adrp	x8, #3301376
	ldr	x0, [x8, #2968]
	adrp	x8, #3280896
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	adrp	x25, #3342336
	strb	w0, [x25, #3785]
	adrp	x8, #3342336
	ldr	x26, [x8, #3824]
	adrp	x0, #3092480  // str "copyContent:tokenText:identifier:"
	add	x0, x0, #704
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x22
	mov	x2, x23
	mov	x3, x24
	mov	x4, x21
	blr	x26
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	strb	wzr, [x25, #3785]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 102d88   
sub_102d88:
	mov	w0, #1
	ret

// @function 102d90   
sub_102d90:
	mov	w0, #1
	ret

// @function 102d98   
sub_102d98:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	cbz	x0, L102eac
	mov	x20, x0
	mov	w28, #0
	adrp	x8, #3276800
	ldr	x19, [x8, #2928]  // sel class
	adrp	x8, #3280896
	ldr	x21, [x8, #616]  // sel containsString:
	nop
	ldr	x22, [x8, #1408]
	adrp	x23, #3092480  // str "Comment"
	add	x23, x23, #1024
	adrp	x24, #3092480  // str "CrossBoard"
	add	x24, x24, #1056
	adrp	x25, #3088384  // str "Emoticon"
	add	x25, x25, #2656
L102df4:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L102e90
	mov	x0, x26
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L102e90
	mov	x0, x26
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L102e90
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	w26, #0
	cbz	x27, L102ea0
	add	w8, w28, #1
	mov	x20, x27
	cmp	w28, #29
	mov	x28, x8
	b.lo	L102df4
	b	L102ea0
L102e90:
	mov	x0, x26
	bl	imp_objc_release
	mov	w26, #1
	mov	x27, x20
L102ea0:
	mov	x0, x27
	bl	imp_objc_release
	b	L102eb0
L102eac:
	mov	w26, #0
L102eb0:
	mov	x0, x26
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 102ed0   
sub_102ed0:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #2924544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3092480  // str "topEdgeEffect"
	add	x8, x8, #1088
	adrp	x9, #3092480  // str "bottomEdgeEffect"
	add	x9, x9, #1120
	stp	x8, x9, [sp, #96]
	adrp	x8, #3301376
	ldr	x0, [x8, #2592]
	adrp	x8, #3276800
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #96
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3276800
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #112
	str	x0, [sp, #24]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L103088
	ldr	x8, [sp, #48]
	ldr	x22, [x8]
L102f78:
	mov	x20, #0
	adrp	x8, #3276800
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #3280896
	ldr	x24, [x8, #1664]  // sel valueForKey:
	adrp	x8, #3276800
	ldr	x25, [x8, #3160]  // sel setHidden:
	nop
	ldr	x8, [x8, #2728]
	str	x8, [sp, #16]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	adrp	x8, #3284992
	ldr	x27, [x8, #760]  // sel setValue:forKey:
L102fb0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L102fc8
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L102fc8:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L103088
	mov	x0, x19
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L103058
	adrp	x8, #3297280
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #16]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x21
	adrp	x3, #3088384  // str "hidden"
	add	x3, x3, #1152
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L103058:
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x26, x20
	b.ne	L102fb0
	add	x2, sp, #32
	add	x3, sp, #112
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L102f78
L103088:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2920448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1030d0
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L1030d0:
	bl	imp___stack_chk_fail

// @function 1030d4   
sub_1030d4:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x1
	adrp	x8, #2920448
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3297280
	ldr	x0, [x8, #2824]
	adrp	x8, #3272704
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L103140
	mov	x0, x19
	bl	sub_102ed0
L103140:
	subs	w20, w20, #1
	b.lt	L1031fc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3276800
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3272704
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1031f4
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
L10319c:
	mov	x25, #0
L1031a0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1031b8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1031b8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_1030d4
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1031a0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L10319c
L1031f4:
	mov	x0, x21
	bl	imp_objc_release
L1031fc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2920448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L103238
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L103238:
	bl	imp___stack_chk_fail

// @function 103344   
sub_103344:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L10336c
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L10336c:
	adrp	x0, #2736128
	add	x0, x0, #525
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #3272704
	ldr	x19, [x8, #3536]  // sel setImage:
	adr	x2, #552
	nop
	adrp	x3, #3338240
	add	x3, x3, #3832
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3272704
	ldr	x1, [x8, #3104]  // sel setTintColor:
	adr	x2, #728
	nop
	adrp	x3, #3338240
	add	x3, x3, #3840
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3276800
	ldr	x20, [x8, #1192]  // sel layoutSubviews
	adr	x2, #904
	nop
	adrp	x3, #3338240
	add	x3, x3, #3848
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3276800
	ldr	x1, [x8, #32]  // sel setAlpha:
	adr	x2, #976
	nop
	adrp	x3, #3338240
	add	x3, x3, #3856
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2736128
	add	x0, x0, #555
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #1072]  // sel enableHDR
	adr	x2, #1176
	nop
	adrp	x3, #3338240
	add	x3, x3, #3864
	bl	imp_MSHookMessageEx
	adrp	x8, #3289088
	ldr	x1, [x8, #1080]  // sel setEnableHDR:
	adr	x2, #1232
	nop
	adrp	x3, #3338240
	add	x3, x3, #3872
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3289088
	ldr	x1, [x8, #1088]  // sel setImageNameString:
	adr	x2, #1312
	nop
	adrp	x3, #3338240
	add	x3, x3, #3880
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3276800
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #1380
	nop
	adrp	x3, #3338240
	add	x3, x3, #3888
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3289088
	ldr	x1, [x8, #1096]  // sel setIconTintColor:
	adr	x2, #2024
	nop
	adrp	x3, #3338240
	add	x3, x3, #3896
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adr	x2, #2148
	nop
	adrp	x3, #3338240
	add	x3, x3, #3904
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #2568
	nop
	adrp	x3, #3338240
	add	x3, x3, #3912
	mov	x0, x21
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3289088
	ldr	x1, [x8, #1104]  // sel setImage:skipTemplate:
	adr	x2, #2680
	nop
	adrp	x3, #3338240
	add	x3, x3, #3920
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2732032
	add	x0, x0, #600
	bl	imp_objc_getClass
	adr	x2, #2836
	nop
	adrp	x3, #3338240
	add	x3, x3, #3928
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2736128
	add	x0, x0, #574
	bl	imp_objc_getClass
	adr	x2, #3040
	nop
	adrp	x3, #3338240
	add	x3, x3, #3936
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2736128
	add	x0, x0, #630
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #3289088
	ldr	x1, [x8, #1112]  // sel playDiggAnimationInView:location:shouldImpact:groupAnimationCompletion:
	adr	x2, #3116
	nop
	adrp	x3, #3338240
	add	x3, x3, #3944
	bl	imp_MSHookMessageEx
	adrp	x0, #2736128
	add	x0, x0, #654
	bl	imp_objc_getClass
	adrp	x8, #3289088
	ldr	x1, [x8, #1120]  // sel playLikeAnimationWithCompletion:
	adr	x2, #5876
	nop
	adrp	x3, #3338240
	add	x3, x3, #3952
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function 1035ac   
sub_1035ac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_10660c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
L1035ec:
	adrp	x8, #3338240
	ldr	x8, [x8, #3832]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	blr	x8
	mov	x0, x21
	bl	sub_1068d8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L103624
	mov	x0, x21
	bl	sub_10699c
L103624:
	mov	x0, x21
	bl	imp_objc_release
L10362c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L103674
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, x19
	b	L1035ec
	cmp	w1, #1
	b.ne	L103674
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10362c
L103674:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10367c   
sub_10367c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_109b6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
L1036bc:
	adrp	x8, #3338240
	ldr	x8, [x8, #3840]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	blr	x8
	mov	x0, x21
	bl	sub_1068d8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1036f4
	mov	x0, x21
	bl	sub_10699c
L1036f4:
	mov	x0, x21
	bl	imp_objc_release
L1036fc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L103744
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, x19
	b	L1036bc
	cmp	w1, #1
	b.ne	L103744
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1036fc
L103744:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10374c   
sub_10374c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3338240
	ldr	x8, [x8, #3848]
	blr	x8
	mov	x0, x19
	bl	sub_1068d8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L103788
	mov	x0, x19
	bl	sub_10699c
L103788:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1037b0
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch
L1037b0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1037b8   
sub_1037b8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #1429504
	ldr	d0, [x8, #1856]
	fcmp	d8, d0
	b.pl	L103858
	mov	x0, x20
	bl	sub_1068d8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L10385c
	mov	x0, x21
	bl	sub_107324
	cbz	w0, L10385c
	mov	x0, x21
	mov	x1, x20
	bl	sub_109310
	tbnz	w0, #0, L10385c
	adrp	x8, #3338240
	ldr	w9, [x8, #4040]
	add	w10, w9, #1
	str	w10, [x8, #4040]
	cmp	w9, #2
	b.gt	L10388c
	adrp	x8, #3297280
	ldr	x0, [x8, #2560]
	adrp	x8, #3272704
	ldr	x1, [x8, #2712]  // sel log:
	fmov	d8, #1.00000000
	adrp	x2, #3088384  // str "like: TikTok hid the heart (alpha 0) \u2014 kept visible"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	b	L10385c
L103858:
	mov	x21, #0
L10385c:
	mov	x0, x21
	bl	imp_objc_release
L103864:
	adrp	x8, #3338240
	ldr	x2, [x8, #3856]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	br	x2
L10388c:
	fmov	d8, #1.00000000
	b	L10385c
	cmp	w1, #1
	b.ne	L1038a8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L103864
L1038a8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1038b0   
sub_1038b0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	bl	sub_1069e8
	cbz	w0, L1038e8
	mov	x0, x20
	bl	sub_107324
	tbz	w0, #0, L1038e8
	mov	w0, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1038e8:
	adrp	x8, #3338240
	ldr	x2, [x8, #3864]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 103904   
sub_103904:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	bl	sub_1069e8
	cbz	w0, L103934
	mov	x0, x21
	bl	sub_107324
	bic	w19, w19, w0
L103934:
	adrp	x8, #3338240
	ldr	x3, [x8, #3872]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3
	cmp	w1, #1
	b.ne	L10396c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L103934
L10396c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 103974   
sub_103974:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3338240
	ldr	x8, [x8, #3880]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x21
	bl	sub_10699c
L1039b8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1039b8

// @function 1039d8   
sub_1039d8:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x0
	adrp	x8, #2920448
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #3338240
	ldr	x8, [x8, #3888]
	blr	x8
	adrp	x8, #3276800
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L103a48
	mov	x0, x19
	bl	sub_10699c
L103a48:
	add	x0, sp, #136
	mov	x1, x19
	bl	imp_objc_initWeak
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x21, #3297280
	ldr	x0, [x21, #2576]
	adrp	x8, #3272704
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1429504
	ldr	d0, [x8, #1576]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #144]
	ldr	x0, [x21, #2576]
	adrp	x8, #1429504
	ldr	d0, [x8, #1984]
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #152]
	adrp	x8, #3297280
	ldr	x0, [x8, #2592]
	adrp	x8, #3272704
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #144
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3272704
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #160
	stp	x1, x19, [sp, #8]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L103bf0
	ldr	x8, [sp, #80]
	ldr	x25, [x8]
	add	x8, sp, #24
	add	x21, x8, #32
	adrp	x8, #1429504
	ldr	d8, [x8, #2424]
	adrp	x27, #2920448
	ldr	x27, [x27, #768]
	nop
	ldr	d9, [x8, #1600]
	adr	x28, #25276
	nop
	adrp	x26, #2920448
	add	x26, x26, #2176
	adrp	x22, #2920448
	ldr	x22, [x22, #808]
L103b4c:
	mov	x20, #0
	adrp	x8, #3276800
	ldr	x23, [x8, #648]  // sel doubleValue
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L103b60:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L103b78
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L103b78:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x24, x0
	str	x27, [sp, #24]
	str	d9, [sp, #32]
	stp	x28, x26, [sp, #40]
	add	x1, sp, #136
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x2, sp, #24
	mov	x0, x24
	mov	x1, x22
	bl	imp_dispatch_after
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x20, x20, #1
	cmp	x19, x20
	b.ne	L103b60
	add	x2, sp, #64
	add	x3, sp, #160
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L103b4c
L103bf0:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-112]
	adrp	x9, #2920448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L103c3c
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
L103c3c:
	bl	imp___stack_chk_fail
	mov	x20, x0
	cmp	w1, #1
	b.ne	L103c70
	mov	x0, x20
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L103a48
	b	L103c64
	b	L103c64
L103c64:
	mov	x20, x0
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
L103c70:
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 103c7c   
sub_103c7c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_109b6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L103cbc:
	adrp	x8, #3338240
	ldr	x8, [x8, #3896]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L103d08
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x22, x21
	b	L103cbc
L103d08:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 103d10   
sub_103d10:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3338240
	ldr	x8, [x8, #3904]
	blr	x8
	mov	x0, x19
	bl	sub_10699c
	adrp	x8, #3276800
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3088384  // str "aweImageView"
	add	x2, x2, #1344
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3297280
	ldr	x0, [x8, #2648]
	adrp	x8, #3272704
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L103e84
	bl	sub_1069e8
	tbz	w0, #0, L103e84
	adrp	x8, #3272704
	ldr	x21, [x8, #3592]  // sel image
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_10660c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x20, x21
	b.eq	L103e04
	adrp	x8, #3272704
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L103e04:
	adrp	x8, #3284992
	ldr	x22, [x8, #208]  // sel tintColor
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_109b6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x21, x22
	b.eq	L103e74
	adrp	x8, #3272704
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L103e74:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L103e84:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	b	L103ea8
	b	L103ea8
	b	L103ea8
L103ea8:
	cmp	w1, #1
	b.ne	L103ec8
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_end_catch
L103ec8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 103ed0   
sub_103ed0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_10660c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L103f10:
	adrp	x8, #3338240
	ldr	x8, [x8, #3912]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L103f5c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x22, x21
	b	L103f10
L103f5c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 103f64   
sub_103f64:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x3
	mov	x22, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_10660c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
L103fac:
	adrp	x8, #3338240
	ldr	x8, [x8, #3920]
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	mov	x3, x21
	blr	x8
	mov	x0, x20
	bl	sub_10699c
L103fd0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L10401c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L103fd0
	cmp	w1, #1
	b.ne	L10401c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, x19
	b	L103fac
L10401c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 104024   
sub_104024:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3268608
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x21, L1040b8
	mov	v8.16b, v2.16b
	bl	sub_1069e8
	adrp	x8, #1429504
	ldr	d0, [x8, #96]
	fcmp	d8, d0
	b.hi	L1040d0
	eor	w8, w0, #0x1
	mov	x22, x21
	tbnz	w8, #0, L1040d4
	mov	x0, x20
	bl	sub_108a0c
	mov	x22, x21
	cbz	w0, L1040d4
	mov	x0, x21
	bl	sub_10660c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L1040d4
L1040b8:
	mov	x22, #0
	b	L1040d4
	cmp	w1, #1
	b.ne	L10410c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1040d0:
	mov	x22, x21
L1040d4:
	adrp	x8, #3334144
	ldr	x8, [x8, #3928]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release
L10410c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 104114   
sub_104114:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #3936]
	blr	x8
	bl	sub_1069e8
	cbz	w0, L104140
	bl	sub_1069e8
	tbz	w0, #0, L10414c
L104140:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L10414c:
	adrp	x8, #3268608
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #8
	bl	sub_109e50
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 104190   
sub_104190:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1360
	mov	x19, x4
	mov	x23, x3
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x24, x1
	mov	x26, x0
	adrp	x8, #2916352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3293184
	ldr	x0, [x8, #2568]
	adrp	x8, #3268608
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3268608
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3010560  // str "like.anim"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1042c8
	adrp	x8, #3293184
	ldr	x0, [x8, #2744]
	adrp	x8, #3268608
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3268608
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w20, #0, L1042d0
	str	x21, [sp, #48]
	bl	imp_CACurrentMediaTime
	mov	v10.16b, v0.16b
	adrp	x19, #3334144
	ldr	d0, [x19, #4048]
	fsub	d0, d10, d0
	adrp	x8, #1425408
	ldr	d1, [x8, #1888]
	fcmp	d0, d1
	adrp	x20, #3338240
	adrp	x21, #3338240
	b.pl	L1042fc
	ldr	d0, [x20]
	fsub	d0, d9, d0
	ldr	d1, [x21, #8]
	fsub	d1, d8, d1
	bl	imp_hypot
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.pl	L1042fc
	mov	w25, #1
	b	L10430c
L1042c8:
	mov	x0, x19
	bl	imp_objc_release
L1042d0:
	adrp	x8, #3334144
	ldr	x8, [x8, #3944]
	mov	x0, x26
	mov	x1, x24
	mov	x2, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x3, x23
	mov	x4, x21
	blr	x8
	b	L104bc8
L1042fc:
	mov	w25, #0
	str	d10, [x19, #4048]
	str	d9, [x20]
	str	d8, [x21, #8]
L10430c:
	adrp	x8, #3272704
	ldr	x20, [x8, #1304]  // sel subviews
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3268608
	ldr	x21, [x8, #3992]  // sel copy
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #120]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3268608
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x22
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3272704
	ldr	x27, [x8, #184]  // sel sublayers
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x22, [sp, #56]
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	mov	x0, x22
	ldr	x22, [sp, #56]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3334144
	ldr	x8, [x8, #3944]
	mov	x0, x26
	mov	x1, x24
	mov	x2, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x3, x23
	ldr	x21, [sp, #48]
	mov	x4, x21
	blr	x8
	adrp	x23, #3293184
	ldr	x0, [x23, #2784]
	adrp	x8, #3268608
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	ldr	x0, [x23, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	str	x27, [sp, #32]
	str	x19, [sp, #16]
	str	w25, [sp, #28]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3268608
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	add	x3, sp, #960
	str	x0, [sp, #104]
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L104554
	ldr	x8, [sp, #336]
	ldr	x27, [x8]
L104468:
	mov	x23, #0
	adrp	x8, #3268608
	ldr	x19, [x8, #3928]  // sel containsObject:
	adrp	x8, #3272704
	ldr	x24, [x8, #192]  // sel name
	nop
	ldr	x26, [x8, #520]
	adrp	x8, #3268608
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #88]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L104498:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1044b0
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L1044b0:
	ldr	x8, [sp, #328]
	ldr	x25, [x8, x23, lsl #3]
	ldr	x0, [sp, #120]
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L10452c
	mov	x0, x25
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	adrp	x2, #3031040  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w28, #0, L10452c
	ldp	x0, x1, [sp, #80]
	mov	x2, x25
	bl	imp_objc_msgSend
L10452c:
	add	x23, x23, #1
	cmp	x20, x23
	b.ne	L104498
	add	x2, sp, #320
	add	x3, sp, #960
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L104468
L104554:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #256
	add	x3, sp, #832
	mov	x0, x27
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1046bc
	ldr	x8, [sp, #272]
	ldr	x20, [x8]
L1045c0:
	mov	x23, #0
	adrp	x8, #3268608
	ldr	x28, [x8, #3928]  // sel containsObject:
	adrp	x8, #3280896
	ldr	x19, [x8, #2496]  // sel delegate
	adrp	x8, #3272704
	ldr	x9, [x8, #192]  // sel name
	nop
	ldr	x26, [x8, #520]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	adrp	x8, #3268608
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #96]
L1045f8:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L104610
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L104610:
	ldr	x8, [sp, #264]
	ldr	x25, [x8, x23, lsl #3]
	ldr	x0, [sp, #112]
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L104694
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L10464c
	bl	imp_objc_release
	b	L104694
L10464c:
	mov	x0, x25
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	adrp	x2, #3031040  // str "cld."
	add	x2, x2, #32
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L104694
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #96]
	mov	x2, x25
	bl	imp_objc_msgSend
L104694:
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L1045f8
	add	x2, sp, #256
	add	x3, sp, #832
	mov	x0, x27
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1045c0
L1046bc:
	mov	x0, x27
	bl	imp_objc_release
	ldr	w8, [sp, #28]
	tbz	w8, #0, L10482c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #192
	add	x3, sp, #704
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x21, #3268608
	cbz	x0, L10476c
	ldr	x8, [sp, #208]
	ldr	x20, [x8]
L104708:
	mov	x22, #0
	ldr	x19, [x21, #3160]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L104718:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L104730
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L104730:
	ldr	x8, [sp, #200]
	ldr	x0, [x8, x22, lsl #3]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	L104718
	add	x2, sp, #192
	add	x3, sp, #704
	mov	x0, x25
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L104708
L10476c:
	mov	x0, x25
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #128
	add	x3, sp, #576
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L104810
	ldr	x8, [sp, #144]
	ldr	x22, [x8]
L1047ac:
	mov	x23, #0
	ldr	x20, [x21, #3160]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1047bc:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1047d4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1047d4:
	ldr	x8, [sp, #136]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L1047bc
	add	x2, sp, #128
	add	x3, sp, #576
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1047ac
L104810:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x19
	ldp	x21, x22, [sp, #48]
	bl	sub_10a508
	b	L104ba8
L10482c:
	ldr	x22, [sp, #56]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x28, x0
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x28
	ldr	x21, [sp, #48]
	bl	imp_objc_msgSend
	ldr	x25, [sp, #40]
	ldr	x20, [sp, #16]
	adrp	x23, #3293184
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	cbz	x0, L104b88
	adrp	x8, #3268608
	ldr	x19, [x8, #3520]  // sel count
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	cbnz	x0, L1048ac
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L104b88
L1048ac:
	adrp	x8, #3334144
	ldr	w9, [x8, #4056]
	add	w10, w9, #1
	str	w10, [x8, #4056]
	cmp	w9, #1
	b.gt	L104adc
	ldr	x0, [x23, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #544]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #512
	sub	x3, x29, #256
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x24, [sp, #96]
	cbz	x0, L1049a4
	ldr	x8, [sp, #528]
	ldr	x22, [x8]
L104918:
	mov	x23, #0
	adrp	x8, #3268608
	ldr	x19, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L10492c:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L104944
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L104944:
	ldr	x8, [sp, #520]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L10492c
	add	x2, sp, #512
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L104918
L1049a4:
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #448
	add	x3, sp, #1088
	ldr	x1, [sp, #72]
	mov	w4, #16
	ldp	x21, x22, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L104a74
	ldr	x8, [sp, #464]
	ldr	x22, [x8]
L1049e8:
	mov	x23, #0
	adrp	x8, #3268608
	ldr	x20, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1049fc:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L104a14
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L104a14:
	ldr	x8, [sp, #456]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L1049fc
	add	x2, sp, #448
	add	x3, sp, #1088
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1049e8
L104a74:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3293184
	ldr	x19, [x8, #2560]
	adrp	x8, #3268608
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3072000  // str ","
	add	x2, x2, #352
	mov	x0, x27
	ldp	x21, x22, [sp, #48]
	bl	imp_objc_msgSend
	ldr	x24, [sp, #96]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3268608
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3084288  // str "like fly: TikTok heart = %@"
	add	x2, x2, #1632
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L104adc:
	add	x0, sp, #440
	mov	x1, x28
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #18688
	movk	w1, #3967, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x8, [x8, #768]
	str	x8, [sp, #384]
	adrp	x8, #1425408
	ldr	d0, [x8, #1600]
	str	d0, [sp, #392]
	adr	x8, #23720
	nop
	adrp	x9, #2985984
	add	x9, x9, #512
	stp	x8, x9, [sp, #400]
	add	x8, sp, #384
	add	x20, x8, #48
	add	x1, sp, #440
	mov	x0, x20
	bl	imp_objc_copyWeak
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #416]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #424]
	adrp	x1, #2916352
	ldr	x1, [x1, #808]
	add	x2, sp, #384
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #440
	bl	imp_objc_destroyWeak
L104b88:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L104ba8:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L104bb8:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L104bc8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2916352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L104c18
	add	sp, sp, #1360
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L104c18:
	bl	imp___stack_chk_fail
	b	L104c60
	b	L104c60
	b	L104c64
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c64
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
	b	L104c60
L104c60:
	ldp	x21, x22, [sp, #48]
L104c64:
	cmp	w1, #1
	b.ne	L104c78
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L104bb8
L104c78:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 104c80   
sub_104c80:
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
	sub	sp, sp, #896
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3334144
	ldr	x8, [x8, #3952]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	blr	x8
	adrp	x8, #3293184
	ldr	x0, [x8, #2568]
	adrp	x8, #3268608
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3268608
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3010560  // str "like.anim"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x21, L106430
	str	x22, [sp, #160]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3272704
	ldr	x19, [x8, #1280]  // sel window
	str	x0, [sp, #176]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	cbz	x0, L10641c
	ldr	x0, [sp, #176]
	bl	imp_objc_retain
	str	x0, [sp, #208]
	adrp	x8, #3334144
	ldr	x0, [x8, #4072]
	cbnz	x0, L104d8c
	adrp	x0, #3084288  // str "AWEFeedVideoButton"
	add	x0, x0, #1184
	bl	imp_NSClassFromString
	adrp	x8, #3334144
	str	x0, [x8, #4072]
L104d8c:
	adrp	x20, #3334144
	ldr	x8, [x20, #4080]
	cbnz	x8, L104db0
	adrp	x0, #3084288  // str "_TtC24TikTokFeedInteractionBiz23PlayInteractionLikeView"
	add	x0, x0, #1312
	bl	imp_NSClassFromString
	str	x0, [x20, #4080]
	adrp	x8, #3334144
	ldr	x0, [x8, #4072]
L104db0:
	adrp	x26, #3268608
	cbz	x0, L1050fc
	ldr	x0, [sp, #208]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L105100
	ldr	x1, [x26, #3008]
	ldr	x0, [sp, #208]
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #3272704
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	ldr	x0, [sp, #208]
	mov	v0.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	adrp	x8, #3272704
	ldr	x20, [x8, #1408]  // sel superview
	ldr	x0, [sp, #208]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L104ea8
	mov	w19, #0
L104e64:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	w19, #4
	b.hi	L104ea4
	add	w19, w19, #1
	mov	x22, x21
	cbnz	x0, L104e64
L104ea4:
	mov	x22, x21
L104ea8:
	adrp	x8, #3293184
	ldr	x0, [x8, #2784]
	adrp	x8, #3272704
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x22
	bl	imp_objc_msgSend
	str	x22, [sp, #168]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	xzr, x0, [sp, #240]
	mov	w19, #0
	adrp	x8, #3268608
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #192]
	adrp	x8, #3268608
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #224]
	mov	x8, #4638144666238189568
	fmov	d15, x8
L104efc:
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	x0, L1050e0
	adrp	x8, #3293184
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	ldr	x0, [sp, #248]
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #256
	add	x3, sp, #752
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w19, [sp, #216]
	str	x20, [sp, #248]
	cbz	x0, L1050c0
	ldr	x8, [sp, #272]
	ldr	x24, [x8]
L104f68:
	mov	x19, #0
	adrp	x8, #3272704
	ldr	x27, [x8, #1464]  // sel isHidden
	adrp	x8, #3268608
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3272704
	ldr	x22, [x8, #1304]  // sel subviews
	nop
	ldr	x21, [x8, #1504]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	nop
	ldr	x20, [x8, #1544]
L104f9c:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L104fb4
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L104fb4:
	ldr	x8, [sp, #264]
	ldr	x23, [x8, x19, lsl #3]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L105098
	adrp	x8, #3334144
	ldr	x2, [x8, #4072]
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L105068
	mov	x0, x23
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	bl	imp_CGRectGetMidX
	mov	v14.16b, v0.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidY
	fsub	d2, d14, d8
	fsub	d1, d0, d9
	mov	v0.16b, v2.16b
	bl	imp_hypot
	fcmp	d0, d15
	b.pl	L105098
	mov	v10.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	v15.16b, v10.16b
	str	x23, [sp, #240]
	b	L105098
L105068:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #248]
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L105098:
	add	x19, x19, #1
	cmp	x25, x19
	b.ne	L104f9c
	add	x2, sp, #256
	add	x3, sp, #752
	mov	x0, x26
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L104f68
L1050c0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	w19, [sp, #216]
	add	w19, w19, #1
	cmp	w19, #14
	b.ne	L104efc
L1050e0:
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x19, [sp, #240]
	adrp	x26, #3264512
	b	L105100
L1050fc:
	mov	x19, #0
L105100:
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	adrp	x9, #3289088
	adrp	x10, #3264512
	adrp	x23, #3268608
	str	x19, [sp, #240]
	cbz	x19, L10519c
	adrp	x8, #3309568
	ldr	x19, [x8, #2648]
	ldr	x0, [x9, #2576]
	ldr	x1, [x10, #2728]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #240]
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x23, #1664]
	adrp	x2, #3080192  // str "aweImageView"
	add	x2, x2, #1344
	ldr	x0, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L1051a0
	mov	x21, x1
	mov	x25, x0
	cmp	w21, #1
	b.ne	L1065ec
	mov	x0, x25
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L10519c:
	mov	x25, #0
L1051a0:
	adrp	x24, #3289088
	ldr	x0, [x24, #2744]
	adrp	x8, #3264512
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3264512
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L10521c
	adrp	x8, #3268608
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L10521c
	mov	x22, x0
	ldr	x1, [x26, #3008]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #8.00000000
	fcmp	d8, d0
	b.pl	L106480
L10521c:
	mov	x0, x25
	bl	imp_objc_release
L105224:
	ldr	x1, [x23, #1664]
	adrp	x2, #3080192  // str "likeImageView"
	add	x2, x2, #1888
	ldr	x0, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
L105244:
	ldr	x0, [x24, #2744]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #224]
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L105270
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	str	xzr, [sp, #224]
L105270:
	adrp	x8, #3264512
	ldr	x1, [x8, #2984]  // sel layer
	ldr	x0, [sp, #184]
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	ldr	x21, [x26, #3008]
	ldr	x0, [sp, #224]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d2, d0
	b.le	L1052d4
	ldr	x0, [sp, #224]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #224]
	ldr	x2, [sp, #184]
	bl	imp_objc_msgSend
	str	d0, [sp, #248]
	b	L1052f8
L1052d4:
	ldr	x0, [sp, #208]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #208]
	ldr	x2, [sp, #184]
	bl	imp_objc_msgSend
	str	d0, [sp, #248]
L1052f8:
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x25, #0
	mov	w8, #1
	str	w8, [sp, #156]
L105310:
	ldr	x8, [sp, #240]
	str	x25, [sp, #216]
	cbz	x8, L105368
	bl	sub_1069e8
	ldr	x25, [sp, #216]
	tbz	w0, #0, L105368
	ldr	x0, [sp, #240]
	bl	sub_1074b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	w8, [sp, #156]
	cmp	w8, #0
	ldp	x8, x9, [sp, #216]
	csel	x8, x9, x8, ne
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #120]
	mov	x0, x21
	bl	imp_objc_release
	b	L105380
L105368:
	ldr	w8, [sp, #156]
	cmp	w8, #0
	ldr	x8, [sp, #224]
	csel	x0, x8, x25, ne
	bl	imp_objc_retain
	str	x0, [sp, #120]
L105380:
	adrp	x8, #3289088
	ldr	x0, [x8, #2648]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #216]
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d12, xzr
	cbz	w0, L1053ec
	adrp	x8, #3264512
	ldr	x1, [x8, #3592]  // sel image
	ldr	x0, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	cbz	x0, L1053f8
	ldr	x0, [sp, #216]
	bl	sub_10ca54
	mov	v12.16b, v0.16b
	mov	v15.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v3.16b
	mov	w20, #0
	ldr	x19, [sp, #64]
	b	L10540c
L1053ec:
	mov	x19, #0
	str	xzr, [sp, #64]
	b	L1053fc
L1053f8:
	mov	x19, #0
L1053fc:
	mov	w20, #1
	fmov	d15, xzr
	mov	v13.16b, v10.16b
	mov	v14.16b, v11.16b
L10540c:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	stp	d8, d0, [sp, #448]
	tbnz	w20, #0, L1054ac
	add	x1, sp, #448
	mov	x0, x19
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	bl	sub_10cbb8
	mov	x19, x0
	cbz	x0, L1054ac
	add	x8, sp, #752
	mov	v0.16b, v12.16b
	mov	v1.16b, v15.16b
	bl	imp_CGAffineTransformMakeTranslation
	add	x1, sp, #752
	mov	x0, x19
	bl	imp_CGPathCreateCopyByTransformingPath
	mov	x20, x0
	mov	x0, x19
	bl	imp_CGPathRelease
	ldp	d0, d1, [sp, #448]
	fadd	d0, d12, d0
	fadd	d1, d15, d1
	stp	d0, d1, [sp, #448]
	cbz	x20, L1054ac
	fcmp	d13, d14
	fcsel	d2, d13, d14, mi
	bl	sub_10cfa0
	str	x0, [sp, #192]
	b	L105508
L1054ac:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	fcmp	d10, d11
	fcsel	d2, d10, d11, mi
	mov	v0.16b, v12.16b
	bl	sub_10cfa0
	str	x0, [sp, #192]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	sub_108fe4
	mov	x20, x0
L105508:
	adrp	x8, #3289088
	ldr	x0, [x8, #3376]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3264512
	ldr	x19, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	fmov	d1, xzr
	str	x0, [sp, #200]
	mov	x1, x19
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x1, [x8, #4056]  // sel setPath:
	ldr	x0, [sp, #200]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3289088
	ldr	x0, [x8, #2832]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	mov	x1, x19
	ldr	d0, [sp, #248]
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	bl	sub_106fd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1069e8
	cbz	w0, L1055b4
	adrp	x8, #3264512
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, x23
	b	L105638
L1055b4:
	adrp	x8, #3264512
	ldr	x21, [x8, #3560]  // sel firstObject
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #736]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #744]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	adrp	x8, #3264512
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #736
	mov	x1, x27
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x2, x22
L105638:
	adrp	x8, #3264512
	ldr	x1, [x8, #4064]  // sel setColors:
	ldr	x0, [sp, #232]
	str	x2, [sp, #40]
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x0, [sp, #232]
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d0, #1.00000000
	ldr	x0, [sp, #232]
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x1, [x8, #4064]  // sel setMask:
	ldr	x0, [sp, #232]
	ldr	x2, [sp, #200]
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x1, [x8, #240]  // sel setZPosition:
	adrp	x8, #1716224
	ldr	d0, [x8, #1848]
	ldr	x0, [sp, #232]
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x1, [x8]  // sel addSublayer:
	ldr	x0, [sp, #144]
	ldr	x2, [sp, #232]
	bl	imp_objc_msgSend
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	adrp	x8, #3264512
	ldr	x19, [x8, #2736]  // sel numberWithInt:
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #696]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	adrp	x8, #3264512
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1421312
	ldr	d8, [x8, #1840]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #704]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	fmov	d0, #0.50000000
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #712]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	adrp	x8, #1421312
	ldr	d0, [x8, #1904]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #720]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #728]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #696
	mov	x1, x27
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x0, [x8, #3704]
	adrp	x8, #2912256
	ldr	x8, [x8, #1000]
	ldr	x24, [x8]
	adrp	x8, #3272704
	ldr	x1, [x8, #3080]  // sel functionWithName:
	str	x1, [sp, #136]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #664]
	adrp	x8, #3289088
	ldr	x0, [x8, #3704]
	adrp	x8, #3276800
	ldr	x25, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #1798144
	ldr	s9, [x8, #1600]
	adrp	x8, #1716224
	ldr	s10, [x8, #1728]
	fmov	s3, #1.00000000
	fmov	s1, wzr
	mov	x1, x25
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #672]
	adrp	x8, #3289088
	ldr	x0, [x8, #3704]
	ldr	x1, [sp, #136]
	mov	x2, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #680]
	adrp	x8, #3289088
	ldr	x0, [x8, #3704]
	fmov	s3, #1.00000000
	fmov	s1, wzr
	mov	x1, x25
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #688]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #664
	mov	x1, x27
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x0, [x8, #3384]
	adrp	x8, #3268608
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3031040  // str "path"
	add	x2, x2, #1632
	str	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	str	x20, [sp, #632]
	str	x20, [sp, #640]
	ldr	x8, [sp, #192]
	str	x8, [sp, #648]
	str	x8, [sp, #656]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #632
	mov	x1, x27
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3272704
	ldr	x1, [x8]  // sel setValues:
	ldr	x0, [sp, #248]
	str	x1, [sp, #112]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #600]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	adrp	x8, #1798144
	ldr	d0, [x8, #1504]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #608]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	adrp	x8, #1798144
	ldr	d0, [x8, #1512]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #616]
	adrp	x8, #3289088
	ldr	x0, [x8, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #624]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #600
	mov	x1, x27
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	ldr	x0, [sp, #248]
	str	x1, [sp, #104]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3268608
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x28
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #3704]  // sel setTimingFunctions:
	ldr	x0, [sp, #248]
	str	x1, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3272704
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1798144
	ldr	d0, [x8, #1520]
	ldr	x0, [sp, #248]
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2912256
	ldr	x8, [x8, #904]
	ldr	x2, [x8]
	adrp	x8, #3272704
	ldr	x1, [x8, #752]  // sel setFillMode:
	ldr	x0, [sp, #248]
	stp	x1, x2, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #3272704
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	ldr	x0, [sp, #248]
	str	x1, [sp]
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	mov	v9.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #192]
	bl	imp_objc_retain
	mov	x21, x0
	add	x0, sp, #440
	ldr	x1, [sp, #200]
	bl	imp_objc_initWeak
	add	x0, sp, #432
	ldr	x1, [sp, #216]
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #31935
	movk	w1, #8224, lsl #16
	bl	imp_dispatch_time
	mov	x23, x0
	adrp	x8, #2912256
	ldr	x8, [x8, #768]
	str	x8, [sp, #752]
	adrp	x8, #1421312
	ldr	d10, [x8, #1600]
	str	d10, [sp, #760]
	adr	x8, #30244
	nop
	adrp	x9, #2985984
	add	x9, x9, #3336
	str	x8, [sp, #768]
	str	x9, [sp, #776]
	add	x24, sp, #752
	add	x0, x24, #56
	add	x1, sp, #440
	str	x0, [sp, #56]
	bl	imp_objc_copyWeak
	add	x0, x24, #64
	add	x1, sp, #432
	str	x0, [sp, #48]
	bl	imp_objc_copyWeak
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #80]
	str	x0, [sp, #784]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x0, [sp, #792]
	str	d9, [sp, #824]
	mov	x8, #7378697629483820646
	movk	x8, #16366, lsl #48
	str	x8, [sp, #832]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	x0, [sp, #800]
	adrp	x1, #2912256
	ldr	x1, [x1, #808]
	add	x2, sp, #752
	mov	x0, x23
	bl	imp_dispatch_after
	adrp	x8, #3289088
	ldr	x0, [x8, #3384]
	adrp	x2, #3067904  // str "transform.scale"
	add	x2, x2, #2912
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	adrp	x28, #3289088
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	ldr	x0, [x28, #2576]
	adrp	x8, #1421312
	ldr	d0, [x8, #1576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #560]
	ldr	x0, [x28, #2576]
	adrp	x8, #1798144
	ldr	d0, [x8, #1528]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #568]
	ldr	x0, [x28, #2576]
	adrp	x8, #1425408
	ldr	d0, [x8, #72]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #576]
	ldr	x0, [x28, #2576]
	adrp	x8, #1421312
	ldr	d0, [x8, #2376]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #584]
	ldr	x0, [x28, #2576]
	fmov	d0, #1.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #592]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #560
	mov	x1, x27
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #112]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #520]
	ldr	x0, [x28, #2576]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #528]
	ldr	x0, [x28, #2576]
	fmov	d0, #0.50000000
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #536]
	ldr	x0, [x28, #2576]
	fmov	d0, #0.75000000
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #544]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #552]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #520
	mov	x1, x27
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #104]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x0, [x8, #3704]
	adrp	x8, #2912256
	ldr	x8, [x8, #992]
	ldr	x2, [x8]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	ldr	x0, [sp, #192]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x0, [x8, #3384]
	adrp	x2, #3022848  // str "transform.rotation.z"
	add	x2, x2, #2816
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	ldr	x26, [sp, #120]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #480]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #488]
	ldr	x0, [x28, #2576]
	adrp	x8, #1798144
	ldr	d8, [x8, #1536]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #496]
	ldr	x0, [x28, #2576]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #504]
	ldr	x0, [x28, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #512]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #480
	mov	x1, x27
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #112]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	ldp	x2, x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #32]
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	adrp	x8, #3289088
	ldr	x0, [x8, #4016]
	adrp	x8, #3276800
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	ldr	x22, [sp, #240]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #192]
	stp	x8, x25, [sp, #464]
	adrp	x8, #3289088
	ldr	x0, [x8, #2592]
	add	x2, sp, #464
	mov	x1, x27
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1421312
	ldr	d0, [x8, #1864]
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x1, x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x9, #3260416
	cbz	x22, L10605c
	adrp	x8, #3305472
	ldr	x20, [x8, #2664]
	ldr	x0, [x28, #2576]
	ldr	x1, [x9, #2728]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
L10605c:
	adrp	x8, #3264512
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x26
	bl	imp_objc_msgSend
	add	x0, sp, #424
	mov	x1, x26
	bl	imp_objc_initWeak
	add	x0, sp, #416
	mov	x1, x22
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #40576
	movk	w1, #12359, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2908160
	ldr	x8, [x8, #768]
	str	x8, [sp, #368]
	str	d10, [sp, #376]
	adr	x8, #29792
	nop
	adrp	x9, #2977792
	add	x9, x9, #416
	stp	x8, x9, [sp, #384]
	add	x21, sp, #368
	add	x24, x21, #32
	add	x1, sp, #416
	mov	x0, x24
	bl	imp_objc_copyWeak
	add	x27, x21, #40
	add	x1, sp, #424
	mov	x0, x27
	bl	imp_objc_copyWeak
	adrp	x1, #2908160
	ldr	x1, [x1, #808]
	add	x2, sp, #368
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	w8, [sp, #156]
	stp	x27, x24, [sp, #128]
	tbnz	w8, #0, L106148
	adrp	x8, #3264512
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	ldp	x2, x0, [sp, #208]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L106148
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L106148:
	adrp	x8, #3264512
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L106180
	add	x27, sp, #360
	add	x0, sp, #360
	mov	x1, x20
	bl	imp_objc_initWeak
	b	L1061cc
L106180:
	ldr	x0, [sp, #208]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x27, sp, #360
	add	x0, sp, #360
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1061cc:
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #352
	mov	x1, x22
	bl	imp_objc_initWeak
	add	x0, sp, #344
	mov	x1, x26
	bl	imp_objc_initWeak
	add	x0, sp, #336
	ldr	x1, [sp, #208]
	bl	imp_objc_initWeak
	adrp	x24, #3284992
	ldr	x0, [x24, #2856]
	adrp	x8, #3264512
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x22, [x24, #2856]
	adrp	x8, #2908160
	ldr	x8, [x8, #768]
	str	x8, [sp, #256]
	str	d10, [sp, #264]
	adr	x8, #30136
	nop
	adrp	x9, #2981888
	add	x9, x9, #3384
	stp	x8, x9, [sp, #272]
	add	x26, sp, #256
	add	x20, x26, #40
	add	x1, sp, #352
	mov	x0, x20
	bl	imp_objc_copyWeak
	add	x28, x26, #48
	add	x1, sp, #344
	mov	x0, x28
	bl	imp_objc_copyWeak
	ldr	x0, [sp, #232]
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #288]
	add	x23, x26, #56
	add	x1, sp, #336
	mov	x0, x23
	bl	imp_objc_copyWeak
	add	x26, x26, #64
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_copyWeak
	adrp	x8, #3272704
	ldr	x1, [x8, #3248]  // sel setCompletionBlock:
	add	x2, sp, #256
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x22, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3076096  // str "cld.morph"
	add	x3, x3, #1952
	ldr	x0, [sp, #200]
	mov	x1, x22
	ldr	x2, [sp, #248]
	bl	imp_objc_msgSend
	adrp	x3, #3076096  // str "cld.morph"
	add	x3, x3, #1952
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2856]
	adrp	x8, #3264512
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x0, [sp, #80]
	bl	imp_CGPathRelease
	ldr	x0, [sp, #72]
	bl	imp_CGPathRelease
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #336
	bl	imp_objc_destroyWeak
	add	x0, sp, #344
	bl	imp_objc_destroyWeak
	add	x0, sp, #352
	bl	imp_objc_destroyWeak
	mov	x0, x27
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #128]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #136]
	bl	imp_objc_destroyWeak
	add	x0, sp, #416
	bl	imp_objc_destroyWeak
	add	x0, sp, #424
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #800]
	bl	imp_objc_release
	ldr	x0, [sp, #792]
	bl	imp_objc_release
	ldr	x0, [sp, #784]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_destroyWeak
	add	x0, sp, #432
	bl	imp_objc_destroyWeak
	add	x0, sp, #440
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
L10641c:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
L10642c:
	ldr	x22, [sp, #160]
L106430:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2908160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1064ec
	add	sp, sp, #896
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
L106480:
	cbz	x25, L105224
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2984]  // sel layer
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3264512
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x25
	bl	imp_objc_msgSend
	str	d0, [sp, #248]
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	str	wzr, [sp, #156]
	str	xzr, [sp, #224]
	b	L105310
L1064ec:
	bl	imp___stack_chk_fail
	mov	x21, x1
	mov	x25, x0
	cmp	w21, #1
	b.ne	L1065ec
	mov	x0, x25
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	str	xzr, [sp, #224]
	b	L105244
	b	L106534
	mov	x21, x1
	mov	x25, x0
	b	L10655c
	b	L106528
L106528:
	mov	x21, x1
	mov	x25, x0
	b	L10657c
L106534:
	mov	x21, x1
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x28
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
L10655c:
	add	x0, sp, #336
	bl	imp_objc_destroyWeak
	add	x0, sp, #344
	bl	imp_objc_destroyWeak
	add	x0, sp, #352
	bl	imp_objc_destroyWeak
	mov	x0, x27
	bl	imp_objc_destroyWeak
L10657c:
	ldr	x0, [sp, #128]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #136]
	bl	imp_objc_destroyWeak
	add	x0, sp, #416
	bl	imp_objc_destroyWeak
	add	x0, sp, #424
	bl	imp_objc_destroyWeak
	b	L1065b4
	b	L1065ac
	b	L1065ac
	b	L1065e4
L1065ac:
	mov	x21, x1
	mov	x25, x0
L1065b4:
	ldr	x0, [sp, #48]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_destroyWeak
	add	x0, sp, #432
	bl	imp_objc_destroyWeak
	add	x0, sp, #440
	bl	imp_objc_destroyWeak
	b	L1065ec
	b	L1065e4
	b	L1065e4
	b	L1065e4
L1065e4:
	mov	x21, x1
	mov	x25, x0
L1065ec:
	mov	x0, x25
	cmp	w21, #1
	b.ne	L106604
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10642c
L106604:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10660c   
sub_10660c:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_1069e8
	cbz	w0, L1066cc
	bl	sub_1069e8
	tbnz	w0, #0, L1066cc
	adrp	x23, #3284992
	ldr	x0, [x23, #2664]
	adrp	x8, #3260416
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1066cc
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3264512
	ldr	x22, [x8, #2136]  // sel CGImage
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1066cc
	adrp	x8, #3325952
	ldr	x8, [x8, #3968]
	cmn	x8, #1
	b.ne	L1068c0
L10669c:
	adrp	x25, #3325952
	ldr	x0, [x25, #3960]
	adrp	x8, #3260416
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L106708
	mov	x0, x20
	b	L1068ac
L1066cc:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
L1066d8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autorelease
	mov	x0, x22
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	ret
L106708:
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	sub_106b28
	tbz	w0, #0, L1068a8
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	sub_106e48
	cbz	x0, L1068a8
	mov	x22, x0
	ldr	x23, [x23, #2664]
	adrp	x8, #3264512
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3276800
	ldr	x1, [x8, #1136]  // sel imageOrientation
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #3276800
	ldr	x1, [x8, #408]  // sel imageWithCGImage:scale:orientation:
	mov	x0, x23
	mov	x2, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_CGImageRelease
	adrp	x8, #3276800
	ldr	x24, [x8, #1144]  // sel alignmentRectInsets
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2908160
	ldr	x8, [x8, #432]
	ldr	d4, [x8, #8]
	fcmp	d1, d4
	b.ne	L106810
	ldr	d1, [x8, #16]
	fcmp	d2, d1
	b.ne	L106810
	ldr	d1, [x8, #24]
	fcmp	d3, d1
	b.ne	L106810
	ldr	d1, [x8]
	fcmp	d0, d1
	mov	x22, x23
	b.eq	L106840
L106810:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3276800
	ldr	x1, [x8, #1152]  // sel imageWithAlignmentRectInsets:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
L106840:
	adrp	x8, #3276800
	ldr	x1, [x8, #1160]  // sel hasBaseline
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L10688c
	adrp	x8, #3276800
	ldr	x1, [x8, #1168]  // sel baselineOffsetFromBottom
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3276800
	ldr	x1, [x8, #1176]  // sel imageWithBaselineOffsetFromBottom:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x23
L10688c:
	ldr	x0, [x25, #3960]
	adrp	x8, #3260416
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	b	L1068b4
L1068a8:
	mov	x0, x21
L1068ac:
	bl	imp_objc_retain
	mov	x22, x0
L1068b4:
	mov	x0, x20
	bl	imp_objc_release
	b	L1066d8
L1068c0:
	adrp	x0, #3325952
	add	x0, x0, #3968
	adrp	x1, #2981888
	add	x1, x1, #3240
	bl	imp_dispatch_once
	b	L10669c

// @function 1068d8   
sub_1068d8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3325952
	ldr	x8, [x22, #3992]
	cbnz	x8, L10690c
	adrp	x0, #3076096  // str "AWEFeedVideoButton"
	add	x0, x0, #1184
	bl	imp_NSClassFromString
	str	x0, [x22, #3992]
L10690c:
	adrp	x8, #3264512
	ldr	x20, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x22, #3992]
	cbz	x2, L10696c
	adrp	x8, #3260416
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	b	L106970
L10696c:
	mov	x0, #0
L106970:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 10699c   
sub_10699c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_107324
	cbz	w0, L1069d8
	mov	x0, x19
	bl	sub_1074b4
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	sub_108398
	mov	x0, x19
	bl	sub_1088e4
L1069d8:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1069e8   
sub_1069e8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #3284992
	ldr	x0, [x23, #2568]
	adrp	x8, #3260416
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3260416
	ldr	x22, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3002368  // str "feature.accentTint"
	add	x2, x2, #1056
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3002368  // str "like.accent"
	add	x2, x2, #2272
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #3264512
	cbz	x19, L106aa0
	ldr	x1, [x21, #856]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L106ab8
L106aa0:
	cbz	x20, L106ac0
	ldr	x1, [x21, #856]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L106ac4
L106ab8:
	mov	w21, #0
	b	L106ac4
L106ac0:
	mov	w21, #1
L106ac4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 106aec   
sub_106aec:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3289088
	ldr	x0, [x8, #64]
	adrp	x8, #3276800
	ldr	x1, [x8, #1128]  // sel weakToStrongObjectsMapTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3325952
	ldr	x8, [x9, #3960]
	str	x0, [x9, #3960]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 106b28   
sub_106b28:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #624
	adrp	x8, #2908160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	cbz	x0, L106bc4
	mov	x19, x0
	adrp	x8, #3325952
	ldr	x8, [x8, #3984]
	cmn	x8, #1
	b.ne	L106e2c
L106b78:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #3325952
	ldr	x0, [x23, #3976]
	adrp	x8, #3260416
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L106bcc
	adrp	x8, #3264512
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L106dd8
L106bc4:
	mov	w21, #0
	b	L106de8
L106bcc:
	mov	x0, x19
	bl	imp_CGImageGetWidth
	mov	x22, x0
	mov	x0, x19
	bl	imp_CGImageGetHeight
	mov	w21, #0
	sub	x8, x22, #8
	cmp	x8, #392
	b.hi	L106d90
	sub	x8, x0, #8
	cmp	x8, #392
	b.hi	L106d90
	add	x25, sp, #32
	add	x0, sp, #32
	mov	w1, #576
	bl	imp_bzero
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	add	x0, sp, #32
	mov	w1, #12
	mov	w2, #12
	mov	w3, #8
	mov	w4, #48
	mov	x5, x22
	mov	w6, #1
	bl	imp_CGBitmapContextCreate
	mov	x21, x0
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	cbz	x21, L106d90
	fmov	d2, #12.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x21
	mov	v3.16b, v2.16b
	mov	x1, x19
	bl	imp_CGContextDrawImage
	mov	x0, x21
	bl	imp_CGContextRelease
	mov	x28, #0
	mov	w26, #0
	mov	w27, #0
	adrp	x8, #3264512
	ldr	x21, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #3260416
	adrp	x9, #1417216
	ldr	d9, [x9, #1656]
	nop
	ldr	d10, [x9, #1672]
	nop
	ldr	d11, [x9, #2960]
	adrp	x24, #3284992
	ldr	x22, [x8, #4048]
	fmov	d8, #1.00000000
L106ca4:
	add	x8, x25, x28
	ldrsb	w9, [x8, #3]
	tbz	w9, #31, L106d58
	add	w26, w26, #1
	ldr	b0, [x8]
	and	w9, w9, #0xff
	ucvtf	d2, w9
	ucvtf	d0, d0
	fdiv	d0, d0, d2
	ldr	b1, [x8, #1]
	ucvtf	d1, d1
	fdiv	d1, d1, d2
	ldr	b3, [x8, #2]
	ucvtf	d3, d3
	stp	xzr, xzr, [sp, #16]
	str	xzr, [sp, #8]
	ldr	x0, [x24, #2696]
	fdiv	d2, d3, d2
	mov	x1, x21
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x1, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	d0, [sp, #16]
	fcmp	d0, d9
	b.lt	L106d50
	ldr	d0, [sp, #8]
	fcmp	d0, d9
	b.lt	L106d50
	ldr	d0, [sp, #24]
	fcmp	d0, d10
	cset	w8, ge
	fcmp	d0, d11
	cset	w9, ls
	orr	w8, w8, w9
	add	w27, w27, w8
L106d50:
	mov	x0, x23
	bl	imp_objc_release
L106d58:
	add	x28, x28, #4
	cmp	x28, #576
	b.ne	L106ca4
	cmp	w26, #11
	cset	w8, gt
	scvtf	d0, w27
	scvtf	d1, w26
	adrp	x9, #1417216
	ldr	d2, [x9, #2008]
	fmul	d1, d1, d2
	fcmp	d1, d0
	cset	w9, ls
	and	w21, w8, w9
	adrp	x23, #3325952
L106d90:
	ldr	x22, [x23, #3976]
	adrp	x8, #3284992
	ldr	x0, [x8, #2576]
	adrp	x8, #3260416
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L106dd8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L106de8:
	ldur	x8, [x29, #-128]
	adrp	x9, #2908160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L106e44
	mov	x0, x21
	add	sp, sp, #624
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L106e2c:
	adrp	x0, #3325952
	add	x0, x0, #3984
	adrp	x1, #2981888
	add	x1, x1, #3272
	bl	imp_dispatch_once
	b	L106b78
L106e44:
	bl	imp___stack_chk_fail

// @function 106e48   
sub_106e48:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x0
	adrp	x8, #2908160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	bl	imp_CGImageGetWidth
	mov	x22, x0
	mov	x0, x21
	bl	imp_CGImageGetHeight
	mov	x23, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x19, x0
	mov	x0, #0
	mov	x1, x22
	mov	x2, x23
	mov	w3, #8
	mov	x4, #0
	mov	x5, x19
	mov	w6, #1
	bl	imp_CGBitmapContextCreate
	cbz	x0, L106f4c
	mov	x20, x0
	ucvtf	d8, x22
	ucvtf	d9, x23
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	mov	x1, x21
	bl	imp_CGContextClipToMask
	adrp	x8, #1417216
	nop
	ldr	q0, [x8, #2224]
	str	q0, [sp]
	bl	sub_106fd0
	mov	x1, x0
	mov	x2, sp
	mov	x0, x19
	bl	imp_CGGradientCreateWithColors
	mov	x21, x0
	fmov	d0, xzr
	fmov	d3, xzr
	mov	x0, x20
	mov	x1, x21
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x21
	bl	imp_CGGradientRelease
	mov	x0, x19
	bl	imp_CGColorSpaceRelease
	mov	x0, x20
	bl	imp_CGBitmapContextCreateImage
	mov	x19, x0
	mov	x0, x20
	bl	imp_CGContextRelease
	b	L106f58
L106f4c:
	mov	x0, x19
	bl	imp_CGColorSpaceRelease
	mov	x19, #0
L106f58:
	ldr	x8, [sp, #24]
	adrp	x9, #2908160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L106f90
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #112
	ret
L106f90:
	bl	imp___stack_chk_fail

// @function 106f94   
sub_106f94:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3289088
	ldr	x0, [x8, #64]
	adrp	x8, #3276800
	ldr	x1, [x8, #1128]  // sel weakToStrongObjectsMapTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #3325952
	ldr	x8, [x9, #3976]
	str	x0, [x9, #3976]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 106fd0   
sub_106fd0:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2908160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	sub_1069e8
	tbz	w0, #0, L107150
	stp	xzr, xzr, [sp, #40]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #24]
	adrp	x23, #3280896
	ldr	x0, [x23, #2640]
	adrp	x8, #3256320
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3256320
	ldr	x20, [x8, #3096]  // sel accentBright
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #48
	add	x3, sp, #40
	add	x4, sp, #32
	add	x5, sp, #24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	d0, [sp, #40]
	adrp	x8, #1413120
	ldr	d1, [x8, #1712]
	fcmp	d0, d1
	b.pl	L1071fc
	adrp	x22, #3280896
	ldr	x0, [x22, #2696]
	adrp	x8, #3260416
	ldr	x20, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1413120
	ldr	d0, [x8, #2304]
	fmov	d8, #1.00000000
	mov	x1, x20
	mov	v1.16b, v0.16b
	mov	v2.16b, v0.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3256320
	ldr	x21, [x8, #3136]  // sel CGColor
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	ldr	x0, [x22, #2696]
	fmov	d0, #0.50000000
	mov	x1, x20
	mov	v1.16b, v0.16b
	mov	v2.16b, v0.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	adrp	x8, #3280896
	ldr	x0, [x8, #2592]
	adrp	x8, #3256320
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L1072e0
L107150:
	adrp	x22, #3280896
	ldr	x0, [x22, #2640]
	adrp	x8, #3260416
	ldr	x19, [x8, #2680]  // sel colorFromHex:
	mov	x1, x19
	mov	w2, #11349
	movk	w2, #254, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3256320
	ldr	x20, [x8, #3136]  // sel CGColor
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #88]
	ldr	x0, [x22, #2640]
	mov	x1, x19
	mov	w2, #23690
	movk	w2, #255, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	adrp	x8, #3280896
	ldr	x0, [x8, #2592]
	adrp	x8, #3256320
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	b	L1072e4
L1071fc:
	stp	xzr, xzr, [sp, #8]
	str	xzr, [sp]
	ldr	x0, [x23, #2640]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	x4, sp
	add	x5, sp, #24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3280896
	ldr	x0, [x8, #2696]
	ldp	d1, d0, [sp, #8]
	ldr	d2, [sp]
	adrp	x8, #3260416
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3256320
	ldr	x20, [x8, #3136]  // sel CGColor
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #64]
	adrp	x8, #3280896
	ldr	x0, [x8, #2592]
	adrp	x8, #3256320
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #56
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L1072e0:
	mov	x0, x19
L1072e4:
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2904064
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L107320
	mov	x0, x20
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #192
	b	imp_objc_autoreleaseReturnValue
L107320:
	bl	imp___stack_chk_fail

// @function 107324   
sub_107324:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3301376
	ldr	x1, [x22, #2648]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L107368
	mov	w21, #1
	b	L107474
L107368:
	adrp	x8, #3260416
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3072000  // str "imageNameString"
	add	x2, x2, #1216
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
L1073ac:
	adrp	x8, #3280896
	ldr	x0, [x8, #2632]
	adrp	x8, #3256320
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L107410
	adrp	x8, #3260416
	ldr	x21, [x8, #616]  // sel containsString:
	adrp	x2, #3072000  // str "like"
	add	x2, x2, #1248
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L107410
	adrp	x2, #3072000  // str "dislike"
	add	x2, x2, #1280
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L10741c
L107410:
	mov	x0, x19
	bl	sub_108a0c
	tbz	w0, #0, L107468
L10741c:
	ldr	x22, [x22, #2648]
	adrp	x8, #3280896
	ldr	x0, [x8, #2576]
	adrp	x8, #3256320
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w21, #1
	mov	w2, #1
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
	b	L10746c
L107468:
	mov	w21, #0
L10746c:
	mov	x0, x20
	bl	imp_objc_release
L107474:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
	cmp	w1, #1
	b.ne	L1074ac
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L1073ac
L1074ac:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1074b4   
sub_1074b4:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3072000  // str "aweImageView"
	add	x2, x2, #1344
	stp	x0, x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L107504:
	adrp	x8, #3301376
	ldr	x1, [x8, #2656]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_1069e8
	adrp	x27, #3280896
	adrp	x8, #3256320
	adrp	x19, #3256320
	adrp	x28, #3260416
	tbz	w0, #0, L1076c4
	ldr	x0, [x27, #2648]
	ldr	x24, [x8, #2928]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x19, [x19, #2936]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L1076d4
	adrp	x8, #3260416
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1076dc
	mov	x0, x22
	bl	sub_107324
	cbz	w0, L1076dc
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x2, #3072000  // str "imageNameString"
	add	x2, x2, #1216
	mov	x0, x25
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
L1075e4:
	adrp	x8, #3280896
	ldr	x0, [x8, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	str	x25, [sp, #120]
	cbz	w0, L107644
	adrp	x8, #3260416
	ldr	x22, [x8, #616]  // sel containsString:
	adrp	x2, #3072000  // str "after"
	add	x2, x2, #1408
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L107644
	adrp	x2, #3072000  // str "dislike"
	add	x2, x2, #1280
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L10830c
L107644:
	stp	x23, x19, [sp, #88]
	mov	x19, x24
	adrp	x8, #3256320
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #552]  // sel renderingMode
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L107690
	adrp	x8, #3272704
	ldr	x1, [x8, #560]  // sel isSymbolImage
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1076e4
L107690:
	mov	x0, x28
	mov	x1, x25
	bl	sub_108c94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_108af4
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbz	w24, #0, L1076e4
	mov	w25, #1
	b	L107724
L1076c4:
	mov	w25, #0
	ldr	x24, [x8, #2928]
	ldr	x19, [x19, #2936]
	b	L107760
L1076d4:
	mov	w25, #0
	b	L107760
L1076dc:
	mov	w25, #0
	b	L107758
L1076e4:
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #3260416
	ldr	x23, [x8, #2136]  // sel CGImage
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L107720
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	sub_106b28
	mov	x25, x0
	b	L107724
L107720:
	mov	w25, #0
L107724:
	ldr	x23, [sp, #88]
	mov	x0, x22
	bl	imp_objc_release
	mov	x24, x19
	ldr	x19, [sp, #96]
L107738:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x22, [sp, #104]
	adrp	x28, #3260416
L107758:
	mov	x0, x26
	bl	imp_objc_release
L107760:
	ldr	x0, [x27, #2648]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	str	x19, [sp, #96]
	cbz	w0, L1079dc
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3321856
	ldr	w8, [x8, #4008]
	cmp	w8, #11
	b.gt	L1079cc
	adrp	x22, #3321856
	add	x22, x22, #4008
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1077e8
	adrp	x8, #3260416
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	w25, w0
	b.eq	L1079c4
L1077e8:
	str	x23, [sp, #88]
	adrp	x8, #3280896
	ldr	x0, [x8, #2576]
	adrp	x8, #3256320
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	ldr	w8, [x22]
	add	w8, w8, #1
	str	w8, [x22]
	adrp	x2, #3072000  // str "imageNameString"
	add	x2, x2, #1216
	mov	x0, x26
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
L107858:
	adrp	x2, #3072000  // str "originalTintColor"
	add	x2, x2, #1440
	mov	x0, x27
	ldr	x1, [sp, #112]
	str	x24, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3280896
	ldr	x0, [x8, #2696]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	w0, L1078b0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	b	L1078b4
L1078b0:
	mov	x19, #0
L1078b4:
	mov	x0, x23
	bl	imp_objc_release
L1078bc:
	adrp	x8, #3256320
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3280896
	ldr	x22, [x8, #2560]
	adrp	x8, #3272704
	ldr	x1, [x8, #552]  // sel renderingMode
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x23, [x28, #2136]
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x22, [sp, #64]
	cbz	x0, L10792c
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	sub_106b28
	mov	x23, x0
	b	L107930
L10792c:
	mov	w23, #-1
L107930:
	adrp	x8, #3268608
	ldr	x1, [x8, #208]  // sel tintColor
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x26
	bl	sub_108c94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	sub_108af4
	adrp	x8, #3256320
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x0, [sp, #40]
	stp	x23, x22, [sp, #24]
	adrp	x2, #3072000  // str "like state: liked=%d name=%@ mode=%ld imgRed=%d tint=%@ orig=%@ chroma=%d"
	add	x2, x2, #1504
	ldp	x8, x0, [sp, #56]
	ldr	x23, [sp, #72]
	stp	x23, x8, [sp, #8]
	str	x25, [sp]
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldp	x24, x23, [sp, #80]
	adrp	x28, #3260416
L1079c4:
	mov	x0, x23
	bl	imp_objc_release
L1079cc:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1079dc:
	str	x20, [sp, #120]
	cbz	w25, L107a18
	adrp	x8, #3256320
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d8, #8.00000000
	fcmp	d2, d8
	b.mi	L107a18
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d3, d8
	b.pl	L108054
L107a18:
	mov	x23, #0
	mov	w19, #0
L107a20:
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	ldr	x1, [x28, #2136]
	mov	x20, x0
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w26, ne
	adrp	x8, #3272704
	ldr	x22, [x8, #1064]  // sel icon
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L107b4c
	mov	x25, x24
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [sp, #120]
	cmp	x0, x8
	b.eq	L107b40
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2640]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x24, x25
	cbz	x28, L107b54
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2640]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L107b4c
L107b40:
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x25
L107b4c:
	mov	x0, x23
	bl	imp_objc_release
L107b54:
	adrp	x8, #3256320
	ldr	x27, [x8, #2984]  // sel layer
	ldr	x25, [sp, #104]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3072000  // str "filters"
	add	x2, x2, #1376
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L107bdc
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3264512
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3072000  // str "filters"
	add	x3, x3, #1376
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L107bdc:
	and	w8, w19, w26
	tbz	w8, #0, L107ce4
	mov	x26, x20
	cbnz	x21, L107c2c
	adrp	x8, #3284992
	ldr	x0, [x8, #72]
	adrp	x8, #3256320
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x1, [x8, #2656]
	mov	x0, x25
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L107c2c:
	adrp	x8, #3272704
	ldr	x1, [x8, #1184]  // sel setIcon:
	mov	x0, x21
	ldr	x20, [sp, #120]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3260416
	ldr	x22, [x8, #1408]  // sel superview
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x23, x24
	b.eq	L107cc4
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3272704
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x2, x21
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L107cc4:
	cbz	x20, L107d9c
	adrp	x8, #3256320
	ldr	x1, [x8, #3720]  // sel transform
	add	x19, sp, #176
	add	x8, sp, #176
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L107dac
L107ce4:
	adrp	x8, #3260416
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3301376
	ldr	x1, [x8, #2656]
	mov	x0, x25
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3280896
	ldr	x0, [x8, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x23, [sp, #120]
	mov	x0, x23
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x26, x20
	cbz	w0, L107d90
	adrp	x19, #3301376
	ldr	x1, [x19, #2640]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x20, x23
	cbz	x22, L10800c
	adrp	x8, #3260416
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2640]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x22, #0
	b	L10800c
L107d90:
	mov	x22, #0
	mov	x20, x23
	b	L10800c
L107d9c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	add	x19, sp, #176
	str	q0, [sp, #176]
L107dac:
	ldp	q0, q1, [x19]
	ldr	q2, [x19, #32]
	stp	q1, q2, [sp, #144]
	str	q0, [sp, #128]
	adrp	x8, #3256320
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #128
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x1, [x8, #1168]  // sel setBounds:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x1, [x8, #56]  // sel center
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3260416
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3272704
	ldr	x1, [x8, #1200]  // sel contentMode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.hi	L107e38
	adrp	x8, #2977792
	add	x8, x8, #3432
	ldr	x8, [x8, x0, lsl #3]
	b	L107e40
L107e38:
	adrp	x8, #2904064
	ldr	x8, [x8, #928]
L107e40:
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3264512
	ldr	x1, [x8, #1744]  // sel setContentsGravity:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3260416
	ldr	x23, [x8, #1968]  // sel scale
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L107eac
	mov	v8.16b, v0.16b
	mov	w19, #0
	b	L107edc
L107eac:
	adrp	x8, #3280896
	ldr	x0, [x8, #3368]
	adrp	x8, #3260416
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	w19, #1
L107edc:
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w19, L107f18
	mov	x0, x22
	bl	imp_objc_release
L107f18:
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3301376
	ldr	x1, [x8, #2664]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	fmov	d0, xzr
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, eq
	adrp	x8, #3260416
	ldr	x23, [x8, #32]  // sel setAlpha:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3301376
	ldr	x22, [x8, #2640]
	adrp	x8, #3280896
	ldr	x0, [x8, #2576]
	adrp	x8, #3256320
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, xzr
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x22, x0
L10800c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	b	imp_objc_autoreleaseReturnValue
L108054:
	adrp	x8, #3252224
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	bl	sub_106fd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #1904]  // sel description
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x19, #3317760
	ldr	x8, [x19, #4016]
	cbz	x8, L1080e4
	adrp	x8, #3317760
	ldr	x0, [x8, #4024]
	adrp	x8, #3252224
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L108120
L1080e4:
	adrp	x8, #3280896
	ldr	x0, [x8, #64]
	adrp	x8, #3268608
	ldr	x1, [x8, #1128]  // sel weakToStrongObjectsMapTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #4016]
	str	x0, [x19, #4016]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x0, #3317760
	add	x0, x0, #4024
	mov	x1, x22
	bl	imp_objc_storeStrong
L108120:
	cbz	x25, L10814c
	ldr	x0, [x19, #4016]
	adrp	x8, #3252224
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L10814c
	mov	x23, x0
	b	L1082e4
L10814c:
	adrp	x8, #3256320
	ldr	x22, [x8, #696]  // sel size
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.le	L108180
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
L108180:
	mov	x23, #0
	fmov	d0, #2.00000000
	fcmp	d8, d0
	b.mi	L1082e4
	fcmp	d9, d0
	b.mi	L1082e4
	str	x24, [sp, #80]
	adrp	x8, #3276800
	ldr	x0, [x8, #2936]
	adrp	x8, #3256320
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x25, L1081e0
	adrp	x8, #3256320
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x22
	bl	imp_objc_msgSend
L1081e0:
	adrp	x8, #3276800
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3256320
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2899968
	ldr	x8, [x8, #760]
	stur	x8, [x29, #-168]
	adrp	x8, #1409024
	ldr	d0, [x8, #1776]
	stur	d0, [x29, #-160]
	adr	x8, #3164
	nop
	adrp	x9, #2973696
	add	x9, x9, #3304
	stp	x8, x9, [x29, #-152]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	stur	x0, [x29, #-136]
	stp	d8, d9, [x29, #-120]
	mov	x0, x26
	bl	imp_objc_retain
	stur	x0, [x29, #-128]
	adrp	x8, #3256320
	ldr	x1, [x8, #744]  // sel imageWithActions:
	sub	x2, x29, #168
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3264512
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x25, L1082c4
	cbz	x23, L1082c4
	ldr	x0, [x19, #4016]
	adrp	x8, #3252224
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
L1082c4:
	ldur	x0, [x29, #-128]
	bl	imp_objc_release
	ldur	x0, [x29, #-136]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x24, [sp, #80]
	adrp	x28, #3256320
L1082e4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	w19, #1
	b	L107a20
L10830c:
	mov	w25, #1
	b	L107738
	cmp	w1, #1
	b.ne	L108390
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, #0
	b	L1075e4
	cmp	w1, #1
	b.ne	L108390
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	str	xzr, [sp, #72]
	b	L107858
	cmp	w1, #1
	b.ne	L108390
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x19, #0
	b	L1078bc
	cmp	w1, #1
	b.ne	L108390
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	ldr	x22, [sp, #104]
	b	L107504
	cmp	w1, #1
	b.ne	L108390
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x25, [sp, #104]
	b	L107bdc
L108390:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 108398   
sub_108398:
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
	sub	sp, sp, #400
	adrp	x8, #2899968
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L108874
	mov	x0, x21
	bl	sub_107324
	tbz	w0, #0, L108874
	adrp	x8, #3297280
	ldr	x1, [x8, #2664]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x20, L10887c
	adrp	x8, #3276800
	ldr	x0, [x8, #2784]
	adrp	x8, #3256320
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x21, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3252224
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #40]
	adrp	x8, #3252224
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #64]
	adrp	x23, #3276800
	fmov	d12, #12.00000000
	adrp	x8, #1409024
	ldr	d13, [x8, #1856]
	fmov	s8, #1.00000000
	fmov	d9, #1.00000000
L108494:
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L1088cc
	str	w20, [sp, #60]
	adrp	x8, #3276800
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #192
	add	x3, sp, #256
	str	x0, [sp, #184]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L108848
	mov	x27, x0
	ldr	x8, [sp, #208]
	ldr	x20, [x8]
	str	x25, [sp, #80]
L108504:
	mov	x26, #0
	adrp	x8, #3252224
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #3256320
	ldr	x9, [x8, #1464]  // sel isHidden
	adrp	x8, #3252224
	ldr	x8, [x8, #3008]  // sel bounds
	stp	x8, x9, [sp, #168]
	adrp	x8, #3256320
	ldr	x9, [x8, #1472]  // sel alpha
	adrp	x8, #3252224
	ldr	x8, [x8, #2984]  // sel layer
	stp	x8, x9, [sp, #152]
	adrp	x8, #3264512
	ldr	x8, [x8, #2504]  // sel opacity
	str	x8, [sp, #144]
	adrp	x8, #3252224
	ldr	x9, [x8, #3592]  // sel image
	nop
	ldr	x8, [x8, #2712]
	stp	x8, x9, [sp, #88]
	adrp	x8, #3256320
	ldr	x9, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x8, #3264512
	ldr	x8, [x8, #3552]  // sel setOpacity:
	stp	x8, x9, [sp, #120]
	adrp	x8, #3256320
	ldr	x8, [x8, #32]  // sel setAlpha:
	str	x8, [sp, #112]
	adrp	x8, #3256320
	ldr	x19, [x8, #1304]  // sel subviews
	nop
	ldr	x24, [x8, #1504]
L108590:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1085a8
	ldr	x0, [sp, #184]
	bl	imp_objc_enumerationMutation
L1085a8:
	ldr	x8, [sp, #200]
	ldr	x22, [x8, x26, lsl #3]
	ldr	x0, [x23, #2648]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1087ec
	mov	x0, x22
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1087ec
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	fcmp	d2, d12
	b.lt	L1087ec
	mov	x0, x22
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	fcmp	d0, d13
	b.pl	L10861c
	ldr	x0, [sp, #136]
	mov	x1, x22
	bl	sub_109310
	tbz	w0, #0, L10866c
	b	L1087ec
L10861c:
	mov	x0, x22
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fcmp	d0, d13
	b.pl	L1087e0
	ldr	x0, [sp, #136]
	mov	x1, x22
	bl	sub_109310
	str	w0, [sp, #104]
	mov	x0, x23
	bl	imp_objc_release
	adrp	x23, #3276800
	ldr	w8, [sp, #104]
	tbnz	w8, #0, L1087ec
L10866c:
	adrp	x10, #3317760
	ldr	w8, [x10, #4032]
	add	w9, w8, #1
	str	w9, [x10, #4032]
	cmp	w8, #3
	b.gt	L10874c
	adrp	x8, #3276800
	ldr	x8, [x8, #2560]
	str	x8, [sp, #104]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	x0, x22
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x22
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	fcvt	d14, s0
	mov	x0, x22
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	cset	w8, ne
	stp	d11, d14, [sp, #16]
	str	d10, [sp, #8]
	str	x25, [sp]
	str	x8, [sp, #32]
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #88]
	adrp	x2, #3067904  // str "like: %@ %.0fpt at alpha %.2f/%.2f, image %d \u2014 restored"
	add	x2, x2, #1536
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L10874c:
	mov	x0, x22
	ldr	x25, [sp, #152]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #128]
	adrp	x2, #3055616  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #120]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3297280
	ldr	x1, [x8, #2640]
	mov	x0, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x23, #3276800
	ldr	x25, [sp, #80]
	b	L1087ec
L1087e0:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x23, #3276800
L1087ec:
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x26, x27
	b.lo	L108590
	add	x2, sp, #192
	add	x3, sp, #256
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L108504
L108848:
	ldr	x19, [sp, #184]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w20, [sp, #60]
	add	w20, w20, #1
	mov	x19, x25
	cmp	w20, #3
	b.ne	L108494
	b	L1088d0
L108874:
	mov	x0, x19
	bl	imp_objc_release
L10887c:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2899968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1088e0
	add	sp, sp, #400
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
L1088cc:
	mov	x25, x19
L1088d0:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x21, [sp, #136]
	b	L10887c
L1088e0:
	bl	imp___stack_chk_fail

// @function 1088e4   
sub_1088e4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1089f0
	adrp	x21, #3297280
	ldr	x1, [x21, #2672]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1089f0
	ldr	x20, [x21, #2672]
	adrp	x8, #3276800
	ldr	x0, [x8, #2576]
	adrp	x8, #3252224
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
	mov	x0, #0
	mov	w1, #35840
	movk	w1, #18310, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2899968
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1409024
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #2988
	nop
	adrp	x9, #2899968
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #32
	add	x1, sp, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x1, #2899968
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L1089f0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 108a0c   
sub_108a0c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3317760
	ldr	x2, [x24, #4000]
	cbz	x2, L108aa8
	cbz	x19, L108ac0
L108a3c:
	mov	w25, #0
	adrp	x8, #3252224
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3256320
	ldr	x21, [x8, #1408]  // sel superview
	cbz	x2, L108a64
L108a54:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L108ac8
L108a64:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w23, #0
	cbz	x22, L108ad0
	cmp	w25, #2
	b.hi	L108ad0
	add	w25, w25, #1
	ldr	x2, [x24, #4000]
	mov	x19, x22
	cbnz	x2, L108a54
	b	L108a64
L108aa8:
	adrp	x0, #3067904  // str "_TtC24TikTokFeedInteractionBiz23PlayInteractionLikeView"
	add	x0, x0, #1312
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x24, #4000]
	cbnz	x19, L108a3c
L108ac0:
	mov	w23, #0
	b	L108ad8
L108ac8:
	mov	w23, #1
	mov	x22, x19
L108ad0:
	mov	x0, x22
	bl	imp_objc_release
L108ad8:
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 108af4   
sub_108af4:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3276800
	ldr	x0, [x24, #2696]
	adrp	x8, #3252224
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L108c6c
	adrp	x8, #2899968
	ldr	x8, [x8, #1032]
	ldr	x0, [x8]
	bl	imp_CGColorSpaceCreateWithName
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #3252224
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	w1, #0
	mov	x3, #0
	bl	imp_CGColorCreateCopyByMatchingToColorSpace
	mov	x20, x0
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	cbz	x20, L108c6c
	mov	x0, x20
	bl	imp_CGColorGetComponents
	mov	x21, x0
	mov	x0, x20
	bl	imp_CGColorGetNumberOfComponents
	mov	x23, x0
	mov	x0, x20
	bl	imp_CGColorGetAlpha
	mov	w22, #0
	cmp	x23, #3
	b.lo	L108c60
	adrp	x8, #1409024
	ldr	d1, [x8, #1912]
	fcmp	d0, d1
	b.lt	L108c60
	stp	xzr, xzr, [sp, #16]
	str	xzr, [sp, #8]
	ldr	x0, [x24, #2696]
	fmov	d2, xzr
	ldp	d0, d1, [x21]
	fmax	d0, d0, d2
	fmov	d3, #1.00000000
	fminnm	d0, d0, d3
	fmax	d1, d1, d2
	fminnm	d1, d1, d3
	ldr	d4, [x21, #16]
	fmax	d2, d4, d2
	fminnm	d2, d2, d3
	adrp	x8, #3256320
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	d0, [sp, #16]
	adrp	x8, #1409024
	ldr	d1, [x8, #1888]
	fcmp	d0, d1
	cset	w8, ge
	ldr	d0, [sp, #8]
	fmov	d1, #0.25000000
	fcmp	d0, d1
	cset	w9, ge
	and	w22, w8, w9
L108c60:
	mov	x0, x20
	bl	imp_CGColorRelease
	b	L108c70
L108c6c:
	mov	w22, #0
L108c70:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret

// @function 108c94   
sub_108c94:
	stp	x26, x25, [sp, #-80]!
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
	adrp	x8, #3256320
	ldr	x22, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3067904  // str "originalTintColor"
	add	x2, x2, #1440
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3276800
	ldr	x0, [x8, #2696]
	adrp	x8, #3252224
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L108d28
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	b	L108d2c
L108d28:
	mov	x21, #0
L108d2c:
	mov	x0, x23
	bl	imp_objc_release
L108d34:
	mov	x0, x21
	bl	sub_108af4
	cbz	w0, L108d4c
L108d40:
	mov	x0, x21
	bl	imp_objc_retain
	b	L108e0c
L108d4c:
	adrp	x8, #3264512
	ldr	x23, [x8, #208]  // sel tintColor
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_108af4
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w25, L108d94
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L108e08
L108d94:
	adrp	x2, #3067904  // str "iconTintColor"
	add	x2, x2, #1472
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3276800
	ldr	x0, [x8, #2696]
	adrp	x8, #3252224
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L108dec
	mov	x0, x22
	bl	sub_108af4
	tbnz	w0, #0, L108e10
L108dec:
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x21, L108d40
L108df8:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
L108e08:
	bl	imp_objc_retainAutoreleasedReturnValue
L108e0c:
	mov	x22, x0
L108e10:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L108e74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	cbnz	x21, L108d40
	b	L108df8
	cmp	w1, #1
	b.ne	L108e74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #0
	b	L108d34
L108e74:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 108e7c   
sub_108e7c:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x8, x1
	mov	x19, x0
	adrp	x9, #2899968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #24]
	adrp	x9, #3256320
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, #32]
	ldp	d2, d3, [x19, #48]
	cbz	x0, L108ee0
	adrp	x8, #3256320
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	b	L108f50
L108ee0:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	sub_108fe4
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_CGContextAddPath
	adrp	x8, #3276800
	ldr	x0, [x8, #2696]
	adrp	x8, #3252224
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	imp_CGContextSetFillColorWithColor
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_CGContextFillPath
	mov	x0, x21
	bl	imp_CGPathRelease
L108f50:
	mov	x0, x20
	mov	w1, #18
	bl	imp_CGContextSetBlendMode
	adrp	x8, #1409024
	nop
	ldr	q0, [x8, #2224]
	str	q0, [sp]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	ldr	x1, [x19, #40]
	mov	x2, sp
	bl	imp_CGGradientCreateWithColors
	mov	x22, x0
	ldp	d2, d3, [x19, #48]
	adrp	x8, #2899968
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	x0, x20
	mov	x1, x22
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x22
	bl	imp_CGGradientRelease
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	ldr	x8, [sp, #24]
	adrp	x9, #2899968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L108fe0
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
L108fe0:
	bl	imp___stack_chk_fail

// @function 108fe4   
sub_108fe4:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	sub	sp, sp, #2816
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v0.16b
	adrp	x8, #2895872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	fcmp	d2, d3
	fcsel	d0, d2, d3, mi
	mov	x8, #4629981891913580544
	fmov	d1, x8
	fdiv	d0, d0, d1
	str	q0, [sp, #224]
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	bl	imp_CGRectGetMidX
	str	q0, [sp, #208]
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidY
	mov	x19, #0
	ldr	q2, [sp, #224]
	fadd	d1, d2, d2
	dup	v4.2d, v2.d[0]
	ldr	q2, [sp, #208]
	dup	v2.2d, v2.d[0]
	stp	q2, q4, [sp, #128]
	fsub	d0, d0, d1
	dup	v1.2d, v0.d[0]
	mov	x8, #4639833516098453504
	dup	v0.2d, x8
	stp	q0, q1, [sp, #96]
	mov	x8, #11544
	movk	x8, #21572, lsl #16
	movk	x8, #8699, lsl #32
	movk	x8, #16393, lsl #48
	dup	v0.2d, x8
	str	q0, [sp, #80]
	adrp	x8, #1781760
	ldr	d8, [x8, #1544]
	fmov	v1.2d, #16.00000000
	fmov	v0.2d, #13.00000000
	stp	q0, q1, [sp, #48]
	fmov	v1.2d, #-5.00000000
	fmov	v0.2d, #3.00000000
	stp	q0, q1, [sp, #16]
	fmov	v0.2d, #4.00000000
	str	q0, [sp]
	add	x20, sp, #248
	movi	v9.2s, #2
L1090d4:
	sshll	v0.2d, v8.2s, #0
	scvtf	v0.2d, v0.2d
	ldr	q1, [sp, #96]
	fdiv	v0.2d, v0.2d, v1.2d
	fadd	v0.2d, v0.2d, v0.2d
	ldr	q1, [sp, #80]
	fmul	v0.2d, v0.2d, v1.2d
	str	q0, [sp, #224]
	mov	d0, v0.d[1]
	bl	imp___sincos_stret
	stp	q1, q0, [sp, #192]
	ldr	q0, [sp, #224]
	bl	imp___sincos_stret
	ldr	q2, [sp, #208]
	mov	v0.d[1], v2.d[0]
	ldr	q2, [sp, #64]
	fmul	v2.2d, v0.2d, v2.2d
	fmul	v2.2d, v0.2d, v2.2d
	fmul	v3.2d, v0.2d, v2.2d
	ldr	q0, [sp, #192]
	mov	v1.d[1], v0.d[0]
	ldr	q0, [sp, #48]
	fmul	v0.2d, v1.2d, v0.2d
	stp	q0, q3, [sp, #192]
	ldr	q0, [sp, #224]
	fadd	v0.2d, v0.2d, v0.2d
	str	q0, [sp, #160]
	mov	d0, v0.d[1]
	bl	imp_cos
	str	q0, [sp, #176]
	ldr	q0, [sp, #160]
	bl	imp_cos
	ldr	q1, [sp, #176]
	mov	v0.d[1], v1.d[0]
	ldr	q1, [sp, #32]
	fmul	v0.2d, v0.2d, v1.2d
	ldr	q1, [sp, #192]
	fadd	v0.2d, v1.2d, v0.2d
	str	q0, [sp, #192]
	ldr	q0, [sp, #16]
	ldr	q1, [sp, #224]
	fmul	v0.2d, v1.2d, v0.2d
	str	q0, [sp, #160]
	mov	d0, v0.d[1]
	bl	imp_cos
	str	q0, [sp, #176]
	ldr	q0, [sp, #160]
	bl	imp_cos
	ldr	q1, [sp, #176]
	mov	v0.d[1], v1.d[0]
	fadd	v0.2d, v0.2d, v0.2d
	ldr	q1, [sp, #192]
	fsub	v2.2d, v1.2d, v0.2d
	ldr	q0, [sp]
	ldr	q1, [sp, #224]
	fmul	v0.2d, v1.2d, v0.2d
	stp	q0, q2, [sp, #176]
	mov	d0, v0.d[1]
	bl	imp_cos
	str	q0, [sp, #224]
	ldr	q0, [sp, #176]
	bl	imp_cos
	ldr	q1, [sp, #224]
	mov	v0.d[1], v1.d[0]
	ldr	q1, [sp, #192]
	fsub	v0.2d, v1.2d, v0.2d
	ldp	q2, q3, [sp, #128]
	ldr	q1, [sp, #208]
	fmul	v1.2d, v3.2d, v1.2d
	fadd	v1.2d, v2.2d, v1.2d
	fmul	v0.2d, v3.2d, v0.2d
	ldr	q3, [sp, #112]
	fsub	v2.2d, v3.2d, v0.2d
	add	x8, x20, x19
	st2	{ v1.2d, v2.2d }, [x8]
	add	v8.2s, v8.2s, v9.2s
	add	x19, x19, #32
	cmp	x19, #2560
	b.ne	L1090d4
	add	x0, sp, #248
	bl	sub_109250
	ldur	x8, [x29, #-72]
	adrp	x9, #2895872
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10924c
	add	sp, sp, #2816
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	ret
L10924c:
	bl	imp___stack_chk_fail

// @function 109250   
sub_109250:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	bl	imp_CGPathCreateMutable
	mov	x19, x0
	ldr	d0, [x20, #2544]
	ldr	d1, [x20]
	fadd	d0, d0, d1
	fmov	d8, #0.50000000
	fmul	d0, d0, d8
	ldr	d1, [x20, #2552]
	mov	x21, x20
	ldr	d2, [x21, #8]!
	fadd	d1, d1, d2
	fmul	d1, d1, d8
	mov	x1, #0
	bl	imp_CGPathMoveToPoint
	mov	x8, #0
L1092a4:
	ldp	d0, d1, [x21, #-8]
	add	x22, x8, #1
	add	w9, w8, #97
	cmp	x8, #159
	csel	w8, w22, w9, lo
	and	w8, w8, #0xff
	add	x8, x20, w8, uxtw #4
	ldp	d2, d3, [x8]
	fadd	d2, d0, d2
	fmul	d2, d2, d8
	fadd	d3, d1, d3
	fmul	d3, d3, d8
	mov	x0, x19
	mov	x1, #0
	bl	imp_CGPathAddQuadCurveToPoint
	add	x21, x21, #16
	mov	x8, x22
	cmp	x22, #160
	b.ne	L1092a4
	mov	x0, x19
	bl	imp_CGPathCloseSubpath
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 109310   
sub_109310:
	stp	d9, d8, [sp, #-112]!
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
	adrp	x8, #3293184
	ldr	x1, [x8, #2664]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L109374
	mov	w27, #1
	b	L109504
L109374:
	adrp	x8, #3293184
	ldr	x1, [x8, #2656]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1094d0
	adrp	x8, #3252224
	ldr	x24, [x8, #1408]  // sel superview
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1094f0
	mov	x0, x21
	mov	x1, x24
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
	cmp	x23, x0
	b.ne	L1094d8
	adrp	x8, #3252224
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1094d8
	adrp	x8, #3252224
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #1404928
	ldr	d1, [x8, #1856]
	fcmp	d0, d1
	b.le	L1094d8
	adrp	x8, #3248128
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2528]  // sel contents
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L109538
	adrp	x8, #3248128
	ldr	x27, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fcmp	d2, d0
	b.lt	L109538
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	fabd	d0, d8, d2
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.pl	L109538
	adrp	x8, #3293184
	ldr	x1, [x8, #2640]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w27, ne
	bl	imp_objc_release
	b	L10953c
L1094d0:
	mov	w27, #0
	b	L1094fc
L1094d8:
	mov	w27, #0
L1094dc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L1094f4
L1094f0:
	mov	w27, #0
L1094f4:
	mov	x0, x22
	bl	imp_objc_release
L1094fc:
	mov	x0, x21
	bl	imp_objc_release
L109504:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L109538:
	mov	w27, #0
L10953c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L1094dc

// @function 109550   
sub_109550:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #512
	adrp	x8, #2895872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L109914
	adrp	x8, #3293184
	ldr	x1, [x8, #2672]
	mov	x19, x0
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3252224
	ldr	x1, [x8, #1280]  // sel window
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1098dc
	adrp	x8, #3293184
	ldr	x1, [x8, #2664]
	ldr	x0, [sp, #40]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	cbnz	x20, L109914
	adrp	x8, #3293184
	ldr	x1, [x8, #2656]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, #1404928
	str	x21, [sp, #16]
	cbz	x0, L10966c
	adrp	x8, #3252224
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	d1, [x22, #1856]
	fcmp	d0, d1
	b.le	L10966c
	adrp	x8, #3252224
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L109958
L10966c:
	mov	x0, x19
	bl	imp_objc_release
L109674:
	adrp	x19, #3272704
	ldr	x0, [x19, #2784]
	adrp	x8, #3248128
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	ldr	x0, [x19, #2784]
	adrp	x8, #3252224
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	ldr	x2, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w23, #0
	adrp	x8, #3248128
	ldr	x21, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #2776]
	str	x8, [sp, #48]
	fmov	d9, #12.00000000
	ldr	d10, [x22, #1856]
	str	x21, [sp, #8]
L1096d8:
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1099a8
	ldr	x0, [x19, #2784]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	str	w23, [sp, #36]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #176
	sub	x3, x29, #256
	str	x0, [sp, #104]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x19
	cbz	x0, L1098a8
	ldr	x8, [sp, #192]
	ldr	x25, [x8]
L109740:
	mov	x22, #0
	adrp	x8, #3248128
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #3252224
	ldr	x9, [x8, #1464]  // sel isHidden
	adrp	x8, #3248128
	ldr	x8, [x8, #3592]  // sel image
	stp	x8, x9, [sp, #88]
	adrp	x8, #3248128
	ldr	x9, [x8, #3008]  // sel bounds
	adrp	x8, #3252224
	ldr	x8, [x8, #1472]  // sel alpha
	stp	x8, x9, [sp, #72]
	adrp	x8, #3248128
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #64]
	adrp	x8, #3252224
	ldr	x21, [x8, #1304]  // sel subviews
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	nop
	ldr	x19, [x8, #1504]
L1097a0:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1097b8
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L1097b8:
	ldr	x8, [sp, #184]
	ldr	x23, [x8, x22, lsl #3]
	adrp	x8, #3272704
	ldr	x0, [x8, #2648]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L109850
	mov	x0, x23
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L109850
	mov	x0, x23
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L109850
	mov	x24, x0
	mov	x0, x23
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d8, d9
	b.lt	L109850
	mov	x0, x23
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.gt	L1098e4
	ldp	x0, x1, [sp, #56]
	mov	x2, x23
	bl	imp_objc_msgSend
L109850:
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	L1097a0
	add	x2, sp, #176
	sub	x3, x29, #256
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L109740
L1098a8:
	ldr	x19, [sp, #104]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w23, [sp, #36]
	add	w23, w23, #1
	cmp	w23, #3
	mov	x0, x20
	adrp	x19, #3272704
	ldr	x21, [sp, #8]
	b.ne	L1096d8
	b	L1099ac
L1098dc:
	mov	x0, x19
	b	L10990c
L1098e4:
	ldr	x27, [sp, #104]
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1098f8:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
L109908:
	ldr	x0, [sp, #16]
L10990c:
	bl	imp_objc_release
L109910:
	ldr	x0, [sp, #40]
L109914:
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2895872
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L109b20
	add	sp, sp, #512
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L109958:
	adrp	x8, #3248128
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2528]  // sel contents
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x21, L109908
	b	L109674
L1099a8:
	mov	x0, x20
L1099ac:
	mov	x27, x0
	ldr	x0, [sp, #56]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1098f8
	adrp	x8, #3313664
	ldr	w9, [x8, #4036]
	add	w10, w9, #1
	str	w10, [x8, #4036]
	cmp	w9, #3
	b.gt	L109a44
	adrp	x8, #3272704
	ldr	x19, [x8, #2560]
	adrp	x8, #3248128
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3063808  // str "like: heart was invisible (%@) \u2014 restored"
	add	x2, x2, #1568
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L109a44:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #112
	add	x3, sp, #240
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L109b04
	ldr	x8, [sp, #128]
	ldr	x22, [x8]
	adrp	x23, #3252224
	fmov	d8, #1.00000000
	adrp	x24, #3293184
L109a88:
	mov	x25, #0
	ldr	x20, [x23, #32]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L109a98:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L109ab0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L109ab0:
	ldr	x8, [sp, #120]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x1, [x24, #2640]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L109a98
	add	x2, sp, #112
	add	x3, sp, #240
	mov	x0, x19
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L109a88
L109b04:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	sub_1074b4
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	b	L1098f8
L109b20:
	bl	imp___stack_chk_fail
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
	b	L109b50
L109b50:
	cmp	w1, #1
	b.ne	L109b64
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L109910
L109b64:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 109b6c   
sub_109b6c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_1069e8
	cbz	w0, L109ba4
	mov	x0, x19
	bl	sub_109bc8
	tbz	w0, #0, L109ba4
	bl	sub_109d6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L109bac
L109ba4:
	mov	x0, x19
	bl	imp_objc_retain
L109bac:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 109bc8   
sub_109bc8:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3272704
	ldr	x0, [x22, #2696]
	adrp	x8, #3248128
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L109d38
	adrp	x8, #2895872
	ldr	x8, [x8, #1032]
	ldr	x0, [x8]
	bl	imp_CGColorSpaceCreateWithName
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #3248128
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	w1, #0
	mov	x3, #0
	bl	imp_CGColorCreateCopyByMatchingToColorSpace
	mov	x20, x0
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	cbz	x20, L109d38
	mov	x0, x20
	bl	imp_CGColorGetComponents
	mov	x21, x0
	mov	x0, x20
	bl	imp_CGColorGetNumberOfComponents
	cmp	x0, #3
	b.lo	L109d40
	stp	xzr, xzr, [sp, #16]
	str	xzr, [sp, #8]
	ldr	x0, [x22, #2696]
	fmov	d2, xzr
	ldp	d0, d1, [x21]
	fmax	d0, d0, d2
	fmov	d3, #1.00000000
	fminnm	d0, d0, d3
	fmax	d1, d1, d2
	fminnm	d1, d1, d3
	ldr	d4, [x21, #16]
	fmax	d2, d4, d2
	fminnm	d2, d2, d3
	adrp	x8, #3252224
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #0
	ldr	d1, [sp, #16]
	adrp	x8, #1404928
	ldr	d0, [x8, #1656]
	fcmp	d1, d0
	b.lt	L109d44
	ldr	d1, [sp, #8]
	fcmp	d1, d0
	b.lt	L109d44
	ldr	d0, [sp, #24]
	adrp	x8, #1404928
	ldr	d1, [x8, #1672]
	fcmp	d0, d1
	cset	w8, ge
	adrp	x9, #1404928
	ldr	d1, [x9, #2960]
	fcmp	d0, d1
	cset	w9, ls
	orr	w21, w8, w9
	b	L109d44
L109d38:
	mov	w21, #0
	b	L109d4c
L109d40:
	mov	w21, #0
L109d44:
	mov	x0, x20
	bl	imp_CGColorRelease
L109d4c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 109d6c   
sub_109d6c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3272704
	ldr	x19, [x8, #2696]
	bl	sub_106fd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 109df0   
sub_109df0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L109e34
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_108398
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L109e34:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 109e50   
sub_109e50:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #2895872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L10a4b0
	tbnz	w20, #31, L10a4b0
	adrp	x8, #3260416
	ldr	x21, [x8, #2496]  // sel delegate
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x28, #3272704
	ldr	x0, [x28, #2648]
	adrp	x8, #3248128
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3248128
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x27, #3248128
	cbz	w25, L109fd8
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [x27, #3008]
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #3264512
	ldr	x1, [x8, #552]  // sel renderingMode
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L109f68
	adrp	x8, #3264512
	ldr	x1, [x8, #560]  // sel isSymbolImage
	mov	x0, x25
	bl	imp_objc_msgSend
	cbz	w0, L10a260
L109f68:
	adrp	x8, #3260416
	ldr	x1, [x8, #208]  // sel tintColor
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_109bc8
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L109fc4
	bl	sub_109d6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
L109fc0:
	bl	imp_objc_release
L109fc4:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x27, #3248128
L109fd8:
	adrp	x8, #3272704
	ldr	x0, [x8, #3376]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L10a144
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3252224
	ldr	x25, [x8, #1424]  // sel fillColor
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L10a0a0
	adrp	x8, #3268608
	ldr	x26, [x8, #2696]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_109bc8
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L10a0a0
	bl	sub_109d6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #824]  // sel setFillColor:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L10a0a0:
	adrp	x8, #3256320
	ldr	x25, [x8, #2536]  // sel strokeColor
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L10a13c
	adrp	x8, #3268608
	ldr	x26, [x8, #2696]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_109bc8
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L10a13c
	bl	sub_109d6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L10a13c:
	mov	x0, x24
	bl	imp_objc_release
L10a144:
	adrp	x8, #3256320
	ldr	x1, [x8, #2528]  // sel contents
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x27, #3008]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x24, L10a3d4
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x28, #2648]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L10a3cc
	mov	x0, x24
	bl	imp_CFGetTypeID
	mov	x22, x0
	bl	imp_CGImageGetTypeID
	adrp	x8, #1404928
	ldr	d0, [x8, #96]
	fcmp	d8, d0
	b.hi	L10a3cc
	fmov	d0, #12.00000000
	fcmp	d8, d0
	b.lt	L10a3cc
	cmp	x22, x0
	b.ne	L10a3cc
	adrp	x25, #3289088
	ldr	x1, [x25, #2680]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x24
	b.eq	L10a3c4
	mov	x22, x0
	mov	x0, x24
	bl	sub_106b28
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L10a3d4
	mov	x0, x24
	bl	sub_106e48
	cbz	x0, L10a3d4
	mov	x21, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #2144]  // sel setContents:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x1, [x25, #2680]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L10a3cc
L10a260:
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	adrp	x8, #3248128
	ldr	x26, [x8, #2136]  // sel CGImage
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #1404928
	ldr	d0, [x8, #96]
	fcmp	d8, d0
	b.hi	L109fc4
	fmov	d0, #12.00000000
	fcmp	d8, d0
	b.lt	L109fc4
	cbz	x0, L109fc4
	adrp	x8, #3289088
	ldr	x1, [x8, #2680]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x27
	b.eq	L10a4f4
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	str	x0, [sp, #8]
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	sub_106b28
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x28, #3268608
	cbz	w27, L109fc4
	ldr	x0, [sp, #8]
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	sub_106e48
	cbz	x0, L109fc4
	mov	x26, x0
	adrp	x8, #3268608
	ldr	x28, [x8, #2664]
	adrp	x8, #3248128
	ldr	x1, [x8, #1968]  // sel scale
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3260416
	ldr	x1, [x8, #1136]  // sel imageOrientation
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #3260416
	ldr	x1, [x8, #408]  // sel imageWithCGImage:scale:orientation:
	mov	x0, x28
	mov	x2, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3256320
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_CGImageRelease
	adrp	x8, #3244032
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #3289088
	ldr	x1, [x8, #2680]
	mov	x0, x24
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x28
	adrp	x28, #3268608
	b	L109fc0
L10a3c4:
	mov	x0, x24
	bl	imp_objc_release
L10a3cc:
	mov	x0, x21
	bl	imp_objc_release
L10a3d4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3248128
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3244032
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10a4a0
	mov	x23, x0
	ldr	x8, [sp, #32]
	ldr	x25, [x8]
	sub	w20, w20, #1
L10a448:
	mov	x26, #0
L10a44c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L10a464
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L10a464:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x20
	bl	sub_109e50
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L10a44c
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L10a448
L10a4a0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L10a4b0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2891776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10a504
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L10a4f4:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x28, #3268608
	b	L109fc4
L10a504:
	bl	imp___stack_chk_fail

// @function 10a508   
sub_10a508:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	mov	x19, x1
	adrp	x8, #2891776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x21, #3272704
	ldr	x0, [x21, #80]
	adrp	x8, #3260416
	ldr	x19, [x8, #1216]  // sel weakObjectsPointerArray
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #80]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3244032
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x26, #3260416
	cbz	x0, L10a634
	mov	x24, x0
	ldr	x8, [sp, #128]
	ldr	x27, [x8]
L10a5d4:
	mov	x28, #0
	ldr	x25, [x26, #1224]
L10a5dc:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L10a5f4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L10a5f4:
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L10a5dc
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L10a5d4
L10a634:
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10a6d8
	mov	x24, x0
	ldr	x8, [sp, #64]
	ldr	x27, [x8]
L10a678:
	mov	x28, #0
	ldr	x25, [x26, #1224]
L10a680:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L10a698
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L10a698:
	ldr	x8, [sp, #56]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L10a680
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x23
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L10a678
L10a6d8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #4096
	movk	w1, #24414, lsl #16
	bl	imp_dispatch_time
	mov	x22, x0
	adrp	x8, #2891776
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1400832
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #8548
	nop
	adrp	x9, #2891776
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	stp	x20, x21, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x1, #2891776
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x22
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2891776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10a7b8
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L10a7b8:
	bl	imp___stack_chk_fail

// @function 10a7bc   
sub_10a7bc:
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
	sub	sp, sp, #1696
	mov	x20, x0
	adrp	x8, #2891776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	adrp	x8, #3248128
	ldr	x19, [x8, #1280]  // sel window
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x24, L10c1e0
	cbz	x27, L10c1e0
	stp	x19, x24, [sp, #88]
	str	x27, [sp, #128]
	str	x20, [sp, #104]
	ldp	x19, x20, [x20, #32]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #176]
	adrp	x8, #2891776
	ldr	x8, [x8, #160]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
	movi	v0.16b, #0
	str	q0, [sp, #1552]
	str	q0, [sp, #1568]
	str	q0, [sp, #1584]
	str	q0, [sp, #1600]
	adrp	x8, #3244032
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #1552
	add	x3, sp, #1296
	mov	x0, x28
	str	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #1695744
	str	x28, [sp, #184]
	cbz	x0, L10aa54
	mov	x19, x0
	ldr	x8, [sp, #1568]
	ldr	x26, [x8]
	ldr	d12, [x9, #1840]
L10a8c4:
	mov	x24, #0
	adrp	x8, #3248128
	ldr	x20, [x8, #1408]  // sel superview
	nop
	ldr	x23, [x8, #1464]
	adrp	x8, #3244032
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #3252224
	ldr	x8, [x8, #1384]  // sel presentationLayer
	stp	x8, x9, [sp, #208]
	adrp	x8, #3256320
	ldr	x9, [x8, #2504]  // sel opacity
	adrp	x8, #3248128
	ldr	x8, [x8, #160]  // sel frame
	stp	x8, x9, [sp, #192]
L10a900:
	ldr	x8, [sp, #1568]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L10a918
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L10a918:
	ldr	x8, [sp, #1560]
	ldr	x21, [x8, x24, lsl #3]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, x27
	b.ne	L10aa20
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w25, #0, L10aa28
	mov	x0, x21
	ldr	x22, [sp, #216]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L10a99c
	mov	x0, x25
	bl	imp_objc_retain
	b	L10a9b0
L10a99c:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L10a9b0:
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fcmp	d0, d12
	b.le	L10aa1c
	mov	x0, x22
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectUnion
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
L10aa1c:
	ldr	x28, [sp, #184]
L10aa20:
	mov	x0, x22
	bl	imp_objc_release
L10aa28:
	add	x24, x24, #1
	cmp	x24, x19
	b.lo	L10a900
	add	x2, sp, #1552
	add	x3, sp, #1296
	mov	x0, x28
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L10a8c4
L10aa54:
	movi	v0.16b, #0
	str	q0, [sp, #1472]
	str	q0, [sp, #1456]
	str	q0, [sp, #1440]
	str	q0, [sp, #1424]
	ldr	x0, [sp, #176]
	bl	imp_objc_retain
	add	x2, sp, #1424
	add	x3, sp, #1168
	str	x0, [sp, #216]
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10ac28
	mov	x19, x0
	ldr	x8, [sp, #1440]
	ldr	x22, [x8]
	adrp	x8, #1695744
	ldr	d12, [x8, #1840]
L10aaa0:
	mov	x24, #0
	adrp	x8, #3252224
	ldr	x20, [x8, #208]  // sel superlayer
	adrp	x8, #3244032
	ldr	x23, [x8, #2984]  // sel layer
	adrp	x8, #3248128
	ldr	x9, [x8, #1464]  // sel isHidden
	adrp	x8, #3252224
	ldr	x8, [x8, #1384]  // sel presentationLayer
	stp	x8, x9, [sp, #200]
	adrp	x8, #3256320
	ldr	x8, [x8, #2504]  // sel opacity
	str	x8, [sp, #192]
	adrp	x8, #3248128
	ldr	x8, [x8, #160]  // sel frame
	str	x8, [sp, #176]
L10aae0:
	ldr	x8, [sp, #1440]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L10aaf8
	ldr	x0, [sp, #216]
	bl	imp_objc_enumerationMutation
L10aaf8:
	ldr	x8, [sp, #1432]
	ldr	x21, [x8, x24, lsl #3]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x28, x0
	b.eq	L10ab58
	mov	x0, x25
	bl	imp_objc_release
L10ab40:
	mov	x0, x28
	bl	imp_objc_release
L10ab48:
	add	x24, x24, #1
	cmp	x24, x19
	b.lo	L10aae0
	b	L10ac08
L10ab58:
	mov	x0, x21
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	tbnz	w26, #0, L10ab48
	mov	x0, x21
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x0, x21, x0, eq
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fcmp	d0, d12
	b.le	L10ab40
	mov	x0, x28
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectUnion
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	b	L10ab40
L10ac08:
	add	x2, sp, #1424
	add	x3, sp, #1168
	ldr	x0, [sp, #216]
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L10aaa0
L10ac28:
	ldr	x19, [sp, #216]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIsNull
	fmov	d0, #4.00000000
	fcmp	d10, d0
	b.mi	L10b43c
	cbnz	w0, L10b43c
	adrp	x8, #3248128
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x27
	str	x1, [sp, #112]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	ldr	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v15.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3268608
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	adrp	x8, #3244032
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3244032
	ldr	x1, [x8, #2984]  // sel layer
	str	x19, [sp, #120]
	mov	x0, x19
	str	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #240]  // sel setZPosition:
	adrp	x8, #1695744
	ldr	d0, [x8, #1848]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #400]
	ldr	x8, [sp, #104]
	ldr	x0, [x8, #32]
	bl	imp_objc_retain
	mov	x28, x0
	add	x2, sp, #400
	add	x3, sp, #1040
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10b474
	mov	x24, x0
	str	xzr, [sp, #176]
	ldr	x8, [sp, #416]
	ldr	x25, [x8]
	fneg	d8, d14
	fneg	d12, d15
	adrp	x8, #1695744
	ldr	d9, [x8, #1840]
	str	x28, [sp, #192]
L10ad7c:
	mov	x20, #0
	adrp	x8, #3248128
	ldr	x26, [x8, #1408]  // sel superview
	nop
	ldr	x23, [x8, #1464]
	adrp	x8, #3252224
	ldr	x9, [x8, #1384]  // sel presentationLayer
	adrp	x8, #3256320
	ldr	x8, [x8, #2504]  // sel opacity
	stp	x9, x8, [sp, #208]
	adrp	x8, #3260416
	ldr	x8, [x8, #1208]  // sel snapshotViewAfterScreenUpdates:
	str	x8, [sp, #184]
	adrp	x8, #3248128
	ldr	x9, [x8, #160]  // sel frame
	adrp	x8, #3244032
	ldr	x8, [x8, #3120]  // sel setFrame:
	stp	x8, x9, [sp, #144]
	adrp	x8, #3248128
	ldr	x8, [x8, #32]  // sel setAlpha:
	str	x8, [sp, #136]
	adrp	x8, #3244032
	ldr	x8, [x8, #3032]  // sel addSubview:
	str	x8, [sp, #160]
L10addc:
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L10adf4
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L10adf4:
	ldr	x8, [sp, #408]
	ldr	x22, [x8, x20, lsl #3]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, x27
	b.eq	L10ae34
L10ae1c:
	mov	x0, x19
	bl	imp_objc_release
L10ae24:
	add	x20, x20, #1
	cmp	x20, x24
	b.lo	L10addc
	b	L10af8c
L10ae34:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w21, #0, L10ae24
	mov	x28, x23
	mov	x0, x22
	ldr	x19, [sp, #200]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L10ae98
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	b	L10aeb8
L10ae98:
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
L10aeb8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fcmp	d0, d9
	b.ls	L10af80
	mov	x0, x22
	ldr	x1, [sp, #184]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x23, x28
	cbz	x0, L10af70
	mov	x0, x19
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #112]
	ldr	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v12.16b
	bl	imp_CGRectOffset
	mov	x0, x22
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	fcvt	d0, s0
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #160]
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x8, [sp, #176]
	add	x8, x8, #1
	str	x8, [sp, #176]
L10af70:
	ldr	x28, [sp, #192]
	mov	x0, x22
	bl	imp_objc_release
	b	L10ae1c
L10af80:
	mov	x23, x28
	ldr	x28, [sp, #192]
	b	L10ae1c
L10af8c:
	add	x2, sp, #400
	add	x3, sp, #1040
	mov	x0, x28
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L10ad7c
	mov	x0, x28
	bl	imp_objc_release
	ldr	x8, [sp, #176]
	cbz	x8, L10b47c
	ldp	x2, x25, [sp, #120]
	mov	x0, x25
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	ldr	x8, [sp, #104]
	ldr	x0, [x8, #32]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #336
	add	x3, sp, #912
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x22, #3244032
	cbz	x0, L10b070
	mov	x20, x0
	ldr	x8, [sp, #352]
	ldr	x23, [x8]
L10b010:
	mov	x24, #0
	ldr	x21, [x22, #3160]
L10b018:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L10b030
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L10b030:
	ldr	x8, [sp, #344]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x20
	b.lo	L10b018
	add	x2, sp, #336
	add	x3, sp, #912
	mov	x0, x19
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L10b010
L10b070:
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	ldr	x8, [sp, #104]
	ldr	x0, [x8, #40]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #272
	add	x3, sp, #784
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10b118
	mov	x20, x0
	ldr	x8, [sp, #288]
	ldr	x23, [x8]
L10b0b8:
	mov	x24, #0
	ldr	x21, [x22, #3160]
L10b0c0:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L10b0d8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L10b0d8:
	ldr	x8, [sp, #280]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x20
	b.lo	L10b0c0
	add	x2, sp, #272
	add	x3, sp, #784
	mov	x0, x19
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L10b0b8
L10b118:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #104]
	ldp	x0, x1, [x8, #32]
	bl	sub_10a508
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	str	d0, [sp, #152]
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	str	d0, [sp, #144]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x25, #3305472
	ldr	x8, [x25, #4064]
	adrp	x21, #3244032
	adrp	x19, #3264512
	str	d10, [sp, #136]
	str	d11, [sp, #104]
	str	x0, [sp, #192]
	cbnz	x8, L10b19c
	adrp	x0, #3055616  // str "AWEFeedVideoButton"
	add	x0, x0, #1184
	bl	imp_NSClassFromString
	str	x0, [x25, #4064]
	cbz	x0, L10b9e8
L10b19c:
	ldr	x0, [x19, #2784]
	adrp	x8, #3244032
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3239936
	ldr	x28, [x8, #3520]  // sel count
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L10b4b4
	str	xzr, [sp, #80]
	mov	w20, #0
	adrp	x8, #3239936
	ldr	x27, [x8, #3560]  // sel firstObject
	adrp	x8, #3244032
	ldr	x26, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x19, [x8, #1464]
	nop
	ldr	x9, [x8, #1472]
	adrp	x8, #3239936
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	stp	x8, x9, [sp, #208]
	ldr	x8, [x21, #1304]
	str	x8, [sp, #184]
	adrp	x8, #3244032
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #160]
	mov	x8, #9218868437227405311
	str	x8, [sp, #56]
	adrp	x8, #1396736
	ldr	d10, [x8, #1648]
	nop
	ldr	d0, [x8, #1880]
	str	d0, [sp, #48]
	adrp	x8, #1773568
	ldr	d0, [x8, #1552]
	str	d0, [sp, #40]
	adrp	x8, #3239936
	ldr	x21, [x8, #3008]  // sel bounds
	adrp	x8, #1396736
	ldr	d0, [x8, #1912]
	str	d0, [sp, #32]
L10b254:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L10b414
	mov	x0, x22
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L10b414
	ldr	x2, [x25, #4064]
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cbz	w0, L10b3e0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	mov	x0, x22
	bl	sub_107324
	cbz	w0, L10b414
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectIntersectsRect
	cbz	w0, L10b414
	mov	v11.16b, v15.16b
	mov	v15.16b, v14.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidY
	ldr	d1, [sp, #144]
	fabd	d0, d0, d1
	ldr	d1, [sp, #48]
	fmul	d14, d0, d1
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidX
	ldr	d1, [sp, #152]
	fabd	d0, d0, d1
	ldr	d1, [sp, #32]
	fmul	d0, d0, d1
	fadd	d14, d14, d0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v12.16b
	mov	v7.16b, v13.16b
	bl	imp_CGRectContainsRect
	cmp	w0, #0
	ldr	d0, [sp, #40]
	fmov	d1, xzr
	fcsel	d0, d1, d0, ne
	fadd	d8, d0, d14
	ldr	d0, [sp, #56]
	fcmp	d8, d0
	b.pl	L10b3d4
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	str	d8, [sp, #56]
	str	x23, [sp, #80]
	ldr	x23, [sp, #192]
L10b3d4:
	mov	v14.16b, v15.16b
	mov	v15.16b, v11.16b
	b	L10b414
L10b3e0:
	mov	x0, x22
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	ldr	x1, [sp, #160]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x23, [sp, #192]
	bl	imp_objc_release
L10b414:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	w20, #3998
	b.hi	L10b4b8
	add	w20, w20, #1
	cbnz	x0, L10b254
	b	L10b4b8
L10b43c:
	adrp	x8, #3305472
	ldr	w8, [x8, #4056]
	cmp	w8, #5
	ldr	x24, [sp, #96]
	ldr	x27, [sp, #128]
	b.gt	L10c1e0
	adrp	x8, #3264512
	ldr	x0, [x8, #2560]
	adrp	x8, #3239936
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3055616  // str "like fly: TikTok's heart already gone \u2014 it plays on"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	b	L10c1e0
L10b474:
	mov	x0, x28
	bl	imp_objc_release
L10b47c:
	adrp	x8, #3305472
	ldr	w8, [x8, #4056]
	cmp	w8, #5
	ldr	x24, [sp, #96]
	ldr	x27, [sp, #128]
	b.gt	L10c1d8
	adrp	x8, #3264512
	ldr	x0, [x8, #2560]
	adrp	x8, #3239936
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3055616  // str "like fly: no copy of TikTok's heart \u2014 it plays on"
	add	x2, x2, #1696
	bl	imp_objc_msgSend
	b	L10c1d8
L10b4b4:
	str	xzr, [sp, #80]
L10b4b8:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x21, #3244032
	ldr	x19, [sp, #80]
L10b4c8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #208]
	cbz	x0, L10b9e0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #688]
	stp	q0, q0, [sp, #656]
	ldr	x22, [x21, #1304]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #656
	add	x3, sp, #1296
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #3239936
	cbz	x0, L10b6c8
	ldr	x8, [sp, #672]
	ldr	x24, [x8]
	adrp	x19, #3055616  // str "CLDLikeOverlayView"
	add	x19, x19, #1856
	adrp	x8, #1396736
	ldr	d9, [x8, #1856]
	str	x21, [sp, #184]
	str	x22, [sp, #160]
	str	x24, [sp, #56]
L10b54c:
	mov	x26, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #80]
L10b55c:
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L10b574
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L10b574:
	ldr	x8, [sp, #664]
	str	x26, [sp, #216]
	ldr	x0, [x8, x26, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #624]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #592
	add	x3, sp, #1168
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10b684
	ldr	x8, [sp, #608]
	ldr	x26, [x8]
L10b5c0:
	mov	x27, #0
	ldr	x21, [x25, #2928]
	adrp	x8, #3239936
	ldr	x22, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #3244032
	ldr	x23, [x8, #1472]  // sel alpha
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L10b5e0:
	ldr	x8, [sp, #608]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L10b5f8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L10b5f8:
	ldr	x8, [sp, #600]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L10b650
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d8, d9
	b.le	L10b658
	b	L10b9c0
L10b650:
	mov	x0, x25
	bl	imp_objc_release
L10b658:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L10b5e0
	add	x2, sp, #592
	add	x3, sp, #1168
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #3239936
	cbnz	x0, L10b5c0
L10b684:
	mov	x0, x20
	bl	imp_objc_release
	ldp	x20, x26, [sp, #208]
	add	x26, x26, #1
	ldr	x8, [sp, #80]
	cmp	x26, x8
	ldp	x21, x23, [sp, #184]
	ldr	x22, [sp, #160]
	ldr	x24, [sp, #56]
	b.ne	L10b55c
	add	x2, sp, #656
	add	x3, sp, #1296
	mov	x0, x21
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L10b54c
L10b6c8:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3244032
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3055616  // str "aweImageView"
	add	x2, x2, #1344
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3264512
L10b6f8:
	ldr	x0, [x8, #2744]
	ldr	x26, [x25, #2928]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3239936
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L10b768
	mov	x0, x24
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L10b768
	mov	x19, x0
	adrp	x8, #3239936
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #12.00000000
	fcmp	d8, d0
	b.ge	L10ba18
L10b768:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #528]
	ldr	x0, [sp, #208]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #528
	add	x3, sp, #1552
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10b9a4
	ldr	x8, [sp, #544]
	ldr	x25, [x8]
	adrp	x19, #3264512
	fmov	d8, #16.00000000
	adrp	x8, #1396736
	ldr	d9, [x8, #1856]
	str	x24, [sp, #184]
	str	x22, [sp, #160]
	str	x20, [sp, #88]
	str	x25, [sp, #40]
L10b7cc:
	mov	x27, #0
	adrp	x8, #3244032
	ldr	x9, [x8, #1464]  // sel isHidden
	adrp	x8, #3239936
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #32]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #48]
L10b7f0:
	ldr	x8, [sp, #544]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L10b808
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L10b808:
	ldr	x8, [sp, #536]
	ldr	x21, [x8, x27, lsl #3]
	ldr	x0, [x19, #2648]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L10b854
	mov	x0, x21
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L10b854
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.ge	L10c238
L10b854:
	str	x27, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #464]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #464
	add	x3, sp, #1424
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10b964
	ldr	x8, [sp, #480]
	ldr	x20, [x8]
L10b89c:
	mov	x24, #0
	adrp	x8, #3244032
	ldr	x22, [x8, #1464]  // sel isHidden
	nop
	ldr	x23, [x8, #1472]
	adrp	x8, #3239936
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #216]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L10b8c4:
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L10b8dc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L10b8dc:
	ldr	x8, [sp, #472]
	ldr	x27, [x8, x24, lsl #3]
	ldr	x0, [x19, #2648]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L10b93c
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L10b93c
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.le	L10b93c
	mov	x0, x27
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.ge	L10b9f0
L10b93c:
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L10b8c4
	add	x2, sp, #464
	add	x3, sp, #1424
	mov	x0, x21
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L10b89c
L10b964:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x27, x20, [sp, #80]
	add	x27, x27, #1
	ldp	x25, x8, [sp, #40]
	cmp	x27, x8
	ldp	x24, x23, [sp, #184]
	ldr	x22, [sp, #160]
	b.ne	L10b7f0
	add	x2, sp, #528
	add	x3, sp, #1552
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L10b7cc
L10b9a4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #208]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L10ba2c
L10b9c0:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #208]
	ldp	x24, x23, [sp, #184]
	b	L10ba2c
L10b9e0:
	mov	x22, #0
	b	L10ba34
L10b9e8:
	mov	x19, #0
	b	L10b4c8
L10b9f0:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldp	x24, x23, [sp, #184]
	ldr	x20, [sp, #88]
L10ba0c:
	mov	x0, x20
	bl	imp_objc_release
	b	L10ba28
L10ba18:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x22, x0
L10ba28:
	ldr	x20, [sp, #208]
L10ba2c:
	mov	x0, x24
	bl	imp_objc_release
L10ba34:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3239936
	ldr	x19, [x8, #3008]  // sel bounds
	stp	d14, d15, [sp, #64]
	str	x22, [sp, #168]
	cbz	x22, L10ba80
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	b	L10babc
L10ba80:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, #-4591138345127510016
	fmov	d0, x8
	fadd	d8, d2, d0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #1396736
	ldr	d0, [x8, #1616]
	fmul	d9, d3, d0
	mov	x8, #4629981891913580544
	fmov	d12, x8
	mov	v13.16b, v12.16b
L10babc:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidX
	mov	v10.16b, v0.16b
	str	d8, [sp, #112]
	mov	v0.16b, v8.16b
	str	d9, [sp, #88]
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidY
	mov	v11.16b, v0.16b
	fcmp	d12, d13
	fcsel	d0, d12, d13, mi
	ldr	d1, [sp, #136]
	ldr	d2, [sp, #104]
	fcmp	d1, d2
	fcsel	d1, d1, d2, mi
	fmov	d8, #1.00000000
	fmaxnm	d1, d1, d8
	fdiv	d0, d0, d1
	adrp	x8, #1396736
	ldr	d1, [x8, #2008]
	fmin	d0, d0, d1
	nop
	ldr	d1, [x8, #1912]
	fmaxnm	d9, d0, d1
	adrp	x8, #3264512
	ldr	x0, [x8, #3200]
	adrp	x8, #3244032
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #2240]  // sel moveToPoint:
	ldp	d15, d14, [sp, #144]
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	bl	imp_objc_msgSend
	fadd	d0, d14, d10
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fabd	d1, d10, d14
	fmov	d2, #-0.25000000
	fmul	d1, d1, d2
	fadd	d14, d0, d1
	fcmp	d15, d11
	fcsel	d15, d15, d11, mi
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #1773568
	ldr	d0, [x8, #1560]
	fmul	d0, d3, d0
	fadd	d3, d15, d0
	adrp	x8, #3248128
	ldr	x1, [x8, #936]  // sel addQuadCurveToPoint:controlPoint:
	mov	x0, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x0, [x8, #3384]
	mov	x21, x8
	adrp	x8, #3244032
	ldr	x22, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3043328  // str "position"
	add	x2, x2, #3168
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	adrp	x8, #3244032
	ldr	x1, [x8, #4048]  // sel CGPath
	str	x0, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #4056]  // sel setPath:
	str	x19, [sp, #216]
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, #3384]
	adrp	x2, #3043328  // str "transform.scale"
	add	x2, x2, #2912
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x27, #3264512
	ldr	x0, [x27, #2576]
	adrp	x8, #3239936
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #768]
	ldr	x0, [x27, #2576]
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #776]
	adrp	x28, #3264512
	ldr	x0, [x28, #2592]
	adrp	x8, #3239936
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #768
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3248128
	ldr	x21, [x8]  // sel setValues:
	mov	x0, x24
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	adrp	x8, #3239936
	ldr	x23, [x8, #2736]  // sel numberWithInt:
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #752]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #760]
	ldr	x0, [x28, #2592]
	add	x2, sp, #752
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3252224
	ldr	x23, [x8, #3312]  // sel setKeyTimes:
	str	x24, [sp, #192]
	mov	x0, x24
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3264512
	ldr	x0, [x8, #3384]
	adrp	x2, #3043328  // str "opacity"
	add	x2, x2, #2784
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	adrp	x24, #3264512
	ldr	x0, [x24, #2784]
	adrp	x8, #3239936
	ldr	x22, [x8, #3920]  // sel array
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x24, #2784]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3239936
	ldr	x22, [x8, #3936]  // sel addObject:
	fmov	d10, xzr
	mov	w28, #9
	fmov	d11, #0.12500000
	adrp	x8, #1400832
	ldr	d14, [x8, #656]
L10be04:
	fmul	d9, d10, d11
	ldr	x0, [x27, #2576]
	fmul	d0, d9, d14
	fmul	d0, d9, d0
	fadd	d0, d0, d8
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #2576]
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	fadd	d10, d10, d8
	subs	w28, w28, #1
	b.ne	L10be04
	ldr	x20, [sp, #184]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x0, [x8, #4016]
	adrp	x8, #3252224
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [sp, #216]
	str	x8, [sp, #728]
	ldr	x8, [sp, #192]
	str	x8, [sp, #736]
	str	x20, [sp, #744]
	adrp	x8, #3264512
	ldr	x0, [x8, #2592]
	add	x2, sp, #728
	mov	x1, x19
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3252224
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3248128
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1691648
	ldr	d0, [x8, #2712]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3264512
	ldr	x0, [x8, #3704]
	adrp	x8, #2887680
	ldr	x8, [x8, #984]
	ldr	x2, [x8]
	adrp	x8, #3248128
	ldr	x1, [x8, #3080]  // sel functionWithName:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2887680
	ldr	x8, [x8, #904]
	ldr	x2, [x8]
	adrp	x8, #3248128
	ldr	x1, [x8, #752]  // sel setFillMode:
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3248128
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3305472
	ldr	w9, [x8, #4060]
	add	w10, w9, #1
	str	w10, [x8, #4060]
	cmp	w9, #3
	ldr	x24, [sp, #96]
	ldr	x27, [sp, #128]
	ldr	d1, [sp, #72]
	ldr	x28, [sp, #208]
	b.ge	L10c0a8
	adrp	x8, #3264512
	ldr	x20, [x8, #2560]
	ldr	d0, [sp, #64]
	ldr	d2, [sp, #136]
	ldr	d3, [sp, #104]
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	d0, [sp, #112]
	ldr	d1, [sp, #88]
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #168]
	cbz	x0, L10c06c
	adrp	x8, #3235840
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3235840
	ldr	x1, [x8, #2712]  // sel log:
	stp	x21, x0, [sp, #16]
	ldr	x8, [sp, #176]
	stp	x8, x19, [sp]
	adrp	x2, #3051520  // str "like fly: %lu cop(ies) of TikTok's heart %@ -> %@ (%@)"
	add	x2, x2, #1728
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L10c098
L10c06c:
	adrp	x8, #3235840
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #3051520  // str "fallback"
	add	x8, x8, #1760
	stp	x21, x8, [sp, #16]
	ldr	x8, [sp, #176]
	stp	x8, x19, [sp]
	adrp	x2, #3051520  // str "like fly: %lu cop(ies) of TikTok's heart %@ -> %@ (%@)"
	add	x2, x2, #1728
	mov	x0, x20
	bl	imp_objc_msgSend
L10c098:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L10c0a8:
	add	x0, sp, #1552
	mov	x1, x28
	bl	imp_objc_initWeak
	adrp	x22, #3260416
	ldr	x0, [x22, #2856]
	adrp	x8, #3239936
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x21, [x22, #2856]
	adrp	x8, #2883584
	ldr	x8, [x8, #768]
	str	x8, [sp, #224]
	adrp	x8, #1392640
	ldr	d0, [x8, #1600]
	str	d0, [sp, #232]
	adr	x8, #444
	nop
	adrp	x9, #2887680
	add	x9, x9, #1152
	stp	x8, x9, [sp, #240]
	ldr	x0, [sp, #120]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #256]
	add	x8, sp, #224
	add	x19, x8, #40
	add	x1, sp, #1552
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x8, #3248128
	ldr	x1, [x8, #3248]  // sel setCompletionBlock:
	add	x2, sp, #224
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3051520  // str "cld.fly"
	add	x3, x3, #1824
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2856]
	adrp	x8, #3239936
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	add	x0, sp, #1552
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L10c1d8:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L10c1e0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2883584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10c248
	add	sp, sp, #1696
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
L10c238:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	b	L10ba0c
L10c248:
	bl	imp___stack_chk_fail
	mov	x20, x0
	cmp	w1, #1
	b.ne	L10c294
	mov	x0, x20
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x24, #0
	adrp	x8, #3260416
	ldr	x23, [sp, #192]
	b	L10b6f8
	b	L10c280
	mov	x20, x0
	b	L10c28c
L10c280:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
L10c28c:
	add	x0, sp, #1552
	bl	imp_objc_destroyWeak
L10c294:
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10c2a0   
sub_10c2a0:
	sub	sp, sp, #496
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x19, x0
	adrp	x8, #2883584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	ldr	x0, [x0, #32]
	adrp	x8, #3239936
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	add	x0, x19, #40
	str	x0, [sp, #32]
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L10c7c8
	adrp	x8, #3260416
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3239936
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3239936
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3260416
	ldr	x0, [x8, #3384]
	adrp	x8, #3239936
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3039232  // str "transform.scale"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #8]
	adrp	x8, #3260416
	ldr	x0, [x8, #2576]
	mov	x19, x8
	adrp	x8, #3235840
	ldr	x24, [x8, #2736]  // sel numberWithInt:
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-152]
	ldr	x0, [x19, #2576]
	adrp	x8, #3235840
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1769472
	ldr	d0, [x8, #1568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-144]
	ldr	x0, [x19, #2576]
	adrp	x8, #1392640
	ldr	d0, [x8, #4072]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-136]
	ldr	x0, [x19, #2576]
	adrp	x8, #1769472
	ldr	d0, [x8, #1576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-128]
	ldr	x0, [x19, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-120]
	adrp	x8, #3260416
	ldr	x0, [x8, #2592]
	adrp	x8, #3235840
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #24]
	sub	x2, x29, #152
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3244032
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x23, #3260416
	ldr	x0, [x23, #2576]
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-192]
	ldr	x0, [x23, #2576]
	adrp	x8, #1769472
	ldr	d0, [x8, #1584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-184]
	ldr	x0, [x23, #2576]
	adrp	x8, #1392640
	ldr	d0, [x8, #1904]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x23, #2576]
	adrp	x8, #1687552
	ldr	d0, [x8, #1832]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-168]
	ldr	x0, [x23, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-160]
	adrp	x8, #3260416
	ldr	x0, [x8, #2592]
	sub	x2, x29, #192
	ldr	x23, [sp, #24]
	mov	x1, x23
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3248128
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	ldr	x28, [sp, #8]
	mov	x0, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3244032
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1392640
	ldr	d0, [x8, #1632]
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3051520  // str "cld.bump"
	add	x3, x3, #1792
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	sub_10699c
	adrp	x8, #3244032
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	str	x20, [sp]
	mov	x0, x20
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	adrp	x20, #3260416
	ldr	x0, [x20, #2576]
	adrp	x8, #1392640
	ldr	d0, [x8, #1880]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #144]
	ldr	x0, [x20, #2576]
	adrp	x8, #1392640
	ldr	d0, [x8, #1672]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #152]
	adrp	x8, #3260416
	ldr	x0, [x8, #2592]
	add	x2, sp, #144
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3235840
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #160
	stp	x1, x20, [sp, #16]
	mov	x0, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10c7b4
	mov	x24, x0
	ldr	x8, [sp, #96]
	ldr	x21, [x8]
	add	x8, sp, #40
	add	x25, x8, #32
	adrp	x8, #1392640
	ldr	d8, [x8, #2424]
	adrp	x28, #2883584
	ldr	x28, [x28, #768]
	nop
	ldr	d9, [x8, #1600]
	adr	x23, #276
	nop
	adrp	x20, #2883584
	add	x20, x20, #2176
	adrp	x26, #2883584
	ldr	x26, [x26, #808]
L10c714:
	mov	x22, #0
	adrp	x8, #3239936
	ldr	x27, [x8, #648]  // sel doubleValue
L10c720:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L10c738
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L10c738:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x22, lsl #3]
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	str	x28, [sp, #40]
	str	d9, [sp, #48]
	stp	x23, x20, [sp, #56]
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_copyWeak
	add	x2, sp, #40
	mov	x0, x19
	mov	x1, x26
	bl	imp_dispatch_after
	mov	x0, x25
	bl	imp_objc_destroyWeak
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	L10c720
	add	x2, sp, #80
	add	x3, sp, #160
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L10c714
L10c7b4:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x20, [sp]
L10c7c8:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2883584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10c80c
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	add	sp, sp, #496
	ret
L10c80c:
	bl	imp___stack_chk_fail

// @function 10c810   
sub_10c810:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L10c844
	mov	x0, x19
	bl	sub_10699c
	adrp	x8, #3244032
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
L10c844:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L10c868
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10c844
L10c868:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10c870   
sub_10c870:
	sub	sp, sp, #496
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x20, x0
	adrp	x8, #2883584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	ldr	x0, [x0, #32]
	adrp	x8, #3239936
	ldr	x21, [x8, #3800]  // sel allObjects
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3235840
	ldr	x19, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	sub	x3, x29, #216
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #3235840
	cbz	x0, L10c960
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x26, [x8]
L10c900:
	mov	x27, #0
	ldr	x24, [x25, #3160]
L10c908:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L10c920
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L10c920:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, x23
	b.lo	L10c908
	add	x2, sp, #64
	sub	x3, x29, #216
	mov	x0, x22
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L10c900
L10c960:
	mov	x0, x22
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	ldr	x0, [x20, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x2, sp
	add	x3, sp, #136
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10ca10
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L10c9b0:
	mov	x24, #0
	ldr	x22, [x25, #3160]
L10c9b8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L10c9d0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L10c9d0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x21
	b.lo	L10c9b8
	mov	x2, sp
	add	x3, sp, #136
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L10c9b0
L10ca10:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2883584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10ca50
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	add	sp, sp, #496
	ret
L10ca50:
	bl	imp___stack_chk_fail

// @function 10ca54   
sub_10ca54:
	stp	d15, d14, [sp, #-96]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3235840
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3235840
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3239936
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #1.00000000
	fcmp	d12, d0
	fccmp	d13, d0, #8, pl
	b.mi	L10cb84
	adrp	x8, #3252224
	ldr	x20, [x8, #1200]  // sel contentMode
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x8, #2
	b.lo	L10cb0c
	cbz	x0, L10cb84
	cmp	x0, #3
	b.eq	L10cb84
	b	L10cb3c
L10cb0c:
	fdiv	d14, d10, d12
	fdiv	d15, d11, d13
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d14, d15
	fcsel	d0, d14, d15, mi
	fcsel	d1, d15, d14, mi
	cmp	x0, #1
	fcsel	d0, d0, d1, eq
	fmul	d12, d12, d0
	fmul	d13, d13, d0
L10cb3c:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	fmov	d14, #0.50000000
	fmul	d1, d12, d14
	fsub	d15, d0, d1
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	fmul	d1, d13, d14
	fsub	d8, d0, d1
	mov	v9.16b, v15.16b
	mov	v10.16b, v12.16b
	mov	v11.16b, v13.16b
L10cb84:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #96
	ret

// @function 10cbb8   
sub_10cbb8:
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
	sub	sp, sp, #2576
	mov	x20, x1
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	adrp	x8, #2883584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	bl	imp_objc_retain
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3239936
	ldr	x24, [x8, #2136]  // sel CGImage
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fcmp	d8, d0
	fccmp	d9, d0, #8, pl
	ccmp	x0, #0, #4, pl
	b.eq	L10cdc8
	adrp	x8, #3239936
	ldr	x25, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.mi	L10cdc8
	fadd	d0, d9, d9
	fcvtpu	x22, d0
	fadd	d0, d8, d8
	fcvtpu	x23, d0
	mul	x0, x22, x23
	mov	w1, #1
	bl	imp_calloc
	mov	x21, x0
	cbz	x0, L10cdc0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	mov	w3, #8
	mov	x4, x22
	mov	x5, #0
	mov	w6, #7
	bl	imp_CGBitmapContextCreate
	cbz	x0, L10cdc0
	mov	x26, x0
	ucvtf	d8, x22
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	ucvtf	d9, x23
	fdiv	d10, d8, d0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fdiv	d0, d9, d1
	fcmp	d10, d0
	fcsel	d13, d10, d0, mi
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d0, d0, d13
	fsub	d0, d8, d0
	fmov	d15, #0.50000000
	fmul	d10, d0, d15
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d0, d1, d13
	fsub	d0, d9, d0
	fmul	d11, d0, d15
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d12, d0, d13
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d13, d13, d1
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x26
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGContextDrawImage
	mov	x0, x26
	bl	imp_CGContextRelease
	cbz	x23, L10cdc0
	mov	x8, #0
	mov	x9, #0
	fmov	d0, xzr
	mov	x10, x21
	fmov	d1, xzr
L10cd70:
	cbz	x22, L10cda8
	mov	x11, #0
	ucvtf	d2, x9
L10cd7c:
	ldrb	w12, [x10, x11]
	cmp	w12, #128
	ucvtf	d3, x11
	fadd	d3, d0, d3
	fadd	d4, d1, d2
	cinc	x8, x8, hi
	fcsel	d1, d4, d1, hi
	fcsel	d0, d3, d0, hi
	add	x11, x11, #1
	cmp	x22, x11
	b.ne	L10cd7c
L10cda8:
	add	x9, x9, #1
	add	x10, x10, x22
	cmp	x9, x23
	b.ne	L10cd70
	cmp	x8, #40
	b.ge	L10ce20
L10cdc0:
	mov	x0, x21
	bl	imp_free
L10cdc8:
	mov	x22, #0
L10cdcc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-152]
	adrp	x9, #2883584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10cf9c
	mov	x0, x22
	add	sp, sp, #2576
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
L10ce20:
	scvtf	d2, x8
	fdiv	d10, d0, d2
	fdiv	d11, d1, d2
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_hypot
	mov	v8.16b, v0.16b
	mov	x24, #0
	mov	x25, #4639833516098453504
	adrp	x8, #1392640
	ldr	d9, [x8, #2032]
	nop
	ldr	d12, [x8, #1704]
	fmov	d13, #0.25000000
	nop
	ldr	d14, [x8, #2352]
	mov	x26, #-4584664420663164928
	add	x27, sp, #8
L10ce68:
	scvtf	d0, w24
	fmov	d1, x25
	fdiv	d0, d0, d1
	fadd	d0, d0, d0
	fmul	d0, d0, d9
	fadd	d0, d0, d12
	bl	imp___sincos_stret
	fmov	d4, xzr
	fcmp	d8, #0.0
	b.le	L10cf48
	mov	w8, #0
	fmov	d3, xzr
	fmov	d2, xzr
L10ce9c:
	fmul	d4, d1, d2
	fadd	d4, d10, d4
	fcvtas	x9, d4
	fmul	d4, d0, d2
	fadd	d4, d11, d4
	fcvtas	x10, d4
	cmp	x10, x23
	ccmp	x9, x22, #0, lt
	b.ge	L10cf44
	orr	x11, x9, x10
	tbnz	x11, #63, L10cf44
	madd	x9, x10, x22, x9
	ldrb	w9, [x21, x9]
	mov	v4.16b, v2.16b
	cmp	w9, #128
	b.hi	L10cf2c
	cbz	w8, L10cef4
	fsub	d4, d2, d3
	fcmp	d4, d14
	b.ls	L10cf00
	mov	x9, x8
	b	L10cef8
L10cef4:
	mov	w9, #0
L10cef8:
	mov	v4.16b, v3.16b
	b	L10cf2c
L10cf00:
	scvtf	d4, w8
	fmov	d5, x26
	fadd	d4, d4, d5
	fmul	d4, d4, d13
	sub	w8, w8, w9
	scvtf	d5, w8
	fmov	d6, #1.00000000
	fmaxnm	d5, d5, d6
	fdiv	d4, d4, d5
	fadd	d4, d3, d4
	mov	w9, #0
L10cf2c:
	fadd	d2, d2, d13
	fcmp	d2, d8
	mov	v3.16b, v4.16b
	mov	x8, x9
	b.mi	L10ce9c
	b	L10cf48
L10cf44:
	mov	v4.16b, v3.16b
L10cf48:
	fmul	d1, d1, d4
	fadd	d1, d10, d1
	fmul	d1, d1, d15
	fmul	d0, d0, d4
	fadd	d0, d11, d0
	fmul	d0, d0, d15
	add	x8, x27, x24, lsl #4
	stp	d1, d0, [x8]
	add	x24, x24, #1
	cmp	x24, #160
	b.ne	L10ce68
	add	x0, sp, #8
	bl	sub_109250
	mov	x22, x0
	mov	x0, x21
	bl	imp_free
	cbz	x20, L10cdcc
	fmul	d0, d10, d15
	fmul	d1, d11, d15
	stp	d0, d1, [x20]
	b	L10cdcc
L10cf9c:
	bl	imp___stack_chk_fail

// @function 10cfa0   
sub_10cfa0:
	stp	d9, d8, [sp, #-64]!
	stp	x28, x27, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	sub	sp, sp, #2784
	mov	x19, #0
	adrp	x8, #2883584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	fmov	d3, #0.50000000
	fmul	d2, d2, d3
	adrp	x8, #1769472
	ldr	d3, [x8, #1592]
	fdiv	d2, d2, d3
	adrp	x8, #1392640
	ldr	d3, [x8, #2384]
	fmul	d2, d2, d3
	dup	v2.2d, v2.d[0]
	dup	v0.2d, v0.d[0]
	stp	q0, q2, [sp, #112]
	dup	v0.2d, v1.d[0]
	str	q0, [sp, #96]
	adrp	x8, #1765376
	ldr	d8, [x8, #1544]
	mov	x8, #4639833516098453504
	dup	v1.2d, x8
	mov	x8, #11544
	movk	x8, #21572, lsl #16
	movk	x8, #8699, lsl #32
	movk	x8, #16393, lsl #48
	dup	v0.2d, x8
	stp	q0, q1, [sp, #64]
	mov	x8, #11544
	movk	x8, #21572, lsl #16
	movk	x8, #8699, lsl #32
	movk	x8, #49145, lsl #48
	dup	v1.2d, x8
	fmov	v0.2d, #9.00000000
	stp	q0, q1, [sp, #32]
	mov	x8, #20972
	movk	x8, #7864, lsl #16
	movk	x8, #60293, lsl #32
	movk	x8, #16305, lsl #48
	dup	v1.2d, x8
	fmov	v0.2d, #1.00000000
	stp	q0, q1, [sp]
	add	x20, sp, #216
	movi	v9.2s, #2
L10d068:
	sshll	v0.2d, v8.2s, #0
	scvtf	v0.2d, v0.2d
	ldr	q1, [sp, #80]
	fdiv	v0.2d, v0.2d, v1.2d
	fadd	v0.2d, v0.2d, v0.2d
	ldr	q1, [sp, #64]
	fmul	v0.2d, v0.2d, v1.2d
	ldr	q1, [sp, #48]
	fadd	v1.2d, v0.2d, v1.2d
	str	q1, [sp, #192]
	ldr	q0, [sp, #32]
	fmul	v0.2d, v1.2d, v0.2d
	str	q0, [sp, #160]
	mov	d0, v0.d[1]
	bl	imp_cos
	str	q0, [sp, #176]
	ldr	q0, [sp, #160]
	bl	imp_cos
	ldr	q1, [sp, #176]
	mov	v0.d[1], v1.d[0]
	ldr	q1, [sp, #16]
	fmul	v0.2d, v0.2d, v1.2d
	ldr	q1, [sp]
	fadd	v0.2d, v0.2d, v1.2d
	ldr	q1, [sp, #128]
	fmul	v0.2d, v1.2d, v0.2d
	str	q0, [sp, #176]
	ldr	q0, [sp, #192]
	mov	d0, v0.d[1]
	bl	imp___sincos_stret
	stp	q1, q0, [sp, #144]
	ldr	q0, [sp, #192]
	bl	imp___sincos_stret
	ldp	q2, q4, [sp, #144]
	mov	v1.d[1], v2.d[0]
	ldr	q3, [sp, #176]
	fmul	v1.2d, v1.2d, v3.2d
	ldr	q2, [sp, #112]
	fadd	v1.2d, v2.2d, v1.2d
	mov	v0.d[1], v4.d[0]
	fmul	v0.2d, v0.2d, v3.2d
	ldr	q3, [sp, #96]
	fadd	v2.2d, v3.2d, v0.2d
	add	x8, x20, x19
	st2	{ v1.2d, v2.2d }, [x8]
	add	v8.2s, v8.2s, v9.2s
	add	x19, x19, #32
	cmp	x19, #2560
	b.ne	L10d068
	add	x0, sp, #216
	bl	sub_109250
	ldur	x8, [x29, #-56]
	adrp	x9, #2879488
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10d164
	add	sp, sp, #2784
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
L10d164:
	bl	imp___stack_chk_fail

// @function 10d168   
sub_10d168:
	sub	sp, sp, #144
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	add	x0, x0, #56
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3239936
	ldr	x1, [x8, #208]  // sel superlayer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L10d420
	add	x22, x20, #64
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3256320
	ldr	x0, [x8, #2648]
	adrp	x8, #3231744
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L10d204
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	b	L10d208
L10d204:
	mov	x22, #0
L10d208:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3231744
	ldr	x21, [x8, #3592]  // sel image
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L10d2b8
	mov	x0, x22
	bl	sub_10ca54
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	x1, #0
	bl	sub_10cbb8
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, L10d2b8
	mov	x8, sp
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_CGAffineTransformMakeTranslation
	mov	x24, #0
	mov	x1, sp
	mov	x0, x23
	bl	imp_CGPathCreateCopyByTransformingPath
	mov	x21, x0
	mov	x24, x0
	mov	x0, x23
	bl	imp_CGPathRelease
	b	L10d2bc
L10d2b8:
	mov	x21, #0
L10d2bc:
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x21, L10d2d4
L10d2c8:
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	mov	x21, x0
L10d2d4:
	adrp	x8, #3256320
	ldr	x0, [x8, #3480]
	adrp	x8, #3235840
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #2998272  // str "path"
	add	x2, x2, #1632
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x20, #40]
	adrp	x8, #3239936
	ldr	x1, [x8, #728]  // sel setFromValue:
	bl	imp_objc_msgSend
	adrp	x8, #3239936
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	ldp	d0, d1, [x20, #72]
	adrp	x8, #1388544
	ldr	d2, [x8, #1904]
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	adrp	x8, #3239936
	ldr	x1, [x8, #712]  // sel convertTime:fromLayer:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldr	x1, [x8, #2040]  // sel setBeginTime:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	d0, [x20, #80]
	adrp	x8, #1388544
	ldr	d1, [x8, #2296]
	fmul	d0, d0, d1
	adrp	x8, #3239936
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x0, [x20, #48]
	adrp	x8, #3235840
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3239936
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x8, [x8, #896]
	ldr	x2, [x8]
	adrp	x8, #3239936
	ldr	x1, [x8, #752]  // sel setFillMode:
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3239936
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3235840
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3239936
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3047424  // str "cld.morph.home"
	add	x3, x3, #1920
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L10d420:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	add	sp, sp, #144
	ret
	b	L10d458
	mov	x21, x24
	b	L10d45c
	b	L10d458
L10d458:
	mov	x21, #0
L10d45c:
	cmp	w1, #1
	b.ne	L10d474
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	cbnz	x21, L10d2d4
	b	L10d2c8
L10d474:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10d47c   
sub_10d47c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	add	x1, x19, #56
	add	x0, x20, #56
	bl	imp_objc_copyWeak
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 10d4c8   
sub_10d4c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x20, x0, #56
	add	x0, x0, #64
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 10d50c   
sub_10d50c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	cbz	x0, L10d568
	mov	x21, x0
	bl	sub_1069e8
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L10d568
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	sub_1074b4
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
L10d568:
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	sub_10d5f4
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #3256320
	ldr	x0, [x20, #2856]
	adrp	x8, #3235840
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3235840
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3235840
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, #2856]
	adrp	x8, #3235840
	ldr	x1, [x8, #248]  // sel commit
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10d568

// @function 10d5f4   
sub_10d5f4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L10d798
	bl	sub_1069e8
	cbz	w0, L10d798
	mov	x0, x19
	bl	sub_10699c
	adrp	x0, #3047424  // str "aweImageView"
	add	x0, x0, #1344
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L10d670
	adrp	x8, #3235840
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3047424  // str "aweImageView"
	add	x2, x2, #1344
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L10d674
L10d670:
	mov	x20, #0
L10d674:
	adrp	x8, #3256320
	ldr	x0, [x8, #2648]
	adrp	x8, #3231744
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L10d790
	adrp	x8, #3231744
	ldr	x22, [x8, #3592]  // sel image
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_10660c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x21, x22
	b.eq	L10d710
	adrp	x8, #3231744
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L10d710:
	adrp	x8, #3244032
	ldr	x23, [x8, #208]  // sel tintColor
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_109b6c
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
	mov	x23, x0
	bl	imp_objc_release
	cmp	x22, x23
	b.eq	L10d780
	adrp	x8, #3231744
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
L10d780:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L10d790:
	mov	x0, x20
	bl	imp_objc_release
L10d798:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	b	L10d7bc
	b	L10d7bc
	b	L10d7bc
L10d7bc:
	cmp	w1, #1
	b.ne	L10d7d0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10d798
L10d7d0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10d7d8   
sub_10d7d8:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #624
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	add	x0, x0, #40
	str	x0, [sp, #72]
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	cbz	x0, L10d840
	bl	sub_1069e8
	cbz	w0, L10d840
	mov	x0, x22
	bl	sub_1074b4
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
L10d840:
	add	x0, x21, #48
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3235840
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x19, #3256320
	ldr	x0, [x19, #2856]
	adrp	x8, #3235840
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3235840
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x21, #32]
	adrp	x8, #3239936
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #3235840
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	cbz	x22, L10d928
	adrp	x8, #3276800
	ldr	x1, [x8, #2664]
	mov	x0, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3276800
	ldr	x1, [x8, #2656]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3235840
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L10d918
	fmov	d0, #1.00000000
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
L10d918:
	mov	x0, x22
	bl	sub_1088e4
	mov	x0, x23
	bl	imp_objc_release
L10d928:
	add	x0, x21, #56
	str	x0, [sp, #56]
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3244032
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	bl	sub_1069e8
	cbz	w0, L10dd80
	str	x22, [sp, #32]
	add	x0, x21, #64
	str	x0, [sp, #48]
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	bl	sub_10dde8
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	adrp	x19, #3256320
	ldr	x0, [x19, #2576]
	adrp	x8, #3231744
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	str	x1, [sp, #16]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #456]
	ldr	x0, [x19, #2576]
	adrp	x8, #3231744
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1388544
	ldr	d8, [x8, #1880]
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #464]
	ldr	x0, [x19, #2576]
	fmov	d0, #1.00000000
	str	x20, [sp, #24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #472]
	adrp	x8, #3256320
	ldr	x0, [x8, #2592]
	adrp	x8, #3231744
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #456
	str	x1, [sp, #8]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3231744
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	sub	x3, x29, #256
	str	x19, [sp, #64]
	mov	x0, x19
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10db78
	mov	x25, x0
	ldr	x8, [sp, #256]
	ldr	x20, [x8]
	add	x8, sp, #200
	add	x28, x8, #32
	adrp	x8, #1388544
	ldr	d9, [x8, #2424]
	adrp	x23, #2879488
	ldr	x23, [x23, #768]
	nop
	ldr	d10, [x8, #1600]
	adr	x21, #2328
	nop
	adrp	x22, #2879488
	add	x22, x22, #2176
	adrp	x26, #2879488
	ldr	x26, [x26, #808]
L10dad4:
	mov	x27, #0
	adrp	x8, #3235840
	ldr	x24, [x8, #648]  // sel doubleValue
L10dae0:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L10daf8
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L10daf8:
	ldr	x8, [sp, #248]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d0, d0, d9
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	str	x23, [sp, #200]
	str	d10, [sp, #208]
	stp	x21, x22, [sp, #216]
	mov	x0, x28
	ldr	x1, [sp, #72]
	bl	imp_objc_copyWeak
	add	x2, sp, #200
	mov	x0, x19
	mov	x1, x26
	bl	imp_dispatch_after
	mov	x0, x28
	bl	imp_objc_destroyWeak
	add	x27, x27, #1
	cmp	x27, x25
	b.lo	L10dae0
	add	x2, sp, #240
	sub	x3, x29, #256
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L10dad4
L10db78:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	bl	sub_1069e8
	ldr	x22, [sp, #32]
	tbnz	w0, #0, L10dd80
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	adrp	x20, #3256320
	ldr	x0, [x20, #2576]
	ldr	x1, [sp, #16]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #304]
	ldr	x0, [x20, #2576]
	ldr	x21, [sp, #24]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #312]
	ldr	x0, [x20, #2576]
	fmov	d0, #1.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #320]
	adrp	x8, #3256320
	ldr	x0, [x8, #2592]
	add	x2, sp, #304
	ldr	x1, [sp, #8]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #128
	add	x3, sp, #328
	str	x20, [sp, #72]
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10dd5c
	mov	x25, x0
	ldr	x8, [sp, #144]
	ldr	x23, [x8]
	add	x8, sp, #80
	add	x24, x8, #32
	add	x26, x8, #40
	adrp	x8, #1388544
	ldr	d8, [x8, #2424]
	nop
	ldr	d9, [x8, #1600]
	adr	x21, #1984
	nop
	adrp	x22, #2949120
	add	x22, x22, #416
	adrp	x27, #2879488
	ldr	x27, [x27, #808]
L10dc9c:
	mov	x20, #0
	adrp	x8, #3235840
	ldr	x28, [x8, #648]  // sel doubleValue
L10dca8:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L10dcc0
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L10dcc0:
	ldr	x8, [sp, #136]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x28
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #2879488
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	str	d9, [sp, #88]
	stp	x21, x22, [sp, #96]
	mov	x0, x24
	ldr	x1, [sp, #48]
	bl	imp_objc_copyWeak
	mov	x0, x26
	ldr	x1, [sp, #56]
	bl	imp_objc_copyWeak
	add	x2, sp, #80
	mov	x0, x19
	mov	x1, x27
	bl	imp_dispatch_after
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	L10dca8
	add	x2, sp, #128
	add	x3, sp, #328
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L10dc9c
L10dd5c:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_10dde8
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #32]
L10dd80:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2879488
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10ddc8
	add	sp, sp, #624
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L10ddc8:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L10dde0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10d840
L10dde0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10dde8   
sub_10dde8:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #640
	adrp	x8, #2879488
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L10e38c
	adrp	x8, #3297280
	ldrb	w9, [x8, #4088]
	cbnz	w9, L10e38c
	mov	w9, #1
	strb	w9, [x8, #4088]
	adrp	x8, #3256320
	ldr	x0, [x8, #2880]
	adrp	x8, #3235840
	ldr	x1, [x8, #1936]  // sel stringWithString:
	adrp	x2, #3047424  // str "like area:"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	adrp	x8, #3256320
	ldr	x0, [x8, #2784]
	adrp	x8, #3235840
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x19, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	xzr, [sp, #128]
	adrp	x8, #3231744
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #48]
	adrp	x8, #3231744
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #224]
L10deb0:
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	x0, L10e350
	adrp	x8, #3256320
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #304
	sub	x3, x29, #240
	str	x0, [sp, #72]
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #192]
	cbz	x0, L10e320
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	stp	x8, x20, [sp, #112]
L10df1c:
	mov	x19, #0
	adrp	x8, #3231744
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x9, [x8, #2936]
	nop
	ldr	x8, [x8, #3592]
	str	x8, [sp, #64]
	adrp	x8, #3231744
	ldr	x8, [x8, #3008]  // sel bounds
	stp	x8, x9, [sp, #176]
	adrp	x8, #3235840
	ldr	x9, [x8, #1472]  // sel alpha
	nop
	ldr	x26, [x8, #424]
	nop
	ldr	x10, [x8, #696]
	nop
	ldr	x8, [x8, #2136]
	stp	x8, x10, [sp, #96]
	adrp	x8, #3248128
	ldr	x10, [x8, #552]  // sel renderingMode
	adrp	x8, #3244032
	ldr	x8, [x8, #208]  // sel tintColor
	stp	x8, x10, [sp, #80]
	adrp	x8, #3231744
	ldr	x8, [x8, #2984]  // sel layer
	stp	x8, x9, [sp, #160]
	adrp	x8, #3235840
	ldr	x9, [x8, #184]  // sel sublayers
	nop
	ldr	x8, [x8, #1304]
	stp	x8, x9, [sp, #144]
	adrp	x8, #3235840
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #136]
L10dfac:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	ldr	x9, [sp, #112]
	cmp	x8, x9
	b.eq	L10dfc8
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L10dfc8:
	ldr	x8, [sp, #312]
	ldr	x23, [x8, x19, lsl #3]
	adrp	x8, #3256320
	ldr	x0, [x8, #2648]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	str	x19, [sp, #216]
	cbz	w0, L10e014
	mov	x0, x23
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L10e018
L10e014:
	mov	x25, #0
L10e018:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x20, [sp, #176]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x23
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	stp	d9, d0, [sp, #24]
	str	d8, [sp, #16]
	ldr	x8, [sp, #128]
	stp	x8, x19, [sp]
	ldr	x0, [sp, #232]
	mov	x1, x26
	adrp	x2, #3043328  // str " | %d:%@ %.0fx%.0f a=%.2f"
	add	x2, x2, #2016
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cbz	x25, L10e148
	mov	x0, x25
	ldr	x19, [sp, #104]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x19, [sp, #96]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L10e0f0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	sub_106b28
	mov	x19, x0
	b	L10e0f4
L10e0f0:
	mov	w19, #-1
L10e0f4:
	mov	x0, x21
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_109bc8
	stp	x21, x0, [sp, #24]
	str	x19, [sp, #16]
	stp	d8, d9, [sp]
	ldr	x0, [sp, #232]
	mov	x1, x26
	adrp	x2, #3043328  // str " img=%.0fx%.0f red=%d mode=%ld tintRed=%d"
	add	x2, x2, #2048
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L10e148:
	stp	x25, x23, [sp, #200]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	mov	x0, x23
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #240
	add	x3, sp, #368
	mov	x0, x28
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L10e2a8
	mov	x27, x0
	ldr	x8, [sp, #256]
	ldr	x25, [x8]
L10e1b4:
	mov	x20, #0
	adrp	x8, #3239936
	ldr	x24, [x8, #2496]  // sel delegate
	nop
	ldr	x19, [x8, #2528]
L10e1c8:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L10e1e0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L10e1e0:
	ldr	x8, [sp, #248]
	ldr	x21, [x8, x20, lsl #3]
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L10e27c
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x8, #3043328  // str " contents"
	add	x8, x8, #2112
	adrp	x9, #2969600  // str ""
	add	x9, x9, #2368
	csel	x8, x9, x8, eq
	stp	x23, x8, [sp]
	ldr	x0, [sp, #232]
	mov	x1, x26
	adrp	x2, #3043328  // str " [%@%@]"
	add	x2, x2, #2080
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L10e27c:
	add	x20, x20, #1
	cmp	x20, x27
	b.lo	L10e1c8
	add	x2, sp, #240
	add	x3, sp, #368
	mov	x0, x28
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L10e1b4
L10e2a8:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x20, [sp, #120]
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x19, [sp, #216]
	add	x19, x19, #1
	ldr	x8, [sp, #192]
	cmp	x19, x8
	b.lo	L10dfac
	add	x2, sp, #304
	sub	x3, x29, #240
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #192]
	cbnz	x0, L10df1c
L10e320:
	ldr	x19, [sp, #72]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #128]
	add	w8, w8, #1
	mov	x19, x20
	str	x8, [sp, #128]
	cmp	w8, #6
	b.ne	L10deb0
	b	L10e354
L10e350:
	mov	x20, x19
L10e354:
	adrp	x8, #3252224
	ldr	x0, [x8, #2560]
	adrp	x8, #3227648
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x19, [sp, #232]
	str	x19, [sp]
	adrp	x2, #3043328  // str "%@"
	add	x2, x2, #2144
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #40]
L10e38c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2875392
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10e3d0
	add	sp, sp, #640
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L10e3d0:
	bl	imp___stack_chk_fail

// @function 10e3d4   
sub_10e3d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L10e418
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	sub_1074b4
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
L10e418:
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_10d5f4
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10e418

// @function 10e444   
sub_10e444:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3227648
	ldr	x19, [x8, #2984]  // sel layer
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w1, #8
	bl	sub_109e50
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #8
	bl	sub_109e50
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch

// @function 10e4f0   
sub_10e4f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x1, x19, #40
	add	x0, x20, #40
	bl	imp_objc_copyWeak
	add	x1, x19, #48
	add	x0, x20, #48
	bl	imp_objc_copyWeak
	add	x1, x19, #56
	add	x0, x20, #56
	bl	imp_objc_copyWeak
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 10e544   
sub_10e544:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #40
	add	x21, x0, #48
	add	x22, x0, #56
	add	x0, x0, #64
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
