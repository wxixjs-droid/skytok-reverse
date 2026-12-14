// @function 1e14a0   
sub_1e14a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L1e14c0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1e14c0:
	adrp	x0, #1855488
	add	x0, x0, #1070
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #80
	nop
	adrp	x3, #4616192
	add	x3, x3, #2752
	bl	imp_MSHookMessageEx
	adrp	x8, #2367488
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #104
	nop
	adrp	x3, #4616192
	add	x3, x3, #2760
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2011136
	ldr	x0, [x0, #808]
	adrp	x1, #2097152
	add	x1, x1, #3104
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_async

// @function 1e1528   
sub_1e1528:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4616192
	ldr	x8, [x8, #2752]
	blr	x8
	adrp	x0, #4616192
	add	x0, x0, #2776
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeWeak

// @function 1e155c   
sub_1e155c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4616192
	ldr	x8, [x8, #2760]
	blr	x8
	adrp	x0, #4616192
	add	x0, x0, #2776
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1e159c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1e159c:
	adrp	x0, #4616192
	add	x0, x0, #2776
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeWeak

// @function 1e15b4   
sub_1e15b4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2387968
	ldr	x0, [x8, #2616]
	adrp	x8, #2363392
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2011136
	ldr	x8, [x8, #616]
	ldr	x20, [x8]
	adrp	x24, #2387968
	ldr	x0, [x24, #2984]
	adrp	x8, #2367488
	ldr	x21, [x8, #848]  // sel mainQueue
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2363392
	ldr	x23, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2097152
	add	x5, x5, #3136
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	mov	x3, #0
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2011136
	ldr	x8, [x8, #608]
	ldr	x20, [x8]
	ldr	x0, [x24, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #2097152
	add	x5, x5, #3168
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	adrp	x28, #2387968
	ldr	x20, [x28, #2976]
	adrp	x27, #2392064
	ldr	x0, [x27, #800]
	adrp	x8, #2363392
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2387968
	ldr	x3, [x8, #96]  // sel lag:
	nop
	ldr	x24, [x8, #104]
	nop
	ldr	d0, #520076
	mov	x0, x20
	mov	x1, x24
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2387968
	ldr	x0, [x8, #3584]
	adrp	x8, #2371584
	ldr	x21, [x8, #1600]  // sel mainRunLoop
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2011136
	ldr	x8, [x8, #264]
	ldr	x22, [x8]
	adrp	x8, #2379776
	ldr	x26, [x8, #2432]  // sel addTimer:forMode:
	mov	x1, x26
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x25, [x28, #2976]
	ldr	x0, [x27, #800]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2387968
	ldr	x3, [x8, #112]  // sel scream:
	fmov	d0, #5.00000000
	mov	x0, x25
	mov	x1, x24
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #840]  // sel setTolerance:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2387968
	ldr	x0, [x8, #3584]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	mov	x2, x23
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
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

// @function 1e180c   
sub_1e180c:
	adrp	x8, #4616192
	mov	w9, #1
	strb	w9, [x8, #2768]
	ret

// @function 1e181c   
sub_1e181c:
	adrp	x8, #4616192
	strb	wzr, [x8, #2768]
	ret

// @function 1e1828   
sub_1e1828:
	ldr	x0, [x0, #32]
	adrp	x8, #2367488
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 1e183c   
sub_1e183c:
	ldr	x0, [x0, #32]
	adrp	x8, #2363392
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	b	imp_objc_msgSend

// @function 1e1850   
sub_1e1850:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x19, #4616192
	ldr	x0, [x19, #2784]
	adrp	x8, #2367488
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2784]
	str	xzr, [x19, #2784]
	bl	imp_objc_release
	adrp	x8, #4616192
	strb	wzr, [x8, #2816]
	nop
	str	xzr, [x8, #2808]
	nop
	str	xzr, [x8, #2800]
	adrp	x20, #4616192
	ldr	x0, [x20, #2792]
	adrp	x8, #2371584
	ldr	x1, [x8, #2424]  // sel presentingViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L1e18d4
	ldr	x0, [x20, #2792]
	adrp	x8, #2367488
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #0
	mov	x3, #0
	bl	imp_objc_msgSend
L1e18d4:
	ldr	x0, [x20, #2792]
	str	xzr, [x20, #2792]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1e18e8   
sub_1e18e8:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	sub_1de5b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1e1a7c
	adrp	x8, #2363392
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #2371584
	ldr	x9, [x8, #2920]  // sel viewControllers
	adrp	x8, #2363392
	ldr	x8, [x8, #3560]  // sel firstObject
	stp	x8, x9, [sp]
	adrp	x8, #2367488
	adrp	x9, #2363392
	ldr	x24, [x8, #520]
	adrp	x25, #2113536  // str "CLD"
	add	x25, x25, #768
	ldr	x26, [x9, #3816]
L1e1978:
	adrp	x8, #2387968
	ldr	x0, [x8, #3008]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1e19d4
	mov	x0, x19
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	b	L1e19e0
L1e19d4:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
L1e19e0:
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	cbnz	w0, L1e1a84
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	tbnz	w23, #0, L1e1a8c
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x22
	cbnz	x22, L1e1978
L1e1a7c:
	mov	w0, #0
	b	L1e1aa0
L1e1a84:
	mov	x0, x28
	bl	imp_objc_release
L1e1a8c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	w0, #1
L1e1aa0:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret

// @function 1e1ac0   
sub_1e1ac0:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	ldp	d0, d1, [x0, #40]
	add	x8, sp, #48
	bl	imp_CGAffineTransformMakeTranslation
	ldr	d0, [x19, #56]
	sub	x8, x29, #64
	add	x0, sp, #48
	bl	imp_CGAffineTransformRotate
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x29, #-64]
	stp	q0, q1, [sp]
	ldur	q0, [x29, #-32]
	str	q0, [sp, #32]
	adrp	x8, #2363392
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	add	sp, sp, #176
	ret

// @function 1e1b24   
sub_1e1b24:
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
	bl	imp_NSSelectorFromString
	cbz	x19, L1e1bdc
	mov	x22, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L1e1bdc
	adrp	x8, #2379776
	ldr	x1, [x8, #992]  // sel methodSignatureForSelector:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #1912]  // sel numberOfArguments
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1e1c40
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	adrp	x8, #2383872
	ldr	x1, [x8, #1608]  // sel methodReturnType
	bl	imp_objc_msgSend
	ldrsb	w1, [x0]
	cmp	w1, #64
	b.ne	L1e1be4
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1e1c24
L1e1bdc:
	mov	x22, #0
	b	L1e1c4c
L1e1be4:
	adrp	x0, #1855488
	add	x0, x0, #1346
	mov	w2, #12
	bl	imp_memchr
	cbz	x0, L1e1c40
	adrp	x8, #2387968
	ldr	x23, [x8, #2576]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
L1e1c24:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L1e1c44
	cmp	w1, #1
	b.ne	L1e1c74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1e1c40:
	mov	x22, #0
L1e1c44:
	mov	x0, x21
	bl	imp_objc_release
L1e1c4c:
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
L1e1c74:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1e1c7c   
sub_1e1c7c:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2011136
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #2387968
	adrp	x9, #2236416  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0438\u0438"
	add	x9, x9, #1504
	ldr	x19, [x8, #3216]
	adrp	x8, #2236416  // str "\u0434\u043b\u044f \u0432\u0430\u0441"
	add	x8, x8, #1536
	adrp	x10, #2236416  // str "for you"
	add	x10, x10, #1568
	stp	x9, x8, [sp]
	adrp	x8, #2236416  // str "\u0434\u043b\u044f \u0442\u0435\u0431\u0435"
	add	x8, x8, #1600
	adrp	x9, #2236416  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0456\u0457"
	add	x9, x9, #1632
	stp	x10, x8, [sp, #16]
	adrp	x8, #2236416  // str "\u0434\u043b\u044f \u0446\u044f\u0431\u0435"
	add	x8, x8, #1664
	adrp	x10, #2236416  // str "\u0440\u044d\u043a\u0430\u043c\u0435\u043d\u0434\u0430\u0446\u044b\u0456"
	add	x10, x10, #1696
	stp	x9, x8, [sp, #32]
	str	x10, [sp, #48]
	adrp	x8, #2387968
	ldr	x0, [x8, #2592]
	adrp	x8, #2363392
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4616192
	ldr	x8, [x9, #2840]
	str	x0, [x9, #2840]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #2011136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e1d74
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret
L1e1d74:
	bl	imp___stack_chk_fail

// @function 1e1d78   
sub_1e1d78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2387968
	ldr	x0, [x8, #2568]
	adrp	x8, #2363392
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2150400  // str "fun.lags"
	add	x3, x3, #3712
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_1e1850
	mov	x0, #0
	mov	w1, #41728
	movk	w1, #4577, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2011136
	ldr	x1, [x1, #808]
	adrp	x2, #2097152
	add	x2, x2, #3344
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_after

// @function 1e1df4   
sub_1e1df4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	w0, #0
	bl	imp_exit

// @function 1e1e04   
sub_1e1e04:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4616192
	ldr	x0, [x8, #2792]
	str	xzr, [x8, #2792]
	bl	imp_objc_release
	adrp	x19, #4616192
	ldr	x0, [x19, #2784]
	adrp	x8, #2367488
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2784]
	str	xzr, [x19, #2784]
	bl	imp_objc_release
	adrp	x8, #4616192
	strb	wzr, [x8, #2816]
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	nop
	ldr	d0, #518096
	fadd	d0, d8, d0
	adrp	x8, #4616192
	str	d0, [x8, #2800]
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	nop
	ldr	d1, #813248
	fdiv	d0, d0, d1
	fmov	d1, #3.50000000
	fmul	d0, d0, d1
	fmov	d1, #5.50000000
	fadd	d0, d0, d1
	fadd	d0, d8, d0
	adrp	x8, #4616192
	str	d0, [x8, #2808]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1e1eac   
sub_1e1eac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2387968
	ldr	x0, [x8, #2568]
	adrp	x8, #2363392
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2150400  // str "fun.lags"
	add	x3, x3, #3712
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1e1850

// @function 1e1f04   
sub_1e1f04:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L1e2098
	adrp	x0, #1818624
	add	x0, x0, #2311
	bl	imp_objc_getClass
	cbz	x0, L1e2098
	mov	x20, x0
	adrp	x0, #1818624
	add	x0, x0, #2311
	bl	imp_objc_getClass
	adrp	x8, #2367488
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #356
	nop
	adrp	x3, #4616192
	add	x3, x3, #2872
	bl	imp_MSHookMessageEx
	adrp	x8, #2387968
	ldr	x19, [x8, #120]  // sel calculateCellHeight
	mov	x0, x20
	mov	x1, x19
	bl	imp_class_getInstanceMethod
	str	wzr, [sp, #12]
	cbz	x0, L1e1fd4
	mov	x20, x0
	add	x1, sp, #12
	mov	w2, #4
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #12]
	cmp	w8, #100
	b.ne	L1e1fd4
	mov	x0, x20
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1e1fd4
	adrp	x0, #1818624
	add	x0, x0, #2311
	bl	imp_objc_getClass
	adr	x2, #7448
	nop
	adrp	x3, #4616192
	add	x3, x3, #2880
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #4616192
	mov	w9, #1
	strb	w9, [x8, #2888]
	b	L1e1fe4
L1e1fd4:
	adrp	x8, #4616192
	ldrb	w8, [x8, #2888]
	cmp	w8, #1
	b.ne	L1e2098
L1e1fe4:
	adrp	x0, #2097152
	add	x0, x0, #3440
	adrp	x1, #2236416  // str "AWEIMUserMessageCellView"
	add	x1, x1, #1856
	bl	sub_1e3d0c
	cbz	w0, L1e2020
	adrp	x0, #1822720
	add	x0, x0, #510
	bl	imp_objc_getClass
	adr	x2, #7592
	nop
	adrp	x3, #4612096
	add	x3, x3, #2896
	mov	x1, x19
	bl	imp_MSHookMessageEx
L1e2020:
	adrp	x0, #2093056
	add	x0, x0, #3440
	adrp	x1, #2232320  // str "AWEIMTextMessageCellView"
	add	x1, x1, #1888
	bl	sub_1e3d0c
	cbz	w0, L1e205c
	adrp	x0, #1851392
	add	x0, x0, #1366
	bl	imp_objc_getClass
	adr	x2, #7604
	nop
	adrp	x3, #4612096
	add	x3, x3, #2904
	mov	x1, x19
	bl	imp_MSHookMessageEx
L1e205c:
	adrp	x0, #2093056
	add	x0, x0, #3440
	adrp	x1, #2232320  // str "AWEIMCommonReplyMessageCellView"
	add	x1, x1, #1920
	bl	sub_1e3d0c
	cbz	w0, L1e2098
	adrp	x0, #1851392
	add	x0, x0, #1391
	bl	imp_objc_getClass
	adr	x2, #7616
	nop
	adrp	x3, #4612096
	add	x3, x3, #2912
	mov	x1, x19
	bl	imp_MSHookMessageEx
L1e2098:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 1e20a8   
sub_1e20a8:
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
	sub	sp, sp, #1376
	mov	x19, x0
	adrp	x8, #2007040
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	adrp	x8, #4612096
	ldr	x8, [x8, #2872]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x22, #2404352
	ldr	x1, [x22, #3888]
	str	x0, [sp, #96]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2383872
	ldr	x0, [x8, #2568]
	adrp	x8, #2359296
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2101248  // str "chat.exactTime"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w21, L1e23ec
	adrp	x8, #4612096
	ldrb	w8, [x8, #2888]
	cmp	w8, #1
	b.ne	L1e23ec
	ldr	x0, [sp, #96]
	bl	sub_1e3e88
	cbz	w0, L1e23ec
	adrp	x1, #2162688  // str "message"
	add	x1, x1, #3904
	ldr	x0, [sp, #96]
	bl	sub_1e3f28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L1e23ec
	str	x19, [sp, #88]
	mov	x0, x19
	bl	sub_1e42e8
	mov	v8.16b, v0.16b
	fcmp	d0, #0.0
	b.ls	L1e23f0
	cbnz	x20, L1e2248
	adrp	x8, #2383872
	ldr	x0, [x8, #2656]
	adrp	x8, #2359296
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2383872
	ldr	x0, [x8, #3112]
	adrp	x8, #2007040
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #2363392
	ldr	x1, [x8, #1640]  // sel monospacedDigitSystemFontOfSize:weight:
	fmov	d0, #11.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x22, #3888]
	ldr	x0, [sp, #96]
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1e2248:
	adrp	x8, #2363392
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	ldr	x8, [sp, #96]
	cmp	x19, x8
	b.eq	L1e2288
	adrp	x8, #2359296
	ldr	x1, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
L1e2288:
	adrp	x8, #2359296
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x20
	str	x1, [sp, #40]
	mov	w2, #0
	bl	imp_objc_msgSend
	str	x20, [sp, #304]
	adrp	x20, #4612096
	ldr	x19, [x20, #2952]
	cbnz	x19, L1e22f0
	adrp	x8, #2383872
	ldr	x0, [x8, #2864]
	adrp	x8, #2359296
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x20, #2952]
	str	x0, [x20, #2952]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2952]
	adrp	x8, #2363392
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2232320  // str "HH:mm:ss"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	ldr	x19, [x20, #2952]
L1e22f0:
	adrp	x8, #2383872
	ldr	x0, [x8, #2872]
	adrp	x8, #2367488
	ldr	x1, [x8, #144]  // sel dateWithTimeIntervalSince1970:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2363392
	ldr	x1, [x8, #344]  // sel stringFromDate:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2359296
	ldr	x1, [x8, #3600]  // sel text
	ldr	x0, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	ldr	x2, [sp, #48]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w21, #0, L1e238c
	adrp	x8, #2359296
	ldr	x1, [x8, #3192]  // sel setText:
	ldr	x0, [sp, #304]
	ldr	x2, [sp, #48]
	bl	imp_objc_msgSend
L1e238c:
	adrp	x8, #2367488
	ldr	x1, [x8, #560]  // sel traitCollection
	ldr	x0, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2367488
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2383872
	ldr	x0, [x8, #2696]
	cmp	x21, #2
	b.ne	L1e2464
	adrp	x8, #2363392
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	w21, #0
	mov	w20, #1
	b	L1e2498
L1e23ec:
	str	xzr, [sp, #88]
L1e23f0:
	adrp	x8, #2359296
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
L1e2404:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
L1e241c:
	ldur	x8, [x29, #-168]
	adrp	x9, #2007040
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e3bd4
	add	sp, sp, #1376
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
L1e2464:
	adrp	x8, #2363392
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	adrp	x8, #1228800
	ldr	d0, [x8, #872]
	nop
	ldr	d1, #893456
	adrp	x8, #1228800
	ldr	d2, [x8, #880]
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	w20, #0
	mov	w21, #1
L1e2498:
	mov	x0, x19
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #3072]  // sel setTextColor:
	ldr	x0, [sp, #304]
	bl	imp_objc_msgSend
	cbz	w21, L1e24c0
	mov	x0, x19
	bl	imp_objc_release
L1e24c0:
	cbz	w20, L1e24cc
	mov	x0, x19
	bl	imp_objc_release
L1e24cc:
	adrp	x8, #2363392
	ldr	x21, [x8, #32]  // sel setAlpha:
	nop
	ldr	d0, #519520
	ldr	x0, [sp, #304]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2359296
	ldr	x20, [x8, #3008]  // sel bounds
	ldr	x19, [sp, #96]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	str	x20, [sp, #296]
	mov	x1, x20
	bl	imp_objc_msgSend
	str	d3, [sp, #56]
	ldr	x20, [sp, #304]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x1, #2232320  // str "mainBubbleView"
	add	x1, x1, #2208
	str	x0, [sp, #272]
	bl	sub_1e3f28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2383872
	ldr	x0, [x8, #2744]
	adrp	x8, #2359296
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	cbz	w0, L1e2588
	ldr	x1, [x8, #1464]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L1e2590
L1e2588:
	mov	x0, #0
	b	L1e25ac
L1e2590:
	adrp	x8, #2363392
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x19
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
L1e25ac:
	str	d8, [sp, #32]
	str	x21, [sp, #24]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #272]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x24, #516096
	str	x21, [sp, #80]
	cbz	x21, L1e2610
	mov	x0, x21
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	adrp	x8, #2363392
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x21
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v3.16b
	b	L1e2a5c
L1e2610:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #16]
	mov	x0, x25
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #2383872
	ldr	x21, [x8, #2784]
	adrp	x8, #2363392
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x25
	str	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2007040
	ldr	x8, [x8, #160]
	ldp	d9, d10, [x8]
	ldp	d11, d12, [x8, #16]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	mov	x0, x19
	bl	imp_objc_release
	str	wzr, [sp, #124]
	adrp	x8, #2359296
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #64]
	adrp	x8, #2359296
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #104]
	fmov	d0, #-2.00000000
	fadd	d1, d8, d0
	fmov	d0, xzr
	stp	d0, d1, [sp, #144]
	stp	d12, d12, [sp, #184]
	stp	d11, d10, [sp, #200]
	stp	d10, d11, [sp, #168]
	str	d9, [sp, #216]
	str	d9, [sp, #160]
	fmov	d13, xzr
	ldr	x19, [sp, #296]
L1e26e8:
	ldr	x0, [sp, #232]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbz	x0, L1e2a04
	adrp	x8, #2383872
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x8, sp, #416
	movi	v0.16b, #0
	stp	q0, q0, [x8, #192]
	stp	q0, q0, [x8, #224]
	ldr	x0, [sp, #232]
	bl	imp_objc_retain
	add	x2, sp, #608
	add	x3, sp, #1224
	str	x0, [sp, #280]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x21, [sp, #232]
	cbz	x0, L1e29dc
	ldr	x8, [sp, #624]
	ldr	x28, [x8]
	ldr	x21, [sp, #112]
L1e2758:
	mov	x26, #0
	adrp	x8, #2363392
	ldr	x8, [x8, #1464]  // sel isHidden
	str	x8, [sp, #288]
	adrp	x8, #2363392
	ldr	x8, [x8, #1472]  // sel alpha
	str	x8, [sp, #264]
	adrp	x8, #2363392
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #224]
	adrp	x8, #2363392
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #128]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
	adrp	x8, #2363392
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #248]
L1e27a0:
	ldr	x8, [sp, #624]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1e27b8
	ldr	x0, [sp, #280]
	bl	imp_objc_enumerationMutation
L1e27b8:
	ldr	x8, [sp, #616]
	ldr	x22, [x8, x26, lsl #3]
	cmp	x22, x20
	b.eq	L1e29b4
	mov	x0, x22
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e29b4
	mov	x0, x22
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	ldr	d1, [x24, #1648]
	fcmp	d0, d1
	b.mi	L1e29b4
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	fmov	d0, #24.00000000
	fcmp	d2, d0
	fmov	d0, #18.00000000
	fccmp	d3, d0, #8, pl
	b.pl	L1e2844
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #232]
	ldr	x1, [sp, #248]
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L1e29ac
L1e2844:
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #224]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v10.16b, v2.16b
	ldr	d0, [sp, #152]
	fcmp	d2, d0
	b.ge	L1e2984
	mov	v15.16b, v1.16b
	mov	v11.16b, v3.16b
	mov	x0, x22
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #128]
	adrp	x2, #2199552  // str "Bubble"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x23, x0
	fmul	d12, d8, d9
	fabd	d0, d8, d9
	fmov	d1, #2.00000000
	fcmp	d0, d1
	cset	w8, pl
	str	w8, [sp, #140]
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fcmp	d8, d0
	mov	x20, x25
	cset	w25, hi
	ldr	w8, [sp, #124]
	cmp	w8, #3
	cset	w19, lo
	ldr	d8, [sp, #144]
	fcmp	d12, d8
	cset	w21, gt
	mov	x0, x24
	bl	imp_objc_release
	tst	w21, w23
	ldr	x21, [sp, #112]
	ldr	d0, [sp, #200]
	fcsel	d1, d10, d0, ne
	ldr	d0, [sp, #216]
	fcsel	d0, d14, d0, ne
	str	d0, [sp, #216]
	fcsel	d8, d12, d8, ne
	str	d8, [sp, #144]
	ldr	d0, [sp, #208]
	fcsel	d0, d15, d0, ne
	stp	d1, d0, [sp, #200]
	ldr	d0, [sp, #192]
	fcsel	d0, d11, d0, ne
	str	d0, [sp, #192]
	ldr	w8, [sp, #140]
	orr	w8, w25, w8
	mov	x25, x20
	adrp	x24, #516096
	and	w8, w19, w8
	ldp	x19, x20, [sp, #296]
	fcmp	d12, d13
	cset	w9, gt
	tst	w9, w8
	fcsel	d13, d12, d13, ne
	ldr	d0, [sp, #160]
	fcsel	d1, d14, d0, ne
	ldr	d0, [sp, #168]
	fcsel	d0, d15, d0, ne
	stp	d1, d0, [sp, #160]
	ldr	d0, [sp, #176]
	fcsel	d1, d10, d0, ne
	ldr	d0, [sp, #184]
	fcsel	d0, d11, d0, ne
	stp	d1, d0, [sp, #176]
L1e2984:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #232]
	ldr	x1, [sp, #248]
	mov	x2, x22
	bl	imp_objc_msgSend
L1e29ac:
	mov	x0, x22
	bl	imp_objc_release
L1e29b4:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L1e27a0
	add	x2, sp, #608
	add	x3, sp, #1224
	ldr	x0, [sp, #280]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1e2758
L1e29dc:
	ldr	x21, [sp, #280]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	w8, [sp, #124]
	add	w8, w8, #1
	str	w8, [sp, #124]
	cmp	w8, #5
	b.ne	L1e26e8
L1e2a04:
	ldp	d9, d8, [sp, #208]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	ldp	d11, d10, [sp, #192]
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIsNull
	cmp	w0, #0
	ldr	d0, [sp, #160]
	fcsel	d14, d0, d8, ne
	ldr	d0, [sp, #168]
	fcsel	d8, d0, d9, ne
	ldr	d0, [sp, #176]
	fcsel	d9, d0, d10, ne
	ldr	d0, [sp, #184]
	fcsel	d10, d0, d11, ne
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1e2a5c:
	mov	v0.16b, v14.16b
	str	d8, [sp, #248]
	mov	v1.16b, v8.16b
	stp	d10, d9, [sp, #224]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectIsNull
	cbz	w0, L1e2ce0
	ldr	x0, [sp, #272]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #208]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	w26, #0
	adrp	x8, #2007040
	ldr	x8, [x8, #160]
	ldp	d13, d0, [x8]
	str	d0, [sp, #248]
	ldr	d1, [x8, #16]
	ldr	d0, [x8, #24]
	stp	d0, d1, [sp, #224]
	adrp	x8, #2363392
	ldr	x8, [x8, #1304]  // sel subviews
	str	x8, [sp, #280]
	adrp	x8, #2359296
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	adrp	x8, #2363392
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #216]
	fmov	d11, #-2.00000000
	ldr	d12, [x24, #1648]
	mov	x19, x0
	str	x0, [sp, #264]
L1e2af0:
	add	x8, sp, #416
	movi	v0.16b, #0
	stp	q0, q0, [x8, #224]
	stp	q0, q0, [x8, #192]
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #608
	add	x3, sp, #1224
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e2ca8
	str	x19, [sp, #288]
	mov	x27, #0
	ldr	x8, [sp, #624]
	ldr	x21, [x8]
	fmov	d9, xzr
L1e2b44:
	mov	x20, #0
	adrp	x8, #2363392
	ldr	x19, [x8, #1464]  // sel isHidden
	nop
	ldr	x24, [x8, #1472]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1e2b60:
	ldr	x8, [sp, #624]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1e2b78
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1e2b78:
	ldr	x8, [sp, #616]
	ldr	x22, [x8, x20, lsl #3]
	ldr	x8, [sp, #304]
	cmp	x22, x8
	b.eq	L1e2bf4
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e2bf4
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L1e2bf4
	mov	x0, x22
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x22
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	fmul	d8, d8, d3
	fcmp	d8, d9
	b.le	L1e2bf4
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	v9.16b, v8.16b
	mov	x27, x22
L1e2bf4:
	add	x20, x20, #1
	cmp	x25, x20
	b.ne	L1e2b60
	add	x2, sp, #608
	add	x3, sp, #1224
	mov	x0, x28
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1e2b44
	mov	x0, x28
	bl	imp_objc_release
	ldr	x21, [sp, #264]
	cbz	x27, L1e2cb8
	mov	x0, x27
	ldr	x19, [sp, #296]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x20, [sp, #304]
	adrp	x24, #516096
	ldr	x22, [sp, #288]
	mov	x0, x27
	ldr	x1, [sp, #216]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	fadd	d0, d2, d11
	fcmp	d8, d0
	b.pl	L1e2c8c
	mov	v13.16b, v14.16b
	str	d10, [sp, #248]
	stp	d9, d8, [sp, #224]
L1e2c8c:
	mov	x0, x22
	bl	imp_objc_release
	add	w26, w26, #1
	mov	x19, x27
	cmp	w26, #4
	b.ne	L1e2af0
	b	L1e2cc4
L1e2ca8:
	mov	x0, x28
	bl	imp_objc_release
	mov	x27, x19
	b	L1e2cc4
L1e2cb8:
	ldr	x27, [sp, #288]
	ldr	x20, [sp, #304]
	adrp	x24, #516096
L1e2cc4:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	v14.16b, v13.16b
L1e2ce0:
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectIsNull
	cbz	w0, L1e2d08
	fmov	d0, #-20.00000000
	ldr	d1, [sp, #56]
	fadd	d0, d1, d0
	str	d0, [sp, #216]
	b	L1e2d1c
L1e2d08:
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectGetMaxY
	str	d0, [sp, #216]
L1e2d1c:
	movi	v0.16b, #0
	add	x8, sp, #416
	stp	q0, q0, [x8, #160]
	stp	q0, q0, [x8, #128]
	adrp	x8, #2232320  // str "underBubbleView"
	add	x8, x8, #1952
	adrp	x9, #2232320  // str "emojiReplyView"
	add	x9, x9, #1984
	str	x8, [sp, #1064]
	str	x9, [sp, #1072]
	adrp	x8, #2232320  // str "bigAImojiReactionView"
	add	x8, x8, #2016
	adrp	x9, #2232320  // str "underCellView"
	add	x9, x9, #2048
	str	x8, [sp, #1080]
	str	x9, [sp, #1088]
	adrp	x8, #2383872
	ldr	x0, [x8, #2592]
	adrp	x8, #2359296
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1064
	mov	w3, #4
	bl	imp_objc_msgSend
	adrp	x22, #2363392
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #544
	add	x3, sp, #1096
	str	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e2f20
	fmov	d11, #1.00000000
	ldr	x8, [sp, #560]
	ldr	x23, [x8]
	ldr	d12, [x24, #1648]
L1e2db8:
	mov	x28, #0
	ldr	x21, [x22, #1464]
	adrp	x8, #2363392
	ldr	x22, [x8, #1472]  // sel alpha
	nop
	ldr	x24, [x8, #1552]
	nop
	ldr	x25, [x8, #1544]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1e2de0:
	ldr	x8, [sp, #560]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1e2df8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1e2df8:
	ldr	x8, [sp, #552]
	ldr	x1, [x8, x28, lsl #3]
	ldr	x0, [sp, #272]
	bl	sub_1e3f28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2383872
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L1e2eec
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e2eec
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L1e2eec
	mov	x0, x27
	mov	x1, x24
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	cbz	w0, L1e2eec
	mov	x0, x27
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	fcmp	d3, d11
	b.mi	L1e2eec
	mov	x0, x27
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x25
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v15.16b, v3.16b
	bl	imp_CGRectGetMinY
	ldr	d1, [sp, #216]
	fmov	d2, #-4.00000000
	fadd	d1, d1, d2
	fcmp	d0, d1
	b.lt	L1e2eec
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMaxY
	ldr	d1, [sp, #216]
	fcmp	d1, d0
	fcsel	d1, d0, d1, mi
	str	d1, [sp, #216]
L1e2eec:
	mov	x0, x27
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1e2de0
	add	x2, sp, #544
	add	x3, sp, #1096
	mov	x0, x19
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x22, #2363392
	cbnz	x0, L1e2db8
L1e2f20:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2383872
	ldr	x19, [x8, #2784]
	adrp	x8, #2363392
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #272]
	str	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x19
	str	x1, [sp, #184]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	w25, #0
	adrp	x8, #2359296
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #208]
	adrp	x8, #2359296
	ldr	x21, [x8, #3560]  // sel firstObject
	adrp	x8, #2363392
	ldr	x27, [x8, #1032]  // sel removeObjectAtIndex:
	ldr	x28, [x22, #1464]
	nop
	ldr	x24, [x8, #1472]
	nop
	ldr	x8, [x8, #616]
	str	x8, [sp, #288]
	adrp	x8, #2363392
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #192]
	fmov	d1, #-1.00000000
	ldr	d0, [sp, #56]
	fadd	d0, d0, d1
	str	d0, [sp, #240]
	nop
	ldr	d13, #513692
	fmov	d12, #6.00000000
	adrp	x8, #2363392
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #200]
	ldr	x26, [sp, #80]
L1e2fec:
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cmp	w25, #119
	b.hi	L1e3154
	cbz	x0, L1e3154
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	cmp	x22, x20
	b.eq	L1e3144
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e3144
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, d13
	b.mi	L1e3144
	mov	x0, x22
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #288]
	adrp	x2, #2166784  // str "Reaction"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	cbz	w0, L1e310c
	mov	x0, x22
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, d12
	b.lt	L1e3114
	mov	x0, x22
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #192]
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v15.16b, v3.16b
	bl	imp_CGRectGetMaxY
	ldr	d1, [sp, #240]
	fcmp	d0, d1
	b.hi	L1e3144
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMaxY
	ldr	d1, [sp, #216]
	fcmp	d1, d0
	fcsel	d1, d0, d1, mi
	str	d1, [sp, #216]
	b	L1e3144
L1e310c:
	mov	x0, x23
	bl	imp_objc_release
L1e3114:
	mov	x0, x22
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	ldr	x1, [sp, #200]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1e3144:
	mov	x0, x22
	bl	imp_objc_release
	add	w25, w25, #1
	b	L1e2fec
L1e3154:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectIsNull
	cbz	w0, L1e3184
	fmov	d0, #-20.00000000
	ldr	d1, [sp, #56]
	fadd	d1, d1, d0
	ldr	x19, [sp, #272]
	b	L1e342c
L1e3184:
	str	d14, [sp, #256]
	adrp	x8, #2379776
	ldr	x19, [x8, #2784]
	ldp	x0, x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #0
	adrp	x8, #2355200
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #192]
	fmov	d0, #-20.00000000
	ldr	d1, [sp, #56]
	fadd	d1, d1, d0
	fmov	d0, #-1.00000000
	str	d1, [sp, #176]
	fadd	d14, d1, d0
L1e31f0:
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cbz	x0, L1e3418
	adrp	x8, #2379776
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	add	x8, sp, #416
	movi	v0.16b, #0
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #480
	add	x3, sp, #936
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w21, [sp, #200]
	cbz	x0, L1e33e0
	ldr	x8, [sp, #496]
	ldr	x26, [x8]
L1e325c:
	mov	x25, #0
	adrp	x8, #2359296
	ldr	x24, [x8, #1464]  // sel isHidden
	nop
	ldr	x28, [x8, #1472]
	nop
	ldr	x19, [x8, #1544]
	nop
	ldr	x22, [x8, #1504]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L1e3288:
	ldr	x8, [sp, #496]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1e32a0
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1e32a0:
	ldr	x8, [sp, #488]
	ldr	x23, [x8, x25, lsl #3]
	cmp	x23, x20
	b.eq	L1e33b8
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1e33b8
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	fcmp	d0, d13
	b.mi	L1e33b8
	mov	x0, x23
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x19
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	fcmp	d3, d14
	b.ge	L1e3388
	mov	v8.16b, v2.16b
	fcmp	d9, d12
	fccmp	d2, d12, #8, pl
	b.mi	L1e33b8
	mov	v15.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	mov	v11.16b, v0.16b
	ldp	d1, d0, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectGetMaxY
	fmov	d1, #-2.00000000
	fadd	d0, d0, d1
	fcmp	d11, d0
	b.lt	L1e33b8
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	ldr	d1, [sp, #240]
	fcmp	d0, d1
	b.hi	L1e33b8
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMaxY
	ldr	d1, [sp, #216]
	fcmp	d1, d0
	fcsel	d1, d0, d1, mi
	str	d1, [sp, #216]
	b	L1e33b8
L1e3388:
	mov	x0, x23
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #288]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1e33b8:
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	L1e3288
	add	x2, sp, #480
	add	x3, sp, #936
	mov	x0, x27
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1e325c
L1e33e0:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w21, [sp, #200]
	add	w21, w21, #1
	cmp	w21, #3
	ldr	x26, [sp, #80]
	b.ne	L1e31f0
L1e3418:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #272]
	ldr	d14, [sp, #256]
	ldr	d1, [sp, #176]
L1e342c:
	fmov	d0, #2.00000000
	fadd	d0, d1, d0
	ldr	d1, [sp, #216]
	fcmp	d1, d0
	b.le	L1e3494
	adrp	x8, #4608000
	ldr	w9, [x8, #2920]
	add	w10, w9, #1
	str	w10, [x8, #2920]
	cmp	w9, #2
	b.gt	L1e3480
	adrp	x8, #2379776
	ldr	x0, [x8, #2560]
	adrp	x8, #2355200
	ldr	x1, [x8, #2712]  // sel log:
	ldr	d1, [sp, #56]
	ldr	d0, [sp, #216]
	stp	d0, d1, [sp]
	adrp	x2, #2228224  // str "message time: no room under the content (%.0f of %.0f), not shown"
	add	x2, x2, #2080
	bl	imp_objc_msgSend
L1e3480:
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1e3bc0
L1e3494:
	adrp	x8, #2359296
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4641240890982006784
	fmov	d0, x8
	fmov	d8, #20.00000000
	mov	x0, x20
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x1, #2228224  // str "sendFromMe"
	add	x1, x1, #2240
	ldr	x0, [sp, #88]
	bl	sub_1e3f28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x21, [x8, #856]  // sel boolValue
	adrp	x8, #2355200
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1e3514
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L1e3560
L1e3514:
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectIsNull
	tbz	w0, #0, L1e3530
	mov	w21, #0
	b	L1e3560
L1e3530:
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectGetMidX
	mov	v10.16b, v0.16b
	mov	x0, x23
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d0, d2, d0
	fcmp	d10, d0
	cset	w21, gt
L1e3560:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectIsNull
	cbz	w0, L1e35a4
	fmov	d0, #-16.00000000
	ldr	d2, [sp, #32]
	fadd	d0, d2, d0
	fsub	d0, d0, d15
	cmp	w21, #0
	fmov	d1, #16.00000000
	fcsel	d0, d0, d1, ne
	b	L1e35d4
L1e35a4:
	cbz	w21, L1e35c0
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectGetMaxX
	fsub	d0, d0, d15
	b	L1e35d0
L1e35c0:
	mov	v0.16b, v14.16b
	ldr	d1, [sp, #248]
	ldp	d3, d2, [sp, #224]
	bl	imp_CGRectGetMinX
L1e35d0:
	ldr	d2, [sp, #32]
L1e35d4:
	fsub	d1, d2, d15
	fmov	d2, #-4.00000000
	fadd	d1, d1, d2
	fcmp	d1, d0
	fcsel	d10, d1, d0, mi
	adrp	x8, #2359296
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	d4, [sp, #216]
	fadd	d4, d4, d8
	fsub	d4, d4, d9
	fmov	d5, #-2.00000000
	fadd	d4, d4, d5
	ldr	d5, [sp, #56]
	fsub	d5, d5, d9
	fmov	d6, #-1.00000000
	fadd	d5, d5, d6
	fcmp	d4, d5
	fcsel	d4, d4, d5, mi
	frinta	d8, d4
	fmov	d4, #4.00000000
	fmaxnm	d10, d10, d4
	mov	v4.16b, v10.16b
	mov	v5.16b, v8.16b
	mov	v6.16b, v15.16b
	mov	v7.16b, v9.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L1e3668
	adrp	x8, #2355200
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
L1e3668:
	adrp	x8, #2355200
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	str	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #392]  // sel zPosition
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #4632233691727265792
	fmov	d0, x8
	fcmp	d8, d0
	b.eq	L1e36e4
	mov	x0, x20
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #240]  // sel setZPosition:
	mov	x8, #4632233691727265792
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1e36e4:
	adrp	x8, #2379776
	ldr	x22, [x8, #2784]
	str	x23, [sp, #176]
	mov	x0, x23
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #184]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	str	wzr, [sp, #240]
	mov	w20, #0
	adrp	x8, #2355200
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #192]
	fmov	s8, #2.00000000
	fmov	d9, #1.50000000
L1e3748:
	mov	x0, x27
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, ne
	bic	w8, w8, w20
	tbz	w8, #0, L1e3a60
	adrp	x8, #2379776
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	add	x8, sp, #416
	stp	q0, q0, [x8, #32]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #416
	add	x3, sp, #808
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e3a24
	ldr	x8, [sp, #432]
	ldr	x23, [x8]
	str	x22, [sp, #232]
	str	x23, [sp, #200]
L1e37c4:
	mov	x20, #0
	adrp	x8, #2371584
	ldr	x8, [x8, #328]  // sel animationKeys
	str	x8, [sp, #248]
	adrp	x8, #2359296
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	ldr	x19, [sp, #304]
	stp	x8, x24, [sp, #216]
L1e37ec:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1e3804
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1e3804:
	ldr	x8, [sp, #424]
	ldr	x21, [x8, x20, lsl #3]
	cmp	x21, x19
	b.eq	L1e39d4
	str	x20, [sp, #256]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #352]
	mov	x0, x21
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	add	x2, sp, #352
	add	x3, sp, #680
	mov	x0, x22
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e3988
	ldr	x8, [sp, #368]
	ldr	x19, [x8]
L1e387c:
	mov	x23, #0
	adrp	x8, #2359296
	ldr	x27, [x8, #4080]  // sel animationForKey:
	adrp	x8, #2379776
	ldr	x28, [x8, #128]  // sel repeatCount
	nop
	ldr	x24, [x8, #136]
	adrp	x8, #2363392
	ldr	x8, [x8, #720]  // sel duration
	str	x8, [sp, #288]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1e38ac:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1e38c4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1e38c4:
	ldr	x8, [sp, #360]
	ldr	x26, [x8, x23, lsl #3]
	mov	x0, x21
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	x26, L1e3958
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	fcmp	s0, s8
	b.pl	L1e3958
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.hi	L1e3958
	mov	x0, x26
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L1e3958
	mov	x0, x26
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.ls	L1e3a04
L1e3958:
	mov	x0, x26
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x20, x23
	b.ne	L1e38ac
	add	x2, sp, #352
	add	x3, sp, #680
	mov	x0, x22
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1e387c
L1e3988:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #304]
	ldr	x26, [sp, #80]
	ldp	x24, x22, [sp, #224]
	ldr	x23, [sp, #200]
	ldr	x20, [sp, #256]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #272]
	ldr	x1, [sp, #216]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1e39d4:
	add	x20, x20, #1
	cmp	x20, x24
	b.ne	L1e37ec
	add	x2, sp, #416
	add	x3, sp, #808
	mov	x0, x22
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w20, #0
	cbnz	x0, L1e37c4
	b	L1e3a28
L1e3a04:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	w20, #1
	ldr	x26, [sp, #80]
	ldr	x22, [sp, #232]
	b	L1e3a28
L1e3a24:
	mov	w20, #0
L1e3a28:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	w8, [sp, #240]
	add	w8, w8, #1
	str	w8, [sp, #240]
	cmp	w8, #3
	b.ne	L1e3748
L1e3a60:
	adrp	x22, #2400256
	ldr	x1, [x22, #3896]
	ldr	x0, [sp, #176]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x21, #3
	cset	w8, gt
	orn	w8, w8, w20
	tbnz	w8, #0, L1e3b94
	ldr	x19, [x22, #3896]
	adrp	x8, #2379776
	ldr	x0, [x8, #2576]
	add	x2, x21, #1
	adrp	x8, #2359296
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #176]
	mov	x1, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, xzr
	ldr	x0, [sp, #304]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	add	x0, sp, #1224
	ldr	x1, [sp, #176]
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x21, #2002944
	ldr	x21, [x21, #808]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2002944
	ldr	x8, [x8, #768]
	str	x8, [sp, #312]
	nop
	ldr	d0, #510728
	str	d0, [sp, #320]
	adr	x8, #2532
	nop
	adrp	x9, #2002944
	add	x9, x9, #2176
	stp	x8, x9, [sp, #328]
	add	x8, sp, #312
	add	x22, x8, #32
	add	x1, sp, #1224
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x2, sp, #312
	mov	x0, x19
	mov	x1, x21
	bl	imp_dispatch_after
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #1224
	bl	imp_objc_destroyWeak
	b	L1e3bb4
L1e3b94:
	cbz	x21, L1e3bb4
	eor	w8, w20, #0x1
	tbz	w8, #0, L1e3bb4
	ldr	x1, [x22, #3896]
	ldr	x0, [sp, #176]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1e3bb4:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x20, [sp, #304]
L1e3bc0:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	b	L1e2404
L1e3bd4:
	bl	imp___stack_chk_fail
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
	b	L1e3c9c
L1e3c9c:
	cmp	w1, #1
	b.ne	L1e3cbc
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1e241c
L1e3cbc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1e3cc4   
sub_1e3cc4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x20, #4608000
	ldr	w8, [x20, #2960]
	add	w8, w8, #1
	str	w8, [x20, #2960]
	adrp	x8, #4608000
	ldr	x8, [x8, #2880]
	blr	x8
	ldr	w8, [x20, #2960]
	sub	w8, w8, #1
	str	w8, [x20, #2960]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1e4590

// @function 1e3d0c   
sub_1e3d0c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x1
	bl	imp_objc_retainAutorelease
	adrp	x8, #2359296
	ldr	x1, [x8, #360]  // sel UTF8String
	bl	imp_objc_msgSend
	bl	imp_objc_getClass
	cbz	x0, L1e3d9c
	mov	x20, x0
	adrp	x8, #2379776
	ldr	x21, [x8, #120]  // sel calculateCellHeight
	mov	x1, x21
	bl	imp_class_getInstanceMethod
	mov	x19, x0
	mov	x0, x20
	bl	imp_class_getSuperclass
	mov	x1, x21
	bl	imp_class_getInstanceMethod
	str	wzr, [sp, #12]
	cbz	x19, L1e3d98
	mov	x20, x0
	add	x1, sp, #12
	mov	x0, x19
	mov	w2, #4
	bl	imp_method_getReturnType
	cmp	x19, x20
	b.eq	L1e3d98
	ldrb	w8, [sp, #12]
	cmp	w8, #100
	cset	w0, eq
	b	L1e3d9c
L1e3d98:
	mov	w0, #0
L1e3d9c:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 1e3db0   
sub_1e3db0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x20, #4608000
	ldr	w8, [x20, #2960]
	add	w8, w8, #1
	str	w8, [x20, #2960]
	adrp	x8, #4608000
	ldr	x8, [x8, #2896]
	blr	x8
	ldr	w8, [x20, #2960]
	sub	w8, w8, #1
	str	w8, [x20, #2960]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1e4590

// @function 1e3df8   
sub_1e3df8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x20, #4608000
	ldr	w8, [x20, #2960]
	add	w8, w8, #1
	str	w8, [x20, #2960]
	adrp	x8, #4608000
	ldr	x8, [x8, #2904]
	blr	x8
	ldr	w8, [x20, #2960]
	sub	w8, w8, #1
	str	w8, [x20, #2960]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1e4590

// @function 1e3e40   
sub_1e3e40:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x20, #4608000
	ldr	w8, [x20, #2960]
	add	w8, w8, #1
	str	w8, [x20, #2960]
	adrp	x8, #4608000
	ldr	x8, [x8, #2912]
	blr	x8
	ldr	w8, [x20, #2960]
	sub	w8, w8, #1
	str	w8, [x20, #2960]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1e4590

// @function 1e3e88   
sub_1e3e88:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4608000
	ldr	x8, [x8, #2944]
	cmn	x8, #1
	b.ne	L1e3f10
L1e3eac:
	adrp	x8, #4608000
	ldr	x2, [x8, #2928]
	adrp	x20, #2355200
	cbz	x2, L1e3ed4
	ldr	x1, [x20, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L1e3ed4
	mov	w20, #1
	b	L1e3ef8
L1e3ed4:
	adrp	x8, #4608000
	ldr	x2, [x8, #2936]
	cbz	x2, L1e3ef4
	ldr	x1, [x20, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L1e3ef8
L1e3ef4:
	mov	w20, #0
L1e3ef8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1e3f10:
	adrp	x0, #4608000
	add	x0, x0, #2944
	adrp	x1, #2088960
	add	x1, x1, #3472
	bl	imp_dispatch_once
	b	L1e3eac

// @function 1e3f28   
sub_1e3f28:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #2002944
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L1e4198
	adrp	x8, #2355200
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1e4198
	adrp	x8, #2379776
	ldr	x0, [x8, #2584]
	adrp	x8, #2355200
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2355200
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1e3fd0
	adrp	x8, #2355200
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1e4234
L1e3fd0:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, L1e4000
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	L1e400c
L1e4000:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
L1e400c:
	mov	x23, x0
	cbz	x0, L1e4074
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1e4198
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
L1e4050:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L1e41a4
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L1e41a0
	add	x8, x8, #1
	b	L1e4050
L1e4074:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L1e4198
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2351104
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2097152  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #2375680
	ldr	x0, [x8, #2592]
	adrp	x8, #2351104
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2351104
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e4190
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #2355200
L1e4114:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1e4124:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1e413c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1e413c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, L1e41bc
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L1e4124
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2355200
	cbnz	x0, L1e4114
L1e4190:
	mov	x0, x22
	bl	imp_objc_release
L1e4198:
	mov	x21, #0
	b	L1e423c
L1e41a0:
	cbz	x12, L1e41ac
L1e41a4:
	cmp	w11, #35
	b.ne	L1e41f0
L1e41ac:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L1e4230
L1e41bc:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L1e4288
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L1e4288
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L1e428c
L1e41f0:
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
	b.eq	L1e4198
	adrp	x8, #2355200
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L1e4230:
	mov	x29, x29
L1e4234:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L1e423c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1998848
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e4298
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L1e4288:
	mov	x21, #0
L1e428c:
	mov	x0, x22
	bl	imp_objc_release
	b	L1e423c
L1e4298:
	bl	imp___stack_chk_fail
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
	b	L1e42c4
L1e42c4:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L1e42e0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1e4198
L1e42e0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1e42e8   
sub_1e42e8:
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
	adrp	x8, #1998848
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1e44cc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2224128  // str "createTimeInterval"
	add	x8, x8, #2112
	adrp	x9, #2109440  // str "createTime"
	add	x9, x9, #3360
	stp	x8, x9, [sp, #80]
	adrp	x8, #2224128  // str "serverCreateTime"
	add	x8, x8, #2144
	adrp	x9, #2199552  // str "timestamp"
	add	x9, x9, #448
	stp	x8, x9, [sp, #96]
	adrp	x8, #2375680
	ldr	x0, [x8, #2592]
	adrp	x8, #2351104
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #112
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e44bc
	ldr	x8, [sp, #32]
	ldr	x25, [x8]
	adrp	x9, #2355200
	adrp	x10, #2351104
	adrp	x8, #1220608
	ldr	d9, [x8, #888]
	nop
	ldr	d10, #889248
	nop
	ldr	d11, #509352
	nop
	ldr	d12, #509352
	nop
	ldr	d13, #509256
L1e43e4:
	mov	x28, #0
	mov	x27, x9
	ldr	x22, [x9, #648]
	mov	x21, x10
	ldr	x23, [x10, #2832]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1e4400:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1e4418
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1e4418:
	ldr	x8, [sp, #24]
	ldr	x1, [x8, x28, lsl #3]
	mov	x0, x19
	bl	sub_1e3f28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L1e4464
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	fcmp	d0, d9
	b.le	L1e4470
	fdiv	d8, d8, d10
	b	L1e447c
L1e4464:
	mov	x0, x24
	bl	imp_objc_release
	b	L1e448c
L1e4470:
	fcmp	d8, d12
	b.le	L1e447c
	fdiv	d8, d8, d13
L1e447c:
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d8, d11
	b.gt	L1e44c0
L1e448c:
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1e4400
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x9, x27
	mov	x10, x21
	cbnz	x0, L1e43e4
L1e44bc:
	fmov	d8, xzr
L1e44c0:
	mov	x0, x20
	bl	imp_objc_release
	b	L1e44d0
L1e44cc:
	fmov	d8, xzr
L1e44d0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #1998848
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e4520
	mov	v0.16b, v8.16b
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
L1e4520:
	bl	imp___stack_chk_fail

// @function 1e4524   
sub_1e4524:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1e4558   
sub_1e4558:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #1810432
	add	x0, x0, #510
	bl	imp_objc_getClass
	adrp	x8, #4603904
	str	x0, [x8, #2928]
	adrp	x0, #1843200
	add	x0, x0, #1391
	bl	imp_objc_getClass
	adrp	x8, #4603904
	str	x0, [x8, #2936]
	ldp	x29, x30, [sp], #16
	ret

// @function 1e4590   
sub_1e4590:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4603904
	ldr	w8, [x8, #2960]
	cmp	w8, #0
	b.le	L1e45e0
L1e45c0:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
L1e45e0:
	adrp	x8, #2375680
	ldr	x0, [x8, #2568]
	adrp	x8, #2351104
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2351104
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2093056  // str "chat.exactTime"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.ls	L1e45c0
	cbz	w20, L1e45c0
	mov	x0, x19
	bl	sub_1e3e88
	cbz	w0, L1e45c0
	adrp	x1, #2154496  // str "message"
	add	x1, x1, #3904
	mov	x0, x19
	bl	sub_1e3f28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1e42e8
	fmov	d1, #20.00000000
	fadd	d1, d8, d1
	fcmp	d0, #0.0
	fcsel	d8, d1, d8, gt
	mov	x0, x20
	bl	imp_objc_release
	b	L1e45c0

// @function 1e5614   
sub_1e5614:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2379776
	ldrsw	x9, [x9, #376]
	ldr	x0, [x8, x9]
	adrp	x8, #2351104
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d8, #1.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #2379776
	ldrsw	x9, [x9, #380]
	ldr	x0, [x8, x9]
	mov	x1, x20
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 1e5678   
sub_1e5678:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #2379776
	ldrsw	x9, [x9, #380]
	ldr	x0, [x8, x9]
	adrp	x8, #1994752
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2347008
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1e5790   
sub_1e5790:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2379776
	ldrsw	x9, [x9, #376]
	ldr	x0, [x8, x9]
	adrp	x8, #2351104
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #2379776
	ldrsw	x21, [x9, #380]
	ldr	x0, [x8, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #503644
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2347008
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1e5838   
sub_1e5838:
	ldr	x0, [x0, #32]
	adrp	x8, #2351104
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 1e6f54   
sub_1e6f54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	fcmp	d1, d2
	fcsel	d3, d2, d1, mi
	fcsel	d5, d1, d2, mi
	fcmp	d3, d0
	fcsel	d4, d3, d0, gt
	fcmp	d5, d0
	fcsel	d3, d0, d5, gt
	fsub	d3, d4, d3
	str	d4, [x2]
	fdiv	d6, d3, d4
	fcmp	d4, #0.0
	fmov	d5, xzr
	fcsel	d6, d6, d5, gt
	str	d6, [x1]
	nop
	ldr	d6, #874272
	fcmp	d3, d6
	b.mi	L1e7004
	fcmp	d4, d0
	b.ne	L1e6fc8
	fsub	d0, d1, d2
	fdiv	d0, d0, d3
	fmov	d1, #6.00000000
	bl	imp_fmod
	b	L1e6ff0
L1e6fc8:
	fcmp	d4, d1
	fsub	d1, d0, d1
	fdiv	d1, d1, d3
	fmov	d4, #4.00000000
	fadd	d1, d1, d4
	fsub	d0, d2, d0
	fdiv	d0, d0, d3
	fmov	d2, #2.00000000
	fadd	d0, d0, d2
	fcsel	d0, d1, d0, ne
L1e6ff0:
	fmov	d1, #6.00000000
	fadd	d2, d0, d1
	fcmp	d0, #0.0
	fcsel	d0, d2, d0, mi
	fdiv	d5, d0, d1
L1e7004:
	str	d5, [x19]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1e7014   
sub_1e7014:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	v8.16b, v2.16b
	mov	v9.16b, v1.16b
	fmov	d10, #1.00000000
	mov	v1.16b, v10.16b
	bl	imp_fmod
	fadd	d0, d0, d10
	mov	v1.16b, v10.16b
	bl	imp_fmod
	fmov	d1, #6.00000000
	fmul	d11, d0, d1
	fmul	d9, d9, d8
	fmov	d1, #2.00000000
	mov	v0.16b, v11.16b
	bl	imp_fmod
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
	fabs	d0, d0
	fsub	d0, d10, d0
	fmul	d1, d9, d0
	fsub	d0, d8, d9
	fcvtms	w8, d11
	cmp	w8, #4
	b.hi	L1e70c4
	fmov	d3, xzr
	adrp	x9, #1208320
	add	x9, x9, #944
	adr	x10, #24
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	mov	v2.16b, v9.16b
	mov	v4.16b, v1.16b
	br	x10
	mov	v2.16b, v1.16b
	mov	v4.16b, v9.16b
	b	L1e70f8
L1e70c4:
	fmov	d4, xzr
	mov	v2.16b, v9.16b
	b	L1e70d8
	fmov	d2, xzr
	mov	v4.16b, v9.16b
L1e70d8:
	mov	v3.16b, v1.16b
	b	L1e70f8
	fmov	d2, xzr
	mov	v4.16b, v1.16b
	b	L1e70f4
	fmov	d4, xzr
	mov	v2.16b, v1.16b
L1e70f4:
	mov	v3.16b, v9.16b
L1e70f8:
	fadd	d1, d0, d2
	str	d1, [x21]
	fadd	d1, d0, d4
	str	d1, [x20]
	fadd	d0, d0, d3
	str	d0, [x19]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	ret

// @function 1e7128   
sub_1e7128:
	sub	sp, sp, #112
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v2.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v0.16b
	adrp	x8, #1986560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x19, #4591616
	ldr	x0, [x19, #2968]
	cbnz	x0, L1e7170
	bl	imp_CGColorSpaceCreateDeviceRGB
	str	x0, [x19, #2968]
L1e7170:
	stp	d10, d9, [sp, #8]
	str	d8, [sp, #24]
	mov	x8, #4607182418800017408
	str	x8, [sp, #32]
	add	x1, sp, #8
	bl	imp_CGColorCreate
	bl	imp_CFAutorelease
	ldr	x8, [sp, #40]
	adrp	x9, #1986560
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e71bc
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	add	sp, sp, #112
	ret
L1e71bc:
	bl	imp___stack_chk_fail

// @function 1e8324   
sub_1e8324:
	ldr	x0, [x0, #32]
	adrp	x8, #2342912
	ldr	x1, [x8, #1136]  // sel paint
	b	imp_objc_msgSend

// @function 1e8484   
sub_1e8484:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2367488
	ldrsw	x9, [x9, #420]
	ldr	x0, [x8, x9]
	adrp	x8, #2338816
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d8, #1.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #2367488
	ldrsw	x9, [x9, #424]
	ldr	x0, [x8, x9]
	mov	x1, x20
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 1e84e8   
sub_1e84e8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #2367488
	ldrsw	x9, [x9, #424]
	ldr	x0, [x8, x9]
	adrp	x8, #1982464
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2334720
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1e8638   
sub_1e8638:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2367488
	ldrsw	x9, [x9, #420]
	ldr	x0, [x8, x9]
	adrp	x8, #2338816
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #2367488
	ldrsw	x21, [x9, #424]
	ldr	x0, [x8, x21]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #491700
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2334720
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1e86e0   
sub_1e86e0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2338816
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	cbz	x0, L1e8718
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x1
L1e8718:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1e883c   
sub_1e883c:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L1e8854
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L1e8854:
	ret

// @function 1e88f8   
sub_1e88f8:
	ldr	x0, [x0, #32]
	cbz	x0, L1e8908
	ldr	x1, [x0, #16]
	br	x1
L1e8908:
	ret

// @function 1ea0b0   
sub_1ea0b0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	str	wzr, [sp, #12]
	adrp	x8, #2351104
	ldr	x0, [x8, #2632]
	adrp	x8, #2326528
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2326528
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	w2, #0
	cbz	w0, L1ea18c
	adrp	x8, #2326528
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.ne	L1ea188
	adrp	x8, #2351104
	ldr	x20, [x8, #3448]
	adrp	x8, #2330624
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #584]  // sel scanHexInt:
	add	x2, sp, #12
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	w2, [sp, #12]
	b	L1ea18c
L1ea188:
	mov	w2, #0
L1ea18c:
	adrp	x8, #2351104
	ldr	x0, [x8, #2640]
	adrp	x8, #2330624
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 1eab0c   
sub_1eab0c:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #1974272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	str	x0, [sp, #8]
	adrp	x8, #2351104
	ldr	x0, [x8, #2784]
	adrp	x8, #2326528
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	str	x19, [sp]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2326528
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1eac48
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x21, #2326528
L1eabb8:
	mov	x19, #0
	adrp	x8, #2326528
	ldr	x25, [x8, #3136]  // sel CGColor
	ldr	x26, [x21, #3936]
L1eabc8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1eabe0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1eabe0:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x19, lsl #3]
	bl	sub_1ea0b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L1eabc8
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1eabb8
L1eac48:
	mov	x0, x22
	bl	imp_objc_release
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	mov	x1, x20
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x23, x0
	adrp	x8, #2351104
	ldr	x0, [x8, #3200]
	ldr	x21, [sp]
	ldp	d2, d3, [x21, #40]
	adrp	x8, #2334720
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d4, #12.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2334720
	ldr	x1, [x8, #1616]  // sel addClip
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2330624
	ldr	x1, [x8, #2224]  // sel CGContext
	ldr	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	d2, [x21, #40]
	adrp	x8, #1974272
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	fmov	d3, xzr
	mov	x1, x23
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGGradientRelease
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1974272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ead3c
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L1ead3c:
	bl	imp___stack_chk_fail

// @function 1eb548   
sub_1eb548:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2347008
	ldr	x0, [x8, #2568]
	adrp	x8, #2322432
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2195456  // str "nick.gradPresets"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2347008
	ldr	x0, [x8, #2592]
	adrp	x8, #2322432
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2322432
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1eb5f8   
sub_1eb5f8:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #720
	adrp	x8, #1970176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x22, #2068480  // str "n"
	add	x22, x22, #2944
	stur	x22, [x29, #-216]
	adrp	x0, #2195456  // str "\u041d\u0435\u0431\u043e"
	add	x0, x0, #2880
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	adrp	x8, #2121728  // str "c"
	add	x8, x8, #4032
	stur	x0, [x29, #-192]
	stur	x8, [x29, #-208]
	mov	x23, x8
	adrp	x8, #2195456  // str "#7DD3FC"
	add	x8, x8, #2336
	adrp	x9, #2195456  // str "#C084FC"
	add	x9, x9, #2368
	stp	x8, x9, [x29, #-232]
	adrp	x8, #2347008
	ldr	x0, [x8, #2592]
	mov	x21, x8
	adrp	x8, #2322432
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #232
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	adrp	x26, #2068480  // str "s"
	add	x26, x26, #64
	stur	x0, [x29, #-184]
	stur	x26, [x29, #-200]
	adrp	x8, #2347008
	ldr	x0, [x8, #2576]
	mov	x27, x8
	adrp	x8, #2322432
	ldr	x20, [x8, #2736]  // sel numberWithInt:
	mov	x1, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	stur	x0, [x29, #-176]
	adrp	x24, #2347008
	ldr	x0, [x24, #2584]
	adrp	x8, #2322432
	ldr	x19, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #192
	sub	x3, x29, #216
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	stur	x0, [x29, #-168]
	str	x22, [sp, #536]
	adrp	x0, #2195456  // str "\u0417\u0430\u043a\u0430\u0442"
	add	x0, x0, #2912
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	stur	x0, [x29, #-256]
	str	x23, [sp, #544]
	mov	x28, x23
	adrp	x8, #2195456  // str "#FF9F43"
	add	x8, x8, #2944
	adrp	x9, #2195456  // str "#FF5A8A"
	add	x9, x9, #2976
	str	x8, [sp, #512]
	str	x9, [sp, #520]
	adrp	x8, #2195456  // str "#8B5CF6"
	add	x8, x8, #3008
	str	x8, [sp, #528]
	ldr	x0, [x21, #2592]
	mov	x23, x21
	add	x2, sp, #512
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	stur	x0, [x29, #-248]
	str	x26, [sp, #552]
	ldr	x0, [x27, #2576]
	mov	x1, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	stur	x0, [x29, #-240]
	ldr	x0, [x24, #2584]
	sub	x2, x29, #256
	add	x3, sp, #536
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	stur	x0, [x29, #-160]
	str	x22, [sp, #464]
	adrp	x0, #2195456  // str "\u041c\u044f\u0442\u0430"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	str	x0, [sp, #488]
	adrp	x8, #2195456  // str "#6EE7B7"
	add	x8, x8, #3072
	str	x28, [sp, #472]
	mov	x21, x28
	adrp	x9, #2195456  // str "#22D3EE"
	add	x9, x9, #3104
	stp	x8, x9, [sp, #448]
	ldr	x0, [x23, #2592]
	add	x2, sp, #448
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #496]
	str	x26, [sp, #480]
	ldr	x0, [x27, #2576]
	mov	x1, x20
	str	x20, [sp, #8]
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #504]
	ldr	x0, [x24, #2584]
	add	x2, sp, #488
	add	x3, sp, #464
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	stur	x0, [x29, #-152]
	str	x22, [sp, #400]
	adrp	x0, #2195456  // str "\u041e\u0433\u043e\u043d\u044c"
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #424]
	adrp	x8, #2195456  // str "#FFD65A"
	add	x8, x8, #3168
	str	x28, [sp, #408]
	adrp	x9, #2195456  // str "#FF5A1F"
	add	x9, x9, #3200
	stp	x8, x9, [sp, #384]
	ldr	x0, [x23, #2592]
	add	x2, sp, #384
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	str	x0, [sp, #432]
	str	x26, [sp, #416]
	ldr	x0, [x27, #2576]
	adrp	x8, #2322432
	ldr	x28, [x8, #2744]  // sel numberWithDouble:
	fmov	d8, #1.50000000
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #440]
	ldr	x0, [x24, #2584]
	add	x2, sp, #424
	add	x3, sp, #400
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	stur	x0, [x29, #-144]
	str	x22, [sp, #336]
	adrp	x0, #2195456  // str "\u041b\u0451\u0434"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #360]
	adrp	x8, #2195456  // str "#FFFFFF"
	add	x8, x8, #416
	str	x21, [sp, #344]
	adrp	x9, #2195456  // str "#93C5FD"
	add	x9, x9, #3264
	stp	x8, x9, [sp, #320]
	ldr	x0, [x23, #2592]
	mov	x27, x23
	add	x2, sp, #320
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #368]
	str	x26, [sp, #352]
	adrp	x23, #2347008
	ldr	x0, [x23, #2576]
	mov	x1, x20
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	str	x0, [sp, #376]
	ldr	x0, [x24, #2584]
	add	x2, sp, #360
	add	x3, sp, #336
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	stur	x0, [x29, #-136]
	str	x22, [sp, #272]
	adrp	x0, #2195456  // str "\u041d\u0435\u043e\u043d"
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #296]
	str	x21, [sp, #280]
	adrp	x9, #2195456  // str "#F472B6"
	add	x9, x9, #3328
	adrp	x8, #2195456  // str "#22D3EE"
	add	x8, x8, #3104
	stp	x8, x9, [sp, #248]
	adrp	x8, #2195456  // str "#A3E635"
	add	x8, x8, #3360
	str	x8, [sp, #264]
	ldr	x0, [x27, #2592]
	mov	x20, x27
	add	x2, sp, #248
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #304]
	str	x26, [sp, #288]
	ldr	x0, [x23, #2576]
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #312]
	ldr	x0, [x24, #2584]
	add	x2, sp, #296
	add	x3, sp, #272
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-128]
	str	x22, [sp, #200]
	adrp	x0, #2195456  // str "\u0421\u0430\u043a\u0443\u0440\u0430"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #224]
	adrp	x8, #2121728  // str "c"
	add	x8, x8, #4032
	str	x8, [sp, #208]
	adrp	x8, #2195456  // str "#FBCFE8"
	add	x10, x8, #3424
	nop
	add	x8, x8, #3328
	stp	x10, x8, [sp, #184]
	ldr	x0, [x20, #2592]
	mov	x26, x20
	add	x2, sp, #184
	mov	x1, x25
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #232]
	adrp	x8, #2068480  // str "s"
	add	x8, x8, #64
	str	x8, [sp, #216]
	adrp	x8, #2347008
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #8]
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #240]
	ldr	x0, [x24, #2584]
	add	x2, sp, #224
	add	x3, sp, #200
	mov	x1, x19
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-120]
	ldr	x0, [x26, #2592]
	sub	x2, x29, #168
	mov	x1, x25
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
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
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1970176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ebca8
	mov	x0, x19
	add	sp, sp, #720
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
L1ebca8:
	bl	imp___stack_chk_fail

// @function 1ec630   
sub_1ec630:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	stp	xzr, xzr, [x29, #-16]
	stur	xzr, [x29, #-24]
	str	xzr, [sp, #32]
	adrp	x8, #2322432
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	sub	x2, x29, #8
	sub	x3, x29, #16
	sub	x4, x29, #24
	add	x5, sp, #32
	bl	imp_objc_msgSend
	adrp	x8, #2342912
	ldr	x0, [x8, #2632]
	ldur	d0, [x29, #-8]
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fmov	d2, #1.00000000
	fmin	d0, d0, d2
	nop
	ldr	d3, #476636
	fmul	d0, d0, d3
	fcvtas	x8, d0
	ldur	d0, [x29, #-16]
	fmaxnm	d0, d0, d1
	fmin	d0, d0, d2
	fmul	d0, d0, d3
	fcvtas	x9, d0
	ldur	d0, [x29, #-24]
	fmaxnm	d0, d0, d1
	fmin	d0, d0, d2
	fmul	d0, d0, d3
	fcvtas	x10, d0
	adrp	x11, #2322432
	ldr	x1, [x11, #352]  // sel stringWithFormat:
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2191360  // str "#%02X%02X%02X"
	add	x2, x2, #3456
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 1eeb3c   
sub_1eeb3c:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	stp	xzr, xzr, [sp, #48]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	x8, xzr, [sp]
	adrp	x8, #2314240
	ldr	x21, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #56
	add	x3, sp, #48
	add	x4, sp, #40
	add	x5, sp, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2334720
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #56]
	ldp	d2, d1, [sp, #16]
	fsub	d1, d1, d0
	fmul	d1, d1, d8
	fadd	d0, d0, d1
	ldr	d1, [sp, #48]
	fsub	d2, d2, d1
	fmul	d2, d2, d8
	fadd	d1, d1, d2
	ldr	d2, [sp, #40]
	ldr	d3, [sp, #8]
	fsub	d3, d3, d2
	fmul	d3, d3, d8
	fadd	d2, d2, d3
	adrp	x8, #2314240
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue
