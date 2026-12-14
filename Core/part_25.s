// @function 2502f8   
sub_2502f8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L250320
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L250320:
	adrp	x8, #1933312
	ldr	x0, [x8, #2616]
	adrp	x8, #1908736
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1622016
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #1933312
	ldr	x0, [x8, #2984]
	adrp	x8, #1912832
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1650688
	add	x5, x5, #192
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
	adrp	x0, #1556480
	ldr	x0, [x0, #808]
	adrp	x1, #1650688
	add	x1, x1, #224
	bl	imp_dispatch_async
	adrp	x0, #1409024
	add	x0, x0, #2860
	bl	imp_objc_getClass
	adrp	x22, #1908736
	cbz	x0, L250558
	adrp	x0, #1409024
	add	x0, x0, #2881
	bl	imp_objc_getClass
	cbz	x0, L250558
	adrp	x0, #1409024
	add	x0, x0, #2906
	bl	imp_objc_getClass
	cbz	x0, L250558
	adrp	x0, #1409024
	add	x0, x0, #2906
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2416]  // sel p_finalTabsArrayAfterTabEnable
	adr	x2, #2352
	nop
	adrp	x3, #4165632
	add	x3, x3, #776
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #2424]  // sel p_finalTabsEntranceResultArrayAfterTabEnable
	adr	x2, #3620
	nop
	adrp	x3, #4165632
	add	x3, x3, #784
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1409024
	add	x0, x0, #2860
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2432]  // sel p_tabItemSizeWithTabItem:fontSize:contentEdgeInsets:widthPercent:
	adr	x2, #4160
	nop
	adrp	x3, #4165632
	add	x3, x3, #792
	bl	imp_MSHookMessageEx
	adrp	x8, #1912832
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #4428
	nop
	adrp	x3, #4165632
	add	x3, x3, #800
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #2440]  // sel selectedItemAtIndex:transitionType:completion:
	adr	x2, #8144
	nop
	adrp	x3, #4165632
	add	x3, x3, #808
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1409024
	add	x0, x0, #2932
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #1912832
	ldr	x21, [x8, #32]  // sel setAlpha:
	adr	x2, #8812
	nop
	adrp	x3, #4165632
	add	x3, x3, #816
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #8932
	nop
	adrp	x3, #4165632
	add	x3, x3, #824
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1409024
	add	x0, x0, #2881
	bl	imp_objc_getClass
	mov	x20, x0
	adr	x2, #9096
	nop
	adrp	x3, #4165632
	add	x3, x3, #832
	mov	x1, x21
	bl	imp_MSHookMessageEx
	ldr	x1, [x22, #3160]
	adr	x2, #9212
	nop
	adrp	x3, #4165632
	add	x3, x3, #840
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adr	x2, #9348
	nop
	adrp	x3, #4165632
	add	x3, x3, #848
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
L250558:
	adrp	x0, #1409024
	add	x0, x0, #2957
	bl	imp_objc_getClass
	adrp	x20, #1912832
	cbz	x0, L2505d0
	adrp	x0, #1409024
	add	x0, x0, #2957
	bl	imp_objc_getClass
	mov	x19, x0
	ldr	x1, [x22, #3160]
	adr	x2, #10500
	nop
	adrp	x3, #4165632
	add	x3, x3, #856
	bl	imp_MSHookMessageEx
	ldr	x1, [x20, #1272]
	adr	x2, #10628
	nop
	adrp	x3, #4165632
	add	x3, x3, #864
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1912832
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #10744
	nop
	adrp	x3, #4165632
	add	x3, x3, #872
	mov	x0, x19
	bl	imp_MSHookMessageEx
L2505d0:
	adrp	x0, #1376256
	add	x0, x0, #1085
	bl	imp_objc_getClass
	cbz	x0, L2506a4
	adr	x0, #975048
	nop
	bl	imp_objc_getClass
	cbz	x0, L2506a4
	adrp	x0, #1376256
	add	x0, x0, #1085
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #2448]  // sel getChatModelsWithPageID:
	adr	x2, #10832
	nop
	adrp	x3, #4165632
	add	x3, x3, #880
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #2456]  // sel getGeneralPageChatModels
	adr	x2, #10880
	nop
	adrp	x3, #4165632
	add	x3, x3, #888
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #2464]  // sel getAllChatModelsWithType:
	adr	x2, #10924
	nop
	adrp	x3, #4165632
	add	x3, x3, #896
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1933312
	ldr	x1, [x8, #2472]  // sel getRecentChatModelsWithLimitCount:
	adr	x2, #10968
	nop
	adrp	x3, #4165632
	add	x3, x3, #904
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adr	x0, #974892
	nop
	bl	imp_objc_getClass
	adrp	x8, #1912832
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #11000
	nop
	adrp	x3, #4165632
	add	x3, x3, #912
	bl	imp_MSHookMessageEx
L2506a4:
	adrp	x0, #1368064
	add	x0, x0, #2651
	bl	imp_objc_getClass
	mov	x19, x0
	ldr	x1, [x20, #1272]
	adr	x2, #11232
	nop
	adrp	x3, #4165632
	add	x3, x3, #920
	bl	imp_MSHookMessageEx
	ldr	x1, [x22, #3160]
	adr	x2, #11556
	nop
	adrp	x3, #4165632
	add	x3, x3, #928
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function 2506f4   
sub_2506f4:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #1556480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	sub_250840
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #1933312
	ldr	x0, [x8, #2992]
	adrp	x8, #1912832
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #960]  // sel windows
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1908736
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L250800
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L2507a4:
	mov	x24, #0
L2507a8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L2507c0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L2507c0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	mov	w1, #22
	mov	x2, x19
	bl	sub_250ac4
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L2507a8
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L2507a4
L250800:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #1556480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L25083c
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
L25083c:
	bl	imp___stack_chk_fail

// @function 250840   
sub_250840:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #1556480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_24fd2c
	mov	x20, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x19, #4165632
	ldr	x21, [x19, #944]
	cbz	x21, L250a50
	adrp	x8, #1933312
	ldr	x1, [x8, #2480]  // sel isEqualToSet:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L250a64
	str	x22, [sp, #24]
	adrp	x0, #4165632
	add	x0, x0, #944
	mov	x1, x20
	bl	imp_objc_storeStrong
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #4165632
	ldr	x0, [x8, #936]
	adrp	x8, #1912832
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L250a3c
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
	adrp	x23, #1933312
	adrp	x22, #1802240  // str "[hideui] refreshFinalTabs -> %d"
	add	x22, x22, #3264
L25091c:
	mov	x21, #0
	adrp	x8, #1933312
	ldr	x24, [x8, #2488]  // sel refreshFinalTabs
	adrp	x8, #1908736
	ldr	x25, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x26, [x8, #2712]
	adrp	x8, #1912832
	ldr	x8, [x8, #576]  // sel reason
	str	x8, [sp, #32]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L25094c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L250964
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L250964:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x21, lsl #3]
	mov	x0, x28
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L2509a4
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x8, [x23, #2560]
	str	x0, [sp]
	mov	x0, x8
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
L2509a4:
	add	x21, x21, #1
	cmp	x27, x21
	b.ne	L25094c
	b	L250a20
	b	L2509b8
L2509b8:
	mov	x28, x0
	cmp	w1, #1
	b.ne	L250ab8
	mov	x0, x28
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #2560]
	stp	x0, x8, [sp, #8]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp]
	ldr	x0, [sp, #16]
	mov	x1, x26
	adrp	x2, #1802240  // str "[hideui] refresh failed: %@"
	add	x2, x2, #3296
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L2509a4
L250a20:
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x20
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L25091c
L250a3c:
	mov	x0, x20
	bl	imp_objc_release
	mov	w20, #1
	ldr	x22, [sp, #24]
	b	L250a68
L250a50:
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [x19, #944]
	mov	x0, x21
	bl	imp_objc_release
L250a64:
	mov	w20, #0
L250a68:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1556480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L250aac
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L250aac:
	bl	imp___stack_chk_fail
	mov	x28, x0
	bl	imp_objc_end_catch
L250ab8:
	mov	x0, x28
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 250ac4   
sub_250ac4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x2
	mov	x22, x1
	adrp	x8, #1556480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1908736
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	cbz	w20, L250b90
	adrp	x2, #1802240  // str "TikTokFeedTabControl"
	add	x2, x2, #3328
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L250b90
	adrp	x0, #1802240  // str "forceUpdateLayout"
	add	x0, x0, #3360
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L250b80
	adrp	x0, #1802240  // str "forceUpdateLayout"
	add	x0, x0, #3360
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_objc_msgSend
L250b80:
	adrp	x8, #1916928
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
L250b90:
	adrp	x2, #1802240  // str "TTKFeedTabCornerItemView"
	add	x2, x2, #3392
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L250bb8
	adrp	x8, #1916928
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
L250bb8:
	adrp	x2, #1802240  // str "TTKFeedTakoEntranceButton"
	add	x2, x2, #3424
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L250c28
	adrp	x8, #1933312
	ldr	x0, [x8, #2568]
	adrp	x8, #1908736
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1695744  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L250c28
	adrp	x8, #1908736
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
L250c28:
	subs	w22, w22, #1
	b.lt	L250ce8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #1912832
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1908736
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L250ce0
	mov	x25, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
L250c84:
	mov	x27, #0
L250c88:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L250ca0
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L250ca0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x22
	mov	x2, x20
	bl	sub_250ac4
	add	x27, x27, #1
	cmp	x27, x25
	b.lo	L250c88
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L250c84
L250ce0:
	mov	x0, x23
	bl	imp_objc_release
L250ce8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #1556480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L250d30
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L250d30:
	bl	imp___stack_chk_fail

// @function 250d34   
sub_250d34:
	b	sub_250840

// @function 250d38   
sub_250d38:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x24, x0
	adrp	x8, #4165632
	ldr	x8, [x8, #776]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, #4165632
	ldr	x0, [x20, #936]
	cbnz	x0, L250db0
	adrp	x8, #1933312
	ldr	x0, [x8, #3640]
	adrp	x8, #1916928
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #936]
	str	x0, [x20, #936]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #936]
L250db0:
	adrp	x8, #1908736
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x25, #1957888
	add	x25, x25, #608
	ldr	x21, [x25]
	mov	x0, x25
	blr	x21
	ldr	w8, [x0]
	cbnz	w8, L251208
	adrp	x8, #1933312
	ldr	x0, [x8, #2592]
	adrp	x8, #1908736
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1908736
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L251208
	adrp	x8, #1908736
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	x0, L250f38
	adrp	x8, #1933312
	ldr	x8, [x8, #2632]
	str	x8, [sp, #32]
	adrp	x8, #1933312
	ldr	x20, [x8, #2576]
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #1908736
	ldr	x22, [x8, #3560]  // sel firstObject
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_253544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1654784  // str "?"
	add	x8, x8, #1152
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #1912832
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x28, x8, [sp, #8]
	ldp	x0, x8, [sp, #32]
	str	x8, [sp]
	adrp	x2, #1802240  // str "final tabs: %@ entries, first %@ \u2192 key %@"
	add	x2, x2, #3456
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_253494
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L250f38:
	bl	sub_253858
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L2510d0
	mov	x0, x19
	mov	x1, x20
	bl	sub_253b04
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L2510d4
	mov	x0, x25
	blr	x21
	ldr	w8, [x0]
	add	w8, w8, #1
	str	w8, [x0]
	adrp	x8, #1933312
	ldr	x1, [x8, #2424]  // sel p_finalTabsEntranceResultArrayAfterTabEnable
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	blr	x21
	ldr	w8, [x0]
	sub	w8, w8, #1
	str	w8, [x0]
	cbz	x24, L250ff8
	adrp	x8, #1933312
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L2510e4
	mov	x0, x24
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ne	L2510e4
L250ff8:
	adrp	x8, #1933312
	ldr	x25, [x8, #2632]
	adrp	x26, #1929216
	ldr	x21, [x26, #2576]
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1908736
	ldr	x23, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x26, [x26, #2576]
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x21, x0, [sp]
	adrp	x2, #1798144  // str "dropping %@ of %@ tabs from TikTok's list"
	add	x2, x2, #3520
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_253494
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1908736
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #2208]  // sel removeObjectsAtIndexes:
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L25118c
L2510d0:
	mov	x22, #0
L2510d4:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	b	L251194
L2510e4:
	adrp	x8, #1929216
	ldr	x25, [x8, #2632]
	nop
	ldr	x23, [x8, #2576]
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #3160]  // sel numberWithUnsignedInteger:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x23, x0, [sp]
	adrp	x2, #1798144  // str "lists differ (%@ ids, %@) \u2014 collapsing in the bar instead"
	add	x2, x2, #3488
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_253494
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
L25118c:
	mov	x0, x24
	bl	imp_objc_release
L251194:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L251214
	bl	imp_objc_begin_catch
	mov	x0, x25
	blr	x21
	ldr	w8, [x0]
	sub	w8, w8, #1
	str	w8, [x0]
	bl	imp_objc_exception_rethrow
	brk	#0x1
	mov	x21, x1
	mov	x20, x0
	bl	imp_objc_end_catch
	b	L2511f4
	bl	imp_objc_terminate
	b	L2511ec
	b	L2511ec
	b	L2511ec
	b	L2511ec
L2511ec:
	mov	x21, x1
	mov	x20, x0
L2511f4:
	mov	x0, x20
	cmp	w21, #1
	b.ne	L251240
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L251208:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
L251214:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue
L251240:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 251248   
sub_251248:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x0
	adrp	x8, #4161536
	ldr	x8, [x8, #784]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, #1953792
	add	x22, x22, #608
	ldr	x25, [x22]
	mov	x0, x22
	blr	x25
	ldr	w8, [x0]
	cbnz	w8, L25145c
	adrp	x26, #1929216
	ldr	x0, [x26, #2592]
	adrp	x8, #1904640
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1904640
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L25145c
	bl	sub_253858
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L2513c4
	mov	x0, x22
	blr	x25
	ldr	w8, [x0]
	add	w8, w8, #1
	str	w8, [x0]
	adrp	x8, #1929216
	ldr	x1, [x8, #2416]  // sel p_finalTabsArrayAfterTabEnable
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	blr	x25
	ldr	w8, [x0]
	sub	w8, w8, #1
	str	w8, [x0]
	ldr	x0, [x26, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L2513b4
	adrp	x8, #1904640
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ne	L2513b4
	mov	x0, x21
	mov	x1, x20
	bl	sub_253b04
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L2513d4
	adrp	x8, #1908736
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #1925120
	ldr	x1, [x8, #2208]  // sel removeObjectsAtIndexes:
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L2513e0
L2513b4:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	b	L2513e8
L2513c4:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	b	L2513f0
L2513d4:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
L2513e0:
	mov	x0, x23
	bl	imp_objc_release
L2513e8:
	mov	x0, x21
	bl	imp_objc_release
L2513f0:
	mov	x0, x20
	bl	imp_objc_release
	b	L251468
	b	L251440
	b	L251440
	bl	imp_objc_begin_catch
	mov	x0, x22
	blr	x25
	ldr	w8, [x0]
	sub	w8, w8, #1
	str	w8, [x0]
	bl	imp_objc_exception_rethrow
	brk	#0x1
	mov	x21, x1
	mov	x20, x0
	bl	imp_objc_end_catch
	b	L251448
	bl	imp_objc_terminate
	b	L251440
	b	L251440
L251440:
	mov	x21, x1
	mov	x20, x0
L251448:
	mov	x0, x20
	cmp	w21, #1
	b.ne	L25148c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L25145c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
L251468:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue
L25148c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 251494   
sub_251494:
	stp	d13, d12, [sp, #-96]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v4.16b
	mov	v9.16b, v3.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v0.16b
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4161536
	ldr	x8, [x8, #792]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	mov	v4.16b, v8.16b
	blr	x8
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	adrp	x8, #1929216
	ldr	x0, [x8, #2744]
	adrp	x8, #1904640
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L251574
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_253d8c
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	w21, #0
	fmov	d0, xzr
	fcsel	d9, d0, d9, ne
L251574:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #96
	ret
	cmp	w1, #1
	b.ne	L2515b4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L251574
L2515b4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2515bc   
sub_2515bc:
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
	sub	sp, sp, #912
	mov	x19, x0
	adrp	x8, #1552384
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #4161536
	ldr	x8, [x8, #800]
	blr	x8
	str	x19, [sp, #32]
	mov	x0, x19
	bl	sub_254110
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #1904640
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	add	x3, sp, #512
	str	x0, [sp, #136]
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #1904640
	cbz	x0, L2519d0
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	str	x8, [sp, #160]
	fmov	d8, #1.00000000
L25167c:
	mov	x22, #0
	adrp	x8, #1904640
	ldr	x25, [x8, #2944]  // sel length
	adrp	x8, #1908736
	ldr	x10, [x8, #608]  // sel lowercaseString
	ldr	x8, [x9, #2720]
	stp	x10, x8, [sp, #112]
	adrp	x8, #1904640
	ldr	x9, [x8, #2800]  // sel objectForKey:
	nop
	ldr	x8, [x8, #2928]
	stp	x8, x9, [sp, #96]
	adrp	x8, #1904640
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #88]
	adrp	x8, #1552384
	ldr	x8, [x8, #776]
	ldr	x9, [x8]
	adrp	x8, #1904640
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #80]
	adrp	x8, #1912832
	ldr	x8, [x8, #4072]  // sel arrayByAddingObject:
	stp	x8, x9, [sp, #56]
	adrp	x8, #1904640
	ldr	x8, [x8, #2848]  // sel setObject:forKey:
	str	x8, [sp, #48]
	adrp	x8, #1908736
	ldr	x19, [x8, #856]  // sel boolValue
	nop
	ldr	x9, [x8, #32]
	nop
	ldr	x8, [x8, #40]
	stp	x9, x8, [sp, #144]
	adrp	x8, #1908736
	ldr	x8, [x8, #1472]  // sel alpha
	str	x8, [sp, #128]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	adrp	x8, #1904640
	ldr	x8, [x8, #2728]  // sel numberWithBool:
	str	x8, [sp, #72]
L251724:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	ldr	x9, [sp, #160]
	cmp	x8, x9
	b.eq	L251740
	ldr	x0, [sp, #136]
	bl	imp_objc_enumerationMutation
L251740:
	ldr	x8, [sp, #184]
	ldr	x27, [x8, x22, lsl #3]
	mov	x0, x27
	bl	sub_253e70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L251890
	mov	x0, x28
	bl	sub_253c58
	tbnz	w0, #0, L251890
	mov	x0, x28
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1929216
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #104]
	adrp	x2, #1798144  // str "hide.topTabs.known"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1929216
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25180c
	ldr	x0, [sp, #64]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x23
L25180c:
	mov	x0, x20
	ldr	x1, [sp, #80]
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L251880
	adrp	x8, #1929216
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	ldr	x1, [sp, #56]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	ldr	x1, [sp, #48]
	mov	x2, x26
	adrp	x3, #1798144  // str "hide.topTabs.known"
	add	x3, x3, #3168
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L251880:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L251890:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #168]
	bl	sub_253d8c
	mov	x21, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #320]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w21, L251964
	mov	x0, x27
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L251908
	fmov	d0, xzr
	mov	x0, x27
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
L251908:
	mov	x0, x27
	ldr	x1, [sp, #152]
	mov	w2, #0
	bl	imp_objc_msgSend
	tbnz	w20, #0, L2519a0
	adrp	x8, #1953792
	ldr	x20, [x8, #320]
	adrp	x8, #1929216
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #72]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	b	L2519a0
L251964:
	cbz	w20, L2519a0
	mov	x0, x27
	ldr	x1, [sp, #144]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #152]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1953792
	ldr	x1, [x8, #320]
	mov	x0, x27
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L2519a0:
	add	x22, x22, #1
	cmp	x24, x22
	b.ne	L251724
	add	x2, sp, #176
	add	x3, sp, #512
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #1904640
	cbnz	x0, L25167c
	b	L2519d8
L2519d0:
	ldr	x8, [x9, #2720]
	str	x8, [sp, #120]
L2519d8:
	ldr	x19, [sp, #136]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1929216
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1798144  // str "hide.topTabs.keys"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1929216
	ldr	x0, [x8, #2584]
	adrp	x8, #1904640
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L251a78
	adrp	x8, #1908736
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	str	x0, [sp, #160]
	b	L251a98
L251a78:
	adrp	x8, #1929216
	ldr	x0, [x8, #2912]
	adrp	x8, #1908736
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
L251a98:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #768]
	mov	x0, x21
	bl	imp_objc_retain
	add	x2, sp, #768
	add	x3, sp, #640
	str	x0, [sp, #152]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L251c98
	str	x19, [sp, #112]
	str	wzr, [sp, #128]
	ldr	x8, [sp, #784]
	ldr	x26, [x8]
L251ad8:
	mov	x20, #0
	adrp	x8, #1908736
	ldr	x21, [x8, #608]  // sel lowercaseString
	adrp	x8, #1904640
	ldr	x22, [x8, #2944]  // sel length
	adrp	x8, #1908736
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x25, [x8, #904]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	nop
	ldr	x8, [x8, #656]
	stp	x8, x9, [sp, #136]
L251b10:
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L251b28
	ldr	x0, [sp, #152]
	bl	imp_objc_enumerationMutation
L251b28:
	ldr	x8, [sp, #776]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	bl	sub_253e70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	sub_25430c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L251be8
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L251be8
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #144]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w19, #0, L251be8
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #136]
	mov	x2, x28
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	w8, #1
	str	w8, [sp, #128]
L251be8:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	L251b10
	add	x2, sp, #768
	add	x3, sp, #640
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L251ad8
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x19, [sp, #112]
	ldr	w8, [sp, #128]
	tbz	w8, #0, L251ca0
	adrp	x8, #1929216
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #1798144  // str "hide.topTabs.keys"
	add	x3, x3, #3200
	ldr	x2, [sp, #160]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1929216
	ldr	x0, [x8, #2560]
	adrp	x8, #1904640
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x8, [sp, #160]
	str	x8, [sp]
	adrp	x2, #1798144  // str "[hideui] tab keys %@"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	b	L251ca0
L251c98:
	ldr	x0, [sp, #152]
	bl	imp_objc_release
L251ca0:
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	adrp	x8, #1904640
	ldr	x20, [x8, #3520]  // sel count
	ldr	x0, [sp, #168]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L251f60
	ldr	x0, [sp, #152]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	str	x0, [sp, #160]
	adrp	x8, #1929216
	ldr	x0, [x8, #2784]
	adrp	x8, #1904640
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #768]
	stp	q0, q0, [sp, #800]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #768
	add	x3, sp, #640
	str	x0, [sp, #144]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #136]
	cbz	x0, L251e60
	ldr	x8, [sp, #784]
	ldr	x22, [x8]
L251d44:
	mov	x20, #0
	adrp	x8, #1908736
	ldr	x24, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #1904640
	ldr	x26, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L251d60:
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L251d78
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
L251d78:
	ldr	x8, [sp, #776]
	ldr	x23, [x8, x20, lsl #3]
	adrp	x8, #1929216
	ldr	x28, [x8, #2632]
	mov	x0, x23
	bl	sub_253e70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	bl	sub_25430c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #160]
	bl	sub_253d8c
	cmp	x19, #0
	adrp	x8, #1650688  // str "?"
	add	x8, x8, #1152
	csel	x8, x8, x19, eq
	cmp	w0, #0
	adrp	x9, #1646592  // str ""
	add	x9, x9, #2368
	adrp	x10, #1798144  // str "(hidden)"
	add	x10, x10, #3904
	csel	x9, x10, x9, ne
	stp	x8, x9, [sp, #8]
	str	x27, [sp]
	mov	x0, x28
	mov	x1, x24
	adrp	x2, #1798144  // str "%@=%@%@"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x25, x20
	b.ne	L251d60
	add	x2, sp, #768
	add	x3, sp, #640
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L251d44
	b	L251e68
L251e60:
	adrp	x8, #1908736
	ldr	x24, [x8, #352]  // sel stringWithFormat:
L251e68:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	adrp	x8, #1929216
	ldr	x19, [x8, #2632]
	adrp	x8, #1904640
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #1662976  // str ", "
	add	x2, x2, #288
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x20, [sp, #136]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #3800]  // sel allObjects
	ldr	x0, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x25, x0, [sp]
	adrp	x2, #1798144  // str "bar [%@] hide %@"
	add	x2, x2, #3936
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4161536
	ldr	x2, [x8, #960]
	adrp	x8, #1904640
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L251f40
	adrp	x0, #4161536
	add	x0, x0, #960
	mov	x1, x24
	bl	imp_objc_storeStrong
	adrp	x8, #1929216
	ldr	x0, [x8, #2560]
	adrp	x8, #1904640
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #1798144  // str "[hideui] %@"
	add	x2, x2, #3552
	bl	imp_objc_msgSend
L251f40:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
L251f60:
	ldr	x0, [sp, #168]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [sp, #32]
	bl	imp_objc_retain
	str	x0, [sp, #160]
	ldr	x0, [sp, #152]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1908736
	ldr	x20, [x8, #1408]  // sel superview
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #448
	add	x3, sp, #640
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L252070
	ldr	x8, [sp, #464]
	ldr	x21, [x8]
L251ffc:
	mov	x22, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L252008:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L252020
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L252020:
	ldr	x8, [sp, #456]
	ldr	x0, [x8, x22, lsl #3]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cmp	x24, x23
	b.ne	L25210c
	add	x22, x22, #1
	cmp	x25, x22
	b.ne	L252008
	add	x2, sp, #448
	add	x3, sp, #640
	mov	x0, x26
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L251ffc
L252070:
	mov	x0, x26
	bl	imp_objc_release
	cbz	x23, L252120
	ldr	x8, [sp, #160]
	cmp	x23, x8
	b.eq	L252120
	adrp	x8, #1904640
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x23
	ldr	x2, [sp, #160]
	bl	imp_objc_msgSend
	cbz	w0, L252120
	adrp	x21, #1949696
	ldr	x1, [x21, #328]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L25218c
	adrp	x8, #1548288
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #400]
	ldr	q0, [x8, #32]
	str	q0, [sp, #432]
	adrp	x8, #1900544
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #400
	mov	x0, x23
	bl	imp_objc_msgSend
	cbnz	x19, L2521b0
	ldr	x1, [x21, #328]
	mov	x0, x23
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L252120
L25210c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x23, #0
L252120:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L252148:
	ldur	x8, [x29, #-144]
	adrp	x9, #1548288
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L25240c
	add	sp, sp, #912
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
L25218c:
	cbz	x19, L252120
	adrp	x8, #1900544
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #400
	mov	x0, x23
	bl	imp_objc_msgSend
	add	x0, sp, #400
	bl	imp_CGAffineTransformIsIdentity
	cbz	w0, L252120
L2521b0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #336
	add	x3, sp, #768
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x26, [sp, #152]
	adrp	x8, #1548288
	ldr	x8, [x8, #160]
	ldp	d9, d10, [x8]
	ldp	d8, d11, [x8, #16]
	cbz	x0, L252304
	ldr	x8, [sp, #352]
	ldr	x28, [x8]
	nop
	ldr	d12, #58688
	fmov	d13, #1.00000000
L252208:
	mov	x21, #0
	adrp	x8, #1904640
	ldr	x20, [x8, #1472]  // sel alpha
	nop
	ldr	x24, [x8, #1464]
	adrp	x8, #1900544
	ldr	x25, [x8, #3008]  // sel bounds
	adrp	x8, #1904640
	ldr	x26, [x8, #1544]  // sel convertRect:toView:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L252234:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L25224c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L25224c:
	ldr	x8, [sp, #344]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.le	L2522dc
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2522dc
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d2, d13
	b.le	L2522dc
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x26
	ldr	x2, [sp, #160]
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectUnion
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v11.16b, v3.16b
L2522dc:
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L252234
	add	x2, sp, #336
	add	x3, sp, #768
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L252208
L252304:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIsNull
	ldr	x26, [sp, #152]
	adrp	x20, #1949696
	tbnz	w0, #0, L252120
	adrp	x8, #1900544
	ldr	x19, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #160]
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v9.16b, v0.16b
	ldr	x0, [sp, #160]
	mov	x1, x19
	bl	imp_objc_msgSend
	fsub	d0, d12, d9
	frinta	d9, d0
	fmov	d0, #-8.00000000
	fadd	d0, d2, d0
	fabs	d1, d9
	fmov	d2, #1.00000000
	fcmp	d1, d2
	fccmp	d8, d0, #0, pl
	b.gt	L252120
	add	x8, sp, #288
	fmov	d1, xzr
	mov	v0.16b, v9.16b
	bl	imp_CGAffineTransformMakeTranslation
	ldp	q0, q1, [sp, #288]
	stp	q0, q1, [sp, #240]
	ldr	q0, [sp, #320]
	str	q0, [sp, #272]
	adrp	x8, #1900544
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #240
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x19, [x20, #328]
	adrp	x8, #1925120
	ldr	x0, [x8, #2576]
	adrp	x8, #1900544
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
	b	L252120
L25240c:
	bl	imp___stack_chk_fail
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
	b	L252448
L252448:
	cmp	w1, #1
	b.ne	L25245c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L252148
L25245c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 252464   
sub_252464:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x3
	mov	x23, x2
	mov	x21, x1
	mov	x22, x0
	mov	x0, x4
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #808]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	x3, x20
	mov	x4, x19
	blr	x8
	mov	x0, x22
	bl	sub_254110
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	tbnz	x23, #63, L2525c8
	adrp	x8, #1900544
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, x23
	b.le	L2525c8
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L2525c8
	adrp	x8, #1949696
	ldr	x27, [x8, #336]
	str	x23, [x8, #336]
	adrp	x8, #1900544
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x21
	bl	sub_253d8c
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L2525d0
	cmp	x27, x23
	mov	x8, #-1
	ccmp	x27, x8, #4, gt
	cneg	x28, x8, le
	adds	x25, x28, x23
	b.mi	L25261c
L252574:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.ge	L252608
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	bl	sub_253d8c
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L252608
	adds	x25, x25, x28
	b.pl	L252574
	b	L25261c
L2525c8:
	adrp	x8, #1949696
	str	x23, [x8, #336]
L2525d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L2525e0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L252608:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.lt	L252674
L25261c:
	sub	x8, x23, x28
L252620:
	tbnz	x8, #63, L2525d0
	mov	x25, x8
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.ge	L252674
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	sub_253d8c
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	sub	x8, x25, x28
	tbnz	w26, #0, L252620
L252674:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.ge	L2525d0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, #0
	mov	w1, #46080
	movk	w1, #1220, lsl #16
	bl	imp_dispatch_time
	mov	x23, x0
	adrp	x8, #1548288
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #57208
	adr	x8, #7440
	nop
	str	d0, [sp, #16]
	adrp	x9, #1548288
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x22, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x1, #1548288
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x23
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L2525d0
	b	L252724
	b	L252724
L252724:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2525e0

// @function 252730   
sub_252730:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	fcmp	d0, #0.0
	b.le	L25278c
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	sub_253d8c
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	w22, #0
	fmov	d0, xzr
	fcsel	d8, d0, d8, ne
L25278c:
	adrp	x8, #4157440
	ldr	x2, [x8, #816]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	br	x2
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L25278c

// @function 2527c0   
sub_2527c0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #824]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_253d8c
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L252858
	adrp	x8, #1904640
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L252844
	adrp	x8, #1904640
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
L252844:
	adrp	x8, #1904640
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
L252858:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L252888
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch
L252888:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 252890   
sub_252890:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	mov	x20, x0
	fcmp	d0, #0.0
	b.le	L2528f8
	adrp	x8, #1949696
	ldr	x1, [x8, #344]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	w22, #0
	fmov	d0, xzr
	fcsel	d8, d0, d8, ne
L2528f8:
	adrp	x8, #4157440
	ldr	x2, [x8, #832]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	br	x2

// @function 252920   
sub_252920:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4157440
	ldr	x3, [x8, #840]
	cbz	w2, L252968
	mov	x0, x20
	mov	x1, x19
	mov	w2, #1
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	br	x3
L252968:
	adrp	x8, #1949696
	ldr	x1, [x8, #344]
	mov	x0, x20
	str	x3, [sp, #8]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	ldr	x3, [sp, #8]
	blr	x3
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 2529c0   
sub_2529c0:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #848]
	blr	x8
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #1925120
	ldr	x20, [x8, #2784]
	adrp	x8, #1904640
	ldr	x1, [x8, #1304]  // sel subviews
	str	x0, [sp, #16]
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	w24, #0
	mov	w28, #0
	mov	w21, #0
	stur	wzr, [x29, #-84]
	adrp	x8, #1900544
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x10, [x8, #3560]
	adrp	x8, #1904640
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x10, [sp, #48]
	adrp	x8, #1900544
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #40]
	adrp	x8, #1904640
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x9, x8, [sp, #72]
	adrp	x8, #1916928
	adrp	x9, #1904640
	ldr	x8, [x8, #2752]
	str	x8, [sp, #64]
	ldr	x8, [x9, #1504]
	str	x8, [sp, #24]
L252ab4:
	mov	x0, x25
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cmp	w24, #59
	b.hi	L252bc4
	cbz	x0, L252bc4
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x25
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #80]
	adrp	x2, #1712128  // str "Live"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	ldr	x1, [sp, #80]
	adrp	x2, #1794048  // str "Search"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	ldr	x1, [sp, #64]
	adrp	x2, #1794048  // str "Tako"
	add	x2, x2, #4000
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	cset	w27, ne
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	ldur	w8, [x29, #-84]
	orr	w8, w8, w22
	stur	w8, [x29, #-84]
	orr	w21, w21, w25
	orr	w28, w28, w27
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	w24, w24, #1
	mov	x25, x20
	b	L252ab4
L252bc4:
	tbz	w28, #0, L252bd0
	mov	w20, #1
	b	L252c4c
L252bd0:
	adrp	x8, #1904640
	ldr	x1, [x8, #1856]  // sel accessibilityLabel
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L252bf8
	mov	x19, x20
	b	L252c20
L252bf8:
	adrp	x8, #1904640
	ldr	x1, [x8, #1864]  // sel accessibilityIdentifier
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L252e2c
L252c20:
	adrp	x2, #1794048  // str "tako"
	add	x2, x2, #4032
	mov	x0, x19
	ldr	x1, [sp, #64]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	cset	w20, ne
L252c44:
	mov	x0, x19
	bl	imp_objc_release
L252c4c:
	ldur	w8, [x29, #-84]
	tbz	w8, #0, L252c78
	adrp	x8, #1900544
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #1695744  // str "live"
	add	x2, x2, #1152
	ldr	x0, [sp, #8]
	bl	imp_objc_msgSend
	tbz	w0, #0, L252c78
	mov	w22, #1
	b	L252cf4
L252c78:
	tbz	w21, #0, L252ca8
	adrp	x8, #1900544
	ldr	x1, [x8, #3928]  // sel containsObject:
	adrp	x2, #1695744  // str "search"
	add	x2, x2, #1184
	ldr	x0, [sp, #8]
	bl	imp_objc_msgSend
	mov	x22, x0
	eor	w8, w20, #0x1
	orr	w8, w0, w8
	tbz	w8, #0, L252cac
	b	L252cf4
L252ca8:
	cbz	w20, L252cf0
L252cac:
	adrp	x8, #1925120
	ldr	x0, [x8, #2568]
	adrp	x8, #1900544
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1687552  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L252cf4
L252cf0:
	mov	w22, #0
L252cf4:
	adrp	x23, #1949696
	ldr	x1, [x23, #344]
	ldr	x0, [sp, #16]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1904640
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x23, #344]
	cbz	w22, L252d5c
	adrp	x8, #1925120
	ldr	x0, [x8, #2576]
	adrp	x8, #1900544
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w24, #1
	b	L252d64
L252d5c:
	mov	w24, #0
	mov	x23, #0
L252d64:
	ldr	x0, [sp, #16]
	mov	x1, x20
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w24, L252d84
	mov	x0, x23
	bl	imp_objc_release
L252d84:
	cbz	w22, L252db8
	adrp	x8, #1904640
	ldr	x1, [x8, #1472]  // sel alpha
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.eq	L252de4
	adrp	x8, #1904640
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	b	L252de4
L252db8:
	cbz	w19, L252de4
	adrp	x8, #1904640
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #1900544
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #16]
	mov	w2, #0
	bl	imp_objc_msgSend
L252de4:
	eor	w2, w22, #0x1
	adrp	x8, #1904640
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	b	imp_objc_release
L252e2c:
	mov	w20, #0
	b	L252c44
	b	L252e50
	b	L252e50
	b	L252e50
	b	L252e50
	b	L252e50
	b	L252e50
	b	L252e50
L252e50:
	cmp	w1, #1
	b.ne	L252e7c
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	b	imp_objc_end_catch
L252e7c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 252e84   
sub_252e84:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4157440
	ldr	x0, [x8, #856]
	str	x0, [sp, #8]
	adrp	x8, #1925120
	ldr	x0, [x8, #2568]
	adrp	x8, #1900544
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1687552  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	orr	w2, w23, w19
	mov	x0, x21
	mov	x1, x20
	ldr	x3, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function 252f1c   
sub_252f1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #864]
	blr	x8
	adrp	x8, #1925120
	ldr	x0, [x8, #2568]
	adrp	x8, #1900544
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1687552  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L252fa0
	adrp	x8, #1900544
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
L252fa0:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 252fb0   
sub_252fb0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4157440
	ldr	x8, [x8, #872]
	blr	x8
	adrp	x8, #1925120
	ldr	x0, [x8, #2568]
	adrp	x8, #1900544
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1687552  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L253028
	adrp	x8, #1900544
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L253038
L253028:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L253038:
	adrp	x8, #1896448
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 253058   
sub_253058:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4153344
	ldr	x8, [x8, #880]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_254444
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 2530a4   
sub_2530a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4153344
	ldr	x8, [x8, #888]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_254444
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 2530f0   
sub_2530f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4153344
	ldr	x8, [x8, #896]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_254444
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 25313c   
sub_25313c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4153344
	ldr	x8, [x8, #904]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_254444
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 253188   
sub_253188:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x8, [x8, #912]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1921024
	ldr	x0, [x8, #2568]
	adrp	x8, #1896448
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1683456  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L253230
	adrp	x8, #1900544
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1687552  // str "chat"
	add	x2, x2, #2912
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_254874
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L253234
L253230:
	mov	w20, #0
L253234:
	adrp	x8, #1900544
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w20, w0
	b.eq	L253260
	adrp	x8, #1896448
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L253260:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L253290
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch
L253290:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 253298   
sub_253298:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4153344
	ldr	x8, [x8, #920]
	blr	x8
	adrp	x8, #1921024
	ldr	x0, [x8, #2568]
	adrp	x8, #1896448
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1683456  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L2533cc
	adrp	x8, #1900544
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L2533cc
	adrp	x8, #4153344
	ldr	x8, [x8, #992]
	cmn	x8, #1
	b.ne	L2533dc
L253330:
	adrp	x8, #4153344
	ldr	x2, [x8, #968]
	adrp	x20, #1896448
	cbz	x2, L253350
	ldr	x1, [x20, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253398
L253350:
	adrp	x8, #4153344
	ldr	x2, [x8, #976]
	cbz	x2, L25336c
	ldr	x1, [x20, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253398
L25336c:
	adrp	x8, #4153344
	ldr	x2, [x8, #984]
	cbz	x2, L253388
	ldr	x1, [x20, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253398
L253388:
	mov	x0, x19
	bl	imp_object_getClass
	bl	sub_254ac8
	cbz	w0, L2533cc
L253398:
	adrp	x8, #1896448
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1900544
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
L2533cc:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L2533dc:
	adrp	x0, #4153344
	add	x0, x0, #992
	adrp	x1, #1638400
	add	x1, x1, #320
	bl	imp_dispatch_once
	b	L253330

// @function 2533f4   
sub_2533f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	tbz	w2, #0, L253418
	mov	w2, #1
	b	L253474
L253418:
	adrp	x8, #1921024
	ldr	x0, [x8, #2568]
	adrp	x8, #1896448
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1683456  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L253470
	mov	x0, x20
	bl	imp_object_getClass
	bl	sub_254ac8
	mov	x2, x0
	b	L253474
L253470:
	mov	w2, #0
L253474:
	adrp	x8, #4153344
	ldr	x3, [x8, #928]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3

// @function 253494   
sub_253494:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #4153344
	ldr	x0, [x20, #952]
	cbnz	x0, L2534e8
	adrp	x8, #1921024
	ldr	x0, [x8, #3096]
	adrp	x8, #1900544
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #952]
	str	x0, [x20, #952]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #952]
L2534e8:
	adrp	x8, #1896448
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253530
	ldr	x0, [x20, #952]
	adrp	x8, #1896448
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x0, [x8, #2560]
	adrp	x8, #1896448
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #1789952  // str "[hideui] %@"
	add	x2, x2, #3552
	bl	imp_objc_msgSend
L253530:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 253544   
sub_253544:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #1544192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1921024
	ldr	x0, [x8, #2632]
	adrp	x8, #1896448
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1896448
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L2535bc
	mov	x0, x19
	bl	imp_objc_retain
	b	L2535f8
L2535bc:
	adrp	x8, #1921024
	ldr	x0, [x8, #2576]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L253640
	adrp	x8, #1900544
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L2535f8:
	mov	x20, x0
L2535fc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1544192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L25384c
	mov	x0, x20
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L253640:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	adrp	x8, #1789952  // str "topTabKey"
	add	x8, x8, #3584
	stp	q0, q0, [sp, #16]
	adrp	x9, #1789952  // str "itemKey"
	add	x9, x9, #3616
	adrp	x10, #1736704  // str "identifier"
	add	x10, x10, #2112
	stp	x8, x9, [sp, #88]
	adrp	x8, #1789952  // str "tabID"
	add	x8, x8, #3648
	adrp	x9, #1789952  // str "channelID"
	add	x9, x9, #3680
	stp	x10, x8, [sp, #104]
	str	x9, [sp, #120]
	adrp	x8, #1921024
	ldr	x0, [x8, #2592]
	adrp	x8, #1896448
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #128
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L253800
	ldr	x8, [sp, #32]
	ldr	x23, [x8]
	adrp	x8, #1896448
	adrp	x9, #1900544
	adrp	x10, #1896448
L2536dc:
	mov	x28, #0
	ldr	x24, [x8, #2832]
	ldr	x25, [x9, #1664]
	ldr	x8, [x10, #2944]
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L2536f8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L253710
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L253710:
	ldr	x8, [sp, #24]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x27
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L2537b0
	mov	x0, x19
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
L253750:
	adrp	x8, #1921024
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L253784
	mov	x0, x27
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cbnz	x0, L25382c
L253784:
	adrp	x8, #1921024
	ldr	x0, [x8, #2576]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	w0, L253810
	mov	x0, x27
	bl	imp_objc_release
L2537b0:
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L2536f8
	b	L2537d8
	cmp	w1, #1
	b.ne	L253850
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x27, #0
	b	L253750
L2537d8:
	add	x2, sp, #16
	add	x3, sp, #128
	mov	x0, x22
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	adrp	x9, #1900544
	adrp	x10, #1896448
	cbnz	x0, L2536dc
L253800:
	mov	x0, x22
	bl	imp_objc_release
	mov	x20, #0
	b	L2535fc
L253810:
	adrp	x8, #1900544
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L253834
L25382c:
	mov	x0, x27
	bl	imp_objc_retain
L253834:
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L2535fc
L25384c:
	bl	imp___stack_chk_fail
L253850:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 253858   
sub_253858:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #1544192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_24fd2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1896448
	ldr	x24, [x8, #3520]  // sel count
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L253aa8
	adrp	x8, #1921024
	ldr	x0, [x8, #2568]
	adrp	x8, #1896448
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1789952  // str "hide.topTabs.keys"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1921024
	ldr	x0, [x8, #2584]
	adrp	x8, #1896448
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1896448
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L253ab0
	str	x24, [sp, #8]
	adrp	x8, #1921024
	ldr	x0, [x8, #3096]
	adrp	x8, #1900544
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	str	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L253a70
	mov	x27, x0
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
L253994:
	mov	x19, #0
	adrp	x8, #1900544
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #1896448
	ldr	x20, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #40]
L2539b4:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L2539cc
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L2539cc:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x19, lsl #3]
	mov	x0, x26
	bl	sub_253c58
	tbnz	w0, #0, L253a44
	mov	x0, x21
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1921024
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L253a3c
	mov	x0, x26
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L253a3c
	ldp	x0, x1, [sp, #32]
	mov	x2, x26
	bl	imp_objc_msgSend
L253a3c:
	mov	x0, x26
	bl	imp_objc_release
L253a44:
	add	x19, x19, #1
	cmp	x19, x27
	b.lo	L2539b4
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L253994
L253a70:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x20, [sp, #32]
	mov	x0, x20
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x20, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #16]
	b	L253ab4
L253aa8:
	mov	x19, #0
	b	L253abc
L253ab0:
	mov	x19, #0
L253ab4:
	mov	x0, x21
	bl	imp_objc_release
L253abc:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1544192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L253b00
	mov	x0, x19
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L253b00:
	bl	imp___stack_chk_fail

// @function 253b04   
sub_253b04:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1921024
	ldr	x21, [x8, #3632]
	adrp	x8, #1904640
	ldr	x22, [x8, #2320]  // sel indexSet
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1544192
	ldr	x8, [x8, #760]
	str	x8, [sp]
	nop
	ldr	d0, #52096
	str	d0, [sp, #8]
	adr	x8, #420
	nop
	adrp	x9, #1638400
	add	x9, x9, #256
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #40]
	adrp	x8, #1904640
	ldr	x1, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	mov	x2, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x20
	b.hs	L253c18
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x21, eq
	bl	imp_objc_retain
	mov	x20, x0
	b	L253c1c
L253c18:
	mov	x20, #0
L253c1c:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 253c58   
sub_253c58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #1900544
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1900544
	ldr	x20, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1789952  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434"
	add	x2, x2, #3712
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253ce4
	adrp	x8, #1896448
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1769472  // str "for you"
	add	x2, x2, #1568
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253ce4
	adrp	x2, #1769472  // str "\u0434\u043b\u044f \u0432\u0430\u0441"
	add	x2, x2, #1536
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L253ce4
	adrp	x2, #1769472  // str "\u0440\u044d\u043a\u0430\u043c\u0435\u043d\u0434\u0430\u0446\u044b\u0456"
	add	x2, x2, #1696
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L253d00
L253ce4:
	mov	w20, #1
L253ce8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L253d00:
	adrp	x2, #1789952  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446"
	add	x2, x2, #3744
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L253ce8

// @function 253d1c   
sub_253d1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x0
	mov	x0, x1
	bl	sub_253544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L253d78
	ldr	x0, [x20, #32]
	adrp	x8, #1896448
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L253d78
	ldr	x0, [x20, #40]
	adrp	x8, #1904640
	ldr	x1, [x8, #2352]  // sel addIndex:
	mov	x2, x19
	bl	imp_objc_msgSend
L253d78:
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 253d8c   
sub_253d8c:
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
	adrp	x8, #1896448
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L253e24
	mov	x0, x19
	bl	sub_253e70
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1896448
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L253e1c
	mov	x0, x21
	bl	sub_253c58
	tbz	w0, #0, L253e2c
L253e1c:
	mov	w22, #0
	b	L253e44
L253e24:
	mov	w22, #0
	b	L253e4c
L253e2c:
	adrp	x8, #1896448
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
L253e44:
	mov	x0, x21
	bl	imp_objc_release
L253e4c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 253e70   
sub_253e70:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1662976  // str "title"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L253eb8:
	adrp	x8, #1921024
	ldr	x0, [x8, #2632]
	adrp	x8, #1896448
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L253f10
	adrp	x8, #1896448
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L253f10
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	b	L2540bc
L253f10:
	stp	x21, x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #1921024
	ldr	x0, [x8, #2784]
	adrp	x8, #1900544
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1896448
	ldr	x25, [x8, #3520]  // sel count
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L254060
	mov	w23, #0
	adrp	x8, #1896448
	ldr	x26, [x8, #3560]  // sel firstObject
	adrp	x8, #1900544
	ldr	x28, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #1896448
	ldr	x9, [x8, #3600]  // sel text
	nop
	ldr	x8, [x8, #2944]
	stp	x8, x9, [sp, #32]
	adrp	x8, #1900544
	ldr	x21, [x8, #1304]  // sel subviews
	nop
	ldr	x20, [x8, #1504]
L253f90:
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1921024
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L25400c
	mov	x0, x27
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x22, L254084
L25400c:
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w23, #38
	b.hi	L254060
	add	w23, w23, #1
	cbnz	x0, L253f90
L254060:
	adrp	x8, #1896448
	ldr	x1, [x8, #1856]  // sel accessibilityLabel
	ldr	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L2540a8
L254084:
	mov	x0, x27
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L2540a8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x21, x20, [sp, #16]
L2540bc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L254108
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #0
	b	L253eb8
L254108:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 254110   
sub_254110:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #1540096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1785856  // str "itemList"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L254168:
	adrp	x8, #1916928
	ldr	x0, [x8, #2784]
	adrp	x8, #1892352
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1916928
	ldr	x0, [x8, #2592]
	adrp	x8, #1892352
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1892352
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L25429c
	stp	x20, x19, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L254290
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x20, #1916928
L254208:
	mov	x25, #0
	adrp	x8, #1892352
	ldr	x27, [x8, #3936]  // sel addObject:
L254214:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L25422c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L25422c:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x25, lsl #3]
	ldr	x0, [x20, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L254264
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
L254264:
	add	x25, x25, #1
	cmp	x25, x26
	b.lo	L254214
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x24
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L254208
L254290:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x20, x19, [sp, #8]
L25429c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1540096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2542e8
	mov	x0, x21
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L2542e8:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L254304
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L254168
L254304:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 25430c   
sub_25430c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1785856  // str "tabKey"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L254344:
	adrp	x8, #1916928
	ldr	x0, [x8, #2632]
	adrp	x8, #1892352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L25438c
	adrp	x8, #1892352
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x20, eq
	b	L254390
L25438c:
	mov	x0, #0
L254390:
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
	cmp	w1, #1
	b.ne	L2543d4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L254344
L2543d4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2543dc   
sub_2543dc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x20, [x0, #32]
	adrp	x8, #1916928
	ldr	x0, [x8, #3056]
	adrp	x8, #1892352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L254438
	ldr	x0, [x19, #32]
	adrp	x8, #1896448
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	w2, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L254438:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 254444   
sub_254444:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #1916928
	ldr	x0, [x24, #2568]
	adrp	x8, #1892352
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1892352
	ldr	x23, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1675264  // str "inbox.hideGroups"
	add	x2, x2, #2144
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #1679360  // str "hide.tako"
	add	x2, x2, #1728
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w20, #0, L2544e8
	cbz	w21, L2545a8
L2544e8:
	adrp	x8, #1916928
	ldr	x0, [x8, #2592]
	adrp	x8, #1892352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L2545a8
	adrp	x8, #1540096
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #49612
	adr	x8, #200
	nop
	adrp	x9, #1634304
	add	x9, x9, #288
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	strb	w20, [sp, #40]
	adrp	x8, #1912832
	ldr	x1, [x8, #2200]  // sel indexesOfObjectsPassingTest:
	add	x2, sp, #8
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L2545b8
	adrp	x8, #1896448
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2208]  // sel removeObjectsAtIndexes:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x0, #1785856  // str "Tako chat left out of the inbox"
	add	x0, x0, #4064
	bl	sub_253494
	b	L2545c4
L2545a8:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	b	L2545cc
L2545b8:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
L2545c4:
	mov	x0, x20
	bl	imp_objc_release
L2545cc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 2545f0   
sub_2545f0:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x0
	adrp	x8, #1540096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1916928
	ldr	x0, [x8, #2568]
	adrp	x8, #1892352
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1679360  // str "hide.tako"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L254688
	mov	x0, x19
	bl	sub_254874
	tbz	w0, #0, L254688
	mov	w21, #1
	b	L254808
L254688:
	ldrb	w8, [x20, #32]
	cbz	w8, L2547e8
	str	x19, [sp]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #1789952  // str "isGroupChat"
	add	x8, x8, #32
	adrp	x9, #1789952  // str "isGroup"
	add	x9, x9, #64
	stp	x8, x9, [sp, #80]
	adrp	x8, #1916928
	ldr	x0, [x8, #2592]
	adrp	x8, #1892352
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2547d8
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #1892352
	adrp	x9, #1896448
	adrp	x10, #1896448
L25471c:
	mov	x22, #0
	ldr	x23, [x8, #2832]
	ldr	x24, [x9, #1664]
	ldr	x25, [x10, #856]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L254734:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L25474c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L25474c:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x22, lsl #3]
	mov	x0, x26
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2547a4
	mov	x0, x20
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, L2547f0
L2547a4:
	add	x22, x22, #1
	cmp	x19, x22
	b.ne	L254734
	add	x2, sp, #16
	add	x3, sp, #96
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #1892352
	adrp	x9, #1896448
	adrp	x10, #1896448
	cbnz	x0, L25471c
L2547d8:
	mov	x0, x21
	bl	imp_objc_release
L2547e0:
	mov	w21, #0
	b	L2547fc
L2547e8:
	mov	w21, #0
	b	L254808
L2547f0:
	mov	x0, x21
	bl	imp_objc_release
	mov	w21, #1
L2547fc:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp]
L254808:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1540096
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L25484c
	mov	x0, x21
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L25484c:
	bl	imp___stack_chk_fail
	b	L254858
	b	L254858
L254858:
	cmp	w1, #1
	b.ne	L25486c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2547e0
L25486c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 254874   
sub_254874:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L254928
	adrp	x8, #1896448
	ldr	x21, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1789952  // str "isBotChat"
	add	x2, x2, #0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
L2548d4:
	adrp	x2, #1646592  // str "name"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1916928
	ldr	x0, [x8, #2632]
	adrp	x8, #1892352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L254930
	cbnz	x22, L2549c4
	b	L254938
L254928:
	mov	w20, #0
	b	L254a40
L254930:
	mov	x0, x22
	bl	imp_objc_release
L254938:
	adrp	x2, #1716224  // str "peerUser"
	add	x2, x2, #3936
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #1667072  // str "nickname"
	add	x2, x2, #3136
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1916928
	ldr	x0, [x8, #2632]
	adrp	x8, #1892352
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L2549b0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	b	L2549b4
L2549b0:
	mov	x22, #0
L2549b4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L2549c4:
	cmp	x22, #0
	cset	w8, eq
	eor	w9, w20, #0x1
	orr	w8, w9, w8
	tbnz	w8, #0, L254a34
	adrp	x8, #1908736
	ldr	x1, [x8, #2752]  // sel rangeOfString:options:
	adrp	x2, #1785856  // str "tako"
	add	x2, x2, #4032
	mov	x0, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	cset	w20, ne
	b	L254a38
	b	L254a20
	cmp	w1, #1
	b.ne	L254a74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	w20, #0
	b	L2548d4
L254a20:
	cmp	w1, #1
	b.ne	L254a74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x22, #0
L254a34:
	mov	w20, #0
L254a38:
	mov	x0, x22
	bl	imp_objc_release
L254a40:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
	cmp	w1, #1
	b.ne	L254a74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L254938
L254a74:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 254a7c   
sub_254a7c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #1392640
	add	x0, x0, #3303
	bl	imp_objc_getClass
	adrp	x8, #4149248
	str	x0, [x8, #968]
	adrp	x0, #1392640
	add	x0, x0, #3348
	bl	imp_objc_getClass
	adrp	x8, #4149248
	str	x0, [x8, #976]
	adrp	x0, #1392640
	add	x0, x0, #3396
	bl	imp_objc_getClass
	adrp	x8, #4149248
	str	x0, [x8, #984]
	ldp	x29, x30, [sp], #16
	ret

// @function 254ac8   
sub_254ac8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	cbz	x0, L254b78
	mov	x19, x0
	adrp	x0, #4149248
	add	x0, x0, #1008
	bl	imp_os_unfair_lock_lock
	adrp	x23, #4149248
	ldr	x0, [x23, #1000]
	cbnz	x0, L254b34
	adrp	x8, #1921024
	ldr	x0, [x8, #64]
	adrp	x8, #1916928
	ldr	x1, [x8, #2496]  // sel mapTableWithKeyOptions:valueOptions:
	mov	w2, #258
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #1000]
	str	x0, [x23, #1000]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #1000]
L254b34:
	adrp	x8, #1892352
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #4149248
	add	x0, x0, #1008
	bl	imp_os_unfair_lock_unlock
	cbz	x20, L254b80
	adrp	x8, #1896448
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L254c24
L254b78:
	mov	w21, #0
	b	L254c2c
L254b80:
	mov	x0, x19
	bl	imp_class_getName
	mov	x21, x0
	cbz	x0, L254bc4
	adrp	x1, #1392640
	add	x1, x1, #3440
	mov	x0, x21
	bl	imp_strcasestr
	cbz	x0, L254bc0
	adr	x1, #957033
	nop
	mov	x0, x21
	bl	imp_strstr
	cmp	x0, #0
	cset	w21, eq
	b	L254bc4
L254bc0:
	mov	w21, #0
L254bc4:
	adrp	x22, #4149248
	add	x22, x22, #1008
	mov	x0, x22
	bl	imp_os_unfair_lock_lock
	ldr	x23, [x23, #1000]
	adrp	x8, #1916928
	ldr	x0, [x8, #2576]
	adrp	x8, #1892352
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x23
	mov	x2, x24
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_os_unfair_lock_unlock
L254c24:
	mov	x0, x20
	bl	imp_objc_release
L254c2c:
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 254c44   
sub_254c44:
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
	sub	sp, sp, #512
	mov	x19, x0
	adrp	x8, #1540096
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #1916928
	ldr	x0, [x8, #2640]
	adrp	x8, #1892352
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1916928
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	adrp	x8, #1892352
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x8, #4631389266797133824
	fmov	d2, x8
	fmov	d3, #26.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1892352
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1892352
	ldr	x20, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d8, #47396
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	stp	x25, x24, [sp, #112]
	stp	x23, x22, [sp, #8]
	cbz	x19, L254d78
	cmp	x19, #1
	b.eq	L25517c
	cmp	x19, #3
	b.ne	L2555cc
	nop
	ldr	d10, #48768
	b	L254d80
L254d78:
	nop
	ldr	d10, #48860
L254d80:
	nop
	ldr	d0, #47300
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #9.00000000
	fmov	d1, #6.00000000
	fmov	d2, #26.00000000
	fmov	d3, #14.00000000
	fmov	d4, #7.00000000
	bl	sub_255b40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #144]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1892352
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1896448
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1916928
	ldr	x0, [x8, #3384]
	adrp	x8, #1896448
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1695744  // str "transform.scale"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	adrp	x22, #1916928
	ldr	x0, [x22, #2576]
	adrp	x8, #1892352
	ldr	x19, [x8, #2736]  // sel numberWithInt:
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	stur	x0, [x29, #-216]
	ldr	x0, [x22, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-208]
	ldr	x0, [x22, #2576]
	fmov	d11, #1.00000000
	fsub	d9, d11, d10
	adrp	x8, #1892352
	ldr	x20, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-200]
	ldr	x0, [x22, #2576]
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-192]
	ldr	x0, [x22, #2576]
	fmul	d0, d10, d8
	fadd	d0, d0, d11
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-184]
	ldr	x0, [x22, #2576]
	nop
	ldr	d0, #341916
	fmul	d0, d10, d0
	fadd	d0, d0, d11
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x22, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-168]
	adrp	x8, #1916928
	ldr	x0, [x8, #2592]
	adrp	x8, #1892352
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #136]
	sub	x2, x29, #216
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1900544
	ldr	x1, [x8]  // sel setValues:
	ldr	x0, [sp, #152]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [x22, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #384]
	ldr	x0, [x22, #2576]
	nop
	ldr	d0, #46720
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #392]
	ldr	x0, [x22, #2576]
	nop
	ldr	d0, #46708
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #400]
	ldr	x0, [x22, #2576]
	nop
	ldr	d0, #46640
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #408]
	ldr	x0, [x22, #2576]
	nop
	ldr	d0, #49164
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #416]
	ldr	x0, [x22, #2576]
	nop
	ldr	d0, #341688
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #424]
	ldr	x0, [x22, #2576]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #432]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	add	x2, sp, #384
	ldr	x1, [sp, #136]
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	ldr	x22, [sp, #152]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #144]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #1896448
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #48824
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1646592  // str "p"
	add	x3, x3, #544
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L2555b4
L25517c:
	fmov	d0, #14.00000000
	fmov	d1, #2.00000000
	fmov	d2, #16.00000000
	fmov	d4, #8.00000000
	mov	v3.16b, v2.16b
	mov	x0, x25
	bl	sub_255b40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #144]
	adrp	x8, #1888256
	ldr	x19, [x8, #2984]  // sel layer
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1892352
	ldr	x21, [x8]  // sel addSublayer:
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	nop
	ldr	d0, #758760
	fmov	d1, #15.00000000
	fmov	d2, #7.00000000
	fmov	d4, #3.50000000
	mov	v3.16b, v2.16b
	mov	x0, x23
	bl	sub_255b40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #152]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x0, [x8, #3384]
	adrp	x8, #1892352
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1691648  // str "transform.scale"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	adrp	x19, #1912832
	ldr	x0, [x19, #2576]
	adrp	x8, #1888256
	ldr	x20, [x8, #2736]  // sel numberWithInt:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #328]
	ldr	x0, [x19, #2576]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #336]
	ldr	x0, [x19, #2576]
	adrp	x8, #1888256
	ldr	x21, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	d0, #45956
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #344]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #48392
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #352]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #45948
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #360]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #49096
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #368]
	ldr	x0, [x19, #2576]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #376]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	adrp	x8, #1888256
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #128]
	add	x2, sp, #328
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1896448
	ldr	x1, [x8]  // sel setValues:
	ldr	x0, [sp, #136]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #272]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #45588
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #280]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #422680
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #288]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #45844
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #296]
	ldr	x0, [x19, #2576]
	fmov	d0, #0.75000000
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #304]
	ldr	x0, [x19, #2576]
	nop
	ldr	d0, #758072
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #312]
	ldr	x0, [x19, #2576]
	ldr	x19, [sp, #144]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #320]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	add	x2, sp, #272
	ldr	x1, [sp, #128]
	mov	w3, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	ldr	x24, [sp, #136]
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldr	x22, [sp, #152]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #1896448
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #48156
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #1896448
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1646592  // str "p"
	add	x3, x3, #544
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L2555b4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x25, x24, [sp, #112]
	b	L255ad8
L2555cc:
	adrp	x8, #1888256
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #1892352
	ldr	x8, [x8]  // sel addSublayer:
	stp	x8, x9, [sp, #96]
	adrp	x8, #1892352
	ldr	x14, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x8, #1888256
	ldr	x26, [x8, #2736]  // sel numberWithInt:
	nop
	adrp	x9, #1896448
	adrp	x10, #1888256
	adrp	x11, #1900544
	adrp	x12, #1912832
	ldr	x15, [x8, #2768]
	adrp	x8, #1900544
	adrp	x13, #1900544
	ldr	x9, [x9]
	stp	x9, x14, [sp, #144]
	adrp	x9, #1896448
	adrp	x14, #1896448
	ldr	x10, [x10, #2744]
	stp	x10, x15, [sp, #80]
	adrp	x10, #1896448
	fmov	d13, xzr
	ldr	x15, [x11, #3312]
	ldr	x11, [x12, #2504]
	stp	x11, x15, [sp, #64]
	ldr	x11, [x8, #3264]
	mov	w27, #4
	fmov	d10, #4.00000000
	fmov	d11, #2.00000000
	ldr	x8, [x13, #3272]
	stp	x8, x11, [sp, #48]
	ldr	x11, [x9, #8]
	ldr	x8, [x14, #16]
	stp	x8, x11, [sp, #32]
	nop
	nop
	ldr	x10, [x10, #24]
	str	x10, [sp, #24]
	ldr	d14, #46384
	nop
	ldr	d15, #45280
	ldr	d12, #47884
	fmov	d8, #1.00000000
	ldr	x23, [sp, #88]
L255688:
	scvtf	d1, w27
	fmov	d0, #7.00000000
	fmov	d2, #30.00000000
	mov	v3.16b, v10.16b
	mov	x0, x25
	mov	v4.16b, v11.16b
	bl	sub_255b40
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #136]
	mov	x0, x24
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x0, [x8, #3384]
	ldr	x1, [sp, #152]
	adrp	x2, #1691648  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x19, #1912832
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #240]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #248]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #256]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #264]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	add	x2, sp, #240
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	str	x24, [sp, #128]
	ldr	x1, [sp, #144]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #208]
	ldr	x0, [x19, #2576]
	fmul	d9, d13, d14
	fadd	d0, d9, d14
	ldr	x21, [sp, #80]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #216]
	ldr	x0, [x19, #2576]
	fadd	d0, d9, d15
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #224]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #232]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	add	x2, sp, #208
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	ldr	x24, [sp, #72]
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x0, [x8, #3384]
	ldr	x1, [sp, #152]
	adrp	x2, #1691648  // str "transform.translation.y"
	add	x2, x2, #2752
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #176]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #184]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #192]
	ldr	x0, [x19, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #200]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	add	x2, sp, #176
	mov	x1, x23
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	ldr	x1, [sp, #144]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	ldr	x25, [sp, #112]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x21, [sp, #128]
	mov	x0, x21
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x0, [x8, #4016]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stp	x21, x22, [sp, #160]
	adrp	x8, #1912832
	ldr	x0, [x8, #2592]
	add	x2, sp, #160
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #40]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x20, [sp, #136]
	mov	x0, x20
	ldr	x1, [sp, #24]
	mov	x2, x19
	adrp	x3, #1646592  // str "p"
	add	x3, x3, #544
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldr	x24, [sp, #120]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fadd	d13, d13, d8
	add	w27, w27, #7
	cmp	w27, #25
	b.ne	L255688
L255ad8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1536000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L255b3c
	mov	x0, x24
	add	sp, sp, #512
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
	b	imp_objc_autoreleaseReturnValue
L255b3c:
	bl	imp___stack_chk_fail

// @function 255b40   
sub_255b40:
	stp	d13, d12, [sp, #-96]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v4.16b
	mov	x19, x0
	mov	v9.16b, v3.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v0.16b
	adrp	x8, #1912832
	ldr	x20, [x8, #3496]
	adrp	x8, #1888256
	ldr	x21, [x8, #2984]  // sel layer
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #1888256
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1888256
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #1888256
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 255c28   
sub_255c28:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L255c50
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L255c50:
	adrp	x8, #1912832
	ldr	x0, [x8, #2568]
	adrp	x8, #1888256
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1630208  // str "fx.press"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	adrp	x8, #4145152
	strb	w0, [x8, #1096]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #1912832
	ldr	x0, [x8, #2616]
	adrp	x8, #1888256
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1601536
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #1912832
	ldr	x0, [x8, #2984]
	adrp	x8, #1892352
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1630208
	add	x5, x5, #352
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
	adrp	x0, #1388544
	add	x0, x0, #3445
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #1912832
	ldr	x1, [x8, #2512]  // sel touchesBegan:withEvent:
	adr	x2, #440
	nop
	adrp	x3, #4145152
	add	x3, x3, #1016
	bl	imp_MSHookMessageEx
	adrp	x8, #1912832
	ldr	x1, [x8, #2520]  // sel touchesEnded:withEvent:
	adr	x2, #540
	nop
	adrp	x3, #4145152
	add	x3, x3, #1024
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1912832
	ldr	x1, [x8, #2528]  // sel touchesCancelled:withEvent:
	adr	x2, #636
	nop
	adrp	x3, #4145152
	add	x3, x3, #1032
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1892352
	ldr	x1, [x8, #1584]  // sel setHighlighted:
	adr	x2, #732
	nop
	adrp	x3, #4145152
	add	x3, x3, #1040
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #1904640
	ldr	x1, [x8, #864]  // sel setSelected:
	adr	x2, #900
	nop
	adrp	x3, #4145152
	add	x3, x3, #1048
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1388544
	add	x0, x0, #3455
	bl	imp_objc_getClass
	adrp	x8, #1892352
	ldr	x1, [x8, #3176]  // sel setState:
	adr	x2, #1976
	nop
	adrp	x3, #4145152
	add	x3, x3, #1056
	bl	imp_MSHookMessageEx
	adrp	x0, #1376256
	add	x0, x0, #3818
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #1892352
	ldr	x20, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #2768
	nop
	adrp	x3, #4145152
	add	x3, x3, #1064
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #1904640
	ldr	x21, [x8, #2624]  // sel prepareForReuse
	adr	x2, #2748
	nop
	adrp	x3, #4145152
	add	x3, x3, #1072
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1388544
	add	x0, x0, #3478
	bl	imp_objc_getClass
	mov	x19, x0
	adr	x2, #2716
	nop
	adrp	x3, #4145152
	add	x3, x3, #1080
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #2704
	nop
	adrp	x3, #4145152
	add	x3, x3, #1088
	mov	x0, x19
	mov	x1, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function 255e94   
sub_255e94:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #1912832
	ldr	x0, [x8, #2568]
	adrp	x8, #1888256
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1630208  // str "fx.press"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	adrp	x8, #4145152
	strb	w0, [x8, #1096]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 255eec   
sub_255eec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x8, [x8, #1016]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x0, x22
	bl	sub_256908
L255f44:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L255f44

// @function 255f6c   
sub_255f6c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4145152
	ldr	x8, [x8, #1024]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x0, x22
	bl	sub_256ec8
L255fc4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L255fc4

// @function 255fec   
sub_255fec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4141056
	ldr	x8, [x8, #1032]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x0, x22
	bl	sub_256ec8
L256044:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L256044

// @function 25606c   
sub_25606c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x21, x1
	mov	x20, x0
	adrp	x8, #1908736
	ldr	x1, [x8, #2536]  // sel isHighlighted
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4141056
	ldr	x8, [x8, #1040]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	eor	w8, w22, w19
	adrp	x9, #4141056
	ldrb	w9, [x9, #1096]
	cmp	w9, #0
	ccmp	w8, #0, #4, ne
	b.ne	L2560d8
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L2560d8:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	w19, L2560f4
	mov	x0, x20
	bl	sub_256908
	b	L2560fc
L2560f4:
	mov	x0, x20
	bl	sub_256ec8
L2560fc:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L25612c
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch
L25612c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 256134   
sub_256134:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #1531904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, #1900544
	ldr	x1, [x8, #848]  // sel isSelected
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #4141056
	ldr	x8, [x8, #1048]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	blr	x8
	tbnz	w22, #0, L2564f0
	cbz	w20, L2564f0
	adrp	x8, #4141056
	ldrb	w8, [x8, #1096]
	cbz	w8, L2564f0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #360]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L25652c
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x8, #1888256
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x20
	bl	imp_objc_msgSend
	fsub	d0, d8, d0
	nop
	ldr	d1, #42024
	fcmp	d0, d1
	b.gt	L25652c
	mov	x0, x19
	bl	sub_256ba8
	tbz	w0, #0, L25652c
	adrp	x8, #1884160
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1908736
	ldr	x21, [x8, #3384]
	adrp	x8, #1888256
	ldr	x22, [x8, #4088]  // sel animationWithKeyPath:
	bl	imp_objc_retain
	str	x0, [sp, #16]
	adrp	x2, #1687552  // str "transform.scale"
	add	x2, x2, #2912
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1900544
	ldr	x1, [x8, #24]  // sel setAdditive:
	str	x0, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x23, #1908736
	ldr	x0, [x23, #2576]
	adrp	x8, #1884160
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	str	x1, [sp, #24]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #80]
	ldr	x0, [x23, #2576]
	adrp	x8, #1884160
	ldr	x24, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	d0, #754484
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #88]
	ldr	x0, [x23, #2576]
	nop
	ldr	d0, #754460
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x28, x0
	str	x0, [sp, #96]
	ldr	x0, [x23, #2576]
	nop
	ldr	d0, #754436
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #104]
	ldr	x0, [x23, #2576]
	ldr	x1, [sp, #24]
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #112]
	adrp	x8, #1908736
	ldr	x0, [x8, #2592]
	adrp	x8, #1884160
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	str	x1, [sp, #8]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1892352
	ldr	x1, [x8]  // sel setValues:
	ldr	x0, [sp, #32]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x23, #2576]
	ldr	x1, [sp, #24]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #40]
	ldr	x0, [x23, #2576]
	nop
	ldr	d0, #44688
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #48]
	ldr	x0, [x23, #2576]
	nop
	ldr	d0, #41592
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x28, x0
	str	x0, [sp, #56]
	ldr	x0, [x23, #2576]
	nop
	ldr	d0, #42248
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #64]
	ldr	x0, [x23, #2576]
	ldr	x1, [sp, #24]
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #72]
	adrp	x8, #1908736
	ldr	x0, [x8, #2592]
	add	x2, sp, #40
	ldr	x1, [sp, #8]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1896448
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	ldr	x0, [sp, #32]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #1892352
	ldr	x1, [x8, #8]  // sel setDuration:
	fmov	d0, #0.50000000
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #1892352
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1781760  // str "cld.fx.pop"
	add	x3, x3, #256
	ldr	x0, [sp, #16]
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x21, [sp, #16]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L2564f0:
	ldur	x8, [x29, #-104]
	adrp	x9, #1531904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L256574
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	ret
L25652c:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #1531904
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L256574
	mov	x0, x19
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	b	imp_objc_release
L256574:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L25658c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2564f0
L25658c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 256594   
sub_256594:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #4141056
	ldr	x8, [x8, #1056]
	blr	x8
	cmp	x20, #3
	b.ne	L25683c
	adrp	x8, #4141056
	ldrb	w8, [x8, #1096]
	cbz	w8, L25683c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1884160
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L25686c
	adrp	x8, #1908736
	ldr	x0, [x8, #3056]
	adrp	x8, #1884160
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1884160
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25686c
	adrp	x8, #1908736
	ldr	x1, [x8, #2544]  // sel numberOfTapsRequired
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L25686c
	adrp	x8, #1888256
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L25686c
	adrp	x8, #1884160
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x8, #4638144666238189568
	fmov	d0, x8
	fcmp	d3, d0
	b.gt	L25686c
	nop
	ldr	d0, #41212
	fcmp	d2, d0
	b.gt	L25686c
	fmov	d0, #14.00000000
	fcmp	d2, d0
	b.mi	L25686c
	fcmp	d3, d0
	b.mi	L25686c
	adrp	x8, #1888256
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25686c
	adrp	x8, #1888256
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x20
	bl	imp_objc_msgSend
	nop
	ldr	d1, #40852
	fcmp	d0, d1
	b.mi	L25686c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #1888256
	ldr	x23, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x24, [x8, #616]
	nop
	adrp	x25, #1634304  // str "CLD"
	add	x25, x25, #768
	adrp	x26, #1634304  // str "Keyboard"
	add	x26, x26, #128
	ldr	x27, [x8, #1408]
	str	x0, [sp, #8]
L256720:
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25685c
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25685c
	mov	x0, x22
	mov	x1, x23
	adrp	x2, #1781760  // str "UIInput"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25685c
	mov	x0, x22
	mov	x1, x23
	adrp	x2, #1781760  // str "_UI"
	add	x2, x2, #96
	bl	imp_objc_msgSend
	tbnz	w0, #0, L25685c
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x28, x22
	cbnz	x22, L256720
	adrp	x8, #1884160
	ldr	x21, [x8, #2984]  // sel layer
	ldr	x24, [sp, #8]
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x2, #1781760  // str "cld.fx.out"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x23, L25686c
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, xzr
	bl	sub_256f9c
	mov	x0, x21
	b	L256868
L25683c:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	ret
L25685c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
L256868:
	bl	imp_objc_release
L25686c:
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
	b	L2568a4
	b	L2568a4
	b	L2568a4
L2568a4:
	cmp	w1, #1
	b.ne	L2568d0
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_end_catch
L2568d0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2568d8   
sub_2568d8:
	adrp	x8, #4141056
	ldr	x2, [x8, #1064]
	br	x2

// @function 2568e4   
sub_2568e4:
	adrp	x8, #4141056
	ldr	x2, [x8, #1072]
	br	x2

// @function 2568f0   
sub_2568f0:
	adrp	x8, #4141056
	ldr	x2, [x8, #1080]
	br	x2

// @function 2568fc   
sub_2568fc:
	adrp	x8, #4141056
	ldr	x2, [x8, #1088]
	br	x2

// @function 256908   
sub_256908:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4141056
	ldrb	w8, [x8, #1096]
	cbz	w8, L256b90
	adrp	x20, #1933312
	ldr	x1, [x20, #352]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L256b8c
	mov	x0, x19
	bl	sub_256ba8
	cbz	w0, L256b90
	ldr	x20, [x20, #352]
	adrp	x24, #1908736
	ldr	x0, [x24, #2576]
	adrp	x8, #1884160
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
	adrp	x8, #1933312
	ldr	x20, [x8, #360]
	ldr	x21, [x24, #2576]
	bl	imp_CACurrentMediaTime
	adrp	x8, #1884160
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	mov	x1, x22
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
	adrp	x8, #1884160
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #1781760  // str "cld.fx.out"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	adrp	x8, #1908736
	ldr	x0, [x8, #3480]
	adrp	x8, #1888256
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1687552  // str "transform.scale"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1900544
	ldr	x1, [x8, #24]  // sel setAdditive:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2576]
	adrp	x8, #1884160
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #728]  // sel setFromValue:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #2576]
	nop
	ldr	d0, #752484
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1892352
	ldr	x1, [x8, #8]  // sel setDuration:
	nop
	ldr	d0, #41348
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #1908736
	ldr	x0, [x8, #3704]
	adrp	x8, #1896448
	ldr	x1, [x8, #3256]  // sel functionWithControlPoints::::
	nop
	ldr	s1, #334800
	nop
	ldr	s0, #334788
	fmov	s3, #1.00000000
	mov	v2.16b, v0.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #3088]  // sel setTimingFunction:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1531904
	ldr	x8, [x8, #904]
	ldr	x2, [x8]
	adrp	x8, #1892352
	ldr	x1, [x8, #752]  // sel setFillMode:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #1892352
	ldr	x1, [x8, #744]  // sel setRemovedOnCompletion:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1892352
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1781760  // str "cld.fx.in"
	add	x3, x3, #192
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
L256b8c:
	bl	imp_objc_release
L256b90:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 256ba8   
sub_256ba8:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L256c00
	adrp	x8, #1888256
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L256c38
L256c00:
	mov	x0, x20
	bl	imp_objc_release
L256c08:
	mov	w28, #0
L256c0c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L256c38:
	adrp	x8, #1888256
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	nop
	ldr	d0, #39448
	fcmp	d8, d0
	b.mi	L256c08
	adrp	x8, #1908736
	ldr	x0, [x8, #3088]
	adrp	x8, #1884160
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1884160
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256c08
	adrp	x8, #1908736
	ldr	x0, [x8, #3592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256c08
	adrp	x8, #1908736
	ldr	x0, [x8, #3232]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256c08
	adrp	x8, #1912832
	ldr	x0, [x8, #464]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256c08
	adrp	x8, #1908736
	ldr	x0, [x8, #3672]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256c08
	adrp	x8, #1884160
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	w28, #0
	mov	x8, #4638144666238189568
	fmov	d0, x8
	fcmp	d3, d0
	b.gt	L256c0c
	nop
	ldr	d0, #39488
	fcmp	d2, d0
	b.gt	L256c0c
	fmov	d0, #14.00000000
	fcmp	d2, d0
	b.mi	L256c0c
	fcmp	d3, d0
	b.mi	L256c0c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1888256
	ldr	x22, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1634304  // str "CLD"
	add	x2, x2, #768
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256eb0
	adrp	x2, #1781760  // str "_UI"
	add	x2, x2, #96
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256eb0
	adrp	x8, #1888256
	ldr	x23, [x8, #616]  // sel containsString:
	adrp	x2, #1634304  // str "Keyboard"
	add	x2, x2, #128
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256eb0
	adrp	x8, #1888256
	ldr	x24, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L256ec0
	mov	x27, x0
	adrp	x26, #1634304  // str "CLD"
	add	x26, x26, #768
L256e0c:
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256ea0
	mov	x0, x28
	mov	x1, x23
	adrp	x2, #1634304  // str "Keyboard"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	tbnz	w0, #0, L256ea0
	mov	x0, x28
	mov	x1, x22
	adrp	x2, #1781760  // str "UIInput"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	cbnz	w0, L256ea0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	w28, #1
	mov	x27, x25
	cbnz	x25, L256e0c
	b	L256eb4
L256ea0:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L256eb0:
	mov	w28, #0
L256eb4:
	mov	x0, x21
	bl	imp_objc_release
	b	L256c0c
L256ec0:
	mov	w28, #1
	b	L256eb4

// @function 256ec8   
sub_256ec8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #1933312
	ldr	x1, [x21, #352]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L256f88
	ldr	x1, [x21, #352]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #1884160
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1888256
	ldr	x1, [x8, #4080]  // sel animationForKey:
	adrp	x21, #1781760  // str "cld.fx.in"
	add	x21, x21, #192
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	adrp	x8, #1888256
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	x22, L256f80
	nop
	ldr	d0, #41508
	mov	x0, x20
	bl	sub_256f9c
L256f80:
	mov	x0, x20
	bl	imp_objc_release
L256f88:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 256f9c   
sub_256f9c:
	sub	sp, sp, #224
	stp	d15, d14, [sp, #64]
	stp	d13, d12, [sp, #80]
	stp	d11, d10, [sp, #96]
	stp	d9, d8, [sp, #112]
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	v9.16b, v0.16b
	adrp	x8, #1531904
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #1908736
	ldr	x0, [x23, #2784]
	adrp	x8, #1884160
	ldr	x22, [x8, #3920]  // sel array
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, #2784]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x23, #2784]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fabs	d0, d9
	fcmp	d9, #0.0
	nop
	ldr	d1, #751032
	fcsel	d0, d0, d1, ne
	fneg	d0, d0
	str	d0, [sp, #24]
	adrp	x8, #1880064
	ldr	x23, [x8, #2744]  // sel numberWithDouble:
	nop
	ldr	x24, [x8, #3936]
	mov	w26, #41
	nop
	ldr	d0, #334376
	str	d0, [sp, #32]
	mov	x27, #4630826316843712512
	nop
	ldr	d0, #750984
	str	d0, [sp, #16]
	nop
	ldr	d0, #38356
	str	d0, [sp, #8]
	nop
	ldr	d13, #38416
	adrp	x28, #1904640
	fmov	d8, xzr
L2570a4:
	ldr	d0, [sp, #32]
	fmul	d0, d8, d0
	fmov	d11, x27
	fdiv	d10, d0, d11
	fmov	d0, #-6.50000000
	fmul	d0, d10, d0
	bl	imp_exp
	ldr	d1, [sp, #24]
	fmul	d12, d0, d1
	ldr	d0, [sp, #16]
	fmul	d10, d10, d0
	mov	v0.16b, v10.16b
	bl	imp_cos
	fmul	d14, d0, d12
	ldr	d1, [sp, #8]
	fmul	d15, d0, d1
	fadd	d0, d10, d13
	bl	imp_cos
	fmov	d1, #0.75000000
	fmul	d0, d0, d1
	fadd	d0, d15, d0
	fmul	d0, d12, d0
	cmp	w26, #41
	fcsel	d0, d9, d0, eq
	fcsel	d1, d9, d14, eq
	subs	w26, w26, #1
	fmov	d2, xzr
	fcsel	d10, d2, d0, eq
	fcsel	d0, d2, d1, eq
	ldr	x0, [x28, #2576]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x28, #2576]
	mov	x1, x23
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x28, #2576]
	fdiv	d0, d8, d11
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	fmov	d0, #1.00000000
	fadd	d8, d8, d0
	cbnz	w26, L2570a4
	adrp	x25, #1904640
	ldr	x0, [x25, #3384]
	adrp	x8, #1884160
	ldr	x24, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1777664  // str "transform.scale.x"
	add	x2, x2, #224
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x25, #3384]
	adrp	x2, #1687552  // str "transform.scale.y"
	add	x2, x2, #2912
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1896448
	ldr	x25, [x8, #24]  // sel setAdditive:
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1888256
	ldr	x25, [x8]  // sel setValues:
	mov	x0, x23
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #1892352
	ldr	x25, [x8, #3312]  // sel setKeyTimes:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #1527808
	ldr	x8, [x8, #832]
	ldr	x25, [x8]
	adrp	x8, #1904640
	ldr	x26, [x8, #2408]  // sel setCalculationMode:
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #1904640
	ldr	x0, [x8, #4016]
	adrp	x8, #1892352
	ldr	x1, [x8, #3264]  // sel animation
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x23, x24, [sp, #40]
	adrp	x8, #1904640
	ldr	x0, [x8, #2592]
	adrp	x8, #1880064
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1892352
	ldr	x1, [x8, #3272]  // sel setAnimations:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #1888256
	ldr	x1, [x8, #8]  // sel setDuration:
	mov	x0, x25
	ldr	d0, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #1888256
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1777664  // str "cld.fx.out"
	add	x3, x3, #160
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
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
	ldr	x8, [sp, #56]
	adrp	x9, #1527808
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2573c8
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	ldp	d9, d8, [sp, #112]
	ldp	d11, d10, [sp, #96]
	ldp	d13, d12, [sp, #80]
	ldp	d15, d14, [sp, #64]
	add	sp, sp, #224
	ret
L2573c8:
	bl	imp___stack_chk_fail

// @function 2573cc   
sub_2573cc:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 2573f0   
sub_2573f0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257410   
sub_257410:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257430   
sub_257430:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257450   
sub_257450:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257470   
sub_257470:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257490   
sub_257490:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 2574b0   
sub_2574b0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 2574d0   
sub_2574d0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	ldp	x29, x30, [sp], #16
	b	imp_objc_end_catch

// @function 2574ec   
sub_2574ec:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 25750c   
sub_25750c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 25752c   
sub_25752c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1a9b60
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 25754c   
sub_25754c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257570   
sub_257570:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257590   
sub_257590:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 2575b0   
sub_2575b0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 2575d0   
sub_2575d0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 2575f0   
sub_2575f0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257610   
sub_257610:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257630   
sub_257630:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257650   
sub_257650:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257670   
sub_257670:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret

// @function 257690   
sub_257690:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_objc_begin_catch
	bl	sub_1fb0a4
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x29, x30, [sp], #16
	ret
