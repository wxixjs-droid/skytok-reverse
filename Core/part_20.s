// @function 2001d0   
sub_2001d0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L200228
	adrp	x8, #2240512
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L20022c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L200228:
	mov	x21, #0
L20022c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 200250   
sub_200250:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_NSSelectorFromString
	cbz	x20, L200350
	mov	x21, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L200350
	adrp	x8, #2252800
	ldr	x1, [x8, #992]  // sel methodSignatureForSelector:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #1912]  // sel numberOfArguments
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L200358
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #1920]  // sel getArgumentTypeAtIndex:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L200358
	mov	x0, x23
	bl	imp_objc_retainAutorelease
	adrp	x8, #2256896
	ldr	x1, [x8, #1608]  // sel methodReturnType
	bl	imp_objc_msgSend
	ldrsb	w1, [x0]
	adrp	x0, #1728512
	add	x0, x0, #3490
	mov	w2, #7
	bl	imp_memchr
	cbz	x0, L200358
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	lsr	x8, x0, #5
	cmp	x8, #3125
	csinv	x21, x0, xzr, lo
	b	L20035c
L200350:
	mov	x21, #-1
	b	L200364
L200358:
	mov	x21, #-1
L20035c:
	mov	x0, x22
	bl	imp_objc_release
L200364:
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

// @function 20038c   
sub_20038c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #1990656  // str "user"
	add	x1, x1, #1920
	bl	sub_2001d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L2003cc
	mov	x0, x21
	bl	imp_objc_retain
	b	L2003e4
L2003cc:
	adrp	x1, #2048000  // str "author"
	add	x1, x1, #448
	mov	x0, x19
	bl	sub_2001d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L2003e4:
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #2056192  // str "uniqueID"
	add	x1, x1, #4032
	mov	x0, x20
	bl	sub_2001d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L20041c
	mov	x0, x22
	bl	imp_objc_retain
	b	L200434
L20041c:
	adrp	x1, #2011136  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x20
	bl	sub_2001d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L200434:
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x0, [x8, #2632]
	adrp	x8, #2236416
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x21
	tbnz	w8, #0, L2004a0
	cbz	x19, L200498
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L2004a4
L200498:
	adrp	x0, #1986560  // str "nil"
	add	x0, x0, #1920
L2004a0:
	bl	imp_objc_retain
L2004a4:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 2004d4   
sub_2004d4:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	sub_3df60
	tbz	w0, #0, L200514
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret
L200514:
	adrp	x8, #2260992
	ldr	x0, [x8, #2624]
	adrp	x8, #2236416
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2240512
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2117632  // str "UIApplicationSceneManifest"
	add	x2, x2, #256
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #2117632  // str "UISceneConfigurations"
	add	x2, x2, #288
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x26, #2260992
	ldr	x0, [x26, #2584]
	adrp	x8, #2236416
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2236416
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L20061c
	adrp	x2, #2117632  // str "UISceneConfigurations"
	add	x2, x2, #288
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #2117632  // str "UIWindowSceneSessionRoleApplication"
	add	x2, x2, #320
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L200620
L20061c:
	mov	x20, #0
L200620:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x0, [x8, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2006cc
	adrp	x8, #2236416
	ldr	x25, [x8, #3560]  // sel firstObject
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x26, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2006d4
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2117632  // str "UISceneDelegateClassName"
	add	x2, x2, #352
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L2006d8
L2006cc:
	mov	x21, #0
	b	L2006e0
L2006d4:
	mov	x21, #0
L2006d8:
	mov	x0, x24
	bl	imp_objc_release
L2006e0:
	adrp	x8, #2236416
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L20076c
	mov	x0, x21
	bl	imp_NSClassFromString
	cbz	x0, L20076c
	mov	x22, x0
	adrp	x8, #2260992
	ldr	x23, [x8, #864]  // sel scene:openURLContexts:
	mov	x1, x23
	bl	imp_class_getInstanceMethod
	cbz	x0, L20076c
	adrp	x8, #2260992
	ldr	x24, [x8, #872]  // sel scene:willConnectToSession:options:
	mov	x0, x22
	mov	x1, x24
	bl	imp_class_getInstanceMethod
	cbz	x0, L20076c
	adr	x2, #156
	nop
	adrp	x3, #4489216
	add	x3, x3, #3328
	mov	x0, x22
	mov	x1, x23
	bl	imp_MSHookMessageEx
	adr	x2, #768
	nop
	adrp	x3, #4489216
	add	x3, x3, #3336
	mov	x0, x22
	mov	x1, x24
	bl	imp_MSHookMessageEx
	b	L20079c
L20076c:
	adrp	x8, #2260992
	ldr	x0, [x8, #2560]
	adrp	x8, #1978368  // str "-"
	add	x8, x8, #4000
	cmp	x21, #0
	csel	x8, x8, x21, eq
	adrp	x9, #2236416
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2117632  // str "patcher login: no scene delegate to take skytok:// (%@)"
	add	x2, x2, #384
	bl	imp_objc_msgSend
L20079c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function 2007cc   
sub_2007cc:
	sub	sp, sp, #400
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x19, x3
	stp	x0, x1, [sp, #8]
	adrp	x8, #1884160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	str	x0, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2260992
	ldr	x0, [x8, #3096]
	adrp	x8, #2240512
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2236416
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x0, [sp, #72]
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2009b8
	mov	x25, x0
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
	nop
	ldr	d8, #392912
L20088c:
	mov	x20, #0
	adrp	x8, #2248704
	ldr	x27, [x8, #4056]  // sel URL
	adrp	x8, #2252800
	ldr	x9, [x8, #1000]  // sel scheme
	adrp	x8, #2240512
	ldr	x8, [x8, #608]  // sel lowercaseString
	stp	x8, x9, [sp, #56]
	adrp	x8, #2236416
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #48]
L2008c0:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L2008d8
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L2008d8:
	ldr	x8, [sp, #88]
	ldr	x24, [x8, x20, lsl #3]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	v0.16b, v8.16b
	bl	sub_22ea68
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w26, #0, L20098c
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	adrp	x2, #1986560  // str "skytok"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L20098c
	ldp	x0, x1, [sp, #40]
	mov	x2, x24
	bl	imp_objc_msgSend
L20098c:
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	L2008c0
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L20088c
L2009b8:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	adrp	x8, #2236416
	ldr	x1, [x8, #3520]  // sel count
	ldr	x20, [sp, #40]
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x19, [sp, #24]
	cbz	x0, L2009f4
	adrp	x8, #4489216
	ldr	x8, [x8, #3328]
	ldp	x0, x1, [sp, #8]
	mov	x2, x19
	mov	x3, x20
	blr	x8
L2009f4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1884160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L200a48
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	add	sp, sp, #400
	ret
L200a48:
	bl	imp___stack_chk_fail

// @function 200a4c   
sub_200a4c:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x21, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	adrp	x8, #1884160
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4489216
	ldr	x8, [x8, #3336]
	mov	x0, x23
	mov	x1, x22
	stp	x20, x19, [sp]
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blr	x8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2260992
	ldr	x1, [x8, #880]  // sel URLContexts
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2236416
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L200bbc
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x8, #2248704
	fmov	d8, #2.00000000
L200b30:
	mov	x28, #0
	mov	x20, x8
	ldr	x24, [x8, #4056]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L200b44:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L200b5c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L200b5c:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	v0.16b, v8.16b
	bl	sub_22ea68
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w26, #0, L200bbc
	add	x28, x28, #1
	cmp	x19, x28
	b.ne	L200b44
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x8, x20
	cbnz	x0, L200b30
L200bbc:
	mov	x0, x22
	bl	imp_objc_release
L200bc4:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1884160
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L200c18
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L200c18:
	bl	imp___stack_chk_fail
	b	L200c24
	b	L200c24
L200c24:
	cmp	w1, #1
	b.ne	L200c38
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L200bc4
L200c38:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 200d88   
sub_200d88:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1982464  // str "text"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L200dc4:
	adrp	x8, #2260992
	ldr	x0, [x8, #3120]
	adrp	x8, #2236416
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2236416
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L200e20
	adrp	x8, #2240512
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x23
L200e20:
	adrp	x8, #2260992
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #1978368  // str ""
	add	x8, x8, #2368
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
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
	cmp	w1, #1
	b.ne	L200e98
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L200dc4
L200e98:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 200ea0   
sub_200ea0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2240512
	ldr	x20, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	fmov	d0, xzr
	mov	x1, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 200ee0   
sub_200ee0:
	ldr	x0, [x0, #32]
	adrp	x8, #2236416
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	b	imp_objc_msgSend

// @function 200f38   
sub_200f38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L200f58
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L200f58:
	adrp	x0, #1728512
	add	x0, x0, #3778
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #92
	nop
	adrp	x3, #4489216
	add	x3, x3, #3344
	bl	imp_MSHookMessageEx
	adrp	x8, #2240512
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #128
	nop
	adrp	x3, #4489216
	add	x3, x3, #3352
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2240512
	ldr	x1, [x8, #32]  // sel setAlpha:
	adr	x2, #160
	nop
	adrp	x3, #4489216
	add	x3, x3, #3360
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 200fcc   
sub_200fcc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4489216
	ldr	x8, [x8, #3344]
	blr	x8
	mov	x0, x19
	bl	sub_201298
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 20100c   
sub_20100c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4485120
	ldr	x8, [x8, #3352]
	blr	x8
	mov	x0, x19
	bl	sub_201298
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 20104c   
sub_20104c:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #4016]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2277376
	ldr	x1, [x8, #4008]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	sub_200d88
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2232320
	ldr	x25, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L201134
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #25
	b.lo	L20113c
	adrp	x8, #2236416
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x22
	mov	w2, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2236416
	ldr	x26, [x8, #520]  // sel hasPrefix:
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	w28, #1
	tbz	w0, #0, L201164
	mov	w25, #1
	b	L2011d4
L201134:
	mov	w25, #0
	b	L2011dc
L20113c:
	adrp	x8, #2236416
	ldr	x26, [x8, #520]  // sel hasPrefix:
	mov	x0, x23
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L201160
	mov	w25, #1
	b	L2011dc
L201160:
	mov	w28, #0
L201164:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #25
	b.lo	L2011bc
	adrp	x8, #2236416
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x23
	mov	w2, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L2011d4
	b	L2011dc
L2011bc:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	cbz	w28, L2011dc
L2011d4:
	mov	x0, x24
	bl	imp_objc_release
L2011dc:
	adrp	x8, #2256896
	ldr	x0, [x8, #2568]
	adrp	x8, #2232320
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1974272  // str "feature.descInfo"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x21, L20124c
	fcmp	d8, #0.0
	b.le	L20124c
	cbz	w24, L20124c
	adrp	x8, #2236416
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x21
	bl	imp_objc_msgSend
	orr	w8, w25, w0
	cmp	w8, #0
	fmov	d0, xzr
	fcsel	d8, d8, d0, ne
L20124c:
	adrp	x8, #4485120
	ldr	x8, [x8, #3360]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	blr	x8
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_release

// @function 201298   
sub_201298:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x28, #2277376
	ldr	x1, [x28, #4016]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	sub_200d88
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #2277376
	ldr	x1, [x27, #4008]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2232320
	ldr	x25, [x8, #2944]  // sel length
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #24
	b.ls	L201344
	adrp	x8, #2236416
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x22
	mov	w2, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L20134c
L201344:
	mov	x0, x22
	bl	imp_objc_retain
L20134c:
	mov	x23, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #24
	b.ls	L201384
	adrp	x8, #2236416
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x20
	mov	w2, #24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L20138c
L201384:
	mov	x0, x20
	bl	imp_objc_retain
L20138c:
	mov	x24, x0
	cbz	x22, L2013e4
	adrp	x8, #2236416
	ldr	x26, [x8, #520]  // sel hasPrefix:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2013e4
	mov	x0, x22
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2013e4
	mov	x0, x22
	bl	imp_objc_release
	ldr	x1, [x27, #4008]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x22, #0
L2013e4:
	adrp	x8, #2256896
	ldr	x0, [x8, #2568]
	adrp	x8, #2232320
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1974272  // str "feature.descInfo"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L201790
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L201790
	adrp	x8, #2236416
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L201790
	mov	x26, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x22, L201790
	cbz	x27, L201790
	cbnz	x21, L2016cc
	adrp	x8, #2260992
	ldr	x0, [x8, #896]
	adrp	x8, #2236416
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2256896
	ldr	x0, [x8, #2840]
	adrp	x8, #2236416
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #15.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	str	x0, [sp, #24]
	adrp	x8, #2256896
	ldr	x0, [x8, #2664]
	adrp	x8, #2236416
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #1998848  // str "info.circle.fill"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x21
	mov	x2, x27
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x26, #2256896
	ldr	x0, [x26, #2696]
	adrp	x8, #2236416
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #390164
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	adrp	x8, #2232320
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	adrp	x8, #2232320
	ldr	x1, [x8, #2984]  // sel layer
	stp	x0, x1, [sp, #8]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	ldr	x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	ldr	x27, [sp, #16]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	nop
	ldr	s0, #389996
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #3.00000000
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d0, xzr
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x1, [x8, #1496]  // sel setLabel:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2240512
	ldr	x3, [x8, #1120]  // sel tapped
	adrp	x8, #2236416
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x21
	mov	x2, x21
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x1, [x28, #4016]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L2016cc:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cmp	x26, x27
	b.eq	L201740
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L201740:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x27, x0
	cbz	x21, L201854
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x26
	b.eq	L2017f0
	bl	imp_objc_release
	b	L201854
L201790:
	cbz	x21, L2018fc
	adrp	x8, #2236416
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2018fc
	adrp	x8, #2232320
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2236416
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	nop
	ldr	d1, #765424
	fcmp	d0, d1
	b.pl	L2018fc
	adrp	x8, #2236416
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x19
	b	L2018f8
L2017f0:
	adrp	x8, #2236416
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2236416
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cmp	x28, x21
	b.eq	L201854
	adrp	x8, #2236416
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
L201854:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2232320
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2236416
	ldr	x25, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2236416
	ldr	x26, [x8, #160]  // sel frame
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	fmov	d1, #-4.00000000
	fadd	d8, d0, d1
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fmov	d1, #-3.00000000
	fadd	d1, d0, d1
	adrp	x8, #2232320
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d2, #26.00000000
	mov	x0, x21
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x19
	mov	x1, x25
L2018f8:
	bl	imp_objc_msgSend
L2018fc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	b	imp_objc_release

// @function 20194c   
sub_20194c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L201964
	ldp	x29, x30, [sp], #16
	ret
L201964:
	adrp	x0, #1724416
	add	x0, x0, #3813
	bl	imp_objc_getClass
	adrp	x8, #2236416
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #64
	nop
	adrp	x3, #4485120
	add	x3, x3, #3368
	bl	imp_MSHookMessageEx
	adrp	x0, #1691648
	add	x0, x0, #2651
	bl	imp_objc_getClass
	adrp	x8, #2232320
	ldr	x1, [x8, #3120]  // sel setFrame:
	adr	x2, #88
	nop
	adrp	x3, #4485120
	add	x3, x3, #3376
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 2019b8   
sub_2019b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4485120
	ldr	x8, [x8, #3368]
	blr	x8
	mov	x0, x19
	bl	sub_201b10
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 2019f8   
sub_2019f8:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v3.16b
	mov	x19, x0
	adrp	x8, #4485120
	ldr	x8, [x8, #3376]
	blr	x8
	fmov	d0, #3.00000000
	fcmp	d8, d0
	b.gt	L201ae0
	fcmp	d8, #0.0
	b.ls	L201ae0
	adrp	x8, #2236416
	ldr	x20, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2256896
	ldr	x0, [x8, #2824]
	adrp	x8, #2232320
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L201ac0
	adrp	x8, #2277376
	ldr	x1, [x8, #4032]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L201ac0
	mov	x0, x20
	bl	sub_201b10
L201ac0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release
L201ae0:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
	cmp	w1, #1
	b.ne	L201b08
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L201ac0
L201b08:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 201b10   
sub_201b10:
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
	sub	sp, sp, #1184
	add	x26, sp, #192
	adrp	x8, #1880064
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	bl	imp_objc_retain
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [x26, #384]
	stp	q0, q0, [x26, #416]
	adrp	x8, #2236416
	ldr	x27, [x8, #1304]  // sel subviews
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #576
	add	x3, sp, #1032
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x24, [sp, #32]
	cbz	x0, L201c70
	str	x27, [sp, #80]
	ldr	x8, [sp, #592]
	ldr	x23, [x8]
	adrp	x8, #2232320
	adrp	x9, #2232320
	adrp	x27, #2256896
L201bc0:
	mov	x28, #0
	mov	x26, x8
	ldr	x20, [x8, #2928]
	mov	x25, x9
	ldr	x21, [x9, #2936]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L201bdc:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L201bf4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L201bf4:
	ldr	x8, [sp, #584]
	ldr	x22, [x8, x28, lsl #3]
	ldr	x0, [x27, #2824]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	w0, L201c54
	add	x28, x28, #1
	cmp	x24, x28
	b.ne	L201bdc
	add	x2, sp, #576
	add	x3, sp, #1032
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x8, x26
	mov	x9, x25
	cbnz	x0, L201bc0
	mov	x28, #0
	b	L201c60
L201c54:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x28, x0
L201c60:
	ldr	x24, [sp, #32]
	add	x26, sp, #192
	ldr	x27, [sp, #80]
	b	L201c74
L201c70:
	mov	x28, #0
L201c74:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2277376
	ldr	x1, [x8, #4024]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	adrp	x8, #2277376
	ldr	x1, [x8, #4032]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x22, #2256896
	adrp	x23, #2232320
	adrp	x21, #2232320
	cbz	x28, L201d20
	ldr	x0, [x22, #2568]
	ldr	x1, [x23, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x21, #2784]
	adrp	x2, #1974272  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, L201d20
	fmov	d1, #-4.00000000
	add	x8, sp, #528
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	cbnz	x24, L201d3c
L201d10:
	movi	v0.16b, #0
	stp	q0, q0, [x26, #304]
	str	q0, [x26, #288]
	b	L201d50
L201d20:
	adrp	x8, #1880064
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [x26, #336]
	ldr	q0, [x8, #32]
	str	q0, [x26, #368]
	cbz	x24, L201d10
L201d3c:
	adrp	x8, #2232320
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #480
	mov	x0, x24
	bl	imp_objc_msgSend
L201d50:
	ldp	q0, q1, [x26, #336]
	stp	q0, q1, [x26, #240]
	ldr	q0, [x26, #368]
	str	q0, [x26, #272]
	add	x0, sp, #480
	add	x1, sp, #432
	bl	imp_CGAffineTransformEqualToTransform
	tbnz	w0, #0, L201d94
	ldp	q0, q1, [x26, #336]
	stp	q0, q1, [x26, #192]
	ldr	q0, [x26, #368]
	str	q0, [x26, #224]
	adrp	x8, #2232320
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #384
	mov	x0, x24
	bl	imp_objc_msgSend
L201d94:
	cbz	x28, L201f8c
	ldr	x0, [x22, #2568]
	ldr	x22, [x23, #2720]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x21, #2784]
	adrp	x2, #1974272  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w20, #0, L201f8c
	str	x22, [sp, #16]
	str	x25, [sp, #80]
	adrp	x8, #2256896
	ldr	x0, [x8, #2784]
	adrp	x8, #2232320
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [x26, #128]
	stp	q0, q0, [x26, #160]
	str	x28, [sp, #24]
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #320
	add	x3, sp, #904
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L201fb4
	mov	x28, x0
	str	xzr, [sp, #64]
	ldr	x8, [sp, #336]
	ldr	x21, [x8]
	fmov	d8, #3.00000000
	fmov	d9, #20.00000000
	ldr	x22, [sp, #72]
L201e58:
	mov	x26, #0
	adrp	x8, #2232320
	ldr	x19, [x8, #2928]  // sel class
	adrp	x8, #2236416
	ldr	x25, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x23, [x8, #528]
	adrp	x8, #2232320
	ldr	x24, [x8, #3008]  // sel bounds
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #56]
L201e88:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L201ea0
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L201ea0:
	ldr	x8, [sp, #328]
	ldr	x20, [x8, x26, lsl #3]
	cmp	x20, x22
	ldr	x8, [sp, #80]
	ccmp	x20, x8, #4, ne
	b.eq	L201f5c
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	adrp	x2, #2113536  // str "TTKProfileTab"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	cbz	w0, L201f10
	mov	x0, x22
	mov	x1, x23
	adrp	x2, #2097152  // str "Button"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
	cbz	w0, L201f10
	ldp	x0, x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L201f50
L201f10:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d3, d8
	b.hi	L201f50
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d2, d9
	b.lt	L201f50
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	str	x20, [sp, #64]
L201f50:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #72]
L201f5c:
	add	x26, x26, #1
	cmp	x26, x28
	b.lo	L201e88
	add	x2, sp, #320
	add	x3, sp, #904
	mov	x0, x27
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L201e58
	b	L201fbc
L201f8c:
	adrp	x8, #2236416
	ldr	x19, [x8, #1248]  // sel removeFromSuperview
	ldr	x22, [sp, #72]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	b	L202804
L201fb4:
	str	xzr, [sp, #64]
	ldr	x22, [sp, #72]
L201fbc:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2232320
	ldr	x1, [x8, #3520]  // sel count
	ldr	x19, [sp, #48]
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.hs	L201ff0
	ldp	x28, x24, [sp, #24]
	ldr	x25, [sp, #80]
	ldr	x21, [sp, #64]
	b	L2027f4
L201ff0:
	adrp	x8, #1880064
	ldr	x8, [x8, #160]
	ldp	d10, d11, [x8]
	ldp	d9, d12, [x8, #16]
	movi	v0.16b, #0
	add	x8, sp, #192
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #64]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #256
	add	x3, sp, #776
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #2232320
	ldr	x28, [sp, #24]
	cbz	x0, L2020dc
	mov	x19, x0
	ldr	x8, [sp, #272]
	ldr	x21, [x8]
L202048:
	mov	x22, #0
	ldr	x20, [x25, #160]
L202050:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L202068
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L202068:
	ldr	x8, [sp, #264]
	ldr	x0, [x8, x22, lsl #3]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectUnion
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v12.16b, v3.16b
	add	x22, x22, #1
	cmp	x22, x19
	b.lo	L202050
	add	x2, sp, #256
	add	x3, sp, #776
	mov	x0, x27
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L202048
	ldr	x22, [sp, #72]
L2020dc:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x23, #2228224
	cbnz	x22, L2021f4
	adrp	x28, #2252800
	ldr	x0, [x28, #2744]
	adrp	x8, #2228224
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2232320
	ldr	x21, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1875968
	ldr	x8, [x8, #840]
	ldr	x19, [x8]
	ldr	x26, [x23, #2984]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2228224
	ldr	x24, [x8, #3000]  // sel setCornerCurve:
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2273280
	ldr	x1, [x8, #4024]
	ldr	x23, [sp, #32]
	mov	x0, x23
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x0, [x28, #2744]
	ldr	x28, [sp, #24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2273280
	ldr	x1, [x8, #4032]
	mov	x0, x23
	adrp	x23, #2228224
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	str	x20, [sp, #80]
L2021f4:
	adrp	x8, #2232320
	ldr	x19, [x8, #1408]  // sel superview
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x28
	b.eq	L202238
	adrp	x8, #2236416
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x28
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
L202238:
	ldr	x20, [sp, #80]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x28
	b.eq	L202278
	adrp	x8, #2244608
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x0, x28
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
L202278:
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fminnm	d8, d12, d0
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinX
	fmov	d1, #-6.00000000
	fadd	d13, d0, d1
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidY
	fmov	d14, #0.50000000
	fmul	d10, d8, d14
	fsub	d1, d0, d10
	fmov	d0, #12.00000000
	fadd	d2, d9, d0
	adrp	x8, #2228224
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x22
	str	x1, [sp]
	mov	v0.16b, v13.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x1, [x23, #2984]
	mov	x0, x22
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	str	x1, [sp, #8]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2252800
	ldr	x0, [x8, #2640]
	ldr	x24, [sp, #16]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2228224
	ldr	x19, [x8, #3096]  // sel accentBright
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x22
	mov	x22, x0
	adrp	x8, #2228224
	str	x20, [sp, #80]
	ldr	x20, [x8, #4024]
	nop
	ldr	d0, #386060
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2228224
	ldr	x21, [x8, #2976]  // sel setBackgroundColor:
	str	x26, [sp, #72]
	mov	x0, x26
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2252800
	ldr	x0, [x8, #2640]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	nop
	ldr	d0, #386372
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x21, [sp, #64]
	cbz	x21, L202448
	adrp	x8, #2232320
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x21
	bl	imp_objc_msgSend
L202448:
	adrp	x8, #2232320
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #1961984
	add	x2, x2, #3952
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #2228224
	ldr	x19, [x8, #3560]  // sel firstObject
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x26, [x25, #160]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v12.16b, v2.16b
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L20269c
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v9.16b, v0.16b
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #1448]  // sel lastObject
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	add	x8, sp, #192
	stp	q0, q0, [x8, #32]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	add	x2, sp, #192
	add	x3, sp, #648
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x24, [sp, #32]
	ldr	x25, [sp, #80]
	cbz	x0, L2025f0
	str	x19, [sp, #16]
	ldr	x8, [sp, #208]
	ldr	x21, [x8]
L202530:
	mov	x22, #0
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L20253c:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L202554
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L202554:
	ldr	x8, [sp, #200]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fcmp	d0, d9
	b.hi	L20258c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x20
L20258c:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fcmp	d0, d9
	b.ge	L2025d8
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	L20253c
	add	x2, sp, #192
	add	x3, sp, #648
	mov	x0, x27
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L202530
	ldr	x21, [sp, #64]
	ldr	x19, [sp, #16]
	b	L2025f0
L2025d8:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x21, [sp, #64]
L2025f0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v10.16b, v0.16b
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fsub	d0, d0, d10
	fmov	d11, xzr
	fmov	d1, #1.00000000
	fcmp	d0, d1
	ldr	x22, [sp, #72]
	ldr	x20, [sp, #56]
	b.le	L20264c
	fsub	d2, d9, d10
	fdiv	d0, d2, d0
	fmin	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d11, d0, d1
L20264c:
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v2.16b
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	fsub	d0, d0, d9
	fmul	d0, d11, d0
	fadd	d9, d9, d0
	fsub	d0, d2, d10
	fmul	d0, d11, d0
	fadd	d12, d10, d0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x28, [sp, #24]
	b	L2026a8
L20269c:
	ldr	x24, [sp, #32]
	ldp	x22, x25, [sp, #72]
	ldr	x20, [sp, #56]
L2026a8:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	mov	v1.16b, v0.16b
	fmov	d4, #-2.00000000
	fmov	d5, #3.00000000
	mov	v0.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectInset
	mov	v11.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	fmul	d13, d3, d14
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #8]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectIsEmpty
	cbnz	w0, L2027d4
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v4.16b, v11.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v9.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L2027f0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v13.16b, v0.16b
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidX
	fabd	d0, d13, d0
	nop
	ldr	d1, #384732
	fmul	d1, d12, d1
	fcmp	d0, d1
	b.le	L2027a8
	adrp	x19, #2252800
	ldr	x0, [x19, #2744]
	adrp	x8, #2252800
	ldr	x1, [x8, #888]  // sel inheritedAnimationDuration
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.ls	L20286c
L2027a8:
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2240512
	ldr	x1, [x8, #3024]  // sel removeAllAnimations
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L2027d4:
	mov	x0, x25
	ldr	x1, [sp]
	mov	v0.16b, v11.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
L2027f0:
	ldr	x19, [sp, #48]
L2027f4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L202804:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-168]
	adrp	x9, #1875968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L202920
	add	sp, sp, #1184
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
L20286c:
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v4.16b, v11.16b
	mov	v5.16b, v10.16b
	mov	v6.16b, v9.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectUnion
	mov	v12.16b, v0.16b
	mov	v13.16b, v1.16b
	mov	v14.16b, v2.16b
	mov	v15.16b, v3.16b
	ldr	x19, [x19, #2744]
	adrp	x8, #1875968
	ldr	x8, [x8, #768]
	str	x8, [sp, #88]
	nop
	ldr	d0, #384400
	str	d0, [sp, #96]
	adr	x8, #376
	nop
	adrp	x9, #1961984
	add	x9, x9, #4032
	stp	x8, x9, [sp, #104]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #120]
	stp	d12, d13, [sp, #128]
	stp	d14, d15, [sp, #144]
	stp	d11, d10, [sp, #160]
	stp	d9, d8, [sp, #176]
	adrp	x8, #2252800
	ldr	x1, [x8, #904]  // sel animateKeyframesWithDuration:delay:options:animations:completion:
	nop
	ldr	d0, #386176
	fmov	d1, xzr
	add	x3, sp, #88
	mov	x0, x19
	mov	w2, #4
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	b	L2027f0
L202920:
	bl	imp___stack_chk_fail

// @function 202924   
sub_202924:
	stp	d11, d10, [sp, #-96]!
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x1
	adrp	x24, #2252800
	ldr	x21, [x24, #2576]
	adrp	x8, #2232320
	ldr	x22, [x8, #160]  // sel frame
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	adrp	x8, #2228224
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x24, [x24, #2576]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #96
	ret

// @function 202a30   
sub_202a30:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x0
	adrp	x22, #2252800
	adrp	x23, #1875968
	ldr	x23, [x23, #768]
	ldr	x20, [x22, #2744]
	str	x23, [sp, #72]
	nop
	ldr	d9, #383960
	adr	x8, #212
	nop
	str	d9, [sp, #80]
	adrp	x24, #1961984
	add	x24, x24, #3984
	stp	x8, x24, [sp, #88]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #104]
	ldur	q0, [x19, #56]
	ldur	q1, [x19, #40]
	stp	q1, q0, [sp, #112]
	adrp	x8, #2252800
	ldr	x21, [x8, #896]  // sel addKeyframeWithRelativeStartTime:relativeDuration:animations:
	nop
	ldr	d8, #383952
	fmov	d0, xzr
	add	x2, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x20, [x22, #2744]
	str	x23, [sp]
	str	d9, [sp, #8]
	adr	x8, #136
	nop
	stp	x8, x24, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldur	q0, [x19, #88]
	ldur	q1, [x19, #72]
	stur	q1, [sp, #40]
	stur	q0, [sp, #56]
	nop
	ldr	d1, #383828
	mov	x2, sp
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #224
	ret

// @function 202b40   
sub_202b40:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
	adrp	x8, #2228224
	ldr	x1, [x8, #3120]  // sel setFrame:
	b	imp_objc_msgSend

// @function 202b58   
sub_202b58:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
	adrp	x8, #2228224
	ldr	x1, [x8, #3120]  // sel setFrame:
	b	imp_objc_msgSend

// @function 202b9c   
sub_202b9c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	cbz	x0, L202bc8
	adrp	x8, #2273280
	ldr	x1, [x8, #4040]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L202bcc
L202bc8:
	mov	x19, #0
L202bcc:
	adrp	x8, #2252800
	ldr	x1, [x8, #912]  // sel comp
	mov	x0, x19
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

// @function 202c00   
sub_202c00:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbnz	w0, #0, L202d7c
	adrp	x0, #2109440  // str "TTKProfileHeaderViewComponent"
	add	x0, x0, #448
	bl	imp_NSClassFromString
	cbz	x0, L202d04
	adrp	x0, #2109440  // str "TTKProfileHeaderView"
	add	x0, x0, #480
	bl	imp_NSClassFromString
	cbz	x0, L202d04
	adrp	x0, #2109440  // str "TTKProfileCTAComponent"
	add	x0, x0, #512
	bl	imp_NSClassFromString
	cbz	x0, L202d04
	adrp	x0, #2109440  // str "TTKProfileHeaderViewComponent"
	add	x0, x0, #448
	bl	imp_NSClassFromString
	adrp	x8, #2252800
	ldr	x19, [x8, #920]  // sel updateUI
	mov	x1, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L202d04
	adrp	x0, #2109440  // str "TTKProfileCTAComponent"
	add	x0, x0, #512
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2109440  // str "p_relayoutItems"
	add	x0, x0, #544
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L202d04
	adrp	x0, #1720320
	add	x0, x0, #3864
	bl	imp_objc_getClass
	adr	x2, #236
	nop
	adrp	x3, #4481024
	add	x3, x3, #3384
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1720320
	add	x0, x0, #3894
	bl	imp_objc_getClass
	adrp	x8, #2232320
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #348
	nop
	adrp	x3, #4481024
	add	x3, x3, #3392
	bl	imp_MSHookMessageEx
	adrp	x0, #1720320
	add	x0, x0, #3915
	bl	imp_objc_getClass
	adrp	x8, #2252800
	ldr	x1, [x8, #928]  // sel p_relayoutItems
	adr	x2, #460
	nop
	adrp	x3, #4481024
	add	x3, x3, #3400
	bl	imp_MSHookMessageEx
L202d04:
	adrp	x0, #2109440  // str "TTKProfileHomeViewController"
	add	x0, x0, #576
	bl	imp_NSClassFromString
	cbz	x0, L202d7c
	adrp	x0, #2109440  // str "TTKProfileOtherViewController"
	add	x0, x0, #608
	bl	imp_NSClassFromString
	cbz	x0, L202d7c
	adrp	x0, #1294336
	add	x0, x0, #2249
	bl	imp_objc_getClass
	adrp	x8, #2232320
	ldr	x19, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #544
	nop
	adrp	x3, #4481024
	add	x3, x3, #3408
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1294336
	add	x0, x0, #2278
	bl	imp_objc_getClass
	adr	x2, #552
	nop
	adrp	x3, #4481024
	add	x3, x3, #3416
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx
L202d7c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 202d88   
sub_202d88:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4481024
	ldr	x8, [x8, #3384]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_202fb0
	adrp	x8, #1875968
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #383096
	adr	x8, #9000
	nop
	str	d0, [sp, #16]
	adrp	x9, #1875968
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #1875968
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 202e24   
sub_202e24:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4481024
	ldr	x8, [x8, #3392]
	blr	x8
	adrp	x8, #2273280
	ldr	x1, [x8, #4040]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2252800
	ldr	x20, [x8, #912]  // sel comp
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L202ea8
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_202fb0
	mov	x0, x20
	bl	imp_objc_release
L202ea8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 202ebc   
sub_202ebc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4481024
	ldr	x8, [x8, #3400]
	blr	x8
	adrp	x1, #2109440  // str "containerView"
	add	x1, x1, #672
	mov	x0, x19
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2252800
	ldr	x0, [x8, #2744]
	adrp	x8, #2228224
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L202f28
	mov	x0, x19
	bl	sub_20559c
L202f28:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L202f50
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch
L202f50:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 202f58   
sub_202f58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4481024
	ldr	x8, [x8, #3408]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_20638c

// @function 202f84   
sub_202f84:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4481024
	ldr	x8, [x8, #3416]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_20638c

// @function 202fb0   
sub_202fb0:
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
	sub	sp, sp, #1488
	adrp	x8, #1875968
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	bl	imp_objc_retain
	adrp	x1, #2109440  // str "sideView"
	add	x1, x1, #704
	str	x0, [sp, #104]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2105344  // str "mainView"
	add	x1, x1, #736
	ldr	x0, [sp, #104]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	adrp	x8, #2224128
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L2030fc
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L2030fc
	adrp	x8, #2228224
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L2030f4
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x24, x0
	b.eq	L203bfc
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L2030f4:
	mov	x0, x23
	bl	imp_objc_release
L2030fc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	sub_2050fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L203238
	adrp	x20, #2269184
	ldr	x1, [x20, #4040]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	cbnz	x0, L203170
	adrp	x8, #2252800
	ldr	x0, [x8, #904]
	adrp	x8, #2224128
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	ldr	x1, [x20, #4040]
	mov	x0, x19
	ldr	x2, [sp, #80]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L203170:
	adrp	x8, #2248704
	ldr	x1, [x8, #936]  // sel setComp:
	ldr	x0, [sp, #80]
	ldr	x2, [sp, #104]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #104]
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2269184
	ldr	x1, [x8, #4048]
	str	x0, [sp, #224]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	adrp	x1, #2105344  // str "bioComponent"
	add	x1, x1, #832
	ldr	x0, [sp, #96]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_2050fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2105344  // str "advancedComponent"
	add	x1, x1, #864
	ldr	x0, [sp, #96]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_2050fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #704]
	ldr	x22, [sp, #72]
	cbz	x22, L203240
	mov	w20, #0
	b	L203264
L203238:
	mov	x0, x19
	b	L204f20
L203240:
	adrp	x8, #2248704
	ldr	x0, [x8, #3320]
	adrp	x8, #2228224
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w20, #1
L203264:
	str	x22, [sp, #1328]
	ldr	x23, [sp, #88]
	cbz	x23, L203278
	mov	w21, #0
	b	L20329c
L203278:
	adrp	x8, #2248704
	ldr	x0, [x8, #3320]
	adrp	x8, #2228224
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #1
L20329c:
	str	x23, [sp, #1336]
	adrp	x8, #2248704
	ldr	x0, [x8, #2592]
	adrp	x8, #2224128
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1328
	str	x1, [sp, #64]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	w21, L2032d8
	mov	x0, x23
	bl	imp_objc_release
L2032d8:
	cbz	w20, L2032e4
	mov	x0, x22
	bl	imp_objc_release
L2032e4:
	adrp	x8, #2224128
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #704
	add	x3, sp, #1344
	mov	x0, x19
	str	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2033dc
	ldr	x8, [sp, #720]
	ldr	x20, [x8]
	adrp	x24, #2224128
	adrp	x25, #2269184
	adrp	x26, #1871872
	ldr	x26, [x26, #144]
L203320:
	mov	x27, #0
	ldr	x22, [x24, #3712]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L203330:
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L203348
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L203348:
	ldr	x8, [sp, #712]
	ldr	x23, [x8, x27, lsl #3]
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L2033b4
	ldr	x1, [x25, #4056]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L2033b4
	ldp	q0, q1, [x26]
	stp	q0, q1, [sp, #656]
	ldr	q0, [x26, #32]
	str	q0, [sp, #688]
	add	x2, sp, #656
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
L2033b4:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L203330
	add	x2, sp, #704
	add	x3, sp, #1344
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L203320
L2033dc:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x0, [x8, #2568]
	adrp	x8, #2224128
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1966080  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, L20346c
	adrp	x8, #2228224
	ldr	x1, [x8, #1280]  // sel window
	ldr	x0, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L20346c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #592]
	ldr	x19, [sp, #72]
	cbz	x19, L203558
	mov	w20, #0
	b	L20357c
L20346c:
	adrp	x8, #2224128
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L204e20
	adrp	x8, #2224128
	ldr	x19, [x8, #2984]  // sel layer
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2105344  // str "cld.chipsMask"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L204e20
	ldr	x0, [sp, #88]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	b	L204e1c
L203558:
	adrp	x8, #2248704
	ldr	x0, [x8, #3320]
	adrp	x8, #2228224
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w20, #1
L20357c:
	str	x19, [sp, #1184]
	ldr	x22, [sp, #88]
	cbz	x22, L203590
	mov	w21, #0
	b	L2035b4
L203590:
	adrp	x8, #2248704
	ldr	x0, [x8, #3320]
	adrp	x8, #2228224
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w21, #1
L2035b4:
	str	x22, [sp, #1192]
	adrp	x8, #2248704
	ldr	x0, [x8, #2592]
	add	x2, sp, #1184
	ldr	x1, [sp, #64]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	w21, L2035e8
	mov	x0, x22
	bl	imp_objc_release
L2035e8:
	cbz	w20, L2035f4
	mov	x0, x19
	bl	imp_objc_release
L2035f4:
	add	x2, sp, #592
	add	x3, sp, #1200
	mov	x0, x24
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #56]
	adrp	x8, #1871872
	ldr	x8, [x8, #160]
	ldp	d8, d9, [x8]
	ldp	d11, d10, [x8, #16]
	cbz	x0, L2039e4
	ldr	x8, [sp, #608]
	ldr	x20, [x8]
	nop
	ldr	d12, #380992
	fmov	d13, #4.00000000
	stp	x20, x24, [sp, #128]
L20363c:
	mov	x19, #0
	adrp	x8, #2228224
	ldr	x27, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #1472]
	str	x8, [sp, #232]
	adrp	x8, #2228224
	ldr	x21, [x8, #1552]  // sel isDescendantOfView:
	nop
	ldr	x8, [x8, #1304]
	str	x8, [sp, #200]
	adrp	x8, #2236416
	ldr	x9, [x8, #2152]  // sel arrayWithArray:
	adrp	x8, #2224128
	ldr	x8, [x8, #3520]  // sel count
	stp	x8, x9, [sp, #168]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	adrp	x8, #2224128
	ldr	x28, [x8, #3560]  // sel firstObject
	stp	x25, x21, [sp, #152]
L203690:
	ldr	x8, [sp, #608]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L2036a8
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L2036a8:
	ldr	x8, [sp, #600]
	ldr	x22, [x8, x19, lsl #3]
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L2039bc
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2039bc
	mov	x0, x22
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L2039bc
	mov	x0, x22
	mov	x1, x21
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L2039bc
	adrp	x8, #2248704
	ldr	x23, [x8, #2784]
	mov	x0, x22
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	ldr	x1, [sp, #176]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cbz	x0, L2039ac
	mov	w20, #0
	adrp	x8, #2228224
	ldr	x24, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #2224128
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #2228224
	ldr	x8, [x8, #520]  // sel hasPrefix:
	str	x8, [sp, #120]
	adrp	x8, #2224128
	ldr	x8, [x8, #3008]  // sel bounds
	stp	x8, x9, [sp, #208]
	adrp	x8, #2228224
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #192]
	adrp	x8, #2228224
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	str	x8, [sp, #144]
	adrp	x8, #2224128
	ldr	x26, [x8, #3520]  // sel count
L2037ac:
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L203988
	mov	x0, x22
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L203988
	mov	x0, x22
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #216]
	adrp	x2, #2105344  // str "CLDOwnButton"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	tbnz	w21, #0, L203988
	adrp	x8, #2248704
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2038dc
	adrp	x8, #2248704
	ldr	x0, [x8, #3072]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2038dc
	adrp	x8, #2248704
	ldr	x0, [x8, #3056]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2038dc
	mov	x0, x22
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #120]
	adrp	x2, #2105344  // str "TTT"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w21, L203958
L2038dc:
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	fcmp	d2, d13
	b.le	L203958
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	fcmp	d3, d13
	b.le	L203958
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #144]
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectUnion
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v10.16b, v3.16b
	b	L203988
L203958:
	mov	x0, x22
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	ldr	x1, [sp, #192]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L203988:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	w20, #298
	b.hi	L2039ac
	add	w20, w20, #1
	cbnz	x0, L2037ac
L2039ac:
	mov	x0, x23
	bl	imp_objc_release
	ldp	x20, x24, [sp, #128]
	ldp	x25, x21, [sp, #152]
L2039bc:
	add	x19, x19, #1
	cmp	x19, x25
	b.ne	L203690
	add	x2, sp, #592
	add	x3, sp, #1200
	mov	x0, x24
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L20363c
L2039e4:
	mov	x0, x24
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectIsNull
	ldr	x27, [sp, #56]
	fmov	d13, #12.00000000
	fcmp	d10, d13
	cset	w8, pl
	eor	w9, w0, #0x1
	and	w8, w8, w9
	tbnz	w8, #0, L203a34
	adrp	x8, #2224128
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L204e20
L203a34:
	adrp	x1, #2105344  // str "ctaComponent"
	add	x1, x1, #640
	ldr	x0, [sp, #96]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_2050fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2105344  // str "ctaComponent"
	add	x1, x1, #640
	ldr	x0, [sp, #96]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2105344  // str "containerView"
	add	x1, x1, #672
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L203ae0
	ldr	x0, [sp, #160]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	str	x19, [sp, #176]
L203ae0:
	ldr	x0, [sp, #176]
	cbz	x0, L203fd0
	adrp	x8, #2228224
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbnz	w0, #0, L203fd0
	adrp	x8, #2228224
	ldr	x19, [x8, #1552]  // sel isDescendantOfView:
	ldr	x0, [sp, #176]
	mov	x1, x19
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L203fd0
	adrp	x8, #2224128
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #176]
	bl	imp_objc_msgSend
	adrp	x8, #2228224
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #176]
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	str	d0, [sp, #232]
	mov	v14.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinY
	str	d0, [sp, #216]
	ldr	d0, [sp, #232]
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	str	d0, [sp, #208]
	fmov	d0, #10.00000000
	fcmp	d12, d0
	b.le	L203fd0
	ldr	d0, [sp, #232]
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinY
	fmov	d1, #-14.00000000
	ldp	d3, d2, [sp, #208]
	fadd	d1, d2, d1
	fmov	d2, #8.00000000
	fadd	d2, d3, d2
	fsub	d1, d1, d2
	fmin	d13, d1, d13
	fmov	d1, #0.50000000
	fcmp	d13, d1
	b.le	L203fd0
	fcmp	d12, d0
	b.pl	L203fd0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #528]
	ldr	x23, [sp, #72]
	cbz	x23, L203dec
	mov	w20, #0
	b	L203e10
L203bfc:
	adrp	x8, #2228224
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w25, #0, L2030fc
	adrp	x20, #2248704
	ldr	x0, [x20, #2568]
	adrp	x8, #2224128
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1966080  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w25, L2030fc
	ldr	x0, [x20, #2568]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #1966080  // str "profile.avatarSide"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	sub	x8, x23, #1
	cmp	x8, #1
	b.hi	L2030fc
	adrp	x8, #2228224
	ldr	x24, [x8, #160]  // sel frame
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	stp	d3, d1, [sp, #216]
	mov	v14.16b, v0.16b
	mov	v12.16b, v2.16b
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	str	d1, [sp, #232]
	mov	v15.16b, v0.16b
	fmov	d0, #20.00000000
	fcmp	d12, d0
	b.mi	L2030fc
	mov	v9.16b, v2.16b
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fcmp	d2, d0
	b.mi	L2030fc
	mov	v10.16b, v3.16b
	mov	v0.16b, v14.16b
	ldp	d3, d1, [sp, #216]
	mov	v2.16b, v12.16b
	bl	imp_CGRectGetMinX
	mov	v11.16b, v0.16b
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinX
	mov	v13.16b, v0.16b
	fcmp	d11, d0
	cset	w8, mi
	cmp	x23, #1
	cset	w9, eq
	cmp	w9, w8
	b.eq	L2030fc
	mov	v0.16b, v14.16b
	ldp	d3, d1, [sp, #216]
	mov	v2.16b, v12.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinX
	fcmp	d8, d0
	fcsel	d0, d8, d0, mi
	str	d0, [sp, #208]
	mov	v0.16b, v14.16b
	ldp	d3, d1, [sp, #216]
	mov	v2.16b, v12.16b
	bl	imp_CGRectGetMaxX
	mov	v8.16b, v0.16b
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMaxX
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
	fcmp	d11, d13
	b.pl	L204f74
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinX
	mov	v11.16b, v0.16b
	mov	v0.16b, v14.16b
	ldp	d3, d1, [sp, #216]
	mov	v2.16b, v12.16b
	bl	imp_CGRectGetMaxX
	b	L204f9c
L203dec:
	adrp	x8, #2248704
	ldr	x0, [x8, #3320]
	adrp	x8, #2228224
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w20, #1
L203e10:
	str	x23, [sp, #1040]
	ldr	x24, [sp, #88]
	cbz	x24, L203e24
	mov	w21, #0
	b	L203e48
L203e24:
	adrp	x8, #2248704
	ldr	x0, [x8, #3320]
	adrp	x8, #2228224
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w21, #1
L203e48:
	str	x24, [sp, #1048]
	adrp	x8, #2248704
	ldr	x0, [x8, #2592]
	add	x2, sp, #1040
	ldr	x1, [sp, #64]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	w21, L203e7c
	mov	x0, x24
	bl	imp_objc_release
L203e7c:
	cbz	w20, L203e88
	mov	x0, x23
	bl	imp_objc_release
L203e88:
	add	x2, sp, #528
	add	x3, sp, #1056
	mov	x0, x22
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L203fc0
	ldr	x8, [sp, #544]
	ldr	x20, [x8]
	fneg	d12, d13
L203eb0:
	mov	x21, #0
	adrp	x8, #2224128
	ldr	x23, [x8, #3712]  // sel setTransform:
	nop
	ldr	x24, [x8, #2728]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L203ecc:
	ldr	x8, [sp, #544]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L203ee4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L203ee4:
	ldr	x8, [sp, #536]
	ldr	x25, [x8, x21, lsl #3]
	adrp	x8, #2248704
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L203f98
	mov	x0, x25
	mov	x1, x19
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L203f98
	add	x8, sp, #480
	fmov	d0, xzr
	mov	v1.16b, v12.16b
	bl	imp_CGAffineTransformMakeTranslation
	ldp	q0, q1, [sp, #480]
	stp	q0, q1, [sp, #432]
	ldr	q0, [sp, #512]
	str	q0, [sp, #464]
	add	x2, sp, #432
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2269184
	ldr	x26, [x8, #4056]
	adrp	x8, #2248704
	ldr	x0, [x8, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x27
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x27
	bl	imp_objc_release
L203f98:
	add	x21, x21, #1
	cmp	x28, x21
	b.ne	L203ecc
	add	x2, sp, #528
	add	x3, sp, #1056
	mov	x0, x22
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L203eb0
L203fc0:
	mov	x0, x22
	bl	imp_objc_release
	fsub	d9, d9, d13
	ldr	x27, [sp, #56]
L203fd0:
	adrp	x8, #2224128
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #224]
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinY
	mov	v13.16b, v0.16b
	adrp	x8, #2224128
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #224]
	str	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #3560]  // sel firstObject
	str	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #368
	add	x3, sp, #912
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L204120
	ldr	x8, [sp, #384]
	ldr	x20, [x8]
	adrp	x21, #2224128
	mov	x24, #4630826316843712512
L204090:
	mov	x25, #0
	ldr	x22, [x21, #1464]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L2040a0:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L2040b8
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L2040b8:
	ldr	x8, [sp, #376]
	ldr	x23, [x8, x25, lsl #3]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x8, [sp, #112]
	cmp	x23, x8
	cset	w8, eq
	orr	w8, w8, w0
	tbnz	w8, #0, L2040f8
	mov	x0, x23
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	fmov	d0, x24
	fcmp	d3, d0
	b.gt	L204128
L2040f8:
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L2040a0
	add	x2, sp, #368
	add	x3, sp, #912
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L204090
L204120:
	mov	x21, x28
	b	L20413c
L204128:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
L20413c:
	fmov	d0, #-14.00000000
	fadd	d13, d13, d0
	fmov	d0, #-24.00000000
	fadd	d0, d12, d0
	str	d0, [sp, #168]
	fmov	d0, #28.00000000
	fadd	d14, d10, d0
	mov	x0, x19
	bl	imp_objc_release
	str	x21, [sp, #136]
	cbz	x21, L2041f8
	adrp	x8, #2224128
	ldr	x19, [x8, #160]  // sel frame
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v15.16b, v0.16b
	fmov	d0, #12.00000000
	mov	v1.16b, v13.16b
	ldr	d2, [sp, #168]
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinY
	fmov	d12, #6.00000000
	fadd	d1, d15, d12
	fcmp	d1, d0
	b.le	L2041f8
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fcmp	d8, d0
	b.le	L2041f8
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fadd	d0, d0, d12
	fsub	d1, d0, d13
	fsub	d14, d14, d1
	mov	v13.16b, v0.16b
L2041f8:
	ldp	x0, x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	fmov	d0, #12.00000000
	mov	v1.16b, v13.16b
	ldr	d2, [sp, #168]
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMaxY
	fmov	d1, #-4.00000000
	fadd	d1, d8, d1
	fcmp	d0, d1
	b.le	L20423c
	fmov	d2, #24.00000000
	fsub	d0, d1, d13
	fcmp	d0, d2
	b.le	L20423c
	mov	v14.16b, v0.16b
L20423c:
	ldr	x8, [sp, #112]
	cbnz	x8, L2042c8
	adrp	x8, #2244608
	ldr	x0, [x8, #2744]
	adrp	x8, #2220032
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	adrp	x8, #2224128
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	ldr	x0, [sp, #112]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2220032
	ldr	x1, [x8, #2984]  // sel layer
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #1867776
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2265088
	ldr	x1, [x8, #4048]
	ldr	x0, [sp, #224]
	ldr	x2, [sp, #112]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L2042c8:
	ldr	x0, [sp, #72]
	cbz	x0, L204300
	adrp	x8, #2224128
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #72]
	cbz	w0, L204300
	mov	x0, x8
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2224128
	ldr	x19, [x8, #1408]  // sel superview
	b	L20431c
L204300:
	ldr	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #2224128
	ldr	x19, [x8, #1408]  // sel superview
	cbz	x20, L204378
	mov	x26, x0
L20431c:
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	ldr	x8, [sp, #224]
	cmp	x21, x8
	b.eq	L204370
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x21
	cbnz	x21, L20431c
	b	L20437c
L204370:
	mov	w20, #0
	b	L204380
L204378:
	mov	x26, #0
L20437c:
	mov	w20, #1
L204380:
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #224]
	cmp	x0, x8
	b.eq	L2043dc
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2224128
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
	tbz	w20, #0, L204474
	adrp	x8, #2228224
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	ldr	x0, [sp, #224]
	ldr	x2, [sp, #112]
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L20448c
L2043dc:
	cbz	w20, L2043ec
	mov	x0, x19
	bl	imp_objc_release
	b	L20448c
L2043ec:
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2224128
	ldr	x24, [x8, #3840]  // sel indexOfObject:
	mov	x1, x24
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x23, x24
	b.ls	L20448c
	adrp	x8, #2224128
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	ldr	x0, [sp, #112]
	bl	imp_objc_msgSend
L204474:
	adrp	x8, #2228224
	ldr	x1, [x8, #3024]  // sel insertSubview:belowSubview:
	ldr	x0, [sp, #224]
	ldr	x2, [sp, #112]
	mov	x3, x26
	bl	imp_objc_msgSend
L20448c:
	adrp	x8, #2228224
	ldr	x1, [x8, #560]  // sel traitCollection
	ldr	x0, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	str	x0, [sp, #144]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #112]
	str	x1, [sp, #40]
	fmov	d0, #12.00000000
	mov	v1.16b, v13.16b
	ldr	d2, [sp, #168]
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #2220032
	ldr	x1, [x8, #2984]  // sel layer
	ldr	x0, [sp, #112]
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #24.00000000
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2244608
	ldr	x0, [x8, #2640]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	stp	xzr, xzr, [sp, #352]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #336]
	adrp	x8, #2224128
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #360
	add	x3, sp, #352
	add	x4, sp, #344
	add	x5, sp, #336
	str	x20, [sp, #120]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2244608
	ldr	x0, [x8, #2696]
	ldr	d0, [sp, #360]
	adrp	x10, #376832
	adrp	x11, #376832
	adrp	x8, #2224128
	ldr	x9, [sp, #144]
	cmp	x9, #1
	b.ne	L204618
	nop
	ldr	d2, #379436
	fmul	d0, d0, d2
	nop
	ldr	d1, #379432
	fadd	d0, d0, d1
	ldr	d3, [sp, #352]
	fmul	d3, d3, d2
	fadd	d1, d3, d1
	ldr	d3, [sp, #344]
	fmul	d2, d3, d2
	ldr	d3, [x11, #1864]
	fadd	d2, d2, d3
	ldr	x1, [x8, #1816]
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #112]
	str	x1, [sp, #48]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L204680
L204618:
	ldr	d2, [x10, #2968]
	fmul	d0, d0, d2
	nop
	ldr	d1, #378236
	fadd	d0, d0, d1
	ldr	d3, [sp, #352]
	fmul	d3, d3, d2
	fadd	d1, d3, d1
	ldr	d3, [sp, #344]
	fmul	d2, d3, d2
	nop
	ldr	d3, #378388
	fadd	d2, d2, d3
	ldr	x1, [x8, #1816]
	nop
	ldr	d3, #376884
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #112]
	str	x1, [sp, #48]
	mov	x2, x19
	bl	imp_objc_msgSend
L204680:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #112]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2244608
	ldr	x0, [x8, #2784]
	adrp	x8, #2220032
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	ldr	x22, [sp, #72]
	cbz	x22, L2046d8
	mov	w20, #0
	b	L2046fc
L2046d8:
	adrp	x8, #2244608
	ldr	x0, [x8, #3320]
	adrp	x8, #2224128
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w20, #1
L2046fc:
	str	x22, [sp, #768]
	ldr	x23, [sp, #88]
	cbz	x23, L204710
	mov	w21, #0
	b	L204734
L204710:
	adrp	x8, #2244608
	ldr	x0, [x8, #3320]
	adrp	x8, #2224128
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w21, #1
L204734:
	str	x23, [sp, #776]
	adrp	x8, #2244608
	ldr	x0, [x8, #2592]
	add	x2, sp, #768
	ldr	x1, [sp, #64]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	w21, L204768
	mov	x0, x23
	bl	imp_objc_release
L204768:
	cbz	w20, L204774
	mov	x0, x22
	bl	imp_objc_release
L204774:
	add	x2, sp, #272
	add	x3, sp, #784
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x26, [sp, #128]
	cbz	x0, L204848
	ldr	x8, [sp, #288]
	ldr	x20, [x8]
	adrp	x25, #2224128
	adrp	x28, #2220032
L2047a4:
	mov	x21, #0
	ldr	x22, [x25, #1552]
	ldr	x23, [x28, #3936]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L2047b8:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L2047d0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L2047d0:
	ldr	x8, [sp, #280]
	ldr	x24, [x8, x21, lsl #3]
	adrp	x8, #2244608
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L204820
	mov	x0, x24
	mov	x1, x22
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L204820
	mov	x0, x27
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
L204820:
	add	x21, x21, #1
	cmp	x26, x21
	b.ne	L2047b8
	add	x2, sp, #272
	add	x3, sp, #784
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L2047a4
L204848:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x19, [x8, #3520]  // sel count
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x26, [sp, #128]
	cbz	x0, L204b2c
	mov	w20, #0
	adrp	x8, #2224128
	ldr	x23, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x25, [x8, #1464]
	nop
	ldr	x9, [x8, #520]
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #192]
	adrp	x8, #2224128
	ldr	x8, [x8, #1536]  // sel backgroundColor
	str	x8, [sp, #184]
	adrp	x8, #2224128
	ldr	x8, [x8, #1800]  // sel getWhite:alpha:
	str	x8, [sp, #152]
	adrp	x8, #2224128
	ldr	x9, [x8, #1544]  // sel convertRect:toView:
	adrp	x8, #2220032
	ldr	x8, [x8, #3280]  // sel clearColor
	stp	x8, x9, [sp, #16]
	adrp	x8, #2220032
	nop
	ldr	d9, #376448
	nop
	ldr	d0, #377544
	str	d0, [sp, #64]
	nop
	ldr	d12, #377548
	ldr	x8, [x8, #2728]
	str	x8, [sp, #8]
L2048e8:
	mov	x0, x27
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L204b08
	mov	x0, x22
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #200]
	adrp	x2, #1970176  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w21, #0, L204b08
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	ldr	x1, [sp, #192]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stp	xzr, xzr, [sp, #256]
	mov	x0, x22
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x24, L204af8
	cbz	x0, L204af8
	add	x2, sp, #264
	add	x3, sp, #256
	mov	x0, x24
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	cbz	w0, L204af8
	ldr	d8, [sp, #256]
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d8, d9
	b.mi	L204b00
	ldr	d0, [sp, #264]
	ldr	d1, [sp, #64]
	fcmp	d0, d1
	cset	w8, mi
	fcmp	d0, d12
	cset	w9, gt
	ldr	x10, [sp, #144]
	cmp	x10, #1
	csel	w8, w9, w8, eq
	cmp	w8, #1
	b.ne	L204b00
	mov	x0, x22
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #24]
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	v8.16b, v3.16b
	fmov	d0, #12.00000000
	mov	v1.16b, v13.16b
	ldr	d2, [sp, #168]
	mov	v3.16b, v14.16b
	fmov	d4, #-2.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	v4.16b, v10.16b
	mov	v5.16b, v11.16b
	mov	v6.16b, v15.16b
	mov	v7.16b, v8.16b
	bl	imp_CGRectContainsRect
	cbz	w0, L204b00
	adrp	x8, #2244608
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	ldr	x1, [sp, #48]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2265088
	ldr	x21, [x8, #4064]
	adrp	x8, #2244608
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L204af8:
	mov	x0, x28
	bl	imp_objc_release
L204b00:
	mov	x0, x24
	bl	imp_objc_release
L204b08:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	w20, #398
	b.hi	L204b2c
	add	w20, w20, #1
	cbnz	x0, L2048e8
L204b2c:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2244608
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	tbz	w0, #0, L204df8
	adrp	x8, #2224128
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	ldr	x0, [sp, #88]
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	cbz	w0, L204df8
	adrp	x8, #2224128
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #224]
	fmov	d0, #12.00000000
	mov	v1.16b, v13.16b
	ldr	d2, [sp, #168]
	mov	v3.16b, v14.16b
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #4040]  // sel mask
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2224128
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2101248  // str "cld.chipsMask"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w23, #0, L204c24
	mov	x19, x22
	b	L204cf4
L204c24:
	adrp	x8, #2244608
	ldr	x0, [x8, #3496]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2101248  // str "cld.chipsMask"
	add	x2, x2, #896
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2244608
	ldr	x0, [x8, #2696]
	adrp	x8, #2220032
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1867776
	ldr	x8, [x8, #840]
	ldr	x2, [x8]
	adrp	x8, #2220032
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L204cf4:
	adrp	x8, #2224128
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v10.16b
	mov	v7.16b, v11.16b
	bl	imp_CGRectEqualToRect
	adrp	x20, #2228224
	cbz	w0, L204d68
	ldr	x22, [x20, #1080]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d12, d13
	b.eq	L204df0
L204d68:
	adrp	x21, #2244608
	ldr	x0, [x21, #2856]
	adrp	x8, #2224128
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2224128
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x20, #1080]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, #2856]
	adrp	x8, #2224128
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
L204df0:
	mov	x0, x19
	bl	imp_objc_release
L204df8:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
L204e1c:
	bl	imp_objc_release
L204e20:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x19, [sp, #96]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2101248  // str "ctaComponent"
	add	x1, x1, #640
	mov	x0, x19
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_2050fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x1, #2101248  // str "ctaComponent"
	add	x1, x1, #640
	ldr	x0, [sp, #96]
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #2101248  // str "containerView"
	add	x1, x1, #672
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2244608
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	w0, L204ef8
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
L204ef8:
	cbz	x19, L204f04
	mov	x0, x19
	bl	sub_20559c
L204f04:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
L204f20:
	bl	imp_objc_release
L204f24:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1867776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L205084
	add	sp, sp, #1488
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
L204f74:
	mov	v0.16b, v14.16b
	ldp	d3, d1, [sp, #216]
	mov	v2.16b, v12.16b
	bl	imp_CGRectGetMinX
	mov	v11.16b, v0.16b
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMaxX
L204f9c:
	fsub	d0, d11, d0
	cmp	x23, #1
	b.ne	L204fc0
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	ldr	d1, [sp, #208]
	fadd	d1, d12, d1
	fadd	d11, d1, d0
	b	L204fcc
L204fc0:
	ldr	d11, [sp, #208]
	fsub	d0, d8, d12
	str	d0, [sp, #208]
L204fcc:
	mov	v0.16b, v11.16b
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMaxX
	mov	v13.16b, v0.16b
	adrp	x8, #2220032
	ldr	x24, [x8, #3120]  // sel setFrame:
	mov	x0, x19
	mov	x1, x24
	ldp	d0, d3, [sp, #208]
	ldr	d1, [sp, #224]
	mov	v2.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fadd	d0, d8, d0
	fsub	d1, d8, d9
	fcmp	d13, d0
	fcsel	d0, d1, d11, gt
	mov	x0, x22
	mov	x1, x24
	ldr	d1, [sp, #232]
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #4468736
	ldr	w9, [x8, #3424]
	add	w10, w9, #1
	str	w10, [x8, #3424]
	cmp	w9, #1
	b.gt	L2030fc
	adrp	x8, #2240512
	ldr	x0, [x8, #2560]
	adrp	x8, #2035712  // str "right"
	add	x8, x8, #768
	adrp	x9, #2035712  // str "left"
	add	x9, x9, #800
	cmp	x23, #1
	csel	x8, x9, x8, eq
	adrp	x9, #2215936
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2097152  // str "profile look: avatar moved to the %@"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	b	L2030fc
L205084:
	bl	imp___stack_chk_fail
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
	b	L2050cc
L2050cc:
	cmp	w1, #1
	b.ne	L2050ec
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L204f24
L2050ec:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2050f4   
sub_2050f4:
	ldr	x0, [x0, #32]
	b	sub_202fb0

// @function 2050fc   
sub_2050fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2097152  // str "getView"
	add	x0, x0, #800
	bl	imp_NSSelectorFromString
	cbz	x19, L20519c
	mov	x20, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L20519c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L205158:
	adrp	x8, #2240512
	ldr	x0, [x8, #2744]
	adrp	x8, #2215936
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L2051a0
L20519c:
	mov	x21, #0
L2051a0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L2051d4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L205158
L2051d4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2051dc   
sub_2051dc:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #1863680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L20544c
	adrp	x8, #2215936
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L20544c
	adrp	x8, #2240512
	ldr	x0, [x8, #2584]
	adrp	x8, #2215936
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L205284
	adrp	x8, #2215936
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L2054e8
L205284:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, L2052b4
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	L2052c0
L2052b4:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
L2052c0:
	mov	x23, x0
	cbz	x0, L205328
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L20544c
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
L205304:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L205458
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L205454
	add	x8, x8, #1
	b	L205304
L205328:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L20544c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2215936
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1961984  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #2240512
	ldr	x0, [x8, #2592]
	adrp	x8, #2215936
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2215936
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L205444
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #2220032
L2053c8:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L2053d8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L2053f0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L2053f0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, L205470
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L2053d8
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2220032
	cbnz	x0, L2053c8
L205444:
	mov	x0, x22
	bl	imp_objc_release
L20544c:
	mov	x21, #0
	b	L2054f0
L205454:
	cbz	x12, L205460
L205458:
	cmp	w11, #35
	b.ne	L2054a4
L205460:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L2054e4
L205470:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L20553c
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L20553c
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L205540
L2054a4:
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
	b.eq	L20544c
	adrp	x8, #2220032
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L2054e4:
	mov	x29, x29
L2054e8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L2054f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1863680
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20554c
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L20553c:
	mov	x21, #0
L205540:
	mov	x0, x22
	bl	imp_objc_release
	b	L2054f0
L20554c:
	bl	imp___stack_chk_fail
	b	L205578
	b	L205578
	b	L205578
	b	L205578
	b	L205578
	b	L205578
	b	L205578
	b	L205578
	b	L205578
	b	L205578
L205578:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L205594
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L20544c
L205594:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20559c   
sub_20559c:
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
	sub	sp, sp, #752
	adrp	x8, #1863680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L2061b8
	adrp	x19, #2240512
	ldr	x0, [x19, #2784]
	adrp	x8, #2215936
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	ldr	x0, [x19, #2784]
	adrp	x8, #2220032
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x25, #2215936
	ldr	x24, [x25, #3520]  // sel count
	str	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x9, #2220032
	adrp	x10, #2215936
	cbz	x0, L2057e4
	mov	w28, #0
	adrp	x8, #2215936
	ldr	x19, [x8, #3560]  // sel firstObject
	adrp	x8, #2220032
	ldr	x20, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x21, [x8, #1464]
	nop
	ldr	x22, [x8, #1472]
	ldr	x23, [x10, #3008]
	adrp	x8, #2215936
	ldr	x10, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x10, [sp, #224]
	adrp	x8, #2215936
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #216]
	ldr	x10, [x9, #1304]
	adrp	x8, #2220032
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	stp	x8, x10, [sp, #240]
	nop
	ldr	d10, #372664
	fmov	d11, #26.00000000
	ldr	x24, [x25, #3520]
L2056c4:
	ldr	x26, [sp, #24]
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2057c0
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L2057c0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x25, x27
	b.eq	L205790
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #2240512
	ldr	x0, [x8, #3056]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fcmp	d9, d0
	b.lt	L205790
	mov	x8, #4632796641680687104
	fmov	d0, x8
	fcmp	d8, d0
	b.hi	L205790
	fcmp	d8, d11
	b.lt	L205790
	cbz	w0, L205790
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #216]
	mov	x2, x25
	bl	imp_objc_msgSend
	b	L2057c0
L205790:
	mov	x0, x25
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #240]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L2057c0:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w28, #198
	b.hi	L2057e4
	add	w28, w28, #1
	cbnz	x0, L2056c4
L2057e4:
	ldr	x21, [sp, #16]
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L2061a8
	str	x27, [sp, #8]
	adrp	x8, #2220032
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #1949696
	add	x2, x2, #4080
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2240512
	ldr	x0, [x8, #2568]
	adrp	x8, #2215936
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1957888  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	str	w0, [sp, #204]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2240512
	ldr	x0, [x8, #2640]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2215936
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	add	x3, sp, #480
	str	x0, [sp, #144]
	str	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #208]
	cbz	x0, L206194
	adrp	x8, #1863680
	ldr	x8, [x8, #840]
	mov	w10, #1
	ldr	x9, [sp, #272]
	ldr	x9, [x9]
	stp	x10, x9, [sp, #184]
	ldr	x9, [x8]
	fmov	d9, #2.00000000
	nop
	ldr	d10, #373404
	nop
	ldr	d11, #373588
	nop
	ldr	d12, #373492
	fmov	d13, #0.50000000
	mov	x23, x9
	str	x9, [sp, #176]
L205914:
	mov	x19, #0
	adrp	x8, #2220032
	ldr	x8, [x8, #1536]  // sel backgroundColor
	str	x8, [sp, #248]
	adrp	x8, #2215936
	ldr	x9, [x8, #3136]  // sel CGColor
	adrp	x8, #2220032
	ldr	x8, [x8, #1304]  // sel subviews
	stp	x9, x8, [sp, #152]
	adrp	x8, #2220032
	ldr	x8, [x8, #456]  // sel objectForKeyedSubscript:
	str	x8, [sp, #216]
	adrp	x8, #2220032
	ldr	x9, [x8, #3832]  // sel null
	adrp	x8, #2215936
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	stp	x9, x8, [sp, #80]
	adrp	x8, #2220032
	ldr	x9, [x8, #648]  // sel doubleValue
	adrp	x8, #2215936
	ldr	x24, [x8, #2984]  // sel layer
	nop
	ldr	x25, [x8, #2992]
	nop
	ldr	x10, [x8, #3008]
	nop
	ldr	x8, [x8, #4024]
	stp	x8, x10, [sp, #128]
	adrp	x8, #2220032
	ldr	x8, [x8, #904]  // sel isEqual:
	str	x8, [sp, #96]
	adrp	x8, #2215936
	ldr	x8, [x8, #2728]  // sel numberWithBool:
	stp	x8, x9, [sp, #64]
	adrp	x8, #2215936
	ldr	x9, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	adrp	x8, #2224128
	ldr	x8, [x8, #1080]  // sel cornerRadius
	stp	x8, x9, [sp, #48]
	adrp	x8, #2215936
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	str	x8, [sp, #40]
	adrp	x8, #2220032
	ldr	x9, [x8, #856]  // sel boolValue
	adrp	x8, #2215936
	ldr	x21, [x8, #3000]  // sel setCornerCurve:
	str	x24, [sp, #224]
	str	x25, [sp, #168]
	stp	x21, x9, [sp, #112]
L2059d8:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #192]
	cmp	x8, x9
	b.eq	L2059f4
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
L2059f4:
	ldr	x8, [sp, #264]
	str	x19, [sp, #232]
	ldr	x0, [x8, x19, lsl #3]
	bl	imp_objc_retain
	mov	x28, x0
	ldr	x19, [sp, #248]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L205a84
	mov	x25, x23
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d8, d10
	b.le	L205a8c
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x23, #2015232  // str "c"
	add	x23, x23, #4032
	b	L205c28
L205a84:
	mov	x0, x20
	bl	imp_objc_release
L205a8c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	mov	x0, x28
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #320
	add	x3, sp, #608
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L205bf4
	ldr	x8, [sp, #336]
	ldr	x23, [x8]
L205ad0:
	mov	x25, #0
	adrp	x8, #2215936
	ldr	x22, [x8, #3008]  // sel bounds
	nop
	ldr	x26, [x8, #3136]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L205aec:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L205b04
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L205b04:
	ldr	x8, [sp, #328]
	ldr	x27, [x8, x25, lsl #3]
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	fabd	d0, d8, d2
	fcmp	d0, d9
	b.gt	L205bcc
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	fabd	d0, d8, d3
	fcmp	d0, d9
	b.gt	L205bcc
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L205bc4
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	mov	v8.16b, v0.16b
	mov	x0, x19
	ldr	x19, [sp, #248]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d8, d10
	b.le	L205bcc
	b	L205c04
L205bc4:
	mov	x0, x24
	bl	imp_objc_release
L205bcc:
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	L205aec
	add	x2, sp, #320
	add	x3, sp, #608
	mov	x0, x20
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L205ad0
L205bf4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x22, #0
	b	L205c18
L205c04:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
L205c18:
	ldr	x25, [sp, #176]
	adrp	x23, #2015232  // str "c"
	add	x23, x23, #4032
	ldr	x24, [sp, #224]
L205c28:
	mov	x0, x28
	bl	imp_objc_release
	cmp	x22, #0
	csel	x0, x28, x22, eq
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x1, [x8, #4072]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	w8, [sp, #204]
	tbz	w8, #0, L205da0
	mov	x0, x28
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #184]
	tst	w8, #0x1
	fcsel	d0, d12, d11, ne
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x20, L205e28
	ldr	x19, [sp, #216]
	cbz	x22, L206008
	mov	x0, x22
	ldr	x1, [sp, #96]
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L206008
	mov	x0, x22
	bl	sub_2062c4
	tbnz	w0, #0, L206008
	str	x22, [sp, #408]
	adrp	x2, #2019328  // str "r"
	add	x2, x2, #800
	stp	x23, x2, [sp, #384]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #416]
	adrp	x8, #1961984  // str "n"
	add	x8, x8, #2944
	str	x8, [sp, #400]
	adrp	x8, #2240512
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #64]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #424]
	adrp	x8, #2240512
	ldr	x0, [x8, #2584]
	add	x2, sp, #408
	add	x3, sp, #384
	ldr	x1, [sp, #56]
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #216]
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x1, [x8, #4072]
	mov	x0, x28
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x20, x24
	b	L206008
L205da0:
	cbz	x20, L205e50
	mov	x0, x20
	ldr	x19, [sp, #216]
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2240512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x22, x0
	b.eq	L205e58
	mov	x2, x23
	mov	x23, x25
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #88]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x19, [sp, #216]
	bl	imp_objc_release
	b	L205e6c
L205e28:
	mov	x0, x22
	bl	sub_2062c4
	cmp	x22, #0
	cset	w8, eq
	orr	w20, w8, w0
	str	x23, [sp, #432]
	cbz	x22, L205ef8
	mov	w21, #0
	mov	x8, x22
	b	L205f1c
L205e50:
	mov	x23, x25
	b	L206150
L205e58:
	mov	x23, x25
	mov	x0, x27
	ldr	x1, [sp, #88]
	mov	x2, #0
	bl	imp_objc_msgSend
L205e6c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x19
	adrp	x2, #2019328  // str "r"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #168]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2260992
	ldr	x1, [x8, #4072]
	mov	x0, x28
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L206150
L205ef8:
	adrp	x8, #2240512
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w21, #1
	str	x0, [sp, #32]
	mov	x8, x0
L205f1c:
	str	x8, [sp, #456]
	adrp	x8, #2019328  // str "r"
	add	x8, x8, #800
	str	x8, [sp, #440]
	adrp	x23, #2240512
	ldr	x19, [x23, #2576]
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #464]
	adrp	x8, #1961984  // str "n"
	add	x8, x8, #2944
	str	x8, [sp, #448]
	ldr	x0, [x23, #2576]
	ldr	x1, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #472]
	adrp	x8, #2240512
	ldr	x0, [x8, #2584]
	add	x2, sp, #456
	add	x3, sp, #432
	ldr	x1, [sp, #56]
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	w21, L205fe8
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L205fe8:
	adrp	x8, #2260992
	ldr	x1, [x8, #4072]
	mov	x0, x28
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x25, [sp, #176]
	ldr	x19, [sp, #216]
L206008:
	mov	x0, x20
	mov	x1, x19
	adrp	x2, #1957888  // str "n"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	w0, L206068
	mov	x0, x22
	ldr	x1, [sp, #96]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w19, #0, L206070
	mov	x0, x27
	ldr	x1, [sp, #88]
	mov	x2, x26
	bl	imp_objc_msgSend
	b	L206070
L206068:
	mov	x0, x24
	bl	imp_objc_release
L206070:
	mov	x0, x28
	ldr	x24, [sp, #224]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x21, [sp, #112]
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmul	d8, d8, d13
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x23, x25
	ldr	x25, [sp, #168]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cmp	x27, x28
	b.eq	L20613c
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L20613c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	str	xzr, [sp, #184]
L206150:
	ldr	x19, [sp, #232]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #208]
	cmp	x19, x8
	b.lo	L2059d8
	add	x2, sp, #256
	add	x3, sp, #480
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #208]
	cbnz	x0, L205914
L206194:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldp	x27, x21, [sp, #8]
L2061a8:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2061b8:
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #1859584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L206204
	add	sp, sp, #752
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
L206204:
	bl	imp___stack_chk_fail

// @function 206208   
sub_206208:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #2211840
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2215936
	ldr	x24, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d9
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret

// @function 2062c4   
sub_2062c4:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L20636c
	stur	xzr, [x29, #-24]
	stp	xzr, xzr, [sp, #24]
	str	xzr, [sp, #16]
	adrp	x8, #2211840
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	sub	x2, x29, #24
	add	x3, sp, #32
	add	x4, sp, #24
	add	x5, sp, #16
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L206328
	ldr	d0, [sp, #32]
	nop
	ldr	d1, #369688
	fcmp	d0, d1
	cset	w8, mi
	b	L206350
L206328:
	str	xzr, [sp, #8]
	adrp	x8, #2215936
	ldr	x1, [x8, #1800]  // sel getWhite:alpha:
	add	x2, sp, #8
	add	x3, sp, #16
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L20636c
	str	xzr, [sp, #32]
	mov	w8, #1
L206350:
	ldr	d0, [sp, #16]
	nop
	ldr	d1, #370744
	fcmp	d0, d1
	cset	w9, gt
	and	w20, w9, w8
	b	L206370
L20636c:
	mov	w20, #0
L206370:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 20638c   
sub_20638c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x1, x0
	sub	x0, x29, #24
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1859584
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #369268
	str	d0, [sp, #8]
	adr	x8, #92
	nop
	adrp	x9, #1859584
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	sub	x1, x29, #24
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #1859584
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x19
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 206430   
sub_206430:
	sub	sp, sp, #432
	stp	d11, d10, [sp, #304]
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	adrp	x8, #1859584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L206d88
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2220032
	ldr	x23, [x8, #2416]  // sel isViewLoaded
	str	x0, [sp, #88]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L206d74
	adrp	x8, #2211840
	ldr	x24, [x8, #3176]  // sel view
	ldr	x0, [sp, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2215936
	ldr	x19, [x8, #1280]  // sel window
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L206d74
	ldr	x0, [sp, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2093056  // str "TTKProfileHeaderTopContainerView"
	add	x0, x0, #992
	bl	imp_NSClassFromString
	mov	x20, x0
	cbz	x0, L2066f4
	adrp	x25, #2236416
	ldr	x0, [x25, #2784]
	adrp	x8, #2215936
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	stp	x21, x24, [sp, #48]
	stp	x23, x19, [sp, #64]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w19, #0
	adrp	x8, #2211840
	ldr	x21, [x8, #3520]  // sel count
	nop
	ldr	x23, [x8, #3920]
	nop
	ldr	x26, [x8, #2776]
	adrp	x27, #2211840
	stp	x23, x21, [sp, #24]
L206570:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L2066b8
	ldr	x0, [x25, #2784]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w19, [sp, #80]
	mov	x22, x25
	cbz	x0, L206690
	ldr	x8, [sp, #112]
	ldr	x28, [x8]
	str	x26, [sp, #40]
L2065dc:
	mov	x23, #0
	ldr	x27, [x27, #2936]
	adrp	x8, #2215936
	ldr	x25, [x8, #1304]  // sel subviews
	nop
	ldr	x26, [x8, #1504]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L2065fc:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L206614
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L206614:
	ldr	x8, [sp, #104]
	ldr	x21, [x8, x23, lsl #3]
	mov	x0, x21
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2066c0
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x19, x23
	b.ne	L2065fc
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x24
	ldr	x26, [sp, #40]
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x27, #2211840
	cbnz	x0, L2065dc
L206690:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	w19, [sp, #80]
	add	w19, w19, #1
	cmp	w19, #9
	adrp	x25, #2236416
	ldp	x23, x21, [sp, #24]
	b.ne	L206570
L2066b8:
	mov	x20, #0
	b	L2066e0
L2066c0:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x24
L2066e0:
	ldr	x19, [sp, #72]
	mov	x0, x22
	bl	imp_objc_release
	ldp	x24, x23, [sp, #56]
	ldr	x21, [sp, #48]
L2066f4:
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L206d6c
	adrp	x8, #2215936
	ldr	x27, [x8, #1464]  // sel isHidden
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L206d6c
	ldr	x0, [sp, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2211840
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	ldr	x0, [sp, #80]
	mov	x1, x22
	bl	imp_objc_msgSend
	nop
	ldr	d0, #368404
	fmul	d0, d3, d0
	fcmp	d8, d0
	b.gt	L206d64
	adrp	x1, #2093056  // str "currentViewController"
	add	x1, x1, #1024
	mov	x0, x20
	bl	sub_2051dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	adrp	x8, #2236416
	ldr	x0, [x8, #3104]
	adrp	x8, #2211840
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #64]
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L206d5c
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	str	x0, [sp, #8]
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L206d4c
	adrp	x8, #2236416
	ldr	x21, [x8, #2784]
	ldr	x0, [sp, #8]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2211840
	ldr	x23, [x8, #3520]  // sel count
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L206d44
	stp	x22, xzr, [sp, #32]
	str	x19, [sp, #72]
	mov	w22, #0
	adrp	x8, #2211840
	ldr	x21, [x8, #3560]  // sel firstObject
	adrp	x8, #2215936
	ldr	x28, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x9, [x8, #1304]
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #16]
	adrp	x19, #2236416
	nop
	ldr	d9, #368292
L206888:
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L206924
	ldr	x0, [x19, #2688]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L2068f4
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	fcmp	d3, d9
	b.ge	L20694c
L2068f4:
	mov	x0, x25
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	ldr	x1, [sp, #16]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L206924:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w22, #118
	b.hi	L206998
	add	w22, w22, #1
	cbnz	x0, L206888
	b	L206998
L20694c:
	ldr	x8, [sp, #40]
	cbz	x8, L206978
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	ldp	x1, x0, [sp, #32]
	bl	imp_objc_msgSend
	fcmp	d8, d3
	b.le	L206924
	b	L20697c
L206978:
	str	xzr, [sp, #40]
L20697c:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	str	x24, [sp, #40]
	b	L206924
L206998:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	cbz	x0, L206d58
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #32]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L206f54
	mov	x21, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x20
	ldr	x2, [sp, #40]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	tbnz	w22, #0, L206d58
	adrp	x23, #2256896
	ldr	x1, [x23, #4080]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2215936
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2019328  // str "off"
	add	x2, x2, #3296
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L206f4c
	adrp	x8, #2228224
	ldr	x1, [x8, #1808]  // sel isDragging
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L206f4c
	adrp	x8, #2228224
	ldr	x1, [x8, #1816]  // sel isDecelerating
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L206f4c
	adrp	x8, #2228224
	ldr	x1, [x8, #712]  // sel isTracking
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L206f4c
	adrp	x8, #2215936
	ldr	x26, [x8, #3360]  // sel adjustedContentInset
	ldr	x0, [sp, #40]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2215936
	ldr	x27, [x8, #232]  // sel contentOffset
	ldr	x0, [sp, #40]
	mov	x1, x27
	bl	imp_objc_msgSend
	fadd	d0, d8, d1
	fabs	d0, d0
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.gt	L206f4c
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2215936
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v8.16b, v0.16b
	adrp	x8, #2215936
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	adrp	x8, #1859584
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	ldr	x0, [sp, #40]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v1.16b
	cbnz	x24, L206b4c
	adrp	x8, #2236416
	ldr	x0, [x8, #2912]
	adrp	x8, #2215936
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x23, #4080]
	ldr	x0, [sp, #40]
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L206b4c:
	adrp	x2, #2093056  // str "added"
	add	x2, x2, #1056
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2215936
	ldr	x22, [x8, #648]  // sel doubleValue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x2, #2093056  // str "tries"
	add	x2, x2, #1088
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x2, #2093056  // str "before"
	add	x2, x2, #1120
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	fsub	d8, d8, d10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d10, #12.00000000
	fcmp	d8, d10
	b.le	L206dc8
	cbz	x23, L206dc8
	adrp	x2, #2093056  // str "before"
	add	x2, x2, #1120
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d1, #-2.00000000
	fadd	d11, d0, d1
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d8, d11
	b.lt	L206dd0
	adrp	x8, #2220032
	ldr	x1, [x8, #3048]  // sel contentInset
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	fsub	d0, d0, d9
	adrp	x8, #2220032
	ldr	x1, [x8, #1520]  // sel setContentInset:
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	ldr	x0, [sp, #40]
	mov	x1, x26
	bl	imp_objc_msgSend
	fneg	d1, d0
	adrp	x8, #2215936
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	ldr	x0, [sp, #40]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x19, #2236416
	ldr	x0, [x19, #2576]
	adrp	x8, #2211840
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2215936
	ldr	x21, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2019328  // str "off"
	add	x3, x3, #3296
	mov	x0, x24
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	adrp	x8, #2211840
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2093056  // str "added"
	add	x3, x3, #1056
	mov	x0, x24
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2236416
	ldr	x0, [x8, #2560]
	adrp	x8, #2211840
	ldr	x1, [x8, #2712]  // sel log:
	str	d8, [sp]
	adrp	x2, #2093056  // str "profile grid: raising the inset did not help (%.0f pt), taken back"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	b	L206f4c
L206d44:
	mov	x0, x26
	bl	imp_objc_release
L206d4c:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, #0
L206d58:
	bl	imp_objc_release
L206d5c:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L206d64:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L206d6c:
	mov	x0, x20
	bl	imp_objc_release
L206d74:
	ldr	x19, [sp, #88]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L206d88:
	ldur	x8, [x29, #-128]
	adrp	x9, #1859584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L206f5c
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	ldp	d11, d10, [sp, #304]
	add	sp, sp, #432
	ret
L206dc8:
	mov	x0, x23
	bl	imp_objc_release
L206dd0:
	adrp	x8, #2215936
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2093056  // str "before"
	add	x2, x2, #1120
	mov	x0, x24
	bl	imp_objc_msgSend
	fcmp	d8, d10
	b.ls	L206f4c
	nop
	ldr	d0, #369276
	fcmp	d8, d0
	b.gt	L206f4c
	cmp	x21, #3
	b.gt	L206f4c
	adrp	x8, #2220032
	ldr	x1, [x8, #3048]  // sel contentInset
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	fadd	d0, d8, d0
	adrp	x8, #2220032
	ldr	x1, [x8, #1520]  // sel setContentInset:
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	ldr	x0, [sp, #40]
	mov	x1, x26
	bl	imp_objc_msgSend
	fneg	d1, d0
	adrp	x8, #2215936
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	ldr	x0, [sp, #40]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x19, #2236416
	ldr	x0, [x19, #2576]
	fadd	d0, d8, d9
	adrp	x8, #2211840
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2215936
	ldr	x23, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2093056  // str "added"
	add	x3, x3, #1056
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	add	x2, x21, #1
	adrp	x8, #2215936
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #2093056  // str "tries"
	add	x3, x3, #1088
	mov	x0, x24
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x3, #2093056  // str "before"
	add	x3, x3, #1120
	mov	x0, x24
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2236416
	ldr	x0, [x8, #2560]
	adrp	x8, #2211840
	ldr	x1, [x8, #2712]  // sel log:
	str	d8, [sp]
	adrp	x2, #2093056  // str "profile grid: the first row was %.0f pt under the header, inset raised"
	add	x2, x2, #1184
	bl	imp_objc_msgSend
L206f4c:
	mov	x0, x24
	bl	imp_objc_release
L206f54:
	ldr	x0, [sp, #40]
	b	L206d58
L206f5c:
	bl	imp___stack_chk_fail
	b	L206f70
	b	L206f70
	b	L206f70
	b	L206f70
L206f70:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L206d88

// @function 206f7c   
sub_206f7c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2236416
	ldr	x0, [x8, #2568]
	adrp	x8, #2211840
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2236416
	ldr	x0, [x8, #2576]
	adrp	x8, #2215936
	ldr	x1, [x8, #880]  // sel numberWithLongLong:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #1953792  // str "offline.count"
	add	x3, x3, #2496
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2088960  // str "AWEOfflineVideoConfigUtils"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2088960  // str "setShouldDownloadCount:"
	add	x0, x0, #1248
	bl	imp_NSSelectorFromString
	cbz	x19, L207050
	mov	x21, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L207050
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
L207050:
	adrp	x8, #2232320
	ldr	x0, [x8, #2560]
	adrp	x8, #2207744
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #2088960  // str "offline: target %lld videos"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 20723c   
sub_20723c:
	ldr	x0, [x0, #32]
	adrp	x8, #2211840
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 207250   
sub_207250:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2207744
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4460544
	ldr	x0, [x8, #3440]
	ldr	x9, [x19, #32]
	cmp	x0, x9
	b.eq	L207294
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L207294:
	str	xzr, [x8, #3440]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2072a4   
sub_2072a4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #4460544
	ldrb	w8, [x8, #3432]
	cmp	w8, #1
	b.ne	L2072e8
	adrp	x8, #4460544
	mov	w9, #1
	strb	w9, [x8, #3433]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L2072e8:
	adrp	x8, #2232320
	ldr	x20, [x8, #2728]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #2088960  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0432\u0441\u0435 \u0440\u0435\u043f\u043e\u0441\u0442\u044b?"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2088960  // str "\u041c\u043e\u0434 \u0443\u0434\u0430\u043b\u0438\u0442 \u0432\u0441\u0435 \u0442\u0432\u043e\u0438 \u0440\u0435\u043f\u043e\u0441\u0442\u044b \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 TikTok, \u043f\u0430\u0447\u043a\u0430\u043c\u0438. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0438\u0445 \u043d\u0435\u043b\u044c\u0437\u044f."
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #1961984  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #1961984  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #2904]  // sel showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm:
	adrp	x7, #1945600
	add	x7, x7, #16
	mov	x0, x20
	mov	x2, x21
	mov	x3, x19
	mov	x4, x22
	mov	x5, x23
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 2073bc   
sub_2073bc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1855488
	ldr	x1, [x1, #808]
	adrp	x2, #1945600
	add	x2, x2, #48
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 2073ec   
sub_2073ec:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #880
	adrp	x8, #1855488
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #4460544
	mov	w9, #1
	strb	w9, [x8, #3432]
	nop
	strb	wzr, [x8, #3433]
	nop
	strb	wzr, [x8, #3448]
	nop
	str	xzr, [x8, #3456]
	nop
	str	xzr, [x8, #3464]
	nop
	str	xzr, [x8, #3472]
	nop
	str	xzr, [x8, #3480]
	nop
	str	xzr, [x8, #3488]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #464]
	adrp	x8, #2232320
	ldr	x0, [x8, #2992]
	adrp	x8, #2211840
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2207744
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #432
	sub	x3, x29, #256
	mov	x0, x20
	str	x1, [sp, #248]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20870c
	str	xzr, [sp, #256]
	ldr	x8, [sp, #448]
	ldr	x19, [x8]
	adrp	x9, #2207744
	adrp	x10, #2207744
	adrp	x8, #2211840
	adrp	x28, #2232320
L2074f4:
	mov	x25, #0
	ldr	x22, [x9, #2928]
	ldr	x21, [x10, #2936]
	mov	x27, x8
	ldr	x23, [x8, #1520]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L207510:
	ldr	x8, [sp, #448]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L207528
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L207528:
	ldr	x8, [sp, #440]
	ldr	x24, [x8, x25, lsl #3]
	ldr	x0, [x28, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L207578
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x24, [sp, #256]
	cbz	x0, L2075b0
L207578:
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L207510
	add	x2, sp, #432
	sub	x3, x29, #256
	mov	x0, x20
	ldr	x1, [sp, #248]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2207744
	adrp	x10, #2207744
	mov	x8, x27
	cbnz	x0, L2074f4
	b	L2075b4
L2075b0:
	str	x24, [sp, #256]
L2075b4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #256]
	cbz	x19, L208714
	adrp	x8, #2236416
	ldr	x0, [x8, #912]
	bl	imp_objc_alloc
	adrp	x8, #2215936
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #1855488
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	fmov	d8, #20.00000000
	fadd	d0, d0, d8
	adrp	x8, #2215936
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x8, #2232320
	ldr	x0, [x8, #3104]
	adrp	x8, #2207744
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2232320
	ldr	x0, [x8, #2696]
	mov	x19, x8
	adrp	x8, #2211840
	ldr	x23, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #365916
	nop
	ldr	d1, #367116
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #3176]  // sel view
	str	x1, [sp, #200]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #312]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2215936
	ldr	x1, [x8, #400]  // sel setRootViewController:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #1855488
	ldr	x8, [x8, #768]
	str	x8, [sp, #392]
	nop
	ldr	d0, #364420
	str	d0, [sp, #400]
	adr	x8, #16228
	nop
	adrp	x9, #1945600
	add	x9, x9, #80
	stp	x8, x9, [sp, #408]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #424]
	adrp	x8, #1855488
	ldr	x8, [x8, #496]
	ldr	d9, [x8]
	ldr	x0, [x19, #2696]
	mov	x24, x19
	adrp	x8, #2211840
	ldr	x1, [x8, #104]  // sel whiteColor
	str	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x0, sp, #392
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x1, x20
	bl	sub_20b628
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #240]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2088960  // str "\u0423\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u0440\u0435\u043f\u043e\u0441\u0442\u043e\u0432"
	add	x0, x0, #1472
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x28, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1855488
	ldr	x8, [x8, #504]
	ldr	d8, [x8]
	adrp	x8, #2232320
	ldr	x0, [x8, #2640]
	adrp	x8, #2207744
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #408]
	mov	x9, #4634204016564240384
	fmov	d0, x9
	add	x0, sp, #392
	mov	v1.16b, v8.16b
	mov	x1, x21
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2228224
	ldr	x1, [x8, #3808]  // sel setCount:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2207744
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #192]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2039808  // str "0"
	add	x2, x2, #1024
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1855488
	ldr	x8, [x8, #520]
	ldr	d9, [x8]
	mov	x19, x24
	ldr	x0, [x24, #2696]
	fmov	d10, #0.75000000
	fmov	d8, #1.00000000
	mov	x1, x23
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #408]
	fmov	d11, #15.00000000
	add	x0, sp, #392
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #232]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2088960  // str "\u0443\u0434\u0430\u043b\u0435\u043d\u043e"
	add	x0, x0, #1504
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1855488
	ldr	x8, [x8, #528]
	ldr	d9, [x8]
	ldr	x0, [x24, #2696]
	mov	x1, x23
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #408]
	add	x0, sp, #392
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2224128
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2088960  // str "\u041d\u0430\u0447\u0438\u043d\u0430\u044e\u2026"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2220032
	ldr	x24, [x8, #1872]  // sel status
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1855488
	ldr	x8, [x8, #536]
	ldr	d9, [x8]
	ldr	x0, [x19, #2696]
	adrp	x8, #2228224
	ldr	x1, [x8, #1496]  // sel systemOrangeColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #408]
	fmov	d0, #14.00000000
	add	x0, sp, #392
	mov	v1.16b, v9.16b
	mov	x1, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2088960  // str "\u041d\u0435 \u0432\u044b\u0445\u043e\u0434\u0438\u0442\u0435 \u0438\u0437 \u044d\u0442\u043e\u0433\u043e \u043e\u043a\u043d\u0430, \u0438\u043d\u0430\u0447\u0435 \u0432\u0441\u0451 \u043f\u0440\u0438\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0441\u044f"
	add	x0, x0, #1568
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2232320
	ldr	x0, [x8, #2848]
	adrp	x8, #2211840
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2232320
	ldr	x1, [x8, #1016]  // sel setStop:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2228224
	ldr	x28, [x8, #2616]  // sel stop
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2088960  // str "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2232320
	ldr	x0, [x8, #3112]
	adrp	x8, #2211840
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #17.00000000
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #64]  // sel titleLabel
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #2232320
	ldr	x0, [x26, #2696]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2211840
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x26, #2696]
	nop
	ldr	d1, #364472
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #312]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #26.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2236416
	ldr	x0, [x8, #920]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2232320
	ldr	x3, [x8, #1024]  // sel stopTapped
	adrp	x8, #2211840
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	ldr	x22, [sp, #200]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	str	x28, [sp, #184]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	str	x27, [sp, #216]
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #3320]  // sel safeAreaLayoutGuide
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2232320
	ldr	x0, [x8, #2784]
	adrp	x8, #2207744
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	ldr	x8, [sp, #240]
	str	x8, [sp, #568]
	mov	x0, x25
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #576]
	ldr	x8, [sp, #232]
	str	x8, [sp, #584]
	str	x25, [sp, #224]
	mov	x0, x25
	str	x24, [sp, #176]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #592]
	str	x19, [sp, #208]
	str	x19, [sp, #600]
	adrp	x8, #2232320
	ldr	x0, [x8, #2592]
	adrp	x8, #2207744
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #568
	str	x1, [sp, #168]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x2, sp, #320
	add	x3, sp, #608
	str	x19, [sp, #264]
	mov	x0, x19
	ldr	x1, [sp, #248]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #304]
	cbz	x0, L207fe8
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	str	x8, [sp, #272]
	fmov	d8, #28.00000000
	fmov	d9, #-28.00000000
	ldp	x24, x26, [sp, #280]
L207e6c:
	mov	x23, #0
	adrp	x8, #2207744
	ldr	x8, [x8, #3344]  // sel leadingAnchor
	str	x8, [sp, #296]
	adrp	x8, #2207744
	ldr	x8, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	str	x8, [sp, #312]
	adrp	x8, #2207744
	ldr	x28, [x8, #3936]  // sel addObject:
	nop
	ldr	x20, [x8, #3360]
L207e98:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	ldr	x9, [sp, #272]
	cmp	x8, x9
	b.eq	L207eb4
	ldr	x0, [sp, #264]
	bl	imp_objc_enumerationMutation
L207eb4:
	ldr	x8, [sp, #328]
	ldr	x25, [x8, x23, lsl #3]
	mov	x0, x25
	ldr	x21, [sp, #296]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	ldr	x21, [sp, #312]
	mov	x1, x21
	mov	x2, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x8, [sp, #304]
	cmp	x23, x8
	b.lo	L207e98
	add	x2, sp, #320
	add	x3, sp, #608
	ldr	x0, [sp, #264]
	ldr	x1, [sp, #248]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #304]
	cbnz	x0, L207e6c
	b	L207ff4
L207fe8:
	adrp	x8, #2207744
	ldr	x8, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	str	x8, [sp, #312]
L207ff4:
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x26, [sp, #224]
	mov	x0, x26
	ldr	x20, [sp, #192]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]
	adrp	x8, #2203648
	ldr	x19, [x8, #3408]  // sel centerYAnchor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #272]
	ldr	x0, [sp, #216]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #264]
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	mov	x0, x21
	ldr	x23, [sp, #312]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	str	x0, [sp, #496]
	adrp	x8, #2203648
	ldr	x25, [x8, #3352]  // sel bottomAnchor
	ldr	x0, [sp, #240]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #160]
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	adrp	x8, #2203648
	ldr	x24, [x8, #3328]  // sel topAnchor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #152]
	fmov	d8, #-18.00000000
	mov	x0, x19
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	str	x0, [sp, #504]
	ldr	x19, [sp, #232]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #136]
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #128]
	fmov	d0, #2.00000000
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	str	x0, [sp, #512]
	mov	x0, x26
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #112]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #104]
	fmov	d0, #18.00000000
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	str	x0, [sp, #520]
	ldr	x0, [sp, #208]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #80]
	mov	x0, x26
	ldr	x22, [sp, #184]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #72]
	mov	x0, x19
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #528]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #48]
	ldr	x21, [sp, #280]
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #40]
	fmov	d0, #-20.00000000
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	str	x0, [sp, #536]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x8, #2203648
	ldr	x19, [x8, #3344]  // sel leadingAnchor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #8]
	fmov	d0, #24.00000000
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #544]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2203648
	ldr	x19, [x8, #3360]  // sel trailingAnchor
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, #-24.00000000
	mov	x0, x20
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #552]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2203648
	ldr	x1, [x8, #3368]  // sel heightAnchor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2203648
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4632515166703976448
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #560]
	adrp	x8, #2228224
	ldr	x0, [x8, #2592]
	add	x2, sp, #496
	ldr	x1, [sp, #168]
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #1504]  // sel addObjectsFromArray:
	ldr	x0, [sp, #288]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #8]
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
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	adrp	x8, #2228224
	ldr	x0, [x8, #2712]
	adrp	x8, #2203648
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x2, [sp, #288]
	bl	imp_objc_msgSend
	adrp	x8, #2203648
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #4456448
	add	x0, x0, #3440
	mov	x1, x26
	bl	imp_objc_storeStrong
	adrp	x8, #4456448
	ldrb	w9, [x8, #3592]
	tbnz	w9, #0, L2086c0
	mov	w9, #1
	strb	w9, [x8, #3592]
	adrp	x25, #2228224
	ldr	x0, [x25, #2616]
	adrp	x8, #2203648
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1851392
	ldr	x8, [x8, #416]
	ldr	x21, [x8]
	adrp	x26, #2228224
	ldr	x0, [x26, #2984]
	adrp	x8, #2207744
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2203648
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1941504
	add	x5, x5, #128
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
	adrp	x8, #1851392
	ldr	x8, [x8, #384]
	ldr	x20, [x8]
	ldr	x0, [x26, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #1941504
	add	x5, x5, #160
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
	bl	imp_objc_release
L2086c0:
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	add	x0, sp, #392
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x20, [sp, #256]
L20870c:
	mov	x0, x20
	bl	imp_objc_release
L208714:
	bl	sub_2088c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L20875c
	adrp	x8, #2228224
	ldr	x0, [x8, #3096]
	adrp	x8, #2207744
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #0
	mov	w2, #0
	bl	sub_208b80
	b	L208878
L20875c:
	adrp	x8, #2228224
	ldr	x0, [x8, #3416]
	adrp	x8, #2207744
	ldr	x1, [x8, #984]  // sel topViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2203648
	ldr	x21, [x8, #3176]  // sel view
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L2087d0
	mov	x0, x22
	mov	w1, #30
	bl	sub_208f98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L208804
L2087d0:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w1, #30
	bl	sub_208f98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
L208804:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L20884c
	adrp	x8, #2228224
	ldr	x0, [x8, #3096]
	adrp	x8, #2207744
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x20
	mov	w2, #0
	bl	sub_209354
	b	L208868
L20884c:
	adrp	x0, #2084864  // str "\u041d\u0435 \u043d\u0430\u0448\u0451\u043b \u0441\u043f\u0438\u0441\u043e\u043a \u0440\u0435\u043f\u043e\u0441\u0442\u043e\u0432. \u041e\u0442\u043a\u0440\u043e\u0439 \u0441\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c, \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u0420\u0435\u043f\u043e\u0441\u0442\u044b\u00bb, \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438 \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u043e\u0442\u0442\u0443\u0434\u0430."
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_209280
L208868:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L208878:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #1851392
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2088c0
	add	sp, sp, #880
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L2088c0:
	bl	imp___stack_chk_fail

// @function 2088c4   
sub_2088c4:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #4456448
	ldr	x0, [x8, #3584]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2228224
	ldr	x0, [x8, #2928]
	adrp	x8, #2203648
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x24, #2203648
	cbz	x20, L20896c
	ldr	x1, [x24, #2944]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L208964
	adrp	x8, #4456448
	ldr	x2, [x8, #3600]
	adrp	x8, #2203648
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L20896c
L208964:
	mov	x0, x20
	b	L208ae4
L20896c:
	adrp	x0, #2084864  // str "TTKUserProfileUpvoteItemListDataManager"
	add	x0, x0, #1696
	bl	imp_NSClassFromString
	mov	x21, x0
	adrp	x0, #2084864  // str "initWithUserID:"
	add	x0, x0, #1728
	bl	imp_NSSelectorFromString
	ldr	x24, [x24, #2944]
	cbz	x21, L208af4
	mov	x23, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L208af4
	adrp	x8, #2220032
	ldr	x1, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L208af4
	mov	x0, x21
	bl	imp_objc_alloc
	mov	x24, x0
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #4456448
	add	x0, x0, #3584
	mov	x1, x23
	bl	imp_objc_storeStrong
	adrp	x0, #4456448
	add	x0, x0, #3600
	mov	x1, x22
	bl	imp_objc_storeStrong
	adrp	x24, #2228224
	ldr	x0, [x24, #2576]
	adrp	x8, #2203648
	ldr	x22, [x8, #2728]  // sel numberWithBool:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2211840
	ldr	x20, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2084864  // str "isCurrentUser"
	add	x3, x3, #1792
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2084864  // str "isProfile"
	add	x3, x3, #1824
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2576]
	adrp	x8, #2203648
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #30
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2084864  // str "pageSize"
	add	x3, x3, #1856
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L208ae0:
	mov	x0, x21
L208ae4:
	bl	imp_objc_retain
	mov	x20, x0
	mov	x21, x0
	b	L208b38
L208af4:
	cmp	x21, #0
	cset	w22, ne
	adrp	x8, #2228224
	ldr	x21, [x8, #2560]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, #2203648
	ldr	x1, [x9, #2712]  // sel log:
	stp	x22, x8, [sp]
	adrp	x2, #2084864  // str "reposts: no list manager (class %d, uid %d)"
	add	x2, x2, #1760
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x21, #0
L208b38:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L208b78
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L208ae0
L208b78:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 208b80   
sub_208b80:
	sub	sp, sp, #400
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x22, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4456448
	ldrb	w8, [x8, #3433]
	cmp	w8, #1
	b.ne	L208be8
	adrp	x0, #2084864  // str "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_209280
	mov	x0, x20
	b	L208ed4
L208be8:
	adrp	x8, #4456448
	ldrb	w8, [x8, #3448]
	tbnz	w8, #0, L208c80
	adrp	x8, #4456448
	ldr	x8, [x8, #3456]
	cbnz	x8, L208c80
	adrp	x0, #2084864  // str "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0440\u0435\u043f\u043e\u0441\u0442\u043e\u0432\u2026"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_20b7b8
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #1851392
	ldr	x27, [x27, #768]
	str	x27, [sp, #8]
	nop
	ldr	d8, #358924
	str	d8, [sp, #16]
	adr	x8, #11472
	nop
	adrp	x9, #1941504
	add	x9, x9, #240
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	str	w20, [sp, #48]
	strb	w22, [sp, #52]
	add	x0, sp, #8
	bl	imp_objc_retain
	mov	x20, x0
	tbz	w22, #0, L208cf0
	adrp	x23, #2084864  // str "loadMoreWithCompletion:"
	add	x23, x23, #2144
	b	L208d08
L208c80:
	mov	x0, #0
	mov	w1, #45696
	movk	w1, #3814, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #1851392
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #358812
	str	d0, [sp, #64]
	adr	x8, #11340
	nop
	adrp	x9, #1941504
	add	x9, x9, #192
	stp	x8, x9, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	w20, [sp, #96]
	strb	w22, [sp, #100]
	adrp	x1, #1851392
	ldr	x1, [x1, #808]
	add	x2, sp, #56
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #88]
	b	L208ed4
L208cf0:
	adrp	x8, #4456448
	ldr	x0, [x8, #3584]
	str	xzr, [x8, #3584]
	bl	imp_objc_release
	adrp	x23, #2084864  // str "initFetchWithCompletion:"
	add	x23, x23, #2176
L208d08:
	bl	sub_2088c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x8, #2203648
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	tbnz	w22, #0, L208d54
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L208d54
	adrp	x0, #2084864  // str "refreshWithCompletion:"
	add	x0, x0, #2208
	bl	imp_NSSelectorFromString
	mov	x24, x0
L208d54:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L208eb0
	sub	x8, x29, #128
	stp	xzr, x8, [x29, #-128]
	nop
	ldr	d0, #359284
	stur	d0, [x29, #-112]
	sturb	wzr, [x29, #-104]
	str	x27, [sp, #192]
	adr	x9, #15460
	nop
	str	d8, [sp, #200]
	adrp	x10, #1941504
	add	x10, x10, #288
	stp	x9, x10, [sp, #208]
	str	x8, [sp, #240]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #224]
	strb	w22, [sp, #248]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #232]
	str	x27, [sp, #152]
	str	d8, [sp, #160]
	adr	x8, #17700
	nop
	adrp	x9, #1916928
	add	x9, x9, #2752
	stp	x8, x9, [sp, #168]
	add	x0, sp, #192
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #184]
	add	x0, sp, #152
	bl	imp_objc_retainBlock
	mov	x25, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L208e14:
	mov	x0, #0
	mov	x1, #58368
	movk	x1, #21515, lsl #16
	movk	x1, #2, lsl #32
	bl	imp_dispatch_time
	mov	x24, x0
	str	x27, [sp, #104]
	str	d8, [sp, #112]
	adr	x8, #17612
	nop
	adrp	x9, #1937408
	add	x9, x9, #816
	stp	x8, x9, [sp, #120]
	sub	x8, x29, #128
	str	x8, [sp, #144]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #136]
	adrp	x1, #1851392
	ldr	x1, [x1, #808]
	add	x2, sp, #104
	mov	x0, x24
	bl	imp_dispatch_after
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	add	x0, sp, #152
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	L208ec0
L208eb0:
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, #0
	blr	x8
L208ec0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
L208ed4:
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
	add	sp, sp, #400
	ret
	mov	x24, x0
	cmp	w1, #1
	b.ne	L208f80
	mov	x0, x24
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2228224
	ldr	x25, [x8, #2560]
	adrp	x8, #2207744
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2203648
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2084864  // str "reposts: load failed %@"
	add	x2, x2, #2496
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L208e14
	mov	x24, x0
	bl	imp_objc_end_catch
L208f80:
	sub	x0, x29, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x24
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 208f98   
sub_208f98:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #416
	mov	x21, x1
	adrp	x8, #1851392
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2228224
	ldr	x0, [x8, #2688]
	adrp	x8, #2203648
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2203648
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L209140
	adrp	x8, #2203648
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L209140
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2203648
	ldr	x1, [x8, #1872]  // sel visibleCells
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2199552
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L209138
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
	adrp	x8, #2203648
	adrp	x24, #2023424  // str "Repost"
	add	x24, x24, #3968
	adrp	x25, #2080768  // str "UserWork"
	add	x25, x25, #3264
	str	w21, [sp, #12]
	str	x23, [sp]
L209094:
	mov	x23, #0
	ldr	x26, [x8, #616]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L2090a4:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L2090bc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2090bc:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20921c
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20921c
	mov	x0, x27
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x21, x23
	b.ne	L2090a4
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x20
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	w21, [sp, #12]
	adrp	x8, #2203648
	cbnz	x0, L209094
L209138:
	mov	x0, x20
	bl	imp_objc_release
L209140:
	subs	w21, w21, #1
	b.lt	L209214
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2203648
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2199552
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20920c
	ldr	x8, [sp, #32]
	ldr	x24, [x8]
L209198:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L2091a4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L2091bc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2091bc:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x21
	bl	sub_208f98
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x0, L209230
	mov	x0, x23
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L2091a4
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L209198
L20920c:
	mov	x23, #0
	b	L209230
L209214:
	mov	x23, #0
	b	L209238
L20921c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
L209230:
	mov	x0, x20
	bl	imp_objc_release
L209238:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1847296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20927c
	mov	x0, x23
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L20927c:
	bl	imp___stack_chk_fail

// @function 209280   
sub_209280:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #4452352
	strb	wzr, [x8, #3432]
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_20b7b8
	adrp	x8, #4452352
	ldr	x0, [x8, #3440]
	adrp	x8, #2220032
	ldr	x1, [x8, #2616]  // sel stop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #1961984  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2203648
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2224128
	ldr	x0, [x8, #2560]
	adrp	x8, #4452352
	ldr	x8, [x8, #3472]
	adrp	x9, #4452352
	ldr	x9, [x9, #3464]
	adrp	x10, #2199552
	ldr	x1, [x10, #2712]  // sel log:
	stp	x8, x9, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2080768  // str "reposts: %@ \u2014 deleted %lu, failed %lu"
	add	x2, x2, #3296
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_release

// @function 209354   
sub_209354:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #768
	mov	x22, x2
	mov	x19, x1
	adrp	x8, #1847296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4452352
	ldrb	w8, [x8, #3433]
	cmp	w8, #1
	b.ne	L2093d8
	adrp	x0, #2080768  // str "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
L2093c4:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	b	L209ca4
L2093d8:
	adrp	x8, #4452352
	ldrb	w8, [x8, #3448]
	tbnz	w8, #0, L209a94
	adrp	x8, #4452352
	ldr	x8, [x8, #3456]
	cmp	x8, #4
	b.hs	L209a94
	adrp	x8, #2203648
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L209b14
	bl	sub_20d6fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	cbz	x0, L209b28
	add	x8, sp, #256
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #256]
	adrp	x8, #2203648
	ldr	x1, [x8, #1872]  // sel visibleCells
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	add	x3, sp, #456
	str	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L209b4c
	stp	x21, x19, [sp, #80]
	str	w22, [sp, #4]
	str	x20, [sp, #8]
	str	xzr, [sp, #72]
	adrp	x22, #2199552
	ldr	x8, [sp, #272]
	adrp	x25, #2203648
	adrp	x19, #2199552
	ldr	x8, [x8]
	str	x8, [sp, #128]
	adrp	x8, #2199552
	adrp	x9, #2199552
	adrp	x20, #2224128
	adrp	x21, #2199552
	adrp	x28, #2031616  // str "AWEAwemeModel"
	add	x28, x28, #1600
L2094b8:
	mov	x23, #0
	ldr	x11, [x22, #2768]
	ldr	x26, [x25, #1904]
	ldr	x10, [x19, #2944]
	ldr	x8, [x8, #3928]
	str	x8, [sp, #64]
	ldr	x12, [x9, #3936]
	ldr	x8, [x20, #1032]
	stp	x8, x12, [sp, #24]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x10, x8, [sp, #96]
	ldr	x8, [x21, #2832]
	str	x8, [sp, #16]
	stp	x26, x11, [sp, #112]
L2094f4:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #128]
	cmp	x8, x9
	b.eq	L209510
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L209510:
	adrp	x8, #4452352
	ldr	x8, [x8, #3456]
	cmp	x8, #3
	b.hi	L2099dc
	ldr	x8, [sp, #264]
	str	x23, [sp, #144]
	ldr	x0, [x8, x23, lsl #3]
	bl	imp_objc_retain
	mov	x19, x0
	add	x8, sp, #256
	movi	v0.16b, #0
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	adrp	x8, #1957888  // str "aweme"
	add	x8, x8, #2912
	str	x8, [sp, #584]
	adrp	x8, #1957888  // str "awemeModel"
	add	x8, x8, #2944
	str	x8, [sp, #592]
	adrp	x8, #1957888  // str "model"
	add	x8, x8, #2880
	str	x8, [sp, #600]
	adrp	x8, #2023424  // str "viewModel"
	add	x8, x8, #3584
	str	x8, [sp, #608]
	adrp	x8, #2224128
	ldr	x0, [x8, #2592]
	add	x2, sp, #584
	ldr	x1, [sp, #120]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #384
	sub	x3, x29, #248
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2096d0
	ldr	x8, [sp, #400]
	ldr	x26, [x8]
L2095b8:
	mov	x25, #0
	adrp	x8, #2199552
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L2095cc:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L2095e4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2095e4:
	ldr	x8, [sp, #392]
	ldr	x1, [x8, x25, lsl #3]
	mov	x0, x19
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	bl	imp_NSClassFromString
	mov	x2, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2096d8
	mov	x0, x27
	adrp	x1, #1957888  // str "aweme"
	add	x1, x1, #2912
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L209648
	mov	x0, x24
	bl	imp_objc_retain
	b	L209660
L209648:
	mov	x0, x27
	adrp	x1, #1957888  // str "model"
	add	x1, x1, #2880
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L209660:
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_NSClassFromString
	mov	x2, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	w0, L2096e0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x22, x25
	b.ne	L2095cc
	add	x2, sp, #384
	sub	x3, x29, #248
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, #0
	adrp	x22, #2199552
	adrp	x25, #2203648
	cbnz	x0, L2095b8
	b	L2096f0
L2096d0:
	mov	x23, #0
	b	L2096f0
L2096d8:
	mov	x23, x27
	b	L2096e8
L2096e0:
	mov	x0, x27
	bl	imp_objc_release
L2096e8:
	adrp	x22, #2199552
	adrp	x25, #2203648
L2096f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	adrp	x1, #2035712  // str "awemeId"
	add	x1, x1, #1728
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x26, [sp, #112]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L209748
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	b	L209780
L209748:
	mov	x0, x23
	adrp	x1, #2064384  // str "awemeID"
	add	x1, x1, #1920
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
L209780:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x23, L209988
	mov	x0, x27
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	x0, L209988
	ldr	x19, [sp, #80]
	mov	x0, x19
	ldr	x1, [sp, #64]
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L209988
	mov	x0, x19
	ldr	x1, [sp, #32]
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x22, x0
	bl	sub_20ddd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x20, [sp, #24]
	cbnz	x0, L2098d4
	str	x19, [sp, #40]
	adrp	x0, #2080768  // str "TTKUpvoteService"
	add	x0, x0, #2720
	bl	imp_NSClassFromString
	mov	x19, x0
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L20984c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L209850
L20984c:
	mov	x19, #0
L209850:
	adrp	x0, #2080768  // str "getUpvoteDataControllerWithAwemeId:"
	add	x0, x0, #3424
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L209894
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L209898
L209894:
	mov	x20, #0
L209898:
	mov	x0, x20
	adrp	x1, #2080768  // str "myUpvote"
	add	x1, x1, #2880
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L209918
	bl	imp_objc_retain
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #40]
L2098d4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	sub_20de8c
	tbz	w0, #0, L20990c
	ldr	x20, [sp, #56]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	mov	x3, x24
	bl	sub_20d93c
	mov	x21, x22
	mov	x22, x0
	b	L209958
L20990c:
	mov	x21, x22
	str	x19, [sp, #40]
	b	L20993c
L209918:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x21, x22
	mov	x0, x22
	bl	imp_objc_release
	mov	x24, #0
L20993c:
	ldr	x20, [sp, #56]
	mov	w22, #0
	adrp	x9, #4452352
	ldr	x8, [x9, #3480]
	add	x8, x8, #1
	str	x8, [x9, #3480]
	ldr	x19, [sp, #40]
L209958:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	add	x8, x8, x22
	str	x8, [sp, #72]
	adrp	x22, #2199552
L209988:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #144]
	add	x23, x23, #1
	ldr	x8, [sp, #104]
	cmp	x23, x8
	adrp	x19, #2199552
	adrp	x20, #2224128
	adrp	x21, #2199552
	b.ne	L2094f4
	add	x2, sp, #256
	add	x3, sp, #456
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	adrp	x9, #2199552
	cbnz	x0, L2094b8
L2099dc:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x20, [sp, #8]
	ldp	x8, x21, [sp, #72]
	ldr	w22, [sp, #4]
	cbz	x8, L209b54
	adrp	x0, #2080768  // str "\u0423\u0434\u0430\u043b\u044f\u044e\u2026"
	add	x0, x0, #2688
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20b7b8
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1847296
	ldr	x8, [x8, #768]
	str	x8, [sp, #152]
	nop
	ldr	d0, #355332
	str	d0, [sp, #160]
	adr	x8, #18168
	nop
	adrp	x9, #1847296
	add	x9, x9, #2944
	stp	x8, x9, [sp, #168]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #184]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #192]
	adrp	x1, #1847296
	ldr	x1, [x1, #808]
	add	x2, sp, #152
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	b	L209c9c
L209a94:
	mov	x0, #0
	mov	w1, #45696
	movk	w1, #3814, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1847296
	ldr	x8, [x8, #768]
	str	x8, [sp, #328]
	nop
	ldr	d0, #355208
	str	d0, [sp, #336]
	adr	x8, #17884
	nop
	adrp	x9, #1933312
	add	x9, x9, #3024
	stp	x8, x9, [sp, #344]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #360]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #368]
	str	w22, [sp, #376]
	adrp	x1, #1847296
	ldr	x1, [x1, #808]
	add	x2, sp, #328
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	b	L209ca4
L209b14:
	adrp	x0, #2080768  // str "\u0421\u043f\u0438\u0441\u043e\u043a \u0440\u0435\u043f\u043e\u0441\u0442\u043e\u0432 \u0437\u0430\u043a\u0440\u044b\u0442 \u2014 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"
	add	x0, x0, #3328
	bl	sub_38ac0
	mov	x29, x29
	b	L2093c4
L209b28:
	adrp	x0, #2080768  // str "\u0412 \u044d\u0442\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0438 TikTok \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"
	add	x0, x0, #3360
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	b	L209c9c
L209b4c:
	mov	x0, x19
	bl	imp_objc_release
L209b54:
	cmp	w22, #4
	b.lt	L209b84
	mov	x0, #0
	mov	w1, #35840
	movk	w1, #18310, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1847296
	ldr	x1, [x1, #808]
	adrp	x2, #1937408
	add	x2, x2, #528
	bl	imp_dispatch_after
	b	L209ca0
L209b84:
	adrp	x8, #2203648
	ldr	x1, [x8, #168]  // sel contentSize
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	adrp	x8, #2199552
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d8, d3
	fmov	d1, xzr
	fmaxnm	d9, d0, d1
	adrp	x8, #2203648
	ldr	x1, [x8, #232]  // sel contentOffset
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fadd	d0, d8, d3
	fcmp	d9, d0
	fcsel	d1, d9, d0, mi
	adrp	x8, #2203648
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	fmov	d0, xzr
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #2080768  // str "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0435\u2026"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20b7b8
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #51712
	movk	w1, #15258, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1847296
	ldr	x8, [x8, #768]
	str	x8, [sp, #200]
	nop
	ldr	d0, #354812
	str	d0, [sp, #208]
	adr	x8, #17628
	nop
	adrp	x9, #1933312
	add	x9, x9, #3024
	stp	x8, x9, [sp, #216]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #232]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #240]
	str	w22, [sp, #248]
	adrp	x1, #1847296
	ldr	x1, [x1, #808]
	add	x2, sp, #200
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
L209c9c:
	bl	imp_objc_release
L209ca0:
	ldr	x0, [sp, #48]
L209ca4:
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #1847296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L209cf4
	add	sp, sp, #768
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L209cf4:
	bl	imp___stack_chk_fail

// @function 20ac14   
sub_20ac14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L20ac34
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L20ac34:
	adrp	x0, #1691648
	add	x0, x0, #258
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #976]  // sel shouldDownloadCount
	adr	x2, #260
	nop
	adrp	x3, #4448256
	add	x3, x3, #3496
	bl	imp_MSHookMessageEx
	adrp	x8, #2220032
	ldr	x1, [x8, #984]  // sel getFinalCountWithCount:
	adr	x2, #424
	nop
	adrp	x3, #4448256
	add	x3, x3, #3504
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1691648
	add	x0, x0, #285
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #2220032
	ldr	x1, [x8, #992]  // sel pictureInPicture:enterFrom:enterMethod:panelSource:completion:
	adr	x2, #584
	nop
	adrp	x3, #4448256
	add	x3, x3, #3512
	bl	imp_MSHookMessageEx
	adrp	x0, #1691648
	add	x0, x0, #312
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x1, [x8, #1000]  // sel stopPictureInPicture
	adr	x2, #880
	nop
	adrp	x3, #4448256
	add	x3, x3, #3520
	bl	imp_MSHookMessageEx
	adrp	x8, #2220032
	ldr	x1, [x8, #1008]  // sel startPictureInPicture
	adr	x2, #928
	nop
	adrp	x3, #4448256
	add	x3, x3, #3528
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1662976
	add	x0, x0, #3547
	bl	imp_objc_getClass
	adrp	x8, #2211840
	ldr	x1, [x8, #3592]  // sel containerWillDisplay
	adr	x2, #904
	nop
	adrp	x3, #4448256
	add	x3, x3, #3536
	bl	imp_MSHookMessageEx
	adrp	x0, #1691648
	add	x0, x0, #341
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #1372
	nop
	adrp	x3, #4448256
	add	x3, x3, #3544
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 20ad54   
sub_20ad54:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2220032
	ldr	x0, [x8, #2568]
	adrp	x8, #2195456
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1937408  // str "offline.count"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #4032]  // sel longLongValue
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x21, #999
	b.gt	L20adfc
	adrp	x8, #4448256
	ldr	x2, [x8, #3496]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x2
L20adfc:
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 20ae14   
sub_20ae14:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #2220032
	ldr	x0, [x8, #2568]
	adrp	x8, #2195456
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1937408  // str "offline.count"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #4032]  // sel longLongValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x22, #1000
	b.ge	L20aec4
	adrp	x8, #4448256
	ldr	x3, [x8, #3504]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x3
L20aec4:
	mov	w8, #2147483647
	cmp	x22, x8
	csel	w0, w22, w8, lt
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 20aee4   
sub_20aee4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x26, x6
	mov	x20, x5
	mov	x22, x4
	mov	x24, x3
	mov	x27, x1
	mov	x28, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #4448256
	ldr	x8, [x8, #3512]
	mov	x0, x28
	mov	x1, x27
	mov	x2, x19
	mov	x3, x21
	mov	x4, x23
	mov	x5, x25
	mov	x6, x26
	blr	x8
	adrp	x8, #2220032
	ldr	x0, [x8, #2568]
	adrp	x8, #2195456
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1937408  // str "pip.keep"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L20b000
	adrp	x8, #4448256
	mov	w9, #1
	strb	w9, [x8, #3612]
	adrp	x0, #4448256
	add	x0, x0, #3576
	mov	x1, x19
	bl	imp_objc_storeWeak
	adrp	x0, #4448256
	add	x0, x0, #3552
	mov	x1, x24
	bl	imp_objc_storeStrong
	adrp	x0, #4448256
	add	x0, x0, #3560
	mov	x1, x22
	bl	imp_objc_storeStrong
	adrp	x0, #4448256
	add	x0, x0, #3568
	mov	x1, x20
	bl	imp_objc_storeStrong
L20b000:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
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

// @function 20b038   
sub_20b038:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4444160
	ldrb	w8, [x8, #3612]
	cmp	w8, #1
	b.ne	L20b068
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #4444160
	str	d0, [x8, #3616]
L20b068:
	adrp	x8, #4444160
	ldr	x2, [x8, #3520]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 20b084   
sub_20b084:
	adrp	x8, #4444160
	str	xzr, [x8, #3616]
	nop
	ldr	x2, [x8, #3528]
	br	x2

// @function 20b098   
sub_20b098:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #4444160
	ldr	x8, [x8, #3536]
	blr	x8
	adrp	x1, #2015232  // str "viewModel"
	add	x1, x1, #3584
	mov	x0, x19
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #1949696  // str "model"
	add	x1, x1, #2880
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x24, #4444160
	ldrb	w8, [x24, #3612]
	cmp	x0, #0
	ccmp	w8, #0, #4, ne
	b.eq	L20b1b0
	adrp	x0, #4444160
	add	x0, x0, #3576
	bl	imp_objc_loadWeakRetained
	cmp	x0, x20
	b.eq	L20b1a8
	mov	x21, x0
	adrp	x8, #2215936
	ldr	x0, [x8, #2568]
	adrp	x8, #2191360
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1933312  // str "pip.keep"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L20b1b0
	adrp	x21, #4444160
	ldr	d1, [x21, #3616]
	fcmp	d1, #0.0
	b.eq	L20b198
	bl	imp_CFAbsoluteTimeGetCurrent
	ldr	d1, [x21, #3616]
	fsub	d0, d0, d1
	fmov	d2, #4.00000000
	fcmp	d0, d2
	b.le	L20b1e0
L20b198:
	fcmp	d1, #0.0
	b.eq	L20b1b0
	strb	wzr, [x24, #3612]
	b	L20b1b0
L20b1a8:
	mov	x0, x20
	bl	imp_objc_release
L20b1b0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
L20b1e0:
	adrp	x0, #4444160
	add	x0, x0, #3576
	mov	x1, x20
	bl	imp_objc_storeWeak
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #25856
	movk	w1, #7629, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #1839104
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #349216
	str	d0, [sp, #8]
	adr	x8, #12068
	nop
	adrp	x9, #1839104
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #1839104
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	b	L20b1b0
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_end_catch

// @function 20b294   
sub_20b294:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x23, x0
	adrp	x8, #4444160
	ldr	x8, [x8, #3544]
	blr	x8
	adrp	x1, #2072576  // str "tableView"
	add	x1, x1, #3680
	mov	x0, x23
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2220032
	ldr	x0, [x8, #40]
	adrp	x8, #2191360
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2191360
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L20b5ac
	adrp	x8, #2191360
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.mi	L20b5ac
	adrp	x22, #2236416
	ldr	x1, [x22, #4088]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L20b3a0
	mov	x26, x0
	adrp	x8, #2215936
	ldr	x1, [x8, #1056]  // sel w
	bl	imp_objc_msgSend
	fabd	d0, d0, d8
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.le	L20b3ec
	adrp	x8, #2211840
	ldr	x1, [x8, #504]  // sel setWidth:
	mov	x0, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2215936
	ldr	x1, [x8, #968]  // sel setTableFooterView:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	b	L20b428
L20b3a0:
	adrp	x8, #2220032
	ldr	x0, [x8, #928]
	bl	imp_objc_alloc
	adrp	x8, #2215936
	ldr	x1, [x8, #1048]  // sel initWithWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x1, [x22, #4088]
	mov	x0, x23
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2215936
	ldr	x1, [x8, #968]  // sel setTableFooterView:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	b	L20b428
L20b3ec:
	adrp	x8, #2215936
	ldr	x1, [x8, #960]  // sel tableFooterView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cmp	x24, x26
	b.eq	L20b428
	adrp	x8, #2215936
	ldr	x1, [x8, #968]  // sel setTableFooterView:
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
L20b428:
	adrp	x8, #2191360
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2199552
	ldr	x24, [x8, #2088]  // sel isScrollEnabled
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20b470
	adrp	x8, #2199552
	ldr	x1, [x8, #64]  // sel setScrollEnabled:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
L20b470:
	adrp	x8, #2199552
	ldr	x1, [x8, #1904]  // sel setAlwaysBounceVertical:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #2199552
	ldr	x25, [x8, #3048]  // sel contentInset
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x8, #4636455816377925632
	fmov	d0, x8
	fadd	d8, d8, d0
	fcmp	d2, d8
	b.pl	L20b4e0
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	x1, [x8, #1520]  // sel setContentInset:
	mov	x0, x19
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
L20b4e0:
	adrp	x8, #2195456
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L20b594
	cmp	x28, x23
	b.eq	L20b594
	str	x26, [sp, #8]
	adrp	x8, #2199552
	ldr	x26, [x8, #64]  // sel setScrollEnabled:
	adrp	x22, #2215936
	mov	x27, x28
L20b520:
	ldr	x0, [x22, #2824]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L20b560
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20b560
	mov	x0, x27
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
L20b560:
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x28, L20b590
	mov	x27, x28
	cmp	x28, x23
	b.ne	L20b520
L20b590:
	ldr	x26, [sp, #8]
L20b594:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L20b5ac:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release
	b	L20b5f0
	b	L20b5f0
	b	L20b5f0
	b	L20b5f0
	b	L20b5f0
	b	L20b5f0
	b	L20b5f0
L20b5f0:
	cmp	w1, #1
	b.ne	L20b620
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_end_catch
L20b620:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20b628   
sub_20b628:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x20, x0
	adrp	x8, #2215936
	ldr	x19, [x8, #2656]
	adrp	x8, #2191360
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2215936
	ldr	x0, [x8, #3112]
	adrp	x8, #2195456
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2191360
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2191360
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x20, #32]
	adrp	x8, #2191360
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 20b758   
sub_20b758:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4444160
	ldrb	w8, [x8, #3432]
	cmp	w8, #1
	b.ne	L20b7ac
	adrp	x8, #4444160
	mov	w9, #1
	strb	w9, [x8, #3448]
	adrp	x0, #2072576  // str "\u041f\u0430\u0443\u0437\u0430 \u2014 \u0432\u0435\u0440\u043d\u0438\u0441\u044c \u0432 TikTok"
	add	x0, x0, #1632
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20b7b8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L20b7ac:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 20b7b8   
sub_20b7b8:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2215936
	ldr	x0, [x8, #2632]
	adrp	x8, #4444160
	ldr	x8, [x8, #3472]
	adrp	x9, #2195456
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #1957888  // str "%lu"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x23, #4444160
	ldr	x0, [x23, #3440]
	adrp	x8, #2191360
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2191360
	ldr	x20, [x8, #3192]  // sel setText:
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x19, L20b884
	ldr	x0, [x23, #3440]
	adrp	x8, #2203648
	ldr	x1, [x8, #1872]  // sel status
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L20b884:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 20b8a0   
sub_20b8a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4444160
	ldrb	w9, [x8, #3448]
	cmp	w9, #1
	b.ne	L20b8ec
	strb	wzr, [x8, #3448]
	adrp	x0, #2072576  // str "\u041f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u044e\u2026"
	add	x0, x0, #1664
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20b7b8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L20b8ec:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 20b8f8   
sub_20b8f8:
	ldr	x8, [x0, #32]
	ldr	w1, [x0, #40]
	ldrb	w2, [x0, #44]
	mov	x0, x8
	b	sub_208b80

// @function 20b90c   
sub_20b90c:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	str	x0, [sp, #40]
	adrp	x8, #1839104
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x0, L20bb48
	adrp	x8, #2215936
	ldr	x0, [x8, #2784]
	adrp	x8, #2191360
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	str	x22, [sp, #8]
	mov	x0, x22
	bl	imp_objc_retain
	adrp	x8, #2191360
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #48]
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x22, [sp, #40]
	cbz	x0, L20bafc
	mov	x24, x0
	ldr	x8, [sp, #80]
	ldr	x25, [x8]
L20b9bc:
	mov	x19, #0
	adrp	x8, #2195456
	ldr	x27, [x8, #1904]  // sel description
	adrp	x8, #2191360
	ldr	x28, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3928]
	str	x8, [sp, #56]
	adrp	x8, #2191360
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #32]
L20b9e8:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L20ba00
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
L20ba00:
	ldr	x8, [sp, #72]
	ldr	x20, [x8, x19, lsl #3]
	mov	x0, x20
	adrp	x1, #2027520  // str "awemeId"
	add	x1, x1, #1728
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L20ba4c
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	b	L20ba88
L20ba4c:
	mov	x0, x20
	adrp	x1, #2056192  // str "awemeID"
	add	x1, x1, #1920
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x22, [sp, #40]
	bl	imp_objc_release
L20ba88:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L20bac8
	ldr	x0, [x22, #32]
	ldr	x1, [sp, #56]
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20bac8
	ldp	x0, x1, [sp, #24]
	mov	x2, x20
	bl	imp_objc_msgSend
L20bac8:
	mov	x0, x21
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L20b9e8
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L20b9bc
L20bafc:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	bl	sub_2088c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2072576  // str "loadmoreHasMore"
	add	x1, x1, #2016
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x21, [x8, #856]  // sel boolValue
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L20bbb4
	mov	w21, #1
	b	L20bbf8
L20bb48:
	adrp	x8, #4444160
	ldr	x8, [x8, #3472]
	cbz	x8, L20bce8
	adrp	x8, #2215936
	ldr	x19, [x8, #2632]
	adrp	x0, #2072576  // str "\u0413\u043e\u0442\u043e\u0432\u043e \u00b7 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c: %lu"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4444160
	ldr	x8, [x8, #3464]
	adrp	x9, #2195456
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L20bd48
L20bbb4:
	bl	sub_2088c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #2072576  // str "refreshHasMore"
	add	x1, x1, #2048
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L20bbf8:
	ldr	x22, [sp, #8]
	ldr	x23, [sp, #24]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2191360
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L20bc40
	ldr	x8, [sp, #40]
	ldr	x2, [x8, #32]
	mov	x0, x23
	mov	x1, #0
	mov	x3, x21
	bl	sub_20c178
	b	L20bd44
L20bc40:
	cbz	w21, L20bc68
	ldr	x8, [sp, #40]
	ldr	w8, [x8, #40]
	cmp	w8, #2
	b.gt	L20bc68
	ldr	x9, [sp, #40]
	ldr	x0, [x9, #32]
	add	w1, w8, #1
	mov	w2, #1
	b	L20bd40
L20bc68:
	ldr	x9, [sp, #40]
	ldrb	w8, [x9, #44]
	cbnz	w8, L20bc80
	ldr	w8, [x9, #40]
	cmp	w8, #0
	b.le	L20bd34
L20bc80:
	adrp	x21, #4444160
	ldr	x8, [x21, #3472]
	cbz	x8, L20bd0c
	adrp	x8, #2215936
	ldr	x19, [x8, #2632]
	adrp	x0, #2072576  // str "\u0413\u043e\u0442\u043e\u0432\u043e \u00b7 \u0443\u0434\u0430\u043b\u0435\u043d\u043e: %lu"
	add	x0, x0, #2080
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x21, #3472]
	adrp	x9, #2195456
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L20bd2c
L20bce8:
	adrp	x0, #2072576  // str "TikTok \u043d\u0435 \u043e\u0442\u0434\u0430\u043b \u0441\u043f\u0438\u0441\u043e\u043a \u0440\u0435\u043f\u043e\u0441\u0442\u043e\u0432. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438 \u0435\u0449\u0451 \u0440\u0430\u0437."
	add	x0, x0, #1984
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	b	L20bd48
L20bd0c:
	adrp	x0, #2072576  // str "\u0420\u0435\u043f\u043e\u0441\u0442\u043e\u0432 \u043d\u0435\u0442"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
L20bd2c:
	bl	imp_objc_release
	b	L20bd44
L20bd34:
	ldr	x0, [x9, #32]
	add	w1, w8, #1
	mov	w2, #0
L20bd40:
	bl	sub_208b80
L20bd44:
	mov	x0, x23
L20bd48:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1839104
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20bd8c
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L20bd8c:
	bl	imp___stack_chk_fail

// @function 20bd90   
sub_20bd90:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #1839104
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L20be4c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L20c018
	adrp	x8, #2215936
	ldr	x0, [x8, #2584]
	adrp	x8, #2191360
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L20be54
	adrp	x8, #2191360
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L20c0b4
L20be4c:
	mov	x23, #0
	b	L20c0cc
L20be54:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L20be84
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L20be90
L20be84:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L20be90:
	mov	x25, x0
	cbz	x0, L20bef8
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L20c018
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
L20bed4:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L20c024
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L20c020
	add	x8, x8, #1
	b	L20bed4
L20bef8:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L20c018
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #2191360
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1937408  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #2215936
	ldr	x0, [x8, #2592]
	adrp	x8, #2191360
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2191360
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20c010
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #2195456
L20bf98:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L20bfa8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L20bfc0
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L20bfc0:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L20c03c
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L20bfa8
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	cbnz	x0, L20bf98
L20c010:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L20c018:
	mov	x23, #0
	b	L20c0bc
L20c020:
	cbz	x12, L20c02c
L20c024:
	cmp	w11, #35
	b.ne	L20c070
L20c02c:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L20c0b0
L20c03c:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L20c118
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L20c118
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L20c11c
L20c070:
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
	b.eq	L20c018
	adrp	x8, #2191360
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L20c0b0:
	mov	x29, x29
L20c0b4:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L20c0bc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L20c0cc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1835008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20c128
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L20c118:
	mov	x23, #0
L20c11c:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L20c0bc
L20c128:
	bl	imp___stack_chk_fail
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
	b	L20c154
L20c154:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L20c170
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L20c018
L20c170:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20c178   
sub_20c178:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #400
	mov	x27, x3
	mov	x19, x2
	mov	x23, x1
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #4440064
	ldrb	w8, [x8, #3433]
	cmp	w8, #1
	b.ne	L20c1f0
	adrp	x0, #2068480  // str "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	b	L20c954
L20c1f0:
	adrp	x8, #4440064
	ldr	x8, [x8, #3488]
	cmp	x8, #3
	b.lo	L20c260
	adrp	x8, #2211840
	ldr	x19, [x8, #2632]
	adrp	x0, #2068480  // str "TikTok \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u043b \u043e\u0442\u0432\u0435\u0447\u0430\u0442\u044c. \u0423\u0434\u0430\u043b\u0435\u043d\u043e: %lu. \u041f\u043e\u0434\u043e\u0436\u0434\u0438 \u043d\u0435\u043c\u043d\u043e\u0433\u043e \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438 \u0435\u0449\u0451 \u0440\u0430\u0437."
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4440064
	ldr	x8, [x8, #3472]
	adrp	x9, #2191360
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L20c954
L20c260:
	adrp	x8, #4440064
	ldrb	w8, [x8, #3448]
	tbnz	w8, #0, L20c3dc
	adrp	x8, #4440064
	ldr	x8, [x8, #3456]
	cbnz	x8, L20c3dc
	bl	sub_20d6fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L20c460
	adrp	x19, #2187264
	ldr	x24, [x19, #3520]  // sel count
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x21, #2187264
	adrp	x20, #2191360
	cmp	x0, x23
	str	x25, [sp, #32]
	b.ls	L20c4a8
	str	w27, [sp, #20]
	str	x28, [sp, #24]
	ldr	x8, [x21, #3632]
	stp	x26, x8, [sp, #48]
	ldr	x26, [x20, #1904]
	adrp	x8, #2187264
	ldr	x27, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3928]
	str	x8, [sp, #40]
	ldr	x21, [x19, #3520]
L20c2e0:
	mov	x0, x25
	ldr	x1, [sp, #56]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #2023424  // str "awemeId"
	add	x1, x1, #1728
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L20c33c
	mov	x0, x28
	bl	imp_objc_retain
	mov	x19, x0
	b	L20c378
L20c33c:
	mov	x0, x22
	adrp	x1, #2052096  // str "awemeID"
	add	x1, x1, #1920
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x25, [sp, #32]
	bl	imp_objc_release
L20c378:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L20c3a8
	ldp	x1, x0, [sp, #40]
	mov	x2, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L20c484
L20c3a8:
	add	x23, x23, #1
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x24, x21
	cmp	x23, x0
	b.lo	L20c2e0
	mov	x24, x21
	b	L20c494
L20c3dc:
	mov	x0, #0
	mov	w1, #49664
	movk	w1, #3051, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1835008
	ldr	x8, [x8, #768]
	str	x8, [sp, #200]
	nop
	ldr	d0, #344640
	str	d0, [sp, #208]
	adr	x8, #4832
	nop
	adrp	x9, #1925120
	add	x9, x9, #336
	stp	x8, x9, [sp, #216]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #232]
	str	x23, [sp, #248]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #240]
	strb	w27, [sp, #256]
	adrp	x1, #1835008
	ldr	x1, [x1, #808]
	add	x2, sp, #200
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	b	L20c954
L20c460:
	adrp	x0, #2068480  // str "\u0412 \u044d\u0442\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0438 TikTok \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u0440\u0435\u043f\u043e\u0441\u0442\u043e\u0432 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e."
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	b	L20c5a8
L20c484:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L20c494:
	ldr	x26, [sp, #48]
	ldr	x28, [sp, #24]
	ldr	w27, [sp, #20]
	adrp	x20, #2191360
	adrp	x21, #2187264
L20c4a8:
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L20c51c
	ldr	x1, [x21, #3632]
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x1, #2023424  // str "awemeId"
	add	x1, x1, #1728
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x19, [x20, #1904]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L20c5b0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	b	L20c5ec
L20c51c:
	adrp	x0, #2068480  // str "\u0423\u0434\u0430\u043b\u044f\u044e\u2026"
	add	x0, x0, #2688
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_20b7b8
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1835008
	ldr	x8, [x8, #768]
	str	x8, [sp, #64]
	nop
	ldr	d0, #344284
	str	d0, [sp, #72]
	adr	x8, #6224
	nop
	adrp	x9, #1835008
	add	x9, x9, #3824
	stp	x8, x9, [sp, #80]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #96]
	strb	w27, [sp, #104]
	adrp	x1, #1835008
	ldr	x1, [x1, #808]
	add	x2, sp, #64
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #96]
L20c5a8:
	bl	imp_objc_release
	b	L20c950
L20c5b0:
	adrp	x1, #2052096  // str "awemeID"
	add	x1, x1, #1920
	mov	x0, x21
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	ldr	x25, [sp, #32]
	bl	imp_objc_release
L20c5ec:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2187264
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x9, #4440064
	ldr	x8, [x9, #3456]
	add	x8, x8, #1
	str	x8, [x9, #3456]
	adrp	x8, #1835008
	ldr	x8, [x8, #768]
	str	x8, [sp, #112]
	nop
	ldr	d8, #344080
	str	d8, [sp, #120]
	adr	x8, #4596
	nop
	adrp	x9, #1925120
	add	x9, x9, #384
	stp	x8, x9, [sp, #128]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #144]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #152]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #160]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #168]
	str	x23, [sp, #184]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #176]
	strb	w27, [sp, #192]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	add	x0, sp, #112
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	sub_20ddd0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L20c6e8
	mov	x0, x25
	bl	sub_20de8c
	cbz	w0, L20c6e8
	ldr	x8, [x23, #16]
	mov	x0, x23
	mov	x1, x25
	blr	x8
	b	L20c8fc
L20c6e8:
	adrp	x0, #2068480  // str "TTKUpvoteDataController"
	add	x0, x0, #2816
	bl	imp_NSClassFromString
	mov	x19, x0
	adrp	x0, #2068480  // str "dataControllerWithAwemeId:"
	add	x0, x0, #2848
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #2187264
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	str	x26, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L20c760
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	L20c764
	mov	x19, x0
	cmp	w1, #1
	b.ne	L20c9dc
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L20c760:
	mov	x26, #0
L20c764:
	adrp	x1, #2068480  // str "myUpvote"
	add	x1, x1, #2880
	mov	x0, x26
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L20c7a0
	mov	x0, x27
	bl	sub_20de8c
	cbz	w0, L20c7a0
	ldr	x8, [x23, #16]
	mov	x0, x23
	mov	x1, x27
	b	L20c8e4
L20c7a0:
	adrp	x0, #2068480  // str "refreshWithInsertId:completion:"
	add	x0, x0, #2912
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x26
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L20c8d8
	str	x28, [sp, #24]
	sub	x8, x29, #136
	stp	xzr, x8, [x29, #-136]
	nop
	ldr	d0, #344340
	stur	d0, [x29, #-120]
	sturb	wzr, [x29, #-112]
	adrp	x19, #1835008
	ldr	x19, [x19, #768]
	stur	x19, [x29, #-192]
	adr	x9, #5928
	nop
	stur	d8, [x29, #-184]
	adrp	x10, #1925120
	add	x10, x10, #432
	stp	x9, x10, [x29, #-176]
	stur	x8, [x29, #-144]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x28, x0
	stur	x0, [x29, #-160]
	mov	x0, x23
	bl	imp_objc_retain
	stur	x0, [x29, #-152]
	stur	x19, [x29, #-232]
	stur	d8, [x29, #-224]
	adr	x8, #5988
	nop
	adrp	x9, #1900544
	add	x9, x9, #2752
	stp	x8, x9, [x29, #-216]
	sub	x0, x29, #192
	bl	imp_objc_retain
	mov	x21, x0
	stur	x0, [x29, #-200]
	sub	x0, x29, #232
	bl	imp_objc_retainBlock
	mov	x19, x0
	mov	x0, x28
	mov	x1, x20
	mov	x2, #0
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #1835008
	ldr	x1, [x1, #808]
	mov	x2, x21
	bl	imp_dispatch_after
L20c89c:
	ldr	x28, [sp, #24]
	sub	x0, x29, #232
	bl	imp_objc_release
	ldur	x0, [x29, #-200]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x0, [x29, #-152]
	bl	imp_objc_release
	ldur	x0, [x29, #-160]
	bl	imp_objc_release
	sub	x0, x29, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	L20c8e8
L20c8d8:
	ldr	x8, [x23, #16]
	mov	x0, x23
	mov	x1, #0
L20c8e4:
	blr	x8
L20c8e8:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x26, [sp, #48]
L20c8fc:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x25, [sp, #32]
L20c950:
	mov	x0, x28
L20c954:
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	sp, sp, #400
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
	mov	x19, x0
	cmp	w1, #1
	b.ne	L20c9d0
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x21, #16]
	mov	x0, x21
	blr	x8
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L20c89c
	mov	x19, x0
	bl	imp_objc_end_catch
L20c9d0:
	sub	x0, x29, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
L20c9dc:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20c9e8   
sub_20c9e8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #928
	adrp	x8, #1835008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x8, [x0, #48]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbnz	w9, L20d0f8
	mov	x27, x0
	mov	w9, #1
	strb	w9, [x8, #24]
	adrp	x8, #2211840
	ldr	x0, [x8, #2784]
	adrp	x8, #2187264
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2211840
	ldr	x0, [x8, #3096]
	adrp	x8, #2191360
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1835008
	ldr	x8, [x8, #768]
	str	x8, [sp, #352]
	nop
	ldr	d0, #342976
	str	d0, [sp, #360]
	adr	x8, #1708
	nop
	adrp	x9, #1916928
	add	x9, x9, #1696
	stp	x8, x9, [sp, #368]
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #384]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	str	x0, [sp, #392]
	ldr	x0, [x27, #32]
	adrp	x1, #2068480  // str "dataSource"
	add	x1, x1, #2240
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x26, #2211840
	ldr	x0, [x26, #2592]
	adrp	x8, #2187264
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2187264
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	str	x19, [sp, #64]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20cbb4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2187264
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20cbac
	mov	x25, x0
	ldr	x8, [sp, #304]
	ldr	x19, [x8]
L20cb50:
	mov	x21, #0
L20cb54:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L20cb6c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L20cb6c:
	ldr	x8, [sp, #296]
	ldr	x1, [x8, x21, lsl #3]
	ldr	x8, [sp, #368]
	add	x0, sp, #352
	blr	x8
	add	x21, x21, #1
	cmp	x21, x25
	b.lo	L20cb54
	add	x2, sp, #288
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L20cb50
L20cbac:
	mov	x0, x20
	bl	imp_objc_release
L20cbb4:
	ldr	x0, [x27, #32]
	adrp	x1, #2068480  // str "dataControllers"
	add	x1, x1, #2272
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2211840
	ldr	x0, [x8, #3216]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	str	x19, [sp, #80]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20cc18
	ldr	x0, [x26, #2592]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #80]
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20ccc0
L20cc18:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2187264
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #224
	add	x3, sp, #656
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20ccb8
	mov	x25, x0
	ldr	x8, [sp, #240]
	ldr	x19, [x8]
L20cc5c:
	mov	x21, #0
L20cc60:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L20cc78
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L20cc78:
	ldr	x8, [sp, #232]
	ldr	x1, [x8, x21, lsl #3]
	ldr	x8, [sp, #368]
	add	x0, sp, #352
	blr	x8
	add	x21, x21, #1
	cmp	x21, x25
	b.lo	L20cc60
	add	x2, sp, #224
	add	x3, sp, #656
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L20cc5c
L20ccb8:
	mov	x0, x20
	bl	imp_objc_release
L20ccc0:
	ldr	x0, [x27, #32]
	adrp	x1, #2068480  // str "dataControllerMap"
	add	x1, x1, #2304
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x21, #2211840
	ldr	x0, [x21, #2584]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	str	x19, [sp, #72]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20cdbc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	adrp	x8, #2195456
	ldr	x1, [x8, #32]  // sel allValues
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2187264
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	add	x3, sp, #528
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20cdb4
	mov	x25, x0
	ldr	x8, [sp, #176]
	ldr	x19, [x8]
L20cd58:
	mov	x26, #0
L20cd5c:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L20cd74
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L20cd74:
	ldr	x8, [sp, #168]
	ldr	x1, [x8, x26, lsl #3]
	ldr	x8, [sp, #368]
	add	x0, sp, #352
	blr	x8
	add	x26, x26, #1
	cmp	x26, x25
	b.lo	L20cd5c
	add	x2, sp, #160
	add	x3, sp, #528
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L20cd58
L20cdb4:
	mov	x0, x20
	bl	imp_objc_release
L20cdbc:
	adrp	x8, #2187264
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbnz	x0, L20cf4c
	ldr	x0, [x21, #2584]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #72]
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20cf4c
	ldr	x20, [x27, #32]
	adrp	x0, #2068480  // str "dataControllerWithAwemeID:"
	add	x0, x0, #2336
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2187264
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L20cf4c
	stp	x22, x28, [sp, #32]
	str	x23, [sp, #48]
	mov	x23, x27
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2191360
	ldr	x1, [x8, #3728]  // sel allKeys
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2187264
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #400
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20cf38
	mov	x22, x0
	ldr	x8, [sp, #112]
	ldr	x27, [x8]
	adrp	x20, #2211840
	adrp	x25, #2068480  // str "dataControllerWithAwemeID:"
	add	x25, x25, #2336
L20ce88:
	mov	x19, #0
L20ce8c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L20cea4
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L20cea4:
	ldr	x8, [sp, #104]
	ldr	x26, [x8, x19, lsl #3]
	ldr	x0, [x20, #2632]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20cf0c
	ldr	x21, [x23, #32]
	mov	x0, x25
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #368]
	add	x0, sp, #352
	mov	x1, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
L20cf0c:
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L20ce8c
	add	x2, sp, #96
	add	x3, sp, #400
	mov	x0, x28
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L20ce88
L20cf38:
	mov	x0, x28
	bl	imp_objc_release
	mov	x27, x23
	ldp	x28, x23, [sp, #40]
	ldr	x22, [sp, #32]
L20cf4c:
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x26, #2211840
	adrp	x25, #2187264
	ldr	x21, [sp, #64]
	cbnz	x0, L20d020
	adrp	x8, #2211840
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20d020
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L20d020
	adrp	x8, #4440064
	ldr	w9, [x8, #3608]
	add	w10, w9, #1
	str	w10, [x8, #3608]
	cmp	w9, #1
	b.gt	L20d020
	ldr	x20, [x26, #2560]
	adrp	x8, #2187264
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x22
	mov	x22, x0
	ldr	x1, [x25, #2712]
	str	x0, [sp]
	adrp	x2, #2068480  // str "reposts: items are %@ \u2014 no video found in them"
	add	x2, x2, #2368
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x22, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x21, [sp, #64]
	bl	imp_objc_release
L20d020:
	ldr	x20, [x26, #2560]
	ldrb	w8, [x27, #56]
	adrp	x9, #2064384  // str "next page"
	add	x9, x9, #2432
	adrp	x10, #2064384  // str "refresh"
	add	x10, x10, #2464
	cmp	w8, #0
	csel	x19, x10, x9, eq
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x26, x22
	mov	x22, x0
	adrp	x8, #2207744
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L20d088
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	b	L20d08c
L20d088:
	mov	x0, #0
L20d08c:
	ldr	x1, [x25, #2712]
	stp	x22, x0, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2064384  // str "reposts: %@ gave %lu videos (%lu items)"
	add	x2, x2, #2400
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [x27, #40]
	ldr	x8, [x0, #16]
	mov	x1, x28
	blr	x8
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x0, sp, #352
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L20d0f8:
	ldur	x8, [x29, #-96]
	adrp	x9, #1830912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20d130
	add	sp, sp, #928
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L20d130:
	bl	imp___stack_chk_fail

// @function 20d134   
sub_20d134:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x1
	mov	w1, #2
	bl	sub_20d32c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L20d1b4
	adrp	x1, #2019328  // str "awemeId"
	add	x1, x1, #1728
	mov	x0, x19
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2187264
	ldr	x21, [x8, #1904]  // sel description
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L20d1bc
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	b	L20d1f4
L20d1b4:
	mov	x21, #0
	b	L20d258
L20d1bc:
	adrp	x1, #2048000  // str "awemeID"
	add	x1, x1, #1920
	mov	x0, x19
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
L20d1f4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2183168
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L20d258
	ldr	x0, [x20, #32]
	adrp	x8, #2183168
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20d258
	ldr	x0, [x20, #32]
	adrp	x8, #2183168
	ldr	x22, [x8, #3936]  // sel addObject:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, #40]
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
L20d258:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 20d278   
sub_20d278:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 20d2bc   
sub_20d2bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 20d2f0   
sub_20d2f0:
	ldr	x1, [x0, #32]
	adrp	x0, #1830912
	ldr	x0, [x0, #808]
	b	imp_dispatch_async

// @function 20d300   
sub_20d300:
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L20d314
	ret
L20d314:
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	mov	x1, #0
	br	x2

// @function 20d32c   
sub_20d32c:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x21, x1
	adrp	x8, #1830912
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2015232  // str "AWEAwemeModel"
	add	x0, x0, #1600
	bl	imp_NSClassFromString
	mov	x26, #0
	cbz	x19, L20d68c
	mov	x22, x0
	cbz	x0, L20d68c
	adrp	x8, #2183168
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L20d3b0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	b	L20d68c
L20d3b0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	adrp	x8, #1941504  // str "aweme"
	add	x8, x8, #2912
	stp	q0, q0, [sp, #16]
	adrp	x9, #1941504  // str "awemeModel"
	add	x9, x9, #2944
	adrp	x10, #2007040  // str "item"
	add	x10, x10, #3616
	stp	x8, x9, [sp, #88]
	adrp	x8, #1941504  // str "model"
	add	x8, x8, #2880
	adrp	x9, #2064384  // str "feedItem"
	add	x9, x9, #2528
	stp	x10, x8, [sp, #104]
	adrp	x8, #2064384  // str "originAweme"
	add	x8, x8, #2560
	adrp	x10, #2064384  // str "upvoteAweme"
	add	x10, x10, #2592
	stp	x9, x8, [sp, #120]
	str	x10, [sp, #136]
	adrp	x8, #2207744
	ldr	x0, [x8, #2592]
	adrp	x8, #2183168
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2183168
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20d4d4
	ldr	x8, [sp, #32]
	ldr	x25, [x8]
L20d454:
	mov	x28, #0
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L20d460:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L20d478
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L20d478:
	ldr	x8, [sp, #24]
	ldr	x1, [x8, x28, lsl #3]
	mov	x0, x19
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20d67c
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L20d460
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L20d454
L20d4d4:
	mov	x0, x23
	bl	imp_objc_release
	subs	w21, w21, #1
	b.lt	L20d688
	adrp	x8, #2207744
	ldr	x0, [x8, #2632]
	adrp	x8, #2183168
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20d688
	adrp	x8, #2207744
	ldr	x0, [x8, #2576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20d688
	mov	x0, x19
	bl	imp_object_getClass
	cbz	x0, L20d688
	mov	x23, x0
	str	w21, [sp, #8]
	adrp	x28, #2207744
	adrp	x27, #2207744
L20d550:
	ldr	x0, [x28, #3864]
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.eq	L20d688
	str	wzr, [sp, #12]
	add	x1, sp, #12
	mov	x0, x23
	bl	imp_class_copyIvarList
	mov	x24, x0
	ldr	w8, [sp, #12]
	cbz	w8, L20d65c
	mov	x21, #0
L20d584:
	ldr	x0, [x24, x21, lsl #3]
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L20d640
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L20d640
	ldr	x1, [x24, x21, lsl #3]
	mov	x0, x19
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	ccmp	x0, x19, #4, ne
	b.eq	L20d644
	ldr	x0, [x28, #3864]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L20d644
	ldr	x0, [x27, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20d644
	adrp	x8, #2207744
	ldr	x0, [x8, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20d644
	mov	x0, x25
	ldr	w1, [sp, #8]
	bl	sub_20d32c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L20d644
	b	L20d6d0
L20d640:
	mov	x25, #0
L20d644:
	mov	x0, x25
	bl	imp_objc_release
	add	x21, x21, #1
	ldr	w8, [sp, #12]
	cmp	x21, x8
	b.lo	L20d584
L20d65c:
	mov	x0, x24
	bl	imp_free
	mov	x0, x23
	bl	imp_class_getSuperclass
	mov	x23, x0
	mov	x26, #0
	cbnz	x0, L20d550
	b	L20d68c
L20d67c:
	mov	x0, x23
L20d680:
	bl	imp_objc_release
	b	L20d68c
L20d688:
	mov	x26, #0
L20d68c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1830912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20d6e4
	mov	x0, x26
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L20d6d0:
	mov	x26, x0
	mov	x0, x24
	bl	imp_free
	mov	x0, x25
	b	L20d680
L20d6e4:
	bl	imp___stack_chk_fail

// @function 20d6e8   
sub_20d6e8:
	ldp	x2, x1, [x0, #40]
	ldr	x8, [x0, #32]
	ldrb	w3, [x0, #56]
	mov	x0, x8
	b	sub_20c178

// @function 20d6fc   
sub_20d6fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x0, #2064384  // str "TTKUpvoteService"
	add	x0, x0, #2720
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x21, [x8, #1032]  // sel sharedService
	adrp	x8, #2183168
	ldr	x19, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L20d758
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L20d75c
L20d758:
	mov	x20, #0
L20d75c:
	adrp	x8, #2207744
	ldr	x21, [x8, #1040]  // sel repostDeleter
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L20d794
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, L20d7dc
L20d794:
	adrp	x0, #2064384  // str "TTKRepostDeleter"
	add	x0, x0, #2752
	bl	imp_NSClassFromString
	mov	x21, x0
	adrp	x8, #2183168
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L20d7d8
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L20d7dc
L20d7d8:
	mov	x21, #0
L20d7dc:
	adrp	x0, #2064384  // str "deleteWithModel:"
	add	x0, x0, #2784
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x21, xzr, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 20d82c   
sub_20d82c:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4435968
	ldr	x9, [x8, #3456]
	cbz	x9, L20d864
	sub	x9, x9, #1
	str	x9, [x8, #3456]
L20d864:
	cbz	x19, L20d888
	ldp	x0, x1, [x20, #32]
	ldr	x2, [x20, #48]
	mov	x3, x19
	bl	sub_20d93c
	tbz	w0, #0, L20d898
	mov	w1, #12032
	movk	w1, #22888, lsl #16
	b	L20d8a0
L20d888:
	adrp	x8, #4435968
	ldr	x9, [x8, #3480]
	add	x9, x9, #1
	str	x9, [x8, #3480]
L20d898:
	mov	w1, #61568
	movk	w1, #762, lsl #16
L20d8a0:
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #1830912
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #339332
	adr	x8, #1252
	nop
	str	d0, [sp, #8]
	adrp	x9, #1921024
	add	x9, x9, #336
	stp	x8, x9, [sp, #16]
	ldr	x0, [x20, #56]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldp	x0, x8, [x20, #64]
	str	x8, [sp, #48]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldrb	w8, [x20, #80]
	strb	w8, [sp, #56]
	adrp	x1, #1830912
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 20d93c   
sub_20d93c:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x22, x3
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
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #2064384  // str "TTKUpvoteDataControllerDeleteModel"
	add	x0, x0, #2976
	bl	imp_NSClassFromString
	mov	w24, #0
	cbz	x22, L20dc48
	cbz	x0, L20dc48
	str	x21, [sp, #8]
	adrp	x8, #2183168
	ldr	x26, [x8, #3184]  // sel new
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2191360
	ldr	x25, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2064384  // str "upvote"
	add	x3, x3, #3008
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x3, #1941504  // str "awemeModel"
	add	x3, x3, #2944
	mov	x0, x23
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x28, #2207744
	ldr	x0, [x28, #2576]
	adrp	x8, #2183168
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x3, #2064384  // str "notShowToast"
	add	x3, x3, #3040
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x1, #2064384  // str "carrierType"
	add	x1, x1, #3072
	mov	x0, x22
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2183168
	ldr	x27, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x27
	bl	imp_objc_msgSend
	cbz	w0, L20dac8
	ldr	x28, [x28, #2576]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2187264
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x3, #2064384  // str "upvoteType"
	add	x3, x3, #3104
	mov	x0, x23
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
L20dac8:
	adrp	x0, #2064384  // str "TTKUpvoteTrackContext"
	add	x0, x0, #3136
	bl	imp_NSClassFromString
	cbz	x0, L20db04
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x3, #2064384  // str "trackerContext"
	add	x3, x3, #3168
	mov	x0, x23
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L20db04:
	add	x8, sp, #136
	stp	xzr, x8, [sp, #136]
	nop
	ldr	d0, #339416
	str	d0, [sp, #152]
	strb	wzr, [sp, #160]
	adrp	x28, #1830912
	ldr	x28, [x28, #768]
	str	x28, [sp, #96]
	nop
	ldr	d8, #338708
	adr	x9, #1136
	nop
	adrp	x10, #1921024
	add	x10, x10, #480
	str	d8, [sp, #104]
	stp	x9, x10, [sp, #112]
	str	x8, [sp, #128]
	str	x28, [sp, #56]
	str	d8, [sp, #64]
	adr	x8, #1216
	nop
	adrp	x21, #1896448
	add	x21, x21, #2752
	stp	x8, x21, [sp, #72]
	add	x0, sp, #96
	bl	imp_objc_retain
	mov	x26, x0
	str	x0, [sp, #88]
	add	x0, sp, #56
	bl	imp_objc_retainBlock
	mov	x27, x0
	adrp	x3, #2064384  // str "completion"
	add	x3, x3, #3200
	mov	x0, x23
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4435968
	ldr	x9, [x8, #3456]
	add	x9, x9, #1
	str	x9, [x8, #3456]
	adrp	x0, #2064384  // str "deleteWithModel:"
	add	x0, x0, #2784
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	x1, #20480
	movk	x1, #56534, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	str	x28, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #1184
	nop
	stp	x8, x21, [sp, #32]
	str	x26, [sp, #48]
	adrp	x1, #1830912
	ldr	x1, [x1, #808]
	add	x2, sp, #16
	bl	imp_dispatch_after
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	add	x0, sp, #56
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	add	x0, sp, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x24
	bl	imp_objc_release
	mov	w24, #1
L20dc3c:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x21, [sp, #8]
L20dc48:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
	b	L20dcf0
	mov	x28, x1
	mov	x27, x0
	cmp	w28, #1
	b.ne	L20dcf8
	mov	x0, x27
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L20db04
	mov	x28, x1
	mov	x27, x0
	cmp	w28, #1
	b.ne	L20dcf8
	mov	x0, x27
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L20dac8
	b	L20dcf0
	mov	x28, x1
	mov	x27, x0
	add	x0, sp, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	L20dcf8
L20dcf0:
	mov	x28, x1
	mov	x27, x0
L20dcf8:
	cmp	w28, #1
	b.ne	L20dd98
	mov	x0, x27
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2207744
	ldr	x25, [x8, #2560]
	adrp	x8, #2187264
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2183168
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2064384  // str "reposts: delete failed %@"
	add	x2, x2, #3232
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4435968
	ldr	x9, [x8, #3456]
	cbz	x9, L20dd6c
	sub	x9, x9, #1
	str	x9, [x8, #3456]
L20dd6c:
	adrp	x8, #4435968
	ldr	x9, [x8, #3464]
	add	x9, x9, #1
	str	x9, [x8, #3464]
	mov	x0, x24
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	w24, #0
	b	L20dc3c
	mov	x27, x0
	bl	imp_objc_end_catch
L20dd98:
	mov	x0, x27
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20dda4   
sub_20dda4:
	ldp	x2, x8, [x0, #40]
	add	x1, x8, #1
	ldr	x8, [x0, #32]
	ldrb	w3, [x0, #56]
	mov	x0, x8
	b	sub_20c178

// @function 20ddbc   
sub_20ddbc:
	ldr	x8, [x0, #32]
	ldrb	w2, [x0, #40]
	mov	x0, x8
	mov	w1, #0
	b	sub_208b80

// @function 20ddd0   
sub_20ddd0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_2088c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2064384  // str "dataControllerWithAwemeID:"
	add	x0, x0, #2336
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #2183168
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L20de40
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L20de44
L20de40:
	mov	x21, #0
L20de44:
	adrp	x1, #2064384  // str "myUpvote"
	add	x1, x1, #2880
	mov	x0, x21
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 20de8c   
sub_20de8c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x1, #2064384  // str "upvoteID"
	add	x1, x1, #2944
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2207744
	ldr	x0, [x8, #2632]
	adrp	x8, #2183168
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2183168
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L20def8
	adrp	x8, #2183168
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
	b	L20defc
L20def8:
	mov	w20, #0
L20defc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 20df14   
sub_20df14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x8, [x0, #48]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L20df3c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L20df3c:
	mov	x19, x0
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	adrp	x1, #2064384  // str "myUpvote"
	add	x1, x1, #2880
	bl	sub_20bd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x19, [x19, #40]
	bl	sub_20de8c
	cmp	w0, #0
	csel	x1, x20, xzr, ne
	ldr	x8, [x19, #16]
	mov	x0, x19
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 20df90   
sub_20df90:
	ldr	x1, [x0, #32]
	adrp	x0, #1830912
	ldr	x0, [x0, #808]
	b	imp_dispatch_async

// @function 20dfa0   
sub_20dfa0:
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L20dfb4
	ret
L20dfb4:
	mov	w9, #1
	strb	w9, [x8, #24]
	adrp	x8, #4435968
	ldr	x9, [x8, #3456]
	cbz	x9, L20dfd0
	sub	x9, x9, #1
	str	x9, [x8, #3456]
L20dfd0:
	adrp	x8, #4435968
	cbz	w1, L20dff0
	mov	x9, #0
	adrp	x10, #4435968
	ldr	x11, [x10, #3472]
	add	x11, x11, #1
	str	x11, [x10, #3472]
	b	L20e008
L20dff0:
	adrp	x9, #4435968
	ldr	x10, [x9, #3464]
	add	x10, x10, #1
	str	x10, [x9, #3464]
	ldr	x9, [x8, #3488]
	add	x9, x9, #1
L20e008:
	str	x9, [x8, #3488]
	mov	x0, #0
	b	sub_20b7b8

// @function 20e014   
sub_20e014:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #1826816
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #337424
	adr	x8, #72
	nop
	str	d0, [sp, #16]
	adrp	x9, #1892352
	add	x9, x9, #2752
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #1826816
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 20e07c   
sub_20e07c:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	mov	w1, #1
	br	x2

// @function 20e08c   
sub_20e08c:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	mov	w1, #0
	br	x2

// @function 20e09c   
sub_20e09c:
	ldp	x8, x1, [x0, #32]
	ldr	w2, [x0, #48]
	mov	x0, x8
	b	sub_209354

// @function 20e0ac   
sub_20e0ac:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2203648
	ldr	x19, [x8, #2632]
	adrp	x0, #2060288  // str "\u0413\u043e\u0442\u043e\u0432\u043e \u00b7 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c: %lu"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4431872
	ldr	x8, [x8, #3464]
	adrp	x9, #2183168
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_209280
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 20e128   
sub_20e128:
	ldp	x8, x1, [x0, #32]
	ldr	w9, [x0, #48]
	add	w2, w9, #1
	mov	x0, x8
	b	sub_209354

// @function 20e13c   
sub_20e13c:
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	mov	w2, #0
	b	sub_209354

// @function 20e14c   
sub_20e14c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #2060288  // str "AWEAwemeInteractionManager"
	add	x0, x0, #3552
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2060288  // str "pictureInPicture:enterFrom:enterMethod:panelSource:completion:"
	add	x0, x0, #3584
	bl	imp_NSSelectorFromString
	cbz	x19, L20e1f0
	mov	x21, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L20e1f0
	adrp	x8, #4431872
	ldr	x3, [x8, #3552]
	nop
	ldr	x4, [x8, #3560]
	nop
	ldr	x5, [x8, #3568]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	mov	x6, #0
	bl	imp_objc_msgSend
	adrp	x8, #2179072
	ldr	x1, [x8, #2712]  // sel log:
L20e1dc:
	adrp	x8, #2203648
	ldr	x0, [x8, #2560]
	adrp	x2, #2060288  // str "pip: followed to the next video"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
L20e1f0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
	mov	x20, x0
	cmp	w1, #1
	b.ne	L20e28c
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2203648
	ldr	x21, [x8, #2560]
	adrp	x8, #2183168
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2060288  // str "pip: re-enter failed %@"
	add	x2, x2, #3616
	mov	x0, x21
	mov	x21, x1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	x1, x21
	b	L20e1dc
	mov	x20, x0
	bl	imp_objc_end_catch
L20e28c:
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20e298   
sub_20e298:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L20e3c0
	adrp	x0, #1675264
	add	x0, x0, #1312
	bl	imp_objc_getClass
	cbz	x0, L20e330
	mov	x19, x0
	adrp	x0, #2060288  // str "enableSelfRepost"
	add	x0, x0, #3712
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getClassMethod
	cbz	x0, L20e330
	str	wzr, [sp, #12]
	add	x1, sp, #12
	mov	w2, #4
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #12]
	cmp	w8, #99
	b.eq	L20e304
	cmp	w8, #66
	b.ne	L20e330
L20e304:
	adrp	x0, #1675264
	add	x0, x0, #1312
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #2203648
	ldr	x1, [x8, #1064]  // sel enableSelfRepost
	adr	x2, #180
	nop
	adrp	x3, #4431872
	add	x3, x3, #3624
	bl	imp_MSHookMessageEx
L20e330:
	adrp	x0, #1675264
	add	x0, x0, #1360
	bl	imp_objc_getClass
	cbz	x0, L20e3c0
	mov	x19, x0
	adrp	x0, #2060288  // str "canCreateRepostWithAvailabilityCheckerModel:"
	add	x0, x0, #3744
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L20e3c0
	mov	x19, x0
	bl	imp_method_getNumberOfArguments
	cmp	w0, #3
	b.ne	L20e3c0
	str	wzr, [sp, #8]
	add	x1, sp, #8
	mov	x0, x19
	mov	w2, #4
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #8]
	cmp	w8, #99
	b.eq	L20e398
	cmp	w8, #66
	b.ne	L20e3c0
L20e398:
	adrp	x0, #1675264
	add	x0, x0, #1360
	bl	imp_objc_getClass
	adrp	x8, #2203648
	ldr	x1, [x8, #1072]  // sel canCreateRepostWithAvailabilityCheckerModel:
	adr	x2, #108
	nop
	adrp	x3, #4431872
	add	x3, x3, #3632
	bl	imp_MSHookMessageEx
L20e3c0:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 20e3d0   
sub_20e3d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	bl	sub_20e688
	tbz	w0, #0, L20e3fc
	mov	w0, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L20e3fc:
	adrp	x8, #4431872
	ldr	x2, [x8, #3624]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 20e418   
sub_20e418:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4431872
	ldr	x8, [x8, #3632]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	tbz	w0, #0, L20e468
	mov	w21, #1
	b	L20e628
L20e468:
	bl	sub_20e688
	cbz	w0, L20e510
	adrp	x8, #2183168
	ldr	x21, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1937408  // str "awemeModel"
	add	x2, x2, #2944
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L20e61c
	adrp	x2, #1990656  // str "author"
	add	x2, x2, #448
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #2203648
	cbz	x0, L20e518
	ldr	x0, [x25, #2928]
	adrp	x8, #2179072
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #568]  // sel uidFromUser:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	b	L20e524
L20e510:
	mov	w21, #0
	b	L20e628
L20e518:
	mov	x22, #0
	adrp	x8, #2179072
	ldr	x23, [x8, #2720]  // sel shared
L20e524:
	ldr	x0, [x25, #2928]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2183168
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2179072
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L20e5fc
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L20e5fc
	adrp	x8, #2179072
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbz	w24, #0, L20e61c
	adrp	x8, #4431872
	ldr	w9, [x8, #3640]
	add	w10, w9, #1
	str	w10, [x8, #3640]
	cmp	w9, #2
	b.gt	L20e5f4
	adrp	x8, #2203648
	ldr	x0, [x8, #2560]
	adrp	x8, #2179072
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2060288  // str "own repost: \u00ab\u0420\u0435\u043f\u043e\u0441\u0442\u00bb allowed for your own video"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
L20e5f4:
	mov	w21, #1
	b	L20e620
L20e5fc:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L20e614:
	mov	x0, x20
	bl	imp_objc_release
L20e61c:
	mov	w21, #0
L20e620:
	mov	x0, x20
	bl	imp_objc_release
L20e628:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
	b	L20e66c
	b	L20e66c
	cmp	w1, #1
	b.ne	L20e680
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L20e61c
L20e66c:
	cmp	w1, #1
	b.ne	L20e680
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L20e614
L20e680:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20e688   
sub_20e688:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2203648
	ldr	x0, [x8, #2568]
	adrp	x8, #2179072
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2060288  // str "repost.own"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L20e6f8
	adrp	x8, #2183168
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L20e6fc
L20e6f8:
	mov	w20, #1
L20e6fc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 20e714   
sub_20e714:
	adrp	x0, #1929216  // str "fonts"
	add	x0, x0, #2592
	b	sub_20ce8

// @function 20e720   
sub_20e720:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #1826816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x8, #1978368  // str "ttf"
	add	x8, x8, #1984
	adrp	x9, #1978368  // str "otf"
	add	x9, x9, #2848
	stp	x8, x9, [sp, #128]
	adrp	x8, #1978368  // str "ttc"
	add	x8, x8, #2880
	adrp	x9, #1978368  // str "otc"
	add	x9, x9, #3104
	stp	x8, x9, [sp, #144]
	adrp	x8, #2203648
	ldr	x0, [x8, #2592]
	adrp	x8, #2179072
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #128
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2179072
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #160
	stp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L20e940
	ldr	x8, [sp, #80]
	adrp	x9, #2183168
	adrp	x10, #2183168
	adrp	x11, #2179072
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #2183168
	adrp	x12, #2183168
L20e7f0:
	mov	x19, #0
	ldr	x9, [x9, #352]
	str	x9, [sp, #48]
	ldr	x25, [x10, #1960]
	ldr	x26, [x11, #3864]
	ldr	x27, [x8, #2000]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	ldr	x28, [x12, #2008]
L20e814:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	ldr	x9, [sp, #40]
	cmp	x8, x9
	b.eq	L20e830
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L20e830:
	ldr	x8, [sp, #72]
	ldr	x20, [x8, x19, lsl #3]
	adrp	x0, #1929216  // str "fonts"
	add	x0, x0, #2592
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2203648
	ldr	x0, [x8, #2632]
	ldp	x1, x8, [sp, #48]
	stp	x8, x20, [sp]
	adrp	x2, #1978368  // str "emoji-%@.%@"
	add	x2, x2, #3136
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2203648
	ldr	x0, [x8, #2776]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w20, #0, L20e944
	mov	x0, x21
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x24, x19
	b.ne	L20e814
	add	x2, sp, #64
	add	x3, sp, #160
	ldp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2183168
	adrp	x10, #2183168
	adrp	x11, #2179072
	adrp	x8, #2183168
	adrp	x12, #2183168
	cbnz	x0, L20e7f0
L20e940:
	mov	x21, #0
L20e944:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1826816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20e990
	mov	x0, x21
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	b	imp_objc_autoreleaseReturnValue
L20e990:
	bl	imp___stack_chk_fail

// @function 20e994   
sub_20e994:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #2060288  // str "AppleColorEmoji"
	add	x0, x0, #3840
	nop
	ldr	d0, #1047260
	mov	x1, #0
	bl	imp_CTFontCreateWithName
	mov	x19, x0
	nop
	ldr	d0, #337568
	mov	x1, #0
	bl	sub_20e9f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x19, L20e9e4
	mov	x0, x19
	bl	imp_CFRelease
L20e9e4:
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 20e9f4   
sub_20e9f4:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x0
	mov	w8, #55357
	movk	w8, #56832, lsl #16
	stp	wzr, w8, [sp, #40]
	cbz	x0, L20eb68
	mov	x19, x1
	str	q0, [sp]
	add	x1, sp, #44
	add	x2, sp, #40
	mov	x0, x22
	mov	w3, #2
	bl	imp_CTFontGetGlyphsForCharacters
	ldrh	w8, [sp, #40]
	cmp	w8, #0
	ccmp	w0, #0, #4, ne
	b.ne	L20ea58
	mov	x22, #0
	b	L20eb68
L20ea58:
	ldr	q0, [sp]
	fcvtzu	x21, d0
	mul	x25, x21, x21
	lsl	x0, x25, #2
	mov	w1, #1
	bl	imp_calloc
	mov	x20, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x23, x0
	lsl	x4, x21, #2
	mov	x0, x20
	mov	x1, x21
	mov	x2, x21
	mov	w3, #8
	mov	x5, x23
	mov	w6, #1
	bl	imp_CGBitmapContextCreate
	mov	x21, x0
	mov	x0, x23
	bl	imp_CGColorSpaceRelease
	cbz	x21, L20eb40
	nop
	ldr	q0, #1047024
	ldr	q1, [sp]
	fmul	v0.2d, v0.2d, v1.d[0]
	str	q0, [sp, #16]
	add	x1, sp, #40
	add	x2, sp, #16
	mov	x0, x22
	mov	w3, #1
	mov	x4, x21
	bl	imp_CTFontDrawGlyphs
	mov	x24, #0
	cbz	x25, L20eaf8
	add	x8, x20, #3
L20eae4:
	ldrb	w9, [x8], #4
	cmp	w9, #24
	cinc	x24, x24, hi
	subs	x25, x25, #1
	b.ne	L20eae4
L20eaf8:
	mov	x0, x21
	bl	imp_CGBitmapContextCreateImage
	cbz	x0, L20eb4c
	mov	x23, x0
	adrp	x8, #2203648
	ldr	x0, [x8, #2664]
	adrp	x8, #2195456
	ldr	x1, [x8, #408]  // sel imageWithCGImage:scale:orientation:
	fmov	d0, #1.00000000
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_CGImageRelease
	b	L20eb50
L20eb40:
	mov	x22, #0
	mov	x24, #0
	b	L20eb58
L20eb4c:
	mov	x22, #0
L20eb50:
	mov	x0, x21
	bl	imp_CGContextRelease
L20eb58:
	mov	x0, x20
	bl	imp_free
	cbz	x19, L20eb68
	str	x24, [x19]
L20eb68:
	mov	x0, x22
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 20eb88   
sub_20eb88:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	str	xzr, [sp, #8]
	cbz	x0, L20ebcc
	nop
	ldr	d0, #337084
	add	x1, sp, #8
	bl	sub_20ebf4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #8]
	cmp	x8, #40
	csel	x0, x0, xzr, hi
	b	L20ebd0
L20ebcc:
	mov	x19, #0
L20ebd0:
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_autoreleaseReturnValue

// @function 20ebf4   
sub_20ebf4:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	v8.16b, v0.16b
	bl	imp_CTFontManagerCreateFontDescriptorsFromURL
	cbz	x0, L20ec98
	mov	x19, x0
	bl	imp_CFArrayGetCount
	cmp	x0, #1
	b.lt	L20eca0
	mov	x21, #0
	nop
	ldr	d0, #335052
	fmul	d9, d8, d0
L20ec3c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_CFArrayGetValueAtIndex
	mov	v0.16b, v9.16b
	mov	x1, #0
	bl	imp_CTFontCreateWithFontDescriptor
	mov	x23, x0
	mov	v0.16b, v8.16b
	mov	x1, x20
	bl	sub_20e9f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x23, L20ec7c
	mov	x0, x23
	bl	imp_CFRelease
L20ec7c:
	mov	x0, x19
	bl	imp_CFArrayGetCount
	cbnz	x22, L20eca4
	add	x21, x21, #1
	cmp	x21, x0
	b.lt	L20ec3c
	b	L20eca4
L20ec98:
	mov	x22, #0
	b	L20ecac
L20eca0:
	mov	x22, #0
L20eca4:
	mov	x0, x19
	bl	imp_CFRelease
L20ecac:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 20ecc8   
sub_20ecc8:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2203648
	ldr	x0, [x8, #2888]
	adrp	x8, #2191360
	ldr	x1, [x8, #2368]  // sel dataWithContentsOfURL:options:error:
	mov	x2, x19
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L20ed20
	mov	x0, x20
	bl	sub_215cb4
	tbz	w0, #0, L20ed28
L20ed20:
	mov	w21, #0
	b	L20eda0
L20ed28:
	str	xzr, [sp, #24]
	mov	x8, #4634204016564240384
	fmov	d0, x8
	add	x1, sp, #24
	mov	x0, x19
	bl	sub_20ebf4
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x8, #2203648
	ldr	x21, [x8, #2560]
	adrp	x8, #2183168
	ldr	x1, [x8, #416]  // sel lastPathComponent
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #24]
	adrp	x9, #2179072
	ldr	x1, [x9, #2712]  // sel log:
	stp	x0, x8, [sp]
	adrp	x2, #2060288  // str "emoji font: %@ paints %lu px of \ud83d\ude00"
	add	x2, x2, #3872
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	cmp	x8, #40
	cset	w21, hi
L20eda0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret

// @function 20edc8   
sub_20edc8:
	adrp	x8, #4431872
	ldr	x0, [x8, #3648]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 20edd4   
sub_20edd4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4435968
	ldr	x8, [x8, #16]
	cmn	x8, #1
	b.ne	L20ee04
L20edec:
	adrp	x8, #4431872
	ldr	x8, [x8, #3656]
	cmp	x8, #0
	cset	w0, ne
	ldp	x29, x30, [sp], #16
	ret
L20ee04:
	adrp	x0, #4435968
	add	x0, x0, #16
	adrp	x1, #1916928
	add	x1, x1, #560
	bl	imp_dispatch_once
	b	L20edec

// @function 20ee1c   
sub_20ee1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2203648
	ldr	x0, [x8, #2568]
	adrp	x8, #2179072
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1921024  // str "emoji.font"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2203648
	ldr	x0, [x8, #2632]
	adrp	x8, #2179072
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L20eed4
	adrp	x8, #2179072
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L20eed4
	adrp	x8, #4435968
	ldr	x8, [x8, #16]
	cmn	x8, #1
	b.ne	L20eef0
L20eec0:
	adrp	x8, #4431872
	ldr	x8, [x8, #3656]
	cmp	x8, #0
	cset	w20, eq
	b	L20eed8
L20eed4:
	mov	w20, #0
L20eed8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L20eef0:
	adrp	x0, #4435968
	add	x0, x0, #16
	adrp	x1, #1916928
	add	x1, x1, #560
	bl	imp_dispatch_once
	b	L20eec0

// @function 20ef08   
sub_20ef08:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	adrp	x8, #1826816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x26, #4431872
	ldr	x8, [x26, #3656]
	cbz	x8, L20efd0
	adrp	x22, #2228224
	add	x22, x22, #536
	ldr	x23, [x22]
	mov	x0, x22
	blr	x23
	ldrb	w8, [x0]
	tbnz	w8, #0, L20efd0
	adrp	x8, #2203648
	ldr	x0, [x8, #3112]
	adrp	x8, #2179072
	ldr	x28, [x8, #2928]  // sel class
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2179072
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L20efd0
	adrp	x8, #2228224
	ldr	x1, [x8]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L20f024
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	b	L20f5d8
L20efd0:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
L20efdc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #1826816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20f5e4
	mov	x0, x22
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	b	imp_objc_autoreleaseReturnValue
L20f024:
	str	x21, [sp, #88]
	adrp	x8, #2187264
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x26, #3656]
	adrp	x8, #2199552
	ldr	x21, [x8, #1080]  // sel postscriptName
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2174976
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	str	x1, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w27, L20f0a4
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x21, [sp, #88]
	mov	x27, x20
	b	L20f5d0
L20f0a4:
	str	x21, [sp, #72]
	adrp	x8, #2199552
	ldr	x24, [x8, #2632]
	adrp	x8, #2179072
	ldr	x21, [x8, #1616]  // sel pointSize
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2179072
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp, #8]
	str	x20, [sp]
	adrp	x2, #1982464  // str "%@|%.3f"
	add	x2, x2, #352
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4427776
	ldr	x0, [x8, #3664]
	adrp	x8, #2174976
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x20
	mov	x20, x0
	cbz	x0, L20f148
	adrp	x8, #2224128
	ldr	x1, [x8]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x21, [sp, #88]
	b	L20f5c0
L20f148:
	stp	x21, x20, [sp, #32]
	stp	x24, x27, [sp, #48]
	adrp	x8, #2179072
	ldr	x1, [x8, #1624]  // sel fontDescriptor
	mov	x0, x19
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1088]  // sel fontAttributes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1822720
	ldr	x8, [x8, #440]
	ldr	x2, [x8]
	adrp	x8, #2179072
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	str	x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1822720
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2174976
	ldr	x1, [x8, #3560]  // sel firstObject
	str	x20, [sp, #64]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2203648
	ldr	x0, [x8, #936]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L20f29c
	mov	x0, x20
	ldr	x24, [sp, #72]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x26, #3656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	ldr	x1, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w25, L20f29c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x21, [sp, #88]
	ldp	x24, x27, [sp, #48]
	b	L20f5ac
L20f29c:
	mov	x0, x22
	blr	x23
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #2179072
	ldr	x21, [x8, #520]  // sel hasPrefix:
	mov	x28, #0
	adrp	x2, #2056192  // str ".AppleColorEmoji"
	add	x2, x2, #3904
	ldr	x27, [sp, #56]
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20f2f0
	mov	x28, #0
	adrp	x2, #2056192  // str "AppleColorEmoji"
	add	x2, x2, #3840
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L20f3f0
L20f2f0:
	adrp	x8, #2199552
	ldr	x25, [x8, #3112]
	ldr	x24, [x26, #3656]
	mov	x28, #0
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #2183168
	ldr	x21, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x28, #0
	mov	x0, x25
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L20f524
	adrp	x8, #2183168
	ldr	x25, [x8, #480]  // sel lineHeight
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L20f524
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	nop
	ldr	d1, #1044764
	fmul	d0, d0, d1
	fcmp	d8, d0
	b.le	L20f524
	adrp	x8, #2199552
	ldr	x24, [x8, #3112]
	ldr	x26, [x26, #3656]
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d1, d8, d9
	fdiv	d0, d1, d0
	mov	x0, x24
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x21
	b	L20f524
L20f3f0:
	adrp	x8, #2199552
	ldr	x8, [x8, #3112]
	str	x8, [sp, #80]
	mov	x28, #0
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x9, [sp, #16]
	ldr	x8, [x26, #3656]
	stp	x8, x9, [sp, #96]
	adrp	x8, #2199552
	ldr	x0, [x8, #2592]
	adrp	x8, #2174976
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x28, #0
	add	x2, sp, #96
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2179072
	ldr	x1, [x8, #2512]  // sel arrayByAddingObjectsFromArray:
	mov	x28, #0
	str	x0, [sp, #72]
	ldr	x2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #112]
	adrp	x8, #2199552
	ldr	x0, [x8, #2584]
	adrp	x8, #2174976
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	mov	x28, #0
	add	x2, sp, #112
	add	x3, sp, #104
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1096]  // sel fontDescriptorByAddingAttributes:
	mov	x28, #0
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x28, #0
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #2183168
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x28, #0
	ldr	x0, [sp, #80]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L20f524:
	mov	x0, x22
	blr	x23
	strb	wzr, [x0]
	cmp	x28, #0
	csel	x0, x19, x28, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #4427776
	ldr	x0, [x8, #3664]
	adrp	x8, #2174976
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x22
	ldr	x24, [sp, #48]
	mov	x3, x24
	bl	imp_objc_msgSend
	cmp	x22, x19
	b.eq	L20f5a8
	adrp	x8, #2224128
	mov	x21, x20
	mov	x20, x8
	ldr	x1, [x8]
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x1, [x20]
	mov	x20, x21
	mov	x0, x22
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_setAssociatedObject
L20f5a8:
	ldr	x21, [sp, #88]
L20f5ac:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x20, [sp, #40]
L20f5c0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L20f5d0:
	mov	x0, x27
	bl	imp_objc_release
L20f5d8:
	mov	x0, x21
	bl	imp_objc_release
	b	L20efdc
L20f5e4:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L20f60c
	bl	imp_objc_begin_catch
	mov	x0, x28
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	x28, #0
	ldr	x27, [sp, #56]
	b	L20f524
L20f60c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 20f614   
sub_20f614:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	sub_3df60
	tbz	w0, #0, L20f644
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L20f644:
	bl	imp_objc_autoreleasePoolPush
	mov	x19, x0
	adrp	x8, #2199552
	ldr	x0, [x8, #2768]
	adrp	x8, #2174976
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4427776
	ldr	x8, [x9, #3664]
	str	x0, [x9, #3664]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4431872
	ldr	x8, [x8, #16]
	cmn	x8, #1
	b.ne	L20fec0
L20f684:
	adrp	x8, #4427776
	ldr	x8, [x8, #3656]
	cbz	x8, L20fea8
	adrp	x0, #1671168
	add	x0, x0, #1469
	bl	imp_objc_getClass
	mov	x21, x0
	bl	imp_object_getClass
	mov	x20, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1104]  // sel findPrimaryFontForText:defaultFont:
	adr	x2, #2088
	nop
	adrp	x3, #4427776
	add	x3, x3, #3672
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1112]  // sel perfFindPrimaryFontForText:defaultFont:
	adr	x2, #2220
	nop
	adrp	x3, #4427776
	add	x3, x3, #3680
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2174976
	ldr	x20, [x8, #3056]  // sel setFont:
	adr	x2, #2348
	nop
	adrp	x3, #4427776
	add	x3, x3, #3688
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1120]  // sel setOriginalFont:
	adr	x2, #2400
	nop
	adrp	x3, #4427776
	add	x3, x3, #3696
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x23, x0
	adrp	x8, #2174976
	ldr	x21, [x8, #3192]  // sel setText:
	adr	x2, #2440
	nop
	adrp	x3, #4427776
	add	x3, x3, #3704
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #3232
	nop
	adrp	x3, #4427776
	add	x3, x3, #3712
	mov	x0, x23
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2183168
	ldr	x22, [x8, #3328]  // sel setAttributedText:
	adr	x2, #3572
	nop
	adrp	x3, #4427776
	add	x3, x3, #3720
	mov	x0, x23
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #3245
	bl	imp_objc_getClass
	mov	x23, x0
	adr	x2, #4036
	nop
	adrp	x3, #4427776
	add	x3, x3, #3728
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #4184
	nop
	adrp	x3, #4427776
	add	x3, x3, #3736
	mov	x0, x23
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #4360
	nop
	adrp	x3, #4427776
	add	x3, x3, #3744
	mov	x0, x23
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #1634304
	add	x0, x0, #2714
	bl	imp_objc_getClass
	mov	x23, x0
	adrp	x8, #2179072
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	adr	x2, #4396
	nop
	adrp	x3, #4427776
	add	x3, x3, #3752
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1128]  // sel setAttributedTitle:forState:
	adr	x2, #4624
	nop
	adrp	x3, #4427776
	add	x3, x3, #3760
	mov	x0, x23
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #3256
	bl	imp_objc_getClass
	adr	x2, #4684
	nop
	adrp	x3, #4427776
	add	x3, x3, #3768
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #3281
	bl	imp_objc_getClass
	mov	x23, x0
	adr	x2, #4732
	nop
	adrp	x3, #4427776
	add	x3, x3, #3776
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adr	x2, #4796
	nop
	adrp	x3, #4427776
	add	x3, x3, #3784
	mov	x0, x23
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #5028
	nop
	adrp	x3, #4427776
	add	x3, x3, #3792
	mov	x0, x23
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1638400
	add	x0, x0, #309
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x20, [x8, #1136]  // sel imNewPlatformEmojiSystemEmojiToOfficialEmojiIDMap
	adr	x2, #5068
	nop
	adrp	x3, #4427776
	add	x3, x3, #3800
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1638400
	add	x0, x0, #299
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adr	x2, #5044
	nop
	adrp	x3, #4427776
	add	x3, x3, #3808
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1478
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #2179072
	ldr	x20, [x8, #1392]  // sel isEnabled
	adr	x2, #5012
	nop
	adrp	x3, #4427776
	add	x3, x3, #3816
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1511
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adr	x2, #4980
	nop
	adrp	x3, #4427776
	add	x3, x3, #3824
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1541
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1144]  // sel shouldTryRenderSystemAsOfficialEmojis
	adr	x2, #4940
	nop
	adrp	x3, #4427776
	add	x3, x3, #3832
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1152]  // sel setShouldTryRenderSystemAsOfficialEmojis:
	adr	x2, #4920
	nop
	adrp	x3, #4427776
	add	x3, x3, #3840
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1578
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1160]  // sel initWithEmojiViewDimension:horizontalSpacing:inset:officialEmojiEnabled:
	adr	x2, #4888
	nop
	adrp	x3, #4427776
	add	x3, x3, #3848
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x20, [x8, #1168]  // sel officialEmojiEnabled
	adr	x2, #4876
	nop
	adrp	x3, #4427776
	add	x3, x3, #3856
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1176]  // sel p_emojiViewWithText:index:
	adr	x2, #4848
	nop
	adrp	x3, #4427776
	add	x3, x3, #3864
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1606
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x21, [x8, #1184]  // sel p_officialEmojiEnabled
	adr	x2, #5504
	nop
	adrp	x3, #4427776
	add	x3, x3, #3872
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1636
	bl	imp_objc_getClass
	adr	x2, #5476
	nop
	adrp	x3, #4427776
	add	x3, x3, #3880
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1664
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x1, [x8, #1192]  // sel enableOfficialEmoji
	adr	x2, #5440
	nop
	adrp	x3, #4427776
	add	x3, x3, #3888
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1703
	bl	imp_objc_getClass
	adr	x2, #5416
	nop
	adrp	x3, #4427776
	add	x3, x3, #3896
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1728
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x1, [x8, #1200]  // sel shouldAnimateBigOfficialEmojis
	adr	x2, #5380
	nop
	adrp	x3, #4427776
	add	x3, x3, #3904
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1963
	bl	imp_objc_getClass
	cbnz	x0, L20fb20
	adrp	x0, #1671168
	add	x0, x0, #2001
	bl	imp_objc_getClass
	cbnz	x0, L20fb20
	adrp	x0, #1634304
	add	x0, x0, #2651
	bl	imp_objc_getClass
L20fb20:
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1208]  // sel configureWithStaticURL:
	adr	x2, #5308
	nop
	adrp	x3, #4427776
	add	x3, x3, #3912
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1216]  // sel configureWithAnimatedURL:onAnimationStart:
	adr	x2, #5704
	nop
	adrp	x3, #4427776
	add	x3, x3, #3920
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1224]  // sel configureWithSystemEmoji:font:officialEmojiEnabled:
	adr	x2, #6132
	nop
	adrp	x3, #4427776
	add	x3, x3, #3928
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1232]  // sel configureWithQuickEmoji:font:officialEmojiEnabled:
	adr	x2, #6432
	nop
	adrp	x3, #4427776
	add	x3, x3, #3936
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1240]  // sel configureWithSystemEmoji:font:
	adr	x2, #6528
	nop
	adrp	x3, #4427776
	add	x3, x3, #3944
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1758
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x1, [x8, #1248]  // sel initWithEmoji:officialEmojiStaticURL:isSelected:
	adr	x2, #6608
	nop
	adrp	x3, #4427776
	add	x3, x3, #3952
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1796
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x1, [x8, #1256]  // sel configWithCellModel:
	adr	x2, #7024
	nop
	adrp	x3, #4427776
	add	x3, x3, #3960
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1829
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1264]  // sel initWithEmojiText:emojiImage:position:needTapAnimation:tapBlock:
	adr	x2, #7380
	nop
	adrp	x3, #4427776
	add	x3, x3, #3968
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1272]  // sel setupUI
	adr	x2, #7876
	nop
	adrp	x3, #4427776
	add	x3, x3, #3976
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2179072
	ldr	x20, [x8, #1192]  // sel layoutSubviews
	adr	x2, #7888
	nop
	adrp	x3, #4427776
	add	x3, x3, #3984
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1280]  // sel emojiViewTapped:
	adr	x2, #8128
	nop
	adrp	x3, #4427776
	add	x3, x3, #3992
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1855
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x21, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1288]  // sel canRenderOfficialEmojiForEmojiId:systemEmoji:
	adr	x2, #8640
	nop
	adrp	x3, #4427776
	add	x3, x3, #4000
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1296]  // sel loadRecommendImageIntoImageView:forEmojiId:systemEmoji:placeholder:completion:
	adr	x2, #8748
	nop
	adrp	x3, #4427776
	add	x3, x3, #4008
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1879
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #2199552
	ldr	x1, [x8, #1304]  // sel onTapAction:
	adr	x2, #9096
	nop
	adrp	x3, #4427776
	add	x3, x3, #4016
	bl	imp_MSHookMessageEx
	adr	x2, #10148
	nop
	adrp	x3, #4427776
	add	x3, x3, #4024
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1671168
	add	x0, x0, #1902
	bl	imp_objc_getClass
	adrp	x8, #2199552
	ldr	x1, [x8, #1312]  // sel imageWithEmoji:inRect:
	adr	x2, #11132
	nop
	adrp	x3, #4427776
	add	x3, x3, #4032
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #3268
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x20, x0
	adrp	x8, #2191360
	ldr	x1, [x8, #80]  // sel layoutWithContainer:text:range:
	adr	x2, #11280
	nop
	adrp	x3, #4427776
	add	x3, x3, #4040
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1320]  // sel layoutWithContainers:text:range:
	adr	x2, #11420
	nop
	adrp	x3, #4427776
	add	x3, x3, #4048
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #3230
	bl	imp_objc_getClass
	mov	x20, x0
	bl	imp_object_getClass
	mov	x21, x0
	adrp	x8, #2183168
	ldr	x1, [x8, #408]  // sel systemFontOfSize:
	adr	x2, #11532
	nop
	adrp	x3, #4427776
	add	x3, x3, #4056
	bl	imp_MSHookMessageEx
	adrp	x8, #2191360
	ldr	x1, [x8, #64]  // sel boldSystemFontOfSize:
	adr	x2, #11580
	nop
	adrp	x3, #4427776
	add	x3, x3, #4064
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2179072
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	adr	x2, #11624
	nop
	adrp	x3, #4427776
	add	x3, x3, #4072
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2191360
	ldr	x1, [x8, #72]  // sel fontWithName:size:
	adr	x2, #11668
	nop
	adrp	x3, #4427776
	add	x3, x3, #4080
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2199552
	ldr	x1, [x8, #1328]  // sel preferredFontForTextStyle:
	adr	x2, #11712
	nop
	adrp	x3, #4427776
	add	x3, x3, #4088
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2183168
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	adr	x2, #11756
	nop
	adrp	x3, #4431872
	add	x3, x3, #0
	mov	x0, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2179072
	ldr	x1, [x8, #1880]  // sel fontWithSize:
	adr	x2, #11800
	nop
	adrp	x3, #4431872
	add	x3, x3, #8
	mov	x0, x20
	bl	imp_MSHookMessageEx
L20fea8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleasePoolPop
L20fec0:
	adrp	x0, #4431872
	add	x0, x0, #16
	adrp	x1, #1912832
	add	x1, x1, #560
	bl	imp_dispatch_once
	b	L20f684

// @function 20fed8   
sub_20fed8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4427776
	ldr	x8, [x8, #3672]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_213280
	cbz	x19, L20ff48
	cbz	w0, L20ff48
	mov	x0, x19
	bl	sub_213280
	mov	x8, x0
	mov	x0, x19
	cbz	w8, L20ff4c
L20ff48:
	mov	x0, x20
L20ff4c:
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

// @function 20ff78   
sub_20ff78:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4427776
	ldr	x8, [x8, #3680]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_213280
	cbz	x19, L20ffe8
	cbz	w0, L20ffe8
	mov	x0, x19
	bl	sub_213280
	mov	x8, x0
	mov	x0, x19
	cbz	w8, L20ffec
L20ffe8:
	mov	x0, x20
L20ffec:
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
