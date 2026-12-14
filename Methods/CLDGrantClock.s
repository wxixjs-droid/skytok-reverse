// @function 22da48 CLDGrantClock +tick: v24@0:8@16
CLDGrantClock_class_tick__22da48:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #704
	mov	x0, x2
	adrp	x8, #1699840
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2076672
	ldr	x0, [x8, #2928]
	adrp	x8, #2052096
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2056192
	ldr	x1, [x8, #688]  // sel currentUID
	str	x0, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2052096
	ldr	x1, [x8, #2944]  // sel length
	str	x0, [sp, #120]
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	x0, L22e55c
	adrp	x8, #2056192
	ldr	x1, [x8, #3288]  // sel badgesForUID:
	ldr	x0, [sp, #184]
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1699840
	ldr	x8, [x8, #776]
	ldr	x19, [x8]
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #64]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #2076672
	ldr	x0, [x8, #2584]
	adrp	x8, #2052096
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #88]
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L22db8c
	ldr	x0, [sp, #88]
	bl	sub_21bc08
	adrp	x8, #1937408  // str "good"
	add	x8, x8, #832
	adrp	x9, #1937408  // str "bad"
	add	x9, x9, #768
	cmp	w0, #0
	csel	x0, x9, x8, ne
	bl	imp_objc_retain
	str	x0, [sp, #80]
	b	L22db98
L22db8c:
	adrp	x8, #1839104  // str "none"
	add	x8, x8, #1120
	str	x8, [sp, #80]
L22db98:
	adrp	x8, #2052096
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1941504  // str "notice.seen."
	add	x0, x0, #1600
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	adrp	x8, #2076672
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #2800]  // sel objectForKey:
	ldr	x2, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2076672
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	tbz	w0, #0, L22dc8c
	adrp	x8, #2056192
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1802240  // str "badges"
	add	x2, x2, #3648
	ldr	x0, [sp, #96]
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2076672
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	tbz	w0, #0, L22dd40
	adrp	x2, #1802240  // str "badges"
	add	x2, x2, #3648
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L22dd48
L22dc8c:
	adrp	x8, #2052096
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #64]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #88]
	cbnz	x8, L22dcbc
	cbnz	x0, L22dcbc
	bl	imp_CACurrentMediaTime
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fcmp	d0, d1
	b.mi	L22e534
L22dcbc:
	adrp	x8, #2076672
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	adrp	x8, #1802240  // str "badges"
	add	x8, x8, #3648
	adrp	x9, #1941504  // str "rec"
	add	x9, x9, #1632
	stp	x8, x9, [sp, #432]
	ldr	x10, [sp, #64]
	ldr	x8, [sp, #80]
	stp	x10, x8, [x29, #-224]
	adrp	x8, #2076672
	ldr	x0, [x8, #2584]
	adrp	x8, #2052096
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #224
	add	x3, sp, #432
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	ldr	x0, [sp, #240]
	str	x2, [sp, #32]
	ldr	x3, [sp, #72]
	bl	imp_objc_msgSend
	b	L22e524
L22dd40:
	mov	x0, x19
	bl	imp_objc_retain
L22dd48:
	str	x0, [sp, #240]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #1941504  // str "rec"
	add	x2, x2, #1632
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2076672
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L22ddbc
	adrp	x2, #1941504  // str "rec"
	add	x2, x2, #1632
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	b	L22ddc8
L22ddbc:
	adrp	x8, #1839104  // str "none"
	add	x8, x8, #1120
	str	x8, [sp, #32]
L22ddc8:
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	adrp	x8, #2052096
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	sub	x3, x29, #224
	str	x0, [sp, #168]
	str	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w23, #0
	cbz	x0, L22e1c8
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	str	x8, [sp, #224]
L22de18:
	mov	x21, #0
	adrp	x8, #2052096
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #256]
	adrp	x8, #2056192
	ldr	x9, [x8, #2456]  // sel badgeDefsForUID:
	nop
	ldr	x8, [x8, #2496]
	str	x8, [sp, #104]
	adrp	x8, #2056192
	ldr	x10, [x8, #2504]  // sel title
	adrp	x8, #2052096
	ldr	x8, [x8, #2712]  // sel log:
	stp	x8, x9, [sp, #152]
	adrp	x8, #2056192
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	nop
	ldr	x8, [x8, #2664]
	stp	x8, x9, [sp, #136]
	adrp	x8, #2064384
	ldr	x8, [x8, #768]  // sel symbol
	stp	x8, x10, [sp, #200]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #248]
	adrp	x8, #2052096
	ldr	x8, [x8, #3096]  // sel accentBright
	str	x8, [sp, #128]
L22de88:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #224]
	cmp	x8, x9
	b.eq	L22dea4
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
L22dea4:
	ldr	x8, [sp, #344]
	ldr	x22, [x8, x21, lsl #3]
	ldr	x0, [sp, #240]
	ldr	x1, [sp, #256]
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22e19c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #160]
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #272
	add	x3, sp, #432
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22dfa8
	ldr	x8, [sp, #288]
	ldr	x27, [x8]
	str	x21, [sp, #216]
L22df0c:
	mov	x28, #0
	adrp	x8, #2056192
	ldr	x20, [x8, #2464]  // sel bid
	adrp	x8, #2052096
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L22df28:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L22df40
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L22df40:
	ldr	x8, [sp, #280]
	ldr	x24, [x8, x28, lsl #3]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L22dfb4
	add	x28, x28, #1
	cmp	x21, x28
	b.ne	L22df28
	add	x2, sp, #272
	add	x3, sp, #432
	mov	x0, x19
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x21, [sp, #216]
	cbnz	x0, L22df0c
L22dfa8:
	mov	x0, x19
	bl	imp_objc_release
	b	L22dfd0
L22dfb4:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x21, [sp, #216]
	cbnz	x25, L22dfec
L22dfd0:
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #104]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
L22dfec:
	mov	x0, x25
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	x0, L22e028
	mov	x0, x25
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L22e030
L22e028:
	mov	x0, x22
	bl	imp_objc_retain
L22e030:
	str	x0, [sp, #264]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2072576
	ldr	x0, [x8, #2560]
	str	x22, [sp]
	ldr	x1, [sp, #152]
	adrp	x2, #1937408  // str "grant notice: new badge %@"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
	adrp	x8, #2072576
	ldr	x19, [x8, #2632]
	adrp	x0, #1937408  // str "\u0422\u0435\u0431\u0435 \u0432\u044b\u0434\u0430\u043b\u0438 \u0431\u0435\u0439\u0434\u0436 \u00ab%@\u00bb"
	add	x0, x0, #1696
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #264]
	str	x8, [sp]
	mov	x0, x19
	ldr	x1, [sp, #144]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	x0, L22e0fc
	mov	x0, x25
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w20, #1
	str	x0, [sp, #176]
	b	L22e108
L22e0fc:
	mov	w20, #0
	adrp	x24, #1822720  // str "star.circle.fill"
	add	x24, x24, #608
L22e108:
	adrp	x8, #2072576
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x19
	mov	x2, x24
	mov	x3, x28
	bl	sub_22e810
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbz	w20, L22e168
	ldr	x0, [sp, #176]
	bl	imp_objc_release
L22e168:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	w23, #1
L22e19c:
	add	x21, x21, #1
	ldr	x8, [sp, #248]
	cmp	x21, x8
	b.ne	L22de88
	add	x2, sp, #336
	sub	x3, x29, #224
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L22de18
L22e1c8:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	adrp	x8, #2048000
	ldr	x20, [x8, #3520]  // sel count
	ldr	x0, [sp, #240]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [sp, #168]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2048000
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	ldr	x0, [sp, #80]
	mov	x1, x20
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	tbz	w0, #0, L22e228
	cmp	x19, x21
	cset	w8, eq
	bic	w8, w8, w23
	tbz	w8, #0, L22e494
	b	L22e524
L22e228:
	adrp	x2, #1871872  // str "reason"
	add	x2, x2, #3040
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2072576
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L22e290
	adrp	x2, #1871872  // str "reason"
	add	x2, x2, #3040
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L22e298
L22e290:
	adrp	x19, #1789952  // str ""
	add	x19, x19, #2368
L22e298:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x2, #1933312  // str "good"
	add	x2, x2, #832
	ldr	x0, [sp, #80]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L22e330
	adrp	x0, #1937408  // str "\u0422\u0435\u0431\u0435 \u0434\u0430\u043b\u0438 \u00ab\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e\u00bb"
	add	x0, x0, #1728
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	x0, L22e3c0
	adrp	x8, #2072576
	ldr	x22, [x8, #2632]
	adrp	x0, #1937408  // str "\u041f\u0440\u0438\u0447\u0438\u043d\u0430: %@"
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w26, #0
	mov	w25, #1
	b	L22e3e0
L22e330:
	adrp	x2, #1933312  // str "bad"
	add	x2, x2, #768
	ldr	x0, [sp, #80]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L22e464
	adrp	x0, #1937408  // str "\u0422\u0435\u0431\u0435 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u043b\u0438 \u00ab\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e\u00bb"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	x0, L22e5b0
	adrp	x8, #2072576
	ldr	x22, [x8, #2632]
	adrp	x0, #1937408  // str "\u041f\u0440\u0438\u0447\u0438\u043d\u0430: %@"
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w25, #0
	mov	w24, #1
	b	L22e5d0
L22e3c0:
	adrp	x0, #1871872  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439."
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w25, #0
	mov	w26, #1
L22e3e0:
	adrp	x8, #2072576
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #1802240  // str "checkmark.seal.fill"
	add	x2, x2, #0
	mov	x0, x20
	mov	x1, x22
	mov	x3, x24
	bl	sub_22e810
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	w26, L22e448
	mov	x0, x22
	bl	imp_objc_release
L22e448:
	cbz	w25, L22e45c
L22e44c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L22e45c:
	mov	x0, x20
	bl	imp_objc_release
L22e464:
	adrp	x8, #2072576
	ldr	x0, [x8, #2560]
	adrp	x8, #2048000
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x9, [sp, #80]
	ldr	x8, [sp, #32]
	stp	x8, x9, [sp]
	adrp	x2, #1937408  // str "grant notice: rec %@ \u2192 %@"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L22e494:
	adrp	x8, #2072576
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1798144  // str "badges"
	add	x9, x8, #3648
	adrp	x8, #1937408  // str "rec"
	add	x8, x8, #1632
	stp	x9, x8, [sp, #400]
	ldr	x9, [sp, #168]
	ldr	x8, [sp, #80]
	stp	x9, x8, [sp, #416]
	adrp	x8, #2072576
	ldr	x0, [x8, #2584]
	adrp	x8, #2048000
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #416
	add	x3, sp, #400
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	mov	x0, x19
	mov	x2, x20
	ldr	x3, [sp, #72]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L22e524:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
L22e534:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L22e55c:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x19, [sp, #40]
L22e570:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1695744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22e624
	add	sp, sp, #704
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L22e5b0:
	adrp	x0, #1871872  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u043f\u043b\u043e\u0445\u043e\u0439."
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w24, #0
	mov	w25, #1
L22e5d0:
	adrp	x8, #2072576
	ldr	x0, [x8, #2696]
	adrp	x8, #2052096
	ldr	x1, [x8, #2760]  // sel systemRedColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #1798144  // str "minus.circle.fill"
	add	x2, x2, #3872
	mov	x0, x20
	mov	x1, x22
	mov	x3, x23
	bl	sub_22e810
	mov	x0, x23
	bl	imp_objc_release
	cbz	w25, L22e61c
	mov	x0, x22
	bl	imp_objc_release
L22e61c:
	cbnz	w24, L22e44c
	b	L22e45c
L22e624:
	bl	imp___stack_chk_fail
	b	L22e638
	b	L22e638
	b	L22e638
	b	L22e638
L22e638:
	ldr	x19, [sp, #40]
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L22e570
