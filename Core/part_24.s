// @function 243370   
sub_243370:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	adrp	x8, #1609728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #1961984
	cbz	x0, L2436d0
	adrp	x8, #1961984
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x25, [x8, #2776]
	adrp	x26, #1716224  // str "user"
	add	x26, x26, #1920
	adrp	x8, #1966080
	ldr	x27, [x8, #1592]  // sel nextResponder
	movi	v0.16b, #0
	adrp	x28, #1785856  // str "userModel"
	add	x28, x28, #3744
	adrp	x8, #1986560
	mov	x23, x19
	adrp	x9, #1855488  // str "profileUser"
	add	x9, x9, #640
	stp	x25, x19, [sp, #16]
	stp	x27, x21, [sp]
L2433f8:
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	stp	x26, x28, [sp, #120]
	str	x9, [sp, #136]
	ldr	x0, [x8, #2592]
	add	x2, sp, #120
	mov	x1, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #48
	add	x3, sp, #144
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24358c
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
L243448:
	mov	x26, #0
	adrp	x8, #1961984
	ldr	x25, [x8, #2832]  // sel respondsToSelector:
	ldr	x9, [x22, #2720]
	adrp	x8, #1978368
	ldr	x8, [x8, #568]  // sel uidFromUser:
	stp	x8, x9, [sp, #32]
	adrp	x8, #1961984
	ldr	x28, [x8, #2944]  // sel length
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L243474:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L24348c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L24348c:
	ldr	x8, [sp, #56]
	ldr	x20, [x8, x26, lsl #3]
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L24350c
	mov	x0, x23
	mov	x1, x20
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L243518
	adrp	x8, #1986560
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #32]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L24351c
L24350c:
	mov	x22, #0
	mov	x20, #0
	b	L24351c
L243518:
	mov	x22, #0
L24351c:
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L2436b0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L243474
	add	x2, sp, #48
	add	x3, sp, #144
	mov	x0, x24
	ldr	x25, [sp, #16]
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x22, #1961984
	cbnz	x0, L243448
	mov	x20, x23
	ldr	x19, [sp, #24]
	ldp	x27, x21, [sp]
	adrp	x26, #1716224  // str "user"
	add	x26, x26, #1920
	adrp	x28, #1785856  // str "userModel"
	add	x28, x28, #3744
	b	L243590
L24358c:
	mov	x20, x23
L243590:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	adrp	x8, #1986560
	adrp	x9, #1855488  // str "profileUser"
	add	x9, x9, #640
	cbnz	x23, L2433f8
	mov	x0, x19
	bl	imp_objc_retain
	cbz	x19, L2436e0
	mov	x27, x0
	adrp	x8, #1961984
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #1966080
	ldr	x23, [x8, #616]  // sel containsString:
	nop
	ldr	x24, [x8, #1592]
	adrp	x19, #1986560
	adrp	x25, #1855488  // str "ProfileHome"
	add	x25, x25, #1280
	adrp	x26, #1773568  // str "Profile"
	add	x26, x26, #2400
L243610:
	ldr	x0, [x19, #3104]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L24367c
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	cbnz	w0, L2437d8
	mov	x0, x28
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	bl	imp_objc_release
	tbnz	w22, #0, L243828
L24367c:
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x22
	cbnz	x22, L243610
	ldr	x19, [sp, #24]
	adrp	x22, #1961984
	b	L2436f0
L2436b0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
L2436c4:
	bl	imp_objc_release
	ldr	x19, [sp, #24]
	b	L243794
L2436d0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
L2436e0:
	adrp	x8, #1961984
	ldr	x20, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_release
L2436f0:
	adrp	x8, #1961984
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
L2436f8:
	adrp	x8, #1986560
	ldr	x0, [x8, #2928]
	ldr	x1, [x22, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1966080
	ldr	x1, [x8, #3392]  // sel lastViewed
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1966080
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1708032  // str "uid"
	add	x2, x2, #2048
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1986560
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x24, xzr, ne
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
L243794:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1609728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24383c
	mov	x0, x22
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L2437d8:
	adrp	x8, #1986560
	ldr	x0, [x8, #2928]
	adrp	x8, #1961984
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1966080
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	b	L2436c4
L243828:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x19, [sp, #24]
	adrp	x22, #1961984
	b	L2436f8
L24383c:
	bl	imp___stack_chk_fail

// @function 243840   
sub_243840:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	adrp	x8, #1990656
	ldr	x20, [x8, #1096]
	adrp	x8, #1961984
	ldr	x21, [x8, #2928]  // sel class
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	eor	w0, w19, #0x1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2438b0   
sub_2438b0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #1966080
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1970176
	ldr	x21, [x8, #848]  // sel setNeedsLayout
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 243910   
sub_243910:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L2439f4
	adrp	x8, #1961984
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #1966080
	ldr	x23, [x8, #616]  // sel containsString:
	nop
	ldr	x24, [x8, #1592]
	adrp	x28, #1986560
	adrp	x25, #1855488  // str "ProfileHome"
	add	x25, x25, #1280
	mov	x22, x19
L24396c:
	ldr	x0, [x28, #3104]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L2439c4
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, L243a00
L2439c4:
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x26
	cbnz	x26, L24396c
	mov	w20, #0
	b	L243a04
L2439f4:
	mov	w20, #0
	mov	x22, x19
	b	L243a04
L243a00:
	mov	w20, #1
L243a04:
	mov	x0, x22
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
	ret

// @function 243a34   
sub_243a34:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1966080
	ldr	x21, [x8, #1408]  // sel superview
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L243af4
	adrp	x8, #1961984
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #3512]
	adrp	x24, #1843200  // str "TTKProfileHeaderView"
	add	x24, x24, #480
L243a94:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L243af4
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x25
	cbnz	x25, L243a94
L243af4:
	mov	x0, x20
	bl	sub_202b9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L243d14
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x24, #2011136
	ldr	x1, [x24, #192]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1966080
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fsub	d0, d8, d9
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.mi	L243d14
	adrp	x25, #2011136
	ldr	x1, [x25, #200]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x22, #5
	b.gt	L243d14
	ldr	x23, [x25, #200]
	adrp	x25, #1986560
	ldr	x0, [x25, #2576]
	add	x2, x22, #1
	adrp	x8, #1966080
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [x24, #192]
	ldr	x0, [x25, #2576]
	adrp	x8, #1961984
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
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
	sub	x0, x29, #88
	mov	x1, x21
	bl	imp_objc_initWeak
	add	x0, sp, #96
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x25, #1609728
	ldr	x25, [x25, #768]
	str	x25, [sp, #56]
	nop
	ldr	d9, #117248
	str	d9, [sp, #64]
	adr	x8, #3364
	nop
	adrp	x9, #1609728
	add	x9, x9, #2176
	stp	x8, x9, [sp, #72]
	add	x8, sp, #56
	add	x22, x8, #32
	sub	x1, x29, #88
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x23, #1609728
	ldr	x23, [x23, #808]
	add	x1, sp, #56
	mov	x0, x23
	bl	imp_dispatch_async
	mov	x0, #0
	mov	w1, #17920
	movk	w1, #9155, lsl #16
	bl	imp_dispatch_time
	mov	x24, x0
	str	x25, [sp]
	str	d9, [sp, #8]
	adr	x8, #3464
	nop
	adrp	x9, #1699840
	add	x9, x9, #3712
	stp	x8, x9, [sp, #16]
	mov	x26, sp
	add	x25, x26, #32
	sub	x1, x29, #88
	mov	x0, x25
	bl	imp_objc_copyWeak
	add	x26, x26, #40
	add	x1, sp, #96
	mov	x0, x26
	bl	imp_objc_copyWeak
	str	d8, [sp, #48]
	mov	x2, sp
	mov	x0, x24
	mov	x1, x23
	bl	imp_dispatch_after
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #96
	bl	imp_objc_destroyWeak
	sub	x0, x29, #88
	bl	imp_objc_destroyWeak
L243d14:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #208
	ret

// @function 243d4c   
sub_243d4c:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x2
	mov	x21, x1
	adrp	x8, #1609728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_NSClassFromString
	cbz	x0, L243f4c
	mov	x22, x0
	adrp	x23, #1986560
	ldr	x0, [x23, #2784]
	adrp	x8, #1966080
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	w20, #1
	b.lt	L243f78
	str	x19, [sp, #32]
	mov	w19, #0
	adrp	x8, #1961984
	ldr	x24, [x8, #3520]  // sel count
	nop
	ldr	x25, [x8, #3920]
	nop
	ldr	x27, [x8, #2776]
	adrp	x28, #1961984
	str	w20, [sp, #20]
	stp	x25, x24, [sp]
L243df4:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L243fc8
	str	w19, [sp, #44]
	ldr	x0, [x23, #2784]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L243f10
	ldr	x8, [sp, #64]
	ldr	x20, [x8]
	str	x27, [sp, #24]
L243e5c:
	mov	x19, #0
	ldr	x27, [x28, #2936]
	adrp	x8, #1966080
	ldr	x28, [x8, #1304]  // sel subviews
	nop
	ldr	x24, [x8, #1504]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L243e7c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L243e94
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L243e94:
	ldr	x8, [sp, #56]
	ldr	x23, [x8, x19, lsl #3]
	mov	x0, x23
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L243f54
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x25, x19
	b.ne	L243e7c
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x21
	ldr	x27, [sp, #24]
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #1961984
	cbnz	x0, L243e5c
L243f10:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	w19, [sp, #44]
	add	w19, w19, #1
	mov	x21, x26
	ldr	w20, [sp, #20]
	cmp	w19, w20
	adrp	x23, #1986560
	ldp	x25, x24, [sp]
	b.ne	L243df4
	mov	x20, #0
	mov	x21, x26
	b	L243f70
L243f4c:
	mov	x20, #0
	b	L243f84
L243f54:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L243f70:
	ldr	x19, [sp, #32]
	b	L243f7c
L243f78:
	mov	x20, #0
L243f7c:
	mov	x0, x21
	bl	imp_objc_release
L243f84:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1609728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L243fd0
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L243fc8:
	mov	x20, #0
	b	L243f70
L243fd0:
	bl	imp___stack_chk_fail

// @function 243fd4   
sub_243fd4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #416
	mov	x20, x1
	adrp	x8, #1609728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1982464
	ldr	x0, [x8, #2784]
	adrp	x8, #1957888
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	sub	x3, x29, #224
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L244114
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
L244080:
	mov	x22, #0
	adrp	x8, #1961984
	ldr	x24, [x8, #1408]  // sel superview
	adrp	x8, #1957888
	ldr	x25, [x8, #3936]  // sel addObject:
L244094:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L2440ac
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L2440ac:
	ldr	x8, [sp, #88]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	cmp	x27, x19
	b.ne	L2440e8
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
L2440e8:
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L244094
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L244080
L244114:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1957888
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.hi	L24427c
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	sub	x25, x25, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #1840]  // sel isEqualToArray:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w25, #0, L24427c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #16
	add	x3, sp, #144
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L244274
	mov	x25, x0
	ldr	x8, [sp, #32]
	ldr	x22, [x8]
	adrp	x27, #1961984
L244214:
	mov	x28, #0
	ldr	x26, [x27, #1848]
L24421c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L244234
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L244234:
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x25
	b.lo	L24421c
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x24
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L244214
L244274:
	mov	x0, x24
	bl	imp_objc_release
L24427c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1605632
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2442d4
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L2442d4:
	bl	imp___stack_chk_fail

// @function 2442d8   
sub_2442d8:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1961984
	ldr	x21, [x8, #1280]  // sel window
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L24432c
	mov	x0, x19
	mov	x1, x21
	b	L24433c
L24432c:
	adrp	x8, #1982464
	ldr	x0, [x8, #3368]
	adrp	x8, #1961984
	ldr	x1, [x8, #3960]  // sel mainScreen
L24433c:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x23, #1957888
	ldr	x1, [x23, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L244464
	mov	w26, #0
	adrp	x8, #1957888
	ldr	x20, [x8, #2984]  // sel layer
	adrp	x8, #1966080
	ldr	x22, [x8, #1080]  // sel cornerRadius
	ldr	x23, [x23, #3008]
	fmov	d0, #-4.00000000
	fadd	d9, d8, d0
	nop
	ldr	d0, #115384
	fmul	d10, d8, d0
	adrp	x8, #1961984
	ldr	x24, [x8, #1408]  // sel superview
	fmov	d11, #12.00000000
	mov	x21, x19
L2443b8:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d11
	b.lt	L244418
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	fcmp	d2, d9
	b.pl	L244418
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d8, d10
	b.le	L244420
	b	L244488
L244418:
	mov	x0, x25
	bl	imp_objc_release
L244420:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, L244458
	add	w8, w26, #1
	mov	x21, x25
	cmp	w26, #6
	mov	x26, x8
	b.lo	L2443b8
L244458:
	mov	x21, x25
L24445c:
	mov	x0, x21
	bl	imp_objc_release
L244464:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release
L244488:
	adrp	x8, #1961984
	ldr	x1, [x8, #1496]  // sel clipsToBounds
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24445c
	adrp	x8, #1957888
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L24445c

// @function 2444b4   
sub_2444b4:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #1605632
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x1
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x22, #1982464
	ldr	x0, [x22, #2784]
	adrp	x8, #1961984
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	w21, [sp, #20]
	cmp	w21, #1
	b.lt	L2447ac
	mov	w19, #0
	adrp	x8, #1957888
	ldr	x21, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	str	x8, [sp, #24]
	adrp	x8, #1957888
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #40]
	nop
	ldr	d8, #115180
	str	x21, [sp, #8]
L24455c:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L2447ac
	str	w19, [sp, #36]
	ldr	x0, [x22, #2784]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #96
	add	x3, sp, #160
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L244744
	ldr	x8, [sp, #112]
	ldr	x24, [x8]
L2445c0:
	mov	x21, #0
	adrp	x8, #1961984
	ldr	x26, [x8, #1464]  // sel isHidden
	nop
	ldr	x27, [x8, #1472]
	adrp	x8, #1957888
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	nop
	ldr	x8, [x8, #3600]
	str	x8, [sp, #56]
	adrp	x8, #1957888
	ldr	x9, [x8, #2944]  // sel length
	adrp	x8, #1961984
	ldr	x8, [x8, #1304]  // sel subviews
	stp	x8, x9, [sp, #80]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
	adrp	x8, #1961984
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #72]
L244618:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L244630
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L244630:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x21, lsl #3]
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24471c
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.mi	L24471c
	adrp	x8, #1986560
	ldr	x0, [x8, #1104]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24471c
	adrp	x8, #1982464
	ldr	x0, [x8, #2656]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2446c0
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L2446c4
L2446c0:
	mov	x22, #0
L2446c4:
	mov	x0, x22
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cbz	x0, L2446e8
	ldr	x0, [sp, #48]
	ldr	x8, [x0, #16]
	mov	x1, x22
	blr	x8
	tbnz	w0, #0, L244784
L2446e8:
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldp	x0, x1, [sp, #64]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L24471c:
	add	x21, x21, #1
	cmp	x19, x21
	b.ne	L244618
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L2445c0
L244744:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w19, [sp, #36]
	add	w19, w19, #1
	ldr	x9, [sp, #64]
	mov	x20, x9
	ldr	w8, [sp, #20]
	cmp	w19, w8
	adrp	x22, #1982464
	ldr	x21, [sp, #8]
	b.ne	L24455c
	mov	x19, #0
	mov	x20, x9
	b	L2447b0
L244784:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	b	L2447b0
L2447ac:
	mov	x19, #0
L2447b0:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1605632
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L244800
	mov	x0, x19
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	b	imp_objc_autoreleaseReturnValue
L244800:
	bl	imp___stack_chk_fail

// @function 244804   
sub_244804:
	mov	x0, x1
	adrp	x8, #1961984
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #1851392  // str "TikTok Studio"
	add	x2, x2, #1120
	b	imp_objc_msgSend

// @function 24481c   
sub_24481c:
	mov	x0, x1
	adrp	x8, #1961984
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1708032  // str "@"
	add	x2, x2, #2912
	b	imp_objc_msgSend

// @function 244834   
sub_244834:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #1982464
	ldr	x21, [x8, #2736]
	adrp	x8, #1966080
	ldr	x22, [x8, #176]  // sel characterSetWithCharactersInString:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x2, #1851392  // str " \n\u25bc\u25be\u2026."
	add	x2, x2, #1152
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1957888
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #3
	mov	w8, #3
	csel	x8, x0, x8, lo
	cmp	x22, x8
	b.hs	L2448fc
	mov	w19, #0
	b	L24494c
L2448fc:
	ldr	x2, [x19, #32]
	adrp	x8, #1957888
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L244930
	ldr	x0, [x19, #32]
	adrp	x8, #1961984
	ldr	x21, [x8, #520]  // sel hasPrefix:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L244938
L244930:
	mov	w19, #1
	b	L24494c
L244938:
	ldr	x2, [x19, #32]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x19, x0
L24494c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 24496c   
sub_24496c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #1851392  // str "setNeedUpdateHeight:"
	add	x0, x0, #1312
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x0, #1851392  // str "setUpdateHeightIfNeed"
	add	x0, x0, #864
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #1957888
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L2449d4
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
L2449d4:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L2449f4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
L2449f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	b	L244a0c
L244a0c:
	cmp	w1, #1
	b.ne	L244a20
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2449f4
L244a20:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 244a28   
sub_244a28:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x19, L244ad4
	cbz	x20, L244ad4
	adrp	x8, #2007040
	ldr	x1, [x8, #208]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	d9, [x21, #48]
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d9
	b.ge	L244ad4
	adrp	x0, #1851392  // str "updateUI"
	add	x0, x0, #1344
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L244ad4
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
L244ad4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L244b08
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L244ad4
L244b08:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 244b10   
sub_244b10:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1957888
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L244c28
	adrp	x8, #1982464
	ldr	x0, [x8, #2784]
	adrp	x8, #1957888
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x25, #1957888
	cbz	x0, L244bac
	mov	x0, x22
	bl	sub_21bc08
	adrp	x8, #1847296  // str "rec"
	add	x8, x8, #1632
	adrp	x9, #1843200  // str "bad"
	add	x9, x9, #768
	cmp	w0, #0
	csel	x2, x9, x8, ne
	ldr	x1, [x25, #3936]
	mov	x0, x20
	bl	imp_objc_msgSend
L244bac:
	adrp	x8, #1982464
	ldr	x0, [x8, #2928]
	adrp	x8, #1957888
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1966080
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L244c1c
	ldr	x1, [x25, #3936]
	adrp	x2, #1765376  // str "frame"
	add	x2, x2, #2208
	mov	x0, x20
	bl	imp_objc_msgSend
L244c1c:
	mov	x0, x22
	bl	imp_objc_release
	b	L244c3c
L244c28:
	adrp	x8, #1605632
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x20, x0
L244c3c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 244c60   
sub_244c60:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #1957888
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x22, #1765376  // str "frame"
	add	x22, x22, #2208
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	nop
	ldr	d0, #115808
	fmov	d1, #14.00000000
	fcsel	d0, d0, d1, ne
	fsub	d0, d8, d0
	fmov	d1, #-14.00000000
	fadd	d8, d0, d1
	adrp	x8, #1982464
	ldr	x0, [x8, #2640]
	adrp	x8, #1957888
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1605632
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #1957888
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1966080
	ldr	x1, [x8, #480]  // sel lineHeight
	mov	x0, x25
	bl	imp_objc_msgSend
	frintp	d0, d0
	fmov	d9, #11.00000000
	fadd	d0, d0, d9
	fmov	d1, #3.00000000
	fadd	d10, d0, d1
	mov	x0, x21
	mov	x1, x23
	bl	sub_23db9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	mov	v0.16b, v8.16b
	bl	sub_23df8c
	fadd	d0, d10, d0
	fadd	d8, d0, d9
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x8, #4633922541587529728
	fmov	d0, x8
	fcmp	d8, d0
	cset	w8, mi
	tst	w19, w8
	fcsel	d0, d0, d8, ne
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	ret

// @function 244dec   
sub_244dec:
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
	adrp	x8, #1605632
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, L245f78
	adrp	x8, #2007040
	ldr	x1, [x8, #144]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1961984
	ldr	x22, [x8, #648]  // sel doubleValue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2007040
	ldr	x1, [x8, #184]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d10, #0.0
	cset	w8, gt
	fcmp	d11, #0.0
	cset	w9, gt
	orr	w8, w8, w9
	adrp	x24, #1957888
	adrp	x28, #1982464
	adrp	x20, #1961984
	adrp	x26, #1970176
	adrp	x27, #1957888
	str	w8, [sp, #268]
	cmp	w8, #1
	str	x21, [sp, #56]
	str	x22, [sp, #152]
	b.ne	L2451dc
	ldr	x23, [x24, #3008]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x19, [x28, #2784]
	ldr	x1, [x20, #1304]
	str	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x26, #2152]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [x27, #3520]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x20, #1961984
	cbz	x0, L245214
	str	x21, [sp, #232]
	mov	w23, #0
	adrp	x8, #1957888
	ldr	x26, [x8, #3560]  // sel firstObject
	adrp	x8, #1961984
	ldr	x27, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x28, [x8, #1464]
	nop
	ldr	x9, [x8, #1472]
	adrp	x8, #1957888
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #1961984
	ldr	x10, [x8, #1504]  // sel addObjectsFromArray:
	adrp	x8, #1974272
	ldr	x8, [x8, #2488]  // sel numberOfLines
	stp	x8, x10, [sp, #216]
	ldr	x10, [x20, #1656]
	adrp	x8, #1957888
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x10, [sp, #184]
	adrp	x8, #1957888
	ldr	x8, [x8, #3600]  // sel text
	str	x8, [sp, #176]
	nop
	ldr	d12, #112304
	ldr	x8, [x24, #3008]
	mov	x24, x9
	stp	x8, x21, [sp, #240]
L244fd0:
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2451a0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L2451a0
	adrp	x8, #1982464
	ldr	x0, [x8, #1088]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2451a0
	adrp	x8, #1982464
	ldr	x0, [x8, #1104]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2451a0
	adrp	x8, #1978368
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L2450b4
	str	x22, [sp, #208]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	cmp	x0, #1
	str	x24, [sp, #200]
	b.ne	L2450f8
	mov	x24, x21
	b	L245190
L2450b4:
	mov	x0, x20
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x22
	mov	x22, x24
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #224]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x24, x22
	mov	x22, x21
	bl	imp_objc_release
	b	L24519c
L2450f8:
	mov	x0, x21
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	ldr	x22, [sp, #184]
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L24512c
	mov	x24, x21
	mov	w21, #0
	b	L24515c
L24512c:
	mov	x24, x21
	mov	x0, x21
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x21, [sp, #160]
	cbz	x0, L2451c8
	mov	w21, #1
L24515c:
	mov	x0, x24
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	cbz	w21, L245178
	ldr	x0, [sp, #160]
	bl	imp_objc_release
L245178:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fcmp	d9, d0
	b.gt	L245fc8
L245190:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x24, x22, [sp, #200]
L24519c:
	ldr	x21, [sp, #248]
L2451a0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	w23, #198
	b.hi	L2451f8
	add	w23, w23, #1
	cbnz	x0, L244fd0
	b	L2451f8
L2451c8:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	b	L245190
L2451dc:
	str	wzr, [sp, #36]
	str	xzr, [sp, #248]
	ldr	x1, [x20, #1304]
	fmov	d8, xzr
	fmov	d9, xzr
	mov	x0, x21
	b	L24550c
L2451f8:
	mov	x22, #0
	adrp	x26, #1966080
	adrp	x27, #1953792
	adrp	x28, #1978368
L245208:
	ldr	x21, [sp, #232]
	adrp	x20, #1957888
	b	L24521c
L245214:
	str	x23, [sp, #240]
	mov	x22, #0
L24521c:
	fsub	d8, d8, d11
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	str	x22, [sp, #248]
	cbz	x22, L245270
	ldr	x1, [x20, #1656]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1957888
	ldr	x25, [x8, #3648]  // sel hash
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L245280
	mov	x23, x0
	mov	w21, #0
	b	L2452ac
L245270:
	str	wzr, [sp, #36]
	fmov	d9, xzr
	ldr	x0, [sp, #56]
	b	L245508
L245280:
	adrp	x8, #1953792
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w21, #1
L2452ac:
	ldr	x26, [sp, #240]
	adrp	x8, #1957888
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #1616]  // sel pointSize
	bl	imp_objc_msgSend
	nop
	ldr	d1, #112204
	fmul	d0, d0, d1
	fcvtzu	x22, d0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w21, L2452fc
	mov	x0, x24
	bl	imp_objc_release
L2452fc:
	eor	x23, x23, x22
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #248]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	adrp	x21, #2002944
	ldr	x1, [x21, #240]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L2453f8
	adrp	x8, #1953792
	ldr	x19, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x1, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #2016]  // sel unsignedIntegerValue
	bl	imp_objc_msgSend
	cmp	x0, x23
	b.ne	L2453f0
	mov	x0, x20
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fabd	d9, d0, d12
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d9, d0
	b.pl	L2453f8
	mov	x0, x20
	mov	x1, x19
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	b	L2454e4
L2453f0:
	mov	x0, x24
	bl	imp_objc_release
L2453f8:
	adrp	x8, #1957888
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	ldr	x27, [sp, #248]
	mov	x0, x27
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	frintp	d9, d1
	ldr	x24, [x21, #240]
	adrp	x21, #1978368
	ldr	x0, [x21, #2576]
	adrp	x8, #1957888
	ldr	x1, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #728]
	ldr	x0, [x21, #2576]
	adrp	x8, #1953792
	ldr	x23, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x23
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #736]
	ldr	x0, [x21, #2576]
	mov	x1, x23
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #744]
	adrp	x8, #1978368
	ldr	x0, [x8, #2592]
	adrp	x8, #1953792
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #728
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	mov	x1, x24
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L2454e4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	w8, #1
	str	w8, [sp, #36]
	ldr	x0, [sp, #56]
	adrp	x26, #1966080
	adrp	x27, #1953792
L245508:
	ldr	x1, [sp, #256]
L24550c:
	str	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #1072]  // sel sortedArrayUsingComparator:
	adrp	x2, #1691648
	add	x2, x2, #3760
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #1953792
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	add	x3, sp, #600
	str	x0, [sp, #80]
	str	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	cbz	x0, L245cdc
	ldr	w8, [sp, #268]
	cmp	w8, #0
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	fmov	d12, xzr
	fcsel	d13, d10, d12, ne
	fcsel	d11, d11, d12, ne
	fmov	d14, #-1.00000000
	fmov	d15, #0.25000000
L2455ac:
	mov	x23, #0
	adrp	x8, #1953792
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x25, [x8, #2936]
	adrp	x8, #1966080
	ldr	x9, [x8, #304]  // sel constraints
	adrp	x8, #1957888
	ldr	x8, [x8, #1464]  // sel isHidden
	stp	x8, x9, [sp, #64]
	adrp	x8, #1957888
	ldr	x19, [x8, #160]  // sel frame
	ldr	x8, [x26, #2152]
	stp	x19, x8, [sp, #40]
	ldr	x8, [x27, #3520]
	stp	x8, x25, [sp, #104]
	str	x24, [sp, #120]
L2455f0:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	L24560c
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L24560c:
	ldr	x8, [sp, #344]
	ldr	x19, [x8, x23, lsl #3]
	adrp	x8, #1982464
	ldr	x0, [x8, #1088]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L245cac
	adrp	x8, #1982464
	ldr	x0, [x8, #1104]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L245cac
	adrp	x0, #1847296  // str "CLDProfilePlate"
	add	x0, x0, #1472
	bl	imp_NSClassFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L245cac
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #432]
	mov	x0, x22
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #400
	add	x3, sp, #752
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x19, [sp, #176]
	str	x23, [sp, #128]
	cbz	x0, L2459f0
	mov	x9, x0
	str	x22, [sp, #168]
	str	wzr, [sp, #224]
	ldr	x8, [sp, #416]
	ldr	x21, [x8]
	mov	x27, x20
	mov	x25, x0
L2456f4:
	mov	x28, #0
	adrp	x8, #1978368
	ldr	x22, [x8, #2024]  // sel isActive
	adrp	x8, #1966080
	ldr	x9, [x8, #312]  // sel firstItem
	nop
	ldr	x8, [x8, #328]
	stp	x8, x9, [sp, #200]
	adrp	x8, #1966080
	ldr	x9, [x8, #320]  // sel firstAttribute
	adrp	x8, #1978368
	ldr	x8, [x8, #2032]  // sel secondAttribute
	stp	x8, x9, [sp, #184]
	adrp	x8, #1978368
	ldr	x8, [x8, #2040]  // sel constant
	str	x8, [sp, #232]
	adrp	x8, #1953792
	ldr	x9, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1961984
	ldr	x8, [x8, #1976]  // sel setConstant:
	stp	x9, x8, [sp, #136]
	str	x22, [sp, #216]
L24574c:
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L245764
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L245764:
	ldr	x8, [sp, #408]
	ldr	x20, [x8, x28, lsl #3]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L24594c
	mov	x22, x25
	mov	x0, x20
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #288]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L2457fc
	mov	x0, x23
	ldr	x1, [sp, #152]
	b	L245804
L2457fc:
	mov	x0, x20
	ldr	x1, [sp, #232]
L245804:
	bl	imp_objc_msgSend
	ldp	x9, x8, [sp, #168]
	cmp	x26, x8
	ccmp	x24, x9, #0, eq
	ccmp	x25, #3, #0, eq
	ccmp	x19, #3, #0, eq
	b.eq	L245898
	cmp	x26, x9
	b.eq	L245858
L245828:
	cmp	x26, x8
	b.eq	L245878
L245830:
	cmp	x26, x9
	b.ne	L24592c
	cmp	x24, x8
	b.ne	L24592c
	cmp	x25, #4
	b.ne	L24592c
	cmp	x19, #4
	b.ne	L24592c
	fadd	d10, d11, d0
	b	L24589c
L245858:
	cmp	x24, x8
	b.ne	L245828
	cmp	x25, #3
	b.ne	L245828
	cmp	x19, #3
	b.ne	L245828
	fsub	d10, d0, d13
	b	L24589c
L245878:
	cmp	x24, x9
	b.ne	L245830
	cmp	x25, #4
	b.ne	L245830
	cmp	x19, #4
	b.ne	L245830
	fsub	d10, d0, d11
	b	L24589c
L245898:
	fadd	d10, d13, d0
L24589c:
	cmp	x25, #3
	cset	w8, eq
	ldr	w9, [sp, #224]
	orr	w9, w9, w8
	str	w9, [sp, #224]
	cbnz	x23, L245904
	adrp	x8, #2002944
	ldr	x19, [x8, #288]
	adrp	x8, #1978368
	ldr	x25, [x8, #2576]
	mov	x0, x20
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
L245904:
	mov	x0, x20
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	fabd	d0, d0, d10
	fcmp	d0, d15
	b.le	L24592c
	mov	x0, x20
	ldr	x1, [sp, #144]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
L24592c:
	mov	x25, x22
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x22, [sp, #216]
L24594c:
	add	x28, x28, #1
	cmp	x28, x25
	b.lo	L24574c
	add	x2, sp, #400
	add	x3, sp, #752
	mov	x0, x27
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L2456f4
	mov	x0, x27
	bl	imp_objc_release
	ldr	x19, [sp, #176]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	adrp	x26, #1966080
	adrp	x27, #1953792
	ldp	x24, x23, [sp, #120]
	ldr	x25, [sp, #112]
	adrp	x28, #1978368
	ldr	w8, [sp, #224]
	tbz	w8, #0, L245a08
	fmov	d0, xzr
	fmov	d1, xzr
	fmov	d2, xzr
	mov	x0, x19
	bl	sub_2461d8
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L245cac
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fcmp	d14, d0
	fcsel	d14, d0, d14, mi
	b	L245cac
L2459f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L245a08:
	mov	x0, x19
	bl	sub_246078
	fcmp	d13, #0.0
	mov	v4.16b, v13.16b
	b.le	L245a50
	fcmp	d14, #0.0
	mov	v4.16b, v13.16b
	b.le	L245a50
	fcmp	d3, #0.0
	mov	v4.16b, v13.16b
	b.le	L245a50
	bl	imp_CGRectGetMinY
	fmov	d1, #-1.00000000
	fadd	d1, d14, d1
	fcmp	d0, d1
	mov	v4.16b, v13.16b
	b.lt	L245a50
	fmov	d4, xzr
L245a50:
	fmov	d2, xzr
	ldr	x20, [sp, #176]
	mov	x0, x20
	mov	v0.16b, v4.16b
	mov	v1.16b, v8.16b
	bl	sub_2461d8
	mov	x0, x20
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L245aa8
	mov	x0, x20
	ldr	x19, [sp, #40]
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d3, #0.0
	b.le	L245aa8
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fcmp	d14, d0
	fcsel	d14, d0, d14, mi
L245aa8:
	ldr	x19, [x28, #2784]
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	w22, #0
	adrp	x8, #1953792
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #224]
L245af8:
	mov	x0, x19
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbz	x0, L245ca0
	str	w22, [sp, #232]
	ldr	x0, [x28, #2784]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #272
	add	x3, sp, #472
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L245c64
	mov	x24, x0
	ldr	x8, [sp, #288]
	ldr	x22, [x8]
L245b60:
	mov	x21, #0
	adrp	x8, #1957888
	ldr	x25, [x8, #1408]  // sel superview
	adrp	x8, #1953792
	ldr	x26, [x8, #3008]  // sel bounds
	adrp	x8, #1957888
	ldr	x28, [x8, #1504]  // sel addObjectsFromArray:
L245b7c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L245b94
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L245b94:
	ldr	x8, [sp, #280]
	ldr	x19, [x8, x21, lsl #3]
	ldr	w8, [sp, #268]
	cbz	w8, L245bd0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v1.16b, v3.16b
	mov	w27, #1
	b	L245bd8
L245bd0:
	mov	w27, #0
	fmov	d1, xzr
L245bd8:
	ldr	x8, [sp, #248]
	cmp	x19, x8
	cset	w8, eq
	ldr	w9, [sp, #268]
	tst	w9, w8
	fcsel	d2, d9, d12, ne
	fmov	d0, xzr
	mov	x0, x19
	bl	sub_2461d8
	cbz	w27, L245c08
	ldr	x0, [sp, #240]
	bl	imp_objc_release
L245c08:
	mov	x0, x19
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x24
	b.lo	L245b7c
	add	x2, sp, #272
	add	x3, sp, #472
	mov	x0, x23
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L245b60
L245c64:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	w22, [sp, #232]
	add	w22, w22, #1
	mov	x19, x20
	cmp	w22, #3
	adrp	x28, #1978368
	adrp	x26, #1966080
	adrp	x27, #1953792
	ldp	x24, x23, [sp, #120]
	ldr	x25, [sp, #112]
	b.ne	L245af8
	b	L245ca4
L245ca0:
	mov	x20, x19
L245ca4:
	mov	x0, x20
	bl	imp_objc_release
L245cac:
	add	x23, x23, #1
	ldr	x8, [sp, #96]
	cmp	x23, x8
	b.lo	L2455f0
	add	x2, sp, #336
	add	x3, sp, #600
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	cbnz	x0, L2455ac
L245cdc:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	fmov	d0, #8.00000000
	fcmp	d9, d0
	b.mi	L245f64
	ldr	w8, [sp, #268]
	ldr	w9, [sp, #36]
	and	w8, w8, w9
	cbz	w8, L245f64
	adrp	x8, #2002944
	ldr	x1, [x8, #248]
	ldr	x25, [sp, #56]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L245f5c
	adrp	x8, #1953792
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	adrp	x21, #2002944
	ldr	x1, [x21, #256]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x26, [sp, #152]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [x21, #256]
	adrp	x21, #1978368
	ldr	x0, [x21, #2576]
	adrp	x8, #1953792
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	fabd	d0, d10, d0
	fmov	d1, #1.50000000
	fcmp	d0, d1
	b.mi	L245e28
	bl	imp_CACurrentMediaTime
	mov	v12.16b, v0.16b
	adrp	x8, #2002944
	ldr	x1, [x8, #208]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fsub	d0, d12, d0
	fmov	d12, #0.50000000
	fcmp	d0, d12
	b.le	L245f54
	fabd	d10, d11, d10
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d10, d12
	ldr	x25, [sp, #56]
	b.pl	L245f5c
L245e28:
	ldr	x23, [sp, #248]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #1957888
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fsub	d12, d8, d0
	adrp	x8, #2002944
	ldr	x1, [x8, #264]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x24, [sp, #152]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x23, #2002944
	ldr	x1, [x23, #272]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fsub	d0, d12, d8
	fsub	d0, d9, d0
	frintp	d0, d0
	mov	x8, #4638144666238189568
	fmov	d1, x8
	fmin	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d10, d0, d1
	fabd	d0, d10, d11
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.ls	L245f5c
	ldr	x22, [x23, #272]
	ldr	x0, [x21, #2576]
	mov	x1, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x22
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1978368
	ldr	x0, [x8, #2560]
	adrp	x8, #1953792
	ldr	x1, [x8, #2712]  // sel log:
	stp	d8, d10, [sp, #16]
	stp	d9, d12, [sp]
	adrp	x2, #1847296  // str "profile bio: text needs %.0f pt, room %.0f (extra in it %.0f): extra %.0f"
	add	x2, x2, #1504
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	sub_243a34
	b	L245f5c
L245f54:
	mov	x0, x23
	bl	imp_objc_release
L245f5c:
	mov	x0, x19
	bl	imp_objc_release
L245f64:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x21, [sp, #56]
L245f78:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1601536
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L245fe4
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
L245fc8:
	mov	x22, x24
	mov	x0, x24
	bl	imp_objc_release
	adrp	x28, #1978368
	adrp	x26, #1966080
	adrp	x27, #1953792
	b	L245208
L245fe4:
	bl	imp___stack_chk_fail

// @function 245fe8   
sub_245fe8:
	stp	d13, d12, [sp, #-80]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x2
	mov	x19, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	sub_246078
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	sub_246078
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	fcmp	d8, d0
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #80
	ret

// @function 246078   
sub_246078:
	stp	d11, d10, [sp, #-96]!
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	adrp	x8, #1998848
	ldr	x19, [x8, #280]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1949696
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L2461a4
	adrp	x8, #1949696
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1953792
	ldr	x21, [x8, #4008]  // sel CGRectValue
	mov	x1, x21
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
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L2461a4
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
L2461a4:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #96
	ret

// @function 2461d8   
sub_2461d8:
	sub	sp, sp, #336
	stp	d15, d14, [sp, #192]
	stp	d13, d12, [sp, #208]
	stp	d11, d10, [sp, #224]
	stp	d9, d8, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	v14.16b, v2.16b
	mov	v9.16b, v1.16b
	str	d0, [sp, #40]
	adrp	x8, #1597440
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L246244
	adrp	x8, #1949696
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #112
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L246250
L246244:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	str	q0, [sp, #112]
L246250:
	str	d9, [sp, #8]
	add	x0, sp, #112
	bl	imp_CGAffineTransformIsIdentity
	tbnz	w0, #0, L24628c
	adrp	x8, #1597440
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #64]
	ldr	q0, [x8, #32]
	str	q0, [sp, #96]
	adrp	x8, #1949696
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #64
	mov	x0, x19
	bl	imp_objc_msgSend
L24628c:
	adrp	x25, #1998848
	ldr	x1, [x25, #280]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #1949696
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	str	d11, [sp, #56]
	mov	v15.16b, v12.16b
	mov	v9.16b, v10.16b
	mov	v13.16b, v8.16b
	cmp	x0, #2
	b.ne	L2463a4
	adrp	x8, #1949696
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1953792
	ldr	x22, [x8, #4008]  // sel CGRectValue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	ldr	d11, [sp, #56]
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectEqualToRect
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	v15.16b, v12.16b
	mov	v9.16b, v10.16b
	mov	v13.16b, v8.16b
	cbz	w24, L2463a4
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v15.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v13.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_release
L2463a4:
	str	d12, [sp, #48]
	stp	d10, d8, [sp, #16]
	fmov	d4, xzr
	mov	v12.16b, v11.16b
	mov	v0.16b, v11.16b
	mov	v1.16b, v15.16b
	str	d9, [sp, #32]
	mov	v2.16b, v9.16b
	mov	v8.16b, v13.16b
	mov	v3.16b, v13.16b
	ldr	d5, [sp, #40]
	bl	imp_CGRectOffset
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v13.16b, v2.16b
	fcmp	d14, #0.0
	mov	v5.16b, v15.16b
	b.gt	L246438
	mov	v11.16b, v3.16b
	ldr	d14, [sp, #8]
	fcmp	d14, #0.0
	b.le	L246434
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v11.16b
	mov	v15.16b, v5.16b
	bl	imp_CGRectGetMaxY
	mov	v5.16b, v15.16b
	fmov	d1, #0.50000000
	fadd	d1, d14, d1
	fcmp	d0, d1
	fccmp	d10, d14, #0, gt
	fsub	d0, d14, d10
	fcsel	d14, d0, d11, mi
	b	L246438
L246434:
	mov	v14.16b, v11.16b
L246438:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	mov	v15.16b, v12.16b
	mov	v4.16b, v12.16b
	str	d5, [sp, #40]
	ldr	d11, [sp, #32]
	mov	v6.16b, v11.16b
	mov	v12.16b, v8.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectEqualToRect
	cbz	w0, L2464d0
	ldr	d1, [sp, #48]
	cbz	x20, L2465cc
	ldr	d0, [sp, #56]
	ldp	d2, d3, [sp, #16]
	mov	v4.16b, v15.16b
	ldr	d8, [sp, #40]
	mov	v5.16b, v8.16b
	mov	v6.16b, v11.16b
	mov	v7.16b, v12.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L2464b8
	adrp	x8, #1949696
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x19
	mov	v0.16b, v15.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
L2464b8:
	ldr	x1, [x25, #280]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L2465cc
L2464d0:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	ldp	d5, d4, [sp, #48]
	ldp	d6, d7, [sp, #16]
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L246510
	adrp	x8, #1949696
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
L246510:
	ldr	x21, [x25, #280]
	adrp	x24, #1974272
	ldr	x0, [x24, #3360]
	adrp	x8, #1953792
	ldr	x22, [x8, #3952]  // sel valueWithCGRect:
	mov	x1, x22
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #40]
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-152]
	ldr	x0, [x24, #3360]
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-144]
	adrp	x8, #1974272
	ldr	x0, [x8, #2592]
	adrp	x8, #1949696
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #152
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L2465cc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-136]
	adrp	x9, #1597440
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L246620
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	d9, d8, [sp, #240]
	ldp	d11, d10, [sp, #224]
	ldp	d13, d12, [sp, #208]
	ldp	d15, d14, [sp, #192]
	add	sp, sp, #336
	ret
L246620:
	bl	imp___stack_chk_fail

// @function 246624   
sub_246624:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #1974272
	ldr	x0, [x8, #2616]
	adrp	x8, #1949696
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1716224  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 246678   
sub_246678:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #464
	adrp	x8, #1597440
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #1974272
	ldr	x0, [x8, #2968]
	adrp	x8, #1953792
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L24695c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	adrp	x8, #1974272
	ldr	x0, [x8, #2992]
	adrp	x8, #1953792
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1949696
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L246980
	ldr	x8, [sp, #144]
	adrp	x9, #1949696
	adrp	x10, #1949696
	adrp	x11, #1953792
	adrp	x25, #1974272
	ldr	x26, [x8]
	adrp	x27, #1953792
	adrp	x28, #1953792
	str	x19, [sp, #32]
	stp	x26, x20, [sp]
L246758:
	mov	x21, #0
	ldr	x22, [x9, #2928]
	ldr	x24, [x10, #2936]
	ldr	x9, [x11, #960]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x9, x8, [sp, #40]
	stp	x24, x22, [sp, #16]
L246778:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L246790
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L246790:
	ldr	x8, [sp, #136]
	ldr	x23, [x8, x21, lsl #3]
	ldr	x0, [x25, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L24691c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x23
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L246910
	ldr	x8, [sp, #80]
	ldr	x22, [x8]
L2467fc:
	mov	x19, #0
	ldr	x25, [x27, #968]
	ldr	x8, [x28, #976]
	str	x8, [sp, #56]
	adrp	x8, #1949696
	ldr	x27, [x8, #3816]  // sel presentedViewController
	adrp	x8, #1953792
	ldr	x28, [x8, #1296]  // sel isBeingDismissed
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L246824:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L24683c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L24683c:
	ldr	x8, [sp, #72]
	ldr	x23, [x8, x19, lsl #3]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L2468d0
	mov	x0, x23
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x23, L2468d0
L24688c:
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2468a8
	mov	x0, x23
	bl	sub_2469cc
	tbnz	w0, #0, L246964
L2468a8:
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x20
	cbnz	x20, L24688c
L2468d0:
	add	x19, x19, #1
	cmp	x19, x26
	b.ne	L246824
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x24
	ldr	x20, [sp, #8]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x19, [sp, #32]
	adrp	x25, #1974272
	ldr	x26, [sp]
	adrp	x27, #1953792
	adrp	x28, #1953792
	cbnz	x0, L2467fc
L246910:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x24, x22, [sp, #16]
L24691c:
	add	x21, x21, #1
	ldr	x8, [sp, #48]
	cmp	x21, x8
	b.ne	L246778
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w21, #0
	adrp	x9, #1949696
	adrp	x10, #1949696
	adrp	x11, #1953792
	cbnz	x0, L246758
	b	L246984
L24695c:
	mov	w21, #0
	b	L24698c
L246964:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	w21, #1
	ldr	x19, [sp, #32]
	b	L246984
L246980:
	mov	w21, #0
L246984:
	mov	x0, x19
	bl	imp_objc_release
L24698c:
	ldur	x8, [x29, #-96]
	adrp	x9, #1597440
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2469c8
	mov	x0, x21
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L2469c8:
	bl	imp___stack_chk_fail

// @function 2469cc   
sub_2469cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1974272
	ldr	x0, [x8, #3880]
	adrp	x8, #1949696
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1949696
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L246a84
	adrp	x8, #1974272
	ldr	x0, [x8, #3920]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L246a84
	adrp	x8, #1974272
	ldr	x0, [x8, #3720]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L246a84
	adrp	x8, #1978368
	ldr	x0, [x8, #1128]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L246aa4
L246a84:
	mov	w21, #1
L246a88:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L246aa4:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1953792
	ldr	x21, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1843200  // str "PH"
	add	x2, x2, #1600
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L246b2c
	adrp	x8, #1953792
	ldr	x22, [x8, #616]  // sel containsString:
	adrp	x2, #1843200  // str "Remote"
	add	x2, x2, #1632
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L246b2c
	adrp	x2, #1843200  // str "ShareSheet"
	add	x2, x2, #1664
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L246b2c
	adrp	x2, #1843200  // str "SF"
	add	x2, x2, #1696
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L246b3c
L246b2c:
	mov	w21, #1
L246b30:
	mov	x0, x20
	bl	imp_objc_release
	b	L246a88
L246b3c:
	adrp	x2, #1843200  // str "MF"
	add	x2, x2, #1728
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L246b30

// @function 246b58   
sub_246b58:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L246b70
	ldp	x29, x30, [sp], #16
	ret
L246b70:
	adrp	x0, #1409024
	add	x0, x0, #2610
	bl	imp_objc_getClass
	adrp	x8, #1949696
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	adr	x2, #24
	nop
	adrp	x3, #4206592
	add	x3, x3, #616
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 246b9c   
sub_246b9c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x23, x4
	mov	x19, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	cbz	x20, L246c1c
	mov	x0, x20
	bl	sub_2469cc
	cbz	w0, L246c1c
	adrp	x8, #1974272
	ldr	x0, [x8, #2600]
	adrp	x8, #1949696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #2048]  // sel holdForSheet
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L246c1c:
	adrp	x8, #4206592
	ldr	x8, [x8, #616]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	mov	x4, x23
	blr	x8
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L246c1c

// @function 247008   
sub_247008:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #640
	adrp	x8, #1593344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	adrp	x8, #1970176
	ldr	x0, [x8, #2992]
	adrp	x8, #1949696
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1949696
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1945600
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #240
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L247350
	ldr	x8, [sp, #192]
	ldr	x22, [x8]
	adrp	x8, #1593344
	ldr	x8, [x8, #720]
	adrp	x9, #1945600
	adrp	x10, #1945600
	adrp	x11, #1949696
	adrp	x24, #1970176
	ldr	d8, [x8]
	adrp	x23, #4202496
	str	x19, [sp, #32]
	str	x22, [sp]
L2470dc:
	mov	x28, #0
	ldr	x21, [x9, #2928]
	ldr	x26, [x10, #2936]
	ldr	x27, [x11, #960]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #40]
	stp	x26, x21, [sp, #8]
	str	x27, [sp, #24]
L247100:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L247118
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L247118:
	ldr	x8, [sp, #184]
	ldr	x25, [x8, x28, lsl #3]
	ldr	x0, [x24, #3000]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L2472f4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #112
	add	x3, sp, #368
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2471fc
	ldr	x8, [sp, #128]
	ldr	x21, [x8]
L247184:
	mov	x19, #0
	adrp	x8, #1949696
	ldr	x26, [x8, #968]  // sel isKeyWindow
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L247198:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L2471b0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L2471b0:
	ldr	x8, [sp, #120]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x8, [x23, #632]
	cmp	x8, x27
	ccmp	w0, #0, #4, ne
	b.ne	L247334
	add	x19, x19, #1
	cmp	x22, x19
	b.ne	L247198
	add	x2, sp, #112
	add	x3, sp, #368
	mov	x0, x24
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L247184
L2471fc:
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x25
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #48
	add	x3, sp, #240
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2472dc
	ldr	x8, [sp, #64]
	ldr	x21, [x8]
L247248:
	mov	x22, #0
	adrp	x8, #1949696
	ldr	x25, [x8, #1464]  // sel isHidden
	nop
	ldr	x26, [x8, #1432]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L247264:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L24727c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L24727c:
	ldr	x8, [sp, #56]
	ldr	x27, [x8, x22, lsl #3]
	ldr	x8, [x23, #632]
	cmp	x8, x27
	b.eq	L2472b4
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2472b4
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.eq	L247334
L2472b4:
	add	x22, x22, #1
	cmp	x19, x22
	b.ne	L247264
	add	x2, sp, #48
	add	x3, sp, #240
	mov	x0, x24
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L247248
L2472dc:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x27, x19, [sp, #24]
	ldp	x22, x26, [sp]
	adrp	x24, #1970176
	ldr	x21, [sp, #16]
L2472f4:
	add	x28, x28, #1
	ldr	x8, [sp, #40]
	cmp	x28, x8
	b.ne	L247100
	add	x2, sp, #176
	sub	x3, x29, #240
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, #0
	adrp	x9, #1945600
	adrp	x10, #1945600
	adrp	x11, #1949696
	cbnz	x0, L2470dc
	b	L247354
L247334:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x19, [sp, #32]
	b	L247354
L247350:
	mov	x21, #0
L247354:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1593344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24739c
	mov	x0, x21
	add	sp, sp, #640
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
L24739c:
	bl	imp___stack_chk_fail

// @function 2473a0   
sub_2473a0:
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
	str	x2, [sp, #168]
	mov	x19, x1
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	adrp	x8, #1593344
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x22, x0
	cmp	w19, #60
	b.le	L247404
	mov	x24, #0
	b	L247988
L247404:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #1949696
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x22
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #544]  // sel reverseObjectEnumerator
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1945600
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	add	x3, sp, #272
	mov	x0, x20
	str	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L247914
	str	x22, [sp, #48]
	add	w8, w19, #1
	str	w8, [sp, #140]
	ldr	x8, [sp, #208]
	ldr	x22, [x8]
	nop
	ldr	d12, #103092
	adrp	x24, #1974272
	nop
	ldr	d13, #397976
L24749c:
	mov	x25, #0
	adrp	x8, #1949696
	ldr	x27, [x8, #1464]  // sel isHidden
	nop
	ldr	x28, [x8, #1472]
	adrp	x8, #1945600
	ldr	x9, [x8, #3008]  // sel bounds
	nop
	ldr	x19, [x8, #2928]
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #176]
	adrp	x8, #1970176
	ldr	x9, [x8, #2144]  // sel convertPoint:fromView:
	adrp	x8, #1949696
	ldr	x8, [x8, #1496]  // sel clipsToBounds
	stp	x8, x9, [sp, #152]
	adrp	x8, #1949696
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #144]
	adrp	x8, #1949696
	ldr	x9, [x8, #1536]  // sel backgroundColor
	nop
	ldr	x10, [x8, #1808]
	adrp	x8, #1945600
	ldr	x8, [x8, #2984]  // sel layer
	stp	x8, x9, [sp, #112]
	adrp	x8, #1957888
	ldr	x8, [x8, #2528]  // sel contents
	str	x8, [sp, #104]
	adrp	x8, #1957888
	ldr	x9, [x8, #2512]  // sel borderWidth
	adrp	x8, #1949696
	ldr	x8, [x8, #184]  // sel sublayers
	stp	x8, x9, [sp, #80]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
	adrp	x8, #1945600
	ldr	x8, [x8, #3520]  // sel count
	stp	x10, x8, [sp, #64]
	mov	x26, x19
L247540:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L247558
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L247558:
	ldr	x8, [sp, #200]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24759c
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.lt	L24759c
	mov	x0, x21
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	bl	imp_CGRectIsEmpty
	cbz	w0, L2475b8
L24759c:
	mov	x0, x21
	bl	imp_objc_release
L2475a4:
	add	x25, x25, #1
	cmp	x23, x25
	mov	x19, x26
	b.ne	L247540
	b	L2478f0
L2475b8:
	ldr	x0, [x24, #1136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w19, #0, L2475a4
	mov	x0, x21
	ldr	x1, [sp, #160]
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	x0, x21
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	bl	imp_CGRectContainsPoint
	mov	x19, x0
	tbnz	w0, #0, L247634
	mov	x0, x21
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2475a4
L247634:
	mov	x0, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	ldr	w1, [sp, #140]
	ldr	x2, [sp, #168]
	bl	sub_2473a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L24797c
	cbz	w19, L2478e0
	str	x24, [sp, #128]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #1970176
	ldr	x0, [x8, #2656]
	mov	x19, x26
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x21, [sp, #176]
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L247964
	adrp	x8, #1970176
	ldr	x0, [x8, #2648]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L247964
	adrp	x8, #1970176
	ldr	x0, [x8, #3056]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L247964
	adrp	x8, #1970176
	ldr	x0, [x8, #3080]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L247964
	adrp	x8, #1970176
	ldr	x0, [x8, #3520]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L247964
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #144]
	adrp	x2, #1781760  // str "Passthrough"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	mov	x21, x24
	tbnz	w0, #0, L247778
	mov	x0, x19
	ldr	x1, [sp, #144]
	adrp	x2, #1839104  // str "TouchFallback"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	tbz	w0, #0, L247790
L247778:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x24, [sp, #128]
	b	L2478bc
L247790:
	mov	x0, x21
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	xzr, [sp, #264]
	cbz	x0, L2477dc
	add	x5, sp, #264
	mov	x0, x24
	ldr	x1, [sp, #64]
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	d0, [sp, #264]
	fcmp	d0, d13
	b.gt	L247950
	cbz	w0, L247950
L2477dc:
	str	x24, [sp, #40]
	mov	x0, x21
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L24791c
	str	x21, [sp, #32]
	mov	x0, x24
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.gt	L247930
	mov	x0, x24
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stp	x0, x24, [sp, #8]
	ldr	x21, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	ldr	x24, [sp, #32]
	mov	x0, x24
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x19, [sp]
	mov	x19, x0
	mov	x1, x21
	mov	x21, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	cmp	x8, x24
	ldr	x24, [sp, #128]
	b.hi	L247970
L2478bc:
	ldr	x8, [sp, #168]
	cbz	x8, L2478e0
	ldr	x8, [sp, #168]
	ldr	x8, [x8]
	cbnz	x8, L2478e0
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	ldr	x8, [sp, #168]
	str	x0, [x8]
L2478e0:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x24, #1974272
	b	L2475a4
L2478f0:
	add	x2, sp, #192
	add	x3, sp, #272
	mov	x0, x20
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24749c
	mov	x24, #0
	b	L24797c
L247914:
	mov	x24, #0
	b	L247980
L24791c:
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	b	L247954
L247930:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x24, [sp, #32]
	b	L247964
L247950:
	mov	x0, x24
L247954:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x24, x21
L247964:
	mov	x0, x24
	bl	imp_objc_release
	mov	x21, x24
L247970:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
L24797c:
	ldr	x22, [sp, #48]
L247980:
	mov	x0, x20
	bl	imp_objc_release
L247988:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #1593344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2479d8
	mov	x0, x24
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
	b	imp_objc_autoreleaseReturnValue
L2479d8:
	bl	imp___stack_chk_fail

// @function 248db4   
sub_248db4:
	ldr	x0, [x0, #32]
	adrp	x8, #1945600
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 2493e4   
sub_2493e4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #1961984
	ldr	x0, [x8, #2560]
	adrp	x8, #1941504
	ldr	x1, [x8, #864]  // sel dump
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1961984
	ldr	x0, [x8, #3248]
	adrp	x8, #1941504
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 249458   
sub_249458:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1961984
	ldr	x0, [x8, #2800]
	adrp	x8, #1937408
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_sync_enter
	adrp	x21, #4194304
	ldr	x0, [x21, #624]
	adrp	x8, #1937408
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L2494d8
	ldr	x0, [x21, #624]
	adrp	x8, #1937408
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #1683456  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L2494e0
L2494d8:
	adrp	x21, #1830912  // str "(\u043f\u0443\u0441\u0442\u043e)"
	add	x21, x21, #2112
L2494e0:
	mov	x0, x20
	bl	imp_objc_sync_exit
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x0, [x8, #3248]
	adrp	x8, #1941504
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 24955c   
sub_24955c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #1961984
	ldr	x0, [x8, #2904]
	adrp	x8, #1941504
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #1830912  // str "cld.flex.lastLog"
	add	x2, x2, #2080
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1830912  // str "(\u043f\u0443\u0441\u0442\u043e)"
	add	x8, x8, #2112
	cmp	x0, #0
	csel	x21, x8, x0, eq
	adrp	x8, #1961984
	ldr	x0, [x8, #3248]
	adrp	x8, #1941504
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 24976c   
sub_24976c:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	adrp	x8, #1585152
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #1961984
	ldr	x0, [x8, #2568]
	adrp	x8, #1937408
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1732608  // str "debug.flex"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x20, #4194304
	ldr	x0, [x20, #632]
	tbz	w8, #0, L249900
	cbnz	x0, L24991c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #1961984
	ldr	x0, [x8, #2992]
	adrp	x8, #1941504
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1937408
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2498f8
	ldr	x8, [sp, #112]
	ldr	x25, [x8]
	adrp	x8, #1937408
	adrp	x9, #1937408
	adrp	x27, #1961984
L24986c:
	mov	x26, x19
	mov	x28, #0
	ldr	x22, [x8, #2928]
	ldr	x23, [x9, #2936]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L249884:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L24989c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L24989c:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x28, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L249960
	add	x28, x28, #1
	cmp	x19, x28
	b.ne	L249884
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x26
	adrp	x8, #1937408
	adrp	x9, #1937408
	cbnz	x0, L24986c
L2498f8:
	mov	x0, x20
	b	L249918
L249900:
	adrp	x8, #1937408
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, #632]
	str	xzr, [x20, #632]
L249918:
	bl	imp_objc_release
L24991c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1585152
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24a48c
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
L249960:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x19, x26
	adrp	x26, #4194304
	cbz	x21, L24991c
	adrp	x8, #1966080
	ldr	x0, [x8, #1136]
	bl	imp_objc_alloc
	adrp	x8, #1945600
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x8, [x26, #632]
	str	x0, [x26, #632]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #1585152
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
	ldr	x0, [x26, #632]
	adrp	x8, #1945600
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x25, #1961984
	ldr	x0, [x25, #2696]
	adrp	x8, #1937408
	ldr	x20, [x8, #3280]  // sel clearColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x21, [sp, #72]
	mov	x21, x0
	ldr	x0, [x26, #632]
	adrp	x8, #1937408
	ldr	x27, [x8, #2976]  // sel setBackgroundColor:
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x0, [x8, #3104]
	adrp	x8, #1937408
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	str	x24, [sp, #16]
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x25, #2696]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1937408
	ldr	x22, [x8, #3176]  // sel view
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	adrp	x8, #1945600
	ldr	x1, [x8, #400]  // sel setRootViewController:
	str	x21, [sp, #64]
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x26, #632]
	adrp	x8, #1937408
	ldr	x1, [x8, #3160]  // sel setHidden:
	str	x1, [sp, #8]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #1961984
	ldr	x0, [x8, #2744]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x26, #632]
	adrp	x8, #1961984
	ldr	x1, [x8, #2168]  // sel setOutline:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	adrp	x8, #1961984
	ldr	x20, [x8, #2088]  // sel outline
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1937408
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	str	x23, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	str	x1, [sp, #56]
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	adrp	x8, #1961984
	ldr	x24, [x8, #2176]  // sel systemPinkColor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x28, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3136]  // sel CGColor
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	str	x1, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x25
	ldr	x0, [x25, #2696]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #94032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x23, [sp, #8]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1937408
	ldr	x24, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #88]
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x0, [x8, #2744]
	ldr	x25, [sp, #16]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x26, #632]
	adrp	x8, #1961984
	ldr	x1, [x8, #2184]  // sel setCard:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x28, #2696]
	adrp	x8, #1941504
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	str	x1, [sp, #32]
	nop
	ldr	d0, #92512
	nop
	ldr	d1, #95488
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #632]
	adrp	x8, #1957888
	ldr	x20, [x8, #1856]  // sel card
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #24]
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x0, [x8, #2656]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x26, #632]
	adrp	x8, #1961984
	ldr	x1, [x8, #2192]  // sel setInfo:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	adrp	x8, #1961984
	ldr	x27, [x8, #2096]  // sel info
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x28, #2696]
	mov	x23, x28
	adrp	x8, #1941504
	ldr	x25, [x8, #104]  // sel whiteColor
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1961984
	ldr	x0, [x8, #3112]
	adrp	x8, #1585152
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #1941504
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1961984
	ldr	x1, [x8, #2200]  // sel copyTapped
	adrp	x0, #1830912  // str "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"
	add	x0, x0, #2528
	bl	sub_24abf8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #2208]  // sel upTapped
	adrp	x0, #1699840  // str "\u0412\u044b\u0448\u0435"
	add	x0, x0, #3136
	bl	sub_24abf8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #2216]  // sel closeTapped
	adrp	x0, #1679360  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_24abf8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x27, [sp, #88]
	mov	x0, x27
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1957888
	ldr	x0, [x8, #2848]
	adrp	x8, #1937408
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x26, #632]
	adrp	x8, #1957888
	ldr	x1, [x8, #2224]  // sel setDot:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1933312
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-4589449495267246080
	fmov	d0, x8
	fadd	d8, d2, d0
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	nop
	ldr	d0, #91684
	fmul	d9, d3, d0
	ldr	x0, [x26, #632]
	adrp	x8, #1957888
	ldr	x20, [x8, #2056]  // sel dot
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4631670741773844480
	fmov	d2, x8
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x28, [sp, #80]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #23.00000000
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d8, #1.00000000
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	nop
	ldr	d1, #91092
	ldr	x1, [sp, #32]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #40]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x26, #632]
	adrp	x8, #1957888
	ldr	x3, [x8, #2232]  // sel dotTapped
	adrp	x8, #1937408
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1957888
	ldr	x0, [x8, #3616]
	bl	imp_objc_alloc
	ldr	x2, [x26, #632]
	adrp	x8, #1957888
	ldr	x3, [x8, #1440]  // sel dragged:
	adrp	x8, #1937408
	ldr	x22, [x8, #3880]  // sel initWithTarget:action:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #1937408
	ldr	x25, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x21
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1957888
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	ldr	x2, [x26, #632]
	adrp	x8, #1957888
	ldr	x3, [x8, #2240]  // sel held:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3888]  // sel setMinimumPressDuration:
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x26, #632]
	adrp	x8, #1957888
	ldr	x1, [x8, #2120]  // sel restyleDot
	bl	imp_objc_msgSend
	adrp	x8, #1957888
	ldr	x0, [x8, #2560]
	adrp	x8, #1933312
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1826816  // str "flex: on (tap the circle, then any element; hold the circle for logs)"
	add	x2, x2, #2560
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	b	L249918
L24a48c:
	bl	imp___stack_chk_fail

// @function 24a490   
sub_24a490:
	sub	sp, sp, #448
	stp	d9, d8, [sp, #336]
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	adrp	x8, #1581056
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	sub_3df60
	tbnz	w0, #0, L24a6c8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	adrp	x8, #1826816  // str "__NSCFLocalSessionTask"
	add	x8, x8, #2144
	stp	q0, q0, [sp, #16]
	adrp	x9, #1826816  // str "__NSCFURLSessionTask"
	add	x9, x9, #2176
	adrp	x10, #1826816  // str "NSURLSessionTask"
	add	x10, x10, #2208
	stp	x8, x9, [sp, #168]
	str	x10, [sp, #184]
	adrp	x8, #1957888
	ldr	x0, [x8, #2592]
	adrp	x8, #1933312
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #168
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #192
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24a69c
	ldr	x8, [sp, #32]
	ldr	x25, [x8]
	add	x28, sp, #128
	nop
	ldr	d8, #91032
	nop
	ldr	d9, #90344
L24a55c:
	mov	x26, #0
	adrp	x8, #1937408
	ldr	x21, [x8, #360]  // sel UTF8String
	adrp	x8, #1933312
	ldr	x27, [x8, #3984]  // sel resume
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L24a578:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L24a590
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L24a590:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x26, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_objc_getClass
	cbz	x0, L24a674
	str	wzr, [sp, #164]
	add	x1, sp, #164
	bl	imp_class_copyMethodList
	mov	x23, x0
	ldr	w8, [sp, #164]
	cbz	w8, L24a5e8
	mov	x22, #0
L24a5c8:
	ldr	x0, [x23, x22, lsl #3]
	bl	imp_method_getName
	cmp	x0, x27
	b.eq	L24a5f4
	add	x22, x22, #1
	ldr	w8, [sp, #164]
	cmp	x22, x8
	b.lo	L24a5c8
L24a5e8:
	mov	x0, x23
	bl	imp_free
	b	L24a674
L24a5f4:
	ldr	x22, [x23, x22, lsl #3]
	mov	x0, x23
	bl	imp_free
	cbz	x22, L24a674
	stp	xzr, x28, [sp, #128]
	str	d8, [sp, #144]
	mov	x0, x22
	bl	imp_method_getImplementation
	str	x0, [sp, #152]
	adrp	x8, #1581056
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	str	d9, [sp, #88]
	adr	x9, #1928
	nop
	adrp	x8, #1671168
	add	x8, x8, #4016
	stp	x9, x8, [sp, #96]
	stp	x28, x27, [sp, #112]
	add	x0, sp, #80
	bl	imp_objc_retainBlock
	mov	x23, x0
	bl	imp_imp_implementationWithBlock
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x24
	bl	imp_method_setImplementation
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
L24a674:
	add	x26, x26, #1
	cmp	x26, x20
	b.ne	L24a578
	add	x2, sp, #16
	add	x3, sp, #192
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24a55c
L24a69c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #12032
	movk	w1, #22888, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1581056
	ldr	x1, [x1, #808]
	adrp	x2, #1671168
	add	x2, x2, #3920
	bl	imp_dispatch_after
L24a6c8:
	ldur	x8, [x29, #-112]
	adrp	x9, #1581056
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24a704
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	ldp	d9, d8, [sp, #336]
	add	sp, sp, #448
	ret
L24a704:
	bl	imp___stack_chk_fail
	mov	x19, x0
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 24a724   
sub_24a724:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	sub_24976c
	adrp	x25, #1957888
	ldr	x0, [x25, #2616]
	adrp	x8, #1933312
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1646592
	nop
	ldr	x21, [x8, #160]
	adrp	x26, #1957888
	ldr	x0, [x26, #2984]
	adrp	x8, #1937408
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1933312
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1671168
	add	x5, x5, #3952
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1581056
	ldr	x8, [x8, #392]
	ldr	x20, [x8]
	ldr	x0, [x26, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #1671168
	add	x5, x5, #3984
	mov	x0, x19
	mov	x1, x24
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 24a85c   
sub_24a85c:
	b	sub_24976c

// @function 24a860   
sub_24a860:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #1957888
	ldr	x0, [x8, #2560]
	adrp	x8, #1937408
	ldr	x1, [x8, #864]  // sel dump
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	w8, #3393
	movk	w8, #3, lsl #16
	cmp	x0, x8
	b.lo	L24a8ec
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #-3392
	movk	x8, #65532, lsl #16
	add	x2, x0, x8
	adrp	x8, #1937408
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
L24a8ec:
	adrp	x8, #1957888
	ldr	x0, [x8, #2904]
	adrp	x8, #1937408
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #1826816  // str "cld.flex.lastLog"
	add	x3, x3, #2080
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24a93c   
sub_24a93c:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #1933312
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1826816  // str "_TtC"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	cbz	w0, L24abc0
	adrp	x8, #1957888
	ldr	x19, [x8, #3448]
	adrp	x8, #1937408
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	str	x20, [sp, #8]
	mov	x0, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1957888
	ldr	x0, [x8, #2784]
	adrp	x8, #1933312
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	xzr, [sp, #40]
	adrp	x19, #1949696
	ldr	x1, [x19, #4088]  // sel isAtEnd
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24ab5c
	adrp	x8, #1957888
	ldr	x9, [x8, #672]  // sel scanInteger:
	nop
	ldr	x23, [x8, #2152]
	adrp	x8, #1937408
	ldr	x24, [x8, #384]  // sel string
	adrp	x8, #1933312
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #24]
	adrp	x8, #1945600
	ldr	x8, [x8, #3120]  // sel substringWithRange:
	str	x8, [sp, #16]
	adrp	x8, #1933312
	ldr	x27, [x8, #3936]  // sel addObject:
	adrp	x8, #1957888
	ldr	x28, [x8, #2160]  // sel setScanLocation:
	ldr	x19, [x19, #4088]
L24aa60:
	add	x2, sp, #40
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	w0, L24ab5c
	ldr	x8, [sp, #40]
	cmp	x8, #1
	b.lt	L24ab5c
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	add	x25, x8, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x25, x26
	b.hi	L24ab5c
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x3, [sp, #40]
	mov	x0, x22
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	add	x2, x8, x0
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L24aa60
L24ab5c:
	adrp	x8, #1933312
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L24abac
	adrp	x8, #1933312
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #1699840  // str "."
	add	x2, x2, #2752
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #8]
	b	L24abcc
L24abac:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L24abc0:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
L24abcc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_autoreleaseReturnValue

// @function 24abf8   
sub_24abf8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	adrp	x8, #1957888
	ldr	x20, [x8, #2848]
	adrp	x8, #1937408
	ldr	x21, [x8, #48]  // sel buttonWithType:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1957888
	ldr	x0, [x8, #3112]
	adrp	x8, #1581056
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #1937408
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #1957888
	ldr	x0, [x22, #2696]
	adrp	x8, #1937408
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #1937408
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #89924
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1933312
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #10.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4190208
	ldr	x2, [x8, #632]
	adrp	x8, #1937408
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	x3, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 24adb0   
sub_24adb0:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	str	x0, [sp, #72]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1957888
	ldr	x0, [x8, #2568]
	adrp	x8, #1933312
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1728512  // str "debug.flex"
	add	x2, x2, #1600
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L24b104
	adrp	x8, #1957888
	ldr	x1, [x8, #2248]  // sel originalRequest
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	cbz	x0, L24ae4c
	str	wzr, [sp, #60]
	b	L24ae6c
L24ae4c:
	adrp	x8, #1957888
	ldr	x1, [x8, #2256]  // sel currentRequest
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w8, #1
	str	w8, [sp, #60]
L24ae6c:
	str	x0, [sp, #48]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #1945600
	ldr	x25, [x8, #4056]  // sel URL
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1945600
	ldr	x22, [x8, #2352]  // sel host
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x24, L24b0e4
	adrp	x8, #1957888
	ldr	x8, [x8, #2632]
	str	x8, [sp, #40]
	adrp	x8, #1957888
	ldr	x21, [x8, #2864]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #1937408
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #896]  // sel localizedStringFromDate:dateStyle:timeStyle:
	mov	x0, x21
	str	x2, [sp, #32]
	mov	x3, #0
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1957888
	ldr	x1, [x8, #2264]  // sel HTTPMethod
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1687552  // str "GET"
	add	x8, x8, #3968
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1675264  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #1937408
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x22, x8, [sp, #16]
	stp	x27, x20, [sp]
	adrp	x2, #1826816  // str "%@ %@ %@%@"
	add	x2, x2, #2592
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x8, #1953792
	ldr	x0, [x8, #2800]
	adrp	x8, #1929216
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_sync_enter
	adrp	x20, #4186112
	ldr	x0, [x20, #624]
	cbnz	x0, L24b078
	adrp	x8, #1953792
	ldr	x0, [x8, #2784]
	adrp	x8, #1929216
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #624]
	str	x0, [x20, #624]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #624]
L24b078:
	adrp	x8, #1929216
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x0, [x20, #624]
	adrp	x8, #1929216
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #301
	b.lo	L24b0cc
	ldr	x24, [x20, #624]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x3, x0, #300
	adrp	x8, #1933312
	ldr	x1, [x8, #368]  // sel removeObjectsInRange:
	mov	x0, x24
	mov	x2, #0
	bl	imp_objc_msgSend
L24b0cc:
	mov	x0, x22
	bl	imp_objc_sync_exit
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L24b0e4:
	mov	x0, x23
	bl	imp_objc_release
	ldr	w8, [sp, #60]
	cbz	w8, L24b0fc
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L24b0fc:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L24b104:
	ldr	x9, [sp, #72]
	ldp	x8, x1, [x9, #32]
	ldr	x8, [x8, #8]
	ldr	x8, [x8, #24]
	mov	x0, x19
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	b	imp_objc_release
	mov	x23, x1
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_sync_exit
	b	L24b15c
	mov	x23, x1
	mov	x21, x0
L24b15c:
	mov	x0, x21
	cmp	w23, #1
	b.ne	L24b174
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L24b104
L24b174:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 24b680   
sub_24b680:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #1953792
	ldr	x20, [x8, #2632]
	nop
	ldr	x0, [x8, #2624]
	adrp	x8, #1929216
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1675264  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1822720  // str "47.9.0"
	add	x8, x8, #2784
	cmp	x0, #0
	csel	x25, x8, x0, eq
	adrp	x8, #1953792
	ldr	x0, [x8, #2920]
	adrp	x8, #1933312
	ldr	x1, [x8, #664]  // sel currentDevice
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #672]  // sel systemVersion
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x25, x0, [sp]
	adrp	x2, #1822720  // str "com.zhiliaoapp.musically/%@ (iPhone; iOS %@; Scale/3.00)"
	add	x2, x2, #2752
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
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
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 24b7b4   
sub_24b7b4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #2272]  // sel revealWhenReady:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24ba5c   
sub_24ba5c:
	ldr	x0, [x0, #32]
	adrp	x8, #1933312
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 24ba70   
sub_24ba70:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	w8, [x19, #40]
	add	w2, w8, #1
	adrp	x8, #1953792
	ldr	x1, [x8, #2272]  // sel revealWhenReady:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24be78   
sub_24be78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L24be98
L24be8c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L24be98:
	adrp	x0, #1429504
	add	x0, x0, #2363
	bl	imp_objc_getClass
	mov	x20, x0
	cbnz	x0, L24bebc
	adrp	x0, #1429504
	add	x0, x0, #2393
	bl	imp_objc_getClass
	mov	x20, x0
L24bebc:
	adrp	x0, #1388544
	add	x0, x0, #1446
	bl	imp_objc_getClass
	cbz	x20, L24be8c
	mov	x19, x0
	cbz	x0, L24be8c
	adrp	x8, #1953792
	ldr	x1, [x8, #920]  // sel updateUI
	adr	x2, #192
	nop
	adrp	x3, #4186112
	add	x3, x3, #648
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #1953792
	ldr	x1, [x8, #2304]  // sel componentUnmount
	adr	x2, #836
	nop
	adrp	x3, #4186112
	add	x3, x3, #656
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #1953792
	ldr	x1, [x8, #2312]  // sel handleAppWillResignActive
	adr	x2, #924
	nop
	adrp	x3, #4186112
	add	x3, x3, #664
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #1953792
	ldr	x1, [x8, #2320]  // sel handleAppDidBecomeActive
	adr	x2, #1008
	nop
	adrp	x3, #4186112
	add	x3, x3, #672
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #1060
	nop
	adrp	x3, #4186112
	add	x3, x3, #680
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #1340
	nop
	adrp	x3, #4186112
	add	x3, x3, #688
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 24bf9c   
sub_24bf9c:
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x19, x0
	adrp	x8, #1576960
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4186112
	ldr	x8, [x8, #648]
	blr	x8
	add	x0, sp, #136
	mov	x1, x19
	bl	imp_objc_initWeak
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x23, #1953792
	ldr	x0, [x23, #2576]
	adrp	x8, #1925120
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	d0, #83796
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #144]
	ldr	x0, [x23, #2576]
	fmov	d0, #0.50000000
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #152]
	ldr	x0, [x23, #2576]
	nop
	ldr	d0, #83828
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #160]
	ldr	x0, [x23, #2576]
	fmov	d0, #2.50000000
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #168]
	adrp	x8, #1949696
	ldr	x0, [x8, #2592]
	adrp	x8, #1925120
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #144
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1925120
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #176
	stp	x1, x19, [sp, #8]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24c1d0
	ldr	x8, [sp, #80]
	ldr	x25, [x8]
	add	x8, sp, #24
	add	x21, x8, #32
	nop
	ldr	d8, #84088
	adrp	x27, #1572864
	ldr	x27, [x27, #768]
	nop
	ldr	d9, #83248
	adr	x28, #1848
	nop
	adrp	x26, #1572864
	add	x26, x26, #2176
	adrp	x22, #1572864
	ldr	x22, [x22, #808]
L24c12c:
	mov	x20, #0
	adrp	x8, #1929216
	ldr	x23, [x8, #648]  // sel doubleValue
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L24c140:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L24c158
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L24c158:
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
	b.ne	L24c140
	add	x2, sp, #64
	add	x3, sp, #176
	ldp	x1, x0, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24c12c
L24c1d0:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-112]
	adrp	x9, #1572864
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24c21c
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	add	sp, sp, #432
	ret
L24c21c:
	bl	imp___stack_chk_fail
	b	L24c228
	b	L24c228
L24c228:
	mov	x19, x0
	add	x0, sp, #136
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 24c240   
sub_24c240:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x22, #1974272
	ldr	x1, [x22, #304]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #2616]  // sel stop
	bl	imp_objc_msgSend
	ldr	x1, [x22, #304]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #4182016
	ldr	x8, [x8, #656]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 24c2b8   
sub_24c2b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4182016
	ldr	x8, [x8, #664]
	blr	x8
	adrp	x8, #1974272
	ldr	x1, [x8, #304]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #1016]  // sel player
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1941504
	ldr	x1, [x8, #3376]  // sel pause
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24c32c   
sub_24c32c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4182016
	ldr	x8, [x8, #672]
	blr	x8
	adrp	x8, #1974272
	ldr	x1, [x8, #304]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24c380   
sub_24c380:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #4182016
	ldr	x8, [x8, #680]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L24c49c
	adrp	x8, #1974272
	ldr	x1, [x8, #312]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1949696
	ldr	x1, [x8, #912]  // sel comp
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L24c494
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #49664
	movk	w1, #3051, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #1572864
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #82432
	str	d0, [sp, #8]
	adr	x8, #11912
	nop
	adrp	x9, #1572864
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #1572864
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L24c494:
	mov	x0, x20
	bl	imp_objc_release
L24c49c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 24c4b8   
sub_24c4b8:
	sub	sp, sp, #256
	stp	d11, d10, [sp, #144]
	stp	d9, d8, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x19, x0
	adrp	x8, #4182016
	ldr	x8, [x8, #688]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #312]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1949696
	ldr	x1, [x8, #912]  // sel comp
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L24c694
	adrp	x8, #1974272
	ldr	x1, [x8, #304]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L24c730
	adrp	x8, #1929216
	ldr	x23, [x8, #1408]  // sel superview
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L24c69c
	adrp	x8, #1929216
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w24, #0, L24c6a4
	adrp	x1, #1425408
	add	x1, x1, #2577
	mov	x0, x19
	bl	sub_24e004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1925120
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	nop
	ldr	d0, #82320
	fmul	d0, d2, d0
	frinta	d0, d0
	fcmp	d8, d0
	fcsel	d8, d8, d0, mi
	adrp	x8, #1949696
	ldr	x0, [x8, #2744]
	adrp	x8, #1925120
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L24c688
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x24, x0
	b.ne	L24c678
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	nop
	ldr	d0, #376880
	fmul	d0, d8, d0
	fcmp	d3, d0
	b.ls	L24c76c
L24c678:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L24c688:
	mov	x0, x22
	bl	imp_objc_release
	b	L24c730
L24c694:
	mov	x21, #0
	b	L24c730
L24c69c:
	mov	x0, x22
	bl	imp_objc_release
L24c6a4:
	bl	imp_CACurrentMediaTime
	adrp	x8, #4182016
	ldr	d1, [x8, #768]
	fsub	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d1, d2
	b.mi	L24c730
	str	d0, [x8, #768]
	sub	x0, x29, #104
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #1572864
	ldr	x8, [x8, #768]
	str	x8, [sp, #96]
	nop
	ldr	d0, #81760
	str	d0, [sp, #104]
	adr	x8, #11292
	nop
	adrp	x9, #1572864
	add	x9, x9, #2176
	stp	x8, x9, [sp, #112]
	add	x8, sp, #96
	add	x22, x8, #32
	sub	x1, x29, #104
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x0, #1572864
	ldr	x0, [x0, #808]
	add	x1, sp, #96
	bl	imp_dispatch_async
	mov	x0, x22
	bl	imp_objc_destroyWeak
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
L24c730:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	d9, d8, [sp, #160]
	ldp	d11, d10, [sp, #144]
	add	sp, sp, #256
	ret
L24c76c:
	adrp	x8, #1929216
	ldr	x23, [x8, #160]  // sel frame
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x21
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
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w25, #0, L24c688
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #1925120
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x22, L24c814
	adrp	x8, #1925120
	ldr	x1, [x8, #3720]  // sel transform
	add	x23, sp, #48
	add	x8, sp, #48
	mov	x0, x22
	bl	imp_objc_msgSend
	b	L24c824
L24c814:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	add	x23, sp, #48
	str	q0, [sp, #48]
L24c824:
	ldp	q0, q1, [x23]
	ldr	q2, [x23, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #1925120
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L24c688

// @function 24c84c   
sub_24c84c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L24c870
	mov	x0, x19
	bl	sub_24c880
L24c870:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24c880   
sub_24c880:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1472
	adrp	x8, #1572864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
	bl	imp_objc_retain
	adrp	x1, #1384448
	add	x1, x1, #2218
	str	x0, [sp, #168]
	bl	sub_24e004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1949696
	ldr	x0, [x8, #2744]
	adrp	x8, #1925120
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1925120
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	str	x19, [sp, #176]
	cbz	w0, L24de6c
	adrp	x8, #1929216
	ldr	x1, [x8, #1280]  // sel window
	ldr	x0, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L24de6c
	adrp	x8, #1974272
	ldr	x1, [x8, #304]
	ldr	x19, [sp, #168]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	adrp	x1, #1425408
	add	x1, x1, #2520
	mov	x0, x19
	bl	sub_24e004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	cbz	x0, L24c9e0
	adrp	x1, #1425408
	add	x1, x1, #2535
	bl	sub_24e004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L24c9e0
	adrp	x1, #1425408
	add	x1, x1, #2545
	mov	x0, x19
	bl	sub_24e004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #152]
	bl	imp_objc_release
	str	x19, [sp, #56]
	mov	x0, x19
	bl	sub_24e0d8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #96]
	bl	imp_objc_release
	b	L24c9ec
L24c9e0:
	str	xzr, [sp, #96]
	str	xzr, [sp, #152]
	str	xzr, [sp, #56]
L24c9ec:
	adrp	x8, #1949696
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x19, [sp, #96]
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retain
	str	x0, [sp, #120]
	adrp	x0, #1757184  // str "AWEAwemeModel"
	add	x0, x0, #1600
	bl	imp_NSClassFromString
	mov	x23, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #2944]  // sel length
	ldr	x0, [sp, #120]
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #152]
	cbz	x8, L24cabc
	cbnz	x0, L24cabc
	ldr	x0, [sp, #152]
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L24cabc
	ldr	x0, [sp, #152]
	bl	sub_24e0d8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1949696
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L24cab4
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	str	x20, [sp, #120]
L24cab4:
	mov	x0, x19
	bl	imp_objc_release
L24cabc:
	ldr	x0, [sp, #120]
	bl	sub_24e540
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L24cb3c
	adrp	x8, #1949696
	ldr	x0, [x8, #2776]
	adrp	x8, #1925120
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #480]  // sel attributesOfItemAtPath:error:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x20, L24cb44
	adrp	x8, #1949696
	ldr	x1, [x8, #2360]  // sel fileSize
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #1, lsl #12
	csel	x0, x19, xzr, hi
	b	L24cb48
L24cb3c:
	mov	x20, #0
	b	L24cb48
L24cb44:
	mov	x0, #0
L24cb48:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #152]
	str	x22, [sp, #80]
	cbnz	x8, L24cd54
	cbnz	x22, L24cd54
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L24cbd8
	ldr	x0, [sp, #120]
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L24cbe0
	adrp	x8, #4182016
	ldr	x0, [x8, #704]
	adrp	x8, #1929216
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L24cbe8
	mov	x24, x0
	bl	imp_objc_retain
	b	L24cd30
L24cbd8:
	str	xzr, [sp, #152]
	b	L24cd54
L24cbe0:
	mov	x19, #0
	b	L24cd3c
L24cbe8:
	mov	x24, x0
	adrp	x19, #4182016
	ldr	x0, [x19, #712]
	cbnz	x0, L24cc28
	adrp	x8, #1949696
	ldr	x0, [x8, #3096]
	adrp	x8, #1929216
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #712]
	str	x0, [x19, #712]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #712]
L24cc28:
	adrp	x8, #1925120
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24cd30
	ldr	x0, [x19, #712]
	adrp	x8, #1925120
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x0, #1818624  // str "AWEAwemeManager"
	add	x0, x0, #2976
	bl	imp_NSClassFromString
	mov	x19, x0
	adrp	x0, #1818624  // str "requestAwemeItemWithID:completion:"
	add	x0, x0, #3008
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L24cd30
	add	x0, sp, #704
	mov	x1, x25
	bl	imp_objc_initWeak
	adrp	x8, #1572864
	ldr	x8, [x8, #768]
	str	x8, [sp, #712]
	nop
	ldr	d0, #80284
	str	d0, [sp, #720]
	adr	x8, #6904
	nop
	adrp	x9, #1667072
	add	x9, x9, #0
	str	x8, [sp, #728]
	str	x9, [sp, #736]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #744]
	add	x8, sp, #712
	add	x0, x8, #40
	add	x1, sp, #704
	str	x0, [sp, #160]
	bl	imp_objc_copyWeak
	add	x0, sp, #712
	bl	imp_objc_retainBlock
	mov	x26, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x27
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L24cd10:
	add	x0, sp, #712
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #744]
	bl	imp_objc_release
	add	x0, sp, #704
	bl	imp_objc_destroyWeak
L24cd30:
	mov	x19, x24
	mov	x0, x24
	bl	imp_objc_release
L24cd3c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	str	x19, [sp, #152]
	cbz	x19, L24d670
L24cd54:
	ldr	x0, [sp, #80]
	cbz	x0, L24d0d8
	bl	imp_objc_retain
L24cd60:
	mov	x19, x0
L24cd64:
	adrp	x8, #1929216
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1728512  // str "http"
	add	x2, x2, #640
	stp	x1, x19, [sp, #128]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24cd98
	adrp	x2, #1810432  // str "/"
	add	x2, x2, #992
	ldp	x1, x0, [sp, #128]
	bl	imp_objc_msgSend
	cbz	w0, L24de2c
L24cd98:
	adrp	x0, #1818624  // str "_TtC21TikTokUserProfileImpl43TTKProfileBackgroundVideoPreviewContentView"
	add	x0, x0, #2880
	bl	imp_NSClassFromString
	mov	x19, x0
	movi	v0.16b, #0
	add	x8, sp, #288
	stp	q0, q0, [x8, #192]
	stp	q0, q0, [x8, #160]
	adrp	x8, #1929216
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #176]
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #448
	add	x3, sp, #896
	str	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24cea8
	ldr	x8, [sp, #464]
	ldr	x23, [x8]
	nop
	ldr	d8, #79980
L24ce08:
	mov	x26, #0
	adrp	x8, #1929216
	ldr	x20, [x8, #1464]  // sel isHidden
	nop
	ldr	x22, [x8, #1472]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L24ce24:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L24ce3c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L24ce3c:
	cbz	x19, L24ce80
	ldr	x8, [sp, #456]
	ldr	x25, [x8, x26, lsl #3]
	mov	x0, x25
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L24ce80
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24ce80
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.gt	L24d554
L24ce80:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L24ce24
	add	x2, sp, #448
	add	x3, sp, #896
	mov	x0, x24
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24ce08
L24cea8:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x8, [sp, #112]
	adrp	x20, #1949696
	cbnz	x8, L24cf1c
	adrp	x8, #1953792
	ldr	x0, [x8, #1144]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #176]
	bl	imp_objc_msgSend
	adrp	x8, #1925120
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x19
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	adrp	x8, #1929216
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	ldr	x0, [sp, #112]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1974272
	ldr	x1, [x8, #304]
	ldr	x0, [sp, #168]
	ldr	x2, [sp, #112]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L24cf1c:
	adrp	x1, #1425408
	add	x1, x1, #2577
	ldr	x0, [sp, #176]
	bl	sub_24e004
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x20, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L24cfa4
	adrp	x8, #1929216
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L24cf9c
	adrp	x8, #1925120
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fcmp	d2, d0
	b.pl	L24d7d4
L24cf9c:
	mov	x0, x19
	bl	imp_objc_release
L24cfa4:
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	add	x8, sp, #288
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #96]
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #384
	add	x3, sp, #768
	str	x0, [sp, #160]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24d0d0
	ldr	x8, [sp, #400]
	ldr	x26, [x8]
	adrp	x23, #1949696
	nop
	ldr	d9, #79396
L24d000:
	mov	x27, #0
	adrp	x8, #1921024
	ldr	x20, [x8, #3592]  // sel image
	nop
	ldr	x22, [x8, #3008]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L24d01c:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L24d034
	ldr	x0, [sp, #160]
	bl	imp_objc_enumerationMutation
L24d034:
	ldr	x8, [sp, #392]
	ldr	x24, [x8, x27, lsl #3]
	ldr	x0, [x23, #2648]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L24d0a8
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L24d0a8
	mov	x25, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [sp, #176]
	mov	x1, x22
	bl	imp_objc_msgSend
	fmul	d10, d2, d9
	mov	x0, x25
	bl	imp_objc_release
	fcmp	d8, d10
	b.ge	L24d584
L24d0a8:
	add	x27, x27, #1
	cmp	x19, x27
	b.ne	L24d01c
	add	x2, sp, #384
	add	x3, sp, #768
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24d000
L24d0d0:
	mov	x24, #0
	b	L24d590
L24d0d8:
	cbz	x23, L24d524
	ldr	x8, [sp, #152]
	cbz	x8, L24d524
	ldr	x0, [sp, #152]
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L24d524
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	adrp	x8, #1925120
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1757184  // str "video"
	add	x2, x2, #1248
	ldr	x0, [sp, #152]
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	add	x9, sp, #288
	stp	q0, q0, [x9, #352]
	adrp	x8, #1757184  // str "playURL"
	add	x8, x8, #1280
	stp	q0, q0, [x9, #384]
	adrp	x9, #1814528  // str "h264URL"
	add	x9, x9, #2816
	adrp	x10, #1814528  // str "playLowBitURL"
	add	x10, x10, #2848
	str	x8, [sp, #1296]
	str	x9, [sp, #1304]
	str	x10, [sp, #1312]
	adrp	x8, #1945600
	ldr	x0, [x8, #2592]
	adrp	x8, #1921024
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1296
	mov	x1, x22
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1921024
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #640
	add	x3, sp, #1320
	str	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24d4f0
	ldr	x8, [sp, #656]
	ldr	x24, [x8]
	adrp	x19, #1921024
	adrp	x25, #1724416  // str "originURLList"
	add	x25, x25, #1728
	adrp	x26, #1724416  // str "URLList"
	add	x26, x26, #608
	stp	x23, x20, [sp, #24]
	stp	x24, x22, [sp]
L24d1cc:
	str	xzr, [sp, #40]
	ldr	x8, [x19, #2832]
	str	x8, [sp, #136]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #16]
L24d1e4:
	ldr	x8, [sp, #656]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L24d1fc
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L24d1fc:
	ldr	x8, [sp, #648]
	ldr	x9, [sp, #40]
	ldr	x19, [x8, x9, lsl #3]
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, L24d24c
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #88]
	bl	imp_objc_release
	b	L24d250
L24d24c:
	str	xzr, [sp, #88]
L24d250:
	add	x8, sp, #288
	movi	v0.16b, #0
	stp	q0, q0, [x8, #320]
	stp	q0, q0, [x8, #288]
	str	x25, [sp, #1152]
	str	x26, [sp, #1160]
	adrp	x8, #1945600
	ldr	x0, [x8, #2592]
	add	x2, sp, #1152
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #576
	add	x3, sp, #1168
	str	x0, [sp, #104]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x20, [sp, #88]
	cbz	x0, L24d490
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	str	x8, [sp, #128]
L24d2b4:
	mov	x26, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #144]
L24d2c4:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	ldr	x9, [sp, #128]
	cmp	x8, x9
	b.eq	L24d2e0
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L24d2e0:
	ldr	x8, [sp, #584]
	ldr	x19, [x8, x26, lsl #3]
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, L24d32c
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_release
	b	L24d330
L24d32c:
	mov	x23, #0
L24d330:
	adrp	x8, #1945600
	ldr	x0, [x8, #2592]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L24d434
	add	x8, sp, #288
	movi	v0.16b, #0
	stp	q0, q0, [x8, #256]
	stp	q0, q0, [x8, #224]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #512
	add	x3, sp, #1024
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24d428
	ldr	x8, [sp, #528]
	ldr	x25, [x8]
L24d390:
	mov	x24, #0
	adrp	x8, #1925120
	ldr	x27, [x8, #520]  // sel hasPrefix:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L24d3a4:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L24d3bc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L24d3bc:
	ldr	x8, [sp, #520]
	ldr	x19, [x8, x24, lsl #3]
	adrp	x8, #1945600
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L24d400
	mov	x0, x19
	mov	x1, x27
	adrp	x2, #1724416  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24d440
L24d400:
	add	x24, x24, #1
	cmp	x22, x24
	b.ne	L24d3a4
	add	x2, sp, #512
	add	x3, sp, #1024
	mov	x0, x20
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24d390
L24d428:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #88]
L24d434:
	mov	x0, x23
	bl	imp_objc_release
	b	L24d464
L24d440:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #88]
	cbnz	x19, L24d794
L24d464:
	add	x26, x26, #1
	ldr	x8, [sp, #144]
	cmp	x26, x8
	b.ne	L24d2c4
	add	x2, sp, #576
	add	x3, sp, #1168
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24d2b4
L24d490:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x20, x8, [sp, #32]
	add	x8, x8, #1
	str	x8, [sp, #40]
	ldp	x22, x9, [sp, #8]
	cmp	x8, x9
	ldr	x23, [sp, #24]
	ldr	x24, [sp]
	adrp	x19, #1921024
	adrp	x25, #1724416  // str "originURLList"
	add	x25, x25, #1728
	adrp	x26, #1724416  // str "URLList"
	add	x26, x26, #608
	b.ne	L24d1e4
	add	x2, sp, #640
	add	x3, sp, #1320
	mov	x0, x23
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24d1cc
L24d4f0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L24d500:
	adrp	x8, #1945600
	ldr	x0, [x8, #3416]
	adrp	x8, #1933312
	ldr	x1, [x8, #2656]  // sel noWatermarkURLForAweme:
	ldr	x2, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L24cd60
L24d524:
	ldr	x0, [sp, #112]
	cbz	x0, L24de34
	adrp	x8, #1941504
	ldr	x1, [x8, #2616]  // sel stop
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	ldr	x1, [x8, #304]
	ldr	x0, [sp, #168]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L24de34
L24d554:
	ldr	x0, [sp, #112]
	cbz	x0, L24de24
	adrp	x8, #1941504
	ldr	x1, [x8, #2616]  // sel stop
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	ldr	x1, [x8, #304]
	ldr	x0, [sp, #168]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L24de24
L24d584:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
L24d590:
	ldr	x0, [sp, #160]
	bl	imp_objc_release
L24d598:
	adrp	x8, #1925120
	ldr	x19, [x8, #1408]  // sel superview
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x26, [sp, #176]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	csel	x0, x26, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	adrp	x23, #1921024
	cmp	x20, x21
	b.eq	L24d60c
	ldr	x1, [x23, #3032]
	mov	x0, x21
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
L24d60c:
	adrp	x8, #1921024
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	nop
	ldr	d0, #78140
	fmul	d0, d2, d0
	frinta	d0, d0
	fcmp	d8, d0
	fcsel	d8, d8, d0, mi
	cbz	x24, L24d6a4
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x21
	b.eq	L24d678
	bl	imp_objc_release
	b	L24d6a4
L24d670:
	str	xzr, [sp, #152]
	b	L24de34
L24d678:
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	nop
	ldr	d0, #372748
	fmul	d10, d8, d0
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d9, d10
	b.ls	L24d7fc
L24d6a4:
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x26
	b.eq	L24d6d8
	ldr	x1, [x23, #3032]
	mov	x0, x26
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
L24d6d8:
	adrp	x8, #1568768
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #240]
	ldr	q0, [x8, #32]
	str	q0, [sp, #272]
	adrp	x8, #1921024
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #240
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	fmov	d1, xzr
	ldr	x0, [sp, #112]
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	ldr	x0, [sp, #112]
	mov	w2, #34
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	ldr	x0, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	cbz	x24, L24d77c
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x26
	b.eq	L24d7b8
L24d77c:
	adrp	x8, #1929216
	ldr	x1, [x8, #1112]  // sel sendSubviewToBack:
	mov	x0, x26
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	b	L24d9b0
L24d794:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	b	L24cd64
L24d7b8:
	adrp	x8, #1937408
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x0, x26
	ldr	x2, [sp, #112]
	mov	x3, x24
	bl	imp_objc_msgSend
	b	L24d9b0
L24d7d4:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #20.00000000
	fcmp	d8, d0
	b.mi	L24cfa4
	b	L24d598
L24d7fc:
	mov	x0, x21
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1925120
	ldr	x22, [x8, #3840]  // sel indexOfObject:
	mov	x1, x22
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	add	x22, x0, #1
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, x22
	b.eq	L24d884
	adrp	x8, #1937408
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x0, x21
	ldr	x2, [sp, #112]
	mov	x3, x24
	bl	imp_objc_msgSend
L24d884:
	adrp	x8, #1925120
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #336
	mov	x0, x24
	bl	imp_objc_msgSend
	add	x8, sp, #288
	ldp	q0, q1, [x8, #48]
	stp	q0, q1, [sp, #288]
	ldr	q0, [x8, #80]
	str	q0, [x8, #32]
	adrp	x8, #1921024
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #288
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x19, [x8, #2984]  // sel layer
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #1080]  // sel cornerRadius
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1921024
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1921024
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	ldr	x0, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1929216
	ldr	x1, [x8, #2696]  // sel autoresizingMask
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1921024
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
L24d9b0:
	adrp	x8, #1970176
	ldr	x19, [x8, #312]
	adrp	x8, #1949696
	ldr	x0, [x8, #1152]
	adrp	x8, #1945600
	ldr	x1, [x8, #2328]  // sel boxWith:
	ldr	x2, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #1806336  // str "/"
	add	x2, x2, #992
	ldp	x1, x0, [sp, #128]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24da7c
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L24da7c
	adrp	x8, #1945600
	ldr	x1, [x8, #2352]  // sel aid
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1921024
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	tbz	w0, #0, L24daa4
	adrp	x8, #1937408
	ldr	x1, [x8, #1016]  // sel player
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x20, L24dde8
	b	L24daac
L24da7c:
	adrp	x8, #1945600
	ldr	x1, [x8, #2336]  // sel setAid:
	ldp	x0, x2, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #1945600
	ldr	x1, [x8, #2344]  // sel playURL:
	ldr	x0, [sp, #112]
	ldr	x2, [sp, #136]
	bl	imp_objc_msgSend
	b	L24dde8
L24daa4:
	mov	x0, x19
	bl	imp_objc_release
L24daac:
	adrp	x8, #1945600
	ldr	x1, [x8, #2336]  // sel setAid:
	ldp	x0, x2, [sp, #112]
	bl	imp_objc_msgSend
	add	x0, sp, #704
	ldr	x1, [sp, #112]
	bl	imp_objc_initWeak
	ldr	x0, [sp, #136]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #120]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1568768
	ldr	x8, [x8, #768]
	str	x8, [sp, #184]
	nop
	ldr	d9, #76624
	str	d9, [sp, #192]
	adr	x8, #2460
	nop
	adrp	x9, #1638400
	add	x9, x9, #2496
	stp	x8, x9, [sp, #200]
	add	x8, sp, #184
	add	x22, x8, #48
	add	x1, sp, #704
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #216]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #224]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	add	x0, sp, #184
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x26
	bl	sub_24e540
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L24dc1c
	adrp	x2, #1724416  // str "http"
	add	x2, x2, #640
	mov	x0, x27
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	tbz	w0, #0, L24dc1c
	adrp	x23, #4177920
	ldr	x0, [x23, #696]
	cbnz	x0, L24dbd0
	adrp	x8, #1945600
	ldr	x0, [x8, #2912]
	adrp	x8, #1925120
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #696]
	str	x0, [x23, #696]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #696]
L24dbd0:
	adrp	x8, #1925120
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	cbz	x0, L24dc30
	adrp	x8, #1921024
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #1921024
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #160]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L24dd88
L24dc1c:
	ldr	x8, [x25, #16]
	mov	x0, x25
	mov	x1, #0
	blr	x8
	b	L24dd98
L24dc30:
	adrp	x8, #1945600
	ldr	x19, [x8, #2784]
	adrp	x8, #1921024
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, #696]
	adrp	x8, #1925120
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x19
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4177920
	ldr	x8, [x8, #752]
	cmn	x8, #1
	b.ne	L24dec0
L24dca4:
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #4177920
	ldr	x19, [x8, #744]
	adrp	x8, #1945600
	ldr	x0, [x8, #2792]
	adrp	x8, #1921024
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1568768
	ldr	x8, [x8, #768]
	str	x8, [sp, #712]
	str	d9, [sp, #720]
	adr	x8, #3468
	nop
	adrp	x9, #1662976
	add	x9, x9, #80
	str	x8, [sp, #728]
	str	x9, [sp, #736]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #744]
	str	d8, [sp, #760]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #752]
	adrp	x8, #1933312
	ldr	x1, [x8, #2360]  // sel downloadTaskWithURL:completionHandler:
	add	x3, sp, #712
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1568768
	ldr	x8, [x8, #288]
	ldr	s0, [x8]
	adrp	x8, #1929216
	ldr	x1, [x8, #1912]  // sel setPriority:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #3984]  // sel resume
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #752]
	bl	imp_objc_release
	ldr	x19, [sp, #744]
L24dd88:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
L24dd98:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x0, sp, #704
	bl	imp_objc_destroyWeak
L24dde8:
	adrp	x8, #4177920
	ldr	w9, [x8, #720]
	add	w10, w9, #1
	str	w10, [x8, #720]
	cmp	w9, #2
	b.gt	L24de1c
	adrp	x8, #1945600
	ldr	x0, [x8, #2560]
	adrp	x8, #1921024
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1814528  // str "profile banner: inline muted player"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
L24de1c:
	mov	x0, x21
	bl	imp_objc_release
L24de24:
	mov	x0, x24
	bl	imp_objc_release
L24de2c:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
L24de34:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
L24de6c:
	ldr	x0, [sp, #176]
	bl	imp_objc_release
L24de74:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldur	x8, [x29, #-136]
	adrp	x9, #1568768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24debc
	add	sp, sp, #1472
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L24debc:
	bl	imp___stack_chk_fail
L24dec0:
	adrp	x0, #4177920
	add	x0, x0, #752
	adrp	x1, #1662976
	add	x1, x1, #48
	bl	imp_dispatch_once
	b	L24dca4
	b	L24dfac
	mov	x19, x1
	mov	x20, x0
	cmp	w19, #1
	b.ne	L24defc
	mov	x0, x20
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L24cd10
L24defc:
	ldr	x0, [sp, #160]
	b	L24df24
	b	L24dfac
	b	L24dfac
	b	L24dfac
	b	L24dfac
	b	L24dfac
	mov	x19, x1
	mov	x20, x0
	mov	x0, x22
L24df24:
	bl	imp_objc_destroyWeak
	add	x0, sp, #704
	bl	imp_objc_destroyWeak
	b	L24dfd8
	b	L24dfa0
	b	L24dfa0
	b	L24dfac
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfac
	b	L24dfac
	b	L24dfac
	b	L24dfa0
	b	L24dfa0
	b	L24dfa0
	b	L24dfac
	b	L24dfa0
L24dfa0:
	mov	x19, x1
	mov	x20, x0
	b	L24dfd8
L24dfac:
	mov	x19, x1
	mov	x20, x0
	cmp	w19, #1
	b.ne	L24dfd8
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L24d500
L24dfd8:
	mov	x0, x20
	cmp	w19, #1
	b.ne	L24dffc
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L24de74
L24dffc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 24e004   
sub_24e004:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_object_getClass
	mov	x1, x20
	bl	imp_class_getInstanceVariable
	mov	x20, x0
	cbz	x0, L24e064
	mov	x0, x20
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L24e04c
	ldrb	w8, [x0]
	orr	w8, w8, #0x40
	cmp	w8, #64
	b.ne	L24e07c
L24e04c:
	mov	x0, x19
	mov	x1, x20
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L24e060:
	mov	x20, x0
L24e064:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue
L24e07c:
	mov	x0, x20
	bl	imp_ivar_getOffset
	ldr	x20, [x19, x0]
	cmp	x20, #256, lsl #12
	b.lo	L24e098
	tst	x20, #0x7
	b.eq	L24e0a0
L24e098:
	mov	x20, #0
	b	L24e064
L24e0a0:
	adrp	x8, #1941504
	ldr	x0, [x8, #3864]
	adrp	x8, #1916928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
	b	L24e060

// @function 24e0d8   
sub_24e0d8:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #1564672
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L24e348
	adrp	x8, #1916928
	ldr	x1, [x8, #2944]  // sel length
	adrp	x0, #1753088  // str "awemeId"
	add	x0, x0, #1728
	bl	imp_objc_msgSend
	cbz	x0, L24e348
	adrp	x8, #1941504
	ldr	x0, [x8, #2584]
	adrp	x8, #1916928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L24e178
	adrp	x8, #1916928
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1753088  // str "awemeId"
	add	x2, x2, #1728
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L24e3e8
L24e178:
	adrp	x0, #1753088  // str "awemeId"
	add	x0, x0, #1728
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x20, x0
	bl	imp_class_isMetaClass
	cbz	w0, L24e1ac
	mov	x0, x19
	mov	x1, x21
	bl	imp_class_getClassMethod
	b	L24e1b8
L24e1ac:
	mov	x0, x20
	mov	x1, x21
	bl	imp_class_getInstanceMethod
L24e1b8:
	mov	x22, x0
	cbz	x0, L24e220
	mov	x0, x22
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L24e348
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	sub	x1, x29, #128
	mov	x0, x22
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #128
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L24e1fc:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L24e354
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L24e350
	add	x8, x8, #1
	b	L24e1fc
L24e220:
	mov	x0, x20
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L24e348
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #1916928
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1662976  // str "_"
	add	x0, x0, #416
	adrp	x21, #1753088  // str "awemeId"
	add	x21, x21, #1728
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stp	x0, x21, [sp, #64]
	adrp	x8, #1941504
	ldr	x0, [x8, #2592]
	adrp	x8, #1916928
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1916928
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24e340
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #1921024
L24e2c8:
	mov	x27, #0
	ldr	x23, [x26, #360]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L24e2d8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L24e2f0
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L24e2f0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceVariable
	mov	x24, x0
	cbnz	x0, L24e36c
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L24e2d8
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L24e2c8
L24e340:
	mov	x0, x21
	bl	imp_objc_release
L24e348:
	mov	x20, #0
	b	L24e3f0
L24e350:
	cbz	x12, L24e35c
L24e354:
	cmp	w11, #35
	b.ne	L24e3a0
L24e35c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L24e3e4
L24e36c:
	mov	x0, x24
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L24e434
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L24e434
	mov	x0, x19
	mov	x1, x24
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L24e438
L24e3a0:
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
	b.eq	L24e348
	adrp	x8, #1921024
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1753088  // str "awemeId"
	add	x2, x2, #1728
	mov	x0, x19
	bl	imp_objc_msgSend
L24e3e4:
	mov	x29, x29
L24e3e8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L24e3f0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1564672
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24e444
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L24e434:
	mov	x20, #0
L24e438:
	mov	x0, x21
	bl	imp_objc_release
	b	L24e3f0
L24e444:
	bl	imp___stack_chk_fail
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
	b	L24e470
L24e470:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L24e48c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L24e348
L24e48c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 24e494   
sub_24e494:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x21, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L24e520
	adrp	x8, #1941504
	ldr	x1, [x8, #2352]  // sel aid
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x21, #32]
	adrp	x8, #1916928
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L24e520
	mov	x2, x19
	cbnz	x19, L24e510
	ldr	x2, [x21, #40]
L24e510:
	adrp	x8, #1941504
	ldr	x1, [x8, #2344]  // sel playURL:
	mov	x0, x20
	bl	imp_objc_msgSend
L24e520:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 24e540   
sub_24e540:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x0, [x8, #2632]
	adrp	x8, #1916928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L24e698
	adrp	x8, #1916928
	ldr	x20, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L24e698
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #30
	b.hi	L24e698
	adrp	x8, #1941504
	ldr	x0, [x8, #2736]
	adrp	x8, #1929216
	ldr	x1, [x8, #2976]  // sel decimalDigitCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x8, #9223372036854775807
	cmp	x22, x8
	b.ne	L24e698
	adrp	x8, #4173824
	ldr	x8, [x8, #736]
	cmn	x8, #1
	b.ne	L24e6b8
L24e62c:
	adrp	x8, #4173824
	ldr	x0, [x8, #728]
	adrp	x8, #1941504
	ldr	x20, [x8, #2368]  // sel stringByAppendingPathExtension:
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x2, #1716224  // str "mp4"
	add	x2, x2, #1344
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L24e69c
L24e698:
	mov	x20, #0
L24e69c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L24e6b8:
	adrp	x0, #4173824
	add	x0, x0, #736
	adrp	x1, #1654784
	add	x1, x1, #4064
	bl	imp_dispatch_once
	b	L24e62c

// @function 24e6d0   
sub_24e6d0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #1810432  // str "skytok-banners"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x21, #4173824
	ldr	x8, [x21, #728]
	str	x0, [x21, #728]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1941504
	ldr	x0, [x8, #2776]
	adrp	x8, #1916928
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [x21, #728]
	adrp	x8, #1916928
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 24e7a4   
sub_24e7a4:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	lsr	x8, x19, #32
	cbz	x8, L24e884
	adrp	x0, #1748992  // str "AWEAwemeModel"
	add	x0, x0, #1600
	bl	imp_NSClassFromString
	mov	x2, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L24e884
	adrp	x8, #1564672
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #73260
	adr	x8, #144
	nop
	str	d0, [sp, #16]
	adrp	x9, #1634304
	add	x9, x9, #512
	stp	x8, x9, [sp, #24]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	add	x8, sp, #8
	add	x22, x8, #48
	add	x1, x21, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x0, #1564672
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L24e884:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 24e8a8   
sub_24e8a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x20, #4173824
	ldr	x0, [x20, #704]
	cbnz	x0, L24e8f4
	adrp	x8, #1941504
	ldr	x0, [x8, #2912]
	adrp	x8, #1921024
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #704]
	str	x0, [x20, #704]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #704]
L24e8f4:
	ldp	x3, x2, [x19, #32]
	adrp	x8, #1921024
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	bl	imp_objc_msgSend
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L24e91c
	mov	x0, x19
	bl	sub_24c880
L24e91c:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24e92c   
sub_24e92c:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #1564672
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #1941504
	ldr	x0, [x8, #3960]
	adrp	x8, #1929216
	ldr	x1, [x8, #2752]  // sel defaultSessionConfiguration
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1720320  // str "User-Agent"
	add	x8, x8, #1408
	str	x8, [sp, #8]
	bl	sub_24b680
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x8, #1941504
	ldr	x0, [x8, #2584]
	adrp	x8, #1916928
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #2760]  // sel setHTTPAdditionalHeaders:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1941504
	ldr	x1, [x8, #2376]  // sel setTimeoutIntervalForRequest:
	fmov	d0, #20.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1941504
	ldr	x1, [x8, #2384]  // sel setHTTPMaximumConnectionsPerHost:
	mov	x0, x19
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x8, #1941504
	ldr	x0, [x8, #2800]
	nop
	ldr	x1, [x8, #2392]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4173824
	ldr	x8, [x9, #744]
	str	x0, [x9, #744]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #1564672
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24ea70
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
L24ea70:
	bl	imp___stack_chk_fail

// @function 24ea74   
sub_24ea74:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	mov	x19, x3
	mov	x20, x2
	mov	x23, x0
	adrp	x8, #1564672
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1941504
	ldr	x0, [x8, #2808]
	adrp	x8, #1916928
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L24ef98
	adrp	x8, #1916928
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x25, #0
	cbz	x21, L24efa0
	cbnz	x19, L24efa0
	sub	x8, x24, #200
	cmp	x8, #99
	b.hi	L24efa0
	str	x22, [sp, #80]
	ldr	x0, [x23, #32]
	adrp	x8, #1916928
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #1810432  // str ".part"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x22, #1941504
	ldr	x0, [x22, #2776]
	adrp	x8, #1916928
	ldr	x19, [x8, #3864]  // sel defaultManager
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1921024
	ldr	x27, [x8, #440]  // sel removeItemAtPath:error:
	mov	x1, x27
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #1941504
	ldr	x0, [x8, #2792]
	adrp	x8, #1929216
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1921024
	ldr	x1, [x8, #2360]  // sel moveItemAtURL:toURL:error:
	mov	x0, x26
	str	x21, [sp, #88]
	mov	x2, x21
	mov	x3, x20
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, #0
	cbz	w21, L24ec20
	ldr	x2, [x23, #32]
	mov	x0, x26
	mov	x1, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	ldr	x3, [x23, #32]
	adrp	x8, #1941504
	ldr	x1, [x8, #2400]  // sel moveItemAtPath:toPath:error:
	mov	x0, x26
	mov	x2, x25
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x20, #0
	cbz	w0, L24ec20
	ldr	x0, [x23, #32]
	bl	imp_objc_retain
	mov	x20, x0
L24ec20:
	ldr	x0, [x22, #2776]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4173824
	ldr	x8, [x8, #736]
	cmn	x8, #1
	stp	x25, x24, [sp, #56]
	stp	x26, x20, [sp, #40]
	str	x27, [sp, #32]
	b.ne	L24f0bc
L24ec54:
	str	x23, [sp, #72]
	adrp	x8, #4173824
	ldr	x0, [x8, #728]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1941504
	ldr	x0, [x8, #2784]
	adrp	x8, #1916928
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	adrp	x8, #1921024
	ldr	x1, [x8, #512]  // sel contentsOfDirectoryAtPath:error:
	mov	x0, x28
	str	x19, [sp, #128]
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1564672
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1916928
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #224
	str	x20, [sp, #112]
	mov	x0, x20
	str	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #152]
	cbz	x0, L24ee90
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	str	x8, [sp, #120]
L24ed18:
	mov	x19, #0
	adrp	x8, #1916928
	ldr	x9, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x8, #1921024
	ldr	x8, [x8, #480]  // sel attributesOfItemAtPath:error:
	stp	x8, x9, [sp, #136]
	adrp	x8, #1921024
	ldr	x26, [x8, #488]  // sel fileModificationDate
	adrp	x8, #1933312
	ldr	x8, [x8, #2128]  // sel distantPast
	str	x8, [sp, #104]
	adrp	x8, #1916928
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x25, [x8, #3936]
L24ed54:
	mov	x20, x27
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]
	cmp	x8, x9
	b.eq	L24ed74
	ldr	x0, [sp, #112]
	bl	imp_objc_enumerationMutation
L24ed74:
	ldr	x8, [sp, #216]
	ldr	x2, [x8, x19, lsl #3]
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x21, x28
	mov	x0, x28
	ldr	x1, [sp, #136]
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L24eddc
	mov	x0, x23
	bl	imp_objc_retain
	b	L24edf4
L24eddc:
	adrp	x8, #1941504
	ldr	x0, [x8, #2872]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L24edf4:
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	stp	x28, x24, [x29, #-240]
	adrp	x8, #1941504
	ldr	x0, [x8, #2592]
	sub	x2, x29, #240
	mov	x1, x22
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x27, x20
	mov	x0, x20
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #152]
	cmp	x19, x8
	mov	x28, x21
	b.lo	L24ed54
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #96]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #152]
	cbnz	x0, L24ed18
L24ee90:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	adrp	x8, #1916928
	ldr	x19, [x8, #3520]  // sel count
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #17
	ldr	x24, [sp, #32]
	b.lo	L24ef60
	adrp	x8, #1921024
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #1658880
	add	x2, x2, #160
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #17
	b.lo	L24ef60
	adrp	x8, #1916928
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	w21, #16
L24eef0:
	mov	x0, x27
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x24
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x21, x21, #1
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.lo	L24eef0
L24ef60:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldr	x25, [sp, #48]
	b	L24efa0
L24ef98:
	mov	x24, #0
	mov	x25, #0
L24efa0:
	adrp	x8, #4173824
	ldr	w9, [x8, #760]
	add	w10, w9, #1
	str	w10, [x8, #760]
	cmp	w9, #5
	b.gt	L24f008
	adrp	x8, #1941504
	ldr	x19, [x8, #2560]
	adrp	x8, #1810432  // str "cached"
	add	x8, x8, #3104
	adrp	x9, #1810432  // str "not cached"
	add	x9, x9, #3136
	cmp	x25, #0
	csel	x20, x9, x8, eq
	bl	imp_CACurrentMediaTime
	ldr	d1, [x23, #48]
	fsub	d0, d0, d1
	adrp	x8, #1916928
	ldr	x1, [x8, #2712]  // sel log:
	str	x24, [sp, #16]
	str	d0, [sp, #8]
	str	x20, [sp]
	adrp	x2, #1810432  // str "profile banner: video %@ in %.1f s (%ld)"
	add	x2, x2, #3072
	mov	x0, x19
	bl	imp_objc_msgSend
L24f008:
	adrp	x8, #1560576
	ldr	x8, [x8, #768]
	str	x8, [sp, #160]
	nop
	ldr	d0, #71208
	adr	x8, #188
	nop
	str	d0, [sp, #168]
	adrp	x9, #1560576
	add	x9, x9, #2944
	stp	x8, x9, [sp, #176]
	ldr	x0, [x23, #40]
	bl	imp_objc_retain
	stp	x0, x25, [sp, #192]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #1560576
	ldr	x0, [x0, #808]
	add	x1, sp, #160
	bl	imp_dispatch_async
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1560576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24f0d4
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L24f0bc:
	adrp	x0, #4169728
	add	x0, x0, #736
	adrp	x1, #1650688
	add	x1, x1, #4064
	bl	imp_dispatch_once
	b	L24ec54
L24f0d4:
	bl	imp___stack_chk_fail

// @function 24f0d8   
sub_24f0d8:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #1560576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x21, #4169728
	ldr	x0, [x21, #696]
	ldr	x2, [x19, #32]
	adrp	x8, #1916928
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #696]
	ldr	x2, [x19, #32]
	adrp	x8, #1916928
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1912832
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L24f1e0
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L24f184:
	mov	x24, #0
L24f188:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L24f1a0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L24f1a0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	ldr	x1, [x19, #40]
	ldr	x8, [x0, #16]
	blr	x8
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L24f188
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L24f184
L24f1e0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #1560576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24f224
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
L24f224:
	bl	imp___stack_chk_fail

// @function 24f228   
sub_24f228:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #1912832
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1916928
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
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 24f2d0   
sub_24f2d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L24f2f4
	mov	x0, x19
	bl	sub_24c880
L24f2f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24f304   
sub_24f304:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L24f328
	mov	x0, x19
	bl	sub_24c880
L24f328:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 24f338   
sub_24f338:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #1560576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #1937408
	ldr	x0, [x8, #2568]
	adrp	x8, #1912832
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1806336  // str "hide.topTabs.known"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1937408
	ldr	x0, [x8, #2784]
	adrp	x8, #1912832
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #1937408
	ldr	x0, [x8, #2592]
	adrp	x8, #1912832
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1560576
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1912832
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #1912832
	cbz	x0, L24f4b0
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
L24f450:
	mov	x27, #0
	ldr	x24, [x25, #3936]
L24f458:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L24f470
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L24f470:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x27, lsl #3]
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x27, x23
	b.lo	L24f458
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L24f450
L24f4b0:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x21, [x8, #3928]  // sel containsObject:
	adrp	x2, #1708032  // str "live"
	add	x2, x2, #1152
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24f4f4
	adrp	x8, #1921024
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	adrp	x2, #1708032  // str "live"
	add	x2, x2, #1152
	mov	x0, x20
	mov	x3, #0
	bl	imp_objc_msgSend
L24f4f4:
	adrp	x2, #1708032  // str "search"
	add	x2, x2, #1184
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24f520
	ldr	x1, [x25, #3936]
	adrp	x2, #1708032  // str "search"
	add	x2, x2, #1184
	mov	x0, x20
	bl	imp_objc_msgSend
L24f520:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #1560576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24f564
	mov	x0, x20
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L24f564:
	bl	imp___stack_chk_fail

// @function 24f568   
sub_24f568:
	sub	sp, sp, #464
	stp	d15, d14, [sp, #304]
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
	adrp	x8, #1560576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #1937408
	ldr	x0, [x8, #2640]
	adrp	x8, #1912832
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1937408
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	adrp	x8, #1912832
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4633922541587529728
	fmov	d2, x8
	fmov	d3, #26.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	adrp	x8, #1916928
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	str	x0, [sp, #72]
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	bl	sub_24f338
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #1912832
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x19, [sp, #80]
	cbz	x0, L24f72c
	mov	x20, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	mov	w28, #1
	adrp	x23, #1708032  // str "live"
	add	x23, x23, #1152
	adrp	x24, #1708032  // str "search"
	add	x24, x24, #1184
L24f678:
	mov	x21, #0
	adrp	x8, #1912832
	ldr	x25, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x26, [x8, #3928]
L24f68c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L24f6a4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L24f6a4:
	ldr	x8, [sp, #104]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24f6ec
	mov	x0, x27
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L24f6ec
	ldr	x0, [sp, #88]
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	eor	w8, w0, #0x1
	add	x28, x28, x8
L24f6ec:
	add	x21, x21, #1
	cmp	x21, x20
	b.lo	L24f68c
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x22
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L24f678
	cmp	x28, #3
	ldr	x19, [sp, #80]
	b.le	L24f730
	mov	w28, #4
	b	L24f730
L24f72c:
	mov	w28, #1
L24f730:
	cmp	x28, #1
	csinc	x27, x28, xzr, gt
	scvtf	d0, x27
	fmov	d8, #11.00000000
	fmul	d0, d0, d8
	sub	x8, x27, #1
	scvtf	d1, x8
	fmov	d9, #3.00000000
	fmul	d1, d1, d9
	fadd	d0, d0, d1
	mov	x8, #4633922541587529728
	fmov	d1, x8
	fsub	d0, d1, d0
	fmov	d1, #0.50000000
	fmul	d13, d0, d1
	adrp	x26, #1937408
	ldr	x0, [x26, #3496]
	adrp	x8, #1912832
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #69288
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #3136]  // sel CGColor
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x23
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #4.00000000
	mov	x0, x23
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	fmov	d0, #-2.00000000
	fadd	d0, d13, d0
	adrp	x8, #1912832
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d1, #9.00000000
	fmov	d2, #15.00000000
	fmov	d3, #8.00000000
	mov	x0, x23
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1916928
	ldr	x1, [x8]  // sel addSublayer:
	str	x1, [sp, #24]
	str	x23, [sp]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x23, #0
	adrp	x8, #1912832
	ldr	x19, [x8, #3240]  // sel textMuted
	nop
	ldr	d10, #69060
	fmov	d11, #1.50000000
	fmov	d14, #14.00000000
	fmov	d12, #11.50000000
L24f8a4:
	ldr	x0, [x26, #3496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #80]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x26
	mov	x26, x0
	ldr	x1, [sp, #64]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x27
	mov	x27, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	scvtf	d0, x23
	fmul	d0, d0, d14
	fadd	d0, d13, d0
	mov	x0, x25
	ldr	x1, [sp, #32]
	mov	v1.16b, v12.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #24]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x26, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L24f8a4
	adrp	x8, #1912832
	ldr	x25, [x8, #3928]  // sel containsObject:
	adrp	x2, #1708032  // str "live"
	add	x2, x2, #1152
	ldr	x19, [sp, #88]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	str	w0, [sp, #20]
	adrp	x2, #1708032  // str "search"
	add	x2, x2, #1184
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	eor	w23, w0, #0x1
	adrp	x8, #1912832
	ldr	x8, [x8, #3240]  // sel textMuted
	str	x8, [sp, #8]
	mov	w8, #1
	fmov	d8, #0.50000000
	fmov	d9, #2.50000000
	fmov	d12, #1.00000000
	fmov	d10, #10.50000000
	fmov	d11, #5.00000000
L24f9fc:
	mov	x19, x8
	ldr	w8, [sp, #20]
	and	w8, w8, w19
	orr	w9, w19, w23
	and	w9, w9, #0x1
	cmp	w8, w9
	b.eq	L24fb00
	ldr	x0, [x26, #3496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #64]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	tst	w19, #0x1
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fcsel	d0, d12, d0, ne
	mov	x0, x25
	ldr	x1, [sp, #32]
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #24]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x26, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L24fb00:
	mov	w8, #0
	tbnz	w19, #0, L24f9fc
	cmp	x28, #1
	ldr	x19, [sp, #80]
	b.le	L24fcbc
	adrp	x8, #1937408
	ldr	x0, [x8, #3384]
	adrp	x8, #1916928
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1720320  // str "position.x"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1937408
	ldr	x0, [x8, #2784]
	adrp	x8, #1912832
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1912832
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	adrp	x21, #1912832
	ldr	x28, [x21, #3936]  // sel addObject:
	adrp	x26, #1937408
	fmov	d8, #5.50000000
L24fb74:
	sub	x27, x27, #1
	ldr	x0, [x26, #2576]
	scvtf	d0, x27
	fmul	d0, d0, d14
	fadd	d0, d13, d0
	fadd	d0, d0, d8
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cmp	x27, #0
	b.gt	L24fb74
	ldr	x27, [x21, #3936]
	mov	w21, #1
L24fbc8:
	ldr	x0, [x26, #2576]
	scvtf	d0, x21
	fmul	d0, d0, d14
	fadd	d0, d13, d0
	fadd	d0, d0, d8
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x24, x21
	b.ne	L24fbc8
	adrp	x8, #1921024
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #1912832
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x23
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	nop
	ldr	d1, #68168
	fmul	d0, d0, d1
	adrp	x8, #1921024
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1560576
	ldr	x8, [x8, #832]
	ldr	x2, [x8]
	adrp	x8, #1937408
	ldr	x1, [x8, #2408]  // sel setCalculationMode:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1724416  // str "cld.flow"
	add	x3, x3, #1280
	ldr	x0, [sp]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #80]
L24fcbc:
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1560576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24fd28
	ldr	x0, [sp, #72]
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	ldp	d11, d10, [sp, #336]
	ldp	d13, d12, [sp, #320]
	ldp	d15, d14, [sp, #304]
	add	sp, sp, #464
	b	imp_objc_autoreleaseReturnValue
L24fd28:
	bl	imp___stack_chk_fail

// @function 24fd2c   
sub_24fd2c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #1937408
	ldr	x0, [x8, #2568]
	adrp	x8, #1912832
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1699840  // str "hide.topTabs"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1937408
	ldr	x0, [x8, #2592]
	adrp	x8, #1912832
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #1937408
	ldr	x0, [x9, #3216]
	tbz	w8, #0, L24fdcc
	adrp	x8, #1916928
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L24fdd8
L24fdcc:
	adrp	x8, #1916928
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
L24fdd8:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 24fdfc   
sub_24fdfc:
	sub	sp, sp, #208
	stp	d15, d14, [sp, #48]
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	adrp	x8, #1937408
	ldr	x0, [x8, #2640]
	adrp	x8, #1912832
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1937408
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	adrp	x8, #1912832
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4631389266797133824
	fmov	d2, x8
	fmov	d12, xzr
	fmov	d3, #26.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1937408
	ldr	x0, [x8, #3496]
	adrp	x20, #1912832
	ldr	x24, [x20, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1912832
	ldr	x22, [x8, #3240]  // sel textMuted
	nop
	ldr	x19, [x8, #4024]
	nop
	ldr	x9, [x8, #3136]
	nop
	ldr	x8, [x8, #2976]
	stp	x9, x8, [sp, #8]
	adrp	x8, #1912832
	ldr	x11, [x8, #2992]  // sel setCornerRadius:
	nop
	adrp	x9, #1916928
	mov	w26, #3
	nop
	fmov	d8, #2.50000000
	ldr	x8, [x8, #3120]
	stp	x8, x11, [sp, #24]
	fmov	d13, #6.50000000
	ldr	x8, [x9]
	str	x8, [sp, #40]
	fmov	d14, #2.00000000
	fmov	d9, #30.00000000
	ldr	x20, [x20, #2984]
	fmov	d10, #5.00000000
	fmov	d15, #1.00000000
	ldr	d11, #67376
L24ff24:
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x19
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x25
	mov	x25, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x25, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #32]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	fmul	d0, d12, d13
	fadd	d1, d0, d14
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fadd	d12, d12, d15
	adrp	x8, #1937408
	ldr	x0, [x8, #3496]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x24, x20
	subs	w26, w26, #1
	b.ne	L24ff24
	adrp	x8, #1908736
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #3.50000000
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	fmov	d0, #29.00000000
	fmov	d1, #19.00000000
	fmov	d2, #7.00000000
	mov	x0, x21
	ldr	x1, [sp, #24]
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1933312
	ldr	x0, [x8, #3480]
	adrp	x8, #1912832
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1712128  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1933312
	ldr	x0, [x8, #2568]
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1695744  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x22, #1933312
	ldr	x0, [x22, #2576]
	adrp	x8, #1908736
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	tbz	w20, #0, L2501dc
	nop
	ldr	d0, #66908
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22, #2576]
	adrp	x8, #1908736
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1916928
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #67116
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #1916928
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	mov	x0, x21
	b	L25028c
L2501dc:
	nop
	ldr	d0, #66712
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x22, #2576]
	adrp	x8, #1908736
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1916928
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #66608
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #1925120
	ldr	x1, [x8, #528]  // sel setAutoreverses:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1916928
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x23
L25028c:
	bl	imp_objc_msgSend
	adrp	x8, #1916928
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1802240  // str "cld.tako"
	add	x3, x3, #3232
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	ldp	d15, d14, [sp, #48]
	add	sp, sp, #208
	b	imp_objc_autoreleaseReturnValue
