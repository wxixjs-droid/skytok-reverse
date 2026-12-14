// @function 1d0298   
sub_1d0298:
	ldp	x8, x1, [x0, #32]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1d02a8   
sub_1d02a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2437120
	ldr	x19, [x8, #120]  // sel done
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1d0318
	ldr	x0, [x20, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldrb	w8, [x20, #40]
	cbz	w8, L1d0328
	adrp	x0, #2215936  // str "\u0421\u0432\u043e\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"
	add	x0, x0, #3520
	bl	sub_38ac0
	mov	x29, x29
	b	L1d0338
L1d0318:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1d0328:
	adrp	x0, #2301952  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0444\u043e\u0442\u043e"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
L1d0338:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1d0648   
sub_1d0648:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2080768
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #589768
	adr	x8, #104
	nop
	str	d0, [sp, #8]
	adrp	x9, #2080768
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	stp	x0, x20, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2080768
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1d06e4   
sub_1d06e4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldr	x19, [x0, #32]
	cbz	x19, L1d0738
	mov	x20, x0
	ldr	x21, [x0, #40]
	adrp	x8, #2457600
	ldr	x0, [x8, #2664]
	adrp	x8, #2433024
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1d0748
	ldr	x1, [x20, #40]
	b	L1d074c
L1d0738:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1d0748:
	mov	x1, #0
L1d074c:
	ldr	x2, [x19, #16]
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 1d0784   
sub_1d0784:
	stp	x28, x27, [sp, #-96]!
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
	adrp	x21, #2433024
	ldr	x24, [x21, #3816]  // sel presentedViewController
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1d0878
	adrp	x8, #2437120
	ldr	x22, [x8, #1296]  // sel isBeingDismissed
	ldr	x23, [x21, #3816]
	mov	x21, x20
L1d07f4:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w27, #0, L1d0884
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x21, x26
	mov	x24, x23
	cbnz	x0, L1d07f4
	mov	x21, x26
	b	L1d087c
L1d0878:
	mov	x21, x20
L1d087c:
	mov	x0, x25
	bl	imp_objc_release
L1d0884:
	adrp	x8, #2433024
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L1d09d0
	adrp	x8, #2461696
	ldr	x0, [x8, #640]
	bl	imp_objc_alloc_init
	mov	x22, x0
	adrp	x8, #2461696
	ldr	x0, [x8, #648]
	adrp	x8, #2453504
	ldr	x1, [x8, #3512]  // sel imagesFilter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3520]  // sel setFilter:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2453504
	ldr	x1, [x8, #3528]  // sel setSelectionLimit:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2461696
	ldr	x0, [x8, #656]
	bl	imp_objc_alloc
	adrp	x8, #2453504
	ldr	x1, [x8, #3536]  // sel initWithConfiguration:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2461696
	ldr	x0, [x8, #664]
	adrp	x8, #2433024
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2433024
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2453504
	ldr	x1, [x8, #3544]  // sel picker:didFinishPicking:
	mov	x0, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2433024
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1d09d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 1d0a00   
sub_1d0a00:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #2301952  // str "image."
	add	x0, x0, #1184
	bl	sub_1ce6d4
	adrp	x8, #2457600
	ldr	x0, [x8, #2568]
	adrp	x8, #2433024
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2174976  // str ""
	add	x2, x2, #2368
	adrp	x3, #2174976  // str "konata.image"
	add	x3, x3, #2816
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2461696
	ldr	x0, [x8, #576]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #3504]  // sel reloadImages
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1d0a98   
sub_1d0a98:
	adrp	x0, #2080768
	ldr	x0, [x0, #808]
	adrp	x1, #2166784
	add	x1, x1, #2464
	b	imp_dispatch_async

// @function 1d0aac   
sub_1d0aac:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2461696
	ldr	x0, [x8, #576]
	adrp	x8, #2433024
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2872]  // sel refresh
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x26, #2457600
	ldr	x0, [x26, #2616]
	adrp	x8, #2433024
	ldr	x21, [x8, #2888]  // sel defaultCenter
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2146304
	nop
	ldr	x23, [x8, #160]
	adrp	x25, #2457600
	ldr	x0, [x25, #2984]
	adrp	x8, #2437120
	ldr	x19, [x8, #848]  // sel mainQueue
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2433024
	ldr	x20, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2166784
	add	x5, x5, #2496
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	mov	x3, #0
	mov	x4, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x26, #2616]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2080768
	ldr	x8, [x8, #616]
	ldr	x22, [x8]
	ldr	x0, [x25, #2984]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x5, #2166784
	add	x5, x5, #2528
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x8, [x8, #608]
	ldr	x22, [x8]
	ldr	x0, [x25, #2984]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x5, #2166784
	add	x5, x5, #2560
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, #0
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1d0c68   
sub_1d0c68:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2461696
	ldr	x0, [x8, #576]
	adrp	x8, #2433024
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2872]  // sel refresh
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1d0cb0   
sub_1d0cb0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4685824
	mov	w9, #1
	strb	w9, [x8, #2536]
	adrp	x8, #2461696
	ldr	x0, [x8, #576]
	adrp	x8, #2433024
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2816]  // sel look
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1d0d04   
sub_1d0d04:
	adrp	x8, #4685824
	strb	wzr, [x8, #2536]
	ret

// @function 1d24c8   
sub_1d24c8:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x3
	mov	x20, x2
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L1d25bc
	adrp	x8, #2449408
	ldr	x23, [x8, #3968]
	adrp	x8, #2072576
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #581880
	str	d0, [sp, #8]
	adr	x8, #36792
	nop
	adrp	x9, #2158592
	add	x9, x9, #2976
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	strb	w22, [sp, #56]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #2437120
	ldr	x1, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	mov	x3, sp
	mov	x0, x23
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L1d25bc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function 1d25ec   
sub_1d25ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1d263c   
sub_1d263c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1d28f0
	adrp	x8, #2428928
	ldr	x22, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	mov	x8, #4636455816377925632
	fmov	d1, x8
	fdiv	d0, d1, d0
	fmov	d8, #1.00000000
	fmin	d9, d0, d8
	adrp	x8, #2449408
	ldr	x0, [x8, #2936]
	adrp	x8, #2428928
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2428928
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2449408
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #2428928
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x23
	mov	v0.16b, v8.16b
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2072576
	ldr	x8, [x8, #760]
	str	x8, [sp]
	nop
	ldr	d0, #581536
	str	d0, [sp, #8]
	adr	x8, #444
	nop
	adrp	x9, #2072576
	add	x9, x9, #2992
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	str	d9, [sp, #40]
	adrp	x8, #2428928
	ldr	x1, [x8, #744]  // sel imageWithActions:
	mov	x2, sp
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x0, #2293760  // str "effect."
	add	x0, x0, #1376
	bl	sub_1ce6d4
	mov	x0, x22
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2174976  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #2293760  // str "effect.png"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x23
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	w26, L1d28d0
	adrp	x8, #2449408
	ldr	x0, [x8, #2568]
	adrp	x8, #2424832
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2293760  // str "effect.png"
	add	x2, x2, #1472
	adrp	x3, #2293760  // str "konata.effect"
	add	x3, x3, #1408
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4677632
	ldr	x0, [x8, #2568]
	str	xzr, [x8, #2568]
	bl	imp_objc_release
	adrp	x8, #4677632
	strb	wzr, [x8, #2576]
	add	x0, x21, #32
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #2293760  // str "\u0421\u0432\u043e\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u044d\u0444\u0444\u0435\u043a\u0442\u0430 \u043f\u043e\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u0430"
	add	x0, x0, #1504
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1d28d0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1d28f0:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release

// @function 1d2914   
sub_1d2914:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #2428928
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fmul	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d3, d1, d0
	adrp	x8, #2428928
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 1d3b1c   
sub_1d3b1c:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #2068480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2445312
	ldr	x0, [x8, #2568]
	adrp	x8, #2420736
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2289664  // str "konata.presets"
	add	x2, x2, #1216
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2445312
	ldr	x0, [x8, #2784]
	adrp	x8, #2420736
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x8, #2445312
	ldr	x0, [x8, #2592]
	adrp	x8, #2420736
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2420736
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1d3d20
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #2420736
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x0, [sp, #40]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1d3d14
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x26, [x8]
	adrp	x28, #2445312
L1d3c34:
	mov	x23, #0
	adrp	x8, #2424832
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2420736
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #32]
L1d3c4c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1d3c64
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L1d3c64:
	ldr	x8, [sp, #56]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x28, #2584]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1d3ce8
	mov	x0, x19
	mov	x1, x27
	adrp	x2, #2248704  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2445312
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w20, L1d3ce8
	ldp	x0, x1, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
L1d3ce8:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L1d3c4c
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1d3c34
L1d3d14:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L1d3d20:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2068480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d3d64
	ldr	x0, [sp, #24]
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L1d3d64:
	bl	imp___stack_chk_fail

// @function 1d3d68   
sub_1d3d68:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2424832
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2232320  // str "image"
	add	x2, x2, #4000
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x20, #2445312
	ldr	x0, [x20, #2632]
	adrp	x8, #2420736
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2420736
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x24, #2445312
	stp	x28, x22, [sp]
	cbz	w0, L1d3ea8
	adrp	x8, #2420736
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x28
	bl	imp_objc_msgSend
	cbz	x0, L1d3ea8
	ldr	x24, [x24, #2664]
	adrp	x0, #2170880  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbnz	x24, L1d3f14
	mov	x27, x24
	adrp	x24, #2445312
	b	L1d3eac
L1d3ea8:
	mov	x27, #0
L1d3eac:
	ldr	x22, [x24, #2664]
	adrp	x8, #2445312
	ldr	x0, [x8, #2888]
	adrp	x8, #2428928
	ldr	x1, [x8, #3352]  // sel dataWithBytesNoCopy:length:freeWhenDone:
	adrp	x2, #1253376
	add	x2, x2, #3642
	mov	w3, #12492
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2784]  // sel imageWithData:scale:
	fmov	d0, #3.00000000
	mov	x0, x22
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L1d3f14:
	adrp	x2, #2174976  // str "name"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x20, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1d3fac
	adrp	x2, #2174976  // str "name"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	ldr	x20, [sp]
	cbz	x0, L1d3fb8
	adrp	x2, #2174976  // str "name"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1d3fd8
L1d3fac:
	mov	w22, #0
	ldr	x20, [sp]
	b	L1d3fbc
L1d3fb8:
	mov	w22, #1
L1d3fbc:
	adrp	x0, #2289664  // str "\u041f\u0440\u0435\u0441\u0435\u0442"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	w22, L1d3fe0
L1d3fd8:
	mov	x0, x25
	bl	imp_objc_release
L1d3fe0:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x22, [x21, #32]
	mov	x0, x19
	bl	sub_1d40ec
	mov	x5, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3608]  // sel presetTile:image:symbol:active:tag:
	adrp	x4, #2162688  // str "photo"
	add	x4, x4, #2080
	mov	x0, x22
	mov	x2, x23
	mov	x3, x24
	ldr	x6, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x21, #32]
	adrp	x8, #2437120
	ldr	x3, [x8, #3616]  // sel presetTapped:
	adrp	x8, #2420736
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	ldr	x2, [x21, #32]
	adrp	x8, #2437120
	ldr	x3, [x8, #3624]  // sel presetHeld:
	adrp	x8, #2420736
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x8, [x21, #32]
	adrp	x9, #2449408
	ldrsw	x9, [x9, #320]
	ldr	x0, [x8, x9]
	adrp	x8, #2424832
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release

// @function 1d40ec   
sub_1d40ec:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2441216
	ldr	x0, [x24, #2568]
	adrp	x8, #2416640
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2416640
	ldr	x23, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2158592  // str "konata.image"
	add	x2, x2, #2816
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2158592  // str "konata.sound"
	add	x2, x2, #2784
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #2441216
	ldr	x0, [x25, #2632]
	adrp	x8, #2416640
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2416640
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x28, #2158592  // str ""
	add	x28, x28, #2368
	cmp	w0, #0
	csel	x0, x20, x28, ne
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [x25, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x21, x28, ne
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2420736
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2228224  // str "image"
	add	x2, x2, #4000
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	csel	x2, x28, x0, eq
	adrp	x8, #2416640
	ldr	x26, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1d429c
	adrp	x2, #2285568  // str "sound"
	add	x2, x2, #1568
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cmp	x0, #0
	csel	x2, x28, x0, eq
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	b	L1d42a0
L1d429c:
	mov	w25, #0
L1d42a0:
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
	mov	x0, x25
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 1d496c   
sub_1d496c:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2064384
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	adrp	x8, #2441216
	ldr	x21, [x8, #2736]
	adrp	x8, #2416640
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	x0, L1d4a38
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x22
L1d4a38:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #21
	b.lo	L1d4a78
	adrp	x8, #2420736
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x19
	mov	w2, #20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
L1d4a78:
	adrp	x28, #2441216
	ldr	x21, [x28, #2632]
	adrp	x8, #2441216
	ldr	x0, [x8, #2872]
	adrp	x8, #2420736
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	nop
	ldr	d1, #573048
	fmul	d0, d0, d1
	fcvtzs	x8, d0
	adrp	x9, #2420736
	ldr	x23, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #2220032  // str "%lld"
	add	x2, x2, #3872
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x0, #2285568  // str "presets"
	add	x0, x0, #1760
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2441216
	ldr	x0, [x8, #2776]
	adrp	x8, #2416640
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2166784  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x0, x24
	mov	x2, x26
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2244608  // str "id"
	add	x8, x8, #3264
	adrp	x9, #2170880  // str "name"
	add	x9, x9, #1792
	stp	x8, x9, [sp, #8]
	stp	x21, x19, [sp, #40]
	adrp	x2, #2228224  // str "image"
	add	x2, x2, #4000
	str	x2, [sp, #24]
	adrp	x0, #2158592  // str "konata.image"
	add	x0, x0, #2816
	mov	x1, x22
	bl	sub_1d4dc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #56]
	adrp	x2, #2285568  // str "sound"
	add	x2, x2, #1568
	str	x2, [sp, #32]
	adrp	x0, #2158592  // str "konata.sound"
	add	x0, x0, #2784
	mov	x1, x22
	bl	sub_1d4dc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #64]
	adrp	x8, #2441216
	ldr	x0, [x8, #2584]
	adrp	x8, #2416640
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #40
	add	x3, sp, #8
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x0, [x8, #2568]
	adrp	x8, #2416640
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_1d3b1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #4072]  // sel arrayByAddingObject:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2285568  // str "konata.presets"
	add	x3, x3, #1216
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x20, x20, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	ldr	x26, [x28, #2632]
	adrp	x0, #2285568  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u043b \u043f\u0440\u0435\u0441\u0435\u0442 \u00ab%@\u00bb"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x19, [sp]
	mov	x0, x26
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3600]  // sel reloadPresets
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #2064384
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d4dbc
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L1d4dbc:
	bl	imp___stack_chk_fail

// @function 1d4dc0   
sub_1d4dc0:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x21, #2158592  // str ""
	add	x21, x21, #2368
	cbz	x0, L1d4f88
	adrp	x8, #2424832
	ldr	x23, [x8, #2504]  // sel pathExtension
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1d4e6c
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1d4e74
L1d4e6c:
	adrp	x23, #2289664  // str "bin"
	add	x23, x23, #352
L1d4e74:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x0, [x8, #2632]
	adrp	x8, #2420736
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x20, x23, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2289664  // str "%@/%@.%@"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2166784  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x28, #2441216
	ldr	x0, [x28, #2776]
	adrp	x8, #2416640
	ldr	x26, [x8, #3864]  // sel defaultManager
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x28, #2776]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #2272]  // sel copyItemAtURL:toURL:error:
	mov	x2, x22
	mov	x3, x25
	mov	x4, #0
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x24, x21, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1d4f88:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 1d5294   
sub_1d5294:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x0, [x0, #32]
	bl	sub_1d40ec
	str	w0, [sp, #4]
	adrp	x8, #2437120
	ldr	x0, [x8, #2776]
	adrp	x8, #2412544
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2162688  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x19, [sp, #40]
	ldr	x0, [x19, #32]
	adrp	x8, #2416640
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2240512  // str "id"
	add	x2, x2, #3264
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x0, #2281472  // str "presets"
	add	x0, x0, #1760
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x0, x20
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2437120
	ldr	x0, [x8, #2784]
	adrp	x8, #2412544
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	bl	sub_1d3b1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2412544
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x0, [sp, #32]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1d5500
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
	adrp	x26, #2240512  // str "id"
	add	x26, x26, #3264
L1d542c:
	mov	x28, #0
	adrp	x8, #2416640
	ldr	x27, [x8, #904]  // sel isEqual:
	adrp	x8, #2412544
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #24]
L1d5444:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1d545c
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L1d545c:
	ldr	x8, [sp, #56]
	ldr	x21, [x8, x28, lsl #3]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [sp, #40]
	ldr	x0, [x8, #32]
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w19, #0, L1d54d4
	ldp	x0, x1, [sp, #16]
	mov	x2, x21
	bl	imp_objc_msgSend
L1d54d4:
	add	x28, x28, #1
	cmp	x28, x25
	b.lo	L1d5444
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1d542c
L1d5500:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x21, #2437120
	ldr	x0, [x21, #2568]
	adrp	x8, #2412544
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2412544
	ldr	x23, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2281472  // str "konata.presets"
	add	x3, x3, #1216
	mov	x1, x23
	ldr	x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	w8, [sp, #4]
	cbz	w8, L1d55f8
	ldr	x0, [x21, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, #2154496  // str ""
	add	x20, x20, #2368
	adrp	x3, #2154496  // str "konata.image"
	add	x3, x3, #2816
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x3, #2154496  // str "konata.sound"
	add	x3, x3, #2784
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x0, [x8, #576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #3504]  // sel reloadImages
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L1d55f8:
	ldr	x8, [sp, #40]
	add	x19, x8, #40
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #2281472  // str "\u041f\u0440\u0435\u0441\u0435\u0442 \u0443\u0434\u0430\u043b\u0451\u043d"
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #3640]  // sel refreshPreview
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #3600]  // sel reloadPresets
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2060288
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d56c8
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L1d56c8:
	bl	imp___stack_chk_fail

// @function 1d6190   
sub_1d6190:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2433024
	ldr	x0, [x8, #2568]
	adrp	x8, #2408448
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2277376  // str "konata.waveColor"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #2632]
	adrp	x8, #2408448
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1d624c
	adrp	x8, #2408448
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.ne	L1d624c
	adrp	x8, #2412544
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2174976  // str "#"
	add	x2, x2, #384
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	b	L1d6250
L1d624c:
	mov	x0, #0
L1d6250:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1d89dc   
sub_1d89dc:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	v8.16b, v0.16b
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3816]  // sel showLevel:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w19, L1d8a98
	adrp	x8, #2424832
	ldr	x0, [x8, #2568]
	adrp	x8, #2400256
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2424832
	ldr	x0, [x8, #2576]
	frinta	d0, d8
	adrp	x8, #2400256
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2142208  // str "konata.offset"
	add	x3, x3, #2144
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_release
L1d8a98:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1d8db0   
sub_1d8db0:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2424832
	ldr	x20, [x8, #2848]
	adrp	x8, #2404352
	ldr	x22, [x8, #48]  // sel buttonWithType:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #2400256
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #2048000
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2400256
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d8, #14.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2404352
	ldr	x23, [x8, #64]  // sel titleLabel
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	fmov	d0, #0.75000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #2400256
	ldr	x1, [x8, #2960]  // sel surface2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2048000
	ldr	x8, [x8, #840]
	ldr	x23, [x8]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2400256
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4631389266797133824
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x19, #40]
	ldr	x3, [x19, #56]
	adrp	x8, #2400256
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x19, #48]
	adrp	x8, #2396160
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 1d95ec   
sub_1d95ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1d963c   
sub_1d963c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1d97c4   
sub_1d97c4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3640]  // sel refreshPreview
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1d9a50   
sub_1d9a50:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	str	x0, [sp, #32]
	adrp	x8, #2043904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	adrp	x8, #2138112  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	str	x0, [sp, #40]
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2420736
	ldr	x0, [x8, #2784]
	adrp	x8, #2396160
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2420736
	ldr	x0, [x8, #2736]
	adrp	x8, #2404352
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #2269184  // str ",\n;"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	str	x20, [sp, #24]
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x20, [sp, #56]
	mov	x0, x20
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1d9cf8
	ldr	x8, [sp, #96]
	adrp	x9, #2396160
	adrp	x10, #2396160
	adrp	x11, #2396160
	ldr	x24, [x8]
	adrp	x8, #2400256
	adrp	x12, #2400256
	adrp	x13, #2396160
	adrp	x14, #2396160
L1d9b74:
	mov	x23, #0
	ldr	x26, [x9, #3680]
	ldr	x27, [x10, #3688]
	ldr	x28, [x11, #2944]
	ldr	x21, [x8, #3656]
	ldr	x8, [x12, #624]
	str	x8, [sp, #48]
	ldr	x22, [x13, #3936]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
	ldr	x8, [x14, #3520]
	str	x8, [sp, #72]
L1d9ba4:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1d9bbc
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L1d9bbc:
	ldr	x8, [sp, #88]
	ldr	x25, [x8, x23, lsl #3]
	adrp	x8, #2420736
	ldr	x0, [x8, #2736]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L1d9c9c
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #17
	b.lo	L1d9c74
	mov	x0, x25
	mov	x1, x21
	mov	w2, #15
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x25
	mov	x1, x21
	mov	w2, #15
	bl	imp_objc_msgSend
	add	x2, x1, x19
	mov	x0, x25
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x19
L1d9c74:
	ldr	x19, [sp, #64]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.hs	L1d9cec
L1d9c9c:
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x20, x23
	b.ne	L1d9ba4
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2396160
	adrp	x10, #2396160
	adrp	x11, #2396160
	adrp	x8, #2400256
	adrp	x12, #2400256
	adrp	x13, #2396160
	adrp	x14, #2396160
	cbnz	x0, L1d9b74
	b	L1d9d04
L1d9cec:
	mov	x0, x25
	bl	imp_objc_release
	b	L1d9d04
L1d9cf8:
	adrp	x8, #2396160
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #72]
L1d9d04:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x0, [x8, #2568]
	adrp	x8, #2396160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2265088  // str "konata.phrases"
	add	x3, x3, #3520
	ldr	x20, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #32]
	add	x0, x8, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	mov	x0, x20
	ldr	x23, [sp, #72]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1d9df0
	adrp	x8, #2420736
	ldr	x22, [x8, #2632]
	adrp	x0, #2265088  // str "\u0424\u0440\u0430\u0437: %lu (\u0434\u043b\u0438\u043d\u043d\u044b\u0435 \u043e\u0431\u0440\u0435\u0437\u0430\u043d\u044b \u0434\u043e %lu \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432)"
	add	x0, x0, #3648
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2400256
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #16
	stp	x0, x8, [sp]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L1d9e1c
L1d9df0:
	adrp	x0, #2265088  // str "\u041f\u0443\u0441\u0442\u043e \u2014 \u0431\u0443\u0434\u0443\u0442 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0435 \u0444\u0440\u0430\u0437\u044b"
	add	x0, x0, #3680
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L1d9e1c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2043904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d9e74
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
L1d9e74:
	bl	imp___stack_chk_fail

// @function 1da050   
sub_1da050:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1da0a0   
sub_1da0a0:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1da354
	adrp	x8, #2396160
	ldr	x22, [x8, #696]  // sel size
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	nop
	ldr	d1, #550284
	fdiv	d0, d1, d0
	fmov	d8, #1.00000000
	fmin	d9, d0, d8
	adrp	x8, #2416640
	ldr	x0, [x8, #2936]
	adrp	x8, #2396160
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2396160
	ldr	x1, [x8, #712]  // sel setScale:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2416640
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #2396160
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x23
	mov	v0.16b, v8.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2039808
	ldr	x8, [x8, #760]
	str	x8, [sp]
	nop
	ldr	d0, #550204
	str	d0, [sp, #8]
	adr	x8, #444
	nop
	adrp	x9, #2039808
	add	x9, x9, #2992
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	str	d9, [sp, #40]
	adrp	x8, #2396160
	ldr	x1, [x8, #744]  // sel imageWithActions:
	mov	x2, sp
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x0, #2260992  // str "tap."
	add	x0, x0, #3712
	bl	sub_1ce6d4
	mov	x0, x22
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2142208  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #2260992  // str "tap.png"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x23
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	w26, L1da33c
	adrp	x8, #2416640
	ldr	x0, [x8, #2568]
	adrp	x8, #2392064
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2260992  // str "tap.png"
	add	x2, x2, #3808
	adrp	x3, #2260992  // str "konata.tapImage"
	add	x3, x3, #3744
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4644864
	ldr	x0, [x8, #2584]
	str	xzr, [x8, #2584]
	bl	imp_objc_release
	adrp	x8, #4644864
	strb	wzr, [x8, #2592]
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #2260992  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438 \u043f\u043e\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u0430"
	add	x0, x0, #3840
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1da33c:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1da354:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release

// @function 1da378   
sub_1da378:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #2396160
	ldr	x21, [x8, #696]  // sel size
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fmul	d8, d0, d1
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fmul	d3, d1, d0
	adrp	x8, #2396160
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	mov	v2.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_msgSend

// @function 1da890   
sub_1da890:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2420736
	ldr	x19, [x8, #680]
	adrp	x8, #2392064
	ldr	x20, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2392064
	ldr	x1, [x8, #3768]  // sel sheetPresentationController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3800]  // sel setPrefersGrabberVisible:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x19
	mov	w2, #0
	bl	sub_1da938
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1da938   
sub_1da938:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1daa18
	cmp	w21, #20
	b.gt	L1daa34
	mov	x0, #0
	mov	w1, #57600
	movk	w1, #1525, lsl #16
	bl	imp_dispatch_time
	mov	x22, x0
	adrp	x8, #2039808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #547976
	str	d0, [sp, #16]
	adr	x8, #4240
	nop
	adrp	x9, #2125824
	add	x9, x9, #3024
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	str	w21, [sp, #56]
	adrp	x1, #2039808
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x22
	bl	imp_dispatch_after
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	b	L1daa34
L1daa18:
	adrp	x8, #2392064
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
L1daa34:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 1daa58   
sub_1daa58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L1daa78
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1daa78:
	adrp	x0, #1884160
	add	x0, x0, #574
	bl	imp_objc_getClass
	adrp	x8, #2396160
	ldr	x19, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #104
	nop
	adrp	x3, #4644864
	add	x3, x3, #2600
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1851392
	add	x0, x0, #2549
	bl	imp_objc_getClass
	adr	x2, #168
	nop
	adrp	x3, #4644864
	add	x3, x3, #2608
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1847296
	add	x0, x0, #3220
	bl	imp_objc_getClass
	adr	x2, #232
	nop
	adrp	x3, #4644864
	add	x3, x3, #2616
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 1daaf4   
sub_1daaf4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4644864
	ldr	x8, [x8, #2600]
	blr	x8
	adrp	x8, #2396160
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1dab4c
	adrp	x0, #4644864
	add	x0, x0, #2624
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1dba64
L1dab4c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1dab58   
sub_1dab58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4644864
	ldr	x8, [x8, #2608]
	blr	x8
	adrp	x8, #2396160
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1dabb0
	adrp	x0, #4644864
	add	x0, x0, #2632
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1dba64
L1dabb0:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1dabbc   
sub_1dabbc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4644864
	ldr	x8, [x8, #2616]
	blr	x8
	adrp	x8, #2396160
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1dac14
	adrp	x0, #4644864
	add	x0, x0, #2640
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeWeak
L1dac14:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1dac20   
sub_1dac20:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1dacb8
	adrp	x8, #2396160
	ldr	x21, [x8, #1464]  // sel isHidden
	nop
	ldr	x22, [x8, #1472]
	nop
	ldr	x23, [x8, #1408]
	nop
	ldr	d8, #547548
	mov	x20, x19
L1dac6c:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1dace0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.mi	L1dace0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x24
	cbnz	x24, L1dac6c
L1dacb8:
	adrp	x8, #2396160
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	cset	w21, ne
	b	L1dace4
L1dace0:
	mov	w21, #0
L1dace4:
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

// @function 1dad10   
sub_1dad10:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2039808
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #547084
	adr	x8, #116
	nop
	str	d0, [sp, #16]
	adrp	x9, #2109440
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #2039808
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 1dadac   
sub_1dadac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2412544
	ldr	x1, [x8, #2616]  // sel stop
	bl	imp_objc_msgSend
	ldp	x2, x0, [x19, #32]
	adrp	x8, #2412544
	ldr	x20, [x8, #3896]  // sel detachNode:
	mov	x1, x20
	bl	imp_objc_msgSend
	ldp	x0, x2, [x19, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
L1dadec:
	adrp	x8, #4644864
	ldr	x9, [x8, #2672]
	subs	x9, x9, #1
	csel	x9, x9, xzr, gt
	str	x9, [x8, #2672]
	b.le	L1dae10
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1dae10:
	mov	x0, #0
	mov	w1, #37888
	movk	w1, #30517, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2039808
	ldr	x1, [x1, #808]
	adrp	x2, #2125824
	add	x2, x2, #2704
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_after
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1dadec

// @function 1dae48   
sub_1dae48:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4644864
	ldr	x8, [x8, #2672]
	cmp	x8, #0
	b.gt	L1dae94
	adrp	x19, #4644864
	ldr	x0, [x19, #2648]
	adrp	x8, #2412544
	ldr	x1, [x8, #3880]  // sel isRunning
	bl	imp_objc_msgSend
	cbz	w0, L1dae94
	ldr	x0, [x19, #2648]
	adrp	x8, #2412544
	ldr	x1, [x8, #2616]  // sel stop
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L1dae94:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1daea0   
sub_1daea0:
	sub	sp, sp, #176
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2404352
	ldr	x1, [x8, #1872]  // sel status
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1dafbc
	adrp	x8, #2416640
	ldr	x0, [x8, #2776]
	adrp	x8, #2392064
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #2142208  // str "konata"
	add	x21, x21, #2656
	mov	x0, x21
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	w24, #1
	mov	x0, x20
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #2260992  // str "sound."
	add	x0, x0, #928
	bl	sub_1ce6d4
	ldr	x22, [x19, #40]
	mov	x0, x21
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #2265088  // str "sound.m4a"
	add	x2, x2, #96
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2360]  // sel moveItemAtURL:toURL:error:
	mov	x0, x20
	mov	x2, x22
	mov	x3, x23
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w22, #0, L1db008
L1dafbc:
	adrp	x8, #2416640
	ldr	x20, [x8, #2560]
	ldr	x0, [x19, #32]
	adrp	x8, #2412544
	ldr	x1, [x8, #3952]  // sel error
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2265088  // str "konata: sound export failed %@"
	add	x2, x2, #128
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	w24, #0
L1db008:
	adrp	x8, #2035712
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #546344
	str	d0, [sp, #24]
	adr	x8, #108
	nop
	adrp	x9, #2121728
	add	x9, x9, #2736
	stp	x8, x9, [sp, #32]
	strb	w24, [sp, #104]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldur	q0, [x19, #88]
	ldur	q1, [x19, #72]
	ldur	q2, [x19, #56]
	stur	q2, [sp, #56]
	stur	q1, [sp, #72]
	stur	q0, [sp, #88]
	adrp	x0, #2035712
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	add	sp, sp, #176
	ret

// @function 1db08c   
sub_1db08c:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldrb	w8, [x0, #88]
	cbz	w8, L1db100
	adrp	x8, #2412544
	ldr	x0, [x8, #2568]
	adrp	x8, #2387968
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2260992  // str "sound.m4a"
	add	x2, x2, #96
	adrp	x3, #2129920  // str "konata.sound"
	add	x3, x3, #2784
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldrb	w8, [x19, #88]
	cmp	w8, #0
	cset	w20, ne
	b	L1db104
L1db100:
	mov	w20, #0
L1db104:
	ldr	x21, [x19, #32]
	ldr	q0, [x19, #64]
	ldr	x8, [x19, #80]
	str	x8, [sp, #16]
	str	q0, [sp]
	mov	x0, sp
	bl	imp_CMTimeGetSeconds
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x20
	blr	x8
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 1db144   
sub_1db144:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2035712
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #546008
	adr	x8, #116
	nop
	str	d0, [sp, #16]
	adrp	x9, #2121728
	add	x9, x9, #2880
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #2035712
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 1db1e0   
sub_1db1e0:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2396160
	ldr	x20, [x8, #720]  // sel duration
	cbz	x0, L1db21c
	sub	x8, x29, #72
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L1db224
L1db21c:
	stp	xzr, xzr, [x29, #-72]
	stur	xzr, [x29, #-56]
L1db224:
	sub	x0, x29, #72
	bl	imp_CMTimeGetSeconds
	mov	v8.16b, v0.16b
	ldr	x0, [x19, #32]
	adrp	x8, #2035712
	ldr	x8, [x8, #72]
	ldr	x2, [x8]
	adrp	x8, #2400256
	ldr	x1, [x8, #2904]  // sel tracksWithMediaType:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	nop
	ldr	d0, #545788
	fcmp	d8, d0
	ccmp	x22, #0, #4, gt
	b.ne	L1db2a0
	ldr	x0, [x19, #40]
	cbz	x0, L1db40c
	ldr	x8, [x0, #16]
	adrp	x1, #2187264  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u044d\u0442\u043e\u0442 \u0437\u0432\u0443\u043a"
	add	x1, x1, #1952
	blr	x8
	b	L1db40c
L1db2a0:
	adrp	x8, #1220608
	ldr	d0, [x8, #3472]
	fcmp	d8, d0
	b.ls	L1db370
	ldr	x0, [x19, #48]
	adrp	x8, #2387968
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L1db40c
	adrp	x8, #2416640
	ldr	x0, [x8, #720]
	adrp	x8, #2387968
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #2408448
	ldr	x1, [x8, #3968]  // sel setAsset:
	bl	imp_objc_msgSend
	adrp	x8, #2408448
	ldr	x1, [x8, #3976]  // sel setTotal:
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x2, [x19, #40]
	adrp	x8, #2396160
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2387968
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, #48]
	mov	x1, x20
	mov	w2, #0
	bl	sub_1da938
	mov	x0, x20
	b	L1db408
L1db370:
	ldr	x21, [x19, #32]
	cbz	x21, L1db38c
	add	x8, sp, #80
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L1db394
L1db38c:
	stp	xzr, xzr, [sp, #80]
	str	xzr, [sp, #96]
L1db394:
	adrp	x8, #2035712
	ldr	x8, [x8, #1104]
	ldr	q0, [x8]
	str	q0, [sp, #48]
	ldr	x8, [x8, #16]
	str	x8, [sp, #64]
	add	x8, sp, #104
	add	x0, sp, #48
	add	x1, sp, #80
	bl	imp_CMTimeRangeMake
	adrp	x8, #2035712
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #545396
	adr	x8, #84
	nop
	str	d0, [sp, #16]
	adrp	x9, #2121728
	add	x9, x9, #2832
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x1, sp, #104
	add	x2, sp, #8
	mov	x0, x21
	bl	sub_1cd8a0
	ldr	x0, [sp, #40]
L1db408:
	bl	imp_objc_release
L1db40c:
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #240
	ret

// @function 1db424   
sub_1db424:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	ldr	x19, [x0, #32]
	cbz	x19, L1db4ac
	tbz	w1, #0, L1db4c4
	mov	v8.16b, v0.16b
	adrp	x8, #2412544
	ldr	x21, [x8, #2632]
	adrp	x0, #2256896  // str "\u0421\u0432\u043e\u0439 \u0437\u0432\u0443\u043a: %.1f \u0441"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d8, [sp]
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
	b	L1db4ec
L1db4ac:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	ret
L1db4c4:
	adrp	x0, #2187264  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0437\u0432\u0443\u043a"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
L1db4ec:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 1db508   
sub_1db508:
	sub	sp, sp, #112
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2035712
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #545040
	adr	x8, #128
	nop
	str	d0, [sp, #16]
	adrp	x9, #2121728
	add	x9, x9, #2928
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	str	x19, [sp, #64]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldrb	w8, [x20, #56]
	strb	w8, [sp, #72]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #2035712
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	add	sp, sp, #112
	ret

// @function 1db5b4   
sub_1db5b4:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	adrp	x8, #2035712
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	ldr	x0, [x0, #32]
	adrp	x8, #2387968
	ldr	x22, [x8, #3176]  // sel view
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1db91c
	ldr	x0, [x20, #32]
	adrp	x8, #2387968
	ldr	x1, [x8, #3816]  // sel presentedViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x23, L1dba14
	ldr	x8, [x20, #56]
	sub	x8, x8, #3
	cmp	x8, #2
	b.hs	L1db960
	adrp	x8, #2416640
	ldr	x0, [x8, #728]
	adrp	x8, #2387968
	ldr	x21, [x8, #3184]  // sel new
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x0, [x8, #736]
	adrp	x8, #2408448
	ldr	x1, [x8, #3992]  // sel sortDescriptorWithKey:ascending:
	adrp	x2, #2260992  // str "creationDate"
	add	x2, x2, #224
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp]
	adrp	x8, #2412544
	ldr	x0, [x8, #2592]
	adrp	x8, #2387968
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	w25, #1
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #4000]  // sel setSortDescriptors:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2412544
	ldr	x0, [x8, #2680]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x20, #32]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d0, d2, d0
	fmov	d1, #3.00000000
	fdiv	d0, d0, d1
	frintm	d8, d0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x1, [x8, #4008]  // sel setItemSize:
	mov	x0, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2387968
	ldr	x1, [x8, #3256]  // sel setMinimumLineSpacing:
	fmov	d8, #2.00000000
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2387968
	ldr	x1, [x8, #3248]  // sel setMinimumInteritemSpacing:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2416640
	ldr	x0, [x8, #744]
	bl	imp_objc_alloc
	adrp	x8, #2408448
	ldr	x1, [x8, #4016]  // sel initWithCollectionViewLayout:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	ldrb	w2, [x20, #64]
	adrp	x8, #2408448
	ldr	x1, [x8, #4024]  // sel setVideos:
	bl	imp_objc_msgSend
	ldr	x2, [x20, #32]
	adrp	x8, #2408448
	ldr	x1, [x8, #3408]  // sel setHost:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x2, [x20, #48]
	adrp	x8, #2408448
	ldr	x1, [x8, #4032]  // sel setOnImage:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldrb	w8, [x20, #64]
	adrp	x9, #2260992  // str "\u0417\u0432\u0443\u043a \u0438\u0437 \u0432\u0438\u0434\u0435\u043e"
	add	x9, x9, #256
	adrp	x10, #2256896  // str "\u0424\u043e\u0442\u043e \u043a\u043e\u043d\u0430\u0442\u044b"
	add	x10, x10, #992
	cmp	w8, #0
	csel	x0, x10, x9, eq
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x0, [x8, #752]
	ldrb	w8, [x20, #64]
	cmp	w8, #0
	cinc	x2, x25, ne
	adrp	x8, #2408448
	ldr	x1, [x8, #4040]  // sel fetchAssetsWithMediaType:options:
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #4048]  // sel setPhotos:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x1, [x8, #3416]  // sel photos
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [x20, #40]
	cbz	x24, L1db9ac
	adrp	x8, #2396160
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x23, [x20, #32]
	adrp	x8, #2412544
	ldr	x0, [x8, #3008]
	bl	imp_objc_alloc
	adrp	x8, #2404352
	ldr	x1, [x8, #4072]  // sel initWithRootViewController:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x23
	mov	x2, x20
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L1db9f4
L1db91c:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #2035712
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dba4c
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release
L1db960:
	ldr	x0, [x20, #40]
	cbz	x0, L1dba14
	ldr	x2, [x0, #16]
	ldr	x8, [sp, #8]
	adrp	x9, #2035712
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dba4c
	adrp	x1, #2260992  // str "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u043a \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u043c \u0444\u043e\u0442\u043e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 iOS"
	add	x1, x1, #192
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	br	x2
L1db9ac:
	cbz	x23, L1db9fc
	ldrb	w8, [x20, #64]
	cbz	w8, L1db9cc
	adrp	x0, #2260992  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b\u0445 \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #288
	bl	sub_38ac0
	mov	x29, x29
	b	L1db9dc
L1db9cc:
	adrp	x0, #2260992  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b\u0445 \u0444\u043e\u0442\u043e"
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
L1db9dc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x23, #16]
	mov	x0, x23
	mov	x1, x20
	blr	x8
L1db9f4:
	mov	x0, x20
	bl	imp_objc_release
L1db9fc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1dba14:
	ldr	x8, [sp, #8]
	adrp	x9, #2035712
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dba4c
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	ret
L1dba4c:
	bl	imp___stack_chk_fail

// @function 1dba50   
sub_1dba50:
	ldp	x8, x1, [x0, #32]
	ldr	w9, [x0, #48]
	add	w2, w9, #1
	mov	x0, x8
	b	sub_1da938

// @function 1dba64   
sub_1dba64:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [x20]
	cbnz	x0, L1dbab8
	adrp	x8, #2412544
	ldr	x0, [x8, #3640]
	adrp	x8, #2396160
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20]
	str	x0, [x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20]
L1dbab8:
	adrp	x8, #2387968
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1dca9c   
sub_1dca9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2400256
	ldr	x21, [x8, #1512]  // sel source
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1dcaf4
	adrp	x8, #2428928
	ldr	x1, [x8, #3872]
	mov	x0, x21
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1dcaf4:
	adrp	x8, #2387968
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4636672
	ldr	x0, [x8, #2680]
	adrp	x8, #2387968
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1dcb38   
sub_1dcb38:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L1dcb60
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1dcb60:
	bl	sub_1dcbf8
	adrp	x8, #2408448
	ldr	x0, [x8, #2616]
	adrp	x8, #2383872
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2097152
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #2408448
	ldr	x0, [x8, #2984]
	adrp	x8, #2387968
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2117632
	add	x5, x5, #3072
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

// @function 1dcbf8   
sub_1dcbf8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #2408448
	ldr	x0, [x21, #2568]
	adrp	x8, #2383872
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2125824  // str "fun.motionBlur"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	adrp	x8, #4636672
	strb	w0, [x8, #2688]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	adrp	x8, #4636672
	strb	w0, [x8, #2689]
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1dcc90   
sub_1dcc90:
	sub	sp, sp, #272
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	adrp	x8, #2031616
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	bl	sub_1dcbf8
	adrp	x8, #4636672
	ldrb	w8, [x8, #2688]
	cbnz	w8, L1dcd7c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #4636672
	ldr	x0, [x8, #2680]
	adrp	x8, #2387968
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2383872
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1dcd74
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
L1dcd20:
	mov	x23, #0
L1dcd24:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1dcd3c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1dcd3c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	sub_1dca9c
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	L1dcd24
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1dcd20
L1dcd74:
	mov	x0, x19
	bl	imp_objc_release
L1dcd7c:
	ldur	x8, [x29, #-56]
	adrp	x9, #2031616
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dcdac
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	add	sp, sp, #272
	ret
L1dcdac:
	bl	imp___stack_chk_fail

// @function 1dcdb0   
sub_1dcdb0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #1843200
	add	x0, x0, #346
	bl	imp_objc_getClass
	adrp	x8, #2387968
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	adr	x2, #24
	nop
	adrp	x3, #4636672
	add	x3, x3, #2704
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 1dcde4   
sub_1dcde4:
	sub	sp, sp, #400
	stp	d13, d12, [sp, #256]
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x19, x0
	adrp	x8, #2031616
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #4636672
	ldr	x8, [x8, #2704]
	blr	x8
	adrp	x8, #4636672
	ldrb	w8, [x8, #2688]
	cbz	w8, L1dd724
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #2428928
	ldr	x1, [x21, #3872]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L1dd71c
	adrp	x8, #2383872
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fcmp	d2, d0
	b.mi	L1dd71c
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fcmp	d3, d0
	b.mi	L1dd71c
	adrp	x8, #2387968
	ldr	x23, [x8, #1280]  // sel window
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1dd71c
	mov	x20, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x19
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, L1dd71c
	adrp	x8, #2408448
	ldr	x0, [x8, #3080]
	adrp	x8, #2383872
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1dd71c
	adrp	x8, #2408448
	ldr	x0, [x8, #2896]
	adrp	x8, #2387968
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #2456]  // sel isLowPowerModeEnabled
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w20, #0, L1dd71c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x0, L1dcff4
	adrp	x8, #2387968
	ldr	x25, [x8, #520]  // sel hasPrefix:
	adrp	x26, #2134016  // str "CLD"
	add	x26, x26, #768
	mov	x27, x22
L1dcf90:
	mov	x0, x27
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w28, #0, L1dd0d4
	mov	x0, x27
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x20
	cbnz	x20, L1dcf90
	mov	x0, #0
L1dcff4:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x8, #2424832
	ldr	x1, [x8, #3880]
	str	x0, [sp, #24]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1dd07c
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #2383872
	ldr	x26, [x8, #648]  // sel doubleValue
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	fabs	d0, d0
	fabd	d0, d8, d0
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.pl	L1dd07c
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.gt	L1dd370
	b	L1dd71c
L1dd07c:
	ldp	x0, x1, [sp, #24]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2383872
	ldr	x27, [x8, #616]  // sel containsString:
	adrp	x2, #2252800  // str "FeedTableView"
	add	x2, x2, #576
	mov	x22, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1dd0cc
	adrp	x8, #2379776
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2252800  // str "TTKStory2FeedCollectionView"
	add	x2, x2, #608
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1dd0dc
L1dd0cc:
	mov	w28, #1
	b	L1dd0e0
L1dd0d4:
	mov	x0, x27
	b	L1dd718
L1dd0dc:
	mov	w28, #0
L1dd0e0:
	adrp	x8, #2392064
	ldr	x26, [x8, #2496]  // sel delegate
	adrp	x8, #2379776
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	ldr	x0, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L1dd164
	ldr	x0, [sp, #24]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1dd168
	eor	w8, w28, #0x1
	tbz	w8, #0, L1dd168
	str	x0, [sp, #8]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2195456  // str "Comment"
	add	x2, x2, #1024
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	orr	w8, w28, w26
	tbnz	w8, #0, L1dd170
	b	L1dd178
L1dd164:
	mov	x0, #0
L1dd168:
	str	x0, [sp, #8]
	tbz	w28, #0, L1dd178
L1dd170:
	mov	w26, #1
	b	L1dd2d4
L1dd178:
	ldr	x0, [sp, #24]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1dd2d0
	mov	x27, x0
	adrp	x8, #2404352
	ldr	x0, [x8, #3080]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldp	x1, x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w20, #0, L1dd2d0
	ldr	x0, [sp, #24]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2383872
	ldr	x27, [x8, #168]  // sel contentSize
	ldr	x0, [sp, #24]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v10.16b, v1.16b
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v12.16b, v3.16b
	ldr	x0, [sp, #24]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	nop
	ldr	d0, #537952
	fmul	d13, d12, d0
	fmul	d12, d2, d0
	fcmp	d10, d13
	b.gt	L1dd290
	fcmp	d11, d12
	b.gt	L1dd290
	adrp	x8, #2400256
	ldr	x1, [x8, #432]  // sel isPagingEnabled
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	cbz	w0, L1dd2d0
L1dd290:
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	nop
	ldr	d0, #537784
	fmul	d0, d9, d0
	fcmp	d3, d0
	b.lt	L1dd2d0
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	nop
	ldr	d0, #537496
	fmul	d0, d8, d0
	fcmp	d2, d0
	b.ge	L1dd658
L1dd2d0:
	mov	w26, #0
L1dd2d4:
	ldr	x0, [sp, #24]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1dd34c
	adrp	x8, #2424832
	ldr	x23, [x8, #3880]
	adrp	x8, #2404352
	ldr	x24, [x8, #2576]
	bl	imp_CACurrentMediaTime
	fneg	d1, d0
	cmp	w26, #0
	fcsel	d0, d0, d1, ne
	adrp	x8, #2379776
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [sp, #24]
	mov	x1, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
L1dd34c:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	cbz	w26, L1dd71c
L1dd370:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4632576
	ldr	x0, [x8, #2680]
	adrp	x8, #2383872
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1dd474
	ldr	x8, [sp, #64]
	ldr	x28, [x8]
	adrp	x8, #2396160
	adrp	x9, #2396160
L1dd3cc:
	mov	x24, #0
	ldr	x25, [x8, #1512]
	ldr	x26, [x9, #4032]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L1dd3e0:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1dd3f8
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1dd3f8:
	ldr	x8, [sp, #56]
	ldr	x27, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	cmp	x20, x8
	b.eq	L1dd714
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.gt	L1dd714
	mov	x0, x27
	bl	sub_1dca9c
	add	x24, x24, #1
	cmp	x22, x24
	b.ne	L1dd3e0
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x23
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2396160
	adrp	x9, #2396160
	cbnz	x0, L1dd3cc
L1dd474:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x0, [x8, #760]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #160]  // sel frame
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #1280]  // sel live
	bl	imp_objc_msgSend
	cbz	w0, L1dd714
	adrp	x8, #2396160
	ldr	x1, [x8, #1600]  // sel setSource:
	mov	x0, x23
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x2, x23
	ldr	x3, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x21, #3872]
	ldr	x0, [sp, #24]
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #4632576
	ldr	x0, [x8, #2680]
	cbnz	x0, L1dd574
	adrp	x8, #2404352
	ldr	x0, [x8, #3640]
	adrp	x8, #2400256
	ldr	x1, [x8, #2128]  // sel hashTableWithOptions:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x20, #4632576
	ldr	x8, [x20, #2680]
	str	x0, [x20, #2680]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2680]
L1dd574:
	adrp	x8, #2379776
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #4632576
	ldr	w9, [x8, #2712]
	add	w10, w9, #1
	str	w10, [x8, #2712]
	cmp	w9, #2
	b.gt	L1dd5e0
	adrp	x8, #2404352
	ldr	x21, [x8, #2560]
	ldp	x0, x1, [sp, #24]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2252800  // str "motion blur: over %@"
	add	x2, x2, #544
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1dd5e0:
	adrp	x20, #4632576
	ldr	x8, [x20, #2696]
	cbnz	x8, L1dd714
	adrp	x8, #2404352
	ldr	x21, [x8, #3576]
	adrp	x8, #2408448
	ldr	x0, [x8, #768]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2387968
	ldr	x3, [x8, #1584]  // sel tick:
	nop
	ldr	x1, [x8, #1592]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #2696]
	str	x0, [x20, #2696]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4632576
	ldrb	w8, [x8, #2689]
	cbz	w8, L1dd6a4
	fmov	s0, #20.00000000
	fmov	s1, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	b	L1dd6b8
L1dd658:
	mov	w26, #1
	fcmp	d10, d13
	b.gt	L1dd2d4
	fcmp	d11, d12
	b.le	L1dd2d4
	adrp	x8, #2400256
	ldr	x1, [x8, #432]  // sel isPagingEnabled
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1dd2d0
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	nop
	ldr	d0, #536568
	fmul	d0, d8, d0
	fcmp	d2, d0
	b.lt	L1dd170
	b	L1dd2d0
L1dd6a4:
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
L1dd6b8:
	ldr	x0, [x20, #2696]
	adrp	x8, #2387968
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
	ldr	x20, [x20, #2696]
	adrp	x8, #2404352
	ldr	x0, [x8, #3584]
	adrp	x8, #2387968
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #2387968
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1dd714:
	mov	x0, x23
L1dd718:
	bl	imp_objc_release
L1dd71c:
	mov	x0, x19
	bl	imp_objc_release
L1dd724:
	ldur	x8, [x29, #-144]
	adrp	x9, #2027520
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dd768
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	ldp	d13, d12, [sp, #256]
	add	sp, sp, #400
	ret
L1dd768:
	bl	imp___stack_chk_fail
	b	L1dd778
	b	L1dd778
	b	L1dd778
L1dd778:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1dd724

// @function 1dd784   
sub_1dd784:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #2252800  // str "screamer.image"
	add	x0, x0, #640
	bl	sub_1dd7c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w19, ne
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1dd7c0   
sub_1dd7c0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2404352
	ldr	x19, [x8, #2568]
	adrp	x8, #2379776
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2379776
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
	adrp	x8, #2404352
	ldr	x0, [x8, #2632]
	adrp	x8, #2379776
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1dd928
	adrp	x8, #2379776
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1dd928
	adrp	x0, #2138112  // str "screamer"
	add	x0, x0, #128
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2404352
	ldr	x0, [x8, #2776]
	adrp	x8, #2379776
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2008]  // sel fileExistsAtPath:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x21, xzr, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L1dd92c
L1dd928:
	mov	x20, #0
L1dd92c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1dd94c   
sub_1dd94c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #2252800  // str "screamer.sound"
	add	x0, x0, #672
	bl	sub_1dd7c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w19, ne
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1dd98c   
sub_1dd98c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x20, #4632576
	ldr	x0, [x20, #2720]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1dda78
	str	xzr, [x20, #2720]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2404352
	ldr	x20, [x8, #2744]
	adrp	x21, #2027520
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	nop
	ldr	d8, #535652
	str	d8, [sp, #48]
	adr	x8, #15940
	nop
	adrp	x9, #2027520
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x21, [sp]
	str	d8, [sp, #8]
	adr	x8, #15920
	nop
	adrp	x9, #2027520
	add	x9, x9, #3584
	stp	x8, x9, [sp, #16]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #2383872
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	nop
	ldr	d0, #535804
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x20, #4632576
	ldr	x0, [x20, #2728]
	adrp	x8, #2400256
	ldr	x1, [x8, #2616]  // sel stop
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2728]
	str	xzr, [x20, #2728]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L1dda78:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret

// @function 1dda98   
sub_1dda98:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #480
	adrp	x8, #2027520
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4632576
	ldr	x8, [x8, #2720]
	cbnz	x8, L1de28c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2404352
	ldr	x0, [x8, #2992]
	adrp	x8, #2383872
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2379776
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #240
	mov	x0, x20
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1ddc00
	ldr	x8, [sp, #288]
	ldr	x25, [x8]
	adrp	x9, #2379776
	adrp	x10, #2379776
	adrp	x8, #2383872
	adrp	x26, #2404352
L1ddb60:
	mov	x27, #0
	ldr	x24, [x9, #2928]
	ldr	x21, [x10, #2936]
	mov	x19, x8
	ldr	x22, [x8, #1520]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1ddb7c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1ddb94
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1ddb94:
	ldr	x8, [sp, #280]
	ldr	x23, [x8, x27, lsl #3]
	ldr	x0, [x26, #3000]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ddbcc
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1ddc08
L1ddbcc:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L1ddb7c
	add	x2, sp, #272
	sub	x3, x29, #240
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2379776
	adrp	x10, #2379776
	mov	x8, x19
	cbnz	x0, L1ddb60
L1ddc00:
	mov	x0, x20
	b	L1de288
L1ddc08:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1de28c
	adrp	x0, #2252800  // str "screamer.image"
	add	x0, x0, #640
	bl	sub_1dd7c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	cbz	x0, L1ddc90
	adrp	x8, #2404352
	ldr	x21, [x8, #2664]
	adrp	x8, #2383872
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x20, L1ddcac
	mov	x22, x20
	b	L1ddc94
L1ddc90:
	mov	x22, #0
L1ddc94:
	bl	sub_1c4488
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
L1ddcac:
	adrp	x8, #2404352
	ldr	x0, [x8, #3424]
	bl	imp_objc_alloc
	adrp	x8, #2387968
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	str	x19, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2027520
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	nop
	ldr	d1, #915576
	fadd	d0, d0, d1
	adrp	x8, #2387968
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x19, #2404352
	ldr	x0, [x19, #2696]
	adrp	x8, #2379776
	ldr	x25, [x8, #4008]  // sel blackColor
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2379776
	ldr	x27, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2404352
	ldr	x0, [x8, #3104]
	adrp	x8, #2379776
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x19, #2696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2379776
	ldr	x26, [x8, #3176]  // sel view
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2404352
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	adrp	x8, #2379776
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2379776
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x25
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2404352
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	mov	x27, x0
	adrp	x8, #2408448
	ldr	x0, [x8, #776]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2404352
	ldr	x3, [x8, #64]  // sel tap
	adrp	x8, #2383872
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2387968
	ldr	x1, [x8, #400]  // sel setRootViewController:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #4632576
	add	x0, x0, #2720
	mov	x1, x22
	bl	imp_objc_storeStrong
	nop
	ldr	d0, #534580
	add	x8, sp, #224
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldp	q0, q1, [sp, #224]
	stp	q0, q1, [sp, #176]
	ldr	q0, [sp, #256]
	str	q0, [sp, #208]
	adrp	x8, #2379776
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #176
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2404352
	ldr	x26, [x8, #2744]
	adrp	x19, #2027520
	ldr	x19, [x19, #768]
	str	x19, [sp, #136]
	nop
	ldr	d8, #534224
	str	d8, [sp, #144]
	adr	x8, #852
	nop
	adrp	x9, #2027520
	add	x9, x9, #2368
	stp	x8, x9, [sp, #152]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #168]
	str	x19, [sp, #96]
	str	d8, [sp, #104]
	adr	x8, #900
	nop
	adrp	x9, #2027520
	add	x9, x9, #3584
	stp	x8, x9, [sp, #112]
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #128]
	adrp	x8, #2383872
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	nop
	ldr	d0, #535684
	fmov	d1, xzr
	add	x3, sp, #136
	add	x4, sp, #96
	mov	x0, x26
	mov	w2, #131072
	bl	imp_objc_msgSend
	adrp	x8, #2404352
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2383872
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x0, #2248704  // str "screamer.sound"
	add	x0, x0, #672
	bl	sub_1dd7c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x20, [sp, #24]
	cbz	x0, L1de080
	adrp	x8, #2400256
	ldr	x0, [x8, #2888]
	adrp	x8, #2383872
	ldr	x1, [x8, #352]  // sel dataWithContentsOfURL:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2400256
	ldr	x0, [x8, #3744]
	bl	imp_objc_alloc
	mov	x27, x0
	cbz	x26, L1de090
	mov	w19, #0
	mov	x28, x26
	b	L1de0a8
L1de080:
	adrp	x8, #2400256
	ldr	x0, [x8, #3744]
	bl	imp_objc_alloc
	mov	x27, x0
L1de090:
	bl	sub_1c4508
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x26, #0
	mov	w19, #1
L1de0a8:
	str	xzr, [sp, #88]
	adrp	x8, #2383872
	ldr	x1, [x8, #3384]  // sel initWithData:error:
	add	x3, sp, #88
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x20, #4628480
	ldr	x0, [x20, #2728]
	str	x21, [x20, #2728]
	bl	imp_objc_release
	cbz	w19, L1de0f0
	mov	x0, x28
	bl	imp_objc_release
L1de0f0:
	ldr	x0, [x20, #2728]
	adrp	x8, #2383872
	ldr	x1, [x8, #3392]  // sel setVolume:
	fmov	s0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2728]
	adrp	x8, #2396160
	ldr	x1, [x8, #2792]  // sel prepareToPlay
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2728]
	adrp	x8, #2383872
	ldr	x1, [x8, #3400]  // sel play
	bl	imp_objc_msgSend
	ldr	x8, [x20, #2728]
	adrp	x19, #2400256
	cbz	x8, L1de13c
	adrp	x8, #2375680
	ldr	x28, [x8, #2712]  // sel log:
	b	L1de184
L1de13c:
	ldr	x21, [x19, #2560]
	adrp	x8, #2379776
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2375680
	ldr	x28, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2248704  // str "screamer: no sound (%@)"
	add	x2, x2, #704
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1de184:
	ldr	x0, [x19, #2560]
	adrp	x8, #2248704  // str "own picture"
	add	x8, x8, #768
	adrp	x9, #2125824  // str "konata"
	add	x9, x9, #2656
	ldr	x19, [sp, #32]
	cmp	x19, #0
	csel	x8, x9, x8, eq
	adrp	x9, #2248704  // str "own sound"
	add	x9, x9, #800
	adrp	x10, #2248704  // str "konata sound"
	add	x10, x10, #832
	cmp	x25, #0
	csel	x9, x10, x9, eq
	stp	x8, x9, [sp]
	adrp	x2, #2248704  // str "screamer: shown (%@, %@)"
	add	x2, x2, #736
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #27904
	movk	w1, #19836, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	str	d8, [sp, #56]
	adr	x10, #540
	nop
	adrp	x8, #2023424
	add	x8, x8, #2368
	stp	x10, x8, [sp, #64]
	str	x22, [sp, #80]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x1, #2023424
	ldr	x1, [x1, #808]
	add	x2, sp, #48
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
L1de288:
	bl	imp_objc_release
L1de28c:
	ldur	x8, [x29, #-112]
	adrp	x9, #2023424
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1de2c8
	add	sp, sp, #480
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1de2c8:
	bl	imp___stack_chk_fail

// @function 1de2cc   
sub_1de2cc:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	fmov	d0, #1.25000000
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2375680
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1de324   
sub_1de324:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2400256
	adrp	x9, #2023424
	ldr	x9, [x9, #768]
	ldr	x19, [x8, #2744]
	str	x9, [sp, #8]
	nop
	ldr	d0, #533236
	adr	x8, #100
	nop
	str	d0, [sp, #16]
	adrp	x9, #2023424
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2379776
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #1245184
	ldr	d0, [x8, #824]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x0, x19
	mov	w2, #196608
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1de3b4   
sub_1de3b4:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	nop
	ldr	d0, #533524
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2375680
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1de410   
sub_1de410:
	adrp	x8, #4628480
	ldr	x8, [x8, #2720]
	ldr	x9, [x0, #32]
	cmp	x8, x9
	b.eq	L1de428
	ret
L1de428:
	b	sub_1dd98c

// @function 1de540   
sub_1de540:
	ldr	x0, [x0, #32]
	adrp	x8, #2379776
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 1de554   
sub_1de554:
	ldr	x0, [x0, #32]
	adrp	x8, #2375680
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	b	imp_objc_msgSend

// @function 1de5b0   
sub_1de5b0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #2023424
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #2400256
	ldr	x0, [x8, #2992]
	adrp	x8, #2379776
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2375680
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1de814
	ldr	x8, [sp, #128]
	adrp	x9, #2375680
	adrp	x10, #2375680
	ldr	x23, [x8]
	adrp	x8, #2379776
	adrp	x11, #2379776
	adrp	x27, #2400256
	adrp	x28, #2379776
	stp	x26, x19, [sp, #16]
	str	x23, [sp, #8]
L1de678:
	mov	x24, #0
	ldr	x21, [x9, #2928]
	ldr	x22, [x10, #2936]
	ldr	x9, [x8, #1520]
	ldr	x8, [x11, #960]
	stp	x8, x9, [sp, #32]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1de698:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1de6b0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1de6b0:
	ldr	x8, [sp, #120]
	ldr	x25, [x8, x24, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1de6e8
	mov	x0, x25
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	cbz	x0, L1de6f8
L1de6e8:
	add	x24, x24, #1
	cmp	x24, x20
	b.ne	L1de698
	b	L1de7c4
L1de6f8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1de7ac
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
L1de73c:
	mov	x19, #0
	ldr	x26, [x28, #968]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1de74c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1de764
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1de764:
	ldr	x8, [sp, #56]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1de7f8
	add	x19, x19, #1
	cmp	x28, x19
	b.ne	L1de74c
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x25
	ldr	x26, [sp, #16]
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #2379776
	cbnz	x0, L1de73c
L1de7ac:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #24]
	ldr	x23, [sp, #8]
	adrp	x27, #2400256
	b	L1de6e8
L1de7c4:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, #0
	adrp	x9, #2375680
	adrp	x10, #2375680
	adrp	x8, #2379776
	adrp	x11, #2379776
	cbnz	x0, L1de678
	b	L1de818
L1de7f8:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #24]
	b	L1de818
L1de814:
	mov	x21, #0
L1de818:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2023424
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1de85c
	mov	x0, x21
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L1de85c:
	bl	imp___stack_chk_fail

// @function 1de860   
sub_1de860:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2248704  // str "cld_alarm_light"
	add	x8, x8, #1024
	adrp	x9, #2248704  // str "cld_alarm_dark"
	add	x9, x9, #992
	cmp	w0, #0
	csel	x0, x9, x8, ne
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2400256
	ldr	x0, [x24, #2624]
	adrp	x8, #2375680
	ldr	x23, [x8, #2912]  // sel mainBundle
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #2208]  // sel pathForResource:ofType:
	adrp	x3, #2174976  // str "jpg"
	add	x3, x3, #32
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x28, #2400256
	cbz	x20, L1de920
	ldr	x0, [x28, #2664]
	adrp	x8, #2375680
	ldr	x22, [x8, #3840]  // sel imageWithContentsOfFile:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L1dea10
	b	L1de92c
L1de920:
	mov	x21, #0
	adrp	x8, #2375680
	ldr	x22, [x8, #3840]  // sel imageWithContentsOfFile:
L1de92c:
	ldr	x0, [x24, #2624]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #152]  // sel bundlePath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2375680
	ldr	x25, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #2248704  // str "Frameworks"
	add	x2, x2, #1056
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #2248704  // str ".jpg"
	add	x2, x2, #1088
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #2664]
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x21, x22
L1dea10:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 1dea40   
sub_1dea40:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	adrp	x8, #4628480
	ldr	x8, [x8, #2736]
	cbnz	x8, L1df354
	bl	sub_1de5b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #72]  // sel windowScene
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1df344
	adrp	x8, #2383872
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x24, x0
	cmp	x0, #1
	cset	w21, ne
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	sub_1de860
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1deafc
	mov	x0, x20
	bl	imp_objc_retain
	b	L1deb10
L1deafc:
	cmp	x24, #1
	cset	w0, eq
	bl	sub_1de860
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1deb10:
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2379776
	ldr	x20, [x8, #696]  // sel size
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L1df320
	str	x24, [sp, #64]
	adrp	x8, #2400256
	ldr	x0, [x8, #3424]
	bl	imp_objc_alloc
	adrp	x8, #2383872
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	str	x22, [sp, #24]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2023424
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	adrp	x8, #1245184
	ldr	d1, [x8, #832]
	fadd	d0, d0, d1
	adrp	x8, #2383872
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x8, #2400256
	ldr	x0, [x8, #2696]
	mov	x25, x8
	adrp	x8, #2375680
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2375680
	ldr	x26, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x24
	mov	x1, x26
	str	x26, [sp, #48]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x0, [x8, #3104]
	adrp	x8, #2375680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	str	x0, [sp, #72]
	ldr	x0, [x25, #2696]
	adrp	x8, #2379776
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	str	x1, [sp, #56]
	nop
	ldr	d1, #531036
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #3176]  // sel view
	str	x1, [sp, #80]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2375680
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d0, d2, d0
	nop
	ldr	d1, #530972
	fmin	d8, d0, d1
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	fmul	d9, d1, d8
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2400256
	ldr	x0, [x8, #2648]
	fdiv	d9, d9, d0
	bl	imp_objc_alloc
	adrp	x8, #2375680
	ldr	x1, [x8, #3088]  // sel initWithImage:
	str	x23, [sp, #16]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2383872
	ldr	x26, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x26
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	str	x19, [sp, #32]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2379776
	ldr	x20, [x8, #200]  // sel setCenter:
	mov	x0, x25
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x23, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x25
	mov	x1, x23
	mov	w2, #45
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2375680
	ldr	x28, [x8, #2992]  // sel setCornerRadius:
	fmov	d8, #14.00000000
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2023424
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2375680
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2400256
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #2404352
	ldr	x0, [x8, #784]
	adrp	x8, #2375680
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2400256
	ldr	x3, [x8, #80]  // sel press
	adrp	x8, #2379776
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldp	x19, x1, [sp, #72]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2375680
	ldr	x22, [x8, #3032]  // sel addSubview:
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x0, [x8, #2848]
	adrp	x8, #2379776
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x8, #4629981891913580544
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x26
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	adrp	x8, #2379776
	ldr	x26, [x8, #160]  // sel frame
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #-4.00000000
	fadd	d9, d0, d1
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fmov	d1, #4.00000000
	fadd	d1, d0, d1
	mov	x0, x27
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #17.00000000
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x23, #2400256
	ldr	x0, [x23, #2696]
	adrp	x8, #1245184
	ldr	d0, [x8, #840]
	fmov	d1, #1.00000000
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x0, [x8, #3112]
	adrp	x8, #2023424
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #2379776
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	mov	x26, x23
	adrp	x8, #2375680
	ldr	x20, [x8, #104]  // sel whiteColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2375680
	ldr	x23, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x27
	mov	x1, x23
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2375680
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	adrp	x2, #2129920  // str "5"
	add	x2, x2, #1888
	mov	x0, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	mov	x1, x23
	mov	x2, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2400256
	ldr	x0, [x8, #784]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2396160
	ldr	x3, [x8, #88]  // sel close:
	adrp	x8, #2375680
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x27
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2379776
	ldr	x1, [x8, #400]  // sel setRootViewController:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2371584
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #4624384
	add	x0, x0, #2736
	mov	x1, x24
	bl	imp_objc_storeStrong
	nop
	ldr	d0, #529720
	sub	x8, x29, #160
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	add	x8, sp, #192
	ldp	q0, q1, [x8, #48]
	stp	q0, q1, [sp, #192]
	ldr	q0, [x8, #80]
	str	q0, [x8, #32]
	adrp	x8, #2371584
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #192
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2396160
	ldr	x22, [x8, #2744]
	adrp	x26, #2019328
	ldr	x26, [x26, #768]
	str	x26, [sp, #144]
	nop
	ldr	d8, #529568
	str	d8, [sp, #152]
	adr	x8, #488
	nop
	adrp	x9, #2019328
	add	x9, x9, #2944
	stp	x8, x9, [sp, #160]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #80]
	str	x0, [sp, #176]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #184]
	adrp	x8, #2371584
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #529528
	nop
	ldr	d2, #529896
	fmov	d3, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #144
	mov	x0, x22
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	add	x0, sp, #136
	mov	x1, x27
	bl	imp_objc_initWeak
	add	x8, sp, #88
	add	x22, x8, #32
	adr	x28, #464
	nop
	mov	w20, #5
	adrp	x23, #2019328
	ldr	x23, [x23, #808]
	mov	w24, #51712
	movk	w24, #15258, lsl #16
	adrp	x19, #2088960
	add	x19, x19, #3696
L1df248:
	mov	x0, #0
	mov	x1, x24
	bl	imp_dispatch_time
	mov	x25, x0
	str	x26, [sp, #88]
	str	d8, [sp, #96]
	stp	x28, x19, [sp, #104]
	add	x1, sp, #136
	mov	x0, x22
	bl	imp_objc_copyWeak
	sub	x20, x20, #1
	str	w20, [sp, #128]
	add	x2, sp, #88
	mov	x0, x25
	mov	x1, x23
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	w8, #51712
	movk	w8, #15258, lsl #16
	add	x24, x24, x8
	cbnz	x20, L1df248
	adrp	x8, #2396160
	ldr	x0, [x8, #2560]
	adrp	x8, #2220032  // str "light"
	add	x8, x8, #1728
	adrp	x9, #2244608  // str "dark"
	add	x9, x9, #960
	ldr	x10, [sp, #64]
	cmp	x10, #1
	csel	x8, x9, x8, ne
	adrp	x9, #2371584
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2244608  // str "avariyka: shown (%@)"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldp	x22, x19, [sp, #24]
	ldr	x23, [sp, #16]
	b	L1df33c
L1df320:
	adrp	x8, #2396160
	ldr	x0, [x8, #2560]
	adrp	x8, #2371584
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2244608  // str "avariyka: picture not in this build"
	add	x2, x2, #864
	bl	imp_objc_msgSend
L1df33c:
	mov	x0, x23
	bl	imp_objc_release
L1df344:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1df354:
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
	mov	x19, x0
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1df390   
sub_1df390:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2375680
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	adrp	x8, #2019328
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2371584
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1df3f4   
sub_1df3f4:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1df4ec
	ldr	w8, [x20, #40]
	cmp	w8, #1
	b.lt	L1df474
	adrp	x9, #2396160
	ldr	x0, [x9, #2632]
	adrp	x9, #2375680
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #2203648  // str "%d"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L1df4ec
L1df474:
	adrp	x8, #2375680
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	adrp	x2, #2244608  // str "\u2715"
	add	x2, x2, #896
	mov	x0, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2396160
	ldr	x0, [x8, #2696]
	adrp	x8, #2375680
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #530252
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2375680
	ldr	x1, [x8, #2744]  // sel setEnabled:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
L1df4ec:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 1df500   
sub_1df500:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1df538
	mov	x0, x19
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1df53c
L1df538:
	mov	x20, #0
L1df53c:
	adrp	x0, #2129920  // str "screamer"
	add	x0, x0, #128
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1df644
	adrp	x8, #2396160
	ldr	x0, [x8, #2776]
	adrp	x8, #2371584
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L1df644
	adrp	x8, #2375680
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #2240512  // str "image.png"
	add	x2, x2, #1120
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x20
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L1df644
	adrp	x8, #2396160
	ldr	x0, [x8, #2568]
	adrp	x8, #2371584
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2240512  // str "image.png"
	add	x2, x2, #1120
	adrp	x3, #2244608  // str "screamer.image"
	add	x3, x3, #640
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1df644:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1df66c   
sub_1df66c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #2396160
	ldr	x0, [x23, #2568]
	adrp	x8, #2371584
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2371584
	ldr	x21, [x8, #2848]  // sel setObject:forKey:
	adrp	x22, #2113536  // str ""
	add	x22, x22, #2368
	adrp	x3, #2244608  // str "screamer.image"
	add	x3, x3, #640
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x3, #2244608  // str "screamer.sound"
	add	x3, x3, #672
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x0, [x8, #2776]
	adrp	x8, #2371584
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2129920  // str "screamer"
	add	x0, x0, #128
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1dfb58   
sub_1dfb58:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L1dfb70
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L1dfb70:
	ret

// @function 1dfba4   
sub_1dfba4:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2019328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #2400256
	ldr	x20, [x8, #792]
	adrp	x8, #2371584
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x23, #4624384
	ldr	x8, [x23, #2744]
	str	x0, [x23, #2744]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #2744]
	adrp	x8, #2379776
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x0, [x8, #3880]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #2019328
	ldr	x8, [x8, #728]
	ldr	x8, [x8]
	str	x8, [sp]
	adrp	x8, #2396160
	ldr	x0, [x8, #2592]
	adrp	x8, #2371584
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #1496]  // sel initForOpeningContentTypes:asCopy:
	mov	x0, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x23, #2744]
	adrp	x8, #2371584
	ldr	x1, [x8, #3296]  // sel setDelegate:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2396160
	ldr	x0, [x8, #3728]
	adrp	x8, #2379776
	ldr	x1, [x8, #3200]  // sel present:from:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #2019328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dfd10
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret
L1dfd10:
	bl	imp___stack_chk_fail
