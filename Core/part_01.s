// @function 1041c   
sub_1041c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L10494
	adrp	x8, #4268032
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #4014080  // str "skytok-crashes"
	add	x2, x2, #1376
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	mov	x20, x0
	b	L10498
L10494:
	mov	x20, #0
L10498:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 104b0   
sub_104b0:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	mov	x21, #0
	adr	x22, #852
	nop
	str	x22, [sp, #16]
	adrp	x8, #2424832
	ldr	d0, [x8, #1728]
	str	d0, [sp, #24]
	adrp	x23, #4329472
	add	x23, x23, #1952
	adrp	x24, #2424832
	add	x24, x24, #1736
L104f8:
	ldr	w20, [x24, x21]
	mov	x2, sp
	mov	x0, x20
	mov	x1, #0
	bl	imp_sigaction
	cbnz	w0, L10548
	ldrb	w8, [sp, #12]
	tbz	w8, #6, L10524
	ldr	x8, [sp]
	cmp	x8, x22
	b.eq	L10548
L10524:
	tbnz	w19, #0, L10530
	ldr	x8, [x23]
	cbnz	x8, L10538
L10530:
	ldr	q0, [sp]
	str	q0, [x23]
L10538:
	add	x1, sp, #16
	mov	x0, x20
	mov	x2, #0
	bl	imp_sigaction
L10548:
	add	x21, x21, #4
	add	x23, x23, #16
	cmp	x21, #24
	b.ne	L104f8
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret

// @function 10570   
sub_10570:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_NSGetUncaughtExceptionHandler
	adr	x8, #2884
	nop
	cmp	x0, x8
	b.eq	L105a4
	adrp	x8, #4329472
	str	x0, [x8, #3064]
	adr	x0, #2860
	nop
	ldp	x29, x30, [sp], #16
	b	imp_NSSetUncaughtExceptionHandler
L105a4:
	ldp	x29, x30, [sp], #16
	ret

// @function 105ac   
sub_105ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4329472
	ldr	w8, [x8, #1936]
	cbnz	w8, L10688
	mov	w0, #1
	bl	sub_104b0
	bl	sub_10570
	mov	w0, #17
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3915776
	ldr	x0, [x0, #816]
	mov	x1, #0
	mov	x2, #0
	mov	x3, x19
	bl	imp_dispatch_source_create
	adrp	x20, #4329472
	ldr	x8, [x20, #3080]
	str	x0, [x20, #3080]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x20, #3080]
	mov	x0, #0
	mov	x1, #58368
	movk	x1, #21515, lsl #16
	movk	x1, #2, lsl #32
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	x2, #58368
	movk	x2, #21515, lsl #16
	movk	x2, #2, lsl #32
	mov	w3, #37888
	movk	w3, #30517, lsl #16
	bl	imp_dispatch_source_set_timer
	ldr	x0, [x20, #3080]
	adrp	x1, #3915776
	add	x1, x1, #2848
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x20, #3080]
	bl	imp_dispatch_resume
	adrp	x8, #4292608
	ldr	x0, [x8, #2560]
	adrp	x8, #4268032
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #4014080  // str "crash: catcher ready"
	add	x2, x2, #1248
	bl	imp_objc_msgSend
L10688:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 10694   
sub_10694:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x2
	mov	x22, x1
	adrp	x8, #4272128
	ldr	x21, [x8, #416]  // sel lastPathComponent
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4272128
	ldr	x23, [x8, #536]  // sel rangeOfString:
	adrp	x26, #4009984  // str "-"
	add	x26, x26, #4000
	mov	x0, x25
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	add	x2, x0, #1
	adrp	x8, #4272128
	ldr	x27, [x8, #544]  // sel substringFromIndex:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	add	x2, x0, #1
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4272128
	ldr	x1, [x8, #552]  // sel compare:options:
	mov	x0, x19
	mov	x2, x22
	mov	w3, #64
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 10824   
sub_10824:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #528
	mov	x19, x0
	adrp	x8, #3915776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #4329472
	ldr	w9, [x8, #1936]
	cbz	w9, L108a4
	ldur	x8, [x29, #-88]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10bc0
	mov	x0, x19
	mov	x1, #0
	add	sp, sp, #528
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_signal
L108a4:
	mov	x20, x2
	mov	x21, x1
	mov	w9, #1
	str	w9, [x8, #1936]
	adrp	x24, #4329472
	str	wzr, [x24, #2048]
	mov	x0, #0
	bl	imp_time
	adrp	x8, #4329472
	str	x0, [x8, #2056]
	adrp	x0, #3330048
	add	x0, x0, #3811
	bl	sub_10bc4
	tbnz	w0, #31, L10a9c
	mov	x22, x0
	adrp	x23, #4329472
	add	x23, x23, #1636
	mov	x0, x23
	bl	imp_strlen
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_write
	adrp	x1, #3330048
	add	x1, x1, #3818
	mov	x0, x22
	mov	w2, #7
	bl	imp_write
	sub	w8, w19, #4
	cmp	w8, #7
	b.hi	L10930
	adrp	x9, #3915776
	add	x9, x9, #2880
	ldr	x1, [x9, w8, sxtw #3]
	b	L10938
L10930:
	adrp	x1, #3330048
	add	x1, x1, #3811
L10938:
	mov	x0, x22
	bl	sub_10d60
	adrp	x1, #3330048
	add	x1, x1, #3826
	mov	x0, x22
	mov	w2, #2
	bl	imp_write
	sxtw	x1, w19
	mov	x0, x22
	bl	sub_10d9c
	adrp	x1, #3330048
	add	x1, x1, #3829
	mov	x0, x22
	mov	w2, #8
	bl	imp_write
	cbz	x21, L109a0
	ldrsw	x1, [x21, #8]
	mov	x0, x22
	bl	sub_10d9c
	adrp	x1, #3330048
	add	x1, x1, #3838
	mov	x0, x22
	mov	w2, #10
	bl	imp_write
	ldr	x1, [x21, #24]
	b	L109c4
L109a0:
	mov	x0, x22
	mov	x1, #0
	bl	sub_10d9c
	adrp	x1, #3330048
	add	x1, x1, #3838
	mov	x0, x22
	mov	w2, #10
	bl	imp_write
	mov	x1, #0
L109c4:
	mov	x0, x22
	bl	sub_10e84
	adrp	x1, #3330048
	add	x1, x1, #3606
	mov	x0, x22
	mov	w2, #1
	bl	imp_write
	cbz	x20, L10a34
	ldr	x8, [x20, #48]
	cbz	x8, L10a34
	adrp	x1, #3330048
	add	x1, x1, #3849
	mov	x0, x22
	mov	w2, #4
	bl	imp_write
	ldr	x8, [x20, #48]
	ldr	x1, [x8, #272]
	mov	x0, x22
	bl	sub_10f54
	adrp	x1, #3330048
	add	x1, x1, #3854
	mov	x0, x22
	mov	w2, #4
	bl	imp_write
	ldr	x8, [x20, #48]
	ldr	x1, [x8, #256]
	mov	x0, x22
	bl	sub_10f54
L10a34:
	adrp	x1, #3330048
	add	x1, x1, #3859
	mov	x0, x22
	mov	w2, #16
	bl	imp_write
	add	x0, sp, #8
	mov	w1, #64
	bl	imp_backtrace
	cmp	w0, #1
	b.lt	L10a78
	mov	w23, w0
	add	x25, sp, #8
L10a64:
	ldr	x1, [x25], #8
	mov	x0, x22
	bl	sub_10f54
	subs	x23, x23, #1
	b.ne	L10a64
L10a78:
	adrp	x1, #3330048
	add	x1, x1, #3953
	mov	x0, x22
	mov	w2, #39
	bl	imp_write
	mov	x0, x22
	bl	sub_f228
	mov	x0, x22
	bl	imp_close
L10a9c:
	mov	x8, #0
	adrp	x25, #4329472
	add	x25, x25, #1952
	adrp	x23, #2424832
	add	x23, x23, #1736
L10ab0:
	ldr	w9, [x23, x8]
	cmp	w9, w19
	b.eq	L10afc
	add	x25, x25, #16
	add	x8, x8, #4
	cmp	x8, #24
	b.ne	L10ab0
	mov	x20, #0
	adrp	x19, #4329472
	add	x19, x19, #1952
L10ad8:
	ldr	w0, [x23, x20]
	mov	x1, x19
	mov	x2, #0
	bl	imp_sigaction
	add	x20, x20, #4
	add	x19, x19, #16
	cmp	x20, #24
	b.ne	L10ad8
	b	L10b80
L10afc:
	mov	x26, #0
	adrp	x22, #4329472
	add	x22, x22, #1952
L10b08:
	ldr	w0, [x23, x26]
	mov	x1, x22
	mov	x2, #0
	bl	imp_sigaction
	add	x26, x26, #4
	add	x22, x22, #16
	cmp	x26, #24
	b.ne	L10b08
	ldrb	w8, [x25, #12]
	tbnz	w8, #6, L10b48
	ldr	x8, [x25]
	cmp	x8, #2
	b.lo	L10b64
	mov	x0, x19
	blr	x8
	b	L10b80
L10b48:
	ldr	x8, [x25]
	cbz	x8, L10b64
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blr	x8
	b	L10b80
L10b64:
	cmp	w19, #6
	b.ne	L10b80
	mov	w0, #6
	mov	x1, #0
	bl	imp_signal
	mov	w0, #6
	bl	imp_raise
L10b80:
	mov	w8, #1
	str	w8, [x24, #2048]
	ldur	x8, [x29, #-88]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10bc0
	add	sp, sp, #528
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L10bc0:
	bl	imp___stack_chk_fail

// @function 10bc4   
sub_10bc4:
	sub	sp, sp, #144
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #3915776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #4329472
	ldrb	w8, [x8, #736]
	cbz	w8, L10d30
	mov	x19, x0
	movi	v0.16b, #0
	stur	q0, [sp, #88]
	stur	q0, [sp, #78]
	stur	q0, [sp, #62]
	stur	q0, [sp, #46]
	mov	w8, #29283
	movk	w8, #29537, lsl #16
	str	w8, [sp, #40]
	mov	w8, #11624
	strh	w8, [sp, #44]
	strb	wzr, [sp, #39]
	mov	x0, #0
	bl	imp_time
	mov	w8, #22
	mov	x9, #-3689348814741910324
	movk	x9, #52429
	mov	w10, #10
	add	x11, sp, #16
L10c3c:
	add	x13, x8, #1
	umulh	x12, x0, x9
	lsr	x12, x12, #3
	msub	w14, w12, w10, w0
	orr	w14, w14, #0x30
	strb	w14, [x11, x8]
	sub	x8, x8, #1
	cmp	x13, #2
	b.lo	L10c6c
	cmp	x0, #9
	mov	x0, x12
	b.hi	L10c3c
L10c6c:
	add	x9, sp, #16
	add	x8, x9, x8
	add	x2, x8, #1
	add	x0, sp, #40
	mov	w1, #64
	bl	sub_1104c
	adrp	x2, #3330048
	add	x2, x2, #3315
	add	x0, sp, #40
	mov	w1, #64
	bl	sub_1104c
	add	x0, sp, #40
	mov	w1, #64
	mov	x2, x19
	bl	sub_1104c
	adrp	x2, #3330048
	add	x2, x2, #3876
	add	x0, sp, #40
	mov	w1, #64
	bl	sub_1104c
	adrp	x19, #4329472
	add	x19, x19, #2064
	strb	wzr, [x19]
	adrp	x2, #4329472
	add	x2, x2, #736
	mov	x0, x19
	mov	w1, #1000
	bl	sub_1104c
	adrp	x2, #3330048
	add	x2, x2, #3881
	mov	x0, x19
	mov	w1, #1000
	bl	sub_1104c
	add	x2, sp, #40
	mov	x0, x19
	mov	w1, #1000
	bl	sub_1104c
	mov	w8, #420
	str	x8, [sp]
	mov	x0, x19
	mov	w1, #1537
	bl	imp_open
	ldur	x8, [x29, #-24]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.eq	L10d4c
	b	L10d5c
L10d30:
	ldur	x8, [x29, #-24]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10d5c
	mov	w0, #-1
L10d4c:
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	add	sp, sp, #144
	ret
L10d5c:
	bl	imp___stack_chk_fail

// @function 10d60   
sub_10d60:
	cbz	x1, L10d98
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	mov	x0, x1
	bl	imp_strlen
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_write
L10d98:
	ret

// @function 10d9c   
sub_10d9c:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3915776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	cmp	x1, #0
	cneg	x10, x1, mi
	mov	x8, #94489280512
	mov	w9, #22
	strb	wzr, [sp, #23]
	mov	x11, #-3689348814741910324
	movk	x11, #52429
	mov	w12, #10
	mov	x13, sp
	mov	x14, #-4294967296
L10de8:
	add	x16, x9, #1
	umulh	x15, x10, x11
	lsr	x15, x15, #3
	msub	w17, w15, w12, w10
	orr	w17, w17, #0x30
	strb	w17, [x13, x9]
	add	x8, x8, x14
	sub	x9, x9, #1
	cmp	x16, #3
	b.lo	L10e1c
	cmp	x10, #9
	mov	x10, x15
	b.hi	L10de8
L10e1c:
	tbnz	x1, #63, L10e28
	add	x8, x9, #1
	b	L10e38
L10e28:
	asr	x8, x8, #32
	mov	x9, sp
	mov	w10, #45
	strb	w10, [x9, x8]
L10e38:
	mov	x9, sp
	add	x20, x9, x8
	mov	x0, x20
	bl	imp_strlen
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_write
	ldr	x8, [sp, #24]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10e80
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret
L10e80:
	bl	imp___stack_chk_fail

// @function 10e84   
sub_10e84:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3915776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	strb	wzr, [sp, #23]
	mov	x8, #73014444032
	mov	x9, #77309411328
	mov	w10, #18
	adrp	x11, #3330048
	add	x11, x11, #3928
	add	x12, sp, #4
	mov	x13, #-4294967296
L10ec8:
	and	x14, x1, #0xf
	ldrb	w14, [x11, x14]
	strb	w14, [x12, x10]
	lsr	x1, x1, #4
	add	x8, x8, x13
	add	x9, x9, x13
	cbz	x1, L10ef4
	add	x14, x10, #1
	sub	x10, x10, #1
	cmp	x14, #3
	b.hi	L10ec8
L10ef4:
	asr	x9, x9, #32
	add	x10, sp, #4
	mov	w11, #120
	strb	w11, [x10, x9]
	add	x20, x10, x8, asr #32
	mov	w8, #48
	strb	w8, [x20]
	mov	x0, x20
	bl	imp_strlen
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_write
	ldr	x8, [sp, #24]
	adrp	x9, #3915776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10f50
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret
L10f50:
	bl	imp___stack_chk_fail

// @function 10f54   
sub_10f54:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x19, x0
	bl	sub_10e84
	cbz	x20, L11024
	mov	x1, sp
	mov	x0, x20
	bl	imp_dladdr
	cbz	w0, L11024
	ldr	x0, [sp]
	cbz	x0, L11024
	mov	w1, #47
	bl	imp_strrchr
	mov	x21, x0
	adrp	x1, #3330048
	add	x1, x1, #3945
	mov	x0, x19
	mov	w2, #1
	bl	imp_write
	ldr	x8, [sp]
	cmp	x21, #0
	csinc	x1, x8, x21, eq
	mov	x0, x19
	bl	sub_10d60
	adrp	x1, #3330048
	add	x1, x1, #3947
	mov	x0, x19
	mov	w2, #3
	bl	imp_write
	ldr	x8, [sp, #8]
	sub	x1, x20, x8
	mov	x0, x19
	bl	sub_10e84
	ldr	x8, [sp, #16]
	cbz	x8, L11024
	adrp	x1, #3330048
	add	x1, x1, #3826
	mov	x0, x19
	mov	w2, #2
	bl	imp_write
	ldr	x1, [sp, #16]
	mov	x0, x19
	bl	sub_10d60
	adrp	x1, #3325952
	add	x1, x1, #3951
	mov	x0, x19
	mov	w2, #1
	bl	imp_write
L11024:
	adrp	x1, #3325952
	add	x1, x1, #3606
	mov	x0, x19
	mov	w2, #1
	bl	imp_write
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 1104c   
sub_1104c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x20, x1
	mov	x19, x0
	bl	imp_strlen
	ldrb	w8, [x21]
	add	x9, x0, #1
	cmp	w8, #0
	ccmp	x9, x20, #2, ne
	b.lo	L11088
	mov	x10, x0
	b	L110ac
L11088:
	add	x9, x21, #1
L1108c:
	strb	w8, [x19, x0]
	ldrb	w8, [x9], #1
	add	x10, x0, #1
	cbz	w8, L110ac
	add	x11, x0, #2
	mov	x0, x10
	cmp	x11, x20
	b.lo	L1108c
L110ac:
	strb	wzr, [x19, x10]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 110c0   
sub_110c0:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #3911680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4325376
	ldr	w9, [x8, #3072]
	add	w10, w9, #1
	str	w10, [x8, #3072]
	cbnz	w9, L113e8
	adrp	x0, #3325952
	add	x0, x0, #3993
	bl	sub_10bc4
	mov	x20, x0
	tbnz	w0, #31, L113c4
	adrp	x8, #4288512
	ldr	x0, [x8, #2880]
	adrp	x8, #4268032
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	adrp	x2, #4325376
	add	x2, x2, #1636
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #576]  // sel reason
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #424]  // sel appendFormat:
	stp	x21, x0, [sp]
	adrp	x2, #4009984  // str "exception %@: %@\n---- stack ----\n"
	add	x2, x2, #1408
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4268032
	ldr	x1, [x8, #584]  // sel callStackReturnAddresses
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #592]  // sel callStackSymbols
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4268032
	ldr	x24, [x8, #360]  // sel UTF8String
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_strlen
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_write
	mov	x25, #0
	adrp	x8, #4263936
	ldr	x26, [x8, #3520]  // sel count
	nop
	ldr	x27, [x8, #3632]
	adrp	x8, #4268032
	ldr	x28, [x8, #600]  // sel unsignedLongValue
L11248:
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x25, #63
	b.hi	L112a4
	cmp	x25, x0
	b.hs	L112a4
	mov	x0, x21
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	sub_10f54
	mov	x0, x22
	bl	imp_objc_release
	add	x25, x25, #1
	b	L11248
L112a4:
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cbnz	x0, L11388
	str	x23, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #4263936
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1137c
	ldr	x8, [sp, #48]
	ldr	x22, [x8]
	adrp	x27, #3325952
	add	x27, x27, #3606
L11300:
	mov	x28, #0
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L1130c:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L11324
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L11324:
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	sub_10d60
	mov	x0, x20
	mov	x1, x27
	mov	w2, #1
	bl	imp_write
	add	x28, x28, #1
	cmp	x23, x28
	b.ne	L1130c
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x25
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L11300
L1137c:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x23, [sp, #16]
L11388:
	adrp	x1, #3325952
	add	x1, x1, #3953
	mov	x0, x20
	mov	w2, #39
	bl	imp_write
	mov	x0, x20
	bl	sub_f228
	mov	x0, x20
	bl	imp_close
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L113c4:
	adrp	x8, #4325376
	mov	w9, #1
	str	w9, [x8, #1936]
	mov	x0, #0
	bl	imp_time
	adrp	x8, #4325376
	str	x0, [x8, #2056]
	nop
	str	wzr, [x8, #2048]
L113e8:
	adrp	x8, #4325376
	ldr	x8, [x8, #3064]
	cmp	x8, #0
	adr	x9, #-820
	nop
	ccmp	x8, x9, #4, ne
	b.eq	L1140c
	mov	x0, x19
	blr	x8
L1140c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3911680
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1144c
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L1144c:
	bl	imp___stack_chk_fail
	b	L1146c
	b	L1146c
	b	L1146c
	b	L1146c
	b	L1146c
	b	L1146c
	b	L1146c
L1146c:
	cmp	w1, #1
	b.ne	L11480
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L113c4
L11480:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 11488   
sub_11488:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x19, #4325376
	ldr	w8, [x19, #1936]
	cbz	w8, L114e0
	mov	x0, #0
	bl	imp_time
	adrp	x8, #4325376
	ldr	x8, [x8, #2056]
	sub	x10, x0, x8
	adrp	x20, #4325376
	ldr	w8, [x20, #2048]
	cmp	w8, #0
	cset	w8, eq
	cmp	x10, #8
	cset	w9, lt
	cmp	x10, #39
	b.gt	L114f0
	orr	w8, w8, w9
	tbz	w8, #0, L114f0
L114e0:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L114f0:
	adrp	x21, #4325376
	ldrb	w8, [x21, #2064]
	cbz	w8, L11508
	adrp	x0, #4325376
	add	x0, x0, #2064
	bl	imp_unlink
L11508:
	strb	wzr, [x21, #2064]
	adrp	x8, #4288512
	ldr	x0, [x8, #2560]
	adrp	x8, #4263936
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #4009984  // str "crash: a signal was handled by TikTok itself, the app lives on (not a crash)"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	str	wzr, [x19, #1936]
	str	wzr, [x20, #2048]
	mov	w0, #1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	sub_104b0

// @function 11544   
sub_11544:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #3911680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4263936
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.lo	L117d8
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #600
	b.hi	L117d8
	adrp	x8, #4268032
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #4009984  // str "reports:"
	add	x2, x2, #1472
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L117d0
	adrp	x2, #4009984  // str "ambient:"
	add	x2, x2, #1504
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L117d0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	adrp	x8, #4009984  // str "failed"
	add	x8, x8, #1536
	stp	q0, q0, [sp, #48]
	adrp	x9, #4009984  // str "error"
	add	x9, x9, #1568
	adrp	x10, #4009984  // str "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c"
	add	x10, x10, #1600
	stp	x8, x9, [sp, #112]
	adrp	x8, #4009984  // str "refused"
	add	x8, x8, #1632
	adrp	x9, #4009984  // str "not there"
	add	x9, x9, #1664
	stp	x10, x8, [sp, #128]
	adrp	x8, #4009984  // str "unexpected"
	add	x8, x8, #1696
	adrp	x10, #4009984  // str "exception"
	add	x10, x10, #1728
	stp	x9, x8, [sp, #144]
	str	x10, [sp, #160]
	adrp	x8, #4288512
	ldr	x0, [x8, #2592]
	adrp	x8, #4263936
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #112
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4263936
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #168
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L117c8
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
	adrp	x25, #4268032
L116a0:
	mov	x26, #0
	ldr	x23, [x25, #616]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L116b0:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L116c8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L116c8:
	ldr	x8, [sp, #56]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1170c
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L116b0
	add	x2, sp, #48
	add	x3, sp, #168
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L116a0
	b	L117c8
L1170c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4268032
	ldr	x1, [x8, #536]  // sel rangeOfString:
	adrp	x2, #4009984  // str ":"
	add	x2, x2, #1760
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #39
	b.hi	L11758
	mov	x2, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L11760
L11758:
	adrp	x21, #4009984  // str "?"
	add	x21, x21, #1152
L11760:
	adrp	x8, #3911680
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2420736
	ldr	d0, [x8, #1600]
	adr	x8, #168
	nop
	str	d0, [sp, #8]
	adrp	x9, #3911680
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	str	x21, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #3911680
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L117c8:
	mov	x0, x21
	bl	imp_objc_release
L117d0:
	mov	x0, x20
	bl	imp_objc_release
L117d8:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3911680
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L11818
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L11818:
	bl	imp___stack_chk_fail

// @function 1181c   
sub_1181c:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	bl	sub_119d0
	cbz	w0, L118f8
	adrp	x21, #4325376
	ldr	x8, [x21, #3088]
	cbnz	x8, L11878
	adrp	x8, #4288512
	ldr	x0, [x8, #2912]
	adrp	x8, #4268032
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #3088]
	str	x0, [x21, #3088]
	mov	x0, x8
	bl	imp_objc_release
L11878:
	adrp	x8, #4288512
	ldr	x0, [x8, #2872]
	adrp	x8, #4268032
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #3088]
	ldr	x2, [x19, #32]
	adrp	x8, #4268032
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	fsub	d9, d8, d0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	d0, [x8, #1760]
	fcmp	d9, d0
	b.pl	L11910
L118f8:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #96
	ret
L11910:
	adrp	x8, #4288512
	ldr	x0, [x8, #2576]
	adrp	x8, #4263936
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #3088]
	ldr	x3, [x19, #32]
	adrp	x8, #4268032
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x20, [x8, #2632]
	ldp	x21, x22, [x19, #32]
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x22, x0, [sp, #8]
	str	x21, [sp]
	adrp	x2, #4009984  // str "%@ did not work: %@ (screen %@)"
	add	x2, x2, #1824
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #4009984  // str "feature"
	add	x0, x0, #1792
	mov	x1, x20
	bl	sub_11a5c
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_release

// @function 119d0   
sub_119d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4288512
	ldr	x0, [x8, #2568]
	adrp	x8, #4263936
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4009984  // str "privacy.autoReports"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L11a40
	adrp	x8, #4268032
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L11a44
L11a40:
	mov	w20, #1
L11a44:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 11a5c   
sub_11a5c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1600
	mov	x20, x1
	adrp	x8, #3911680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #4009984  // str "hang"
	add	x2, x2, #2432
	mov	x0, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L11acc
	bl	sub_119d0
	tbnz	w0, #0, L11d2c
	b	L124a4
L11acc:
	adrp	x8, #4268032
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #4009984  // str "ui "
	add	x2, x2, #2560
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x20, x0
	bl	sub_119d0
	tbz	w0, #0, L124a4
	tbnz	w20, #0, L11d2c
	adrp	x8, #4288512
	ldr	x20, [x8, #2864]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #4268032
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #896]  // sel localizedStringFromDate:dateStyle:timeStyle:
	mov	x0, x20
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x19, #4288512
	ldr	x0, [x19, #2568]
	adrp	x8, #4263936
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4009984  // str "reports.count"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x26, #4288512
	ldr	x0, [x26, #2584]
	adrp	x8, #4263936
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x24, #0
	cbz	w0, L11c68
	adrp	x8, #4268032
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #4009984  // str "day"
	add	x2, x2, #2912
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x2, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L11c5c
	adrp	x2, #4009984  // str "n"
	add	x2, x2, #2944
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, #5
	b.le	L11c68
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	b	L124a0
L11c5c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x24, #0
L11c68:
	ldr	x0, [x19, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4009984  // str "day"
	add	x8, x8, #2912
	adrp	x9, #4009984  // str "n"
	add	x9, x9, #2944
	str	x8, [sp, #288]
	stp	x9, x21, [sp, #296]
	adrp	x8, #4288512
	ldr	x0, [x8, #2576]
	add	x2, x24, #1
	adrp	x8, #4268032
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #312]
	ldr	x0, [x26, #2584]
	adrp	x8, #4263936
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #304
	add	x3, sp, #288
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #4009984  // str "reports.count"
	add	x3, x3, #2880
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L11d2c:
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1249c
	stp	x23, x28, [sp, #64]
	str	x27, [sp, #80]
	adrp	x8, #4288512
	ldr	x0, [x8, #2560]
	adrp	x8, #4268032
	ldr	x1, [x8, #864]  // sel dump
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x19, #4005888  // str ""
	add	x19, x19, #2368
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4263936
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #4009984  // str "\n"
	add	x2, x2, #1024
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4263936
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #151
	b.lo	L11e28
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	sub	x2, x0, #150
	adrp	x8, #4268032
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x23
	mov	w3, #150
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #4009984  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x22, x21
L11e28:
	str	x23, [sp, #48]
	adrp	x8, #4009984  // str "install"
	add	x8, x8, #1888
	str	x8, [sp, #128]
	bl	sub_130e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #4009984  // str "ver"
	add	x8, x8, #1920
	adrp	x9, #4005888  // str "2.1.67"
	add	x9, x9, #4064
	stp	x0, x9, [sp, #208]
	adrp	x9, #4009984  // str "build"
	add	x9, x9, #1952
	stp	x8, x9, [sp, #136]
	adrp	x26, #4288512
	ldr	x0, [x26, #2576]
	adrp	x8, #4263936
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x8, #4009984  // str "tiktok"
	add	x8, x8, #2592
	str	x0, [sp, #224]
	str	x8, [sp, #152]
	adrp	x8, #4288512
	ldr	x0, [x8, #2624]
	adrp	x8, #4263936
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x8, #4263936
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #4009984  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x20, #4009984  // str "?"
	add	x20, x20, #1152
	cmp	x0, #0
	csel	x8, x20, x0, eq
	adrp	x9, #4009984  // str "ios"
	add	x9, x9, #2624
	str	x8, [sp, #232]
	str	x9, [sp, #160]
	adrp	x8, #4288512
	ldr	x0, [x8, #2920]
	adrp	x8, #4268032
	ldr	x1, [x8, #664]  // sel currentDevice
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	adrp	x8, #4268032
	ldr	x1, [x8, #672]  // sel systemVersion
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x8, x20, x0, eq
	str	x8, [sp, #240]
	adrp	x8, #4009984  // str "device"
	add	x8, x8, #2656
	str	x8, [sp, #168]
	add	x20, sp, #304
	add	x0, sp, #304
	bl	imp_uname
	adrp	x27, #4288512
	ldr	x0, [x27, #2632]
	add	x2, x20, #1024
	adrp	x8, #4268032
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4009984  // str "kind"
	add	x8, x8, #2688
	ldr	x9, [sp, #80]
	stp	x0, x9, [sp, #248]
	adrp	x9, #4009984  // str "at"
	add	x9, x9, #2720
	stp	x8, x9, [sp, #176]
	ldr	x24, [x26, #2576]
	adrp	x8, #4288512
	ldr	x0, [x8, #2872]
	adrp	x8, #4268032
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4268032
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fcvtzs	x2, d0
	adrp	x8, #4268032
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #264]
	adrp	x8, #4009984  // str "mb"
	add	x8, x8, #2752
	str	x8, [sp, #192]
	ldr	x24, [x26, #2576]
	mov	w8, #89
	str	w8, [sp, #288]
	adrp	x8, #3907584
	ldr	x8, [x8, #1312]
	ldr	w0, [x8]
	add	x2, sp, #304
	add	x3, sp, #288
	mov	w1, #22
	bl	imp_task_info
	ldr	d0, [sp, #448]
	ucvtf	d0, d0
	mov	x8, #4517110426252607488
	fmov	d1, x8
	fmul	d0, d0, d1
	cmp	w0, #0
	fmov	d1, xzr
	fcsel	d0, d0, d1, eq
	frinta	d0, d0
	adrp	x8, #4259840
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #272]
	adrp	x8, #4005888  // str "text"
	add	x8, x8, #1984
	str	x8, [sp, #200]
	ldr	x0, [x27, #2632]
	ldr	x8, [sp, #72]
	cmp	x8, #0
	csel	x8, x19, x8, eq
	adrp	x9, #4263936
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x22, [sp, #56]
	stp	x8, x22, [sp]
	adrp	x2, #4005888  // str "%@\n\n-- log --\n%@"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #280]
	adrp	x8, #4284416
	ldr	x0, [x8, #2584]
	adrp	x8, #4259840
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #208
	add	x3, sp, #128
	mov	w4, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x0, [x8, #2928]
	adrp	x8, #4259840
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4259840
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x28, #4263936
	cbz	x0, L121bc
	ldr	x1, [x28, #656]
	adrp	x3, #4005888  // str "uid"
	add	x3, x3, #2048
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
L121bc:
	adrp	x27, #4284416
	ldr	x0, [x27, #2960]
	adrp	x8, #4263936
	ldr	x20, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x1, x20
	mov	x2, x24
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #16, lsl #12
	b.ls	L122cc
	adrp	x8, #4263936
	ldr	x19, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x22, #4005888  // str "text"
	add	x22, x22, #1984
	mov	x0, x24
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-40000
	add	x2, x0, x8
	adrp	x8, #4263936
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x28, #656]
	mov	x0, x24
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #2960]
	mov	x1, x20
	mov	x2, x24
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x19
L122cc:
	ldp	x23, x28, [sp, #64]
	adrp	x8, #4284416
	ldr	x19, [x8, #2952]
	nop
	ldr	x20, [x8, #2792]
	adrp	x8, #4259840
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #4005888  // str "/logs"
	add	x2, x2, #2816
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4263936
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #4005888  // str "POST"
	add	x2, x2, #2144
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #30.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #888]  // sel setNetworkServiceType:
	mov	x0, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #4005888  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #4005888  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x0, [x8, #2800]
	adrp	x8, #4259840
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3907584
	ldr	x8, [x8, #768]
	str	x8, [sp, #88]
	adrp	x8, #2416640
	ldr	d0, [x8, #1600]
	str	d0, [sp, #96]
	adr	x8, #8112
	nop
	adrp	x9, #3907584
	add	x9, x9, #3280
	stp	x8, x9, [sp, #104]
	ldr	x27, [sp, #80]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #120]
	adrp	x8, #4263936
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #88
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
L1249c:
	mov	x0, x23
L124a0:
	bl	imp_objc_release
L124a4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3907584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L124ec
	add	sp, sp, #1600
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L124ec:
	bl	imp___stack_chk_fail

// @function 124f0   
sub_124f0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #3907584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #4284416
	ldr	x0, [x8, #2992]
	adrp	x8, #4263936
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4259840
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	str	x20, [sp, #40]
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12734
	mov	x23, x0
	mov	x19, #0
	ldr	x8, [sp, #128]
	ldr	x22, [x8]
	adrp	x25, #4284416
	str	x22, [sp]
L125ac:
	mov	x24, #0
	adrp	x8, #4259840
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #4263936
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x27, [sp, #8]
	stp	x26, x23, [sp, #24]
L125d0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L125e8
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L125e8:
	ldr	x8, [sp, #120]
	ldr	x20, [x8, x24, lsl #3]
	ldr	x0, [x25, #3000]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L12704
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x20
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L126ec
	mov	x27, x0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
L12658:
	mov	x23, #0
	adrp	x8, #4263936
	ldr	x28, [x8, #968]  // sel isKeyWindow
	nop
	ldr	x20, [x8, #976]
L1266c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L12684
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L12684:
	ldr	x8, [sp, #56]
	ldr	x25, [x8, x23, lsl #3]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L126c0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x25
L126c0:
	add	x23, x23, #1
	cmp	x23, x27
	b.lo	L1266c
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x26
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L12658
L126ec:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x22, [sp]
	ldp	x26, x23, [sp, #24]
	adrp	x25, #4284416
	ldr	x27, [sp, #16]
L12704:
	add	x24, x24, #1
	cmp	x24, x23
	b.lo	L125d0
	add	x2, sp, #112
	sub	x3, x29, #224
	ldr	x0, [sp, #40]
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L125ac
	b	L12738
L12734:
	mov	x19, #0
L12738:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x22, #4259840
	ldr	x21, [x22, #3816]  // sel presentedViewController
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L127b8
	ldr	x20, [x22, #3816]
L1276c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x19, x22
	mov	x21, x20
	cbnz	x23, L1276c
	mov	x19, x22
L127b8:
	adrp	x8, #4259840
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #4263936
	ldr	x22, [x8, #992]  // sel selectedViewController
	nop
	ldr	x23, [x8, #984]
	mov	w25, #6
	adrp	x26, #4284416
	adrp	x27, #4284416
L127e4:
	ldr	x0, [x26, #3008]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L12810
	mov	x0, x19
	mov	x1, x23
	b	L12838
L12810:
	ldr	x0, [x27, #3016]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L12860
	mov	x0, x19
	mov	x1, x22
L12838:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x24
	subs	w25, w25, #1
	b.ne	L127e4
	mov	x19, x24
L12860:
	cbz	x19, L1288c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L12894
L1288c:
	adrp	x20, #4005888  // str "?"
	add	x20, x20, #1152
L12894:
	ldur	x8, [x29, #-96]
	adrp	x9, #3907584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L128d0
	mov	x0, x20
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L128d0:
	bl	imp___stack_chk_fail

// @function 128d4   
sub_128d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 128fc   
sub_128fc:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1552
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #3907584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L12a40
	str	x23, [sp, #64]
	adrp	x8, #4005888  // str "install"
	add	x8, x8, #1888
	str	x8, [sp, #192]
	bl	sub_130e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4005888  // str "ver"
	add	x8, x8, #1920
	adrp	x9, #4001792  // str "2.1.67"
	add	x9, x9, #4064
	str	x0, [sp, #56]
	stp	x0, x9, [sp, #224]
	adrp	x9, #4005888  // str "build"
	add	x9, x9, #1952
	stp	x8, x9, [sp, #200]
	adrp	x8, #4284416
	ldr	x0, [x8, #2576]
	adrp	x8, #4259840
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4005888  // str "text"
	add	x8, x8, #1984
	str	x0, [sp, #48]
	str	x0, [sp, #240]
	str	x8, [sp, #216]
	adrp	x20, #4284416
	ldr	x8, [x20, #2632]
	str	x8, [sp, #96]
	adrp	x8, #4259840
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #1801
	stp	x28, x27, [sp, #80]
	str	x22, [sp, #72]
	b.lo	L12a5c
	adrp	x8, #4263936
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x27
	mov	w2, #1800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w8, #1
	str	w8, [sp, #44]
	b	L12a60
L12a40:
	ldr	x8, [x22, #16]
	adrp	x2, #4005888  // str "no server"
	add	x2, x2, #1856
	mov	x0, x22
	mov	w1, #0
	blr	x8
	b	L13080
L12a5c:
	str	wzr, [sp, #44]
L12a60:
	adrp	x8, #4284416
	ldr	x0, [x8, #2920]
	adrp	x8, #4263936
	ldr	x1, [x8, #664]  // sel currentDevice
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #672]  // sel systemVersion
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x25, #4005888  // str "?"
	add	x25, x25, #1152
	cmp	x0, #0
	csel	x26, x25, x0, eq
	add	x21, sp, #256
	add	x0, sp, #256
	bl	imp_uname
	ldr	x0, [x20, #2632]
	add	x2, x21, #1024
	adrp	x8, #4263936
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4284416
	ldr	x0, [x8, #2624]
	adrp	x8, #4259840
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #4005888  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	csel	x23, x25, x0, eq
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x23, x0, [sp, #24]
	stp	x26, x21, [sp, #8]
	str	x27, [sp]
	adrp	x2, #4005888  // str "%@\n\n\u2014 iOS %@, %@, TikTok %@, screen %@"
	add	x2, x2, #2016
	ldr	x0, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #248]
	adrp	x8, #4284416
	ldr	x0, [x8, #2584]
	adrp	x8, #4259840
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #224
	add	x3, sp, #192
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	w8, [sp, #44]
	cbz	w8, L12bec
	mov	x0, x27
	bl	imp_objc_release
L12bec:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x0, [x8, #2928]
	adrp	x8, #4259840
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x22, #4263936
	ldr	x28, [sp, #80]
	cbz	x0, L12c6c
	ldr	x1, [x22, #656]
	adrp	x3, #4005888  // str "uid"
	add	x3, x3, #2048
	ldr	x0, [sp, #96]
	mov	x2, x25
	bl	imp_objc_msgSend
L12c6c:
	ldr	x27, [sp, #88]
	cbz	x28, L12ea0
	mov	w23, #23744
	movk	w23, #21, lsl #16
	adrp	x8, #4263936
	ldr	x19, [x8, #696]  // sel size
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	adrp	x8, #2416640
	ldr	d1, [x8, #1768]
	fdiv	d0, d1, d0
	fmov	d8, #1.00000000
	fmin	d9, d0, d8
	adrp	x8, #4284416
	ldr	x0, [x8, #2936]
	adrp	x8, #4263936
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #712]  // sel setScale:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	mov	x20, x0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d8, d9, d0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d1, d9, d1
	adrp	x8, #4263936
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3907584
	ldr	x8, [x8, #760]
	str	x8, [sp, #144]
	adrp	x8, #2416640
	ldr	d0, [x8, #1776]
	str	d0, [sp, #152]
	adr	x8, #1216
	nop
	adrp	x9, #3907584
	add	x9, x9, #2992
	stp	x8, x9, [sp, #160]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #176]
	str	d9, [sp, #184]
	adrp	x8, #4263936
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #144
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #0.75000000
	mov	x0, x19
	bl	imp_UIImageJPEGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, x23
	b.ls	L12e30
	adrp	x8, #2416640
	ldr	d8, [x8, #1624]
	nop
	ldr	d9, [x8, #1784]
	nop
	ldr	d10, [x8, #1792]
L12df0:
	mov	x20, x21
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_UIImageJPEGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	fadd	d8, d8, d9
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d8, d10
	ccmp	x0, x23, #0, gt
	b.hi	L12df0
L12e30:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L12e80
	adrp	x8, #4263936
	ldr	x1, [x8, #752]  // sel base64EncodedStringWithOptions:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x22, #656]
	adrp	x3, #4005888  // str "photo"
	add	x3, x3, #2080
	ldr	x0, [sp, #96]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L12e80:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L12ea0:
	adrp	x8, #4284416
	ldr	x19, [x8, #2952]
	nop
	ldr	x20, [x8, #2792]
	adrp	x8, #4259840
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #4005888  // str "/bug"
	add	x2, x2, #2112
	ldr	x23, [sp, #64]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4263936
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #4005888  // str "POST"
	add	x2, x2, #2144
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	mov	x8, #4630826316843712512
	fmov	d0, x8
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #4005888  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #4005888  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4284416
	ldr	x0, [x8, #2960]
	adrp	x8, #4263936
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	ldr	x24, [sp, #96]
	mov	x2, x24
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4263936
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4284416
	ldr	x0, [x8, #2800]
	adrp	x8, #4259840
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3907584
	ldr	x8, [x8, #768]
	str	x8, [sp, #104]
	adrp	x8, #2416640
	ldr	d0, [x8, #1600]
	str	d0, [sp, #112]
	adr	x8, #672
	nop
	adrp	x9, #3903488
	add	x9, x9, #3072
	stp	x8, x9, [sp, #120]
	ldr	x22, [sp, #72]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #136]
	adrp	x8, #4259840
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #104
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L13080:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3903488
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L130e0
	add	sp, sp, #1552
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L130e0:
	bl	imp___stack_chk_fail

// @function 130e4   
sub_130e4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #4280320
	ldr	x0, [x23, #2568]
	adrp	x8, #4255744
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4001792  // str "reports.install"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4280320
	ldr	x0, [x8, #2632]
	adrp	x8, #4255744
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L13188
	adrp	x8, #4255744
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #7
	b.hi	L1320c
L13188:
	adrp	x8, #4280320
	ldr	x0, [x8, #3024]
	adrp	x8, #4259840
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #4001792  // str "reports.install"
	add	x3, x3, #3104
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x20, x22
L1320c:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 13224   
sub_13224:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #4259840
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
	adrp	x8, #4259840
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

// @function 1329c   
sub_1329c:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4280320
	ldr	x0, [x8, #2808]
	adrp	x8, #4255744
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L13314
	adrp	x8, #4255744
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	b	L13318
L13314:
	mov	x22, #0
L13318:
	adrp	x8, #4280320
	ldr	x0, [x8, #2560]
	adrp	x8, #4255744
	ldr	x1, [x8, #2712]  // sel log:
	str	x22, [sp]
	adrp	x2, #4001792  // str "reports: bug report \u2192 %ld"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	adrp	x8, #3903488
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2412544
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #116
	nop
	adrp	x9, #3903488
	add	x9, x9, #3024
	stp	x8, x9, [sp, #24]
	str	x22, [sp, #56]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	stp	x0, x21, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #3903488
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 133c4   
sub_133c4:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	ldr	x8, [x0, #48]
	orr	x9, x8, #0x4
	cmp	x9, #204
	b.ne	L13410
	ldr	x0, [x21, #32]
	ldr	x3, [x0, #16]
	mov	w1, #1
	mov	x2, #0
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x3
L13410:
	ldr	x19, [x21, #32]
	cmp	x8, #413
	b.eq	L13438
	cmp	x8, #429
	b.ne	L13454
	adrp	x0, #4001792  // str "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0443\u0436\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u043f\u044f\u0442\u044c \u043e\u0442\u0447\u0451\u0442\u043e\u0432. \u0417\u0430\u0432\u0442\u0440\u0430 \u043c\u043e\u0436\u043d\u043e \u0435\u0449\u0451."
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	b	L13448
L13438:
	adrp	x0, #4001792  // str "\u0424\u043e\u0442\u043e \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0435"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
L13448:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L13474
L13454:
	ldr	x0, [x21, #40]
	adrp	x8, #4259840
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L134a0
L13474:
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	mov	x2, x20
	blr	x8
L13488:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
L134a0:
	adrp	x8, #4280320
	ldr	x0, [x8, #2632]
	ldr	x8, [x21, #48]
	adrp	x9, #4259840
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #4001792  // str "%ld"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	mov	x2, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
	b	L13488

// @function 134f0   
sub_134f0:
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	b	imp__Block_object_assign

// @function 13500   
sub_13500:
	sub	sp, sp, #80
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
	adrp	x8, #4280320
	ldr	x21, [x8, #2560]
	adrp	x8, #4255744
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #4001792  // str "\n"
	add	x2, x2, #1024
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x0, [sp]
	adrp	x2, #4001792  // str "ui check: %@ \u2014 %@"
	add	x2, x2, #2368
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4317184
	ldr	w9, [x8, #3096]
	cmp	w9, #3
	b.gt	L135fc
	add	w9, w9, #1
	str	w9, [x8, #3096]
	adrp	x8, #4280320
	ldr	x0, [x8, #2632]
	adrp	x8, #4259840
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x20, [sp]
	adrp	x2, #4001792  // str "ui %@: %@"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #4001792  // str "feature"
	add	x0, x0, #1792
	mov	x1, x21
	bl	sub_11a5c
	mov	x0, x21
	bl	imp_objc_release
L135fc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 13620   
sub_13620:
	adrp	x8, #4317184
	ldr	w9, [x8, #3100]
	cmp	w9, #2
	b.le	L13634
	ret
L13634:
	mov	x1, x0
	add	w9, w9, #1
	str	w9, [x8, #3100]
	adrp	x0, #4001792  // str "hang"
	add	x0, x0, #2432
	b	sub_11a5c

// @function 1364c   
sub_1364c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L13664
	ldp	x29, x30, [sp], #16
	ret
L13664:
	adrp	x8, #4280320
	ldr	x0, [x8, #2968]
	adrp	x8, #4259840
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L13688
	bl	imp_mach_thread_self
	adrp	x8, #4317184
	str	w0, [x8, #3104]
L13688:
	mov	x0, #0
	mov	w1, #24064
	movk	w1, #45776, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #3903488
	ldr	x1, [x1, #808]
	adrp	x2, #3903488
	add	x2, x2, #3120
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 136b0   
sub_136b0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #560
	adrp	x8, #3903488
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_13ef4
	adrp	x8, #4280320
	ldr	x0, [x8, #2976]
	adrp	x8, #4259840
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #3903488
	add	x3, x3, #3184
	fmov	d0, #5.00000000
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4259840
	ldr	x1, [x8, #840]  // sel setTolerance:
	fmov	d0, #1.00000000
	str	x0, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #17
	mov	w2, #0
	bl	imp_dispatch_queue_attr_make_with_qos_class
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3321856
	add	x0, x0, #463
	mov	x1, x19
	bl	imp_dispatch_queue_create
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #3903488
	ldr	x0, [x0, #816]
	mov	x1, #0
	mov	x2, #0
	mov	x3, x20
	bl	imp_dispatch_source_create
	mov	x19, x0
	mov	x0, #0
	mov	w1, #24064
	movk	w1, #45776, lsl #16
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #25856
	movk	w2, #7629, lsl #16
	mov	w3, #57600
	movk	w3, #1525, lsl #16
	bl	imp_dispatch_source_set_timer
	adrp	x8, #4280320
	ldr	x0, [x8, #2784]
	adrp	x8, #4255744
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4317184
	ldr	x8, [x9, #3136]
	str	x0, [x9, #3136]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3903488
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-224]
	adrp	x8, #2412544
	ldr	d0, [x8, #1600]
	adr	x8, #3616
	nop
	stur	d0, [x29, #-216]
	adrp	x9, #3903488
	add	x9, x9, #2368
	stp	x8, x9, [x29, #-208]
	stur	x20, [x29, #-192]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	sub	x1, x29, #224
	mov	x0, x19
	bl	imp_dispatch_source_set_event_handler
	mov	x0, x19
	bl	imp_dispatch_resume
	ldur	x0, [x29, #-192]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	adrp	x8, #3903488
	ldr	x8, [x8, #384]
	ldr	x8, [x8]
	adrp	x9, #3903488
	ldr	x9, [x9, #416]
	ldr	x9, [x9]
	stp	x8, x9, [sp, #272]
	adrp	x8, #4280320
	ldr	x0, [x8, #2592]
	adrp	x8, #4255744
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #272
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4255744
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #288
	str	x0, [sp, #136]
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L13998
	mov	x20, x0
	ldr	x8, [sp, #160]
	ldr	x27, [x8]
	adrp	x21, #3903488
	add	x21, x21, #3216
L138c4:
	mov	x19, #0
	adrp	x8, #4255744
	ldr	x22, [x8, #2888]  // sel defaultCenter
	adrp	x8, #4259840
	ldr	x23, [x8, #848]  // sel mainQueue
	adrp	x8, #4255744
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
L138e0:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L138f8
	ldr	x0, [sp, #136]
	bl	imp_objc_enumerationMutation
L138f8:
	ldr	x8, [sp, #152]
	ldr	x25, [x8, x19, lsl #3]
	adrp	x8, #4280320
	ldr	x0, [x8, #2616]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4280320
	ldr	x0, [x8, #2984]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x25
	mov	x3, #0
	mov	x4, x28
	mov	x5, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x20
	b.lo	L138e0
	add	x2, sp, #144
	add	x3, sp, #288
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L138c4
L13998:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	bl	sub_119d0
	cbz	w0, L13eb0
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4255744
	ldr	x26, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #4001792  // str "skytok-crashes"
	add	x2, x2, #1376
	str	x20, [sp, #40]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4280320
	ldr	x0, [x8, #2776]
	adrp	x8, #4255744
	ldr	x1, [x8, #3864]  // sel defaultManager
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4280320
	ldr	x0, [x8, #2568]
	adrp	x8, #4255744
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #4001792  // str "reports.sentCrashes"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4280320
	ldr	x0, [x8, #2592]
	adrp	x8, #4255744
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	str	x21, [sp, #32]
	tbz	w0, #0, L13aec
	adrp	x8, #4259840
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L13b04
L13aec:
	adrp	x8, #4280320
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L13b04:
	str	x0, [sp, #72]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x19, [sp, #72]
	cbz	x0, L13d70
	mov	x21, x0
	ldr	x8, [sp, #224]
	ldr	x28, [x8]
	stp	x28, x22, [sp, #104]
L13b4c:
	mov	x25, #0
	adrp	x8, #4259840
	ldr	x20, [x8, #520]  // sel hasPrefix:
	adrp	x8, #4255744
	ldr	x9, [x8, #3928]  // sel containsObject:
	adrp	x8, #4259840
	ldr	x8, [x8, #392]  // sel stringWithContentsOfFile:encoding:error:
	stp	x8, x9, [sp, #128]
	adrp	x8, #4259840
	ldr	x9, [x8, #440]  // sel removeItemAtPath:error:
	adrp	x8, #4255744
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #120]
	adrp	x8, #4255744
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #96]
	adrp	x8, #4259840
	ldr	x8, [x8, #352]  // sel stringWithFormat:
	stp	x9, x8, [sp, #80]
L13b98:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L13bb0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L13bb0:
	ldr	x8, [sp, #216]
	ldr	x23, [x8, x25, lsl #3]
	mov	x0, x23
	mov	x1, x20
	adrp	x2, #4001792  // str "hang-"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	mov	x1, x20
	adrp	x2, #4001792  // str "crash-"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	tbnz	w24, #0, L13bec
	cbz	w0, L13d44
L13bec:
	mov	x0, x19
	ldr	x1, [sp, #136]
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L13d44
	adrp	x8, #4280320
	ldr	x22, [x8, #2632]
	mov	x0, x27
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	ldr	x1, [sp, #128]
	mov	x2, x28
	mov	w3, #4
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	w24, L13cc4
	adrp	x8, #4280320
	ldr	x0, [x8, #2776]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x26
	mov	x26, x27
	mov	x27, x0
	mov	x0, x28
	ldr	x1, [sp, #80]
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x26
	mov	x26, x19
	ldr	x19, [sp, #72]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L13cc4:
	mov	x0, x22
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	x0, L13d38
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	w24, #0
	adrp	x8, #4001792  // str "crash"
	add	x8, x8, #3904
	adrp	x9, #4001792  // str "hang"
	add	x9, x9, #2432
	csel	x24, x9, x8, ne
	adrp	x8, #4280320
	ldr	x0, [x8, #2632]
	stp	x23, x22, [sp]
	ldr	x1, [sp, #88]
	adrp	x2, #4001792  // str "%@\n%@"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x23
	bl	sub_11a5c
	mov	x0, x23
	bl	imp_objc_release
L13d38:
	mov	x0, x22
	bl	imp_objc_release
	ldp	x28, x22, [sp, #104]
L13d44:
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L13b98
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x22
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L13b4c
L13d70:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4255744
	mov	x21, x19
	ldr	x19, [x8, #3520]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #31
	b.lo	L13dc4
	adrp	x8, #4259840
	ldr	x20, [x8, #1032]  // sel removeObjectAtIndex:
L13da0:
	mov	x0, x21
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #30
	b.hi	L13da0
L13dc4:
	adrp	x8, #4280320
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4259840
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #4001792  // str "reports.sentCrashes"
	add	x3, x3, #3872
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #4280320
	ldr	x0, [x8, #2616]
	adrp	x8, #4255744
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3903488
	ldr	x8, [x8, #400]
	ldr	x20, [x8]
	adrp	x8, #4280320
	ldr	x0, [x8, #2984]
	adrp	x8, #4259840
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #3903488
	add	x5, x5, #3248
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
	bl	imp_objc_release
L13eb0:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3903488
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L13ef0
	add	sp, sp, #560
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L13ef0:
	bl	imp___stack_chk_fail

// @function 13ef4   
sub_13ef4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1440
	adrp	x8, #3903488
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4001792  // str "install"
	add	x8, x8, #1888
	str	x8, [sp, #16]
	bl	sub_130e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	adrp	x8, #4001792  // str "ver"
	add	x8, x8, #1920
	adrp	x9, #3997696  // str "2.1.67"
	add	x9, x9, #4064
	stp	x0, x9, [sp, #80]
	adrp	x9, #4001792  // str "build"
	add	x9, x9, #1952
	stp	x8, x9, [sp, #24]
	adrp	x19, #4280320
	ldr	x0, [x19, #2576]
	adrp	x8, #4255744
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4001792  // str "tiktok"
	add	x8, x8, #2592
	str	x0, [sp, #96]
	str	x8, [sp, #40]
	adrp	x8, #4280320
	ldr	x0, [x8, #2624]
	adrp	x8, #4255744
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adrp	x2, #4001792  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x24, #4001792  // str "?"
	add	x24, x24, #1152
	cmp	x0, #0
	csel	x8, x24, x0, eq
	adrp	x9, #4001792  // str "ios"
	add	x9, x9, #2624
	str	x8, [sp, #104]
	str	x9, [sp, #48]
	adrp	x8, #4280320
	ldr	x0, [x8, #2920]
	adrp	x8, #4259840
	ldr	x1, [x8, #664]  // sel currentDevice
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #672]  // sel systemVersion
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x8, x24, x0, eq
	str	x8, [sp, #112]
	adrp	x8, #3997696  // str "device"
	add	x8, x8, #2656
	str	x8, [sp, #56]
	add	x24, sp, #144
	add	x0, sp, #144
	bl	imp_uname
	adrp	x8, #4276224
	ldr	x0, [x8, #2632]
	add	x2, x24, #1024
	adrp	x8, #4255744
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #120]
	adrp	x8, #3997696  // str "screen"
	add	x8, x8, #3136
	str	x8, [sp, #64]
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #128]
	adrp	x8, #3997696  // str "on"
	add	x8, x8, #3168
	str	x8, [sp, #72]
	ldr	x24, [x19, #2576]
	bl	sub_119d0
	mov	x2, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #136]
	adrp	x8, #4276224
	ldr	x0, [x8, #2584]
	adrp	x8, #4251648
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #80
	add	x3, sp, #16
	mov	w4, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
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
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, #4255744
	cbz	x0, L1418c
	ldr	x1, [x22, #656]
	adrp	x3, #3997696  // str "base"
	add	x3, x3, #3200
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
L1418c:
	adrp	x8, #4276224
	ldr	x0, [x8, #2928]
	adrp	x8, #4251648
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4251648
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L141f8
	ldr	x1, [x22, #656]
	adrp	x3, #3997696  // str "uid"
	add	x3, x3, #2048
	mov	x0, x24
	mov	x2, x20
	bl	imp_objc_msgSend
L141f8:
	adrp	x8, #4313088
	ldr	x0, [x8, #3120]
	str	x24, [x8, #3120]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3899392
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14250
	add	sp, sp, #1440
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L14250:
	bl	imp___stack_chk_fail

// @function 14254   
sub_14254:
	b	sub_13ef4

// @function 14258   
sub_14258:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, x1
	adrp	x8, #4255744
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3899392
	ldr	x8, [x8, #384]
	ldr	x2, [x8]
	adrp	x8, #4251648
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	adrp	x8, #4296704
	strb	w0, [x8, #1072]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 142b0   
sub_142b0:
	sub	sp, sp, #448
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	bl	imp_CACurrentMediaTime
	adrp	x19, #4313088
	ldr	d1, [x19, #3112]
	fsub	d0, d0, d1
	adrp	x8, #2408448
	ldr	d1, [x8, #1800]
	fcmp	d0, d1
	b.mi	L14398
	bl	imp_CACurrentMediaTime
	str	d0, [x19, #3112]
	adrp	x8, #4276224
	ldr	x19, [x8, #2632]
	mov	w8, #89
	str	w8, [sp, #20]
	adrp	x8, #3899392
	ldr	x8, [x8, #1312]
	ldr	w0, [x8]
	add	x2, sp, #24
	add	x3, sp, #20
	mov	w1, #22
	bl	imp_task_info
	ldr	d0, [sp, #168]
	ucvtf	d0, d0
	mov	x8, #4517110426252607488
	fmov	d1, x8
	fmul	d0, d0, d1
	cmp	w0, #0
	fmov	d1, xzr
	fcsel	d8, d0, d1, eq
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3997696  // str "memory warning at %.0f MB on %@"
	add	x2, x2, #2496
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3997696  // str "memory"
	add	x0, x0, #2464
	mov	x1, x19
	bl	sub_11a5c
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L14398:
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	add	sp, sp, #448
	ret

// @function 143b0   
sub_143b0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4276224
	ldr	x0, [x8, #2808]
	adrp	x8, #4251648
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L14418
	adrp	x8, #4251648
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L1441c
L14418:
	mov	x21, #0
L1441c:
	adrp	x8, #4276224
	ldr	x0, [x8, #2560]
	ldr	x8, [x20, #32]
	adrp	x9, #4251648
	ldr	x1, [x9, #2712]  // sel log:
	stp	x8, x21, [sp]
	adrp	x2, #3997696  // str "reports: %@ sent \u2192 %ld"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	sub_14464
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 14464   
sub_14464:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4276224
	ldr	x20, [x8, #2864]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #4255744
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #896]  // sel localizedStringFromDate:dateStyle:timeStyle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x0, [x8, #2568]
	adrp	x8, #4251648
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4276224
	ldr	x23, [x8, #2632]
	cbz	x22, L14528
	cmp	x22, #204
	b.ne	L14538
	mov	w25, #0
	adrp	x24, #3997696  // str "ok"
	add	x24, x24, #3008
	b	L14534
L14528:
	mov	w25, #0
	adrp	x24, #3997696  // str "\u043d\u0435\u0442 \u0441\u0435\u0442\u0438"
	add	x24, x24, #3040
L14534:
	b	L14578
L14538:
	adrp	x8, #4276224
	ldr	x0, [x8, #2576]
	adrp	x8, #4255744
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #936]  // sel stringValue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w25, #1
L14578:
	adrp	x8, #4255744
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x24, [sp, #8]
	str	x20, [sp]
	adrp	x2, #3997696  // str "%@ \u00b7 %@ \u00b7 %@"
	add	x2, x2, #2976
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #3997696  // str "reports.last"
	add	x3, x3, #3072
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	cbz	w25, L145dc
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L145dc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	b	imp_objc_release

// @function 1460c   
sub_1460c:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x25, #4313088
	ldr	d0, [x25, #3160]
	adrp	x8, #4313088
	ldr	d1, [x8, #3168]
	fcmp	d0, d1
	b.le	L14764
	ldr	d0, [x25, #3160]
	fsub	d8, d8, d0
	adrp	x26, #4313088
	ldr	w8, [x26, #3176]
	fmov	d0, #1.00000000
	fcmp	d8, d0
	ccmp	w8, #0, #0, gt
	b.eq	L14694
	fmov	d0, #2.50000000
	fcmp	d8, d0
	ccmp	w8, #1, #0, gt
	b.eq	L14694
	fmov	d0, #6.00000000
	fcmp	d8, d0
	ccmp	w8, #2, #0, gt
	b.ne	L149a0
L14694:
	add	w8, w8, #1
	str	w8, [x26, #3176]
	bl	sub_14b98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbnz	x0, L146f4
	adrp	x8, #4276224
	ldr	x0, [x8, #2632]
	adrp	x8, #4255744
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d8, [sp]
	adrp	x2, #3997696  // str "(main thread stack not readable at %.1f s)\n"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L146f4:
	adrp	x27, #4313088
	ldr	x0, [x27, #3192]
	cbnz	x0, L14730
	adrp	x8, #4276224
	ldr	x0, [x8, #2880]
	adrp	x8, #4255744
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x27, #3192]
	str	x0, [x27, #3192]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x27, #3192]
L14730:
	adrp	x8, #4255744
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	x20, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3997696  // str "-- main thread at %.1f s --\n%@"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	adrp	x28, #4313088
	ldr	x8, [x28, #3184]
	cbz	x8, L147f0
	adrp	x8, #4255744
	ldr	x21, [x8, #352]  // sel stringWithFormat:
	b	L148a8
L14764:
	adrp	x8, #4313088
	str	xzr, [x8, #3144]
	mov	w8, #10
	str	w8, [sp, #76]
	adrp	x8, #4313088
	ldr	w0, [x8, #3104]
	cbz	w0, L147a0
	adrp	x8, #4296704
	ldrb	w8, [x8, #1072]
	cbz	w8, L147a0
	add	x2, sp, #80
	add	x3, sp, #76
	mov	w1, #3
	bl	imp_thread_info
	cbz	w0, L14a3c
L147a0:
	adrp	x8, #4313088
	str	wzr, [x8, #3216]
L147a8:
	adrp	x8, #3899392
	ldr	x8, [x8, #768]
	str	d8, [x25, #3160]
	str	x8, [sp, #32]
	adrp	x8, #2408448
	ldr	d0, [x8, #1808]
	adr	x8, #5220
	nop
	str	d0, [sp, #40]
	adrp	x9, #3899392
	add	x9, x9, #3408
	stp	x8, x9, [sp, #48]
	str	d8, [sp, #64]
	adrp	x0, #3899392
	ldr	x0, [x0, #808]
	add	x1, sp, #32
	bl	imp_dispatch_async
	b	L14a18
L147f0:
	bl	sub_14dd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4276224
	ldr	x23, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #4255744
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	fcvtzs	x8, d0
	adrp	x9, #4255744
	ldr	x21, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #3997696  // str "hang-%lld.txt"
	add	x2, x2, #3296
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x28, #3184]
	str	x0, [x28, #3184]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L148a8:
	adrp	x8, #4276224
	ldr	x0, [x8, #2776]
	adrp	x8, #4251648
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_14dd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	w24, #1
	mov	x0, x22
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x0, [x8, #2632]
	ldr	x8, [x27, #3192]
	str	x8, [sp, #24]
	str	d8, [sp, #16]
	mov	w8, #176
	adrp	x9, #3993600  // str "2.1.67"
	add	x9, x9, #4064
	stp	x9, x8, [sp]
	adrp	x2, #3997696  // str "%@ (%d) main thread silent %.1f s\n%@"
	add	x2, x2, #3328
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x28, #3184]
	adrp	x8, #4255744
	ldr	x1, [x8, #1016]  // sel writeToFile:atomically:encoding:error:
	mov	w3, #1
	mov	w4, #4
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	w8, [x26, #3176]
	cmp	w8, #2
	b.lt	L14998
	ldr	x0, [x27, #3192]
	cmp	w8, #3
	cset	w1, eq
	mov	v0.16b, v8.16b
	bl	sub_14e54
	adrp	x8, #4313088
	strb	w24, [x8, #3200]
L14998:
	mov	x0, x20
	bl	imp_objc_release
L149a0:
	fmov	d0, #1.50000000
	fcmp	d8, d0
	b.le	L14a18
	adrp	x8, #4313088
	ldr	d0, [x8, #3144]
	fcmp	d0, #0.0
	b.ne	L14a18
	ldr	d0, [x25, #3160]
	str	d0, [x8, #3144]
	adrp	x8, #3899392
	ldr	x8, [x8, #768]
	str	x8, [sp, #120]
	adrp	x8, #2408448
	ldr	d1, [x8, #1600]
	str	d1, [sp, #128]
	adr	x8, #3368
	nop
	adrp	x9, #3899392
	add	x9, x9, #3360
	stp	x8, x9, [sp, #136]
	str	d0, [sp, #160]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #152]
	adrp	x0, #3899392
	ldr	x0, [x0, #808]
	add	x1, sp, #120
	bl	imp_dispatch_async
	ldr	x0, [sp, #152]
	bl	imp_objc_release
L14a18:
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
L14a3c:
	ldr	w9, [sp, #96]
	adrp	x8, #4313088
	ldr	w10, [x8, #3216]
	cmp	w9, #849
	csinc	w9, wzr, w10, le
	str	w9, [x8, #3216]
	cmp	w9, #12
	b.lt	L147a8
	adrp	x9, #4313088
	ldr	d0, [x9, #3224]
	fsub	d0, d8, d0
	adrp	x10, #2408448
	ldr	d1, [x10, #1800]
	fcmp	d0, d1
	b.le	L147a8
	str	wzr, [x8, #3216]
	str	d8, [x9, #3224]
	adrp	x8, #4276224
	ldr	x0, [x8, #2880]
	adrp	x8, #4255744
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4251648
	ldr	x20, [x8, #2944]  // sel length
	adrp	x8, #4255744
	ldr	x21, [x8, #424]  // sel appendFormat:
	mov	w24, #1
	adrp	x26, #3997696  // str "(not readable)\n"
	add	x26, x26, #3488
	adrp	x22, #3997696  // str "-- main thread, sample %d --\n%@"
	add	x22, x22, #3456
L14ac4:
	bl	sub_14b98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x8, x26, x23, eq
	stp	x24, x8, [sp]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	w0, #53392
	movk	w0, #3, lsl #16
	bl	imp_usleep
	mov	x0, x23
	bl	imp_objc_release
	add	w24, w24, #1
	cmp	w24, #5
	b.ne	L14ac4
	adrp	x8, #4276224
	ldr	x0, [x8, #2632]
	ldrsw	x8, [sp, #96]
	mov	w9, #26215
	movk	w9, #26214, lsl #16
	mul	x8, x8, x9
	lsr	x9, x8, #63
	asr	x8, x8, #34
	add	w8, w8, w9
	adrp	x9, #4255744
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #3997696  // str "main thread busy (CPU %d%%) for 6 s while answering"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x20, #4313088
	ldr	x8, [x20, #3128]
	str	x0, [x20, #3128]
	mov	x0, x8
	bl	imp_objc_release
	fmov	d0, #6.00000000
	mov	x0, x19
	mov	w1, #0
	bl	sub_14e54
	ldr	x0, [x20, #3128]
	str	xzr, [x20, #3128]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	L147a8

// @function 14b98   
sub_14b98:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #752
	adrp	x8, #3899392
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x20, #4313088
	ldr	w0, [x20, #3104]
	cbz	w0, L14bdc
	bl	imp_thread_suspend
	cbz	w0, L14c1c
L14bdc:
	mov	x19, #0
L14be0:
	ldur	x8, [x29, #-96]
	adrp	x9, #3899392
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L14dcc
	mov	x0, x19
	add	sp, sp, #752
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L14c1c:
	mov	w8, #68
	str	w8, [sp, #44]
	ldr	w0, [x20, #3104]
	add	x2, sp, #48
	add	x3, sp, #44
	mov	w1, #6
	bl	imp_thread_get_state
	cbz	w0, L14d18
	mov	w21, #0
L14c40:
	ldr	w0, [x20, #3104]
	bl	imp_thread_resume
	adrp	x8, #4276224
	ldr	x0, [x8, #2880]
	adrp	x8, #4255744
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	w21, #1
	b.lt	L14be0
	mov	x25, #0
	adrp	x8, #4255744
	ldr	x20, [x8, #424]  // sel appendFormat:
	mov	w26, w21
	add	x27, sp, #352
	adrp	x21, #3997696  // str "%2d 0x%lx\n"
	add	x21, x21, #3648
	adrp	x28, #3313664
	add	x28, x28, #2508
	adrp	x22, #3997696  // str "%2d %s +0x%lx %s\n"
	add	x22, x22, #3616
L14c9c:
	ldr	x23, [x27, x25, lsl #3]
	add	x1, sp, #320
	mov	x0, x23
	bl	imp_dladdr
	cbz	w0, L14cf4
	ldr	x24, [sp, #320]
	cbz	x24, L14cf4
	mov	x0, x24
	mov	w1, #47
	bl	imp_strrchr
	cmp	x0, #0
	csinc	x8, x24, x0, eq
	ldp	x9, x10, [sp, #328]
	sub	x9, x23, x9
	cmp	x10, #0
	csel	x10, x28, x10, eq
	stp	x9, x10, [sp, #16]
	stp	x25, x8, [sp]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	b	L14d04
L14cf4:
	stp	x25, x23, [sp]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
L14d04:
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L14c9c
	b	L14be0
L14d18:
	ldr	x8, [sp, #304]
	and	x8, x8, #0xfffffffff
	ldp	x10, x9, [sp, #280]
	and	x9, x9, #0xfffffffff
	stp	x8, x9, [sp, #352]
	ands	x19, x10, #0xfffffffff
	b.eq	L14db4
	mov	x21, #0
	add	x8, sp, #352
	add	x22, x8, #16
	adrp	x23, #3899392
	ldr	x23, [x23, #1312]
L14d48:
	str	xzr, [sp, #32]
	ldr	w0, [x23]
	add	x3, sp, #320
	add	x4, sp, #32
	mov	x1, x19
	mov	w2, #16
	bl	imp_vm_read_overwrite
	ldr	x8, [sp, #32]
	cmp	w0, #0
	ccmp	x8, #16, #0, eq
	b.ne	L14dbc
	ldr	x8, [sp, #328]
	ands	x9, x8, #0xfffffffff
	b.eq	L14dbc
	ldr	x8, [sp, #320]
	and	x8, x8, #0xfffffffff
	str	x9, [x22, x21, lsl #3]
	cmp	x8, x19
	b.ls	L14dc4
	add	x9, x21, #1
	add	x10, x21, #2
	mov	x21, x9
	mov	x19, x8
	cmp	x10, #47
	b.lo	L14d48
	add	w21, w9, #2
	b	L14c40
L14db4:
	mov	w21, #2
	b	L14c40
L14dbc:
	add	w21, w21, #2
	b	L14c40
L14dc4:
	add	w21, w21, #3
	b	L14c40
L14dcc:
	bl	imp___stack_chk_fail

// @function 14dd0   
sub_14dd0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4251648
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #3997696  // str "skytok-crashes"
	add	x2, x2, #1376
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 14e54   
sub_14e54:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #544
	mov	x24, x1
	mov	v8.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4313088
	ldr	x0, [x8, #3120]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4255744
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3997696  // str "on"
	add	x2, x2, #3168
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4255744
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	tbz	w0, #0, L1501c
	adrp	x2, #3997696  // str "base"
	add	x2, x2, #3200
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x28, #4313088
	ldr	w8, [x28, #3232]
	cmp	x22, #0
	ccmp	w8, #5, #0, ne
	b.gt	L156a4
	str	w24, [sp, #36]
	adrp	x8, #4276224
	ldr	x0, [x8, #2904]
	adrp	x8, #4255744
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4276224
	ldr	x21, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #4255744
	ldr	x22, [x8, #336]  // sel date
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4255744
	ldr	x24, [x8, #640]  // sel timeIntervalSince1970
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2408448
	ldr	d1, [x8, #1816]
	fdiv	d0, d0, d1
	fcvtzs	x8, d0
	adrp	x9, #4255744
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #3997696  // str "%ld"
	add	x2, x2, #2336
	mov	x0, x21
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4255744
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #3997696  // str "skytok.hangDay"
	add	x2, x2, #3680
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	str	x26, [sp, #64]
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L15024
	adrp	x8, #4251648
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3997696  // str "skytok.hangCount"
	add	x2, x2, #3712
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x25, #11
	b.le	L15030
	b	L15694
L1501c:
	mov	x0, x21
	b	L156a0
L15024:
	mov	x0, x21
	bl	imp_objc_release
	mov	x25, #0
L15030:
	adrp	x8, #4247552
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3993600  // str "skytok.hangDay"
	add	x3, x3, #3680
	mov	x0, x27
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	add	x2, x25, #1
	adrp	x8, #4247552
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3993600  // str "skytok.hangCount"
	add	x3, x3, #3712
	str	x27, [sp, #48]
	mov	x0, x27
	bl	imp_objc_msgSend
	ldr	w8, [x28, #3232]
	add	w8, w8, #1
	str	w8, [x28, #3232]
	add	x27, sp, #120
	stp	xzr, x27, [sp, #120]
	adrp	x8, #2404352
	ldr	d0, [x8, #1824]
	adr	x8, #3624
	nop
	adr	x9, #3632
	nop
	str	d0, [sp, #136]
	stp	x8, x9, [sp, #144]
	adrp	x26, #3989504  // str ""
	add	x26, x26, #2368
	str	x26, [sp, #160]
	mov	x0, #0
	bl	imp_dispatch_semaphore_create
	mov	x21, x0
	mov	w0, #17
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3895296
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	adrp	x8, #2404352
	ldr	d0, [x8, #1600]
	adr	x8, #3556
	nop
	str	d0, [sp, #80]
	adrp	x9, #3895296
	add	x9, x9, #3440
	stp	x8, x9, [sp, #88]
	str	x27, [sp, #112]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #104]
	add	x1, sp, #72
	mov	x0, x25
	bl	imp_dispatch_async
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #41728
	movk	w1, #4577, lsl #16
	bl	imp_dispatch_time
	mov	x1, x0
	str	x21, [sp, #40]
	mov	x0, x21
	bl	imp_dispatch_semaphore_wait
	adrp	x8, #4251648
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #4251648
	ldr	x21, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #3993600  // str "base"
	add	x2, x2, #3200
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x2, #3993600  // str "on"
	add	x2, x2, #3168
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x2, #3993600  // str "screen"
	add	x2, x2, #3136
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x28, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x2, #3993600  // str "hang"
	add	x2, x2, #2432
	adrp	x3, #3993600  // str "kind"
	add	x3, x3, #2688
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x27, #4272128
	ldr	x21, [x27, #2576]
	adrp	x8, #4272128
	ldr	x0, [x8, #2872]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	fcvtzs	x2, d0
	adrp	x8, #4251648
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #3993600  // str "at"
	add	x3, x3, #2720
	mov	x0, x25
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x21, [x27, #2576]
	mov	w8, #89
	str	w8, [sp, #172]
	adrp	x8, #3895296
	ldr	x8, [x8, #1312]
	ldr	w0, [x8]
	add	x2, sp, #176
	add	x3, sp, #172
	mov	w1, #22
	bl	imp_task_info
	ldr	d0, [sp, #320]
	ucvtf	d0, d0
	mov	x8, #4517110426252607488
	fmov	d1, x8
	fmul	d0, d0, d1
	cmp	w0, #0
	fmov	d1, xzr
	fcsel	d0, d0, d1, eq
	frinta	d0, d0
	adrp	x8, #4247552
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #3993600  // str "mb"
	add	x3, x3, #2752
	mov	x0, x25
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4308992
	ldr	x0, [x8, #3128]
	cbz	x0, L152dc
	mov	x27, x26
	bl	imp_objc_retain
	mov	x24, x0
	ldr	x26, [sp, #56]
	adrp	x21, #4272128
	b	L15324
L152dc:
	adrp	x21, #4272128
	ldr	x0, [x21, #2632]
	adrp	x8, #3993600  // str ", still frozen"
	add	x8, x8, #3776
	ldr	w9, [sp, #36]
	cmp	w9, #0
	mov	x27, x26
	csel	x8, x8, x26, ne
	str	x8, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3993600  // str "main thread silent %.1f s%@"
	add	x2, x2, #3744
	ldr	x26, [sp, #56]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L15324:
	ldr	x21, [x21, #2632]
	adrp	x2, #3993600  // str "screen"
	add	x2, x2, #3136
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3993600  // str "?"
	add	x8, x8, #1152
	cmp	x0, #0
	csel	x8, x8, x0, eq
	cmp	x19, #0
	csel	x9, x27, x19, eq
	ldr	x10, [sp, #128]
	ldr	x10, [x10, #40]
	stp	x9, x10, [sp, #16]
	stp	x24, x8, [sp]
	adrp	x2, #3993600  // str "%@ on %@ (sent from the watchdog)\n%@\n-- log --\n%@"
	add	x2, x2, #3808
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #3993600  // str "text"
	add	x3, x3, #1984
	mov	x0, x25
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	str	x24, [sp, #56]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4272128
	ldr	x0, [x8, #2960]
	adrp	x8, #4251648
	ldr	x22, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x1, x22
	mov	x2, x25
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4247552
	ldr	x26, [x8, #2944]  // sel length
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	w8, #60001
	cmp	x0, x8
	b.lo	L154e4
	adrp	x2, #3993600  // str "text"
	add	x2, x2, #1984
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #3993600  // str "text"
	add	x2, x2, #1984
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	lsr	x8, x26, #4
	cmp	x8, #3125
	mov	w8, #50000
	csel	x2, x26, x8, lo
	adrp	x8, #4251648
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #3993600  // str "text"
	add	x3, x3, #1984
	mov	x0, x25
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4272128
	ldr	x0, [x8, #2960]
	mov	x1, x22
	mov	x2, x25
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x21
L154e4:
	adrp	x8, #4272128
	ldr	x22, [x8, #2952]
	nop
	ldr	x26, [x8, #2792]
	adrp	x2, #3993600  // str "base"
	add	x2, x2, #3200
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #3993600  // str "/logs"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4251648
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #3993600  // str "POST"
	add	x2, x2, #2144
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #3993600  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #3993600  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldr	x0, [x8, #2800]
	adrp	x8, #4247552
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #3895296
	add	x3, x3, #3520
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	add	x0, sp, #120
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x27, [sp, #48]
L15694:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x27
L156a0:
	bl	imp_objc_release
L156a4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	sp, sp, #544
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
	b	L156e8
	b	L156e8
	b	L156e8
	b	L156e8
L156e8:
	mov	x19, x0
	add	x0, sp, #120
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 15704   
sub_15704:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x19, x0
	bl	imp_CACurrentMediaTime
	ldr	d1, [x19, #40]
	fsub	d8, d0, d1
	stur	xzr, [x29, #-104]
	str	xzr, [sp, #112]
	strb	wzr, [sp, #111]
	ldr	x0, [x19, #32]
	adrp	x8, #3895296
	ldr	x8, [x8, #760]
	str	x8, [sp, #48]
	adrp	x8, #2404352
	ldr	d0, [x8, #1776]
	str	d0, [sp, #56]
	adr	x8, #1076
	nop
	adrp	x9, #3895296
	add	x9, x9, #3328
	stp	x8, x9, [sp, #64]
	sub	x8, x29, #104
	add	x9, sp, #112
	stp	x8, x9, [sp, #80]
	add	x8, sp, #111
	str	x8, [sp, #96]
	add	x1, sp, #48
	bl	imp_dispatch_sync
	adrp	x8, #4272128
	ldr	x19, [x8, #2560]
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldur	x8, [x29, #-104]
	adrp	x9, #3993600  // str " (stack kept)"
	add	x9, x9, #3392
	adrp	x21, #3989504  // str ""
	add	x21, x21, #2368
	cmp	x8, #0
	csel	x8, x21, x9, eq
	adrp	x9, #4247552
	ldr	x1, [x9, #2712]  // sel log:
	stp	x0, x8, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3993600  // str "reports: main thread blocked %.1f s on %@%@"
	add	x2, x2, #3360
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	bl	sub_119d0
	tbz	w0, #0, L158d4
	ldur	x8, [x29, #-104]
	cbz	x8, L15838
	adrp	x8, #4272128
	ldr	x0, [x8, #2776]
	adrp	x8, #4247552
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldur	x2, [x29, #-104]
	adrp	x8, #4251648
	ldr	x1, [x8, #440]  // sel removeItemAtPath:error:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L15838:
	ldr	x0, [sp, #112]
	adrp	x8, #4247552
	ldr	x19, [x8, #2944]  // sel length
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L15858
	ldrb	w8, [sp, #111]
	cbnz	w8, L15b60
L15858:
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L15abc
	bl	imp_CACurrentMediaTime
	adrp	x19, #4308992
	ldr	d1, [x19, #3208]
	fsub	d0, d0, d1
	mov	x8, #4638144666238189568
	fmov	d1, x8
	fcmp	d0, d1
	b.mi	L15b60
	bl	imp_CACurrentMediaTime
	str	d0, [x19, #3208]
	adrp	x8, #4272128
	ldr	x19, [x8, #2632]
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #112]
	adrp	x9, #4251648
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x0, x8, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3993600  // str "main thread blocked %.1f s on %@\n%@"
	add	x2, x2, #3424
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L15b38
L158d4:
	adrp	x19, #4272128
	ldr	x0, [x19, #2776]
	adrp	x8, #4247552
	ldr	x26, [x8, #3864]  // sel defaultManager
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_14dd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4272128
	ldr	x0, [x8, #3032]
	adrp	x8, #4251648
	ldr	x1, [x8, #1056]  // sel predicateWithFormat:
	adrp	x2, #3993600  // str "SELF BEGINSWITH 'hang-'"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #1064]  // sel filteredArrayUsingPredicate:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4251648
	ldr	x1, [x8, #1072]  // sel sortedArrayUsingComparator:
	adrp	x2, #3895296
	add	x2, x2, #3552
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4247552
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.lo	L15b58
	adrp	x8, #4247552
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #3856]
	stp	x8, x9, [sp, #32]
	adrp	x8, #4251648
	ldr	x24, [x8, #440]  // sel removeItemAtPath:error:
	mov	w25, #5
L159fc:
	ldr	x0, [x19, #2776]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x26
	mov	x26, x0
	bl	sub_14dd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	ldr	x1, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x19
	mov	x19, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x19, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x26, x22
	bl	imp_objc_release
	add	x25, x25, #1
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.lo	L159fc
	b	L15b58
L15abc:
	fmov	d0, #2.50000000
	fcmp	d8, d0
	adrp	x19, #4308992
	b.gt	L15ae8
	bl	imp_CACurrentMediaTime
	ldr	d1, [x19, #3152]
	fsub	d0, d0, d1
	adrp	x8, #2404352
	ldr	d1, [x8, #1832]
	fcmp	d0, d1
	b.le	L15b60
L15ae8:
	bl	imp_CACurrentMediaTime
	str	d0, [x19, #3152]
	adrp	x8, #4272128
	ldr	x19, [x8, #2632]
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #112]
	cmp	x8, #0
	csel	x8, x21, x8, eq
	adrp	x9, #4251648
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x0, x8, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3993600  // str "main thread blocked %.1f s on %@\n%@"
	add	x2, x2, #3424
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
L15b38:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3993600  // str "hang"
	add	x0, x0, #2432
	mov	x1, x19
	bl	sub_11a5c
	mov	x0, x19
	bl	imp_objc_release
L15b58:
	mov	x0, x20
	bl	imp_objc_release
L15b60:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldur	x0, [x29, #-104]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	ret

// @function 15b94   
sub_15b94:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x20, #4308992
	ldr	x1, [x20, #3184]
	ldr	x0, [x0, #32]
	bl	imp_objc_storeStrong
	adrp	x21, #4308992
	ldr	x0, [x21, #3192]
	adrp	x8, #4247552
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	ldr	x9, [x19, #40]
	ldr	x8, [x9]
	str	x0, [x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #3184]
	str	xzr, [x20, #3184]
	bl	imp_objc_release
	ldr	x0, [x21, #3192]
	str	xzr, [x21, #3192]
	bl	imp_objc_release
	adrp	x8, #4308992
	str	wzr, [x8, #3176]
	nop
	ldrb	w9, [x8, #3200]
	ldr	x10, [x19, #48]
	strb	w9, [x10]
	strb	wzr, [x8, #3200]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 15c24   
sub_15c24:
	sub	sp, sp, #128
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #4308992
	str	d0, [x8, #3168]
	adrp	x8, #4272128
	ldr	x0, [x8, #2992]
	adrp	x8, #4251648
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x21, L15e8c
	ldr	d0, [x19, #32]
	fsub	d0, d8, d0
	fmov	d1, #0.25000000
	fcmp	d0, d1
	adrp	x25, #4308992
	b.le	L15cf4
	ldr	x19, [x25, #3136]
	adrp	x8, #4272128
	ldr	x0, [x8, #2576]
	adrp	x8, #4247552
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L15cf4:
	ldr	x0, [x25, #3136]
	adrp	x19, #4247552
	ldr	x23, [x19, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L15dbc
	adrp	x8, #4247552
	ldr	x20, [x8, #3560]  // sel firstObject
	adrp	x8, #4251648
	ldr	x21, [x8, #648]  // sel doubleValue
	nop
	ldr	x22, [x8, #1032]
	ldr	x19, [x19, #3520]
	ldr	x0, [x25, #3136]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d10, d8, d0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #3136]
	fmov	d9, #30.00000000
	fcmp	d10, d9
	b.le	L15dc8
L15d64:
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x25, #3136]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L15dc0
	ldr	x0, [x25, #3136]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d10, d8, d0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #3136]
	fcmp	d10, d9
	b.gt	L15d64
	b	L15dcc
L15dbc:
	mov	x19, x23
L15dc0:
	ldr	x0, [x25, #3136]
	b	L15dcc
L15dc8:
	mov	x19, x23
L15dcc:
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.lo	L15e8c
	adrp	x8, #4308992
	ldr	d0, [x8, #3152]
	fsub	d0, d8, d0
	adrp	x9, #2404352
	ldr	d1, [x9, #1832]
	fcmp	d0, d1
	b.le	L15e8c
	str	d8, [x8, #3152]
	ldr	x0, [x25, #3136]
	adrp	x8, #4251648
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	adrp	x8, #4272128
	ldr	x19, [x8, #2632]
	bl	sub_124f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4251648
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #3993600  // str "8 late frames of the main thread (>0.25 s) in 30 s on %@"
	add	x2, x2, #3584
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3993600  // str "lag"
	add	x0, x0, #3552
	mov	x1, x19
	bl	sub_11a5c
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release
L15e8c:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #128
	ret

// @function 15eb0   
sub_15eb0:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret

// @function 15ec0   
sub_15ec0:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 15ec8   
sub_15ec8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x0, [x8, #2560]
	adrp	x8, #4251648
	ldr	x1, [x8, #864]  // sel dump
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3989504  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4247552
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #3993600  // str "\n"
	add	x2, x2, #1024
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4247552
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #121
	b.lo	L15fc0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x2, x0, #120
	adrp	x8, #4251648
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x20
	mov	w3, #120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4247552
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3993600  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x21, x23
L15fc0:
	ldr	x8, [x19, #40]
	ldr	x8, [x8, #8]
	ldr	x22, [x8, #40]
	str	x21, [x8, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	bl	imp_dispatch_semaphore_signal
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1600c   
sub_1600c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 16040   
sub_16040:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #40]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1606c   
sub_1606c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x0, [x8, #2808]
	adrp	x8, #4243456
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4243456
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L160c8
	adrp	x8, #4243456
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x1, x0
	b	L160cc
L160c8:
	mov	x1, #0
L160cc:
	adrp	x0, #3989504  // str "hang"
	add	x0, x0, #2432
	bl	sub_14464
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 160e8   
sub_160e8:
	mov	x0, x2
	mov	x2, x1
	adrp	x8, #4247552
	ldr	x1, [x8, #552]  // sel compare:options:
	mov	w3, #64
	b	imp_objc_msgSend

// @function 17ed4   
sub_17ed4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4268032
	ldrsw	x9, [x9, #1820]
	ldr	x0, [x8, x9]
	adrp	x8, #4243456
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #4268032
	ldrsw	x9, [x9, #1828]
	ldr	x0, [x8, x9]
	fmov	d0, xzr
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #4268032
	ldrsw	x9, [x9, #1832]
	ldr	x0, [x8, x9]
	fmov	d0, #1.00000000
	mov	x1, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 17f48   
sub_17f48:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4243456
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #4268032
	ldrsw	x9, [x9, #1824]
	ldr	x0, [x8, x9]
	adrp	x8, #4239360
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d3, #6.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	fmov	d2, xzr
	bl	imp_objc_msgSend
	adrp	x8, #4263936
	ldr	x0, [x8, #2744]
	adrp	x8, #3887104
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2396160
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #76
	nop
	adrp	x9, #3887104
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x8, [x19, #32]
	str	x8, [sp, #40]
	adrp	x8, #4243456
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	fmov	d0, #3.00000000
	fmov	d1, xzr
	add	x3, sp, #8
	mov	w2, #196608
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 18004   
sub_18004:
	ldr	x8, [x0, #32]
	adrp	x9, #4263936
	ldrsw	x9, [x9, #1824]
	ldr	x0, [x8, x9]
	adrp	x8, #4235264
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4639833516098453504
	fmov	d2, x8
	fmov	d3, #6.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	b	imp_objc_msgSend

// @function 18184   
sub_18184:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4263936
	ldrsw	x9, [x9, #1812]
	ldr	x0, [x8, x9]
	adrp	x8, #4239360
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #4263936
	ldrsw	x20, [x9, #1816]
	ldr	x0, [x8, x20]
	adrp	x8, #4235264
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v1.16b, v3.16b
	add	x8, sp, #48
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x20]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #4235264
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1821c   
sub_1821c:
	ldr	x0, [x0, #32]
	adrp	x8, #4239360
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 18390   
sub_18390:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #4263936
	ldrsw	x9, [x9, #1812]
	ldr	x0, [x8, x9]
	adrp	x8, #4239360
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #4263936
	ldrsw	x9, [x9, #1816]
	ldr	x0, [x8, x9]
	adrp	x8, #3883008
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #4235264
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 184b0   
sub_184b0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L184c8
	ldp	x29, x30, [sp], #16
	ret
L184c8:
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #3883008
	ldr	x1, [x1, #808]
	adrp	x2, #3883008
	add	x2, x2, #3632
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 184f4   
sub_184f4:
	mov	w0, #0
	b	sub_184fc

// @function 184fc   
sub_184fc:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #704
	mov	x21, x0
	adrp	x8, #3883008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4259840
	ldr	x0, [x8, #2568]
	adrp	x8, #4235264
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3985408  // str "reports.asked"
	add	x2, x2, #96
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	w21, #20
	b.gt	L188dc
	tbnz	w19, #0, L188dc
	str	w21, [sp, #12]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	adrp	x8, #4259840
	ldr	x0, [x8, #2992]
	adrp	x8, #4239360
	ldr	x1, [x8, #944]  // sel sharedApplication
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4235264
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	sub	x3, x29, #224
	str	x21, [sp, #56]
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18784
	mov	x23, x0
	mov	x19, #0
	ldr	x8, [sp, #256]
	ldr	x22, [x8]
	adrp	x25, #4259840
	adrp	x27, #4239360
	str	x22, [sp, #16]
L18614:
	mov	x24, #0
	adrp	x8, #4235264
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #4239360
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #24]
	stp	x26, x23, [sp, #40]
L18638:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L18650
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L18650:
	ldr	x8, [sp, #248]
	ldr	x21, [x8, x24, lsl #3]
	ldr	x0, [x25, #3000]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L18754
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	mov	x0, x21
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #176
	add	x3, sp, #432
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1873c
	mov	x22, x0
	ldr	x8, [sp, #192]
	ldr	x25, [x8]
L186c0:
	mov	x26, #0
	ldr	x21, [x27, #968]
L186c8:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L186e0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L186e0:
	ldr	x8, [sp, #184]
	ldr	x23, [x8, x26, lsl #3]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L18710
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x23
L18710:
	add	x26, x26, #1
	cmp	x26, x22
	b.lo	L186c8
	add	x2, sp, #176
	add	x3, sp, #432
	mov	x0, x28
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L186c0
L1873c:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x22, [sp, #16]
	ldp	x26, x23, [sp, #40]
	adrp	x25, #4259840
	ldr	x28, [sp, #32]
L18754:
	add	x24, x24, #1
	cmp	x24, x23
	b.lo	L18638
	add	x2, sp, #240
	sub	x3, x29, #224
	ldr	x0, [sp, #56]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L18614
	b	L18788
L18784:
	mov	x19, #0
L18788:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x1, [x8, #976]  // sel rootViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x24, #4235264
	ldr	x22, [x24, #3816]  // sel presentedViewController
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L18828
	ldr	x21, [x24, #3816]
	ldr	w25, [sp, #12]
L187d8:
	mov	x24, x23
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x22, x21
	cbnz	x24, L187d8
	cbnz	x19, L18830
	b	L18878
L18828:
	ldr	w25, [sp, #12]
	cbz	x19, L18878
L18830:
	adrp	x8, #4259840
	ldr	x0, [x8, #2992]
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	cbnz	x0, L18870
	adrp	x8, #4239360
	ldr	x1, [x8, #1288]  // sel isBeingPresented
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L18914
L18870:
	mov	x0, x21
	bl	imp_objc_release
L18878:
	mov	x0, #0
	mov	x1, #61952
	movk	x1, #10757, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x8, #3883008
	ldr	x8, [x8, #768]
	str	x8, [sp, #136]
	adrp	x8, #2392064
	ldr	d0, [x8, #1808]
	adr	x8, #468
	nop
	str	d0, [sp, #144]
	adrp	x9, #3883008
	add	x9, x9, #3664
	stp	x8, x9, [sp, #152]
	str	w25, [sp, #168]
	adrp	x1, #3883008
	ldr	x1, [x1, #808]
	add	x2, sp, #136
	bl	imp_dispatch_after
L188cc:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L188dc:
	ldur	x8, [x29, #-96]
	adrp	x9, #3883008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18a70
	add	sp, sp, #704
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L18914:
	adrp	x8, #4239360
	ldr	x1, [x8, #1296]  // sel isBeingDismissed
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbnz	w22, L18878
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #4239360
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #64
	add	x3, sp, #304
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18a0c
	ldr	x8, [sp, #80]
	ldr	x27, [x8]
	adrp	x8, #4235264
	adrp	x9, #4235264
L18984:
	mov	x28, #0
	ldr	x22, [x8, #2928]
	ldr	x24, [x9, #2936]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L18998:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L189b0
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L189b0:
	ldr	x8, [sp, #72]
	ldr	x25, [x8, x28, lsl #3]
	adrp	x8, #4259840
	ldr	x0, [x8, #3048]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18a64
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L18998
	add	x2, sp, #64
	add	x3, sp, #304
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4235264
	adrp	x9, #4235264
	cbnz	x0, L18984
L18a0c:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4259840
	ldr	x0, [x8, #3048]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4235264
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	b	L18a68
L18a64:
	mov	x0, x21
L18a68:
	bl	imp_objc_release
	b	L188cc
L18a70:
	bl	imp___stack_chk_fail

// @function 18a74   
sub_18a74:
	ldr	w8, [x0, #32]
	add	w0, w8, #1
	b	sub_184fc

// @function 18a80   
sub_18a80:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L18a98
	ldp	x29, x30, [sp], #16
	ret
L18a98:
	adrp	x0, #3301376
	add	x0, x0, #1101
	bl	imp_objc_getClass
	adrp	x8, #4239360
	ldr	x1, [x8, #1312]  // sel sendEvent:
	adr	x2, #64
	nop
	adrp	x3, #4296704
	add	x3, x3, #3240
	bl	imp_MSHookMessageEx
	adrp	x0, #3301376
	add	x0, x0, #1115
	bl	imp_objc_getClass
	adrp	x8, #4239360
	ldr	x1, [x8, #1320]  // sel canBecomeKeyWindow
	adr	x2, #3856
	nop
	adrp	x3, #4296704
	add	x3, x3, #3248
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 18aec   
sub_18aec:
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
	sub	sp, sp, #608
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3883008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #4296704
	ldr	x8, [x8, #3240]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x8
	adrp	x8, #4239360
	ldr	x1, [x8, #1328]  // sel type
	mov	x0, x22
	bl	imp_objc_msgSend
	cbnz	x0, L194c8
	adrp	x8, #4239360
	ldr	x19, [x8, #1336]  // sel allTouches
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #1344]  // sel anyObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4239360
	ldr	x1, [x8, #1352]  // sel phase
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L194c0
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L19480
	adrp	x8, #4239360
	ldr	x1, [x8, #1360]  // sel tapCount
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L194c0
	adrp	x8, #4239360
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x24, #3977216  // str ""
	add	x24, x24, #2368
	cbz	x0, L194b0
	adrp	x8, #4235264
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x20
	str	x1, [sp, #176]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4239360
	ldr	x19, [x8, #616]  // sel containsString:
	adrp	x2, #3985408  // str "Keyboard"
	add	x2, x2, #128
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L194b0
	adrp	x2, #3985408  // str "TextEffects"
	add	x2, x2, #160
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L194b0
	stp	x21, x24, [sp, #64]
	stp	x20, x23, [sp, #80]
	str	x22, [sp, #96]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #496]
	adrp	x8, #4239360
	ldr	x1, [x8, #1384]  // sel gestureRecognizers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #464
	add	x3, sp, #336
	str	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18da4
	ldr	x8, [sp, #480]
	ldr	x23, [x8]
	adrp	x24, #4239360
	adrp	x26, #4239360
L18cfc:
	mov	x27, #0
	ldr	x19, [x24, #1392]
	ldr	x21, [x26, #1400]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L18d10:
	ldr	x8, [sp, #480]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L18d28
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L18d28:
	ldr	x8, [sp, #472]
	ldr	x22, [x8, x27, lsl #3]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L18d7c
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.eq	L19488
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.eq	L19488
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L19488
L18d7c:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L18d10
	add	x2, sp, #464
	add	x3, sp, #336
	mov	x0, x20
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L18cfc
L18da4:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4235264
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L18ebc
	mov	x21, x0
	adrp	x8, #4235264
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #4239360
	adrp	x23, #4259840
	ldr	x22, [x8, #1408]
	adrp	x24, #4259840
	adrp	x26, #4259840
	adrp	x27, #4259840
	adrp	x28, #4259840
L18df0:
	ldr	x0, [x23, #3056]
	ldr	x19, [sp, #176]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cbnz	w0, L19514
	ldr	x0, [x24, #3064]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19490
	ldr	x0, [x26, #3072]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19490
	ldr	x0, [x27, #3080]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19490
	ldr	x0, [x28, #3088]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19490
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x19
	cbnz	x19, L18df0
L18ebc:
	mov	x0, x25
	bl	imp_objc_release
L18ec4:
	bl	imp_CACurrentMediaTime
	adrp	x8, #4296704
	ldrsw	x12, [x8, #3256]
	mov	w9, #43691
	movk	w9, #10922, lsl #16
	mul	x10, x12, x9
	lsr	x11, x10, #63
	lsr	x10, x10, #32
	add	w13, w10, w11
	mov	w10, #6
	adrp	x11, #4296704
	add	x11, x11, #3264
	msub	w13, w13, w10, w12
	str	d0, [x11, w13, sxtw #3]
	add	w13, w12, #1
	str	w13, [x8, #3256]
	subs	w12, w12, #5
	ldp	x23, x22, [sp, #88]
	ldp	x24, x20, [sp, #72]
	b.lt	L194b0
	smull	x9, w12, w9
	lsr	x13, x9, #63
	lsr	x9, x9, #32
	add	w9, w9, w13
	msub	w9, w9, w10, w12
	ldr	d1, [x11, w9, uxtw #3]
	fsub	d1, d0, d1
	fmov	d2, #4.00000000
	fcmp	d1, d2
	b.gt	L194b0
	adrp	x9, #4296704
	ldr	d1, [x9, #3312]
	fsub	d1, d0, d1
	adrp	x10, #2392064
	ldr	d2, [x10, #1800]
	fcmp	d1, d2
	b.mi	L194b0
	str	wzr, [x8, #3256]
	str	d0, [x9, #3312]
	adrp	x8, #4239360
	ldr	x1, [x8, #1368]  // sel locationInView:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	adrp	x8, #4239360
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x23, [sp, #176]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #4259840
	ldr	x20, [x8, #2880]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_NSStringFromCGPoint
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #56]
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4239360
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x0, [sp]
	adrp	x2, #3981312  // str "touches not handled: 6 taps nothing took in 4 s at %@ in %@\n"
	add	x2, x2, #256
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x22, #4255744
	ldr	x0, [x22, #2992]
	adrp	x8, #4235264
	ldr	x19, [x8, #944]  // sel sharedApplication
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #1416]  // sel isIgnoringInteractionEvents
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4235264
	ldr	x8, [x8, #1424]  // sel appendString:
	str	x8, [sp, #48]
	cbz	w21, L1908c
	adrp	x2, #3981312  // str "app is IGNORING interaction events\n"
	add	x2, x2, #288
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
L1908c:
	adrp	x2, #3981312  // str "-- windows (back to front) --\n"
	add	x2, x2, #320
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	ldr	x0, [x22, #2992]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #272
	add	x3, sp, #336
	str	x20, [sp, #144]
	mov	x0, x20
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L193c4
	ldr	x8, [sp, #288]
	ldr	x21, [x8]
	adrp	x20, #4255744
	str	x21, [sp, #104]
L19114:
	mov	x22, #0
	adrp	x8, #4231168
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #4235264
	ldr	x9, [x8, #960]  // sel windows
	nop
	ldr	x8, [x8, #1072]
	stp	x8, x9, [sp, #128]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	stp	x25, x24, [sp, #112]
L19140:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L19158
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
L19158:
	ldr	x8, [sp, #280]
	ldr	x19, [x8, x22, lsl #3]
	ldr	x0, [x20, #3000]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1939c
	mov	x0, x19
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #128]
	adrp	x2, #3878912
	add	x2, x2, #3728
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #208
	add	x3, sp, #464
	str	x0, [sp, #168]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x22, [sp, #152]
	cbz	x0, L19374
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	str	x8, [sp, #192]
L191fc:
	mov	x22, #0
	adrp	x8, #4235264
	ldr	x8, [x8, #1432]  // sel windowLevel
	str	x8, [sp, #200]
	adrp	x8, #4235264
	ldr	x27, [x8, #968]  // sel isKeyWindow
	nop
	ldr	x24, [x8, #976]
	nop
	ldr	x28, [x8, #424]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1922c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	ldr	x9, [sp, #192]
	cmp	x8, x9
	b.eq	L19248
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
L19248:
	ldr	x8, [sp, #216]
	ldr	x23, [x8, x22, lsl #3]
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x23
	bl	sub_19b18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #3973120  // str ""
	add	x8, x8, #2368
	adrp	x9, #3981312  // str " KEY"
	add	x9, x9, #384
	csel	x21, x9, x8, ne
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L19318
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x21, x0, [sp, #16]
	str	x20, [sp, #8]
	str	d10, [sp]
	ldr	x0, [sp, #184]
	mov	x1, x28
	adrp	x2, #3981312  // str "%.0f %@%@ root=%@\n"
	add	x2, x2, #352
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L19340
L19318:
	adrp	x8, #3973120  // str "-"
	add	x8, x8, #4000
	stp	x21, x8, [sp, #16]
	str	x20, [sp, #8]
	str	d10, [sp]
	ldr	x0, [sp, #184]
	mov	x1, x28
	adrp	x2, #3981312  // str "%.0f %@%@ root=%@\n"
	add	x2, x2, #352
	bl	imp_objc_msgSend
L19340:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	L1922c
	add	x2, sp, #208
	add	x3, sp, #464
	ldp	x1, x0, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L191fc
L19374:
	ldr	x19, [sp, #168]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x23, [sp, #176]
	ldp	x21, x25, [sp, #104]
	adrp	x20, #4255744
	ldr	x22, [sp, #152]
	ldr	x24, [sp, #120]
L1939c:
	add	x22, x22, #1
	cmp	x22, x25
	b.ne	L19140
	add	x2, sp, #272
	add	x3, sp, #336
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19114
L193c4:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	adrp	x2, #3981312  // str "-- under the finger (hit \u2192 window) --\n"
	add	x2, x2, #416
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #144]
	cbz	x0, L19540
	mov	w24, #0
	adrp	x8, #4235264
	ldr	x19, [x8, #424]  // sel appendFormat:
	nop
	ldr	x20, [x8, #1408]
	adrp	x21, #3981312  // str "%@\n"
	add	x21, x21, #448
	ldr	x22, [sp, #144]
L19410:
	mov	x0, x22
	bl	sub_19b18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp]
	ldr	x0, [sp, #184]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	w24, #38
	b.hi	L19474
	add	w24, w24, #1
	mov	x22, x23
	cbnz	x23, L19410
L19474:
	mov	x0, x23
	bl	imp_objc_release
	b	L19554
L19480:
	mov	x0, x19
	b	L194bc
L19488:
	mov	x0, x20
	b	L19494
L19490:
	mov	x0, x21
L19494:
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L194a0:
	adrp	x8, #4292608
	str	wzr, [x8, #3256]
L194a8:
	ldp	x23, x22, [sp, #88]
	ldp	x24, x20, [sp, #72]
L194b0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
L194bc:
	bl	imp_objc_release
L194c0:
	mov	x0, x23
	bl	imp_objc_release
L194c8:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #3878912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1999c
	add	sp, sp, #608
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
L19514:
	adrp	x8, #4235264
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	tbz	w19, #0, L18ec4
	b	L194a0
L19540:
	adrp	x2, #3981312  // str "(nothing: the window gave no view)\n"
	add	x2, x2, #480
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
L19554:
	adrp	x2, #3981312  // str "-- top views at the point in the window --\n"
	add	x2, x2, #512
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	adrp	x19, #4255744
	ldr	x0, [x19, #2784]
	adrp	x8, #4235264
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x19, #2784]
	adrp	x8, #4231168
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	mov	x0, x27
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	x0, L1973c
	mov	x20, #0
	adrp	x8, #4235264
	ldr	x24, [x8, #1448]  // sel lastObject
	nop
	ldr	x28, [x8, #1456]
	nop
	ldr	x26, [x8, #1464]
	nop
	ldr	x22, [x8, #1472]
	nop
	ldr	x25, [x8, #1480]
	nop
	ldr	x8, [x8, #1488]
	str	x8, [sp, #192]
	adrp	x8, #4235264
	ldr	x9, [x8, #1496]  // sel clipsToBounds
	adrp	x8, #4231168
	ldr	x10, [x8, #3008]  // sel bounds
	nop
	ldr	x8, [x8, #3936]
	stp	x8, x9, [sp, #128]
	adrp	x8, #4235264
	ldr	x8, [x8, #1304]  // sel subviews
	stp	x8, x10, [sp, #160]
	adrp	x8, #4235264
	adrp	x9, #2387968
	ldr	d12, [x9, #1856]
	mov	w23, #5998
	ldr	x8, [x8, #1504]
	str	x8, [sp, #152]
L19630:
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19718
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L19718
	ldr	x0, [sp, #56]
	mov	x1, x25
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	x0, x21
	ldr	x1, [sp, #192]
	mov	x2, #0
	bl	imp_objc_msgSend
	tbnz	w0, #0, L196bc
	mov	x0, x21
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19718
L196bc:
	mov	x0, x21
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	bl	imp_CGRectContainsPoint
	cbz	w0, L196e8
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #128]
	mov	x2, x21
	bl	imp_objc_msgSend
L196e8:
	mov	x0, x21
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #152]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L19718:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cmp	x20, x23
	b.hi	L1973c
	add	x20, x20, #1
	cbnz	x0, L19630
L1973c:
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	x0, L197e4
	adrp	x8, #4231168
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #4235264
	ldr	x21, [x8, #424]  // sel appendFormat:
	sub	x19, x0, #1
	neg	x25, x0
	adrp	x22, #3981312  // str "%@\n"
	add	x22, x22, #448
L1976c:
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	add	x8, x25, x0
	cmp	x8, #12
	b.hs	L197e4
	ldr	x0, [sp, #200]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_19b18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp]
	ldr	x0, [sp, #184]
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	sub	x19, x19, #1
	add	x25, x25, #1
	cmn	x19, #1
	b.ne	L1976c
L197e4:
	adrp	x8, #4235264
	ldr	x1, [x8, #976]  // sel rootViewController
	ldr	x0, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3981312  // str "-- screens --\n"
	add	x2, x2, #544
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x21, L198ec
	mov	w23, #0
	adrp	x8, #4235264
	ldr	x22, [x8, #1288]  // sel isBeingPresented
	nop
	ldr	x24, [x8, #1296]
	nop
	ldr	x26, [x8, #424]
	adrp	x8, #4231168
	ldr	x20, [x8, #3816]  // sel presentedViewController
	adrp	x25, #3981312  // str " (moving)"
	add	x25, x25, #608
	adrp	x28, #3981312  // str "%@%@\n"
	add	x28, x28, #576
L1984c:
	mov	x0, x21
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19890
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #3973120  // str ""
	add	x8, x8, #2368
	cbz	w0, L19894
L19890:
	mov	x8, x25
L19894:
	stp	x19, x8, [sp]
	ldr	x0, [sp, #184]
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	w23, #6
	b.hi	L198e4
	add	w23, w23, #1
	mov	x21, x19
	cbnz	x19, L1984c
L198e4:
	mov	x0, x19
	bl	imp_objc_release
L198ec:
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x20, [sp, #144]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #4255744
	ldr	x19, [x8, #2560]
	ldp	x23, x22, [sp, #88]
	ldr	x24, [sp, #72]
	cbz	x20, L19948
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w21, #1
	b	L19954
L19948:
	mov	w21, #0
	adrp	x20, #3981312  // str "nothing"
	add	x20, x20, #224
L19954:
	adrp	x8, #4231168
	ldr	x1, [x8, #2712]  // sel log:
	str	x20, [sp]
	adrp	x2, #3981312  // str "touch watch: 6 taps nothing took, report sent (hit %@)"
	add	x2, x2, #192
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w21, L1997c
	mov	x0, x20
	bl	imp_objc_release
L1997c:
	ldr	x0, [sp, #184]
	bl	sub_13620
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x20, [sp, #80]
	b	L194b0
L1999c:
	bl	imp___stack_chk_fail
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
	b	L199c8
L199c8:
	cmp	w1, #1
	b.ne	L199dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L194a8
L199dc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 199e4   
sub_199e4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #1512]  // sel isUserInteractionEnabled
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19a38
	adrp	x8, #4235264
	ldr	x1, [x8, #1432]  // sel windowLevel
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3878912
	ldr	x8, [x8, #720]
	ldr	d1, [x8]
	fcmp	d0, d1
	b.le	L19a38
	mov	w20, #0
	b	L19a50
L19a38:
	adrp	x8, #4292608
	ldr	x8, [x8, #3248]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x20, x0
L19a50:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 19a68   
sub_19a68:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x21, [x8, #1432]  // sel windowLevel
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d8, d0
	b.pl	L19acc
	mov	x21, #-1
	b	L19af0
L19acc:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d8, d0
	cset	w21, gt
L19af0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 19b18   
sub_19b18:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4255744
	ldr	x21, [x8, #2632]
	adrp	x8, #4231168
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4235264
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x26, #3973120  // str ""
	add	x26, x26, #2368
	adrp	x8, #3981312  // str " hidden"
	add	x8, x8, #672
	cmp	w0, #0
	csel	x27, x8, x26, ne
	adrp	x8, #4235264
	ldr	x1, [x8, #1512]  // sel isUserInteractionEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3981312  // str " no-touch"
	add	x8, x8, #704
	cmp	w0, #0
	csel	x28, x26, x8, ne
	adrp	x8, #4235264
	ldr	x24, [x8, #1384]  // sel gestureRecognizers
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4231168
	ldr	x25, [x8, #3520]  // sel count
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L19cb0
	adrp	x8, #4255744
	ldr	x26, [x8, #2632]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #4235264
	ldr	x25, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #3981312  // str " g%lu"
	add	x2, x2, #736
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stp	x28, x0, [sp, #32]
	str	x27, [sp, #24]
	str	d8, [sp, #16]
	stp	x20, x22, [sp]
	adrp	x2, #3981312  // str "%@ %@ a%.2f%@%@%@"
	add	x2, x2, #640
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L19ce4
L19cb0:
	adrp	x8, #4235264
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x28, x26, [sp, #32]
	str	x27, [sp, #24]
	str	d8, [sp, #16]
	stp	x20, x22, [sp]
	adrp	x2, #3981312  // str "%@ %@ a%.2f%@%@%@"
	add	x2, x2, #640
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L19ce4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue

// @function 19d2c   
sub_19d2c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L19d44
	ldp	x29, x30, [sp], #16
	ret
L19d44:
	mov	x0, #0
	mov	x1, #54784
	movk	x1, #32273, lsl #16
	movk	x1, #3, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #3878912
	ldr	x1, [x1, #808]
	adrp	x2, #3878912
	add	x2, x2, #3760
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 19d70   
sub_19d70:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4255744
	ldr	x0, [x8, #2976]
	adrp	x8, #4235264
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #3878912
	add	x3, x3, #3792
	fmov	d0, #20.00000000
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #840]  // sel setTolerance:
	fmov	d0, #5.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 19dcc   
sub_19dcc:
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
	sub	sp, sp, #1040
	mov	x0, x1
	adrp	x8, #3878912
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	str	x0, [sp, #112]
	adrp	x22, #4255744
	ldr	x0, [x22, #2992]
	adrp	x8, #4235264
	ldr	x19, [x8, #944]  // sel sharedApplication
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x21, L1acac
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	ldr	x0, [x22, #2992]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4231168
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #448
	add	x3, sp, #896
	mov	x0, x22
	str	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a0fc
	mov	x20, #0
	ldr	x8, [sp, #464]
	ldr	x19, [x8]
	adrp	x27, #4255744
	adrp	x21, #4235264
	stp	x19, x22, [sp, #200]
L19ed8:
	mov	x24, #0
	adrp	x8, #4231168
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #4235264
	ldr	x9, [x8, #1520]  // sel activationState
	nop
	ldr	x8, [x8, #960]
	stp	x8, x9, [sp, #240]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
	str	x26, [sp, #232]
	str	x28, [sp, #216]
L19f10:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L19f28
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L19f28:
	ldr	x8, [sp, #456]
	ldr	x25, [x8, x24, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L1a03c
	mov	x0, x25
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbnz	x0, L1a03c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	mov	x0, x25
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #384
	add	x3, sp, #768
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a024
	ldr	x8, [sp, #400]
	ldr	x19, [x8]
L19fa4:
	mov	x28, #0
	ldr	x26, [x21, #968]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L19fb4:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L19fcc
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L19fcc:
	ldr	x8, [sp, #392]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L19ffc
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x27
L19ffc:
	add	x28, x28, #1
	cmp	x22, x28
	b.ne	L19fb4
	add	x2, sp, #384
	add	x3, sp, #768
	mov	x0, x25
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19fa4
L1a024:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x26, [sp, #232]
	ldp	x19, x22, [sp, #200]
	adrp	x27, #4251648
	ldr	x28, [sp, #216]
L1a03c:
	add	x24, x24, #1
	cmp	x24, x23
	b.ne	L19f10
	add	x2, sp, #448
	add	x3, sp, #896
	mov	x0, x22
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19ed8
	mov	x0, x22
	bl	imp_objc_release
	cbz	x20, L1acac
	adrp	x8, #4231168
	ldr	x1, [x8, #976]  // sel rootViewController
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4227072
	ldr	x21, [x8, #3816]  // sel presentedViewController
	mov	x19, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1a104
L1a0b0:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x19, x22
	cbnz	x23, L1a0b0
	mov	x0, x22
	b	L1a108
L1a0fc:
	mov	x0, x22
	b	L1ac70
L1a104:
	mov	x0, x19
L1a108:
	str	x0, [sp, #80]
	cbz	x0, L1a12c
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	b	L1a138
L1a12c:
	adrp	x8, #3973120  // str "?"
	add	x8, x8, #1152
	str	x8, [sp, #176]
L1a138:
	adrp	x8, #4288512
	ldr	x8, [x8, #3320]
	cbnz	x8, L1a174
	adrp	x8, #4251648
	ldr	x0, [x8, #3096]
	adrp	x8, #4231168
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4288512
	ldr	x8, [x9, #3320]
	str	x0, [x9, #3320]
	mov	x0, x8
	bl	imp_objc_release
L1a174:
	adrp	x21, #4251648
	ldr	x0, [x21, #2784]
	adrp	x8, #4227072
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x21, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	ldr	x0, [x21, #2784]
	adrp	x8, #4231168
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	adrp	x8, #4227072
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #4227072
	ldr	x24, [x8, #3520]  // sel count
	ldr	x0, [sp, #120]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x10, #4231168
	adrp	x12, #4231168
	adrp	x13, #4227072
	adrp	x9, #4227072
	cbz	x0, L1a830
	str	x23, [sp, #64]
	mov	x26, #0
	adrp	x8, #4231168
	ldr	x25, [x8, #1448]  // sel lastObject
	nop
	ldr	x28, [x8, #1456]
	nop
	ldr	x11, [x8, #1464]
	nop
	ldr	x14, [x8, #1472]
	nop
	ldr	x8, [x8, #160]
	stp	x8, x14, [sp, #208]
	adrp	x8, #4227072
	ldr	x19, [x8, #2928]  // sel class
	adrp	x8, #4231168
	ldr	x8, [x8, #520]  // sel hasPrefix:
	stp	x11, x8, [sp, #232]
	ldr	x8, [x9, #3936]
	stp	x8, xzr, [sp, #96]
	adrp	x8, #4227072
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #184]
	adrp	x8, #4231168
	ldr	x8, [x8, #1512]  // sel isUserInteractionEnabled
	str	x8, [sp, #128]
	adrp	x8, #4231168
	ldr	x8, [x8, #1536]  // sel backgroundColor
	str	x8, [sp, #88]
	adrp	x8, #4227072
	adrp	x9, #2383872
	ldr	d0, [x9, #1864]
	str	d8, [sp, #56]
	fmul	d0, d8, d0
	str	d0, [sp, #40]
	nop
	ldr	d15, [x9, #1672]
	fmul	d0, d9, d15
	str	d0, [sp, #24]
	ldr	x8, [x8, #3136]
	str	x8, [sp, #48]
	adrp	x8, #4231168
	adrp	x9, #4231168
	ldr	x10, [x10, #1544]
	str	x10, [sp, #32]
	adrp	x10, #4227072
	adrp	x11, #2383872
	ldr	x14, [x8, #1304]
	ldr	x8, [x9, #1504]
	stp	x8, x14, [sp, #192]
	adrp	x8, #2383872
	ldr	x9, [x10, #3912]
	str	x9, [sp, #152]
	ldr	x9, [x13, #3928]
	str	x9, [sp, #136]
	ldr	d14, [x11, #1648]
	ldr	d8, [x8, #1872]
	ldr	x8, [x12, #352]
	str	x8, [sp, #72]
	stp	x28, x25, [sp, #160]
L1a304:
	ldr	x0, [sp, #120]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #120]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a724
	mov	x0, x27
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	fcmp	d0, d14
	b.mi	L1a724
	mov	x0, x27
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #240]
	adrp	x2, #3977216  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1a408
	fcmp	d11, d10
	b.vs	L1a52c
	fcmp	d12, d13
	b.vs	L1a52c
	fcmp	d11, d8
	b.gt	L1a52c
	fcmp	d10, d8
	b.gt	L1a52c
	fabs	d0, d10
	mov	x8, #9218868437227405312
	fmov	d1, x8
	fcmp	d0, d1
	b.eq	L1a52c
	mov	x0, x27
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	fmov	d0, #12.00000000
	fcmp	d2, d0
	b.lt	L1a408
	mov	x0, x27
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	fmov	d0, #12.00000000
	fcmp	d3, d0
	b.ge	L1a74c
L1a408:
	mov	x28, x24
	mov	x0, x27
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, L1a490
	adrp	x8, #4231168
	ldr	x22, [x8, #1408]  // sel superview
	mov	x23, x21
L1a42c:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #240]
	adrp	x2, #3977216  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w25, #0, L1a608
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x24
	cbnz	x24, L1a42c
L1a490:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4251648
	ldr	x0, [x8, #2656]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x24, x28
	ldp	x28, x25, [sp, #160]
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a4e8
	adrp	x8, #4251648
	ldr	x0, [x8, #2848]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cbz	w0, L1a620
L1a4e8:
	mov	x0, x21
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	fmov	d0, #16.00000000
	fcmp	d2, d0
	b.lt	L1a620
	mov	x0, x21
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	fmov	d0, #10.00000000
	fcmp	d3, d0
	b.lt	L1a620
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L1a620
L1a52c:
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3977216  // str "frame|"
	add	x0, x0, #800
	ldr	x1, [sp, #152]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a71c
	adrp	x8, #4288512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x23, [x8, #2632]
	mov	x0, x27
	mov	x1, x20
	bl	sub_1ad00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #176]
	stp	x0, x8, [sp]
	mov	x0, x23
	ldr	x1, [sp, #72]
	adrp	x2, #3977216  // str "%@ on %@"
	add	x2, x2, #864
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3977216  // str "bad frame"
	add	x0, x0, #832
	mov	x1, x23
	bl	sub_13500
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L1a71c
L1a608:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x24, x28
	ldp	x28, x25, [sp, #160]
L1a620:
	cmp	x27, x20
	b.eq	L1a6f4
	mov	x0, x27
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a6f4
	mov	x0, x27
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1a6f4
	mov	x21, x0
	mov	x0, x27
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	mov	v10.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d10, d15
	b.le	L1a6f4
	mov	x0, x27
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #32]
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	d0, [sp, #40]
	fcmp	d2, d0
	b.lt	L1a6f4
	ldr	d0, [sp, #24]
	fcmp	d3, d0
	b.lt	L1a6f4
	mov	x0, x27
	mov	x1, x20
	bl	sub_1b014
	cbz	w0, L1a6f4
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	str	x21, [sp, #104]
L1a6f4:
	mov	x0, x27
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #192]
	mov	x2, x21
	bl	imp_objc_msgSend
L1a71c:
	mov	x0, x21
	bl	imp_objc_release
L1a724:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x26, #2498
	b.hi	L1a760
	add	x26, x26, #1
	cbnz	x0, L1a304
	b	L1a760
L1a74c:
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #96]
	mov	x2, x27
	bl	imp_objc_msgSend
	b	L1a620
L1a760:
	ldr	x8, [sp, #104]
	cbz	x8, L1a838
	adrp	x0, #3977216  // str "cover|"
	add	x0, x0, #896
	ldr	x1, [sp, #152]
	ldr	x2, [sp, #176]
	bl	imp_objc_msgSend
	ldr	d8, [sp, #56]
	ldr	x23, [sp, #64]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4288512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #136]
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a824
	adrp	x8, #4288512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x22, [x8, #2632]
	ldr	x0, [sp, #104]
	mov	x1, x20
	bl	sub_1ad00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #176]
	stp	x0, x8, [sp]
	adrp	x2, #3977216  // str "%@ on %@"
	add	x2, x2, #864
	mov	x0, x22
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3977216  // str "dead cover"
	add	x0, x0, #928
	mov	x1, x22
	bl	sub_13500
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1a824:
	mov	x0, x19
	bl	imp_objc_release
	b	L1a844
L1a830:
	str	xzr, [sp, #104]
	b	L1a844
L1a838:
	str	xzr, [sp, #104]
	ldr	d8, [sp, #56]
	ldr	x23, [sp, #64]
L1a844:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #320
	add	x3, sp, #640
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4231168
	cbz	x0, L1ac34
	ldr	x8, [sp, #336]
	ldr	x22, [x8]
	fmul	d0, d8, d9
	adrp	x8, #2383872
	ldr	d1, [x8, #1880]
	fmul	d0, d0, d1
	str	d0, [sp, #168]
	stp	x22, x21, [sp, #128]
L1a898:
	mov	x23, #0
	ldr	x8, [x9, #1544]
	str	x8, [sp, #240]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	str	x25, [sp, #152]
L1a8b0:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1a8c8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1a8c8:
	ldr	x8, [sp, #328]
	ldr	x24, [x8, x23, lsl #3]
	mov	x0, x24
	mov	x1, x20
	bl	sub_1b014
	cbz	w0, L1ac08
	mov	x0, x24
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x24
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	fmul	d0, d8, d3
	ldr	d1, [sp, #168]
	fcmp	d0, d1
	b.gt	L1ac08
	mov	x0, x24
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #240]
	mov	x2, x20
	bl	imp_objc_msgSend
	str	d0, [sp, #232]
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x0, [sp, #144]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #256
	add	x3, sp, #512
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #160]
	cbz	x0, L1abf8
	ldr	x8, [sp, #272]
	ldr	x25, [x8]
	fmul	d8, d10, d11
L1a978:
	mov	x22, #0
	adrp	x8, #4231168
	ldr	x28, [x8, #1552]  // sel isDescendantOfView:
	adrp	x8, #4227072
	ldr	x9, [x8, #2928]  // sel class
	adrp	x8, #4231168
	ldr	x8, [x8, #352]  // sel stringWithFormat:
	stp	x8, x9, [sp, #208]
	adrp	x8, #4227072
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #200]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
	adrp	x8, #4227072
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #184]
L1a9b8:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1a9d0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1a9d0:
	ldr	x8, [sp, #264]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x26
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1abd0
	mov	x0, x24
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1abd0
	mov	x0, x26
	mov	x1, x20
	bl	sub_1b014
	cbz	w0, L1abd0
	mov	x0, x26
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	ldr	d0, [sp, #232]
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	mov	v6.16b, v12.16b
	mov	v7.16b, v13.16b
	bl	imp_CGRectIntersection
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	bl	imp_CGRectIsNull
	tbnz	w0, #0, L1abd0
	fmul	d0, d12, d13
	fcmp	d8, d0
	fcsel	d0, d8, d0, mi
	fcmp	d0, #0.0
	b.ls	L1abd0
	fmul	d1, d14, d15
	fmov	d2, #3.00000000
	fdiv	d0, d0, d2
	fcmp	d1, d0
	b.mi	L1abd0
	adrp	x8, #4251648
	ldr	x23, [x8, #2632]
	mov	x0, x24
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	mov	x0, x26
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x8, [sp, #192]
	stp	x8, x0, [sp, #8]
	ldr	x8, [sp, #176]
	str	x8, [sp]
	mov	x0, x23
	ldr	x1, [sp, #208]
	adrp	x2, #3977216  // str "overlap|%@|%@|%@"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	adrp	x8, #4288512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #200]
	str	x23, [sp, #192]
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1abc8
	adrp	x8, #4288512
	ldr	x0, [x8, #3320]
	ldp	x1, x2, [sp, #184]
	bl	imp_objc_msgSend
	adrp	x8, #4251648
	ldr	x27, [x8, #2632]
	mov	x0, x24
	mov	x1, x20
	bl	sub_1ad00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x20
	bl	sub_1ad00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x8, [sp, #176]
	stp	x0, x8, [sp, #8]
	str	x23, [sp]
	mov	x0, x27
	ldr	x1, [sp, #208]
	adrp	x2, #3977216  // str "%@\n  over %@\n  on %@"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x0, #3977216  // str "overlap"
	add	x0, x0, #992
	mov	x1, x27
	bl	sub_13500
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1abc8:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
L1abd0:
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	L1a9b8
	add	x2, sp, #256
	add	x3, sp, #512
	mov	x0, x19
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1a978
L1abf8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x22, x21, [sp, #128]
	ldp	x25, x23, [sp, #152]
L1ac08:
	add	x23, x23, #1
	cmp	x23, x25
	b.ne	L1a8b0
	add	x2, sp, #320
	add	x3, sp, #640
	mov	x0, x21
	ldr	x1, [sp, #224]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4231168
	cbnz	x0, L1a898
L1ac34:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x20
L1ac70:
	bl	imp_objc_release
	b	L1acac
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
	b	L1aca4
L1aca4:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1acac:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3874816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1acfc
	add	sp, sp, #1040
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
L1acfc:
	bl	imp___stack_chk_fail

// @function 1ad00   
sub_1ad00:
	sub	sp, sp, #192
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4227072
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4231168
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4251648
	ldr	x0, [x8, #2656]
	adrp	x8, #4227072
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4227072
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1adc8
	adrp	x8, #4227072
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L1ae00
L1adc8:
	adrp	x8, #4251648
	ldr	x0, [x8, #2848]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L1ae0c
	adrp	x8, #4231168
	ldr	x1, [x8, #1560]  // sel titleForState:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
L1ae00:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1ae10
L1ae0c:
	mov	x20, #0
L1ae10:
	adrp	x25, #4251648
	ldr	x8, [x25, #2632]
	str	x8, [sp, #48]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4227072
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x22, #4231168
	cbz	x0, L1aeb4
	ldr	x26, [x25, #2632]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #31
	b.lo	L1aec8
	adrp	x8, #4231168
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x20
	mov	w2, #30
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w8, #1
	str	w8, [sp, #44]
	b	L1aed0
L1aeb4:
	str	wzr, [sp, #44]
	mov	w25, #0
	adrp	x26, #3969024  // str ""
	add	x26, x26, #2368
	b	L1aefc
L1aec8:
	str	wzr, [sp, #44]
	mov	x0, x20
L1aed0:
	ldr	x1, [x22, #352]
	str	x0, [sp, #32]
	str	x0, [sp]
	adrp	x2, #3977216  // str " \u00ab%@\u00bb"
	add	x2, x2, #1088
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w25, #1
L1aefc:
	adrp	x8, #4231168
	ldr	x24, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L1af58
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w22, #1
	b	L1af64
L1af58:
	mov	w22, #0
	adrp	x24, #3969024  // str "-"
	add	x24, x24, #4000
L1af64:
	adrp	x8, #4231168
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x26, x24, [sp, #16]
	ldp	x0, x8, [sp, #48]
	stp	x8, x23, [sp]
	adrp	x2, #3977216  // str "%@ %@%@ in %@"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	w22, L1afa4
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1afa4:
	mov	x0, x27
	bl	imp_objc_release
	cbz	w25, L1afb8
	mov	x0, x26
	bl	imp_objc_release
L1afb8:
	ldr	w8, [sp, #44]
	cbz	w8, L1afc8
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L1afc8:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	b	imp_objc_autoreleaseReturnValue

// @function 1b014   
sub_1b014:
	stp	d9, d8, [sp, #-96]!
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
	mov	w21, #1
	mov	x25, x0
	cbz	x0, L1b0f0
	cmp	x19, x20
	b.eq	L1b0f0
	adrp	x8, #4227072
	ldr	x21, [x8, #1464]  // sel isHidden
	nop
	ldr	x22, [x8, #1472]
	nop
	ldr	x23, [x8, #1408]
	adrp	x8, #2379776
	ldr	d8, [x8, #1648]
	mov	x24, x20
L1b08c:
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b0e8
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.mi	L1b0e8
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x25, L1b0e0
	mov	x24, x25
	cmp	x25, x19
	b.ne	L1b08c
L1b0e0:
	mov	w21, #1
	b	L1b0f0
L1b0e8:
	mov	w21, #0
	mov	x25, x24
L1b0f0:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	ret

// @function 1b128   
sub_1b128:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L1b1d0
	adrp	x0, #3289088
	add	x0, x0, #1657
	bl	imp_objc_getClass
	cbz	x0, L1b1d0
	mov	x21, x0
	adrp	x8, #4227072
	ldr	x19, [x8, #1568]  // sel p_isFillLightPanelEnabled
	mov	x1, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L1b1d0
	adrp	x8, #4227072
	ldr	x20, [x8, #1576]  // sel p_useNewSelfieFillLight
	mov	x0, x21
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L1b1d0
	adrp	x0, #3289088
	add	x0, x0, #1657
	bl	imp_objc_getClass
	mov	x21, x0
	adr	x2, #80
	nop
	adrp	x3, #4284416
	add	x3, x3, #3328
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #128
	nop
	adrp	x3, #4284416
	add	x3, x3, #3336
	mov	x0, x21
	mov	x1, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx
L1b1d0:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b1e0   
sub_1b1e0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	bl	sub_1b270
	tbz	w0, #0, L1b20c
	mov	w0, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1b20c:
	adrp	x8, #4284416
	ldr	x2, [x8, #3328]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 1b228   
sub_1b228:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	bl	sub_1b270
	tbz	w0, #0, L1b254
	mov	w0, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1b254:
	adrp	x8, #4284416
	ldr	x2, [x8, #3336]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 1b270   
sub_1b270:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4247552
	ldr	x0, [x8, #2568]
	adrp	x8, #4222976
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3973120  // str "camera.colorFlash"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1b2e0
	adrp	x8, #4227072
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L1b2e4
L1b2e0:
	mov	w20, #1
L1b2e4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1b394   
sub_1b394:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L1b3cc
	adrp	x8, #2379776
	ldr	d0, [x8, #1864]
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L1b3e8
L1b3cc:
	add	x20, sp, #48
	adrp	x8, #3870720
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L1b3e8:
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #4222976
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1b460   
sub_1b460:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbnz	w0, #0, L1b4ac
	adrp	x0, #3289088
	add	x0, x0, #1704
	bl	imp_objc_getClass
	cbz	x0, L1b4ac
	adrp	x0, #3289088
	add	x0, x0, #1704
	bl	imp_objc_getClass
	adrp	x8, #4227072
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #32
	nop
	adrp	x3, #4284416
	add	x3, x3, #3344
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx
L1b4ac:
	ldp	x29, x30, [sp], #16
	ret

// @function 1b4b4   
sub_1b4b4:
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
	sub	sp, sp, #880
	mov	x19, x0
	adrp	x8, #3870720
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #4284416
	ldr	x8, [x8, #3344]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #264]
	bl	sub_1d7a4
	cbz	w0, L1c128
	adrp	x8, #4227072
	ldr	x1, [x8, #1280]  // sel window
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c128
	mov	x19, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #264]
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fcmp	d8, d0
	b.mi	L1c128
	adrp	x19, #4247552
	ldr	x0, [x19, #2784]
	adrp	x8, #4222976
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	ldr	x0, [x19, #2784]
	adrp	x8, #4227072
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	ldr	x2, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4222976
	ldr	x19, [x8, #3520]  // sel count
	str	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L1b72c
	mov	w25, #0
	adrp	x8, #4222976
	ldr	x20, [x8, #3560]  // sel firstObject
	adrp	x8, #4227072
	ldr	x21, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x22, [x8, #1464]
	nop
	ldr	x23, [x8, #1472]
	adrp	x8, #4222976
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #256]
	adrp	x8, #4222976
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #4227072
	ldr	x9, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #232]
	adrp	x8, #4222976
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #224]
	adrp	x8, #4222976
	adrp	x9, #2379776
	ldr	d8, [x9, #1648]
	ldr	x8, [x8, #3936]
	str	x8, [sp, #216]
L1b628:
	ldr	x0, [sp, #136]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [sp, #136]
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b708
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.mi	L1b708
	adrp	x8, #4247552
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1b6d8
	mov	x0, x24
	bl	sub_1d830
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	x27, L1b708
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #216]
	mov	x2, x24
	bl	imp_objc_msgSend
	b	L1b708
L1b6d8:
	mov	x0, x24
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #232]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
L1b708:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	w25, #158
	b.hi	L1b72c
	add	w25, w25, #1
	cbnz	x0, L1b628
L1b72c:
	ldr	x0, [sp, #104]
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L1c118
	adrp	x8, #4247552
	ldr	x0, [x8, #2880]
	adrp	x8, #4227072
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #432]
	ldr	x0, [sp, #104]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #400
	add	x3, sp, #736
	str	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4227072
	cbz	x0, L1b878
	ldr	x8, [sp, #416]
	ldr	x27, [x8]
	adrp	x21, #3973120  // str "%@|%.0f|"
	add	x21, x21, #1152
L1b7ac:
	mov	x28, #0
	adrp	x8, #4227072
	ldr	x22, [x8, #1608]  // sel font
	nop
	ldr	x23, [x8, #1616]
	ldr	x20, [x9, #424]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b7cc:
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1b7e4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1b7e4:
	ldr	x8, [sp, #408]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	bl	sub_1d830
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	str	d0, [sp, #8]
	str	x24, [sp]
	ldr	x0, [sp, #256]
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1b7cc
	add	x2, sp, #400
	add	x3, sp, #736
	mov	x0, x19
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #4227072
	cbnz	x0, L1b7ac
	b	L1b87c
L1b878:
	ldr	x20, [x9, #424]
L1b87c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #4247552
	ldr	x0, [x8, #2640]
	adrp	x8, #4222976
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4222976
	ldr	x24, [x8, #3064]  // sel textPrimary
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3973120  // str "%.0f|%@"
	add	x2, x2, #1184
	ldr	x0, [sp, #256]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4268032
	ldr	x1, [x8, #1080]
	ldr	x0, [sp, #264]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	ldr	x2, [sp, #256]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w21, #0, L1c110
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #336
	add	x3, sp, #608
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c0e8
	stp	x24, x23, [sp, #88]
	str	xzr, [sp, #144]
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	stp	x8, xzr, [sp, #232]
	adrp	x8, #3870720
	ldr	x8, [x8, #480]
	ldr	x8, [x8]
	str	x8, [sp, #192]
	adrp	x8, #3870720
	ldr	x8, [x8, #544]
	ldr	x8, [x8]
	str	x8, [sp, #152]
	fmov	d14, #-1.00000000
	adrp	x8, #2379776
	ldr	d15, [x8, #1624]
	nop
	ldr	d0, [x8, #1896]
	str	d0, [sp, #184]
	str	x20, [sp, #176]
L1b9bc:
	mov	x26, #0
	adrp	x8, #4227072
	ldr	x23, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #4222976
	ldr	x21, [x8, #2944]  // sel length
	adrp	x8, #4227072
	ldr	x8, [x8, #1672]  // sel regularExpressionWithPattern:options:error:
	str	x8, [sp, #112]
	adrp	x8, #4227072
	ldr	x8, [x8, #1680]  // sel firstMatchInString:options:range:
	str	x8, [sp, #128]
	adrp	x8, #4227072
	ldr	x25, [x8, #1608]  // sel font
	nop
	ldr	x9, [x8, #1624]
	adrp	x8, #4222976
	ldr	x8, [x8, #2800]  // sel objectForKey:
	stp	x8, x9, [sp, #216]
	adrp	x8, #4222976
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #200]
	adrp	x8, #4227072
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x8, [x8, #648]
	stp	x8, x9, [sp, #160]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
	adrp	x8, #4227072
	ldr	x22, [x8, #1616]  // sel pointSize
L1ba3c:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #232]
	cmp	x8, x9
	b.eq	L1ba58
	ldr	x0, [sp, #176]
	bl	imp_objc_enumerationMutation
L1ba58:
	ldr	x8, [sp, #344]
	ldr	x28, [x8, x26, lsl #3]
	mov	x0, x28
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x23
	ldr	x2, [sp, #264]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectGetMinX
	mov	v12.16b, v0.16b
	ldr	x0, [sp, #264]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	fmul	d0, d2, d15
	fcmp	d12, d0
	b.le	L1baf4
	mov	x0, x28
	bl	sub_1d830
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1bae4
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.ls	L1bc3c
L1bae4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1baf4:
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #216]
	ldr	x2, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4247552
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	fmov	d12, xzr
	cbz	w0, L1bba0
	mov	x0, x24
	ldr	x1, [sp, #168]
	ldr	x2, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
L1bba0:
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	fmov	d1, #20.00000000
	fmul	d1, d12, d1
	fmov	d2, #10.00000000
	fmul	d2, d13, d2
	fadd	d1, d1, d2
	ldr	d2, [sp, #184]
	fmul	d0, d0, d2
	fadd	d8, d1, d0
	mov	x0, x27
	bl	imp_objc_release
	fcmp	d8, d14
	b.le	L1bc24
	mov	x0, x28
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	v14.16b, v8.16b
	str	x20, [sp, #240]
L1bc24:
	mov	x0, x24
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x19, x26
	b.ne	L1ba3c
	b	L1bce8
L1bc3c:
	adrp	x8, #4284416
	ldr	x27, [x8, #3360]
	cbnz	x27, L1bc88
	adrp	x8, #4247552
	ldr	x0, [x8, #3128]
	ldr	x1, [sp, #112]
	adrp	x2, #3973120  // str "^(\\d{1,2}[:.]\\d{2}|\\d{1,2}[./-]\\d{1,2}([./-]\\d{2,4})?|\\d+\\s?(\u043c\u0438\u043d|\u0447|\u0434|\u0434\u043d|\u043d\u0435\u0434|\u043d|\u043c|\u0433|s|m|h|d|w|y)\\.?|\u0432\u0447\u0435\u0440\u0430|yesterday|\u0441\u0435\u0439\u0447\u0430\u0441|now|\u043f\u043d|\u0432\u0442|\u0441\u0440|\u0447\u0442|\u043f\u0442|\u0441\u0431|\u0432\u0441|mon|tue|wed|th"
	add	x2, x2, #1280
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x20, #4284416
	ldr	x8, [x20, #3360]
	str	x0, [x20, #3360]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x27, [x20, #3360]
L1bc88:
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x5, x0
	mov	x0, x27
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x20, L1baf4
	mov	x0, x28
	bl	imp_objc_retain
	ldr	x24, [sp, #144]
	str	x0, [sp, #144]
	b	L1bc24
L1bce8:
	add	x2, sp, #336
	add	x3, sp, #608
	ldr	x20, [sp, #176]
	mov	x0, x20
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b9bc
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #240]
	cbz	x8, L1c0fc
	adrp	x8, #4247552
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #88]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2379776
	ldr	d0, [x8, #1904]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #272
	add	x3, sp, #480
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1c098
	ldr	x8, [sp, #288]
	adrp	x9, #3870720
	ldr	x9, [x9, #528]
	ldr	x24, [x8]
	ldr	d8, [x9]
	adrp	x8, #3870720
	ldr	x8, [x8, #536]
	ldr	d9, [x8]
	adrp	x8, #2379776
	ldr	d14, [x8, #1920]
	nop
	ldr	d15, [x8, #1912]
	nop
	ldr	d10, [x8, #1928]
	fmov	d12, #-12.00000000
	fmov	d11, #16.00000000
L1bde4:
	mov	x20, #0
	adrp	x8, #4227072
	ldr	x22, [x8, #1608]  // sel font
	nop
	ldr	x23, [x8, #1616]
	nop
	ldr	x9, [x8, #1632]
	adrp	x8, #4222976
	ldr	x8, [x8, #3056]  // sel setFont:
	str	x8, [sp, #248]
	adrp	x8, #4227072
	ldr	x8, [x8, #1648]  // sel textColor
	stp	x8, x9, [sp, #208]
	adrp	x8, #4222976
	ldr	x9, [x8, #3096]  // sel accentBright
	adrp	x8, #4227072
	ldr	x8, [x8, #904]  // sel isEqual:
	stp	x8, x9, [sp, #192]
	adrp	x8, #4222976
	ldr	x8, [x8, #3072]  // sel setTextColor:
	str	x8, [sp, #232]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	adrp	x8, #4227072
	ldr	x8, [x8, #1640]  // sel monospacedDigitSystemFontOfSize:weight:
	str	x8, [sp, #176]
L1be4c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1be64
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1be64:
	ldr	x8, [sp, #280]
	ldr	x26, [x8, x20, lsl #3]
	ldr	x8, [sp, #240]
	cmp	x8, x26
	b.eq	L1bf98
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	ldr	x8, [sp, #144]
	cmp	x8, x26
	b.eq	L1c010
	mov	x0, x27
	bl	imp_objc_release
	fcmp	d13, d11
	b.hi	L1c070
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d1, #-14.00000000
	fadd	d0, d0, d1
	fabs	d13, d0
	mov	x0, x27
	bl	imp_objc_release
	fcmp	d13, d15
	b.le	L1bf30
	adrp	x8, #4247552
	ldr	x0, [x8, #3112]
	ldr	x1, [sp, #216]
	fmov	d0, #14.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	ldr	x1, [sp, #248]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1bf30:
	mov	x0, x26
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	ldr	x1, [sp, #192]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w21, #0, L1c070
	mov	x0, x26
	ldp	x2, x1, [sp, #224]
	bl	imp_objc_msgSend
	b	L1c070
L1bf98:
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	fadd	d0, d0, d14
	fabs	d13, d0
	mov	x0, x27
	bl	imp_objc_release
	fcmp	d13, d15
	b.le	L1c070
	adrp	x8, #4247552
	ldr	x0, [x8, #3112]
	ldr	x1, [sp, #216]
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	ldr	x1, [sp, #248]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1c070
L1c010:
	fadd	d0, d13, d12
	fabs	d13, d0
	mov	x0, x27
	bl	imp_objc_release
	fcmp	d13, d15
	b.le	L1c064
	adrp	x8, #4243456
	ldr	x0, [x8, #3112]
	ldr	x1, [sp, #176]
	fmov	d0, #12.00000000
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	ldr	x1, [sp, #248]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1c064:
	mov	x0, x26
	ldp	x2, x1, [sp, #224]
	bl	imp_objc_msgSend
L1c070:
	add	x20, x20, #1
	cmp	x25, x20
	b.ne	L1be4c
	add	x2, sp, #272
	add	x3, sp, #480
	mov	x0, x19
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bde4
L1c098:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4263936
	ldr	x19, [x8, #1080]
	adrp	x8, #4218880
	ldr	x1, [x8, #3992]  // sel copy
	ldr	x0, [sp, #256]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [sp, #264]
	mov	x1, x19
	mov	x2, x20
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x20, [sp, #184]
	b	L1c0f0
L1c0e8:
	str	xzr, [sp, #240]
	str	xzr, [sp, #144]
L1c0f0:
	mov	x0, x20
	bl	imp_objc_release
	b	L1c100
L1c0fc:
	str	xzr, [sp, #240]
L1c100:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
L1c110:
	ldr	x0, [sp, #256]
	bl	imp_objc_release
L1c118:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L1c128:
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	bl	imp_CACurrentMediaTime
	adrp	x8, #4280320
	ldr	d1, [x8, #3352]
	fsub	d1, d0, d1
	fmov	d13, #1.00000000
	fcmp	d1, d13
	b.le	L1d6e8
	str	d0, [x8, #3352]
	ldr	x0, [sp, #264]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x9, #4218880
	adrp	x8, #4218880
	cbz	x0, L1c1c4
	ldr	x20, [x9, #2928]
	ldr	x21, [x8, #2936]
	adrp	x8, #4222976
	ldr	x22, [x8, #1592]  // sel nextResponder
	adrp	x24, #4243456
L1c17c:
	ldr	x0, [x24, #3104]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c1c4
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x23
	cbnz	x23, L1c17c
L1c1c4:
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #4222976
	ldr	x19, [x8, #1600]  // sel parentViewController
	adrp	x8, #4218880
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x26, #4243456
	adrp	x27, #4243456
	str	x0, [sp, #80]
L1c1f0:
	str	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1c2d0
	mov	x22, x0
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x26, #3008]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	w0, L1c2c0
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x27, #3016]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w25, #0, L1c2d0
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x22
	b	L1c1f0
L1c2c0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1c2d0:
	adrp	x19, #4218880
	ldr	x0, [sp, #136]
	cbz	x0, L1c790
	bl	imp_objc_retain
	ldr	x1, [x19, #3176]
	str	x0, [sp, #256]
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	adrp	x8, #4263936
	ldr	x1, [x8, #1088]
	ldr	x0, [sp, #256]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	bl	sub_1d7a4
	cbz	w0, L1c778
	adrp	x8, #4222976
	ldr	x1, [x8, #1280]  // sel window
	ldr	x0, [sp, #248]
	str	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L1c778
	ldr	x0, [sp, #248]
	bl	imp_objc_retain
	str	x0, [sp, #240]
	adrp	x8, #3969024  // str "\u043d\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"
	add	x8, x8, #1376
	adrp	x9, #3969024  // str "\u043d\u043e\u0432\u044b\u0439 \u0447\u0430\u0442"
	add	x9, x9, #1408
	adrp	x10, #3969024  // str "\u043d\u0430\u043f\u0438\u0441\u0430\u0442\u044c"
	add	x10, x10, #1440
	str	x8, [sp, #608]
	str	x9, [sp, #616]
	adrp	x8, #3969024  // str "\u0441\u043e\u0437\u0434\u0430\u0442\u044c \u0447\u0430\u0442"
	add	x8, x8, #1472
	adrp	x9, #3969024  // str "new message"
	add	x9, x9, #1504
	str	x10, [sp, #624]
	str	x8, [sp, #632]
	adrp	x8, #3969024  // str "new chat"
	add	x8, x8, #1536
	adrp	x10, #3969024  // str "compose"
	add	x10, x10, #1568
	str	x9, [sp, #640]
	str	x8, [sp, #648]
	adrp	x8, #3969024  // str "\u043d\u043e\u0432\u0435 \u043f\u043e\u0432\u0456\u0434\u043e\u043c\u043b\u0435\u043d\u043d\u044f"
	add	x8, x8, #1600
	adrp	x9, #3969024  // str "\u043d\u043e\u0432\u0430\u0435 \u043f\u0430\u0432\u0435\u0434\u0430\u043c\u043b\u0435\u043d\u043d\u0435"
	add	x9, x9, #1632
	str	x10, [sp, #656]
	str	x8, [sp, #664]
	str	x9, [sp, #672]
	adrp	x8, #4243456
	ldr	x0, [x8, #2592]
	adrp	x8, #4218880
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #608
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	adrp	x8, #4243456
	ldr	x0, [x8, #2784]
	adrp	x8, #4222976
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	ldr	x2, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #240]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	mov	x8, #4639833516098453504
	fmov	d0, x8
	fmov	d1, xzr
	fcsel	d8, d1, d0, eq
	bl	imp_objc_release
	adrp	x8, #4218880
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x11, #4218880
	adrp	x9, #4222976
	adrp	x10, #4222976
	cbz	x0, L1c798
	mov	w19, #0
	adrp	x8, #4218880
	ldr	x24, [x8, #3560]  // sel firstObject
	adrp	x8, #4222976
	ldr	x27, [x8, #1032]  // sel removeObjectAtIndex:
	ldr	x28, [x9, #1464]
	nop
	ldr	x25, [x8, #1472]
	adrp	x8, #4218880
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #208]
	adrp	x8, #4222976
	ldr	x9, [x8, #1856]  // sel accessibilityLabel
	nop
	ldr	x12, [x8, #608]
	nop
	ldr	x8, [x8, #1864]
	stp	x8, x9, [sp, #152]
	ldr	x8, [x11, #3008]
	str	x8, [sp, #144]
	adrp	x8, #4222976
	ldr	x9, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #4218880
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	stp	x8, x9, [sp, #120]
	adrp	x8, #4222976
	adrp	x9, #2375680
	ldr	x10, [x10, #1304]
	stp	x10, x12, [sp, #176]
	ldr	d9, [x9, #1648]
	ldr	x8, [x8, #1504]
	str	x8, [sp, #168]
L1c4e4:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c74c
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.mi	L1c74c
	adrp	x8, #4243456
	ldr	x0, [x8, #3136]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c74c
	adrp	x8, #4243456
	ldr	x0, [x8, #3056]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cbz	w0, L1c71c
	mov	x0, x26
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x8, #3960832  // str ""
	add	x8, x8, #2368
	csel	x0, x8, x0, eq
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x8, #3960832  // str ""
	add	x8, x8, #2368
	csel	x0, x8, x0, eq
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #128]
	mov	x2, #0
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fcmp	d0, d8
	b.pl	L1c70c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #480]
	ldr	x0, [sp, #192]
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #480
	add	x3, sp, #736
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x25, [sp, #112]
	cbz	x0, L1c700
	ldr	x8, [sp, #496]
	ldr	x25, [x8]
	stp	x24, x23, [sp, #96]
	str	x27, [sp, #88]
	str	x28, [sp, #72]
L1c670:
	mov	x24, #0
	adrp	x8, #4222976
	ldr	x23, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1c684:
	ldr	x8, [sp, #496]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1c69c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1c69c:
	ldr	x8, [sp, #488]
	ldr	x27, [x8, x24, lsl #3]
	ldr	x0, [sp, #224]
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c7a0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1c7a0
	add	x24, x24, #1
	cmp	x28, x24
	b.ne	L1c684
	add	x2, sp, #480
	add	x3, sp, #736
	mov	x0, x21
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldp	x24, x23, [sp, #96]
	ldr	x27, [sp, #88]
	ldr	x28, [sp, #72]
	cbnz	x0, L1c670
L1c700:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x25, [sp, #112]
L1c70c:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
L1c71c:
	mov	x0, x26
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1c74c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x26, #0
	cmp	w19, #598
	b.hi	L1c7b8
	add	w19, w19, #1
	cbnz	x0, L1c4e4
	b	L1c7b8
L1c778:
	adrp	x8, #4218880
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #264]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1cffc
L1c790:
	ldr	x1, [x19, #3176]
	b	L1d01c
L1c798:
	mov	x26, #0
	b	L1c7b8
L1c7a0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
L1c7b8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	cbz	x26, L1cd40
	adrp	x8, #4243456
	ldr	x0, [x8, #2640]
	adrp	x8, #4218880
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x23, #4243456
	ldr	x8, [sp, #264]
	cbnz	x8, L1cb84
	adrp	x8, #4243456
	ldr	x0, [x8, #3136]
	adrp	x8, #4222976
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4218880
	ldr	x19, [x8, #2984]  // sel layer
	str	x0, [sp, #264]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3866624
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3866624
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4218880
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #64]  // sel titleLabel
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #3969024  // str "\u041d\u043e\u0432\u044b\u0439 \u0447\u0430\u0442"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	ldr	x0, [sp, #264]
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x21, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #4222976
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #18.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3969024  // str "square.and.pencil"
	add	x2, x2, #1344
	mov	x0, x21
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	ldr	x0, [sp, #264]
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4222976
	ldr	x1, [x8, #1696]  // sel setImageEdgeInsets:
	fmov	d1, #-6.00000000
	fmov	d3, #6.00000000
	fmov	d0, xzr
	fmov	d2, xzr
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	adrp	x8, #4222976
	ldr	x1, [x8, #1704]  // sel setContentEdgeInsets:
	fmov	d1, #26.00000000
	fmov	d3, #20.00000000
	fmov	d0, xzr
	fmov	d2, xzr
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	adrp	x0, #3969024  // str "\u041d\u043e\u0432\u044b\u0439 \u0447\u0430\u0442"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	ldr	x0, [sp, #264]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	adrp	x8, #4218880
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [sp, #264]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #2375680
	ldr	s0, [x8, #1960]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #8.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #3.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4243456
	ldr	x0, [x8, #3144]
	adrp	x8, #4222976
	ldr	x1, [x8, #1776]  // sel actionWithHandler:
	adrp	x2, #3866624
	add	x2, x2, #3904
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1784]  // sel addAction:forControlEvents:
	ldr	x0, [sp, #264]
	mov	x2, x19
	mov	w3, #64
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4263936
	ldr	x1, [x8, #1088]
	ldp	x0, x2, [sp, #256]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1cb84:
	adrp	x8, #4222976
	ldr	x1, [x8, #1792]  // sel setTarget:
	ldr	x0, [sp, #264]
	mov	x2, x26
	bl	imp_objc_msgSend
	str	xzr, [sp, #736]
	adrp	x8, #4218880
	ldr	x19, [x8, #3112]  // sel bg
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4222976
	ldr	x20, [x8, #1800]  // sel getWhite:alpha:
	add	x2, sp, #736
	mov	x1, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	d0, [sp, #736]
	fmov	d1, #0.50000000
	fcmp	d0, d1
	cset	w24, mi
	adrp	x8, #4222976
	ldr	x19, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #608
	add	x3, sp, #480
	add	x4, sp, #400
	mov	x0, x21
	mov	x1, x19
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #4218880
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #336
	add	x3, sp, #272
	add	x4, sp, #472
	mov	x1, x19
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #2375680
	add	x8, x8, #1968
	ldr	d8, [x8, w24, uxtw #3]
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	ldr	d0, [sp, #608]
	ldr	d1, [sp, #336]
	fsub	d1, d1, d0
	fmul	d1, d8, d1
	fadd	d0, d0, d1
	ldp	d3, d1, [sp, #472]
	ldr	d2, [sp, #272]
	fsub	d2, d2, d1
	fmul	d2, d8, d2
	fadd	d1, d1, d2
	ldr	d2, [sp, #400]
	fsub	d3, d3, d2
	fmul	d3, d8, d3
	fadd	d2, d2, d3
	adrp	x8, #4222976
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	str	xzr, [sp, #464]
	add	x2, sp, #464
	mov	x0, x19
	mov	x1, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	ldr	d0, [sp, #464]
	ldr	x0, [x23, #2696]
	adrp	x8, #2375680
	ldr	d1, [x8, #1624]
	fcmp	d0, d1
	b.le	L1cd58
	adrp	x8, #4222976
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2375680
	ldr	d0, [x8, #1712]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	b	L1cd64
L1cd40:
	adrp	x8, #4218880
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #264]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1cff4
L1cd58:
	adrp	x8, #4222976
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
L1cd64:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #264]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4222976
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	ldr	x0, [sp, #264]
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #4218880
	ldr	x1, [x8, #3104]  // sel setTintColor:
	ldr	x0, [sp, #264]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #4222976
	ldr	x1, [x8, #1408]  // sel superview
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	ldr	x8, [sp, #240]
	cmp	x21, x8
	b.eq	L1cdf0
	adrp	x8, #4218880
	ldr	x1, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #240]
	ldr	x2, [sp, #264]
	bl	imp_objc_msgSend
L1cdf0:
	adrp	x8, #4218880
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #264]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4222976
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	adrp	x8, #2375680
	ldr	d0, [x8, #1936]
	mov	x8, #4633078116657397760
	fmov	d1, x8
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4218880
	ldr	x22, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #240]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	adrp	x8, #4222976
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	ldr	x0, [sp, #240]
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	adrp	x8, #4222976
	ldr	x1, [x8, #1832]  // sel tabBarController
	ldr	x0, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1840]  // sel tabBar
	bl	imp_objc_msgSend
	fsub	d0, d9, d10
	fmov	d11, #-16.00000000
	fadd	d9, d0, d11
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L1cf00
	adrp	x8, #4222976
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1cf00
	mov	x0, x21
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L1cf00
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4222976
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x21
	ldr	x2, [sp, #240]
	bl	imp_objc_msgSend
	fadd	d0, d1, d11
	fcmp	d9, d0
	fcsel	d9, d9, d0, mi
L1cf00:
	ldr	x0, [sp, #240]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	adrp	x8, #4222976
	ldr	x1, [x8, #160]  // sel frame
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x8, #-4590293920197378048
	fmov	d4, x8
	fadd	d9, d9, d4
	fadd	d4, d10, d11
	fsub	d11, d4, d8
	mov	x8, #4633078116657397760
	fmov	d10, x8
	mov	v4.16b, v11.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v8.16b
	mov	v7.16b, v10.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L1cf74
	adrp	x8, #4218880
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #264]
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
L1cf74:
	adrp	x8, #4222976
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4222976
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #264]
	cmp	x23, x8
	b.eq	L1cfd4
	adrp	x8, #4222976
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	ldr	x0, [sp, #240]
	ldr	x2, [sp, #264]
	bl	imp_objc_msgSend
L1cfd4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1cff4:
	mov	x0, x26
	bl	imp_objc_release
L1cffc:
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #232]
L1d01c:
	mov	x22, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x19, [x8, #1280]  // sel window
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L1d6d8
	ldr	x0, [sp, #136]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4239360
	ldr	x0, [x8, #2784]
	adrp	x8, #4218880
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x1, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4214784
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	str	x1, [sp, #264]
	bl	imp_objc_msgSend
	cbz	x0, L1d6c0
	mov	w19, #0
	adrp	x8, #4214784
	ldr	x9, [x8, #3560]  // sel firstObject
	adrp	x8, #4218880
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x9, [sp, #248]
	adrp	x8, #4218880
	ldr	x22, [x8, #1464]  // sel isHidden
	adrp	x8, #4214784
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #232]
	adrp	x8, #4218880
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #224]
	adrp	x8, #4218880
	fmov	d0, #0.50000000
	fmul	d0, d8, d0
	str	d0, [sp, #56]
	adrp	x9, #4218880
	adrp	x10, #4214784
	adrp	x11, #4218880
	adrp	x12, #4218880
	ldr	x8, [x8, #168]
	str	x8, [sp, #64]
	adrp	x8, #2371584
	ldr	x9, [x9, #1872]
	str	x9, [sp, #48]
	ldr	x13, [x10, #2776]
	ldr	x9, [x11, #1304]
	str	x9, [sp, #104]
	ldr	x9, [x12, #1504]
	stp	x13, x9, [sp, #88]
	ldr	d0, [x8, #1944]
	str	d0, [sp, #72]
	fmov	d14, #9.00000000
	fmov	d15, #4.00000000
	nop
	ldr	d12, [x8, #1952]
L1d18c:
	mov	x0, x21
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	mov	x0, x21
	ldr	x1, [sp, #248]
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #120]
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1d69c
	adrp	x8, #4239360
	ldr	x0, [x8, #2688]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	w0, L1d66c
	ldr	x0, [sp, #120]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #224]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x23, [sp, #112]
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d3, d0
	b.lt	L1d664
	ldr	x0, [sp, #112]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	d0, [sp, #72]
	fcmp	d3, d0
	b.hi	L1d664
	ldr	x23, [sp, #112]
	mov	x0, x23
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	str	d0, [sp, #216]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d0, d2, d13
	ldr	d1, [sp, #216]
	fcmp	d1, d0
	b.le	L1d664
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinY
	ldr	d1, [sp, #56]
	fcmp	d0, d1
	b.pl	L1d664
	movi	v0.16b, #0
	stp	q0, q0, [sp, #640]
	stp	q0, q0, [sp, #608]
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #608
	add	x3, sp, #736
	str	x0, [sp, #128]
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x22, [sp, #16]
	str	w19, [sp, #28]
	stp	x21, x20, [sp, #32]
	cbz	x0, L1d648
	ldr	x8, [sp, #624]
	ldr	x8, [x8]
	str	x8, [sp, #144]
L1d2f8:
	mov	x21, #0
	adrp	x8, #4214784
	ldr	x9, [x8, #2968]  // sel contentView
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #160]
L1d310:
	ldr	x8, [sp, #624]
	ldr	x8, [x8]
	ldr	x9, [sp, #144]
	cmp	x8, x9
	b.eq	L1d32c
	ldr	x0, [sp, #128]
	bl	imp_objc_enumerationMutation
L1d32c:
	ldr	x8, [sp, #616]
	ldr	x23, [x8, x21, lsl #3]
	adrp	x8, #4239360
	ldr	x19, [x8, #2784]
	mov	x0, x23
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	str	x21, [sp, #200]
	cbz	x0, L1d610
	mov	w25, #0
	adrp	x8, #4218880
	ldr	x20, [x8, #1304]  // sel subviews
	nop
	ldr	x28, [x8, #1504]
	nop
	ldr	x9, [x8, #1608]
	nop
	ldr	x8, [x8, #1616]
	stp	x8, x9, [sp, #208]
	adrp	x8, #4218880
	ldr	x9, [x8, #1880]  // sel fontWithSize:
	adrp	x8, #4214784
	ldr	x8, [x8, #3056]  // sel setFont:
	stp	x8, x9, [sp, #184]
	adrp	x8, #4214784
	ldr	x8, [x8, #2712]  // sel log:
	str	x8, [sp, #176]
L1d3d4:
	mov	x0, x22
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	ldr	x1, [sp, #248]
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4239360
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	w0, L1d5ac
	mov	x0, x26
	bl	imp_objc_retain
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #224]
	mov	x2, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fsub	d11, d8, d3
	fcmp	d11, d13
	b.le	L1d5d4
	mov	x0, x27
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	fcmp	d0, d14
	b.le	L1d604
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	fadd	d9, d11, d15
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, d9
	b.le	L1d5d4
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x27
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	fsub	d0, d8, d11
	fdiv	d0, d0, d9
	fmul	d0, d0, d10
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fmul	d0, d0, d1
	frintm	d0, d0
	fdiv	d0, d0, d1
	fmaxnm	d0, d0, d14
	fadd	d8, d0, d12
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #192]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	ldr	x1, [sp, #184]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x10, #4276224
	ldr	w8, [x10, #3368]
	add	w9, w8, #1
	str	w9, [x10, #3368]
	cmp	w8, #2
	b.gt	L1d5d4
	adrp	x8, #4239360
	ldr	x0, [x8, #2560]
	stp	d11, d8, [sp]
	ldr	x1, [sp, #176]
	adrp	x2, #3964928  // str "inbox: a story name ran %.0f pt past its cell, font %.1f"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	b	L1d5d4
L1d5ac:
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	mov	x1, x28
	mov	x2, x27
	bl	imp_objc_msgSend
L1d5d4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	cmp	w25, #58
	b.hi	L1d610
	add	w25, w25, #1
	cbnz	x0, L1d3d4
	b	L1d610
L1d604:
	mov	x0, x19
	bl	imp_objc_release
	b	L1d5d4
L1d610:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x21, [sp, #200]
	add	x21, x21, #1
	ldr	x8, [sp, #160]
	cmp	x21, x8
	b.ne	L1d310
	add	x2, sp, #608
	add	x3, sp, #736
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1d2f8
L1d648:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldp	x21, x20, [sp, #32]
	ldr	w19, [sp, #28]
	ldr	x22, [sp, #16]
	ldr	x23, [sp, #112]
	b	L1d694
L1d664:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
L1d66c:
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	ldr	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
L1d694:
	mov	x0, x23
	bl	imp_objc_release
L1d69c:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	cmp	w19, #2498
	b.hi	L1d6c0
	add	w19, w19, #1
	cbnz	x0, L1d18c
L1d6c0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1d6d8:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L1d6e8:
	ldur	x8, [x29, #-160]
	adrp	x9, #3862528
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d730
	add	sp, sp, #880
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
L1d730:
	bl	imp___stack_chk_fail
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
	b	L1d77c
L1d77c:
	cmp	w1, #1
	b.ne	L1d79c
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1d6e8
L1d79c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d7a4   
sub_1d7a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4239360
	ldr	x0, [x8, #2568]
	adrp	x8, #4214784
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3964928  // str "inbox.m3"
	add	x2, x2, #1216
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L1d814
	adrp	x8, #4218880
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L1d818
L1d814:
	mov	w20, #1
L1d818:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1d830   
sub_1d830:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4239360
	ldr	x0, [x8, #2656]
	adrp	x8, #4214784
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4214784
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1d8b0
	adrp	x8, #4214784
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1d93c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L1d978
L1d8b0:
	adrp	x8, #4218880
	ldr	x2, [x8, #1656]  // sel attributedText
	adrp	x8, #4214784
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1d98c
	adrp	x8, #4218880
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3964928  // str "attributedText"
	add	x2, x2, #1248
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4239360
	ldr	x0, [x8, #3120]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1d984
	adrp	x8, #4218880
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	b	L1d97c
L1d93c:
	adrp	x8, #4218880
	ldr	x1, [x8, #1656]  // sel attributedText
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L1d978:
	mov	x0, x20
L1d97c:
	bl	imp_objc_release
	b	L1d9f8
L1d984:
	mov	x0, x23
	bl	imp_objc_release
L1d98c:
	adrp	x8, #4214784
	ldr	x2, [x8, #3600]  // sel text
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1d9f4
	adrp	x8, #4218880
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3960832  // str "text"
	add	x2, x2, #1984
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4239360
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1d9f8
	mov	x0, x22
	bl	imp_objc_release
L1d9f4:
	mov	x22, #0
L1d9f8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1da18   
sub_1da18:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, x1
	adrp	x8, #4218880
	ldr	x1, [x8, #1744]  // sel sender
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4239360
	ldr	x0, [x8, #3152]
	adrp	x8, #4214784
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4218880
	ldr	x1, [x8, #1760]  // sel target
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4218880
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	w2, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1dab0   
sub_1dab0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L1db88
	adrp	x0, #3280896
	add	x0, x0, #1901
	bl	imp_objc_getClass
	cbz	x0, L1db88
	mov	x21, x0
	adrp	x8, #4218880
	ldr	x19, [x8, #1888]  // sel follow:isForceOnlyOneRequestInAir:completion:
	mov	x1, x19
	bl	imp_class_getClassMethod
	mov	x22, x0
	adrp	x8, #4218880
	ldr	x20, [x8, #1896]  // sel unfollow:isForceOnlyOneRequestInAir:completion:
	mov	x0, x21
	mov	x1, x20
	bl	imp_class_getClassMethod
	cmp	x22, #0
	ccmp	x0, #0, #4, ne
	b.eq	L1db88
	mov	x21, x0
	mov	x0, x22
	bl	imp_method_getNumberOfArguments
	cmp	w0, #5
	b.ne	L1db88
	mov	x0, x21
	bl	imp_method_getNumberOfArguments
	cmp	w0, #5
	b.ne	L1db88
	adrp	x0, #3280896
	add	x0, x0, #1901
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x21, x0
	adr	x2, #80
	nop
	adrp	x3, #4276224
	add	x3, x3, #3376
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adr	x2, #336
	nop
	adrp	x3, #4276224
	add	x3, x3, #3384
	mov	x0, x21
	mov	x1, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx
L1db88:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1db98   
sub_1db98:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x3
	mov	x22, x2
	mov	x20, x1
	mov	x21, x0
	mov	x0, x4
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_1dee8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4239360
	ldr	x25, [x8, #2560]
	adrp	x8, #4214784
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x0, [sp]
	adrp	x2, #3964928  // str "follow: follow %@ sent (%@)"
	add	x2, x2, #1696
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x26, [x8, #3376]
	adrp	x1, #3964928  // str "follow"
	add	x1, x1, #1728
	mov	x0, x24
	mov	x2, x23
	bl	sub_1e11c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	mov	x4, x25
	blr	x26
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function 1dcb0   
sub_1dcb0:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x27, x3
	mov	x19, x2
	mov	x28, x1
	str	x0, [sp, #40]
	mov	x0, x4
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_1dee8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4239360
	ldr	x26, [x8, #2560]
	adrp	x21, #4239360
	ldr	x0, [x21, #2968]
	adrp	x8, #4218880
	ldr	x19, [x8, #592]  // sel callStackSymbols
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ls	L1de40
	ldr	x0, [x21, #2968]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	w27, [sp, #36]
	mov	x27, x0
	adrp	x8, #4214784
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x28, [sp, #24]
	mov	x28, x0
	ldr	x0, [x21, #2968]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x21, #40
	mov	w8, #40
	csel	x2, x21, x8, lo
	adrp	x8, #4218880
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x0, [sp]
	adrp	x2, #3964928  // str "follow: unfollow %@ sent (%@)"
	add	x2, x2, #2208
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldr	x28, [sp, #24]
	bl	imp_objc_release
	mov	x0, x27
	ldr	w27, [sp, #36]
	bl	imp_objc_release
	b	L1de64
L1de40:
	adrp	x8, #4214784
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #3956736  // str ""
	add	x8, x8, #2368
	stp	x23, x8, [sp]
	adrp	x2, #3964928  // str "follow: unfollow %@ sent (%@)"
	add	x2, x2, #2208
	mov	x0, x26
	bl	imp_objc_msgSend
L1de64:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4276224
	ldr	x20, [x8, #3384]
	adrp	x1, #3964928  // str "unfollow"
	add	x1, x1, #2240
	mov	x0, x24
	mov	x2, x23
	bl	sub_1e11c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	mov	x1, x28
	mov	x2, x22
	mov	x3, x27
	mov	x4, x19
	blr	x20
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release

// @function 1dee8   
sub_1dee8:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #3862528
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1e0c4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3964928  // str "userID"
	add	x8, x8, #1760
	adrp	x9, #3960832  // str "uid"
	add	x9, x9, #2048
	stp	x8, x9, [sp, #64]
	adrp	x8, #3964928  // str "toUserID"
	add	x8, x8, #1792
	adrp	x9, #3964928  // str "secUserID"
	add	x9, x9, #1824
	stp	x8, x9, [sp, #80]
	adrp	x8, #4239360
	ldr	x0, [x8, #2592]
	adrp	x8, #4214784
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4214784
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #96
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e07c
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #4214784
	adrp	x9, #4218880
	adrp	x10, #4218880
L1dfb4:
	mov	x28, #0
	ldr	x22, [x8, #2832]
	ldr	x23, [x9, #1664]
	ldr	x24, [x10, #1904]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1dfcc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1dfe4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1dfe4:
	ldr	x8, [sp, #8]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1e048
	mov	x0, x19
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1e048
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L1e0a8
	b	L1e038
L1e038:
	cmp	w1, #1
	b.ne	L1e114
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1e048:
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L1dfcc
	mov	x2, sp
	add	x3, sp, #96
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #4210688
	adrp	x9, #4214784
	adrp	x10, #4214784
	cbnz	x0, L1dfb4
L1e07c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4210688
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L1e0cc
L1e0a8:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L1e0cc
L1e0c4:
	adrp	x21, #3956736  // str "?"
	add	x21, x21, #1152
L1e0cc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3858432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e110
	mov	x0, x21
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L1e110:
	bl	imp___stack_chk_fail
L1e114:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1e11c   
sub_1e11c:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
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
	cbz	x19, L1e1bc
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	ldr	w8, [x0, #8]
	tbz	w8, #30, L1e1d4
	ldr	x9, [x23, #24]
	lsr	x8, x8, #21
	and	x8, x8, #0x10
	add	x8, x9, x8
	ldr	x2, [x8, #16]
	cbz	x2, L1e1d4
	adrp	x8, #4235264
	ldr	x0, [x8, #3160]
	adrp	x8, #4214784
	ldr	x1, [x8, #1928]  // sel signatureWithObjCTypes:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L1e1d8
L1e1bc:
	mov	x23, #0
	b	L1e37c
	cmp	w1, #1
	b.ne	L1e3bc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1e1d4:
	mov	x22, #0
L1e1d8:
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L1e1fc
	adrp	x8, #4214784
	ldr	x1, [x8, #1912]  // sel numberOfArguments
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.ls	L1e20c
L1e1fc:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	b	L1e374
L1e20c:
	mov	x24, x0
	cmp	x0, #2
	b.lo	L1e2c0
	adrp	x8, #4214784
	ldr	x26, [x8, #1920]  // sel getArgumentTypeAtIndex:
	mov	w27, #1
	adrp	x28, #3276800
	add	x28, x28, #1989
L1e22c:
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	ldrsb	w1, [x0]
	mov	x0, x28
	mov	w2, #17
	bl	imp_memchr
	cbz	x0, L1e1fc
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	L1e22c
	str	x20, [sp, #8]
	cmp	x24, #2
	b.lo	L1e2c4
	mov	w28, #0
	adrp	x8, #4214784
	ldr	x26, [x8, #1920]  // sel getArgumentTypeAtIndex:
	mov	w20, #1
	mov	w27, #1
L1e284:
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	ldrb	w8, [x0]
	sub	w9, w27, #1
	lsl	w9, w20, w9
	cmp	w8, #64
	csel	w8, w9, wzr, eq
	orr	w28, w8, w28
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	L1e284
	b	L1e2c8
L1e2c0:
	str	x20, [sp, #8]
L1e2c4:
	mov	w28, #0
L1e2c8:
	mov	x0, x23
	bl	imp_objc_retainBlock
	mov	x23, x0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #3858432
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #2367488
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #208
	nop
	adrp	x9, #3858432
	add	x9, x9, #3936
	stp	x8, x9, [sp, #32]
	str	x24, [sp, #72]
	str	w28, [sp, #88]
	ldr	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x21
	bl	imp_objc_retain
	str	d8, [sp, #80]
	stp	x0, x23, [sp, #56]
	adrp	x8, #4210688
	ldr	x24, [x8, #3992]  // sel copy
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	add	x0, sp, #16
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1e374:
	mov	x0, x22
	bl	imp_objc_release
L1e37c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	b	imp_objc_autoreleaseReturnValue
L1e3bc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1e3c4   
sub_1e3c4:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #480
	mov	x24, x0
	adrp	x8, #3858432
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	stp	x1, x2, [sp, #40]
	stp	x1, x2, [sp, #264]
	str	x3, [sp, #56]
	str	x3, [sp, #280]
	adrp	x8, #4235264
	ldr	x0, [x8, #2784]
	adrp	x8, #4210688
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x8, #0
	adrp	x9, #4210688
	ldr	x19, [x9, #2928]  // sel class
	adrp	x9, #4214784
	ldr	x26, [x9, #1936]  // sel stringWithString:
	adrp	x9, #4210688
	adrp	x10, #4210688
	ldr	x27, [x9, #2936]
	nop
	adrp	x11, #4214784
	ldr	x13, [x10, #2768]
	adrp	x10, #4214784
	adrp	x12, #4214784
	ldr	x9, [x9, #2776]
	str	x9, [sp, #176]
	adrp	x9, #4214784
	adrp	x14, #4214784
	ldr	x11, [x11, #1904]
	stp	x11, x13, [sp, #64]
	adrp	x11, #4210688
	adrp	x13, #4214784
	ldr	x15, [x10, #1944]
	ldr	x10, [x12, #1952]
	stp	x10, x15, [sp, #136]
	add	x23, sp, #264
	ldr	x10, [x9, #808]
	ldr	x9, [x14, #424]
	stp	x9, x10, [sp, #120]
	ldr	x10, [x11, #3936]
	ldr	x9, [x13, #352]
	stp	x9, x10, [sp, #152]
	stp	x0, x24, [sp, #104]
	stp	x26, x19, [sp, #88]
	str	x27, [sp, #80]
L1e4b4:
	add	x21, x8, #1
	ldrsw	x9, [x24, #56]
	cmp	x21, x9
	b.ge	L1e828
	ldr	w9, [x24, #72]
	lsr	w9, w9, w8
	tbz	w9, #0, L1e5d0
	str	x21, [sp, #168]
	ldr	x0, [x23, x8, lsl #3]
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, L1e604
	adrp	x8, #4235264
	ldr	x20, [x8, #2880]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4235264
	ldr	x0, [x8, #3168]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1e610
	mov	x0, x21
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x22, x0, [sp, #8]
	str	x20, [sp]
	mov	x0, x28
	ldr	x1, [sp, #120]
	adrp	x2, #3960832  // str " %@ %ld %@"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
	mov	x0, x23
	add	x23, sp, #264
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_retain
	mov	x20, x0
	b	L1e7f0
L1e5d0:
	adrp	x9, #4235264
	ldr	x0, [x9, #2632]
	lsl	x8, x8, #3
	ldrb	w8, [x23, x8]
	str	x8, [sp]
	ldr	x1, [sp, #152]
	adrp	x2, #3956736  // str "%ld"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1e804
L1e604:
	adrp	x20, #3960832  // str "nil"
	add	x20, x20, #1920
	b	L1e7f8
L1e610:
	str	x28, [sp, #184]
	adrp	x8, #4235264
	ldr	x0, [x8, #2576]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1e658
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x28, [sp, #184]
	b	L1e7f0
L1e658:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #3960832  // str "statusCode"
	add	x9, x8, #1984
	nop
	add	x8, x8, #2016
	stp	x9, x8, [sp, #288]
	adrp	x8, #3960832  // str "statusMsg"
	add	x9, x8, #2048
	nop
	add	x8, x8, #2080
	stp	x9, x8, [sp, #304]
	adrp	x8, #3960832  // str "followStatus"
	add	x9, x8, #2112
	nop
	add	x8, x8, #2144
	stp	x9, x8, [sp, #320]
	adrp	x8, #4235264
	ldr	x0, [x8, #2592]
	add	x2, sp, #288
	ldr	x1, [sp, #72]
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #192
	sub	x3, x29, #240
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1e7c8
	ldr	x8, [sp, #208]
	ldr	x28, [x8]
L1e6e4:
	mov	x19, #0
	adrp	x8, #4210688
	ldr	x26, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #4214784
	ldr	x24, [x8, #1664]  // sel valueForKey:
	nop
	ldr	x23, [x8, #424]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1e708:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1e720
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1e720:
	ldr	x8, [sp, #200]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L1e784
	mov	x0, x21
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1e77c
	stp	x27, x22, [sp]
	ldr	x0, [sp, #184]
	mov	x1, x23
	adrp	x2, #3960832  // str " %@=%@"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
L1e77c:
	mov	x0, x22
	bl	imp_objc_release
L1e784:
	add	x19, x19, #1
	cmp	x25, x19
	b.ne	L1e708
	b	L1e7ac
	b	L1e798
L1e798:
	cmp	w1, #1
	b.ne	L1e8ec
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1e784
L1e7ac:
	add	x2, sp, #192
	sub	x3, x29, #240
	mov	x0, x20
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1e6e4
L1e7c8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x28, [sp, #184]
	mov	x0, x28
	bl	imp_objc_retain
	mov	x20, x0
	ldp	x25, x24, [sp, #104]
	ldp	x26, x19, [sp, #88]
	ldr	x27, [sp, #80]
	add	x23, sp, #264
L1e7f0:
	mov	x0, x28
	bl	imp_objc_release
L1e7f8:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [sp, #168]
L1e804:
	mov	x0, x25
	ldr	x1, [sp, #160]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x8, x21
	cmp	x21, #3
	b.ne	L1e4b4
L1e828:
	adrp	x8, #4235264
	ldr	x19, [x8, #2560]
	ldp	x21, x22, [x24, #32]
	bl	imp_CACurrentMediaTime
	ldr	d1, [x24, #64]
	fsub	d8, d0, d1
	adrp	x8, #4210688
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3960832  // str " | "
	add	x2, x2, #1888
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp, #24]
	str	d8, [sp, #16]
	stp	x21, x22, [sp]
	adrp	x2, #3960832  // str "follow: %@ %@ answered in %.1f s: %@"
	add	x2, x2, #1856
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #48]
	ldr	x8, [x0, #16]
	ldp	x1, x2, [sp, #40]
	ldr	x3, [sp, #56]
	blr	x8
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3858432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1e8e8
	add	sp, sp, #480
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1e8e8:
	bl	imp___stack_chk_fail
L1e8ec:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1e8f4   
sub_1e8f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #3960832  // str "particles"
	add	x0, x0, #2272
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #3960832  // str "own.png"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1e950   
sub_1e950:
	sub	sp, sp, #160
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4214784
	ldr	x20, [x8, #696]  // sel size
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L1ebe0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d1, #0.0
	b.eq	L1ebe0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #4214784
	ldr	x21, [x8, #1968]  // sel scale
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d9, d8, d0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d8, d0
	fcmp	d9, d0
	fcsel	d0, d0, d9, mi
	mov	x8, #4636455816377925632
	fmov	d1, x8
	fdiv	d0, d1, d0
	fmov	d10, #1.00000000
	fmin	d11, d0, d10
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d8, d0
	fmul	d0, d0, d11
	frinta	d8, d0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d9, d0
	fmul	d0, d0, d11
	frinta	d9, d0
	adrp	x8, #4235264
	ldr	x20, [x8, #2936]
	nop
	ldr	x0, [x8, #3176]
	adrp	x8, #4214784
	ldr	x1, [x8, #1976]  // sel traitCollectionWithDisplayScale:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #1984]  // sel formatForTraitCollection:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4235264
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #4214784
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3858432
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #2367488
	ldr	d0, [x8, #1776]
	str	d0, [sp, #16]
	adr	x8, #260
	nop
	adrp	x9, #3858432
	add	x9, x9, #3984
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	stp	d8, d9, [sp, #48]
	adrp	x8, #4214784
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #8
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3960832  // str "particles"
	add	x0, x0, #2272
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #3960832  // str "own.png"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x22
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1ebe0:
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #160
	b	imp_objc_release

// @function 1ec04   
sub_1ec04:
	ldr	x8, [x0, #32]
	ldp	d2, d3, [x0, #40]
	adrp	x9, #4214784
	ldr	x1, [x9, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x8
	b	imp_objc_msgSend

// @function 1ec24   
sub_1ec24:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4235264
	ldr	x0, [x8, #2776]
	adrp	x8, #4210688
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3960832  // str "particles"
	add	x0, x0, #2272
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	adrp	x2, #3960832  // str "own.png"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4214784
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4214784
	ldr	x1, [x8, #2008]  // sel fileExistsAtPath:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1f544   
sub_1f544:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	adrp	x8, #4231168
	ldr	x19, [x8, #2568]
	adrp	x8, #4206592
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4206592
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
	adrp	x8, #4210688
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #4206592
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	fmov	d9, #1.00000000
	mov	v0.16b, v9.16b
	cbz	w0, L1f5ec
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
L1f5ec:
	fmov	d1, #3.00000000
	fcmp	d0, d1
	fccmp	d0, d8, #8, ls
	fcsel	d8, d9, d0, lt
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 1f6e4   
sub_1f6e4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	sub_3df60
	tbz	w0, #0, L1f724
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1f724:
	adrp	x0, #3272704
	add	x0, x0, #2249
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #4210688
	ldr	x20, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #484
	nop
	adrp	x3, #4268032
	add	x3, x3, #3392
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #4210688
	ldr	x21, [x8, #2120]  // sel viewWillDisappear:
	adr	x2, #520
	nop
	adrp	x3, #4268032
	add	x3, x3, #3400
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #3272704
	add	x0, x0, #2278
	bl	imp_objc_getClass
	mov	x19, x0
	adr	x2, #540
	nop
	adrp	x3, #4268032
	add	x3, x3, #3408
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #584
	nop
	adrp	x3, #4268032
	add	x3, x3, #3416
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #3272704
	add	x0, x0, #2308
	bl	imp_objc_getClass
	mov	x19, x0
	adr	x2, #604
	nop
	adrp	x3, #4268032
	add	x3, x3, #3424
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #668
	nop
	adrp	x3, #4268032
	add	x3, x3, #3432
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x26, #4231168
	ldr	x0, [x26, #2616]
	adrp	x8, #4206592
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3854336
	ldr	x8, [x8, #384]
	ldr	x21, [x8]
	adrp	x27, #4231168
	ldr	x0, [x27, #2984]
	adrp	x8, #4210688
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4206592
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x25, #3854336
	add	x25, x25, #4016
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	mov	x3, #0
	mov	x4, x23
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x26, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3919872
	nop
	ldr	x20, [x8, #160]
	ldr	x0, [x27, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 1f920   
sub_1f920:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #3392]
	blr	x8
	mov	x0, x19
	mov	w1, #0
	bl	sub_20800
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f964   
sub_1f964:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #3400]
	blr	x8
	mov	x0, x19
	bl	sub_20ac8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f9a4   
sub_1f9a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #3408]
	blr	x8
	mov	x0, x19
	mov	w1, #0
	bl	sub_20800
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1f9e8   
sub_1f9e8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #3416]
	blr	x8
	mov	x0, x19
	bl	sub_20ac8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1fa28   
sub_1fa28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #3424]
	blr	x8
	mov	x0, x19
	bl	sub_20b40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #1
	bl	sub_20800
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1fa80   
sub_1fa80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4268032
	ldr	x8, [x8, #3432]
	blr	x8
	mov	x0, x19
	bl	sub_20b40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20ac8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1fad4   
sub_1fad4:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #528
	mov	x0, x1
	adrp	x8, #3854336
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	str	x0, [sp, #16]
	adrp	x23, #4231168
	ldr	x0, [x23, #2568]
	adrp	x8, #4206592
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4206592
	ldr	x20, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3956736  // str "particles.kind"
	add	x2, x2, #2400
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #5
	csel	x8, x22, xzr, lo
	cmp	x8, #0
	b.le	L1fed4
	str	x8, [sp, #8]
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3956736  // str "particles.where"
	add	x2, x2, #2432
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #4268032
	add	x0, x0, #3440
	bl	imp_objc_loadWeakRetained
	cmp	x19, #3
	b.ne	L1fee0
	str	x0, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	adrp	x8, #4231168
	ldr	x0, [x8, #2992]
	adrp	x8, #4210688
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4206592
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	sub	x3, x29, #256
	mov	x0, x21
	str	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1fef4
	str	xzr, [sp, #120]
	ldr	x8, [sp, #208]
	ldr	x22, [x8]
	adrp	x8, #3854336
	ldr	x8, [x8, #720]
	ldr	d11, [x8]
	adrp	x20, #4231168
	stp	x22, x21, [sp, #32]
L1fc50:
	mov	x23, #0
	adrp	x8, #4206592
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #112]
	adrp	x8, #4206592
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #4210688
	ldr	x25, [x8, #1520]  // sel activationState
	nop
	ldr	x8, [x8, #960]
	stp	x24, x8, [sp, #64]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	stp	x26, x25, [sp, #48]
L1fc88:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1fca0
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1fca0:
	ldr	x8, [sp, #200]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x20, #3000]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1fea8
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	cbnz	x0, L1fea8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	mov	x0, x19
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #128
	add	x3, sp, #256
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #80]
	cbz	x0, L1fe8c
	ldr	x8, [sp, #144]
	ldr	x26, [x8]
L1fd20:
	mov	x24, #0
	adrp	x8, #4210688
	ldr	x21, [x8, #1464]  // sel isHidden
	nop
	ldr	x19, [x8, #1432]
	nop
	ldr	x23, [x8, #520]
	nop
	ldr	x9, [x8, #968]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	adrp	x8, #4206592
	ldr	x8, [x8, #3008]  // sel bounds
	stp	x8, x9, [sp, #96]
L1fd58:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1fd70
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1fd70:
	ldr	x8, [sp, #136]
	ldr	x27, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fe64
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d0, d11
	b.ne	L1fe64
	mov	x0, x27
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	adrp	x2, #3956736  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w22, #0, L1fe64
	ldr	x8, [sp, #120]
	cbz	x8, L1fe3c
	mov	x0, x27
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fe3c
	mov	x0, x27
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x27
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	fmul	d0, d8, d9
	fmul	d1, d10, d3
	fcmp	d0, d1
	b.le	L1fe54
L1fe3c:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	str	x22, [sp, #120]
L1fe54:
	mov	x0, x27
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1fe8c
L1fe64:
	add	x24, x24, #1
	cmp	x28, x24
	b.ne	L1fd58
	add	x2, sp, #128
	add	x3, sp, #256
	mov	x0, x20
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1fd20
L1fe8c:
	mov	x0, x20
	bl	imp_objc_release
	ldp	x22, x21, [sp, #32]
	adrp	x20, #4231168
	ldr	x23, [sp, #80]
	ldp	x25, x24, [sp, #56]
	ldr	x26, [sp, #48]
L1fea8:
	add	x23, x23, #1
	cmp	x23, x26
	b.ne	L1fc88
	add	x2, sp, #192
	sub	x3, x29, #256
	mov	x0, x21
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1fc50
	b	L1fef8
L1fed4:
	adrp	x0, #4268032
	add	x0, x0, #3440
	bl	imp_objc_loadWeakRetained
L1fee0:
	adrp	x8, #4210688
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	str	x0, [sp, #24]
	bl	imp_objc_msgSend
	b	L20078
L1fef4:
	str	xzr, [sp, #120]
L1fef8:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #120]
	cbz	x8, L20070
	ldr	x0, [sp, #24]
	cbnz	x0, L1ffc8
	adrp	x8, #4231168
	ldr	x0, [x8, #3208]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4206592
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #4210688
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4206592
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4210688
	ldr	x1, [x8, #240]  // sel setZPosition:
	adrp	x8, #2363392
	ldr	d0, [x8, #2024]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4206592
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x0, x20
	mov	w2, #23581
	bl	imp_objc_msgSend
	adrp	x0, #4268032
	add	x0, x0, #3440
	mov	x1, x20
	bl	imp_objc_storeWeak
	mov	x0, x20
L1ffc8:
	adrp	x8, #4210688
	ldr	x1, [x8, #1408]  // sel superview
	str	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	ldr	x8, [sp, #120]
	cmp	x19, x8
	b.eq	L20028
	adrp	x8, #4206592
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	adrp	x8, #4202496
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #4202496
	ldr	x1, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #120]
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
L20028:
	adrp	x8, #4206592
	ldr	x1, [x8, #2304]  // sel kind
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	ldr	x2, [sp, #8]
	cmp	x2, #4
	b.eq	L20060
	cmp	x0, x2
	b.ne	L20060
	adrp	x8, #4206592
	ldr	x1, [x8, #2056]  // sel applyTuning
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	b	L20070
L20060:
	adrp	x8, #4206592
	ldr	x1, [x8, #2312]  // sel setKind:
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
L20070:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L20078:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L20080:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3850240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L200c8
	add	sp, sp, #528
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L200c8:
	bl	imp___stack_chk_fail
	b	L200dc
	b	L200dc
	b	L200dc
	b	L200dc
L200dc:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L20080
