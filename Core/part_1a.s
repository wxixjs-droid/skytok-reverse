// @function 1a016c   
sub_1a016c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1a01e8
	bl	sub_18b3bc
	cbz	w0, L1a01d0
	ldrb	w8, [x19, #33]
	cbz	w8, L1a01d0
	strb	wzr, [x19, #33]
	adrp	x8, #2650112
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x2, #2482176  // str "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043a \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0443 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043b\u043e\u0436\u0435\u043d\u043d\u043e\u0439 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438"
	add	x2, x2, #2016
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2650112
	ldr	x1, [x8, #1328]  // sel syncSettingsWithServerIfPossible
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x2, #2482176  // str "\u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0441\u0435\u0442\u0438"
	add	x2, x2, #2048
	b	L1a01d8
L1a01d0:
	adrp	x2, #2482176  // str "\u0442\u0430\u0439\u043c\u0435\u0440 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"
	add	x2, x2, #2080
L1a01d8:
	adrp	x8, #2650112
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	mov	x0, x19
	bl	imp_objc_msgSend
L1a01e8:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1a0690   
sub_1a0690:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2482176  // str "streakModelsDidUpdateAfterAllFetched:"
	add	x0, x0, #2144
	adr	x1, #432
	nop
	adrp	x2, #4882432
	add	x2, x2, #1448
	bl	sub_1a06d4
	adrp	x0, #2482176  // str "didLoadAllConversations:"
	add	x0, x0, #2176
	adr	x1, #492
	nop
	adrp	x2, #4882432
	add	x2, x2, #1456
	ldp	x29, x30, [sp], #16
	b	sub_1a06d4

// @function 1a06d4   
sub_1a06d4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2473984  // str "AWEStreakManager"
	add	x0, x0, #2656
	bl	imp_NSClassFromString
	cbz	x19, L1a0830
	mov	x22, x0
	mov	x0, x19
	bl	imp_NSSelectorFromString
	cbz	x22, L1a0830
	mov	x23, x0
	cbz	x0, L1a0830
	mov	x0, x22
	mov	x1, x23
	bl	imp_class_getInstanceMethod
	cbz	x0, L1a0830
	mov	x24, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1616]  // sel instanceMethodSignatureForSelector:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1a07a0
	adrp	x8, #2633728
	ldr	x1, [x8, #1912]  // sel numberOfArguments
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L1a07a0
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	adrp	x8, #2633728
	ldr	x1, [x8, #1920]  // sel getArgumentTypeAtIndex:
	mov	w2, #2
	bl	imp_objc_msgSend
	cbz	x0, L1a07a0
	ldrb	w28, [x0]
	cbnz	w28, L1a07a4
	b	L1a0828
L1a07a0:
	mov	w28, #63
L1a07a4:
	adrp	x26, #2113536
	add	x26, x26, #183
L1a07ac:
	sxtb	w27, w28
	mov	x0, x26
	mov	x1, x27
	mov	w2, #8
	bl	imp_memchr
	cbz	x0, L1a07d4
	add	w28, w28, #1
	tst	w28, #0xff
	b.ne	L1a07ac
	b	L1a0828
L1a07d4:
	adrp	x0, #2113536
	add	x0, x0, #1196
	mov	x1, x27
	mov	w2, #9
	bl	imp_memchr
	cbz	x0, L1a0828
	mov	x0, x24
	bl	imp_method_getImplementation
	mov	x26, x0
	mov	x0, x24
	bl	imp_method_getTypeEncoding
	mov	x3, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x21
	bl	imp_class_addMethod
	tbnz	w0, #0, L1a0824
	mov	x0, x24
	mov	x1, x21
	bl	imp_method_setImplementation
L1a0824:
	str	x26, [x20]
L1a0828:
	mov	x0, x25
	bl	imp_objc_release
L1a0830:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 1a0850   
sub_1a0850:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4882432
	ldr	x8, [x8, #1448]
	cbz	x8, L1a086c
	blr	x8
L1a086c:
	adrp	x8, #2654208
	ldr	x0, [x8, #2608]
	adrp	x8, #2629632
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1624]  // sel handleInboxDidFetchChatList
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1a08a8   
sub_1a08a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4882432
	ldr	x8, [x8, #1456]
	cbz	x8, L1a08c4
	blr	x8
L1a08c4:
	adrp	x8, #2654208
	ldr	x0, [x8, #2608]
	adrp	x8, #2629632
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1624]  // sel handleInboxDidFetchChatList
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1a0900   
sub_1a0900:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L1a0964
	mov	x19, x0
	str	wzr, [x0, #40]
	adrp	x8, #2650112
	ldr	x1, [x8, #576]  // sel handleAccountSwitchIfNeeded
	bl	imp_objc_msgSend
	adrp	x8, #2650112
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2650112
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2482176  // str "\u043e\u0442\u043a\u0440\u044b\u0442\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"
	add	x2, x2, #2208
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1a0964:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1a0970   
sub_1a0970:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x2, #2482176  // str "\u0421\u043c\u0435\u043d\u0430 \u043a\u0430\u043b\u0435\u043d\u0434\u0430\u0440\u043d\u043e\u0439 \u0434\u0430\u0442\u044b \u2014 \u043f\u0435\u0440\u0435\u0441\u0447\u0451\u0442 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2482176  // str "\u0441\u043c\u0435\u043d\u0430 \u0434\u0430\u0442\u044b"
	add	x2, x2, #2272
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1a09f8   
sub_1a09f8:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2658304
	ldr	x0, [x8, #224]
	adrp	x8, #2650112
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #552]  // sel journal:
	str	x0, [sp]
	adrp	x2, #2482176  // str "\u0418\u0437\u043c\u0435\u043d\u0438\u043b\u0441\u044f \u0447\u0430\u0441\u043e\u0432\u043e\u0439 \u043f\u043e\u044f\u0441 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 (%@) \u2014 \u043f\u0435\u0440\u0435\u0441\u0447\u0451\u0442 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"
	add	x2, x2, #2304
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2482176  // str "\u0441\u043c\u0435\u043d\u0430 \u0447\u0430\u0441\u043e\u0432\u043e\u0433\u043e \u043f\u043e\u044f\u0441\u0430"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 1a1884   
sub_1a1884:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x3
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2273280
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #781688
	str	d0, [sp, #8]
	adr	x8, #140
	nop
	adrp	x9, #2355200
	add	x9, x9, #2976
	stp	x8, x9, [sp, #16]
	stp	x21, x0, [sp, #32]
	ldp	x8, x0, [x20, #32]
	str	x8, [sp, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2273280
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 1a195c   
sub_1a195c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #2650112
	ldr	x0, [x8, #2808]
	adrp	x8, #2625536
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1a19a8
	ldr	x0, [x19, #32]
	b	L1a19ac
L1a19a8:
	mov	x0, #0
L1a19ac:
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x8, [x19, #40]
	adrp	x9, #2625536
	ldr	x21, [x9, #3960]  // sel statusCode
	cbnz	x8, L1a1a58
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.lt	L1a1a58
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #299
	b.gt	L1a1a58
	ldr	x8, [x19, #48]!
	ldr	x0, [x8, #8]
	adrp	x8, #2629632
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2469888  // str "streak.server.pendingHash"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1a1ab0
	ldr	x8, [x19]
	ldr	x0, [x8, #8]
	adrp	x8, #2629632
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2469888  // str "streak.server.pendingHash"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	w2, #1
	b	L1a1a94
L1a1a58:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #401
	b.eq	L1a1a80
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #403
	b.ne	L1a1a8c
L1a1a80:
	add	x19, x19, #48
	mov	w2, #3
	b	L1a1a94
L1a1a8c:
	add	x19, x19, #48
	mov	w2, #4
L1a1a94:
	ldr	x8, [x19]
	ldr	x0, [x8, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2469888  // str "streak.server.syncState"
	add	x3, x3, #512
	bl	imp_objc_msgSend
L1a1ab0:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1a1cec   
sub_1a1cec:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x1
	adrp	x8, #2273280
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	ldr	x20, [x0, #32]
	adrp	x8, #2478080  // str "scenario"
	add	x8, x8, #3040
	adrp	x9, #2473984  // str "status"
	add	x9, x9, #576
	stp	x8, x9, [sp, #8]
	adrp	x8, #2478080  // str "FAIL"
	add	x8, x8, #3104
	adrp	x9, #2478080  // str "PASS"
	add	x9, x9, #3072
	cmp	w2, #0
	csel	x8, x9, x8, ne
	stp	x1, x8, [sp, #32]
	adrp	x8, #2478080  // str "detail"
	add	x8, x8, #3136
	str	x8, [sp, #24]
	str	x3, [sp, #48]
	adrp	x8, #2650112
	ldr	x21, [x8, #2584]
	adrp	x8, #2625536
	ldr	x22, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #32
	add	x3, sp, #8
	mov	x0, x21
	mov	x1, x22
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #2273280
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a1e04
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
L1a1e04:
	bl	imp___stack_chk_fail

// @function 1a200c   
sub_1a200c:
	ldr	x0, [x0, #32]
	adrp	x8, #2621440
	ldr	x1, [x8, #2896]  // sel settingsChanged
	b	imp_objc_msgSend

// @function 1a2090   
sub_1a2090:
	ldr	x0, [x0, #32]
	adrp	x8, #2641920
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2473984  // str "\u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d \u0441\u043f\u0438\u0441\u043e\u043a \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432 TikTok"
	add	x2, x2, #3968
	b	imp_objc_msgSend

// @function 1a2560   
sub_1a2560:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2646016
	ldr	x8, [x8, #2632]
	ldp	x19, x9, [x0, #32]
	adrp	x10, #2625536
	ldr	x1, [x10, #352]  // sel stringWithFormat:
	str	x9, [sp]
	adrp	x2, #2473984  // str "\u043e\u0431\u043d\u0430\u0440\u0443\u0436\u0435\u043d\u043e \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0435 \u0441\u0435\u0440\u0438\u0438 (%@)"
	add	x2, x2, #4000
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 1a2e54   
sub_1a2e54:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2625536
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x23, #2375680  // str "seen"
	add	x23, x23, #1824
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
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

// @function 1a4ac0   
sub_1a4ac0:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x19, x2
	mov	x22, x0
	adrp	x8, #2260992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_NSClassFromString
	mov	x21, x0
	ldr	x0, [x22, #32]
	adrp	x8, #2469888  // str "\u0435\u0441\u0442\u044c"
	add	x8, x8, #32
	adrp	x9, #2469888  // str "\u041d\u0415\u0422"
	add	x9, x9, #64
	cmp	x21, #0
	csel	x8, x9, x8, eq
	adrp	x9, #2617344
	ldr	x1, [x9, #424]  // sel appendFormat:
	stp	x20, x8, [sp]
	str	x20, [sp, #24]
	adrp	x2, #2469888  // str "\u043a\u043b\u0430\u0441\u0441 %@: %@"
	add	x2, x2, #0
	stp	x1, x22, [sp, #64]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2613248
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x0, [sp, #56]
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a4cdc
	mov	x25, x0
	ldr	x8, [sp, #96]
	ldr	x20, [x8]
L1a4b9c:
	mov	x22, #0
	adrp	x8, #2617344
	ldr	x28, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x19, [x8, #544]
	adrp	x8, #2629632
	ldr	x9, [x8, #1232]  // sel instancesRespondToSelector:
	adrp	x8, #2613248
	ldr	x8, [x8, #2832]  // sel respondsToSelector:
	stp	x8, x9, [sp, #40]
L1a4bc4:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1a4bdc
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L1a4bdc:
	ldr	x8, [sp, #88]
	ldr	x24, [x8, x22, lsl #3]
	mov	x0, x24
	mov	x1, x28
	adrp	x2, #2437120  // str "+"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_NSSelectorFromString
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x21, L1a4c5c
	mov	x0, x21
	cbz	w23, L1a4c70
	ldr	x1, [sp, #40]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x9, [sp, #72]
	ldr	x0, [x9, #32]
	adrp	x9, #2396160  // str "\u043d\u0435\u0442"
	add	x9, x9, #1440
	tbnz	w8, #0, L1a4c94
	b	L1a4c9c
L1a4c5c:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, #32]
	adrp	x9, #2396160  // str "\u043d\u0435\u0442"
	add	x9, x9, #1440
	b	L1a4c9c
L1a4c70:
	ldr	x1, [sp, #48]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x9, [sp, #72]
	ldr	x0, [x9, #32]
	adrp	x9, #2396160  // str "\u043d\u0435\u0442"
	add	x9, x9, #1440
	cbz	w8, L1a4c9c
L1a4c94:
	adrp	x9, #2359296  // str "ok"
	add	x9, x9, #3008
L1a4c9c:
	stp	x24, x9, [sp]
	ldr	x1, [sp, #64]
	adrp	x2, #2469888  // str " | %@ %@"
	add	x2, x2, #96
	bl	imp_objc_msgSend
	add	x22, x22, #1
	cmp	x22, x25
	b.lo	L1a4bc4
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1a4b9c
L1a4cdc:
	ldr	x19, [sp, #56]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	ldr	x0, [x8, #32]
	adrp	x8, #2617344
	ldr	x1, [x8, #1424]  // sel appendString:
	adrp	x2, #2359296  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2260992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a4d4c
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
L1a4d4c:
	bl	imp___stack_chk_fail

// @function 1a4d50   
sub_1a4d50:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x1
	adrp	x8, #2260992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2469888  // str "AWEStreakService"
	add	x0, x0, #128
	bl	imp_NSClassFromString
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2473984  // str "getStreakModelWithConversationID:scene:"
	add	x8, x8, #1920
	adrp	x9, #2473984  // str "getServerStreakModelWithConversationID:scene:"
	add	x9, x9, #1952
	stp	x8, x9, [sp, #64]
	adrp	x8, #2637824
	ldr	x0, [x8, #2592]
	adrp	x8, #2613248
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2613248
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a4ec0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x24, #2097152
	add	x24, x24, #1312
L1a4e14:
	mov	x27, #0
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1a4e20:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1a4e38
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1a4e38:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x25, x0
	mov	x0, x21
	mov	x1, x25
	mov	w2, #64
	mov	x3, x24
	bl	sub_192d68
	cbz	w0, L1a4e80
	mov	x0, x21
	mov	x1, x25
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L1a4ec8
L1a4e80:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L1a4e20
	b	L1a4ea4
	cmp	w1, #1
	b.ne	L1a4f1c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1a4e80
L1a4ea4:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1a4e14
L1a4ec0:
	mov	x25, #0
	b	L1a4ecc
L1a4ec8:
	mov	x25, x0
L1a4ecc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2260992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a4f18
	mov	x0, x25
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L1a4f18:
	bl	imp___stack_chk_fail
L1a4f1c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1a5cb0   
sub_1a5cb0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #2256896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #2633728
	ldr	x0, [x8, #2992]
	adrp	x8, #2613248
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	str	x20, [sp, #24]
	mov	x0, x20
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a5eec
	mov	x21, x0
	str	xzr, [sp, #32]
	ldr	x8, [sp, #128]
	ldr	x19, [x8]
	adrp	x22, #2633728
L1a5d68:
	mov	x20, #0
	adrp	x8, #2609152
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #2613248
	ldr	x8, [x8, #960]  // sel windows
	stp	x23, x8, [sp, #8]
	str	x24, [sp]
L1a5d8c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1a5da4
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L1a5da4:
	ldr	x8, [sp, #120]
	ldr	x26, [x8, x20, lsl #3]
	ldr	x0, [x22, #3000]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1a5ebc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x26
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a5eb4
	mov	x24, x22
	mov	x23, x21
	mov	x22, x19
	ldr	x8, [sp, #64]
	ldr	x25, [x8]
L1a5e1c:
	mov	x21, #0
	adrp	x8, #2613248
	ldr	x27, [x8, #968]  // sel isKeyWindow
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L1a5e30:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1a5e48
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1a5e48:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x21, lsl #3]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	w0, L1a5e8c
	add	x21, x21, #1
	cmp	x19, x21
	b.ne	L1a5e30
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x26
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1a5e1c
	b	L1a5ea4
L1a5e8c:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x27, x0
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	str	x27, [sp, #32]
L1a5ea4:
	mov	x19, x22
	mov	x21, x23
	mov	x22, x24
	ldp	x24, x23, [sp]
L1a5eb4:
	mov	x0, x26
	bl	imp_objc_release
L1a5ebc:
	add	x20, x20, #1
	cmp	x20, x21
	b.lo	L1a5d8c
	add	x2, sp, #112
	sub	x3, x29, #224
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1a5d68
	b	L1a5ef0
L1a5eec:
	str	xzr, [sp, #32]
L1a5ef0:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x8, #2613248
	ldr	x1, [x8, #976]  // sel rootViewController
	ldr	x24, [sp, #32]
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x19, #2609152
	ldr	x22, [x19, #3816]  // sel presentedViewController
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1a5f88
	ldr	x21, [x19, #3816]
L1a5f40:
	mov	x23, x20
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x22, x21
	cbnz	x23, L1a5f40
L1a5f88:
	cbz	x20, L1a5fc4
	adrp	x8, #2633728
	ldr	x0, [x8, #2608]
	adrp	x8, #2609152
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2629632
	ldr	x1, [x8, #1376]  // sel presentSettingsFromViewController:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1a5fc4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2256896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a600c
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1a600c:
	bl	imp___stack_chk_fail

// @function 1a63c8   
sub_1a63c8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, x1
	adrp	x8, #2613248
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #2629632
	ldr	x0, [x9, #2696]
	cmp	x8, #2
	b.ne	L1a641c
	adrp	x8, #2609152
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	nop
	ldr	d0, #763800
	nop
	ldr	d2, #762536
	fmov	d3, #1.00000000
	mov	v1.16b, v0.16b
	bl	imp_objc_msgSend
	b	L1a6428
L1a641c:
	adrp	x8, #2625536
	ldr	x1, [x8, #1384]  // sel systemGroupedBackgroundColor
	bl	imp_objc_msgSend
L1a6428:
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1a6508   
sub_1a6508:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2633728
	ldrsw	x9, [x9, #3964]
	strb	wzr, [x8, x9]
	ldr	x8, [x0, #32]
	adrp	x9, #2633728
	ldrsw	x9, [x9, #3960]
	add	x0, x8, x9
	bl	imp_objc_storeStrong
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x8, [x20, #32]
	adrp	x9, #2633728
	ldrsw	x9, [x9, #3956]
	ldr	x0, [x8, x9]
	adrp	x8, #2605056
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1a88f4   
sub_1a88f4:
	ldr	x0, [x0, #32]
	adrp	x8, #2617344
	ldr	x1, [x8, #1400]  // sel refreshTapped
	b	imp_objc_msgSend

// @function 1a8904   
sub_1a8904:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2609152
	ldr	x1, [x8, #1944]  // sel clearJournal
	bl	imp_objc_msgSend
	ldr	x8, [x19, #40]
	adrp	x9, #2625536
	ldrsw	x9, [x9, #3956]
	ldr	x0, [x8, x9]
	adrp	x8, #2596864
	ldr	x1, [x8, #3464]  // sel reloadData
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1a8c68   
sub_1a8c68:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2621440
	ldr	x0, [x8, #3400]
	adrp	x8, #2244608
	ldr	x8, [x8, #200]
	ldr	x2, [x8]
	adrp	x8, #2617344
	ldr	x1, [x8, #1264]  // sel calendarWithIdentifier:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	adrp	x8, #2600960
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2656]  // sel components:fromDate:
	mov	x0, x20
	mov	w2, #96
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x0, [x8, #2608]
	adrp	x8, #2596864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2664]  // sel hour
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2672]  // sel minute
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #2680]  // sel setScheduledHour:minute:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [x19, #40]
	adrp	x9, #2625536
	ldrsw	x9, [x9, #3956]
	ldr	x0, [x8, x9]
	adrp	x8, #2596864
	ldr	x1, [x8, #3464]  // sel reloadData
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1a8f10   
sub_1a8f10:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	adrp	x8, #2621440
	ldr	x20, [x8, #2608]
	adrp	x8, #2596864
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3544]  // sel customText
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2600960
	ldr	x1, [x8, #2424]  // sel setPlaceholder:
	adrp	x2, #2453504  // str "\ud83d\udd25 | \u0414\u043e\u0431\u0440\u043e\u0435 \u0443\u0442\u0440\u043e!"
	add	x2, x2, #3328
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1a8fc0   
sub_1a8fc0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2613248
	ldr	x1, [x8, #4048]  // sel textFields
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2592768
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2334720  // str "\ud83d\udd25"
	add	x8, x8, #3584
	cmp	x0, #0
	csel	x23, x8, x0, eq
	adrp	x8, #2617344
	ldr	x0, [x8, #2608]
	adrp	x8, #2592768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #1600]  // sel setCustomText:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [x19, #40]
	adrp	x9, #2621440
	ldrsw	x9, [x9, #3956]
	ldr	x0, [x8, x9]
	adrp	x8, #2592768
	ldr	x1, [x8, #3464]  // sel reloadData
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend

// @function 1a946c   
sub_1a946c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2592768
	ldr	x1, [x8, #3496]  // sel stickerID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x23, #2617344
	ldr	x0, [x23, #2608]
	adrp	x8, #2592768
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2592768
	ldr	x1, [x8, #3704]  // sel setSelectedStickerID:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x23, #2608]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2592768
	ldr	x1, [x8, #3672]  // sel setContentType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [x19, #40]
	adrp	x9, #2621440
	ldrsw	x9, [x9, #3956]
	ldr	x0, [x8, x9]
	adrp	x8, #2592768
	ldr	x1, [x8, #3464]  // sel reloadData
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend

// @function 1a9540   
sub_1a9540:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2617344
	ldr	x0, [x8, #2608]
	adrp	x8, #2592768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2592768
	ldr	x1, [x8, #3672]  // sel setContentType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [x19, #32]
	adrp	x9, #2621440
	ldrsw	x9, [x9, #3956]
	ldr	x0, [x8, x9]
	adrp	x8, #2592768
	ldr	x1, [x8, #3464]  // sel reloadData
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1a95ec   
sub_1a95ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #2072576
	add	x0, x0, #3903
	mov	w1, #1
	bl	imp_dlopen
	adrp	x19, #4845568
	str	x0, [x19, #1464]
	cbz	x0, L1a9640
	adrp	x1, #2072576
	add	x1, x1, #3980
	bl	imp_dlsym
	adrp	x8, #4845568
	str	x0, [x8, #1472]
	ldr	x0, [x19, #1464]
	adrp	x1, #2072576
	add	x1, x1, #4016
	bl	imp_dlsym
	adrp	x8, #4845568
	str	x0, [x8, #1480]
L1a9640:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1a964c   
sub_1a964c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1a96b0
	adrp	x0, #2449408  // str "getContentDict"
	add	x0, x0, #3648
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2592768
	ldr	x20, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L1a96b0
	adrp	x0, #2449408  // str "messageType"
	add	x0, x0, #3680
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L1a96b4
L1a96b0:
	mov	w20, #0
L1a96b4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1a96cc   
sub_1a96cc:
	ret

// @function 1a96d0   
sub_1a96d0:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	str	x3, [sp, #32]
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2240512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #2453504  // str "IESIMConversationUtility"
	add	x0, x0, #832
	bl	imp_NSClassFromString
	mov	x24, x0
	adrp	x0, #2441216  // str "AWEIMCoreConversationUtil"
	add	x0, x0, #2496
	bl	imp_NSClassFromString
	mov	x19, x0
	adrp	x0, #2453504  // str "AWEIMShareModel"
	add	x0, x0, #960
	bl	imp_NSClassFromString
	mov	x25, x0
	adrp	x0, #2453504  // str "AWEIMShareAndForwardMessageSender"
	add	x0, x0, #992
	bl	imp_NSClassFromString
	mov	x23, x0
	adrp	x0, #2453504  // str "AWEIMShareTextPayload"
	add	x0, x0, #1024
	bl	imp_NSClassFromString
	mov	x28, x0
	adrp	x0, #2453504  // str "AWEIMShareAndForwardBaseImpl"
	add	x0, x0, #1056
	bl	imp_NSClassFromString
	str	x0, [sp, #16]
	adrp	x0, #2453504  // str "conversationForIdentifier:"
	add	x0, x0, #1088
	bl	imp_NSSelectorFromString
	mov	x26, x0
	adrp	x0, #2453504  // str "awe_convertToChatModel:"
	add	x0, x0, #1120
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x0, #2453504  // str "initWithIMChat:"
	add	x0, x0, #1152
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x0, #2453504  // str "plainPayloadWithText:"
	add	x0, x0, #1184
	bl	imp_NSSelectorFromString
	mov	x27, x0
	adrp	x0, #2453504  // str "sendMessageToShareList:stickerItem:textPayload:source:shareImpl:createGroup:shouldShowTipAfterSendMessage:completion:"
	add	x0, x0, #1216
	bl	imp_NSSelectorFromString
	str	x0, [sp, #24]
	cbz	x19, L1a9918
	cbz	x25, L1a9918
	cbz	x23, L1a9918
	cbz	x28, L1a9918
	adrp	x8, #2592768
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1a9918
	adrp	x8, #2609152
	ldr	x1, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1a9918
	mov	x0, x28
	mov	x1, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	cbz	w0, L1a9918
	mov	x0, x23
	mov	x1, x22
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1a9918
	mov	x0, x24
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L1a987c
	mov	x0, x24
	mov	x1, x26
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L1a9894
L1a987c:
	ldr	x0, [sp, #56]
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1a9940
L1a9894:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1a9934
	mov	x0, x25
	bl	imp_objc_alloc
	mov	x21, x0
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x19, L1a9934
	adrp	x8, #2592768
	ldr	x1, [x8, #2944]  // sel length
	ldr	x0, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L1a996c
	mov	x0, x28
	mov	x1, x27
	ldr	x2, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1a9970
L1a9918:
	ldr	x9, [sp, #32]
	cbz	x9, L1a9af0
	mov	w21, #0
	adrp	x8, #2453504  // str "\u043d\u0435\u0442 API \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u0447\u0435\u0440\u0435\u0437 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb"
	add	x8, x8, #1248
	str	x8, [x9]
	b	L1a9af4
L1a9934:
	adrp	x0, #2453504  // str "\u0447\u0430\u0442 \u043d\u0435 \u043f\u0440\u0435\u0432\u0440\u0430\u0442\u0438\u043b\u0441\u044f \u0432 \u043f\u043e\u043b\u0443\u0447\u0430\u0442\u0435\u043b\u044f"
	add	x0, x0, #1280
	b	L1a994c
L1a9940:
	mov	x26, #0
	adrp	x0, #2445312  // str "\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"
	add	x0, x0, #384
L1a994c:
	ldr	x19, [sp, #32]
	cbz	x19, L1a9964
	bl	imp_objc_retainAutorelease
	mov	w21, #0
	str	x0, [x19]
	b	L1a9a34
L1a9964:
	mov	w21, #0
	b	L1a9a34
L1a996c:
	mov	x20, #0
L1a9970:
	ldr	x8, [sp, #40]
	orr	x8, x8, x20
	cbz	x8, L1a9990
	ldr	x0, [sp, #16]
	cbz	x0, L1a99ac
	bl	imp_objc_alloc_init
	mov	x21, x0
	b	L1a99b0
L1a9990:
	ldr	x9, [sp, #32]
	cbz	x9, L1a9a20
	mov	w21, #0
	adrp	x8, #2453504  // str "\u043d\u0435\u0447\u0435\u0433\u043e \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"
	add	x8, x8, #1312
	str	x8, [x9]
	b	L1a9a24
L1a99ac:
	mov	x21, #0
L1a99b0:
	str	x19, [sp, #64]
	adrp	x8, #2617344
	ldr	x0, [x8, #2592]
	adrp	x8, #2592768
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	xzr, [sp, #8]
	strb	wzr, [sp]
	mov	x0, x23
	ldr	x1, [sp, #24]
	mov	x2, x22
	ldr	x3, [sp, #40]
	mov	x4, x20
	mov	x5, #0
	mov	x6, x21
	mov	w7, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #1
	b	L1a9a24
L1a9a20:
	mov	w21, #0
L1a9a24:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1a9a34:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L1a9af4
	b	L1a9a58
	b	L1a9a58
	b	L1a9a58
	b	L1a9a58
L1a9a58:
	mov	x19, x0
	cmp	w1, #1
	b.ne	L1a9b54
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #32]
	cbz	x8, L1a9ae4
	adrp	x8, #2596864
	ldr	x1, [x8, #576]  // sel reason
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1a9ab4
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	ldr	x8, [sp, #32]
	str	x0, [x8]
	b	L1a9adc
L1a9ab4:
	adrp	x8, #2596864
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	ldr	x8, [sp, #32]
	str	x0, [x8]
	bl	imp_objc_release
L1a9adc:
	mov	x0, x20
	bl	imp_objc_release
L1a9ae4:
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
L1a9af0:
	mov	w21, #0
L1a9af4:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #2240512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a9b48
	mov	x0, x21
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L1a9b48:
	bl	imp___stack_chk_fail
	mov	x19, x0
	bl	imp_objc_end_catch
L1a9b54:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1a9b60   
sub_1a9b60:
	mov	x29, x29
	b	imp_objc_retainAutoreleasedReturnValue

// @function 1a9b68   
sub_1a9b68:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	mov	w0, #17
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2240512
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #748184
	adr	x8, #92
	nop
	str	d0, [sp, #16]
	adrp	x9, #2306048
	add	x9, x9, #2752
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x1, sp, #8
	mov	x0, x20
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1a9c08   
sub_1a9c08:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	str	x0, [sp, #56]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2592768
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #2453504  // str "skytok-im-scan.txt"
	add	x2, x2, #2080
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	adrp	x8, #2596864
	ldr	x1, [x8, #432]  // sel fileSystemRepresentation
	str	x0, [sp, #64]
	bl	imp_objc_msgSend
	adrp	x1, #2072576
	add	x1, x1, #341
	bl	imp_fopen
	mov	x21, x0
	cbz	x0, L1aa298
	adrp	x24, #2617344
	ldr	x0, [x24, #2624]
	adrp	x8, #2592768
	ldr	x19, [x8, #2912]  // sel mainBundle
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2617344
	ldr	x22, [x8, #2632]
	adrp	x8, #2596864
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2338816  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	str	x23, [sp, #48]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2338816  // str "?"
	add	x8, x8, #1152
	cmp	x0, #0
	csel	x10, x8, x0, eq
	adrp	x9, #2596864
	ldr	x23, [x9, #352]  // sel stringWithFormat:
	mov	w8, #176
	adrp	x9, #2334720  // str "2.1.67"
	add	x9, x9, #4064
	stp	x8, x10, [sp, #8]
	str	x9, [sp]
	adrp	x2, #2453504  // str "SkyTok %@ (\u0441\u0431\u043e\u0440\u043a\u0430 %d) \u00b7 TikTok %@ \u00b7 \u0444\u0438\u043b\u044c\u0442\u0440 AWEIM/Chat/Streak/Sticker/TIM"
	add	x2, x2, #2112
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	w1, #1
	mov	x2, x22
	bl	sub_1aa668
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2617344
	ldr	x20, [x8, #2632]
	ldr	x0, [x24, #2624]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #152]  // sel bundlePath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #416]  // sel lastPathComponent
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp]
	adrp	x2, #2453504  // str "/%@/"
	add	x2, x2, #2144
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp__dyld_image_count
	cbz	w0, L1aa2a0
	str	w0, [sp, #124]
	stp	xzr, xzr, [sp, #72]
	mov	w26, #0
	adrp	x8, #2596864
	ldr	x8, [x8, #360]  // sel UTF8String
	str	x8, [sp, #96]
L1a9e1c:
	mov	x0, x26
	bl	imp__dyld_get_image_name
	mov	x19, x0
	cbz	x0, L1aa284
	ldr	x0, [sp, #104]
	bl	imp_objc_retainAutorelease
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x19
	bl	imp_strstr
	cbz	x0, L1aa284
	mov	x0, x19
	adrp	x1, #2076672
	add	x1, x1, #3853
	bl	imp_strstr
	cbnz	x0, L1aa284
	mov	x0, x19
	adrp	x1, #2048000
	add	x1, x1, #3865
	bl	imp_strstr
	cbnz	x0, L1aa284
	stur	wzr, [x29, #-104]
	sub	x1, x29, #104
	mov	x0, x19
	bl	imp_objc_copyClassNamesForImage
	str	x0, [sp, #112]
	cbz	x0, L1aa284
	ldur	w8, [x29, #-104]
	cbz	w8, L1aa27c
	mov	x9, #0
L1a9e98:
	ldr	x8, [sp, #112]
	str	x9, [sp, #128]
	ldr	x20, [x8, x9, lsl #3]
	cbz	x20, L1aa228
	mov	x0, x20
	adrp	x1, #2076672
	add	x1, x1, #3955
	bl	imp_strcasestr
	cbnz	x0, L1a9f20
	mov	x0, x20
	adrp	x1, #2043904
	add	x1, x1, #2416
	bl	imp_strcasestr
	cbnz	x0, L1a9f20
	mov	x0, x20
	adrp	x1, #2064384
	add	x1, x1, #79
	bl	imp_strcasestr
	cbnz	x0, L1a9f20
	mov	x0, x20
	adrp	x1, #2076672
	add	x1, x1, #3961
	bl	imp_strcasestr
	cbnz	x0, L1a9f20
	mov	x0, x20
	adrp	x1, #1839104
	add	x1, x1, #2018
	bl	imp_strcasestr
	cbnz	x0, L1a9f20
	mov	x0, x20
	adrp	x1, #2064384
	add	x1, x1, #762
	bl	imp_strstr
	cbz	x0, L1aa228
L1a9f20:
	mov	x0, x20
	adrp	x1, #1658880
	add	x1, x1, #1549
	mov	w2, #3
	bl	imp_strncmp
	cbz	w0, L1aa228
	bl	imp_objc_autoreleasePoolPush
	str	x0, [sp, #88]
	mov	x0, x20
	bl	imp_objc_getClass
	mov	x19, x0
	cbz	x0, L1aa220
	mov	x0, x20
	adrp	x1, #2064384
	add	x1, x1, #79
	bl	imp_strcasestr
	cbnz	x0, L1a9f8c
	mov	x0, x20
	adrp	x1, #2076672
	add	x1, x1, #3970
	bl	imp_strcasestr
	cbnz	x0, L1a9f8c
	mov	x0, x20
	adrp	x1, #2076672
	add	x1, x1, #3961
	bl	imp_strcasestr
	cbz	x0, L1aa240
L1a9f8c:
	mov	w27, #1
L1a9f90:
	mov	x0, x19
	bl	imp_class_getSuperclass
	mov	x28, x0
	stur	xzr, [x29, #-96]
	stur	wzr, [x29, #-100]
	sub	x1, x29, #92
	mov	x0, x19
	bl	imp_class_copyPropertyList
	mov	x24, x0
	sub	x1, x29, #96
	mov	x0, x19
	bl	imp_class_copyMethodList
	mov	x25, x0
	mov	x0, x19
	bl	imp_object_getClass
	sub	x1, x29, #100
	bl	imp_class_copyMethodList
	mov	x19, x0
	adrp	x8, #2617344
	ldr	x22, [x8, #2632]
	cbz	x28, L1a9ff0
	mov	x0, x28
	bl	imp_class_getName
	b	L1a9ff8
L1a9ff0:
	adrp	x0, #2076672
	add	x0, x0, #4007
L1a9ff8:
	ldp	w9, w8, [x29, #-96]
	ldur	w10, [x29, #-100]
	stp	x9, x10, [sp, #24]
	stp	x0, x8, [sp, #8]
	str	x20, [sp]
	mov	x0, x22
	mov	x1, x23
	adrp	x2, #2449408  // str "@class %s : %s  (\u0441\u0432\u043e\u0439\u0441\u0442\u0432 %u, \u043c\u0435\u0442\u043e\u0434\u043e\u0432 %u+%u)"
	add	x2, x2, #2400
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	w1, #1
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	ldur	w8, [x29, #-92]
	cbz	w8, L1aa0c8
	mov	x28, #0
L1aa050:
	adrp	x8, #2613248
	ldr	x20, [x8, #2632]
	ldr	x0, [x24, x28, lsl #3]
	bl	imp_property_getName
	mov	x22, x0
	ldr	x0, [x24, x28, lsl #3]
	bl	imp_property_getAttributes
	cmp	x0, #0
	adrp	x8, #1650688
	add	x8, x8, #2508
	csel	x8, x8, x0, eq
	stp	x22, x8, [sp]
	mov	x0, x20
	mov	x1, x23
	adrp	x2, #2449408  // str "  @property %s  %s"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	add	x28, x28, #1
	ldur	w8, [x29, #-92]
	cmp	x28, x8
	b.lo	L1aa050
L1aa0c8:
	ldur	w8, [x29, #-100]
	cbz	w8, L1aa150
	mov	x28, #0
L1aa0d4:
	adrp	x8, #2613248
	ldr	x20, [x8, #2632]
	ldr	x0, [x19, x28, lsl #3]
	bl	imp_method_getName
	bl	imp_sel_getName
	mov	x22, x0
	ldr	x0, [x19, x28, lsl #3]
	bl	imp_method_getTypeEncoding
	cmp	x0, #0
	adrp	x8, #1650688
	add	x8, x8, #2508
	csel	x8, x8, x0, eq
	stp	x22, x8, [sp]
	mov	x0, x20
	mov	x1, x23
	adrp	x2, #2449408  // str "  + %s  %s"
	add	x2, x2, #2464
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	add	x28, x28, #1
	ldur	w8, [x29, #-100]
	cmp	x28, x8
	b.lo	L1aa0d4
L1aa150:
	ldur	w8, [x29, #-96]
	cbz	w8, L1aa1d8
	mov	x28, #0
L1aa15c:
	adrp	x8, #2613248
	ldr	x20, [x8, #2632]
	ldr	x0, [x25, x28, lsl #3]
	bl	imp_method_getName
	bl	imp_sel_getName
	mov	x22, x0
	ldr	x0, [x25, x28, lsl #3]
	bl	imp_method_getTypeEncoding
	cmp	x0, #0
	adrp	x8, #1650688
	add	x8, x8, #2508
	csel	x8, x8, x0, eq
	stp	x22, x8, [sp]
	mov	x0, x20
	mov	x1, x23
	adrp	x2, #2449408  // str "  - %s  %s"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	add	x28, x28, #1
	ldur	w8, [x29, #-96]
	cmp	x28, x8
	b.lo	L1aa15c
L1aa1d8:
	cbz	x24, L1aa1e4
	mov	x0, x24
	bl	imp_free
L1aa1e4:
	cbz	x25, L1aa1f0
	mov	x0, x25
	bl	imp_free
L1aa1f0:
	cbz	x19, L1aa1fc
	mov	x0, x19
	bl	imp_free
L1aa1fc:
	ldp	w9, w8, [x29, #-96]
	add	w8, w9, w8
	ldur	w9, [x29, #-100]
	add	w8, w8, w9
	ldr	x9, [sp, #72]
	add	x9, x9, x8
	ldr	x8, [sp, #80]
	add	x8, x8, #1
	stp	x9, x8, [sp, #72]
L1aa220:
	ldr	x0, [sp, #88]
	bl	imp_objc_autoreleasePoolPop
L1aa228:
	ldr	x9, [sp, #128]
	add	x9, x9, #1
	ldur	w8, [x29, #-104]
	cmp	x9, x8
	b.lo	L1a9e98
	b	L1aa27c
L1aa240:
	mov	x0, x20
	adrp	x1, #2072576
	add	x1, x1, #3985
	bl	imp_strcasestr
	cmp	x0, #0
	cset	w27, ne
	b	L1a9f90
	b	L1aa268
	b	L1aa268
	b	L1aa268
L1aa268:
	cmp	w1, #1
	b.ne	L1aa638
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1aa220
L1aa27c:
	ldr	x0, [sp, #112]
	bl	imp_free
L1aa284:
	add	w26, w26, #1
	ldr	w8, [sp, #124]
	cmp	w26, w8
	b.ne	L1a9e1c
	b	L1aa2a4
L1aa298:
	mov	x20, #0
	b	L1aa554
L1aa2a0:
	stp	xzr, xzr, [sp, #72]
L1aa2a4:
	adrp	x2, #2449408  // str "==== \u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 API \u043c\u043e\u0434\u0443\u043b\u044f \u00ab\u0410\u0432\u0442\u043e \u043e\u0433\u043e\u043d\u0451\u043a\u00bb: \u2713 \u0435\u0441\u0442\u044c / \u2717 \u043d\u0435\u0442, \u0441\u0438\u0433\u043d\u0430\u0442\u0443\u0440\u0430 ===="
	add	x2, x2, #2176
	mov	x0, x21
	mov	w1, #1
	bl	sub_1aa668
	mov	x26, #0
	adrp	x27, #2318336
	add	x27, x27, #3488
	mov	w28, #43
	adrp	x19, #2449408  // str "%@ %c[%s %s]  %s  \u2014 %s"
	add	x19, x19, #2208
L1aa2d0:
	ldr	x20, [x27]
	mov	x0, x20
	bl	imp_objc_getClass
	mov	x24, x0
	ldr	x22, [x27, #8]
	mov	x0, x22
	bl	imp_sel_registerName
	mov	x1, x0
	mov	x8, #65506
	movk	x8, #55167, lsl #16
	movk	x8, #27, lsl #32
	lsr	x25, x8, x26
	cbz	x24, L1aa314
	tbnz	w25, #0, L1aa328
	mov	x0, x24
	bl	imp_class_getClassMethod
	b	L1aa330
L1aa314:
	adrp	x8, #2449408  // str "\u2717"
	add	x8, x8, #2272
	adrp	x9, #2072576
	add	x9, x9, #3889
	b	L1aa364
L1aa328:
	mov	x0, x24
	bl	imp_class_getInstanceMethod
L1aa330:
	cbz	x0, L1aa354
	bl	imp_method_getTypeEncoding
	cmp	x0, #0
	adrp	x8, #1650688
	add	x8, x8, #2508
	csel	x9, x8, x0, eq
	adrp	x8, #2449408  // str "\u2713"
	add	x8, x8, #2240
	b	L1aa364
L1aa354:
	adrp	x8, #2449408  // str "\u2717"
	add	x8, x8, #2272
	adrp	x9, #2072576
	add	x9, x9, #3869
L1aa364:
	adrp	x10, #2613248
	ldr	x0, [x10, #2632]
	ldr	x10, [x27, #24]
	stp	x9, x10, [sp, #32]
	stp	x20, x22, [sp, #16]
	tst	x25, #0x1
	mov	w9, #45
	csel	x9, x28, x9, eq
	stp	x8, x9, [sp]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	w1, #1
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	add	x26, x26, #1
	add	x27, x27, #32
	cmp	x26, #39
	b.ne	L1aa2d0
	adrp	x0, #2072576
	add	x0, x0, #621
	bl	imp_objc_getProtocol
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2068480
	add	x0, x0, #2646
	bl	imp_sel_registerName
	mov	x20, x0
	cbz	x19, L1aa41c
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	mov	w3, #1
	bl	imp_protocol_getMethodDescription
	cbz	x0, L1aa434
	mov	x22, x1
	adrp	x8, #2613248
	ldr	x24, [x8, #2632]
	b	L1aa458
L1aa41c:
	mov	x22, #0
	adrp	x8, #2613248
	ldr	x24, [x8, #2632]
L1aa428:
	adrp	x25, #2449408  // str "\u2717"
	add	x25, x25, #2272
	b	L1aa460
L1aa434:
	mov	x0, x19
	mov	x1, x20
	mov	w2, #0
	mov	w3, #1
	bl	imp_protocol_getMethodDescription
	mov	x22, x1
	adrp	x8, #2613248
	ldr	x24, [x8, #2632]
	cbz	x0, L1aa428
L1aa458:
	adrp	x25, #2449408  // str "\u2713"
	add	x25, x25, #2240
L1aa460:
	mov	x0, x20
	bl	imp_sel_getName
	adrp	x8, #2072576
	add	x8, x8, #3909
	cmp	x19, #0
	adrp	x9, #2072576
	add	x9, x9, #3869
	csel	x8, x8, x9, eq
	cmp	x22, #0
	csel	x8, x8, x22, eq
	stp	x25, x0, [sp]
	str	x8, [sp, #16]
	adrp	x2, #2449408  // str "%@ <TTKIMContactStreakService> %s  %s  \u2014 \u0441\u043f\u0438\u0441\u043e\u043a \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432"
	add	x2, x2, #2304
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	w1, #1
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2613248
	ldr	x0, [x8, #2632]
	ldr	x9, [sp, #72]
	ldr	x8, [sp, #80]
	stp	x8, x9, [sp]
	adrp	x2, #2449408  // str "\u0418\u0442\u043e\u0433\u043e \u043f\u0440\u043e\u0441\u043a\u0430\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u043e: \u043a\u043b\u0430\u0441\u0441\u043e\u0432 %lu, \u0441\u0432\u043e\u0439\u0441\u0442\u0432 \u0438 \u043c\u0435\u0442\u043e\u0434\u043e\u0432 %lu"
	add	x2, x2, #2336
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	w1, #1
	mov	x2, x20
	bl	sub_1aa668
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_fclose
	adrp	x8, #2613248
	ldr	x0, [x8, #2792]
	adrp	x8, #2600960
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L1aa554:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L1aa55c:
	adrp	x8, #2613248
	ldr	x0, [x8, #2560]
	adrp	x8, #2449408  // str "\u043e\u0442\u0447\u0451\u0442 \u0437\u0430\u043f\u0438\u0441\u0430\u043d"
	add	x8, x8, #2016
	adrp	x9, #2449408  // str "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0438\u0441\u0430\u0442\u044c \u043e\u0442\u0447\u0451\u0442"
	add	x9, x9, #2048
	cmp	x20, #0
	csel	x8, x9, x8, eq
	adrp	x9, #2588672
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2449408  // str "scanner: %@"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	ldr	x0, [x8, #32]
	cbz	x0, L1aa604
	adrp	x8, #2236416
	ldr	x8, [x8, #768]
	str	x8, [sp, #136]
	nop
	ldr	d0, #745616
	str	d0, [sp, #144]
	adr	x8, #160
	nop
	adrp	x9, #2236416
	add	x9, x9, #2560
	stp	x8, x9, [sp, #152]
	bl	imp_objc_retain
	str	x0, [sp, #168]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #176]
	adrp	x0, #2236416
	ldr	x0, [x0, #808]
	add	x1, sp, #136
	bl	imp_dispatch_async
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
L1aa604:
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
	b	L1aa638
	b	L1aa638
	b	L1aa638
L1aa638:
	cmp	w1, #1
	b.ne	L1aa650
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L1aa55c
L1aa650:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1aa658   
sub_1aa658:
	ldp	x8, x1, [x0, #32]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1aa668   
sub_1aa668:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x21, L1aa6c0
	cbz	x19, L1aa6c0
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #2592768
	ldr	x1, [x8, #360]  // sel UTF8String
	bl	imp_objc_msgSend
	str	x0, [sp]
	adrp	x1, #2072576
	add	x1, x1, #3935
	mov	x0, x21
	bl	imp_fprintf
L1aa6c0:
	cbz	x19, L1aa6d8
	cbz	w20, L1aa6d8
	str	x19, [sp]
	adrp	x0, #2449408  // str "[TT_SCANNER] %@"
	add	x0, x0, #2368
	bl	imp_NSLog
L1aa6d8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 1aa6f0   
sub_1aa6f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L1aa710
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1aa710:
	adrp	x0, #2072576
	add	x0, x0, #4052
	bl	imp_objc_getClass
	adrp	x8, #2609152
	ldr	x1, [x8, #1632]  // sel initWithCurrentUser:peerUser:streakViewInfo:
	adr	x2, #544
	nop
	adrp	x3, #4841472
	add	x3, x3, #1496
	bl	imp_MSHookMessageEx
	adrp	x0, #2056192
	add	x0, x0, #1085
	bl	imp_objc_getClass
	adrp	x8, #2609152
	ldr	x1, [x8, #1640]  // sel setHasFetchedChatList:
	adr	x2, #780
	nop
	adrp	x3, #4841472
	add	x3, x3, #1504
	bl	imp_MSHookMessageEx
	adrp	x0, #2072576
	add	x0, x0, #4075
	bl	imp_objc_getClass
	adrp	x8, #2609152
	ldr	x1, [x8, #1648]  // sel setIdentifier:
	adr	x2, #860
	nop
	adrp	x3, #4841472
	add	x3, x3, #1512
	bl	imp_MSHookMessageEx
	adrp	x0, #2068480
	add	x0, x0, #1300
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x19, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #1656]  // sel createSendStickerMessageModel:scene:awemeModel:attachmentType:referenceVideoAuthorId:
	adr	x2, #960
	nop
	adrp	x3, #4841472
	add	x3, x3, #1520
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1664]  // sel createSendStickerMessageModel:scene:referenceVideo:attachmentType:
	adr	x2, #1144
	nop
	adrp	x3, #4841472
	add	x3, x3, #1528
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1672]  // sel sendMessageTemplateWithStickerModel:
	adr	x2, #1288
	nop
	adrp	x3, #4841472
	add	x3, x3, #1536
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1680]  // sel sendMessageTemplateWithStickerModel:sourceSetID:
	adr	x2, #1360
	nop
	adrp	x3, #4841472
	add	x3, x3, #1544
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1688]  // sel sendMessageTemplateWithStickerItem:
	adr	x2, #1440
	nop
	adrp	x3, #4841472
	add	x3, x3, #1552
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1696]  // sel sendMessageTemplateWithStickerItem:awemeModel:attachmentType:
	adr	x2, #1512
	nop
	adrp	x3, #4841472
	add	x3, x3, #1560
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1704]  // sel sendMessageTemplateWithStickerItem:awemeModel:attachmentType:referenceVideoAuthorId:
	adr	x2, #1628
	nop
	adrp	x3, #4841472
	add	x3, x3, #1568
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2072576
	add	x0, x0, #4094
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #1712]  // sel setFavoriteStickerItems:
	adr	x2, #1756
	nop
	adrp	x3, #4841472
	add	x3, x3, #1576
	bl	imp_MSHookMessageEx
	adrp	x8, #2609152
	ldr	x1, [x8, #1720]  // sel p_endRefreshingWithStickerItems:error:
	adr	x2, #1924
	nop
	adrp	x3, #4841472
	add	x3, x3, #1584
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2056192
	add	x0, x0, #2509
	bl	imp_objc_getClass
	adrp	x8, #2609152
	ldr	x1, [x8, #1728]  // sel updateCurrentUser:
	adr	x2, #2236
	nop
	adrp	x3, #4841472
	add	x3, x3, #1592
	bl	imp_MSHookMessageEx
	adrp	x0, #2076672
	add	x0, x0, #33
	bl	imp_objc_getClass
	adrp	x8, #2609152
	ldr	x1, [x8, #1736]  // sel inAppPushViewWillShow:view:
	adr	x2, #2344
	nop
	adrp	x3, #4841472
	add	x3, x3, #1600
	bl	imp_MSHookMessageEx
	adrp	x0, #2076672
	add	x0, x0, #68
	bl	imp_objc_getClass
	adrp	x8, #2609152
	ldr	x1, [x8, #1744]  // sel setSessionId:
	adr	x2, #2636
	nop
	adrp	x3, #4841472
	add	x3, x3, #1608
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 1aa944   
sub_1aa944:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x4
	mov	x20, x3
	mov	x23, x1
	mov	x24, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #4841472
	ldr	x25, [x8, #1496]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x1, x23
	mov	x2, x19
	mov	x3, x20
	mov	x4, x22
	blr	x25
	mov	x23, x0
	adrp	x8, #2613248
	ldr	x0, [x8, #2608]
	adrp	x8, #2588672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #1752]  // sel noticeSeenForPeer:info:source:
	adrp	x4, #2449408  // str "notice"
	add	x4, x4, #2528
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1aaa00:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
	cmp	w1, #1
	b.ne	L1aaa50
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1aaa00
L1aaa50:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1aaa58   
sub_1aaa58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	adrp	x8, #4841472
	ldr	x8, [x8, #1504]
	blr	x8
	cbz	w19, L1aaab4
	adrp	x8, #2613248
	ldr	x0, [x8, #2608]
	adrp	x8, #2588672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #1624]  // sel handleInboxDidFetchChatList
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1aaab4:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1aaad0   
sub_1aaad0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4841472
	ldr	x8, [x8, #1512]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #2613248
	ldr	x0, [x8, #2608]
	adrp	x8, #2588672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #664]  // sel captureStickerCandidateFromObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1aab44:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1aab44

// @function 1aab64   
sub_1aab64:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
	mov	x24, x0
	mov	x0, x6
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1520]
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	mov	x3, x21
	mov	x4, x20
	mov	x5, x19
	mov	x6, x25
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 1aac38   
sub_1aac38:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x5
	mov	x20, x3
	mov	x21, x2
	mov	x22, x1
	mov	x23, x0
	mov	x0, x4
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1528]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	mov	x3, x20
	mov	x4, x24
	mov	x5, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1aace8   
sub_1aace8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1536]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1aad50   
sub_1aad50:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1544]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	mov	x3, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1aadc0   
sub_1aadc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1552]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1aae28   
sub_1aae28:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x4
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1560]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x23
	mov	x4, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1aaebc   
sub_1aaebc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x4
	mov	x20, x3
	mov	x21, x2
	mov	x22, x1
	mov	x23, x0
	mov	x0, x5
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_1ab438
	adrp	x8, #4841472
	ldr	x8, [x8, #1568]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	mov	x3, x20
	mov	x4, x19
	mov	x5, x24
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 1aaf6c   
sub_1aaf6c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4841472
	ldr	x8, [x8, #1576]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x0, #4845568
	add	x0, x0, #1120
	mov	x1, x21
	bl	imp_objc_storeWeak
	adrp	x8, #2613248
	ldr	x0, [x8, #2608]
	adrp	x8, #2588672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #768]  // sel captureFavoriteItems:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1ab010:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1ab010

// @function 1ab030   
sub_1ab030:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4837376
	ldr	x8, [x8, #1584]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	adrp	x0, #4841472
	add	x0, x0, #1120
	mov	x1, x22
	bl	imp_objc_storeWeak
	adrp	x8, #2588672
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2428928  // str "favoriteStickerItems"
	add	x2, x2, #2496
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2609152
	ldr	x0, [x8, #2608]
	adrp	x8, #2584576
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2609152
	ldr	x0, [x8, #2592]
	adrp	x8, #2584576
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ab120
	adrp	x8, #2584576
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w24, #1
	b	L1ab128
L1ab120:
	mov	w24, #0
	mov	x23, x19
L1ab128:
	adrp	x8, #2605056
	ldr	x1, [x8, #768]  // sel captureFavoriteItems:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w24, L1ab148
	mov	x0, x23
	bl	imp_objc_release
L1ab148:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1ab158:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1ab18c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1ab158
L1ab18c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1ab194   
sub_1ab194:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4837376
	ldr	x8, [x8, #1592]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	bl	sub_1ac44c
	adrp	x8, #2609152
	ldr	x0, [x8, #2608]
	adrp	x8, #2584576
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #576]  // sel handleAccountSwitchIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1ab208:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1ab208

// @function 1ab228   
sub_1ab228:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4837376
	ldr	x8, [x8, #1600]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	adrp	x8, #2609152
	ldr	x0, [x8, #2608]
	adrp	x8, #2584576
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2609152
	ldr	x23, [x8, #2632]
	adrp	x8, #2584576
	ldr	x24, [x8, #2928]  // sel class
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x22, x0, [sp]
	adrp	x2, #2445312  // str "remind push: %@ / %@"
	add	x2, x2, #2560
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #1768]  // sel probe:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1ab344:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1ab344

// @function 1ab374   
sub_1ab374:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4837376
	ldr	x8, [x8, #1608]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x8, #2609152
	ldr	x0, [x8, #2632]
	adrp	x8, #2584576
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1ab418
	adrp	x8, #2609152
	ldr	x0, [x8, #2608]
	adrp	x8, #2584576
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #1776]  // sel noteConversationID:model:
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1ab418:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1ab418

// @function 1ab438   
sub_1ab438:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1ab4a4
	adrp	x8, #2232320
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #741852
	str	d0, [sp, #16]
	adr	x8, #80
	nop
	adrp	x9, #2232320
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #2232320
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L1ab4a4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1ab4bc   
sub_1ab4bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2609152
	ldr	x0, [x8, #2608]
	adrp	x8, #2584576
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #2605056
	ldr	x1, [x8, #1760]  // sel captureOwnStickerFromObject:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1ab51c   
sub_1ab51c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L1ab544
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1ab544:
	adrp	x0, #2072576
	add	x0, x0, #111
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x0, #2072576
	add	x0, x0, #123
	bl	imp_objc_getClass
	mov	x19, x0
	cbz	x21, L1ab5a4
	adrp	x8, #2605056
	ldr	x20, [x8, #1784]  // sel application:performFetchWithCompletionHandler:
	mov	x0, x21
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L1ab5a4
	adrp	x0, #2072576
	add	x0, x0, #111
	bl	imp_objc_getClass
	adr	x2, #136
	nop
	adrp	x3, #4837376
	add	x3, x3, #1616
	mov	x1, x20
	bl	imp_MSHookMessageEx
L1ab5a4:
	cbz	x19, L1ab5e4
	adrp	x8, #2605056
	ldr	x20, [x8, #1792]  // sel application:didReceiveRemoteNotification:fetchCompletionHandler:
	mov	x0, x19
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L1ab5e4
	adrp	x0, #2072576
	add	x0, x0, #123
	bl	imp_objc_getClass
	adr	x2, #620
	nop
	adrp	x3, #4837376
	add	x3, x3, #1624
	mov	x1, x20
	bl	imp_MSHookMessageEx
L1ab5e4:
	mov	x0, #0
	mov	w1, #10240
	movk	w1, #61035, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2232320
	ldr	x1, [x1, #808]
	adrp	x2, #2318336
	add	x2, x2, #640
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_dispatch_after

// @function 1ab614   
sub_1ab614:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	sub	x23, x29, #128
	stp	xzr, x23, [x29, #-128]
	nop
	ldr	d0, #742020
	stur	d0, [x29, #-112]
	mov	w8, #1
	stur	x8, [x29, #-104]
	sub	x26, x29, #160
	stp	xzr, x26, [x29, #-160]
	stur	d0, [x29, #-144]
	sturb	wzr, [x29, #-136]
	sub	x24, x29, #192
	stp	xzr, x24, [x29, #-192]
	stur	d0, [x29, #-176]
	sturb	wzr, [x29, #-168]
	add	x8, sp, #176
	stp	xzr, x8, [sp, #176]
	str	d0, [sp, #192]
	strb	wzr, [sp, #200]
	adrp	x25, #2232320
	ldr	x25, [x25, #768]
	str	x25, [sp, #104]
	nop
	ldr	d8, #741260
	adr	x9, #2000
	nop
	adrp	x10, #2318336
	add	x10, x10, #672
	str	d8, [sp, #112]
	stp	x9, x10, [sp, #120]
	stp	x26, x24, [sp, #144]
	str	x8, [sp, #160]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #136]
	str	x23, [sp, #168]
	adrp	x8, #4837376
	ldr	x27, [x8, #1616]
	str	x25, [sp, #48]
	str	d8, [sp, #56]
	adr	x8, #2216
	nop
	adrp	x9, #2318336
	add	x9, x9, #768
	stp	x8, x9, [sp, #64]
	stp	x23, x26, [sp, #88]
	add	x0, sp, #104
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #80]
	add	x3, sp, #48
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	blr	x27
	str	x25, [sp]
	adr	x8, #2312
	nop
	str	d8, [sp, #8]
	adrp	x9, #2318336
	add	x9, x9, #816
	stp	x8, x9, [sp, #16]
	str	x24, [sp, #40]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #32]
	adrp	x0, #2445312  // str "\u0444\u043e\u043d\u043e\u0432\u043e\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 iOS"
	add	x0, x0, #2624
	mov	x1, sp
	bl	sub_1abbac
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	add	x0, sp, #176
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #192
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #160
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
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
	add	x0, sp, #176
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #192
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #160
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1ab838   
sub_1ab838:
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x21, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #1024]  // sel applicationState
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1aba1c
	sub	x24, x29, #136
	stp	xzr, x24, [x29, #-136]
	nop
	ldr	d0, #741428
	stur	d0, [x29, #-120]
	mov	w8, #1
	stur	x8, [x29, #-112]
	sub	x27, x29, #168
	stp	xzr, x27, [x29, #-168]
	stur	d0, [x29, #-152]
	sturb	wzr, [x29, #-144]
	sub	x25, x29, #200
	stp	xzr, x25, [x29, #-200]
	stur	d0, [x29, #-184]
	sturb	wzr, [x29, #-176]
	add	x8, sp, #184
	stp	xzr, x8, [sp, #184]
	str	d0, [sp, #200]
	strb	wzr, [sp, #208]
	adrp	x26, #2232320
	ldr	x26, [x26, #768]
	str	x26, [sp, #112]
	nop
	ldr	d8, #740668
	adr	x9, #1936
	nop
	adrp	x10, #2318336
	add	x10, x10, #672
	str	d8, [sp, #120]
	stp	x9, x10, [sp, #128]
	stp	x27, x25, [sp, #152]
	str	x8, [sp, #168]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #144]
	str	x24, [sp, #176]
	adrp	x8, #4837376
	ldr	x28, [x8, #1624]
	str	x26, [sp, #56]
	str	d8, [sp, #64]
	adr	x8, #1964
	nop
	adrp	x9, #2318336
	add	x9, x9, #768
	stp	x8, x9, [sp, #72]
	stp	x24, x27, [sp, #96]
	add	x0, sp, #112
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #88]
	add	x4, sp, #56
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	blr	x28
	str	x26, [sp, #8]
	adr	x8, #2056
	nop
	str	d8, [sp, #16]
	adrp	x9, #2318336
	add	x9, x9, #816
	stp	x8, x9, [sp, #24]
	str	x25, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #40]
	adrp	x0, #2445312  // str "\u043f\u0443\u0448 \u0432 \u0444\u043e\u043d\u0435"
	add	x0, x0, #2656
	add	x1, sp, #8
	bl	sub_1abbac
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	add	x0, sp, #184
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #200
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #168
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	L1aba3c
L1aba1c:
	adrp	x8, #4837376
	ldr	x8, [x8, #1624]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blr	x8
L1aba3c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	add	sp, sp, #432
	ret
	mov	x19, x0
	add	x0, sp, #184
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #200
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #168
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1abab8   
sub_1abab8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x22, #2609152
	ldr	x0, [x22, #2992]
	adrp	x8, #2588672
	ldr	x19, [x8, #944]  // sel sharedApplication
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #2
	b.ne	L1abb1c
	adrp	x0, #2445312  // str "\u0437\u0430\u043f\u0443\u0441\u043a \u0432 \u0444\u043e\u043d\u0435"
	add	x0, x0, #2592
	mov	x1, #0
	bl	sub_1abbac
L1abb1c:
	adrp	x8, #2609152
	ldr	x0, [x8, #2608]
	adrp	x8, #2584576
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #1392]  // sel isEnabled
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L1abb9c
	ldr	x0, [x22, #2992]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2232320
	ldr	x8, [x8, #376]
	ldr	d0, [x8]
	adrp	x8, #2605056
	ldr	x1, [x8, #1800]  // sel setMinimumBackgroundFetchInterval:
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1abb9c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1abbac   
sub_1abbac:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	sub	x8, x29, #128
	stp	xzr, x8, [x29, #-128]
	nop
	ldr	d0, #740600
	stur	d0, [x29, #-112]
	sturb	wzr, [x29, #-104]
	add	x21, sp, #112
	stp	xzr, x21, [sp, #112]
	str	d0, [sp, #128]
	adrp	x9, #2232320
	ldr	x9, [x9, #424]
	ldr	x9, [x9]
	adrp	x26, #2232320
	ldr	x26, [x26, #768]
	str	x9, [sp, #136]
	str	x26, [sp, #56]
	nop
	ldr	d8, #739864
	adr	x9, #1412
	nop
	str	d8, [sp, #64]
	adrp	x10, #2297856
	add	x10, x10, #1552
	stp	x9, x10, [sp, #72]
	str	x8, [sp, #96]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #88]
	str	x21, [sp, #104]
	adrp	x25, #2609152
	ldr	x0, [x25, #2608]
	adrp	x8, #2584576
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #1392]  // sel isEnabled
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w23, #0, L1abddc
	adrp	x27, #2609152
	ldr	x0, [x27, #2992]
	adrp	x8, #2588672
	ldr	x23, [x8, #944]  // sel sharedApplication
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x26, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #1444
	nop
	adrp	x9, #2297856
	add	x9, x9, #2752
	stp	x8, x9, [sp, #32]
	add	x0, sp, #56
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #48]
	adrp	x8, #2596864
	ldr	x1, [x8, #2296]  // sel beginBackgroundTaskWithName:expirationHandler:
	adrp	x2, #2445312  // str "skytok.streak"
	add	x2, x2, #2688
	add	x3, sp, #16
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x8, [sp, #120]
	str	x0, [x8, #24]
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4837376
	ldr	w9, [x8, #1632]
	add	w10, w9, #1
	str	w10, [x8, #1632]
	cmp	w9, #5
	b.gt	L1abd7c
	adrp	x8, #2609152
	ldr	x24, [x8, #2560]
	ldr	x0, [x27, #2992]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2588672
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	adrp	x8, #2584576
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x0, [sp]
	adrp	x2, #2445312  // str "streak wake: %@ (app %ld)"
	add	x2, x2, #2720
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1abd7c:
	ldr	x0, [x25, #2608]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2605056
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1abdac:
	mov	x0, #0
	mov	x1, #47616
	movk	x1, #53789, lsl #16
	movk	x1, #5, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #2232320
	ldr	x1, [x1, #808]
	mov	x2, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	b	L1abde8
L1abddc:
	add	x21, sp, #56
	add	x0, sp, #56
	bl	sub_1ac1b0
L1abde8:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	add	x0, sp, #112
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
	mov	x22, x0
	cmp	w1, #1
	b.ne	L1abe64
	mov	x0, x22
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1abdac
	mov	x22, x0
L1abe64:
	add	x0, sp, #112
	mov	w1, #8
	bl	imp__Block_object_dispose
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x22
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1abe88   
sub_1abe88:
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	cbz	w8, L1abeb8
	ldr	x8, [x0, #48]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	cbz	w8, L1abeb8
	ldr	x8, [x0, #56]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L1abebc
L1abeb8:
	ret
L1abebc:
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x8, [x0, #32]
	cbz	x8, L1abeb8
	ldr	x9, [x0, #64]
	ldr	x9, [x9, #8]
	ldr	x1, [x9, #24]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1abee4   
sub_1abee4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #8
	bl	imp__Block_object_assign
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
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 1abf50   
sub_1abf50:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #64]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #56]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1abfa0   
sub_1abfa0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2232320
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #738948
	str	d0, [sp, #8]
	adr	x8, #80
	nop
	adrp	x9, #2318336
	add	x9, x9, #720
	stp	x8, x9, [sp, #16]
	str	x1, [sp, #56]
	ldur	q0, [x0, #40]
	stur	q0, [sp, #40]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x0, #2232320
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

// @function 1ac014   
sub_1ac014:
	ldr	x8, [x0, #56]
	ldr	x9, [x0, #40]
	ldr	x9, [x9, #8]
	str	x8, [x9, #24]
	ldr	x8, [x0, #48]
	ldr	x8, [x8, #8]
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 1ac040   
sub_1ac040:
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 1ac05c   
sub_1ac05c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 1ac098   
sub_1ac098:
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	cbz	w8, L1ac0c8
	ldr	x8, [x0, #48]
	ldr	x8, [x8, #8]
	ldrb	w8, [x8, #24]
	cbz	w8, L1ac0c8
	ldr	x8, [x0, #56]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L1ac0cc
L1ac0c8:
	ret
L1ac0cc:
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x8, [x0, #32]
	cbz	x8, L1ac0c8
	ldr	x9, [x0, #64]
	ldr	x9, [x9, #8]
	ldr	x1, [x9, #24]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 1ac0f4   
sub_1ac0f4:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2228224
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #738608
	str	d0, [sp, #8]
	adr	x8, #80
	nop
	adrp	x9, #2314240
	add	x9, x9, #720
	stp	x8, x9, [sp, #16]
	str	x1, [sp, #56]
	ldur	q0, [x0, #40]
	stur	q0, [sp, #40]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x0, #2228224
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	ret

// @function 1ac168   
sub_1ac168:
	ldr	x8, [x0, #56]
	ldr	x9, [x0, #40]
	ldr	x9, [x9, #8]
	str	x8, [x9, #24]
	ldr	x8, [x0, #48]
	ldr	x8, [x8, #8]
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 1ac194   
sub_1ac194:
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 1ac1b0   
sub_1ac1b0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbnz	w9, L1ac258
	mov	x19, x0
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	cbz	x0, L1ac1ec
	ldr	x8, [x0, #16]
	blr	x8
L1ac1ec:
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x8, [x8, #24]
	adrp	x9, #2228224
	ldr	x9, [x9, #424]
	ldr	x21, [x9]
	cmp	x8, x21
	b.eq	L1ac258
	adrp	x8, #2605056
	ldr	x0, [x8, #2992]
	adrp	x8, #2584576
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #24]
	adrp	x8, #2592768
	ldr	x1, [x8, #2456]  // sel endBackgroundTask:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	str	x21, [x8, #24]
L1ac258:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1ac268   
sub_1ac268:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 1ac274   
sub_1ac274:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2605056
	ldr	x0, [x8, #2560]
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2441216  // str "auth fix init (app-group fallback only, always on)"
	add	x2, x2, #2752
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	ret

// @function 1ac2a0   
sub_1ac2a0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2068480
	add	x0, x0, #242
	bl	imp_objc_getClass
	adrp	x8, #2600960
	ldr	x1, [x8, #1808]  // sel containerURLForSecurityApplicationGroupIdentifier:
	adr	x2, #24
	nop
	adrp	x3, #4833280
	add	x3, x3, #1640
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 1ac2d4   
sub_1ac2d4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4833280
	ldr	x8, [x8, #1640]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1ac334
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	b	L1ac41c
L1ac334:
	adrp	x8, #2580480
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2441216  // str "group.com.zhiliaoapp.shared"
	add	x2, x2, #2784
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1ac418
	adrp	x8, #2584576
	ldr	x1, [x8, #2368]  // sel URLsForDirectory:inDomains:
	mov	x0, x21
	mov	w2, #14
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L1ac3e4
	adrp	x8, #2584576
	ldr	x1, [x8, #2320]  // sel URLByAppendingPathComponent:isDirectory:
	adrp	x2, #2441216  // str "CLDGroupFallback"
	add	x2, x2, #2816
	mov	x0, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x0, x21
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	b	L1ac3f0
L1ac3e4:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, #0
L1ac3f0:
	mov	x0, x22
	bl	imp_objc_release
	b	L1ac41c
	b	L1ac400
L1ac400:
	cmp	w1, #1
	b.ne	L1ac444
	bl	imp_objc_begin_catch
	mov	x0, x20
	bl	imp_objc_retain
	bl	imp_objc_end_catch
L1ac418:
	mov	x23, #0
L1ac41c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
L1ac444:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1ac44c   
sub_1ac44c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4833280
	str	wzr, [x8, #1648]
	adrp	x8, #2605056
	ldr	x0, [x8, #2560]
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2441216  // str "kc: account switch \u2014 keychain trace on again"
	add	x2, x2, #2848
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	ret

// @function 1ac480   
sub_1ac480:
	sub	sp, sp, #432
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	add	x19, sp, #208
	adrp	x8, #2228224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, #2605056
	ldr	x0, [x8, #2624]
	adrp	x8, #2580480
	ldr	x1, [x8, #2912]  // sel mainBundle
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #152]  // sel bundlePath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #432]  // sel fileSystemRepresentation
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2314240
	add	x8, x8, #864
	ldp	q0, q1, [x8, #32]
	stp	q0, q1, [x19, #32]
	ldp	q0, q1, [x8, #64]
	stp	q0, q1, [x19, #64]
	ldp	q0, q1, [x8]
	stp	q0, q1, [x19]
	adrp	x3, #2035712
	add	x3, x3, #3865
	add	x0, sp, #208
	mov	w1, #4
	mov	x2, x22
	bl	sub_3c67c
	adrp	x9, #4833280
	ldr	x8, [x9, #1656]
	cbnz	x8, L1ac564
	adrp	x8, #2228224
	ldr	x8, [x8, #320]
	str	x8, [x9, #1656]
L1ac564:
	adrp	x9, #4833280
	ldr	x8, [x9, #1664]
	cbnz	x8, L1ac57c
	adrp	x8, #2228224
	ldr	x8, [x8, #312]
	str	x8, [x9, #1664]
L1ac57c:
	adrp	x8, #4833280
	ldr	x9, [x8, #1672]
	cbnz	x9, L1ac594
	adrp	x9, #2228224
	ldr	x9, [x9, #336]
	str	x9, [x8, #1672]
L1ac594:
	adrp	x8, #4833280
	ldr	x9, [x8, #1680]
	cbnz	x9, L1ac5ac
	adrp	x9, #2228224
	ldr	x9, [x9, #328]
	str	x9, [x8, #1680]
L1ac5ac:
	adrp	x8, #2605056
	ldr	x8, [x8, #2560]
	adrp	x9, #2580480
	ldr	x1, [x9, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2441216  // str "keychain fix: rebound %d SecItem slots (fallback on -34018, strips access group)"
	add	x2, x2, #2880
	mov	x0, x8
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	adrp	x8, #2228224
	ldr	x8, [x8, #1248]
	adrp	x9, #2228224
	ldr	x9, [x9, #1256]
	ldr	x19, [x8]
	ldr	x28, [x9]
	adrp	x8, #2228224
	ldr	x8, [x8, #1240]
	ldr	x26, [x8]
	stp	x19, x26, [sp, #128]
	adrp	x9, #2441216  // str "skytok.identity.probe"
	add	x9, x9, #2912
	adrp	x8, #2228224
	ldr	x8, [x8, #1192]
	stp	x28, x9, [sp, #168]
	adrp	x9, #2441216  // str "probe"
	add	x9, x9, #2944
	str	x9, [sp, #184]
	adrp	x9, #2228224
	ldr	x9, [x9, #1304]
	ldr	x8, [x8]
	ldr	x9, [x9]
	stp	x8, x9, [sp, #144]
	adrp	x8, #2592768
	ldr	x1, [x8, #2440]  // sel dataUsingEncoding:
	adrp	x0, #2338816  // str "1"
	add	x0, x0, #1856
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #192]
	adrp	x8, #2228224
	ldr	x8, [x8, #1288]
	ldr	x20, [x8]
	str	x20, [sp, #160]
	adrp	x8, #2605056
	ldr	x0, [x8, #2576]
	adrp	x8, #2580480
	ldr	x24, [x8, #2728]  // sel numberWithBool:
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #200]
	adrp	x27, #2605056
	ldr	x0, [x27, #2584]
	adrp	x8, #2580480
	ldr	x23, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #168
	add	x3, sp, #128
	mov	x1, x23
	mov	w4, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	str	xzr, [sp, #72]
	adrp	x8, #4833280
	ldr	x8, [x8, #1664]
	add	x1, sp, #72
	str	x21, [sp, #56]
	mov	x0, x21
	blr	x8
	mov	x22, x0
	mov	w8, #-25299
	cmp	w0, w8
	b.ne	L1ac784
	stp	x19, x26, [sp, #80]
	adrp	x8, #2441216  // str "skytok.identity.probe"
	add	x8, x8, #2912
	stp	x28, x8, [sp, #104]
	str	x20, [sp, #96]
	adrp	x8, #2605056
	ldr	x0, [x8, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #120]
	ldr	x0, [x27, #2584]
	add	x2, sp, #104
	add	x3, sp, #80
	mov	x1, x23
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4833280
	ldr	x8, [x8, #1656]
	add	x1, sp, #72
	mov	x0, x23
	blr	x8
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
L1ac784:
	ldr	x0, [sp, #72]
	cbz	x0, L1ac7c4
	adrp	x8, #2228224
	ldr	x8, [x8, #1160]
	ldr	x2, [x8]
	adrp	x8, #2584576
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #72]
	cbz	x0, L1ac7bc
	bl	imp_CFRelease
L1ac7bc:
	mov	x20, x23
	b	L1ac7cc
L1ac7c4:
	mov	x23, #0
	mov	x20, #0
L1ac7cc:
	adrp	x8, #2584576
	ldr	x26, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2441216  // str "MJ797D8U6F."
	add	x2, x2, #2976
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	eor	w8, w0, #0x1
	adrp	x28, #4833280
	strb	w8, [x28, #1688]
	adrp	x8, #2605056
	ldr	x25, [x8, #2560]
	bl	sub_1ad12c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1ac81c
	mov	w21, #0
	mov	x27, x24
	b	L1ac854
L1ac81c:
	adrp	x8, #2605056
	ldr	x0, [x8, #2624]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2600960
	ldr	x1, [x8, #1816]  // sel bundleIdentifier
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w21, #1
L1ac854:
	adrp	x8, #2326528  // str "?"
	add	x8, x8, #1152
	cmp	x23, #0
	csel	x20, x8, x20, eq
	adrp	x2, #2441216  // str "MJ797D8U6F."
	add	x2, x2, #2976
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2441216  // str " \u2014 re-signed (another team)"
	add	x8, x8, #3072
	adrp	x9, #2441216  // str " \u2014 original TikTok team"
	add	x9, x9, #3040
	cmp	w0, #0
	csel	x8, x9, x8, ne
	ldrb	w9, [x28, #1688]
	adrp	x10, #2441216  // str "stripping ByteDance keychain group on all calls"
	add	x10, x10, #3104
	adrp	x11, #2441216  // str "keeping original keychain group"
	add	x11, x11, #3136
	cmp	w9, #0
	csel	x9, x11, x10, eq
	stp	x8, x9, [sp, #24]
	stp	x20, x22, [sp, #8]
	str	x27, [sp]
	adrp	x2, #2441216  // str "identity: bundle id %@, default keychain group %@ (probe %d)%@ \u2014 %@"
	add	x2, x2, #3008
	mov	x0, x25
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	w21, L1ac8e0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1ac8e0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #2228224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ac930
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	add	sp, sp, #432
	ret
L1ac930:
	bl	imp___stack_chk_fail

// @function 1ac934   
sub_1ac934:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #4833280
	ldrb	w8, [x8, #1688]
	cbz	w8, L1ac974
	mov	x0, x19
	bl	sub_1ace6c
	mov	x23, x0
	b	L1ac978
L1ac974:
	mov	x23, #0
L1ac978:
	adrp	x25, #4833280
	ldr	x8, [x25, #1656]
	cmp	x23, #0
	csel	x0, x19, x23, eq
	mov	x1, x21
	blr	x8
	mov	x20, x0
	cbz	x23, L1ac9a0
	mov	x0, x23
	bl	imp_CFRelease
L1ac9a0:
	mov	w8, #-34018
	cmp	w20, w8
	b.eq	L1ac9c4
	cmn	w20, #50
	mov	w8, #-25243
	ccmp	w20, w8, #4, ne
	mov	x22, x20
	mov	x24, x20
	b.ne	L1aca4c
L1ac9c4:
	mov	x22, x20
	mov	x24, x20
	cbnz	x23, L1aca4c
	mov	x0, x19
	bl	sub_1ace6c
	mov	x22, x20
	mov	x24, x20
	cbz	x0, L1aca4c
	mov	x23, x0
	ldr	x8, [x25, #1656]
	mov	x1, x21
	blr	x8
	mov	x22, x0
	adrp	x8, #4833280
	ldr	w9, [x8, #1692]
	cmp	w9, #19
	b.gt	L1aca3c
	add	w9, w9, #1
	str	w9, [x8, #1692]
	adrp	x8, #2605056
	ldr	x0, [x8, #2560]
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	stp	x20, x22, [sp, #8]
	adrp	x8, #2068480
	add	x8, x8, #561
	str	x8, [sp]
	adrp	x2, #2441216  // str "keychain: %s %d \u2192 stripped group \u2192 %d"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
L1aca3c:
	mov	x0, x23
	bl	imp_CFRelease
	cmp	w22, #0
	csel	w24, wzr, w20, eq
L1aca4c:
	adrp	x0, #1900544
	add	x0, x0, #2378
	mov	x1, x19
	mov	x2, x20
	mov	x3, x22
	bl	sub_1aced0
	mov	x0, x24
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret

// @function 1aca84   
sub_1aca84:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #4833280
	ldrb	w8, [x8, #1688]
	cbz	w8, L1acac0
	mov	x0, x19
	bl	sub_1ace6c
	mov	x22, x0
	b	L1acac4
L1acac0:
	mov	x22, #0
L1acac4:
	adrp	x23, #4833280
	ldr	x8, [x23, #1664]
	cmp	x22, #0
	csel	x0, x19, x22, eq
	mov	x1, x21
	blr	x8
	mov	x20, x0
	cbz	x22, L1acaec
	mov	x0, x22
	bl	imp_CFRelease
L1acaec:
	mov	w8, #-34018
	cmp	w20, w8
	b.eq	L1acb08
	cmn	w20, #50
	mov	w8, #-25243
	ccmp	w20, w8, #4, ne
	b.ne	L1acb0c
L1acb08:
	cbz	x22, L1acb40
L1acb0c:
	adrp	x0, #2068480
	add	x0, x0, #574
	mov	x1, x19
	mov	x2, x20
	mov	x3, x20
	bl	sub_1aced0
L1acb24:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
L1acb40:
	mov	x0, x19
	bl	sub_1ace6c
	cbz	x0, L1acb0c
	mov	x22, x0
	ldr	x8, [x23, #1664]
	mov	x1, x21
	blr	x8
	mov	x21, x0
	adrp	x8, #4833280
	ldr	w9, [x8, #1692]
	cmp	w9, #19
	b.gt	L1acba4
	add	w9, w9, #1
	str	w9, [x8, #1692]
	adrp	x8, #2605056
	ldr	x0, [x8, #2560]
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	stp	x20, x21, [sp, #8]
	adrp	x8, #2068480
	add	x8, x8, #574
	str	x8, [sp]
	adrp	x2, #2441216  // str "keychain: %s %d \u2192 stripped group \u2192 %d"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
L1acba4:
	mov	x0, x22
	bl	imp_CFRelease
	adrp	x0, #2068480
	add	x0, x0, #574
	mov	x1, x19
	mov	x2, x20
	mov	x3, x21
	bl	sub_1aced0
	mov	w8, #-25299
	cmp	w21, w8
	ccmp	w21, #0, #4, ne
	csel	w20, w21, w20, eq
	b	L1acb24

// @function 1acbd8   
sub_1acbd8:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #4833280
	ldrb	w8, [x8, #1688]
	cbz	w8, L1acc14
	mov	x0, x19
	bl	sub_1ace6c
	mov	x22, x0
	b	L1acc18
L1acc14:
	mov	x22, #0
L1acc18:
	adrp	x23, #4833280
	ldr	x8, [x23, #1672]
	cmp	x22, #0
	csel	x0, x19, x22, eq
	mov	x1, x21
	blr	x8
	mov	x20, x0
	cbz	x22, L1acc40
	mov	x0, x22
	bl	imp_CFRelease
L1acc40:
	mov	w8, #-34018
	cmp	w20, w8
	b.eq	L1acc5c
	cmn	w20, #50
	mov	w8, #-25243
	ccmp	w20, w8, #4, ne
	b.ne	L1acc60
L1acc5c:
	cbz	x22, L1acc94
L1acc60:
	adrp	x0, #1699840
	add	x0, x0, #2768
	mov	x1, x19
	mov	x2, x20
	mov	x3, x20
	bl	sub_1aced0
L1acc78:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
L1acc94:
	mov	x0, x19
	bl	sub_1ace6c
	cbz	x0, L1acc60
	mov	x22, x0
	ldr	x8, [x23, #1672]
	mov	x1, x21
	blr	x8
	mov	x21, x0
	adrp	x8, #4833280
	ldr	w9, [x8, #1692]
	cmp	w9, #19
	b.gt	L1accf8
	add	w9, w9, #1
	str	w9, [x8, #1692]
	adrp	x8, #2605056
	ldr	x0, [x8, #2560]
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	stp	x20, x21, [sp, #8]
	adrp	x8, #1699840
	add	x8, x8, #2768
	str	x8, [sp]
	adrp	x2, #2441216  // str "keychain: %s %d \u2192 stripped group \u2192 %d"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
L1accf8:
	mov	x0, x22
	bl	imp_CFRelease
	adrp	x0, #1699840
	add	x0, x0, #2768
	mov	x1, x19
	mov	x2, x20
	mov	x3, x21
	bl	sub_1aced0
	cmp	w21, #0
	csel	w20, wzr, w20, eq
	b	L1acc78

// @function 1acd24   
sub_1acd24:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #4833280
	ldrb	w8, [x8, #1688]
	cbz	w8, L1acd5c
	mov	x0, x19
	bl	sub_1ace6c
	mov	x21, x0
	b	L1acd60
L1acd5c:
	mov	x21, #0
L1acd60:
	adrp	x23, #4833280
	ldr	x8, [x23, #1680]
	cmp	x21, #0
	csel	x0, x19, x21, eq
	blr	x8
	mov	x20, x0
	cbz	x21, L1acd84
	mov	x0, x21
	bl	imp_CFRelease
L1acd84:
	mov	w8, #-34018
	cmp	w20, w8
	b.eq	L1acda0
	cmn	w20, #50
	mov	w8, #-25243
	ccmp	w20, w8, #4, ne
	b.ne	L1acda4
L1acda0:
	cbz	x21, L1acdd8
L1acda4:
	adrp	x0, #1847296
	add	x0, x0, #1427
	mov	x1, x19
	mov	x2, x20
	mov	x3, x20
	bl	sub_1aced0
L1acdbc:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
L1acdd8:
	mov	x0, x19
	bl	sub_1ace6c
	cbz	x0, L1acda4
	mov	x22, x0
	ldr	x8, [x23, #1680]
	blr	x8
	mov	x21, x0
	adrp	x8, #4833280
	ldr	w9, [x8, #1692]
	cmp	w9, #19
	b.gt	L1ace38
	add	w9, w9, #1
	str	w9, [x8, #1692]
	adrp	x8, #2605056
	ldr	x0, [x8, #2560]
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	stp	x20, x21, [sp, #8]
	adrp	x8, #1847296
	add	x8, x8, #1427
	str	x8, [sp]
	adrp	x2, #2441216  // str "keychain: %s %d \u2192 stripped group \u2192 %d"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
L1ace38:
	mov	x0, x22
	bl	imp_CFRelease
	adrp	x0, #1847296
	add	x0, x0, #1427
	mov	x1, x19
	mov	x2, x20
	mov	x3, x21
	bl	sub_1aced0
	mov	w8, #-25300
	cmp	w21, w8
	ccmp	w21, #0, #4, ne
	csel	w20, w21, w20, eq
	b	L1acdbc

// @function 1ace6c   
sub_1ace6c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	cbz	x0, L1acec0
	adrp	x8, #2228224
	ldr	x8, [x8, #1160]
	ldr	x19, [x8]
	mov	x0, x20
	mov	x1, x19
	bl	imp_CFDictionaryContainsKey
	cbz	w0, L1acebc
	mov	x0, #0
	mov	x1, #0
	mov	x2, x20
	bl	imp_CFDictionaryCreateMutableCopy
	mov	x20, x0
	mov	x1, x19
	bl	imp_CFDictionaryRemoveValue
	b	L1acec0
L1acebc:
	mov	x20, #0
L1acec0:
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1aced0   
sub_1aced0:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #4833280
	ldr	w9, [x8, #1648]
	cmp	w9, #79
	b.le	L1acf18
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
L1acf18:
	mov	x24, x3
	mov	x22, x2
	mov	x25, x1
	mov	x20, x0
	add	w9, w9, #1
	str	w9, [x8, #1648]
	adrp	x8, #2605056
	ldr	x21, [x8, #2560]
	adrp	x8, #2228224
	ldr	x8, [x8, #1248]
	ldr	x1, [x8]
	mov	x0, x25
	bl	sub_1ad058
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2228224
	ldr	x8, [x8, #1240]
	ldr	x1, [x8]
	mov	x0, x25
	bl	sub_1ad058
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2228224
	ldr	x8, [x8, #1160]
	ldr	x1, [x8]
	mov	x0, x25
	bl	sub_1ad058
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	w24, w22
	b.ne	L1acfd0
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #2322432  // str ""
	add	x8, x8, #2368
	stp	x24, x8, [sp, #32]
	stp	x23, x25, [sp, #16]
	stp	x20, x19, [sp]
	adrp	x2, #2441216  // str "kc %s class=%@ svc=%@ group=%@ \u2192 %d%@"
	add	x2, x2, #3168
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L1ad028
L1acfd0:
	adrp	x8, #2605056
	ldr	x0, [x8, #2632]
	adrp	x8, #2584576
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x24, [sp]
	adrp	x2, #2441216  // str " \u2192 %d"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #2712]  // sel log:
	stp	x22, x0, [sp, #32]
	stp	x23, x25, [sp, #16]
	stp	x20, x19, [sp]
	adrp	x2, #2437120  // str "kc %s class=%@ svc=%@ group=%@ \u2192 %d%@"
	add	x2, x2, #3168
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1ad028:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_release

// @function 1ad058   
sub_1ad058:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	cbz	x0, L1ad0f8
	bl	imp_CFDictionaryGetValue
	cbz	x0, L1ad0f8
	mov	x19, x0
	bl	imp_CFGetTypeID
	mov	x20, x0
	bl	imp_CFStringGetTypeID
	cmp	x20, x0
	b.ne	L1ad0f8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #48
	b.ls	L1ad114
	adrp	x8, #2580480
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x19
	mov	w2, #48
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #2400256  // str "\u2026"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L1ad120
L1ad0f8:
	adrp	x20, #2318336  // str "-"
	add	x20, x20, #4000
L1ad100:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L1ad114:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
L1ad120:
	mov	x0, x19
	bl	imp_objc_release
	b	L1ad100

// @function 1ad12c   
sub_1ad12c:
	adrp	x8, #4829184
	ldr	x0, [x8, #1696]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 1ad138   
sub_1ad138:
	adrp	x8, #4829184
	ldr	x8, [x8, #1704]
	cmp	x8, #0
	cset	w0, ne
	ret

// @function 1ad14c   
sub_1ad14c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4829184
	ldr	x8, [x8, #1712]
	cmn	x8, #1
	b.ne	L1ad16c
L1ad164:
	ldp	x29, x30, [sp], #16
	ret
L1ad16c:
	adrp	x0, #4829184
	add	x0, x0, #1712
	adrp	x1, #2310144
	add	x1, x1, #960
	bl	imp_dispatch_once
	b	L1ad164

// @function 1ad184   
sub_1ad184:
	sub	sp, sp, #192
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2224128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #2600960
	ldr	x0, [x8, #2624]
	adrp	x8, #2576384
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2600960
	ldr	x20, [x8, #2584]
	adrp	x8, #2592768
	ldr	x21, [x8, #152]  // sel bundlePath
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #2437120  // str "Info.plist"
	add	x2, x2, #3296
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2592768
	ldr	x1, [x8, #368]  // sel dictionaryWithContentsOfFile:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2580480
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2437120  // str "CFBundleIdentifier"
	add	x2, x2, #3328
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	adrp	x25, #4829184
	ldr	x8, [x25, #1696]
	str	x0, [x25, #1696]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [x25, #1696]
	adrp	x8, #2600960
	ldr	x0, [x8, #2632]
	adrp	x8, #2576384
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, L1ad4c0
	ldr	x0, [x25, #1696]
	adrp	x8, #2576384
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1ad4c0
	adrp	x2, #2437120  // str "CFBundleExecutable"
	add	x2, x2, #3360
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2342912  // str "TikTok"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L1ad4c0
	adrp	x0, #4829184
	add	x0, x0, #1704
	mov	x1, x22
	bl	imp_objc_storeStrong
	bl	imp_CFBundleGetMainBundle
	adrp	x8, #4829184
	str	x0, [x8, #1720]
	bl	imp_CFBundleGetInfoDictionary
	bl	sub_1ad508
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1ad364
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x8, #4829184
	str	x0, [x8, #1728]
L1ad364:
	adrp	x0, #2064384
	add	x0, x0, #652
	bl	imp_objc_getClass
	mov	x23, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #1816]  // sel bundleIdentifier
	adr	x2, #596
	nop
	adrp	x3, #4829184
	add	x3, x3, #1736
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adr	x2, #632
	nop
	adrp	x3, #4829184
	add	x3, x3, #1744
	mov	x0, x23
	bl	imp_MSHookMessageEx
	adrp	x8, #2580480
	ldr	x1, [x8, #448]  // sel infoDictionary
	adr	x2, #756
	nop
	adrp	x3, #4829184
	add	x3, x3, #1752
	mov	x0, x23
	bl	imp_MSHookMessageEx
	adrp	x8, #2596864
	ldr	x1, [x8, #1824]  // sel localizedInfoDictionary
	adr	x2, #828
	nop
	adrp	x3, #4829184
	add	x3, x3, #1760
	mov	x0, x23
	bl	imp_MSHookMessageEx
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	str	q0, [sp, #80]
	adrp	x8, #2064384
	add	x8, x8, #661
	adr	x9, #892
	nop
	stp	x8, x9, [sp, #32]
	adrp	x8, #2064384
	add	x10, x8, #683
	adr	x8, #904
	nop
	stp	x10, x8, [sp, #56]
	adrp	x8, #2064384
	add	x8, x8, #720
	adr	x9, #984
	nop
	str	x8, [sp, #80]
	stp	x9, xzr, [sp, #88]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #432]  // sel fileSystemRepresentation
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x3, #2031616
	add	x3, x3, #3865
	add	x0, sp, #32
	mov	w1, #3
	bl	sub_3c67c
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2600960
	ldr	x0, [x8, #2560]
	ldr	x8, [x25, #1696]
	adrp	x9, #2576384
	ldr	x1, [x9, #2712]  // sel log:
	adrp	x9, #2437120  // str "com.zhiliaoapp.musically"
	add	x9, x9, #3264
	stp	x9, x23, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2437120  // str "bundle compatibility: installed=%@ runtime=%@ CF slots=%d; signature unchanged"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1ad4c0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2224128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ad504
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	add	sp, sp, #192
	ret
L1ad504:
	bl	imp___stack_chk_fail

// @function 1ad508   
sub_1ad508:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1ad57c
	adrp	x8, #2580480
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2437120  // str "CFBundleIdentifier"
	add	x2, x2, #3328
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #904]  // sel isEqual:
	adrp	x2, #2437120  // str "com.zhiliaoapp.musically"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L1ad584
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	b	L1ad5b4
L1ad57c:
	mov	x20, #0
	b	L1ad5b4
L1ad584:
	adrp	x8, #2580480
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x2, #2437120  // str "com.zhiliaoapp.musically"
	add	x2, x2, #3264
	adrp	x3, #2437120  // str "CFBundleIdentifier"
	add	x3, x3, #3328
	bl	imp_objc_msgSend
L1ad5b4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1ad5d0   
sub_1ad5d0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4829184
	ldr	x8, [x8, #1704]
	cmp	x8, x0
	b.eq	L1ad600
	adrp	x8, #4829184
	ldr	x8, [x8, #1736]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1ad608
L1ad600:
	adrp	x0, #2437120  // str "com.zhiliaoapp.musically"
	add	x0, x0, #3264
L1ad608:
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1ad610   
sub_1ad610:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4829184
	ldr	x8, [x8, #1704]
	cmp	x8, x21
	b.ne	L1ad66c
	adrp	x8, #2576384
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2437120  // str "CFBundleIdentifier"
	add	x2, x2, #3328
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L1ad66c
	adrp	x20, #2437120  // str "com.zhiliaoapp.musically"
	add	x20, x20, #3264
	b	L1ad690
L1ad66c:
	adrp	x8, #4829184
	ldr	x8, [x8, #1744]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L1ad690:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1ad6ac   
sub_1ad6ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	adrp	x8, #4829184
	ldr	x8, [x8, #1752]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4829184
	ldr	x8, [x8, #1704]
	cmp	x8, x20
	b.eq	L1ad6ec
	bl	imp_objc_retain
	b	L1ad6f8
L1ad6ec:
	bl	sub_1ad508
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1ad6f8:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1ad714   
sub_1ad714:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	adrp	x8, #4829184
	ldr	x8, [x8, #1760]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4829184
	ldr	x8, [x8, #1704]
	cmp	x0, #0
	ccmp	x8, x20, #0, ne
	b.eq	L1ad758
	bl	imp_objc_retain
	b	L1ad764
L1ad758:
	bl	sub_1ad508
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1ad764:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1ad780   
sub_1ad780:
	adrp	x8, #4829184
	ldr	x8, [x8, #1720]
	cmp	x8, x0
	b.eq	L1ad794
	b	imp_CFBundleGetIdentifier
L1ad794:
	adrp	x0, #2437120  // str "com.zhiliaoapp.musically"
	add	x0, x0, #3264
	ret

// @function 1ad7a0   
sub_1ad7a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	cbz	x1, L1ad7f0
	adrp	x8, #4829184
	ldr	x8, [x8, #1720]
	cmp	x8, x20
	b.ne	L1ad7f0
	adrp	x1, #2437120  // str "CFBundleIdentifier"
	add	x1, x1, #3328
	mov	x0, x19
	bl	imp_CFEqual
	cbz	w0, L1ad7f0
	adrp	x0, #2437120  // str "com.zhiliaoapp.musically"
	add	x0, x0, #3264
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1ad7f0:
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_CFBundleGetValueForInfoDictionaryKey

// @function 1ad804   
sub_1ad804:
	adrp	x8, #4829184
	ldr	x9, [x8, #1720]
	nop
	ldr	x8, [x8, #1728]
	cmp	x9, x0
	ccmp	x8, #0, #4, eq
	b.ne	L1ad824
	b	imp_CFBundleGetInfoDictionary
L1ad824:
	mov	x0, x8
	ret

// @function 1ad82c   
sub_1ad82c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	sub_1ad12c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1ad864
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	b	L1ad8c4
L1ad864:
	adrp	x8, #2600960
	ldr	x0, [x8, #2624]
	adrp	x8, #2576384
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2596864
	ldr	x1, [x8, #1816]  // sel bundleIdentifier
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120  // str "(\u043d\u0435\u0442)"
	add	x8, x8, #3424
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1ad8c4:
	mov	x0, x20
	bl	imp_objc_release
	bl	sub_1ad138
	cbz	w0, L1ad8fc
	adrp	x8, #2600960
	ldr	x0, [x8, #2560]
	adrp	x8, #2576384
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #2437120  // str "com.zhiliaoapp.musically"
	add	x8, x8, #3264
	stp	x19, x8, [sp]
	adrp	x2, #2437120  // str "bundle id: installed %@, runtime %@; login not verified"
	add	x2, x2, #3456
	b	L1ad94c
L1ad8fc:
	adrp	x8, #2576384
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2437120  // str "com.zhiliaoapp.musically"
	add	x2, x2, #3264
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2600960
	ldr	x8, [x8, #2560]
	adrp	x9, #2437120  // str "\u0414\u0420\u0423\u0413\u041e\u0419 \u2014 \u0432\u0445\u043e\u0434 \u0438 \u0441\u0435\u0441\u0441\u0438\u044f \u043c\u043e\u0433\u0443\u0442 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c"
	add	x9, x9, #3552
	adrp	x10, #2437120  // str "\u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u044b\u0439"
	add	x10, x10, #3520
	cmp	w0, #0
	csel	x9, x10, x9, ne
	adrp	x10, #2576384
	ldr	x1, [x10, #2712]  // sel log:
	stp	x19, x9, [sp]
	adrp	x2, #2437120  // str "bundle id: %@ (%@)"
	add	x2, x2, #3488
	mov	x0, x8
L1ad94c:
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 1aefcc   
sub_1aefcc:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L1af008
	nop
	ldr	d0, #727992
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L1af024
L1af008:
	add	x20, sp, #48
	adrp	x8, #2215936
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L1af024:
	ldr	x8, [x19, #32]
	adrp	x9, #2596864
	ldrsw	x21, [x9, #3972]
	ldr	x0, [x8, x21]
	ldp	q1, q0, [x20, #16]
	ldr	q2, [x20]
	stp	q2, q1, [sp]
	str	q0, [sp, #32]
	adrp	x8, #2568192
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #40]
	cmp	w8, #0
	nop
	ldr	d0, #726568
	fmov	d1, #1.00000000
	fcsel	d0, d1, d0, eq
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x21]
	adrp	x8, #2572288
	ldr	x1, [x8, #32]  // sel setAlpha:
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret

// @function 1af098   
sub_1af098:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #448
	adrp	x8, #2215936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	sub_3df60
	cbz	w0, L1af110
	ldur	x8, [x29, #-112]
	adrp	x9, #2215936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1af5f8
	add	sp, sp, #448
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	sub_3e4cc
L1af110:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2592768
	ldr	x0, [x8, #2992]
	adrp	x8, #2572288
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2572288
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2568192
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #240
	stp	x20, x1, [sp, #32]
	mov	x0, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1af2f8
	ldr	x8, [sp, #128]
	ldr	x22, [x8]
	adrp	x23, #2592768
L1af18c:
	mov	x20, #0
	adrp	x8, #2568192
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #2572288
	ldr	x8, [x8, #960]  // sel windows
	stp	x24, x8, [sp, #16]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	str	x25, [sp, #8]
L1af1b8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1af1d0
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L1af1d0:
	ldr	x8, [sp, #120]
	ldr	x19, [x8, x20, lsl #3]
	ldr	x0, [x23, #3000]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1af2d4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1af2a8
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
L1af23c:
	mov	x21, #0
	adrp	x8, #2572288
	ldr	x19, [x8, #968]  // sel isKeyWindow
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1af250:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1af268
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1af268:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x21, lsl #3]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1af2b8
	add	x21, x21, #1
	cmp	x27, x21
	b.ne	L1af250
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1af23c
L1af2a8:
	mov	x0, x25
	bl	imp_objc_release
	ldp	x25, x24, [sp, #8]
	b	L1af2d4
L1af2b8:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	ldp	x25, x24, [sp, #8]
	cbnz	x19, L1af2fc
L1af2d4:
	add	x20, x20, #1
	cmp	x20, x25
	b.ne	L1af1b8
	add	x2, sp, #112
	sub	x3, x29, #240
	ldp	x0, x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1af18c
L1af2f8:
	mov	x19, #0
L1af2fc:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x8, #2572288
	ldr	x1, [x8, #976]  // sel rootViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x23, #2568192
	ldr	x22, [x23, #3816]  // sel presentedViewController
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1af390
	ldr	x21, [x23, #3816]
L1af348:
	mov	x23, x20
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x22, x21
	cbnz	x23, L1af348
L1af390:
	cbz	x20, L1af5ac
	adrp	x25, #2592768
	ldr	x0, [x25, #3008]
	adrp	x8, #2568192
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2568192
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x26, #2592768
	cbz	w0, L1af434
	adrp	x8, #2576384
	ldr	x1, [x8, #2920]  // sel viewControllers
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x26, #3768]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w21, #0, L1af5ac
L1af434:
	ldr	x0, [x26, #3768]
	adrp	x8, #2568192
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	bl	sub_af12c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3648]  // sel setUiSnapshot:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1af474:
	adrp	x8, #2592768
	ldr	x0, [x8, #2568]
	adrp	x8, #2568192
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2310144  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L1af554
	adrp	x8, #2568192
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2572288
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2592768
	ldr	x0, [x8, #3416]
	adrp	x8, #2588672
	ldr	x1, [x8, #1872]  // sel findAwemeFromView:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #3664]  // sel setContextAweme:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1af54c:
	mov	x0, x22
	bl	imp_objc_release
L1af554:
	ldr	x0, [x25, #3008]
	bl	imp_objc_alloc
	adrp	x8, #2584576
	ldr	x1, [x8, #4072]  // sel initWithRootViewController:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	w2, #5
	bl	imp_objc_msgSend
	adrp	x8, #2568192
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x20
	mov	x2, x22
	mov	w3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1af5ac:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2215936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1af5f8
	add	sp, sp, #448
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1af5f8:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L1af624
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1af54c
	cmp	w1, #1
	b.ne	L1af624
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1af474
L1af624:
	bl	imp__Unwind_Resume
	brk	#0x1
