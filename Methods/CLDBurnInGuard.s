// @function d3484 CLDBurnInGuard +shared @16@0:8
CLDBurnInGuard_class_shared_d3484:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3534848
	ldr	x8, [x8, #176]
	cmn	x8, #1
	b.ne	Ld34ac
Ld349c:
	adrp	x8, #3534848
	ldr	x0, [x8, #168]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
Ld34ac:
	adrp	x0, #3534848
	add	x0, x0, #176
	adrp	x1, #3190784
	add	x1, x1, #784
	bl	imp_dispatch_once
	b	Ld349c

// @function d34f8 CLDBurnInGuard -init @16@0:8
CLDBurnInGuard_init_d34f8:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3497984
	ldr	x8, [x8, #1416]
	stp	x0, x8, [sp]
	adrp	x8, #3477504
	ldr	x1, [x8, #264]  // sel init
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, Ld357c
	adrp	x8, #3493888
	ldr	x0, [x8, #2616]
	adrp	x8, #3469312
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3469312
	ldr	x3, [x8, #2872]  // sel refresh
	adrp	x8, #3182592
	nop
	ldr	x4, [x8, #160]
	adrp	x8, #3477504
	ldr	x1, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x2, x19
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Ld357c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function d3590 CLDBurnInGuard -refresh v16@0:8
CLDBurnInGuard_refresh_d3590:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3493888
	ldr	x0, [x8, #2568]
	adrp	x8, #3469312
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3469312
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3211264  // str "feature.oledShift"
	add	x2, x2, #2976
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3534848
	ldrb	w9, [x8, #160]
	cmp	w9, w20
	b.ne	Ld360c
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
Ld360c:
	strb	w20, [x8, #160]
	ldr	x0, [x19, #8]
	adrp	x8, #3473408
	ldr	x21, [x8, #1208]  // sel invalidate
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, #16]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, #16]
	str	xzr, [x19, #16]
	bl	imp_objc_release
	ldr	x0, [x19, #8]
	str	xzr, [x19, #8]
	bl	imp_objc_release
	cbz	w20, Ld373c
	bl	imp_CACurrentMediaTime
	adrp	x22, #3493888
	ldr	x0, [x22, #2976]
	adrp	x8, #3469312
	ldr	x3, [x8, #3152]  // sel tick
	adrp	x8, #3473408
	ldr	x20, [x8, #1224]  // sel scheduledTimerWithTimeInterval:target:selector:userInfo:repeats:
	fmov	d0, #20.00000000
	mov	x1, x20
	mov	x2, x19
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #8]
	str	x0, [x19, #8]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #8]
	adrp	x8, #3473408
	ldr	x21, [x8, #840]  // sel setTolerance:
	fmov	d0, #2.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2976]
	adrp	x8, #3485696
	ldr	x3, [x8, #40]  // sel idleCheck
	fmov	d0, #1.00000000
	mov	x1, x20
	mov	x2, x19
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #16]
	str	x0, [x19, #16]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #16]
	adrp	x8, #1626112
	ldr	d0, [x8, #1880]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3493888
	ldr	x0, [x8, #2560]
	adrp	x8, #3469312
	ldr	x1, [x8, #2712]  // sel log:
	mov	x8, #4616189618054758400
	mov	x9, #4634766966517661696
	stp	x9, x8, [sp, #16]
	mov	x8, #4626322717216342016
	mov	x9, #4611686018427387904
	stp	x9, x8, [sp]
	adrp	x2, #3276800  // str "OLED anti burn-in: on (elements \u00b1%.0f pt every %.0f s, dim %.0f%% after %.0f s)"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	fmov	d0, xzr
	b	Ld3778
Ld373c:
	adrp	x8, #3117056
	ldr	x8, [x8, #152]
	adrp	x9, #3534848
	add	x9, x9, #184
	ldr	q0, [x8]
	str	q0, [x9]
	adrp	x8, #3493888
	ldr	x0, [x8, #2560]
	adrp	x8, #3469312
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3276800  // str "OLED anti burn-in: off"
	add	x2, x2, #320
	bl	imp_objc_msgSend
	adrp	x8, #1626112
	ldr	d0, [x8, #1880]
Ld3778:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	sub_d3394

// @function d378c CLDBurnInGuard -tick v16@0:8
CLDBurnInGuard_tick_d378c:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #24]
	add	x9, x8, #1
	str	x9, [x0, #24]
	and	x8, x8, #0x3
	adrp	x9, #1921024
	add	x9, x9, #2472
	add	x8, x9, x8, lsl #4
	ldp	d8, d9, [x8]
	adrp	x8, #3493888
	ldr	x0, [x8, #3368]
	adrp	x8, #3473408
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3473408
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fmov	d1, #2.00000000
	fcsel	d10, d0, d1, ne
	mov	x0, x19
	bl	imp_objc_release
	fadd	d0, d8, d8
	fmul	d0, d0, d10
	frinta	d0, d0
	fdiv	d0, d0, d10
	fadd	d1, d9, d9
	fmul	d1, d1, d10
	frinta	d1, d1
	fdiv	d1, d1, d10
	adrp	x8, #3534848
	add	x8, x8, #184
	stp	d0, d1, [x8]
	fmov	d0, #2.50000000
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	b	sub_d3394

// @function d384c CLDBurnInGuard -.cxx_destruct v16@0:8
CLDBurnInGuard__cxx_destruct_d384c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
