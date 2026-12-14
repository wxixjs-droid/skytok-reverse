// @function 191428   
sub_191428:
	stp	x24, x23, [sp, #-64]!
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
	adrp	x8, #2711552
	ldr	x21, [x8, #744]  // sel isOwn
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w22, w0
	b.ne	L1914b0
	adrp	x8, #2711552
	ldr	x21, [x8, #680]  // sel isFireDefault
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w22, w0
	b.eq	L1914cc
L1914b0:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	x8, #-1
	cneg	x21, x8, eq
	b	L19152c
L1914cc:
	adrp	x8, #2691072
	ldr	x21, [x8, #3568]  // sel displayName
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2695168
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L19152c:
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

// @function 19275c   
sub_19275c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2686976
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1928f4
	adrp	x0, #2531328  // str "AWEIMShareMessageCreater"
	add	x0, x0, #3264
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2543616  // str "generateTextSendModelWithText:"
	add	x0, x0, #3712
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #2686976
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1927ec
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_1a964c
	tbnz	w0, #0, L1928f8
	mov	x0, x22
	bl	imp_objc_release
L1927ec:
	adrp	x0, #2543616  // str "AWEIMSendTextMessageModel"
	add	x0, x0, #3744
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2531328  // str "AWEIMTextMessageContent"
	add	x0, x0, #3552
	bl	imp_NSClassFromString
	mov	x23, x0
	adrp	x0, #2543616  // str "initWithContent:"
	add	x0, x0, #3776
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x0, #2531328  // str "initWithText:"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	mov	x22, #0
	cbz	x20, L1928f8
	cbz	x23, L1928f8
	mov	x24, x0
	adrp	x8, #2703360
	ldr	x22, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1928f4
	mov	x0, x23
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L1928f4
	mov	x0, x23
	bl	imp_objc_alloc
	mov	x22, x0
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L1928c8
	mov	x0, x20
	bl	imp_objc_alloc
	mov	x20, x0
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L1928cc
L1928c8:
	mov	x22, #0
L1928cc:
	mov	x0, x22
	bl	sub_1a964c
	tbz	w0, #0, L1928e4
	mov	x0, x23
	bl	imp_objc_release
	b	L1928f8
L1928e4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L1928f4:
	mov	x22, #0
L1928f8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
	b	L192938
	b	L192938
	b	L192938
	b	L192938
	b	L192938
	b	L192938
	b	L192938
	b	L192938
L192938:
	cmp	w1, #1
	b.ne	L19294c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1928f4
L19294c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 192d68   
sub_192d68:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x3
	mov	x23, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	w22, #0
	cbz	x0, L192f50
	cbz	x21, L192f50
	adrp	x8, #2686976
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L192df4
	adrp	x8, #2703360
	ldr	x1, [x8, #992]  // sel methodSignatureForSelector:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x20, L192dfc
	mov	x0, x20
	bl	imp_strlen
	mov	x22, x0
	cbnz	x21, L192e04
	b	L192f44
L192df4:
	mov	w22, #0
	b	L192f50
L192dfc:
	mov	x22, #0
	cbz	x21, L192f44
L192e04:
	adrp	x8, #2691072
	ldr	x1, [x8, #1912]  // sel numberOfArguments
	mov	x0, x21
	bl	imp_objc_msgSend
	add	x8, x22, #2
	cmp	x0, x8
	b.ne	L192f44
	cbz	w23, L192e84
	and	w24, w23, #0xff
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	adrp	x8, #2707456
	ldr	x1, [x8, #1608]  // sel methodReturnType
	bl	imp_objc_msgSend
	cbz	x0, L192e78
	ldrb	w25, [x0]
	cbz	w25, L192e70
	add	x26, x0, #1
	adrp	x23, #2170880
	add	x23, x23, #183
L192e54:
	sxtb	w1, w25
	mov	x0, x23
	mov	w2, #8
	bl	imp_memchr
	cbz	x0, L192e70
	ldrb	w25, [x26], #1
	cbnz	w25, L192e54
L192e70:
	sxtb	w8, w25
	b	L192e7c
L192e78:
	mov	w8, #0
L192e7c:
	cmp	w8, w24
	b.ne	L192f44
L192e84:
	cbz	x22, L192f3c
	mov	x26, #0
	adrp	x8, #2691072
	ldr	x23, [x8, #1920]  // sel getArgumentTypeAtIndex:
	adrp	x24, #2170880
	add	x24, x24, #191
	adrp	x25, #2170880
	add	x25, x25, #183
L192ea4:
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	add	x2, x26, #2
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L192ee8
	ldrb	w27, [x0]
	cbz	w27, L192eec
	add	x28, x0, #1
L192ec8:
	sxtb	w1, w27
	mov	x0, x25
	mov	w2, #8
	bl	imp_memchr
	cbz	x0, L192eec
	ldrb	w27, [x28], #1
	cbnz	w27, L192ec8
	b	L192eec
L192ee8:
	mov	w27, #0
L192eec:
	ldrb	w8, [x20, x26]
	cmp	w8, #64
	b.eq	L192f18
	cmp	w8, #113
	b.ne	L192f28
	sxtb	w1, w27
	mov	x0, x24
	mov	w2, #12
	bl	imp_memchr
	cbnz	x0, L192f30
	b	L192f44
L192f18:
	and	w8, w27, #0xff
	cmp	w8, #64
	b.eq	L192f30
	b	L192f44
L192f28:
	cmp	w8, w27, uxtb
	b.ne	L192f44
L192f30:
	add	x26, x26, #1
	cmp	x26, x22
	b.ne	L192ea4
L192f3c:
	mov	w22, #1
	b	L192f48
L192f44:
	mov	w22, #0
L192f48:
	mov	x0, x21
	bl	imp_objc_release
L192f50:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 192f78   
sub_192f78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x1, #40]
	bl	imp_objc_retainBlock
	str	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 192fa0   
sub_192fa0:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 192fa8   
sub_192fa8:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	add	x0, x0, #64
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L192fe8
	ldr	x8, [x20, #48]
	ldr	x8, [x8, #8]
	ldr	w8, [x8, #24]
	cmp	w8, #8
	b.lt	L19300c
L192fe8:
	ldr	x0, [x20, #32]
	cbz	x0, L192ff8
	ldr	x8, [x0, #16]
	blr	x8
L192ff8:
	ldr	x8, [x20, #56]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	b	L193110
L19300c:
	ldr	x0, [x20, #40]
	adrp	x1, #2527232  // str "hasMore"
	add	x1, x1, #3744
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L193058
	ldr	x0, [x20, #40]
	adrp	x1, #2527232  // str "hasMoreConversations"
	add	x1, x1, #3776
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x22
	cbz	x22, L19306c
L193058:
	adrp	x8, #2686976
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1930e8
L19306c:
	ldr	x8, [x20, #48]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	add	w9, w9, #1
	str	w9, [x8, #24]
	adrp	x8, #2330624
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #841136
	str	d0, [sp, #8]
	adr	x8, #260
	nop
	adrp	x9, #2330624
	add	x9, x9, #3440
	stp	x8, x9, [sp, #16]
	ldr	x8, [x20, #56]
	stp	x19, x8, [sp, #32]
	ldr	x23, [x20, #40]
	ldr	x24, [x20, #72]
	mov	x0, sp
	bl	imp_objc_retainBlock
	mov	x22, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, sp
	b	L193108
L1930e8:
	ldr	x0, [x20, #32]
	cbz	x0, L1930f8
	ldr	x8, [x0, #16]
	blr	x8
L1930f8:
	ldr	x8, [x20, #56]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
L193108:
	bl	imp_objc_release
L19310c:
	mov	x0, x21
L193110:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x22, x0
	cmp	w1, #1
	b.ne	L193190
	mov	x0, x22
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, #32]
	cbz	x0, L193164
	ldr	x8, [x0, #16]
	blr	x8
L193164:
	ldr	x8, [x20, #56]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L19310c
	mov	x22, x0
	bl	imp_objc_end_catch
L193190:
	mov	x0, x22
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19319c   
sub_19319c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	x8, [x8, #40]
	cbz	x8, L1931e8
	mov	x19, x0
	mov	x0, #0
	mov	w1, #53632
	movk	w1, #2288, lsl #16
	bl	imp_dispatch_time
	ldp	x8, x9, [x19, #32]
	ldr	x1, [x8, #16]
	ldr	x8, [x9, #8]
	ldr	x2, [x8, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_after
L1931e8:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1931f4   
sub_1931f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 193254   
sub_193254:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #64
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #56]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1946c8   
sub_1946c8:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x19, x1
	adrp	x8, #2326528
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2678784
	ldr	x1, [x8, #2944]  // sel length
	str	x0, [sp, #32]
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	str	x20, [sp]
	cbz	x0, L194768
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	bl	sub_198ebc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #2703360
	adrp	x23, #2682880
	cbz	x0, L194770
	mov	w19, #0
	mov	x24, x20
	b	L19478c
L194768:
	mov	x24, #0
	b	L1949c8
L194770:
	ldr	x0, [x21, #3320]
	ldr	x1, [x23, #3832]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w19, #1
L19478c:
	str	x24, [sp, #112]
	adrp	x0, #2523136  // str "AWEStreakManager"
	add	x0, x0, #2656
	bl	imp_NSClassFromString
	cbz	x0, L1947ac
	mov	x25, x0
	mov	w21, #0
	b	L1947c8
L1947ac:
	ldr	x0, [x21, #3320]
	ldr	x1, [x23, #3832]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #1
L1947c8:
	str	x25, [sp, #120]
	adrp	x8, #2703360
	ldr	x0, [x8, #2592]
	adrp	x8, #2678784
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #112
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	cbz	w21, L194800
	mov	x0, x25
	bl	imp_objc_release
L194800:
	cbz	w19, L19480c
	mov	x0, x24
	bl	imp_objc_release
L19480c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2678784
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #128
	ldr	x0, [sp, #40]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1949bc
	ldr	x8, [sp, #64]
	ldr	x25, [x8]
L194840:
	mov	x19, #0
	ldr	x26, [x23, #3832]
	adrp	x8, #2678784
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #2682880
	ldr	x8, [x8, #936]  // sel stringValue
	str	x8, [sp, #24]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L19486c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L194884
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L194884:
	ldr	x8, [sp, #56]
	ldr	x24, [x8, x19, lsl #3]
	adrp	x8, #2703360
	ldr	x0, [x8, #3320]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x24, x0
	b.eq	L194970
	mov	x21, x0
	mov	x0, x24
	mov	x1, x22
	mov	w2, #64
	adrp	x3, #1744896
	add	x3, x3, #2609
	bl	sub_192d68
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w20, #0, L194978
	mov	x0, x24
	mov	x1, x22
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2703360
	ldr	x0, [x8, #2576]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L19493c
	mov	x0, x24
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x20
L19493c:
	adrp	x8, #2703360
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L194970
	mov	x0, x24
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	cbnz	x0, L1949c0
L194970:
	mov	x0, x24
	bl	imp_objc_release
L194978:
	add	x19, x19, #1
	cmp	x23, x19
	b.ne	L19486c
	b	L19499c
	cmp	w1, #1
	b.ne	L194a18
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L194978
L19499c:
	add	x2, sp, #48
	add	x3, sp, #128
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x23, #2682880
	cbnz	x0, L194840
L1949bc:
	mov	x24, #0
L1949c0:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L1949c8:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2326528
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L194a14
	mov	x0, x24
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L194a14:
	bl	imp___stack_chk_fail
L194a18:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 194a20   
sub_194a20:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #2326528
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2678784
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L194d70
	adrp	x8, #2527232  // str "AWEIMCoreConversationUtil"
	add	x8, x8, #2496
	stur	x8, [x29, #-144]
	adrp	x26, #2703360
	ldr	x0, [x26, #2592]
	adrp	x8, #2678784
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #144
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2527232  // str "conversationCache"
	add	x8, x8, #2528
	stur	x8, [x29, #-152]
	ldr	x0, [x26, #2592]
	sub	x2, x29, #152
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #2535424  // str "getConversationWithConversationId:"
	add	x0, x0, #3808
	bl	imp_NSSelectorFromString
	mov	x22, x0
	adrp	x3, #1744896
	add	x3, x3, #2609
	mov	x0, x20
	mov	x1, x22
	mov	w2, #64
	bl	sub_192d68
	cbz	w0, L194b40
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbnz	x0, L194d94
L194b40:
	adrp	x0, #2527232  // str "AWEIMCoreConversationUtil"
	add	x0, x0, #2496
	bl	imp_NSClassFromString
	mov	x22, x0
	adrp	x0, #2535424  // str "getConversationWithID:options:"
	add	x0, x0, #3840
	bl	imp_NSSelectorFromString
	mov	x23, x0
	adrp	x8, #2678784
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L194b9c
	mov	x0, x22
	mov	x1, x23
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbnz	x0, L194d94
L194b9c:
	adrp	x8, #2535424  // str "AWEIMConversationManager"
	add	x8, x8, #4000
	adrp	x9, #2535424  // str "TTKIMConversationManager"
	add	x9, x9, #4032
	stp	x8, x9, [x29, #-112]
	ldr	x0, [x26, #2592]
	sub	x2, x29, #112
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2437120  // str "sharedInstance"
	add	x8, x8, #3616
	adrp	x9, #2523136  // str "sharedManager"
	add	x9, x9, #960
	stp	x8, x9, [x29, #-136]
	adrp	x8, #2441216  // str "shared"
	add	x8, x8, #3424
	stur	x8, [x29, #-120]
	ldr	x0, [x26, #2592]
	sub	x2, x29, #136
	mov	x1, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x24
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L194d78
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	adrp	x8, #2535424  // str "conversationWithID:"
	add	x8, x8, #3872
	stp	q0, q0, [sp]
	adrp	x9, #2535424  // str "conversationForID:"
	add	x9, x9, #3904
	adrp	x10, #2535424  // str "getConversationWithID:"
	add	x10, x10, #3936
	stp	x8, x9, [sp, #72]
	adrp	x8, #2535424  // str "conversationWithIdentifier:"
	add	x8, x8, #3968
	stp	x10, x8, [sp, #88]
	ldr	x0, [x26, #2592]
	add	x2, sp, #72
	mov	x1, x21
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2678784
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #104
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L194d68
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x24, #1744896
	add	x24, x24, #2609
L194cc0:
	mov	x27, #0
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L194ccc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L194ce4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L194ce4:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x25, x0
	mov	x0, x22
	mov	x1, x25
	mov	w2, #64
	mov	x3, x24
	bl	sub_192d68
	cbz	w0, L194d28
	mov	x0, x22
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L194d80
L194d28:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L194ccc
	b	L194d4c
	cmp	w1, #1
	b.ne	L194e0c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L194d28
L194d4c:
	mov	x2, sp
	add	x3, sp, #104
	mov	x0, x21
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L194cc0
L194d68:
	mov	x25, #0
	b	L194d84
L194d70:
	mov	x25, #0
	b	L194d9c
L194d78:
	mov	x25, #0
	b	L194d8c
L194d80:
	mov	x25, x0
L194d84:
	mov	x0, x21
	bl	imp_objc_release
L194d8c:
	mov	x0, x22
	bl	imp_objc_release
L194d94:
	mov	x0, x20
	bl	imp_objc_release
L194d9c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2326528
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L194de0
	mov	x0, x25
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	b	imp_objc_autoreleaseReturnValue
L194de0:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L194e0c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L194b9c
	cmp	w1, #1
	b.ne	L194e0c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L194b40
L194e0c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 195644   
sub_195644:
	stp	d9, d8, [sp, #-80]!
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
	fmov	d8, xzr
	cbz	x19, L19579c
	adrp	x8, #2674688
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L19579c
	adrp	x8, #2678784
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2699264
	ldr	x0, [x8, #2872]
	adrp	x8, #2674688
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2674688
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1956f8
	adrp	x8, #2678784
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L195768
L1956f8:
	adrp	x8, #2699264
	ldr	x0, [x8, #2576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L195730
	adrp	x8, #2678784
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L195768
L195730:
	adrp	x8, #2699264
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d9, xzr
	cbz	w0, L195790
	adrp	x8, #2678784
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x21
	bl	imp_objc_msgSend
L195768:
	fmov	d9, xzr
	fcmp	d0, #0.0
	b.ls	L195790
	nop
	ldr	d1, #831920
	fdiv	d1, d0, d1
	nop
	ldr	d2, #831996
	fcmp	d0, d2
	fcsel	d9, d1, d0, gt
L195790:
	mov	x0, x21
	bl	imp_objc_release
	mov	v8.16b, v9.16b
L19579c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret
	b	L1957cc
L1957cc:
	cmp	w1, #1
	b.ne	L1957e0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L19579c
L1957e0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 196bd8   
sub_196bd8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	adrp	x8, #2318336
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L196ff0
	str	xzr, [sp, #24]
	mov	x21, #0
	adrp	x8, #2670592
	ldr	x22, [x8, #2824]  // sel integerValue
	adrp	x8, #2674688
	ldr	x23, [x8, #856]  // sel boolValue
	adrp	x25, #2465792  // str "days"
	add	x25, x25, #800
	adrp	x26, #2519040  // str "isEmptyModel"
	add	x26, x26, #832
L196c48:
	mov	x0, x19
	mov	x1, x21
	bl	sub_1a4d50
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L196ce4
	mov	x0, x24
	mov	x1, x25
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	b.le	L196cc8
	mov	x0, x24
	mov	x1, x26
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbnz	w20, L196cd0
	b	L196fe4
L196cc8:
	mov	x0, x27
	bl	imp_objc_release
L196cd0:
	ldr	x8, [sp, #24]
	cbnz	x8, L196ce4
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #24]
L196ce4:
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, #4
	b.ne	L196c48
	bl	sub_198ebc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2527232  // str "syncGetStreakModelWithConversationID:"
	add	x8, x8, #4064
	adrp	x9, #2531328  // str "getStreakModelWithConversationID:"
	add	x9, x9, #0
	stp	x8, x9, [x29, #-256]
	adrp	x8, #2531328  // str "streakModelWithConversationID:"
	add	x8, x8, #32
	adrp	x9, #2531328  // str "modelForConversationID:"
	add	x9, x9, #64
	stp	x8, x9, [x29, #-240]
	adrp	x20, #2695168
	ldr	x0, [x20, #2592]
	adrp	x8, #2670592
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	mov	x1, x25
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L196e40
	ldr	x8, [sp, #112]
	ldr	x23, [x8]
	adrp	x26, #1736704
	add	x26, x26, #2609
L196d98:
	mov	x27, #0
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L196da4:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L196dbc
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L196dbc:
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	mov	x1, x24
	mov	w2, #64
	mov	x3, x26
	bl	sub_192d68
	cbz	w0, L196e00
	mov	x0, x21
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L196fd0
L196e00:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L196da4
	b	L196e24
	cmp	w1, #1
	b.ne	L197048
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L196e00
L196e24:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x22
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L196d98
L196e40:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	adrp	x8, #2531328  // str "streakModel"
	add	x8, x8, #96
	stp	q0, q0, [sp, #64]
	adrp	x9, #2531328  // str "streakInfo"
	add	x9, x9, #128
	adrp	x10, #2498560  // str "streak"
	add	x10, x10, #0
	stp	x8, x9, [sp, #160]
	adrp	x8, #2531328  // str "streakViewModel"
	add	x8, x8, #160
	stp	x10, x8, [sp, #176]
	ldr	x0, [x20, #2592]
	add	x2, sp, #160
	mov	x1, x25
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #32
	add	x3, sp, #192
	str	x0, [sp, #16]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L196fc0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
L196ed0:
	mov	x23, #0
	adrp	x8, #2674688
	ldr	x26, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2670592
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L196ef4:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L196f0c
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L196f0c:
	cbz	x22, L196fc0
	ldr	x8, [sp, #40]
	ldr	x2, [x8, x23, lsl #3]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L196f7c
	adrp	x8, #2695168
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L196f7c
	adrp	x8, #2695168
	ldr	x0, [x8, #2576]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L197038
L196f7c:
	mov	x0, x24
	bl	imp_objc_release
L196f84:
	add	x23, x23, #1
	cmp	x25, x23
	b.ne	L196ef4
	b	L196fa8
	cmp	w1, #1
	b.ne	L197048
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L196f84
L196fa8:
	add	x2, sp, #32
	add	x3, sp, #192
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L196ed0
L196fc0:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
L196fd0:
	mov	x24, x0
L196fd4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L196fe4:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	b	L196ff4
L196ff0:
	mov	x24, #0
L196ff4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2314240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L197044
	mov	x0, x24
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L197038:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	b	L196fd4
L197044:
	bl	imp___stack_chk_fail
L197048:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 197050   
sub_197050:
	cmp	x0, #12
	b.hi	L197088
	mov	x8, x0
	adrp	x0, #2527232  // str "\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"
	add	x0, x0, #224
	adrp	x9, #1499136
	add	x9, x9, #3176
	adr	x10, #16
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
	adrp	x0, #2527232  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u00b7 \u041e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u043e\u0442\u0432\u0435\u0442"
	add	x0, x0, #256
	ret
L197088:
	adrp	x0, #2527232  // str "\u041d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e"
	add	x0, x0, #640
	ret
	adrp	x0, #2527232  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u00b7 \u041e\u0433\u043e\u043d\u0451\u043a \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0435\u043d"
	add	x0, x0, #288
	ret
	adrp	x0, #2527232  // str "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0443\u0436\u0435 \u043f\u0438\u0441\u0430\u043b"
	add	x0, x0, #320
	ret
	adrp	x0, #2527232  // str "\u041e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u043e\u0442\u0432\u0435\u0442"
	add	x0, x0, #352
	ret
	adrp	x0, #2527232  // str "\u041e\u0433\u043e\u043d\u0451\u043a \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0435\u043d"
	add	x0, x0, #384
	ret
	adrp	x0, #2527232  // str "\u0418\u0441\u043a\u043b\u044e\u0447\u0451\u043d"
	add	x0, x0, #416
	ret
	adrp	x0, #2527232  // str "\u041d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d"
	add	x0, x0, #448
	ret
	adrp	x0, #2527232  // str "\u0421\u0435\u0440\u0438\u044f \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c"
	add	x0, x0, #480
	ret
	adrp	x0, #2527232  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442\u0441\u044f\u2026"
	add	x0, x0, #512
	ret
	adrp	x0, #2527232  // str "\u041e\u0448\u0438\u0431\u043a\u0430 (\u0442\u0430\u0439\u043c-\u0430\u0443\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438)"
	add	x0, x0, #544
	ret
	adrp	x0, #2527232  // str "\u041e\u0448\u0438\u0431\u043a\u0430 (\u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e)"
	add	x0, x0, #576
	ret
	adrp	x0, #2527232  // str "\u041e\u0448\u0438\u0431\u043a\u0430"
	add	x0, x0, #608
	ret

// @function 197234   
sub_197234:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	ldp	x8, x0, [x0, #32]
	ldr	x20, [x8, #16]
	adrp	x9, #2314240
	ldr	x9, [x9, #768]
	str	x9, [sp, #8]
	nop
	ldr	d0, #824288
	str	d0, [sp, #16]
	adr	x9, #88
	nop
	adrp	x10, #2314240
	add	x10, x10, #2416
	stp	x9, x10, [sp, #24]
	str	x8, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	add	x1, sp, #8
	mov	x0, x20
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 1972c0   
sub_1972c0:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	adrp	x8, #2314240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	str	x0, [sp, #32]
	ldr	x0, [x0, #32]
	adrp	x8, #2686976
	ldr	x1, [x8, #816]  // sel scanEmoticonManagersForRealStickers
	bl	imp_objc_msgSend
	adrp	x8, #2527232  // str "HTSServiceCenter"
	add	x8, x8, #672
	stur	x8, [x29, #-104]
	adrp	x19, #2691072
	ldr	x0, [x19, #2592]
	adrp	x8, #2666496
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #104
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2527232  // str "defaultCenter"
	add	x8, x8, #704
	stur	x8, [x29, #-112]
	ldr	x0, [x19, #2592]
	sub	x2, x29, #112
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x20
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #2527232  // str "TTKIMContactStreakService"
	add	x0, x0, #736
	bl	imp_NSProtocolFromString
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2527232  // str "getProtocolService:"
	add	x0, x0, #768
	bl	imp_NSSelectorFromString
	cbz	x20, L197408
	mov	x22, x0
	adrp	x3, #1732608
	add	x3, x3, #2609
	mov	x0, x21
	mov	x1, x22
	mov	w2, #64
	bl	sub_192d68
	cbz	w0, L197408
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L19740c
	cmp	w1, #1
	b.ne	L1976e4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L197408:
	mov	x19, #0
L19740c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	sturb	wzr, [x29, #-104]
	ldr	x8, [sp, #32]
	ldr	x0, [x8, #32]
	str	xzr, [sp, #184]
	adrp	x8, #2686976
	ldr	x1, [x8, #1072]  // sel streakCandidates:sources:tiktokRead:
	add	x3, sp, #184
	sub	x4, x29, #104
	str	x19, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	str	x0, [sp]
	adrp	x8, #2691072
	ldr	x0, [x8, #2784]
	adrp	x8, #2666496
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x8, #2691072
	ldr	x0, [x8, #3096]
	adrp	x8, #2670592
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2666496
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #192
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1975c8
	mov	x26, x0
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
L1974e4:
	mov	x19, #0
	adrp	x8, #2666496
	ldr	x27, [x8, #2944]  // sel length
	nop
	ldr	x28, [x8, #3928]
	nop
	ldr	x20, [x8, #3936]
	adrp	x8, #2686976
	ldr	x22, [x8, #1080]  // sel evaluateConversationID:accountUID:allowRefresh:
L197508:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L197520
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L197520:
	ldr	x8, [sp, #120]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L19759c
	mov	x0, x21
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19759c
	mov	x0, x21
	mov	x1, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x8, [sp, #32]
	ldp	x0, x3, [x8, #32]
	mov	x1, x22
	mov	x2, x25
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L197594
	ldr	x0, [sp, #24]
	mov	x1, x20
	mov	x2, x25
	bl	imp_objc_msgSend
L197594:
	mov	x0, x25
	bl	imp_objc_release
L19759c:
	add	x19, x19, #1
	cmp	x19, x26
	b.lo	L197508
	add	x2, sp, #112
	add	x3, sp, #192
	mov	x0, x23
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1974e4
L1975c8:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #2396160
	add	x2, x2, #2240
	ldr	x20, [sp, #24]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2314240
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #823364
	str	d0, [sp, #48]
	adr	x8, #576
	nop
	adrp	x9, #2396160
	add	x9, x9, #2272
	stp	x8, x9, [sp, #56]
	ldr	x9, [sp, #32]
	ldr	x8, [x9, #32]
	stp	x8, x20, [sp, #72]
	ldr	x19, [sp]
	str	x19, [sp, #88]
	ldr	x0, [x9, #48]
	bl	imp_objc_retain
	str	x0, [sp, #96]
	ldurb	w8, [x29, #-104]
	strb	w8, [sp, #104]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2314240
	ldr	x0, [x0, #808]
	add	x1, sp, #40
	bl	imp_dispatch_async
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2314240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1976e0
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	ret
L1976e0:
	bl	imp___stack_chk_fail
L1976e4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1976ec   
sub_1976ec:
	stp	x24, x23, [sp, #-64]!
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
	adrp	x8, #2686976
	ldr	x21, [x8, #1056]  // sel isExcluded
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w22, w0
	b.eq	L197764
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	w8, #1
	cneg	x21, x8, eq
	b	L19781c
L197764:
	adrp	x8, #2678784
	ldr	x21, [x8, #1880]  // sel days
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ne	L1977f4
	adrp	x8, #2678784
	ldr	x21, [x8, #1896]  // sel nickname
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #3304]  // sel localizedCaseInsensitiveCompare:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L19781c
L1977f4:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	mov	x8, #-1
	cneg	x21, x8, le
L19781c:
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

// @function 197844   
sub_197844:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x19, x0
	adrp	x8, #2314240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x8, [x0, #32]
	ldr	x0, [x8, #64]
	adrp	x8, #2670592
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	ldp	x8, x2, [x19, #32]
	ldr	x0, [x8, #64]
	adrp	x8, #2670592
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	str	x19, [sp, #24]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2666496
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L197978
	mov	x22, x0
	mov	x26, #0
	ldr	x8, [sp, #48]
	ldr	x27, [x8]
	adrp	x19, #2678784
L1978f0:
	mov	x28, #0
	adrp	x8, #2678784
	ldr	x23, [x8, #1880]  // sel days
	ldr	x24, [x19, #1872]
L197900:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L197918
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L197918:
	ldr	x8, [sp, #40]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L197948
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #8
	cinc	x26, x26, ne
L197948:
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L197900
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1978f0
	b	L19797c
L197978:
	mov	x26, #0
L19797c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #24]
	ldp	x0, x8, [x23, #40]
	adrp	x9, #2514944  // str "\u043a\u0435\u0448"
	add	x9, x9, #2208
	cmp	x8, #0
	csel	x19, x9, x8, eq
	ldr	x21, [x23, #32]
	adrp	x8, #2666496
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2686976
	ldr	x1, [x8, #552]  // sel journal:
	stp	x26, x0, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2514944  // str "\u041e\u0431\u043d\u043e\u0432\u043b\u0451\u043d \u0441\u043f\u0438\u0441\u043e\u043a \u0441\u0435\u0440\u0438\u0439 (%@): \u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0445 \u0441\u0435\u0440\u0438\u0439 %lu (\u0432\u0441\u0435\u0433\u043e \u0447\u0430\u0442\u043e\u0432 \u0441 \u0441\u0435\u0440\u0438\u0435\u0439 %lu)"
	add	x2, x2, #2176
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2691072
	ldr	x0, [x8, #2616]
	adrp	x8, #2666496
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #2514944  // str "CLDStreakEntriesChanged"
	add	x2, x2, #2240
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [x23, #56]
	cbz	x21, L197a68
	ldr	x0, [x23, #40]
	adrp	x8, #2666496
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x22, x0
	ldrb	w8, [x23, #64]
	cbz	w8, L197a3c
	mov	w2, #1
	b	L197a50
L197a3c:
	ldr	x0, [x23, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, ne
L197a50:
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
L197a68:
	ldur	x8, [x29, #-96]
	adrp	x9, #2314240
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L197aa0
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L197aa0:
	bl	imp___stack_chk_fail

// @function 198da4   
sub_198da4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2686976
	ldr	x0, [x8, #2576]
	adrp	x8, #2662400
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2662400
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L198e18
	adrp	x8, #2666496
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L198e20
L198e18:
	mov	x0, x19
	bl	imp_objc_retain
L198e20:
	mov	x21, x0
	adrp	x8, #2686976
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L198e9c
	adrp	x8, #2662400
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L198e9c
	ldr	x20, [x20, #32]
	adrp	x0, #2510848  // str "p_conversationIDForUniqueID:"
	add	x0, x0, #2272
	mov	x1, x21
	bl	sub_1946c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x2, x21, x0, eq
	adrp	x8, #2662400
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L198e9c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 198ebc   
sub_198ebc:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2310144
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2506752  // str "AWEStreakManager"
	add	x8, x8, #2656
	adrp	x9, #2523136  // str "TTKStreakManager"
	add	x9, x9, #800
	stp	x8, x9, [sp, #24]
	adrp	x21, #2686976
	ldr	x0, [x21, #2592]
	adrp	x8, #2662400
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2420736  // str "sharedInstance"
	add	x8, x8, #3616
	adrp	x9, #2506752  // str "sharedManager"
	add	x9, x9, #960
	stp	x8, x9, [sp]
	adrp	x8, #2424832  // str "shared"
	add	x8, x8, #3424
	str	x8, [sp, #16]
	ldr	x0, [x21, #2592]
	mov	x2, sp
	mov	x1, x19
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2310144
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L198fb8
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue
L198fb8:
	bl	imp___stack_chk_fail

// @function 199978   
sub_199978:
	ldrb	w2, [x0, #48]
	ldrb	w3, [x0, #49]
	ldp	x8, x4, [x0, #32]
	adrp	x9, #2678784
	ldr	x1, [x9, #1112]  // sel runScheduledPassIsManual:dryRun:completion:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 199994   
sub_199994:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #896
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2306048
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x8, [x20, #32]
	strb	wzr, [x8, #35]
	ldr	x8, [x20, #56]
	ldr	x0, [x20, #32]
	ldr	x9, [x0, #48]
	cmp	x8, x9
	b.ne	L199ad8
	ldrb	w8, [x20, #64]
	cbnz	w8, L199a0c
	adrp	x8, #2662400
	ldr	x1, [x8, #1392]  // sel isEnabled
	bl	imp_objc_msgSend
	tbz	w0, #0, L199ad8
L199a0c:
	adrp	x8, #2658304
	tbnz	w19, #0, L199b3c
	ldr	x1, [x8, #3520]
	mov	x0, x21
	bl	imp_objc_msgSend
	cbnz	x0, L199b3c
	ldr	x8, [x20, #32]
	ldr	w9, [x8, #40]
	cmp	w9, #3
	b.gt	L199b3c
	add	w9, w9, #1
	str	w9, [x8, #40]
	mov	x0, #0
	mov	x1, #30720
	movk	x1, #52033, lsl #16
	movk	x1, #2, lsl #32
	bl	imp_dispatch_time
	adrp	x8, #2306048
	ldr	x8, [x8, #768]
	str	x8, [sp, #344]
	nop
	ldr	d0, #814048
	str	d0, [sp, #352]
	adr	x8, #1908
	nop
	adrp	x9, #2306048
	add	x9, x9, #2368
	stp	x8, x9, [sp, #360]
	ldr	x8, [x20, #32]
	str	x8, [sp, #376]
	adrp	x1, #2306048
	ldr	x1, [x1, #808]
	add	x2, sp, #344
	bl	imp_dispatch_after
	ldr	x19, [x20, #40]
	cbz	x19, L19a198
	adrp	x8, #2506752  // str "status"
	add	x8, x8, #576
	adrp	x9, #2506752  // str "retrying_im_not_loaded"
	add	x9, x9, #3008
	stp	x8, x9, [x29, #-128]
	adrp	x8, #2682880
	ldr	x0, [x8, #2584]
	adrp	x8, #2658304
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #120
	sub	x3, x29, #128
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L199b18
L199ad8:
	ldr	x19, [x20, #40]
	cbz	x19, L19a198
	adrp	x8, #2506752  // str "status"
	add	x8, x8, #576
	adrp	x9, #2506752  // str "cancelled"
	add	x9, x9, #2944
	stp	x8, x9, [x29, #-112]
	adrp	x8, #2682880
	ldr	x0, [x8, #2584]
	adrp	x8, #2658304
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #104
	sub	x3, x29, #112
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
L199b18:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	b	L19a198
L199b3c:
	ldr	x8, [x20, #32]
	str	wzr, [x8, #40]
	adrp	x8, #2682880
	ldr	x0, [x8, #2784]
	adrp	x8, #2658304
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x21, x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2658304
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #256
	str	x0, [sp, #200]
	str	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L199e20
	mov	x19, x0
	mov	x21, #0
	mov	x27, #0
	mov	x26, #0
	stp	xzr, xzr, [sp, #184]
	ldr	x8, [sp, #288]
	ldr	x22, [x8]
	adrp	x23, #1490944
	add	x23, x23, #3189
L199bc0:
	mov	x25, #0
	adrp	x8, #2670592
	ldr	x28, [x8, #1872]  // sel status
	adrp	x8, #2678784
	ldr	x9, [x8, #1128]  // sel conversationID
	adrp	x8, #2662400
	ldr	x8, [x8, #2408]  // sel uid
	stp	x8, x9, [sp, #120]
	adrp	x8, #2670592
	ldr	x9, [x8, #1896]  // sel nickname
	adrp	x8, #2678784
	ldr	x8, [x8, #992]  // sel streakWindowKey
	stp	x8, x9, [sp, #104]
	adrp	x8, #2662400
	ldr	x9, [x8, #3160]  // sel numberWithUnsignedInteger:
	adrp	x8, #2658304
	ldr	x8, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	stp	x8, x9, [sp, #88]
	adrp	x8, #2658304
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #80]
L199c14:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L199c2c
	ldr	x0, [sp, #200]
	bl	imp_objc_enumerationMutation
L199c2c:
	ldr	x8, [sp, #280]
	ldr	x24, [x8, x25, lsl #3]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.hi	L199df0
	adr	x8, #16
	ldrb	w9, [x23, x0]
	add	x8, x8, x9, lsl #2
	br	x8
	add	x21, x21, #1
	b	L199df0
	add	x26, x26, #1
	b	L199df0
	ldr	x8, [sp, #192]
	add	x8, x8, #1
	str	x8, [sp, #192]
	b	L199df0
	ldr	x8, [sp, #184]
	add	x8, x8, #1
	str	x8, [sp, #184]
	ldrb	w8, [x20, #65]
	cbnz	w8, L199df0
	adrp	x8, #2469888  // str "cid"
	add	x8, x8, #3840
	str	x8, [sp, #624]
	mov	x0, x24
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #672]
	adrp	x8, #2404352  // str "uid"
	add	x8, x8, #2048
	str	x8, [sp, #632]
	mov	x0, x24
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	str	x0, [sp, #680]
	adrp	x8, #2412544  // str "name"
	add	x8, x8, #1792
	str	x8, [sp, #640]
	mov	x0, x24
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x26, [sp, #168]
	str	x0, [sp, #144]
	str	x0, [sp, #688]
	adrp	x8, #2502656  // str "windowKey"
	add	x8, x8, #1376
	str	x8, [sp, #648]
	mov	x0, x24
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #696]
	adrp	x8, #2506752  // str "accountUID"
	add	x8, x8, #3040
	str	x8, [sp, #656]
	ldp	x8, x2, [x20, #48]
	str	x8, [sp, #704]
	adrp	x8, #2506752  // str "gen"
	add	x8, x8, #3072
	str	x8, [sp, #664]
	adrp	x8, #2682880
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x27, [sp, #176]
	mov	x27, x0
	str	x0, [sp, #712]
	adrp	x8, #2682880
	ldr	x0, [x8, #2584]
	add	x2, sp, #672
	add	x3, sp, #624
	ldr	x1, [sp, #88]
	mov	w4, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x21
	mov	x21, x0
	ldp	x0, x1, [sp, #72]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x21, x26
	bl	imp_objc_release
	mov	x0, x27
	ldr	x27, [sp, #176]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	ldr	x26, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	b	L199df0
	add	x27, x27, #1
L199df0:
	add	x25, x25, #1
	cmp	x25, x19
	b.lo	L199c14
	add	x2, sp, #272
	sub	x3, x29, #256
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L199bc0
	b	L199e30
L199e20:
	mov	x21, #0
	mov	x27, #0
	mov	x26, #0
	stp	xzr, xzr, [sp, #184]
L199e30:
	ldr	x24, [sp, #200]
	mov	x0, x24
	bl	imp_objc_release
	ldr	x19, [x20, #32]
	adrp	x8, #2506752  // str "[\u0422\u0415\u0421\u0422 \u0431\u0435\u0437 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438] "
	add	x8, x8, #3136
	ldrb	w9, [x20, #65]
	adrp	x10, #2400256  // str ""
	add	x10, x10, #2368
	cmp	w9, #0
	mov	x23, x21
	csel	x21, x10, x8, eq
	mov	x22, x27
	adrp	x8, #2658304
	ldr	x27, [x8, #3520]  // sel count
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2678784
	ldr	x1, [x8, #552]  // sel journal:
	stp	x22, x26, [sp, #40]
	str	x22, [sp, #176]
	mov	x28, x23
	adrp	x2, #2506752  // str "%@\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0441\u0435\u0440\u0438\u0439: \u0432\u0441\u0435\u0433\u043e=%lu, \u0442\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430=%lu, \u0430\u043a\u0442\u0438\u0432\u043d\u044b=%lu, \u0436\u0434\u0451\u043c \u043e\u0442\u0432\u0435\u0442=%lu, \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u044b=%lu, \u043e\u0448\u0438\u0431\u043a\u0438/\u043f\u0440\u043e\u043f\u0443\u0441\u043a=%lu"
	add	x2, x2, #3104
	ldr	x8, [sp, #192]
	stp	x8, x23, [sp, #24]
	ldr	x8, [sp, #184]
	stp	x0, x8, [sp, #8]
	str	x21, [sp]
	mov	x0, x19
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #208
	add	x3, sp, #496
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L199f50
	mov	x22, x0
	ldr	x8, [sp, #224]
	ldr	x21, [x8]
	adrp	x23, #2678784
L199ef0:
	mov	x25, #0
	ldr	x24, [x23, #1136]
L199ef8:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L199f10
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L199f10:
	ldr	x8, [sp, #216]
	ldr	x2, [x8, x25, lsl #3]
	ldr	x0, [x20, #32]
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	L199ef8
	add	x2, sp, #208
	add	x3, sp, #496
	mov	x0, x19
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L199ef0
L199f50:
	mov	x0, x19
	bl	imp_objc_release
	ldrb	w8, [x20, #65]
	mov	x21, x28
	cbnz	w8, L199fc0
	adrp	x8, #2682880
	ldr	x0, [x8, #2568]
	adrp	x8, #2658304
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2658304
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2445312  // str "streak.levelUp"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	mov	x21, x28
	bl	imp_objc_release
	cbz	w22, L199fc0
	ldr	x0, [x20, #32]
	adrp	x8, #2678784
	ldr	x1, [x8, #1144]  // sel levelUpPass:
	ldr	x2, [sp, #200]
	bl	imp_objc_msgSend
L199fc0:
	ldr	x28, [x20, #40]
	cbz	x28, L19a18c
	adrp	x8, #2506752  // str "status"
	add	x11, x8, #576
	ldrb	w8, [x20, #65]
	adrp	x9, #2506752  // str "dry_run_ok"
	add	x9, x9, #3168
	adrp	x10, #2506752  // str "queued"
	add	x10, x10, #3200
	cmp	w8, #0
	csel	x8, x10, x9, eq
	str	x8, [sp, #440]
	adrp	x8, #2506752  // str "total"
	add	x8, x8, #3232
	stp	x11, x8, [sp, #384]
	str	x26, [sp, #168]
	adrp	x26, #2678784
	ldr	x20, [x26, #2576]
	ldr	x0, [sp, #200]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2658304
	ldr	x22, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #448]
	adrp	x8, #2502656  // str "eligible"
	add	x8, x8, #3264
	str	x8, [sp, #400]
	ldr	x0, [x26, #2576]
	mov	x1, x22
	ldr	x2, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #456]
	adrp	x8, #2502656  // str "active"
	add	x8, x8, #1664
	str	x8, [sp, #408]
	ldr	x0, [x26, #2576]
	mov	x1, x22
	ldr	x2, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #464]
	adrp	x8, #2502656  // str "waitingPeer"
	add	x8, x8, #3296
	str	x8, [sp, #416]
	ldr	x0, [x26, #2576]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #472]
	adrp	x8, #2502656  // str "excluded"
	add	x8, x8, #3328
	str	x8, [sp, #424]
	ldr	x0, [x26, #2576]
	mov	x1, x22
	ldr	x2, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #480]
	adrp	x8, #2502656  // str "errors"
	add	x8, x8, #3360
	str	x8, [sp, #432]
	ldr	x0, [x26, #2576]
	mov	x1, x22
	ldr	x2, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #488]
	adrp	x8, #2678784
	ldr	x0, [x8, #2584]
	adrp	x8, #2654208
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #440
	add	x3, sp, #384
	mov	w4, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x8, [x28, #16]
	mov	x0, x28
	mov	x1, x26
	blr	x8
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L19a18c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x21, [sp, #64]
L19a198:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2301952
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19a1d8
	add	sp, sp, #896
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L19a1d8:
	bl	imp___stack_chk_fail

// @function 19a1dc   
sub_19a1dc:
	ldr	x0, [x0, #32]
	adrp	x8, #2674688
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2502656  // str "\u043f\u043e\u0432\u0442\u043e\u0440 \u043f\u043e\u0441\u043b\u0435 \u0438\u043d\u0438\u0446\u0438\u0430\u043b\u0438\u0437\u0430\u0446\u0438\u0438 IM"
	add	x2, x2, #2976
	b	imp_objc_msgSend

// @function 19a5d0   
sub_19a5d0:
	sub	sp, sp, #112
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	ldr	x0, [x0, #32]
	ldp	x2, x3, [x19, #40]
	adrp	x8, #2674688
	ldr	x1, [x8, #1080]  // sel evaluateConversationID:accountUID:allowRefresh:
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2301952
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #811048
	str	d0, [sp, #8]
	adr	x8, #152
	nop
	adrp	x9, #2383872
	add	x9, x9, #2416
	stp	x8, x9, [sp, #16]
	ldp	x8, x0, [x19, #32]
	str	x8, [sp, #32]
	ldr	x8, [x19, #64]
	str	x8, [sp, #72]
	bl	imp_objc_retain
	stp	x0, x20, [sp, #40]
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2301952
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	add	sp, sp, #112
	ret

// @function 19a6b8   
sub_19a6b8:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2658304
	ldr	x1, [x8, #1392]  // sel isEnabled
	bl	imp_objc_msgSend
	tbz	w0, #0, L19a760
	ldr	x8, [x19, #72]
	ldr	x20, [x19, #32]
	ldr	x9, [x20, #48]
	cmp	x8, x9
	b.ne	L19a764
	ldr	x0, [x19, #48]
	cbz	x0, L19a790
	adrp	x8, #2666496
	ldr	x1, [x8, #1872]  // sel status
	bl	imp_objc_msgSend
	cbz	x0, L19a7f8
	ldr	x20, [x19, #32]
	ldp	x0, x22, [x19, #48]
	cbz	x0, L19a794
	adrp	x8, #2674688
	ldr	x1, [x8, #1160]  // sel statusTitle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	stp	x22, x0, [sp]
	adrp	x2, #2502656  // str "\u041f\u043e\u0432\u0442\u043e\u0440\u043d\u0430\u044f \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 %@: \u043f\u0440\u043e\u043f\u0443\u0441\u043a (%@)"
	add	x2, x2, #3424
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L19a7b8
L19a760:
	ldr	x20, [x19, #32]
L19a764:
	strb	wzr, [x20, #36]
	ldp	x8, x2, [x19, #32]
	ldr	x0, [x8, #88]
	adrp	x8, #2658304
	ldr	x1, [x8, #3776]  // sel removeObject:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_msgSend
L19a790:
	ldr	x22, [x19, #56]
L19a794:
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x8, #2502656  // str "\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"
	add	x8, x8, #3456
	stp	x22, x8, [sp]
	adrp	x2, #2502656  // str "\u041f\u043e\u0432\u0442\u043e\u0440\u043d\u0430\u044f \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 %@: \u043f\u0440\u043e\u043f\u0443\u0441\u043a (%@)"
	add	x2, x2, #3424
L19a7b0:
	mov	x0, x20
	bl	imp_objc_msgSend
L19a7b8:
	ldr	x8, [x19, #32]
	strb	wzr, [x8, #36]
	ldp	x8, x2, [x19, #32]
	ldr	x0, [x8, #88]
	adrp	x8, #2658304
	ldr	x1, [x8, #3776]  // sel removeObject:
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2674688
	ldr	x1, [x8, #1152]  // sel pumpSendQueue
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_msgSend
L19a7f8:
	ldr	x0, [x19, #32]
	adrp	x8, #2674688
	ldr	x1, [x8, #1168]  // sel dryRunTestMode
	bl	imp_objc_msgSend
	ldr	x20, [x19, #32]
	cbz	w0, L19a838
	ldp	x0, x21, [x19, #48]
	adrp	x8, #2666496
	ldr	x1, [x8, #1880]  // sel days
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	stp	x21, x0, [sp]
	adrp	x2, #2502656  // str "[\u0422\u0415\u0421\u0422] \u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0434\u043b\u044f %@ (\u0434\u043d=%ld) \u043f\u0440\u043e\u0448\u043b\u043e \u0432\u0441\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 (\u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u0442\u0435\u0441\u0442\u043e\u0432\u044b\u043c \u0440\u0435\u0436\u0438\u043c\u043e\u043c)"
	add	x2, x2, #3488
	b	L19a7b0
L19a838:
	ldp	x0, x21, [x19, #40]
	ldp	x22, x23, [x19, #64]
	adrp	x8, #2301952
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #810480
	str	d0, [sp, #24]
	adr	x8, #96
	nop
	adrp	x9, #2306048
	add	x9, x9, #1520
	stp	x8, x9, [sp, #32]
	str	x20, [sp, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x8, #2674688
	ldr	x1, [x8, #1176]  // sel performAtomicSendForEntry:accountUID:generation:completion:
	add	x5, sp, #16
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	mov	x4, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function 19a8b8   
sub_19a8b8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	cbz	w1, L19a900
	mov	w0, #40
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fmov	d1, #10.00000000
	fdiv	d0, d0, d1
	fmov	d1, #3.50000000
	fadd	d0, d0, d1
	nop
	ldr	d1, #811144
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	b	L19a908
L19a900:
	mov	w1, #25856
	movk	w1, #7629, lsl #16
L19a908:
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2301952
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #810268
	adr	x8, #84
	nop
	adrp	x9, #2301952
	add	x9, x9, #2944
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	ldp	x8, x0, [x19, #32]
	str	x8, [sp, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x1, #2301952
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 19a97c   
sub_19a97c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x8, [x0, #32]
	strb	wzr, [x8, #36]
	ldp	x8, x2, [x0, #32]
	ldr	x0, [x8, #88]
	adrp	x8, #2658304
	ldr	x1, [x8, #3776]  // sel removeObject:
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2674688
	ldr	x1, [x8, #1152]  // sel pumpSendQueue
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 19a9c0   
sub_19a9c0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	ldr	x0, [x19, #64]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 19aa00   
sub_19aa00:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #64]
	bl	imp_objc_release
	ldr	x0, [x19, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 19bd38   
sub_19bd38:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2510848  // str "IESIMConversationUtility"
	add	x0, x0, #832
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2510848  // str "asyncGetConversationForIdentifier:completion:"
	add	x0, x0, #864
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L19bdb4
	adrp	x8, #2650112
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L19bdb4
	adrp	x3, #2379776
	add	x3, x3, #3456
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
L19bdb4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L19bddc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L19bdb4
L19bddc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19bde4   
sub_19bde4:
	ldp	x8, x2, [x0, #32]
	ldp	x5, x4, [x0, #56]
	ldr	x3, [x0, #48]
	adrp	x9, #2670592
	ldr	x1, [x9, #1176]  // sel performAtomicSendForEntry:accountUID:generation:completion:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 19be00   
sub_19be00:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2297856
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2506752  // str "AWEIMSendMessageController"
	add	x8, x8, #352
	adrp	x9, #2510848  // str "TTKIMSendMessageController"
	add	x9, x9, #896
	stp	x8, x9, [sp, #24]
	adrp	x21, #2674688
	ldr	x0, [x21, #2592]
	adrp	x8, #2650112
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #24
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2408448  // str "sharedInstance"
	add	x8, x8, #3616
	adrp	x9, #2510848  // str "sharedController"
	add	x9, x9, #928
	stp	x8, x9, [sp]
	adrp	x8, #2412544  // str "shared"
	add	x8, x8, #3424
	str	x8, [sp, #16]
	ldr	x0, [x21, #2592]
	mov	x2, sp
	mov	x1, x19
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2297856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19befc
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue
L19befc:
	bl	imp___stack_chk_fail

// @function 19bf00   
sub_19bf00:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	ldr	x0, [x0, #32]
	ldp	x2, x3, [x20, #40]
	adrp	x8, #2670592
	ldr	x1, [x8, #1080]  // sel evaluateConversationID:accountUID:allowRefresh:
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L19bfb8
	adrp	x8, #2670592
	ldr	x1, [x8, #1208]  // sel isActiveToday
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L19bfb8
	adrp	x8, #2297856
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #804576
	adr	x8, #108
	nop
	str	d0, [sp, #16]
	adrp	x9, #2367488
	add	x9, x9, #560
	stp	x8, x9, [sp, #24]
	ldr	x0, [x20, #56]
	bl	imp_objc_retain
	ldr	x8, [x20, #32]
	stp	x0, x8, [sp, #40]
	ldr	x0, [x20, #64]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #2297856
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L19bfb8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function 19bfd0   
sub_19bfd0:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2666496
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2662400
	ldr	x1, [x8, #1872]  // sel status
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #2666496
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #2666496
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2498560  // str "\u0421\u0435\u0440\u0438\u044f \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u043e \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0430 \u0437\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f\u0448\u043d\u0438\u0439 \u0434\u0435\u043d\u044c!"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	ldp	x0, x8, [x19, #40]
	adrp	x9, #2666496
	ldr	x1, [x9, #552]  // sel journal:
	str	x8, [sp]
	adrp	x2, #2498560  // str "%@: \u0441\u0435\u0440\u0438\u044f \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u043e \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0430 (\u043e\u0433\u043e\u043d\u0451\u043a \u0430\u043a\u0442\u0438\u0432\u0435\u043d)!"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 19c078   
sub_19c078:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	sturh	wzr, [x29, #-50]
	sturb	wzr, [x29, #-51]
	ldp	x20, x21, [x0, #32]
	ldp	x22, x0, [x0, #48]
	adrp	x8, #2666496
	ldr	x1, [x8, #1216]  // sel activeStartTime
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [x19, #56]
	adrp	x8, #2666496
	ldr	x1, [x8, #1224]  // sel endAtTime
	bl	imp_objc_msgSend
	mov	v1.16b, v0.16b
	ldr	x4, [x19, #64]
	adrp	x8, #2666496
	ldr	x1, [x8, #1008]  // sel inspectConversationMessages:currentAccount:activeStartTime:endAtTime:clientMessageID:selfWrote:peerWrote:matchedClientMsg:
	sub	x5, x29, #49
	sub	x6, x29, #50
	sub	x7, x29, #51
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2293760
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #804156
	adr	x8, #208
	nop
	str	d0, [sp, #8]
	adrp	x9, #2375680
	add	x9, x9, #2608
	stp	x8, x9, [sp, #16]
	ldurb	w8, [x29, #-49]
	strb	w8, [sp, #88]
	ldurb	w8, [x29, #-51]
	strb	w8, [sp, #89]
	ldr	x8, [x19, #32]
	str	x8, [sp, #32]
	ldr	x0, [x19, #72]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #80]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	ldr	x0, [x19, #88]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	adrp	x0, #2293760
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret

// @function 19c1d8   
sub_19c1d8:
	sub	sp, sp, #224
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x0
	adrp	x8, #2293760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	ldrb	w8, [x0, #88]
	cbnz	w8, L19c218
	ldrb	w8, [x19, #89]
	cbz	w8, L19c3b4
L19c218:
	adrp	x8, #2490368  // str "windowKey"
	add	x11, x8, #1376
	ldp	x20, x10, [x19, #32]
	adrp	x8, #2494464  // str "state"
	add	x8, x8, #1504
	adrp	x9, #2494464  // str "sent"
	add	x9, x9, #1632
	stp	x10, x9, [sp, #104]
	adrp	x9, #2494464  // str "clientMsgID"
	add	x9, x9, #1536
	stp	x11, x8, [sp, #72]
	ldr	x8, [x19, #48]
	str	x8, [sp, #120]
	adrp	x8, #2494464  // str "ts"
	add	x8, x8, #4064
	stp	x9, x8, [sp, #88]
	adrp	x8, #2670592
	ldr	x22, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #2650112
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #128]
	adrp	x8, #2670592
	ldr	x0, [x8, #2584]
	adrp	x8, #2646016
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #104
	add	x3, sp, #72
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	adrp	x22, #2498560  // str "%@: \u0434\u043e\u0441\u0442\u0430\u0432\u043a\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0430 \u043f\u043e\u0441\u043b\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 \u0434\u0438\u0430\u043b\u043e\u0433\u0430"
	add	x22, x22, #320
	mov	w24, #1
L19c2dc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldp	x3, x4, [x19, #56]
	adrp	x8, #2666496
	ldr	x1, [x8, #1016]  // sel saveLedgerRecord:forCID:account:
	mov	x0, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #72]
	adrp	x8, #2662400
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #72]
	adrp	x8, #2658304
	ldr	x1, [x8, #1872]  // sel status
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #72]
	adrp	x8, #2666496
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldr	x8, [x19, #80]
	adrp	x9, #2666496
	ldr	x1, [x9, #552]  // sel journal:
	str	x8, [sp]
	mov	x2, x22
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-72]
	adrp	x9, #2293760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19c47c
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	add	sp, sp, #224
	ret
L19c3b4:
	adrp	x8, #2490368  // str "windowKey"
	add	x11, x8, #1376
	ldp	x20, x10, [x19, #32]
	adrp	x8, #2494464  // str "state"
	add	x8, x8, #1504
	adrp	x9, #2494464  // str "uncertain"
	add	x9, x9, #1600
	stp	x10, x9, [sp, #40]
	adrp	x9, #2494464  // str "clientMsgID"
	add	x9, x9, #1536
	stp	x11, x8, [sp, #8]
	ldr	x8, [x19, #48]
	str	x8, [sp, #56]
	adrp	x8, #2494464  // str "ts"
	add	x8, x8, #4064
	stp	x9, x8, [sp, #24]
	adrp	x8, #2670592
	ldr	x22, [x8, #2576]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #2650112
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
	adrp	x8, #2670592
	ldr	x0, [x8, #2584]
	adrp	x8, #2646016
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #40
	add	x3, sp, #8
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	adrp	x22, #2498560  // str "%@: \u0440\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u043d\u0435 \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0451\u043d \u2014 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u0430\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u0437\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d\u0430 \u0432\u043e \u0438\u0437\u0431\u0435\u0436\u0430\u043d\u0438\u0435 \u0434\u0443\u0431\u043b\u044f"
	add	x22, x22, #352
	mov	w24, #10
	b	L19c2dc
L19c47c:
	bl	imp___stack_chk_fail

// @function 19c480   
sub_19c480:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	ldr	x0, [x19, #72]
	bl	imp_objc_retain
	ldr	x0, [x19, #80]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 19c4d0   
sub_19c4d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	ldr	x0, [x19, #72]
	bl	imp_objc_retain
	ldr	x0, [x19, #80]
	bl	imp_objc_retain
	ldr	x0, [x19, #88]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 19c528   
sub_19c528:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #88]
	bl	imp_objc_release
	ldr	x0, [x19, #80]
	bl	imp_objc_release
	ldr	x0, [x19, #72]
	bl	imp_objc_release
	ldr	x0, [x19, #64]
	bl	imp_objc_release
	ldr	x0, [x19, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 19d5a4   
sub_19d5a4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1024
	mov	x24, x0
	adrp	x8, #2289664
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	add	x25, x0, #48
	mov	x0, x25
	bl	imp_objc_loadWeakRetained
	mov	x28, x0
	cbz	x0, L19e324
	adrp	x8, #2666496
	ldr	x0, [x8, #2568]
	adrp	x8, #2641920
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2428928  // str "streak.levelUp"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L19e324
	ldr	x20, [x28, #8]
	ldr	x0, [x24, #32]
	adrp	x8, #2662400
	ldr	x19, [x8, #1128]  // sel conversationID
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2641920
	ldr	x26, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2494464  // str "streak.lvl."
	add	x0, x0, #608
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #1040]  // sel stringForKey:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x24, #40]
	adrp	x8, #2641920
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w23, #0, L19e324
	ldr	x20, [x28, #8]
	ldp	x0, x21, [x24, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2494464  // str "streak.lvl."
	add	x0, x0, #608
	str	x26, [sp, #48]
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #32]
	adrp	x8, #2654208
	ldr	x1, [x8, #1896]  // sel nickname
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L19d760
	mov	x0, x20
	bl	imp_objc_retain
	b	L19d778
L19d760:
	ldr	x0, [x24, #32]
	adrp	x8, #2646016
	ldr	x1, [x8, #2408]  // sel uid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19d778:
	str	x0, [sp, #88]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #32]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2502656  // str "AWEStreakPetService"
	add	x0, x0, #1344
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2502656  // str "getStreakPetModelWithConversationID:scene:"
	add	x0, x0, #1376
	bl	imp_NSSelectorFromString
	adrp	x8, #2641920
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	str	x1, [sp, #200]
	cbz	x20, L19d83c
	mov	x21, x0
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L19d83c
	adrp	x8, #2641920
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L19d83c
	mov	x22, #0
L19d7f8:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L19d898
L19d818:
	add	x22, x22, #1
	cmp	x22, #3
	b.ne	L19d7f8
	b	L19d83c
	cmp	w1, #1
	b.ne	L19e368
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L19d818
L19d83c:
	mov	x23, #0
L19d840:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2662400
	ldr	x2, [x8, #1240]  // sel tasks
	mov	x0, x23
	ldr	x1, [sp, #200]
	stp	x25, x24, [sp, #56]
	str	x23, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L19d8b0
	adrp	x8, #2646016
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2494464  // str "tasks"
	add	x2, x2, #672
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L19d8b4
L19d898:
	mov	x23, x0
	b	L19d840
	cmp	w1, #1
	b.ne	L19e368
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L19d8b0:
	mov	x24, #0
L19d8b4:
	adrp	x8, #2666496
	ldr	x0, [x8, #2592]
	adrp	x8, #2641920
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2641920
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2666496
	cbz	w0, L19d8f8
	mov	x0, x24
	bl	imp_objc_retain
	b	L19d930
L19d8f8:
	ldr	x0, [x8, #2584]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L19d938
	adrp	x8, #2650112
	ldr	x1, [x8, #32]  // sel allValues
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19d930:
	mov	x19, x0
	b	L19d93c
L19d938:
	mov	x19, #0
L19d93c:
	adrp	x8, #2666496
	ldr	x0, [x8, #2784]
	adrp	x8, #2641920
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	add	x3, sp, #464
	str	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x19, [sp, #136]
	cbz	x0, L19dff8
	str	x24, [sp, #72]
	str	x28, [sp, #40]
	mov	w28, #0
	str	xzr, [sp, #96]
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	str	x8, [sp, #160]
L19d9b4:
	mov	x21, #0
	adrp	x8, #2646016
	ldr	x9, [x8, #1664]  // sel valueForKey:
	nop
	ldr	x10, [x8, #456]
	nop
	ldr	x8, [x8, #856]
	stp	x10, x8, [sp, #184]
	adrp	x8, #2641920
	ldr	x10, [x8, #2944]  // sel length
	adrp	x8, #2646016
	ldr	x8, [x8, #608]  // sel lowercaseString
	stp	x9, x8, [sp, #144]
	adrp	x8, #2646016
	ldr	x24, [x8, #616]  // sel containsString:
	adrp	x8, #2641920
	ldr	x9, [x8, #2768]  // sel arrayWithObjects:count:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x10, [sp, #168]
	adrp	x8, #2641920
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #112]
L19da10:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #160]
	cmp	x8, x9
	b.eq	L19da2c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L19da2c:
	ldr	x8, [sp, #280]
	ldr	x27, [x8, x21, lsl #3]
	adrp	x8, #2666496
	ldr	x0, [x8, #2584]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L19da88
	mov	x0, x27
	ldr	x1, [sp, #184]
	adrp	x2, #2494464  // str "description"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L19dad4
	mov	x0, x26
	bl	imp_objc_retain
	b	L19daf0
L19da88:
	adrp	x0, #2494464  // str "description_p"
	add	x0, x0, #736
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	w0, L19dacc
	mov	x0, x27
	ldr	x1, [sp, #144]
	adrp	x2, #2494464  // str "description_p"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L19dafc
L19dacc:
	mov	x20, #0
	b	L19dafc
L19dad4:
	mov	x0, x27
	ldr	x1, [sp, #184]
	adrp	x2, #2494464  // str "description_p"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19daf0:
	mov	x20, x0
	mov	x0, x26
	bl	imp_objc_release
L19dafc:
	adrp	x8, #2666496
	ldr	x0, [x8, #2584]
	mov	x26, #0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x26, #0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L19db44
	mov	x26, #0
	mov	x0, x27
	ldr	x1, [sp, #184]
	adrp	x2, #2494464  // str "completed"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	b	L19db84
L19db44:
	mov	x26, #0
	adrp	x0, #2494464  // str "completed"
	add	x0, x0, #768
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x26, #0
	mov	x0, x27
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	w0, L19db94
	mov	x26, #0
	mov	x0, x27
	ldr	x1, [sp, #144]
	adrp	x2, #2494464  // str "completed"
	add	x2, x2, #768
	bl	imp_objc_msgSend
L19db84:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L19db98
L19db94:
	mov	x27, #0
L19db98:
	adrp	x8, #2666496
	ldr	x0, [x8, #2632]
	mov	x26, #0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x26, #0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x27
	ldp	x2, x1, [sp, #192]
	bl	imp_objc_msgSend
	cbz	w0, L19dbf4
	mov	x0, x27
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x22, x0
	b	L19dbf8
L19dbf4:
	mov	w22, #0
L19dbf8:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L19dc08:
	mov	x0, x26
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, ne
	orr	w28, w28, w8
	tbnz	w22, #0, L19df60
	cbz	x0, L19df60
	mov	x0, x26
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	adrp	x8, #2383872  // str ""
	add	x8, x8, #2368
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2437120  // str "\u0441\u0442\u0438\u043a\u0435\u0440"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19dc90
	mov	x0, x27
	mov	x1, x24
	adrp	x2, #2502656  // str "sticker"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	tbz	w0, #0, L19dc98
L19dc90:
	mov	w19, #2
	b	L19df14
L19dc98:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #400]
	adrp	x8, #2502656  // str "\u0432\u0438\u0434\u0435\u043e"
	add	x8, x8, #1440
	str	x8, [sp, #792]
	adrp	x8, #2478080  // str "video"
	add	x8, x8, #1248
	str	x8, [sp, #800]
	adrp	x8, #2502656  // str "\u0444\u043e\u0442\u043e"
	add	x8, x8, #1472
	str	x8, [sp, #808]
	adrp	x8, #2387968  // str "photo"
	add	x8, x8, #2080
	str	x8, [sp, #816]
	adrp	x8, #2502656  // str "\u0433\u043e\u043b\u043e\u0441"
	add	x8, x8, #1504
	str	x8, [sp, #824]
	adrp	x8, #2502656  // str "voice"
	add	x8, x8, #1536
	str	x8, [sp, #832]
	adrp	x8, #2502656  // str "\u0437\u0432\u043e\u043d"
	add	x8, x8, #1568
	str	x8, [sp, #840]
	adrp	x8, #2502656  // str "call"
	add	x8, x8, #1600
	str	x8, [sp, #848]
	adrp	x8, #2502656  // str "snap"
	add	x8, x8, #1632
	str	x8, [sp, #856]
	adrp	x8, #2502656  // str "\u0438\u0441\u0442\u043e\u0440\u0438"
	add	x8, x8, #1664
	str	x8, [sp, #864]
	adrp	x8, #2433024  // str "story"
	add	x8, x8, #864
	str	x8, [sp, #872]
	adrp	x8, #2666496
	ldr	x0, [x8, #2592]
	add	x2, sp, #792
	ldr	x1, [sp, #120]
	mov	w3, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #400
	sub	x3, x29, #224
	ldr	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19ddd0
	ldr	x8, [sp, #416]
	ldr	x22, [x8]
L19dd6c:
	mov	x28, #0
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L19dd78:
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L19dd90
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L19dd90:
	ldr	x8, [sp, #408]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19def8
	add	x28, x28, #1
	cmp	x19, x28
	b.ne	L19dd78
	add	x2, sp, #400
	sub	x3, x29, #224
	mov	x0, x20
	ldr	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19dd6c
L19ddd0:
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	adrp	x8, #2502656  // str "\u0441\u043e\u043e\u0431\u0449"
	add	x8, x8, #1696
	str	x8, [sp, #592]
	adrp	x8, #2445312  // str "message"
	add	x8, x8, #3904
	str	x8, [sp, #600]
	adrp	x8, #2502656  // str "\u043d\u0430\u043f\u0438\u0448"
	add	x8, x8, #1728
	str	x8, [sp, #608]
	adrp	x8, #2387968  // str "text"
	add	x8, x8, #1984
	str	x8, [sp, #616]
	adrp	x8, #2433024  // str "chat"
	add	x8, x8, #2912
	str	x8, [sp, #624]
	adrp	x8, #2502656  // str "\u0447\u0430\u0442"
	add	x8, x8, #1760
	str	x8, [sp, #632]
	adrp	x8, #2502656  // str "\u043e\u0442\u0432\u0435\u0442"
	add	x8, x8, #1792
	str	x8, [sp, #640]
	adrp	x8, #2502656  // str "reply"
	add	x8, x8, #1824
	str	x8, [sp, #648]
	adrp	x8, #2502656  // str "say"
	add	x8, x8, #1856
	str	x8, [sp, #656]
	adrp	x8, #2666496
	ldr	x0, [x8, #2592]
	add	x2, sp, #592
	ldr	x1, [sp, #120]
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #336
	add	x3, sp, #664
	ldr	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19def8
	ldr	x8, [sp, #352]
	ldr	x22, [x8]
L19de94:
	mov	x28, #0
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L19dea0:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L19deb8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L19deb8:
	ldr	x8, [sp, #344]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19df08
	add	x28, x28, #1
	cmp	x19, x28
	b.ne	L19dea0
	add	x2, sp, #336
	add	x3, sp, #664
	mov	x0, x20
	ldr	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19de94
L19def8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x19, #0
	b	L19df14
L19df08:
	mov	x0, x20
	bl	imp_objc_release
	mov	w19, #1
L19df14:
	mov	x0, x27
	bl	imp_objc_release
	cmp	x19, #1
	b.eq	L19df3c
	cmp	x19, #2
	b.ne	L19df4c
	mov	w28, #1
	mov	w8, #1
	str	w8, [sp, #96]
	b	L19df5c
L19df3c:
	mov	w28, #1
	mov	w8, #1
	str	w8, [sp, #100]
	b	L19df5c
L19df4c:
	ldp	x0, x1, [sp, #104]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	w28, #1
L19df5c:
	ldr	x19, [sp, #136]
L19df60:
	mov	x0, x26
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	x8, [sp, #168]
	cmp	x21, x8
	b.ne	L19da10
	b	L19df9c
	mov	x26, #0
	b	L19df84
L19df84:
	cmp	w1, #1
	b.ne	L19e368
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	w22, #0
	b	L19dc08
L19df9c:
	add	x2, sp, #272
	add	x3, sp, #464
	mov	x0, x19
	ldr	x1, [sp, #128]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19d9b4
	mov	x0, x19
	bl	imp_objc_release
	eor	w8, w28, #0x1
	adrp	x9, #2494464  // str "\u0437\u0430\u0434\u0430\u043d\u0438\u0439 \u043d\u0435 \u0432\u0438\u0434\u043d\u043e, \u0442\u0435\u043a\u0441\u0442 \u0438 \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x9, x9, #864
	ldr	w10, [sp, #96]
	orr	w25, w10, w8
	adrp	x10, #2494464  // str "\u0437\u0430\u0434\u0430\u043d\u0438\u044f \u043f\u0438\u0442\u043e\u043c\u0446\u0430 \u043d\u0430\u0439\u0434\u0435\u043d\u044b"
	add	x10, x10, #832
	tst	w28, #0x1
	csel	x21, x10, x9, ne
	ldr	w9, [sp, #100]
	orr	w26, w9, w8
	ldr	x28, [sp, #40]
	ldr	x24, [sp, #72]
	b	L19e010
L19dff8:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #2490368  // str "\u0437\u0430\u0434\u0430\u043d\u0438\u0439 \u043d\u0435 \u0432\u0438\u0434\u043d\u043e, \u0442\u0435\u043a\u0441\u0442 \u0438 \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x21, x21, #864
	mov	w25, #1
	mov	w26, #1
L19e010:
	adrp	x8, #2637824
	ldr	x19, [x8, #3520]  // sel count
	ldr	x20, [sp, #104]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2490368  // str "; \u043d\u0435 \u043f\u043e \u0441\u0438\u043b\u0430\u043c \u043c\u043e\u0434\u0443: "
	add	x8, x8, #896
	cmp	x0, #0
	adrp	x27, #2379776  // str ""
	add	x27, x27, #2368
	csel	x22, x27, x8, eq
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x23, [sp, #88]
	cbz	x0, L19e0a8
	adrp	x8, #2637824
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2396160  // str ", "
	add	x2, x2, #288
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2658304
	ldr	x19, [x8, #552]  // sel journal:
	stp	x22, x0, [sp, #16]
	stp	x23, x21, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: %@%@%@"
	add	x2, x2, #800
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L19e0cc
L19e0a8:
	adrp	x8, #2658304
	ldr	x19, [x8, #552]  // sel journal:
	stp	x22, x27, [sp, #16]
	stp	x23, x21, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: %@%@%@"
	add	x2, x2, #800
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
L19e0cc:
	orr	w8, w25, w26
	ldr	x21, [sp, #104]
	tbz	w8, #0, L19e2fc
	tbz	w26, #0, L19e24c
	adrp	x8, #2637824
	ldr	x21, [x8, #3544]  // sel customText
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	str	x24, [sp, #72]
	cbz	x0, L19e130
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w27, #1
	b	L19e13c
L19e130:
	mov	w27, #0
	adrp	x22, #2379776  // str "\ud83d\udd25"
	add	x22, x22, #3584
L19e13c:
	adrp	x8, #2658304
	ldr	x1, [x8, #1232]  // sel plainTextMessage:
	mov	x0, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [sp, #64]
	ldr	x3, [x8, #32]
	str	xzr, [sp, #264]
	adrp	x8, #2658304
	ldr	x1, [x8, #1248]  // sel sendBuilt:toEntry:why:
	add	x4, sp, #264
	mov	x0, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [sp, #264]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w27, L19e1a4
	mov	x0, x22
	bl	imp_objc_release
L19e1a4:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2490368  // str "\u043d\u0435 \u0443\u0448\u043b\u043e"
	add	x8, x8, #960
	adrp	x9, #2490368  // str "\u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e"
	add	x9, x9, #64
	cmp	w23, #0
	csel	x22, x9, x8, ne
	ldr	x1, [sp, #48]
	ldr	x24, [sp, #72]
	cbz	x21, L19e218
	adrp	x0, #2490368  // str " \u2014 "
	add	x0, x0, #992
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stp	x22, x0, [sp, #8]
	ldr	x23, [sp, #88]
	str	x23, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 %@%@"
	add	x2, x2, #928
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L19e240
L19e218:
	adrp	x8, #2379776  // str ""
	add	x8, x8, #2368
	stp	x22, x8, [sp, #8]
	ldr	x23, [sp, #88]
	str	x23, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 %@%@"
	add	x2, x2, #928
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
L19e240:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [sp, #104]
L19e24c:
	tbz	w25, #0, L19e2fc
	tst	w26, #0x1
	mov	w8, #57600
	movk	w8, #1525, lsl #16
	mov	w9, #49920
	movk	w9, #53405, lsl #16
	csel	x1, x9, x8, ne
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #2285568
	ldr	x8, [x8, #768]
	str	x8, [sp, #208]
	nop
	ldr	d0, #795580
	str	d0, [sp, #216]
	adr	x8, #228
	nop
	adrp	x9, #2355200
	add	x9, x9, #512
	stp	x8, x9, [sp, #224]
	add	x8, sp, #208
	add	x20, x8, #48
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_copyWeak
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #240]
	ldr	x8, [sp, #64]
	ldr	x0, [x8, #32]
	bl	imp_objc_retain
	str	x0, [sp, #248]
	adrp	x1, #2285568
	ldr	x1, [x1, #808]
	add	x2, sp, #208
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
L19e2fc:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L19e324:
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2285568
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19e364
	add	sp, sp, #1024
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L19e364:
	bl	imp___stack_chk_fail
L19e368:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19e370   
sub_19e370:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x0
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L19e4e8
	str	xzr, [sp, #40]
	adrp	x8, #2658304
	ldr	x1, [x8, #840]  // sel buildStickerMessageWithError:
	add	x2, sp, #40
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x20, L19e474
	ldr	x3, [x22, #40]
	str	xzr, [sp, #32]
	adrp	x8, #2658304
	ldr	x1, [x8, #1248]  // sel sendBuilt:toEntry:why:
	add	x4, sp, #32
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x0, [sp, #32]
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x25, [x22, #32]
	adrp	x8, #2490368  // str "\u043d\u0435 \u0443\u0448\u0451\u043b"
	add	x8, x8, #1152
	adrp	x9, #2490368  // str "\u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d"
	add	x9, x9, #1120
	cmp	w24, #0
	csel	x24, x9, x8, ne
	cbz	x0, L19e4a8
	adrp	x8, #2637824
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2490368  // str " \u2014 "
	add	x0, x0, #992
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2658304
	ldr	x1, [x8, #552]  // sel journal:
	stp	x24, x0, [sp, #8]
	str	x25, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: \u0441\u0442\u0438\u043a\u0435\u0440 %@%@"
	add	x2, x2, #1088
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L19e4d0
L19e474:
	ldr	x8, [x22, #32]
	adrp	x9, #2490368  // str "\u043d\u0435\u0442 \u0441\u0442\u0438\u043a\u0435\u0440\u0430"
	add	x9, x9, #1056
	cmp	x21, #0
	csel	x9, x9, x21, eq
	adrp	x10, #2658304
	ldr	x1, [x10, #552]  // sel journal:
	stp	x8, x9, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: \u0441\u0442\u0438\u043a\u0435\u0440 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d (%@)"
	add	x2, x2, #1024
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L19e4d8
L19e4a8:
	adrp	x8, #2658304
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x8, #2379776  // str ""
	add	x8, x8, #2368
	stp	x24, x8, [sp, #8]
	str	x25, [sp]
	adrp	x2, #2490368  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430 \u2192 %@: \u0441\u0442\u0438\u043a\u0435\u0440 %@%@"
	add	x2, x2, #1088
	mov	x0, x19
	bl	imp_objc_msgSend
L19e4d0:
	mov	x0, x23
	bl	imp_objc_release
L19e4d8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L19e4e8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function 19e73c   
sub_19e73c:
	ret

// @function 19e740   
sub_19e740:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #672
	str	x0, [sp, #72]
	add	x19, sp, #272
	adrp	x8, #2285568
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2662400
	ldr	x0, [x8, #2784]
	adrp	x8, #2637824
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	movi	v0.16b, #0
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #2637824
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #232
	str	x0, [sp, #128]
	str	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19e8d8
	mov	x21, x0
	ldr	x8, [sp, #288]
	ldr	x20, [x8]
L19e7ec:
	mov	x28, #0
	adrp	x8, #2658304
	ldr	x22, [x8, #1128]  // sel conversationID
	adrp	x8, #2637824
	ldr	x24, [x8, #2944]  // sel length
	adrp	x8, #2658304
	ldr	x25, [x8, #1056]  // sel isExcluded
	adrp	x8, #2650112
	ldr	x26, [x8, #1872]  // sel status
	adrp	x8, #2637824
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #120]
L19e81c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L19e834
	ldr	x0, [sp, #128]
	bl	imp_objc_enumerationMutation
L19e834:
	ldr	x8, [sp, #280]
	ldr	x23, [x8, x28, lsl #3]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L19e870
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L19e888
L19e870:
	mov	x0, x27
	bl	imp_objc_release
L19e878:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L19e81c
	b	L19e8b8
L19e888:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	cmp	x19, #8
	b.eq	L19e878
	ldp	x0, x1, [sp, #112]
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L19e878
L19e8b8:
	add	x2, sp, #272
	sub	x3, x29, #232
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L19e7ec
L19e8d8:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	add	x19, x8, #40
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	ldr	x24, [sp, #112]
	cbz	x0, L19eeb0
	adrp	x8, #2637824
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x24
	mov	x20, x1
	bl	imp_objc_msgSend
	cbz	x0, L19eba8
	stp	x19, x25, [sp, #48]
	adrp	x0, #2490368  // str "\ud83d\udd25 \u0442\u0435\u0441\u0442 \u043e\u0433\u043e\u043d\u044c\u043a\u0430"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #2662400
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	mov	x0, x24
	bl	imp_objc_retain
	add	x2, sp, #208
	add	x3, sp, #376
	str	x0, [sp, #96]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x19, [sp, #80]
	cbz	x0, L19eb08
	ldr	x8, [sp, #224]
	adrp	x9, #2650112
	ldr	x8, [x8]
	str	x8, [sp, #120]
	adrp	x8, #2637824
	adrp	x10, #2637824
	adrp	x11, #2650112
	adrp	x12, #2641920
L19e9a0:
	mov	x28, #0
	ldr	x22, [x9, #1896]
	ldr	x24, [x8, #2944]
	ldr	x25, [x10, #3936]
	ldr	x8, [x11, #1888]
	str	x8, [sp, #88]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
	ldr	x8, [x12, #2408]
	str	x8, [sp, #64]
L19e9c8:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]
	cmp	x8, x9
	b.eq	L19e9e4
	ldr	x0, [sp, #96]
	bl	imp_objc_enumerationMutation
L19e9e4:
	ldr	x8, [sp, #216]
	ldr	x21, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.eq	L19eaf4
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L19ea40
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L19ea5c
L19ea40:
	mov	x0, x21
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L19ea8c
L19ea5c:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
L19ea6c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L19e9c8
	b	L19eac4
L19ea8c:
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #80]
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #80]
	bl	imp_objc_release
	b	L19ea6c
L19eac4:
	add	x2, sp, #208
	add	x3, sp, #376
	ldp	x0, x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2650112
	adrp	x8, #2637824
	adrp	x10, #2637824
	adrp	x11, #2650112
	adrp	x12, #2641920
	cbnz	x0, L19e9a0
	b	L19eb08
L19eaf4:
	adrp	x2, #2461696  // str "\u2026"
	add	x2, x2, #2688
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
L19eb08:
	ldr	x23, [sp, #96]
	mov	x0, x23
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	ldr	x0, [x8, #32]
	adrp	x8, #2658304
	ldr	x1, [x8, #1168]  // sel dryRunTestMode
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2662400
	ldr	x22, [x8, #2632]
	adrp	x0, #2490368  // str "\u00ab%@\u00bb \u0443\u0439\u0434\u0451\u0442 %lu \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430\u043c \u0441 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u043c: %@.\n\u041f\u043e \u043e\u0434\u043d\u043e\u043c\u0443, \u0441 \u043f\u0430\u0443\u0437\u043e\u0439 \u0432 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434. \u042d\u0442\u043e \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0438\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f.%@"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2396160  // str ", "
	add	x2, x2, #288
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	w26, [sp, #104]
	cbz	w26, L19eca0
	adrp	x0, #2490368  // str "\n\n\u0412\u043a\u043b\u044e\u0447\u0451\u043d \u0431\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u044b\u0439 \u0442\u0435\u0441\u0442\u043e\u0432\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u2014 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u041d\u0415 \u0443\u0439\u0434\u0443\u0442, \u0442\u043e\u043b\u044c\u043a\u043e \u0437\u0430\u043f\u0438\u0441\u044c \u0432 \u0436\u0443\u0440\u043d\u0430\u043b."
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w19, #1
	b	L19ecac
L19eba8:
	adrp	x8, #2662400
	ldr	x21, [x8, #2728]
	adrp	x0, #2490368  // str "\u041e\u0433\u043e\u043d\u044c\u043a\u043e\u0432 \u043d\u0435\u0442"
	add	x0, x0, #1248
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2490368  // str "\u041c\u043e\u0434 \u043d\u0435 \u043d\u0430\u0448\u0451\u043b \u043d\u0438 \u043e\u0434\u043d\u043e\u0433\u043e \u043e\u0433\u043e\u043d\u044c\u043a\u0430 (\u0438\u0441\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u044b\u0435 \u043d\u0435 \u0441\u0447\u0438\u0442\u0430\u044e\u0442\u0441\u044f). \u041e\u0442\u043a\u0440\u043e\u0439 \u00ab\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0435\u00bb, \u0447\u0442\u043e\u0431\u044b TikTok \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b \u0447\u0430\u0442\u044b, \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0435\u0449\u0451 \u0440\u0430\u0437."
	add	x0, x0, #1280
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x0, #2392064  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-240]
	adrp	x20, #2662400
	ldr	x0, [x20, #2592]
	adrp	x8, #2637824
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	mov	x1, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2392064  // str "checkmark"
	add	x8, x8, #256
	stur	x8, [x29, #-248]
	ldr	x0, [x20, #2592]
	sub	x2, x29, #248
	mov	x1, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #2367488
	add	x8, x8, #2736
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x25
	mov	x3, x22
	mov	x4, x26
	mov	x5, x23
	mov	x6, x19
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x19, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L19ee98
L19eca0:
	mov	w19, #0
	adrp	x23, #2379776  // str ""
	add	x23, x23, #2368
L19ecac:
	ldr	x27, [sp, #40]
	adrp	x8, #2641920
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x24, x23, [sp, #16]
	stp	x27, x25, [sp]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	cbz	w19, L19ece4
	mov	x0, x23
	bl	imp_objc_release
L19ece4:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2662400
	ldr	x23, [x8, #2728]
	adrp	x0, #2490368  // str "\u0422\u0435\u0441\u0442-\u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"
	add	x0, x0, #1408
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2490368  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #360]
	adrp	x0, #2392064  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #368]
	adrp	x22, #2662400
	ldr	x0, [x22, #2592]
	adrp	x8, #2637824
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #360
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2408448  // str "paperplane.fill"
	add	x8, x8, #2176
	adrp	x9, #2392064  // str "xmark"
	add	x9, x9, #288
	stp	x8, x9, [sp, #344]
	ldr	x0, [x22, #2592]
	add	x2, sp, #344
	mov	x1, x19
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2285568
	ldr	x8, [x8, #768]
	str	x8, [sp, #136]
	nop
	ldr	d0, #792708
	str	d0, [sp, #144]
	adr	x8, #348
	nop
	adrp	x9, #2367488
	add	x9, x9, #2848
	stp	x8, x9, [sp, #152]
	ldr	x8, [sp, #72]
	ldr	x8, [x8, #32]
	str	x8, [sp, #168]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #176]
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	str	x0, [sp, #184]
	ldr	w8, [sp, #104]
	strb	w8, [sp, #200]
	add	x19, sp, #136
	add	x27, x19, #56
	mov	x0, x27
	ldr	x1, [sp, #48]
	bl	imp_objc_copyWeak
	adrp	x8, #2641920
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x19, [sp]
	mov	x0, x23
	ldr	x25, [sp, #56]
	mov	x2, x25
	mov	x3, x24
	ldr	x19, [sp, #120]
	mov	x4, x19
	mov	x5, x26
	mov	x6, x28
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x24, [sp, #112]
	ldr	x26, [sp, #80]
L19ee98:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L19eeb0:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #2285568
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19ef00
	add	sp, sp, #672
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L19ef00:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19ef1c   
sub_19ef1c:
	ret

// @function 19ef20   
sub_19ef20:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	cbnz	x1, L19f0f0
	mov	x19, x0
	adrp	x8, #4890624
	mov	w9, #1
	strb	w9, [x8, #1416]
	ldp	x20, x21, [x0, #32]
	ldr	x0, [x0, #48]
	adrp	x8, #2637824
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #64]
	adrp	x9, #2490368  // str " (\u0442\u0435\u0441\u0442\u043e\u0432\u044b\u0439 \u0440\u0435\u0436\u0438\u043c, \u0431\u0435\u0437 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438)"
	add	x9, x9, #1504
	adrp	x10, #2379776  // str ""
	add	x10, x10, #2368
	cmp	w8, #0
	csel	x8, x10, x9, eq
	adrp	x9, #2658304
	ldr	x1, [x9, #552]  // sel journal:
	stp	x0, x8, [sp, #8]
	str	x21, [sp]
	adrp	x2, #2490368  // str "\u0422\u0435\u0441\u0442: \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u00ab%@\u00bb %lu \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430\u043c%@"
	add	x2, x2, #1472
	mov	x0, x20
	bl	imp_objc_msgSend
	sub	x21, x29, #96
	stp	xzr, x21, [x29, #-96]
	nop
	ldr	d0, #792892
	stur	d0, [x29, #-80]
	stur	xzr, [x29, #-72]
	sub	x22, x29, #128
	stp	xzr, x22, [x29, #-128]
	stur	d0, [x29, #-112]
	stur	xzr, [x29, #-104]
	add	x23, sp, #128
	stp	xzr, x23, [sp, #128]
	nop
	ldr	d0, #792396
	str	d0, [sp, #144]
	adr	x8, #-49252
	nop
	adr	x9, #-49220
	nop
	stp	x8, x9, [sp, #152]
	str	xzr, [sp, #168]
	ldr	x1, [x19, #32]
	add	x0, sp, #120
	bl	imp_objc_initWeak
	adrp	x8, #2281472
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #792112
	str	d0, [sp, #32]
	adr	x8, #320
	nop
	adrp	x9, #2363392
	add	x9, x9, #2800
	stp	x8, x9, [sp, #40]
	add	x24, sp, #24
	add	x20, x24, #72
	add	x1, sp, #120
	mov	x0, x20
	bl	imp_objc_copyWeak
	str	x21, [sp, #72]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	str	x22, [sp, #80]
	add	x21, x24, #80
	add	x1, x19, #56
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x23, [sp, #88]
	ldrb	w8, [x19, #64]
	strb	w8, [sp, #112]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	ldr	x8, [sp, #136]
	ldr	x0, [x8, #40]
	str	x24, [x8, #40]
	bl	imp_objc_release
	ldr	x8, [sp, #136]
	ldr	x0, [x8, #40]
	ldr	x8, [x0, #16]
	blr	x8
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #120
	bl	imp_objc_destroyWeak
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #96
	mov	w1, #8
	bl	imp__Block_object_dispose
L19f0f0:
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #320
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #120
	bl	imp_objc_destroyWeak
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #96
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19f158   
sub_19f158:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	adrp	x8, #2281472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	add	x0, x0, #72
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L19f274
	ldr	x8, [x20, #48]
	ldr	x8, [x8, #8]
	ldr	x21, [x8, #24]
	ldr	x0, [x20, #32]
	adrp	x8, #2633728
	ldr	x23, [x8, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.hs	L19f280
	ldr	x0, [x20, #32]
	ldr	x8, [x20, #48]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #24]
	add	x9, x2, #1
	str	x9, [x8, #24]
	adrp	x8, #2633728
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2646016
	ldr	x22, [x8, #1896]  // sel nickname
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L19f474
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L19f4a4
	mov	w27, #1
	b	L19f478
L19f274:
	adrp	x8, #4886528
	strb	wzr, [x8, #1416]
	b	L19f820
L19f280:
	adrp	x8, #4886528
	strb	wzr, [x8, #1416]
	ldr	x8, [x20, #56]
	ldr	x8, [x8, #8]
	ldr	x21, [x8, #24]
	ldr	x0, [x20, #32]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2654208
	ldr	x1, [x8, #552]  // sel journal:
	stp	x21, x0, [sp]
	adrp	x2, #2486272  // str "\u0422\u0435\u0441\u0442: \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e %lu \u0438\u0437 %lu"
	add	x2, x2, #1536
	mov	x0, x19
	bl	imp_objc_msgSend
	add	x0, x20, #80
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L19f460
	adrp	x8, #2658304
	ldr	x8, [x8, #2728]
	str	x8, [sp, #24]
	adrp	x0, #2486272  // str "\u0422\u0435\u0441\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d"
	add	x0, x0, #1568
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2658304
	ldr	x26, [x8, #2632]
	adrp	x0, #2486272  // str "\u0423\u0448\u043b\u043e %lu \u0438\u0437 %lu. \u041f\u043e\u0441\u043c\u043e\u0442\u0440\u0438, \u0437\u0430\u0433\u043e\u0440\u0435\u043b\u0441\u044f \u043b\u0438 \u043e\u0433\u043e\u043d\u0451\u043a \u0432 \u0447\u0430\u0442\u0430\u0445; \u043f\u043e\u0434\u0440\u043e\u0431\u043d\u043e\u0441\u0442\u0438 \u2014 \u0432 \u0436\u0443\u0440\u043d\u0430\u043b\u0435 \u043e\u0433\u043e\u043d\u044c\u043a\u0430."
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [x20, #56]
	ldr	x8, [x8, #8]
	ldr	x27, [x8, #24]
	ldr	x0, [x20, #32]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2637824
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x27, x0, [sp]
	mov	x0, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2387968  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #48]
	adrp	x25, #2658304
	ldr	x0, [x25, #2592]
	adrp	x8, #2633728
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2387968  // str "checkmark"
	add	x8, x8, #256
	str	x8, [sp, #40]
	ldr	x0, [x25, #2592]
	add	x2, sp, #40
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #2363392
	add	x8, x8, #2768
	str	x8, [sp]
	ldr	x0, [sp, #24]
	mov	x2, x21
	mov	x3, x22
	mov	x4, x23
	mov	x5, x28
	mov	x6, x27
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L19f460:
	ldr	x8, [x20, #64]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	b	L19f814
L19f474:
	mov	w27, #0
L19f478:
	adrp	x8, #2646016
	ldr	x1, [x8, #1888]  // sel username
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L19f4c0
	mov	x0, x26
	bl	imp_objc_retain
	b	L19f4d8
L19f4a4:
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L19f4e8
L19f4c0:
	adrp	x8, #2637824
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19f4d8:
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L19f4f8
L19f4e8:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L19f4f8:
	mov	x0, x23
	bl	imp_objc_release
	ldrb	w8, [x20, #88]
	cbz	w8, L19f514
	mov	x23, #0
	mov	w8, #1
	b	L19f75c
L19f514:
	adrp	x8, #2654208
	ldr	x23, [x8, #1128]  // sel conversationID
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbnz	x25, L19f714
	adrp	x27, #4886528
	ldr	x24, [x27, #1424]
	cbnz	x24, L19f590
	adrp	x8, #2658304
	ldr	x0, [x8, #2912]
	adrp	x8, #2637824
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x27, #1424]
	str	x0, [x27, #1424]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x24, [x27, #1424]
L19f590:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cmp	x24, #7
	b.gt	L19f6dc
	adrp	x8, #2658304
	ldr	x0, [x8, #2576]
	add	x2, x24, #1
	adrp	x8, #2637824
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x26, [x27, #1424]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x26
	mov	x2, x25
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbnz	x24, L19f69c
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_19bd38
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2654208
	ldr	x1, [x8, #552]  // sel journal:
	str	x22, [sp]
	adrp	x2, #2486272  // str "\u0422\u0435\u0441\u0442 \u2192 %@: \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0434\u0438\u0430\u043b\u043e\u0433 \u0443 TikTok\u2026"
	add	x2, x2, #1632
	mov	x0, x19
	bl	imp_objc_msgSend
L19f69c:
	ldr	x8, [x20, #48]
	ldr	x8, [x8, #8]
	ldr	x9, [x8, #24]
	sub	x9, x9, #1
	str	x9, [x8, #24]
	mov	x0, #0
	mov	w1, #25856
	movk	w1, #7629, lsl #16
	bl	imp_dispatch_time
	ldr	x8, [x20, #64]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #40]
	adrp	x1, #2281472
	ldr	x1, [x1, #808]
	bl	imp_dispatch_after
	b	L19f810
L19f6dc:
	ldr	x24, [x27, #1424]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L19f714:
	ldrb	w8, [x20, #88]
	cbz	w8, L19f724
	mov	x23, #0
	b	L19f75c
L19f724:
	ldr	x2, [x20, #40]
	str	xzr, [sp, #32]
	adrp	x8, #2654208
	ldr	x1, [x8, #1256]  // sel sendTestText:toEntry:why:
	add	x4, sp, #32
	mov	x0, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x0, [sp, #32]
	bl	imp_objc_retain
	mov	x23, x0
	cbz	w24, L19f860
	ldrb	w8, [x20, #88]
L19f75c:
	ldr	x9, [x20, #56]
	ldr	x9, [x9, #8]
	ldr	x10, [x9, #24]
	add	x10, x10, #1
	str	x10, [x9, #24]
	adrp	x9, #2486272  // str "\u043f\u0440\u043e\u0448\u043b\u043e \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 (\u0431\u0435\u0437 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438)"
	add	x9, x9, #1696
	adrp	x10, #2486272  // str "\u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e"
	add	x10, x10, #64
	cmp	w8, #0
	csel	x8, x10, x9, eq
	adrp	x9, #2654208
	ldr	x1, [x9, #552]  // sel journal:
	stp	x22, x8, [sp]
	adrp	x2, #2486272  // str "\u0422\u0435\u0441\u0442 \u2192 %@: %@"
	add	x2, x2, #1664
	mov	x0, x19
	bl	imp_objc_msgSend
	ldrb	w8, [x20, #88]
	cbz	w8, L19f7b8
	mov	w24, #33792
	movk	w24, #6103, lsl #16
	b	L19f7e4
L19f7b8:
	mov	w0, #40
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fmov	d1, #10.00000000
	fdiv	d0, d0, d1
	fmov	d1, #3.50000000
	fadd	d0, d0, d1
	nop
	ldr	d1, #790944
	fmul	d0, d0, d1
	fcvtzs	x24, d0
L19f7e4:
	mov	x0, #0
	mov	x1, x24
	bl	imp_dispatch_time
	ldr	x8, [x20, #64]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #40]
	adrp	x1, #2281472
	ldr	x1, [x1, #808]
	bl	imp_dispatch_after
	mov	x0, x23
	bl	imp_objc_release
L19f810:
	mov	x0, x22
L19f814:
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L19f820:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #2281472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19f8c0
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L19f860:
	mov	w24, #33792
	movk	w24, #6103, lsl #16
	adrp	x8, #2379776  // str "?"
	add	x8, x8, #1152
	cmp	x23, #0
	csel	x2, x8, x23, eq
	adrp	x8, #2633728
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2486272  // str "\u043e\u0448\u0438\u0431\u043a\u0430: "
	add	x0, x0, #1728
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #552]  // sel journal:
	stp	x22, x0, [sp]
	adrp	x2, #2486272  // str "\u0422\u0435\u0441\u0442 \u2192 %@: %@"
	add	x2, x2, #1664
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	b	L19f7e4
L19f8c0:
	bl	imp___stack_chk_fail

// @function 19f8c4   
sub_19f8c4:
	ret

// @function 19f8c8   
sub_19f8c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x0, x20, #64
	ldr	x1, [x19, #64]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x1, x19, #72
	add	x0, x20, #72
	bl	imp_objc_copyWeak
	add	x1, x19, #80
	add	x0, x20, #80
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 19f93c   
sub_19f93c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x20, x0, #72
	add	x0, x0, #80
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #64]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #56]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
