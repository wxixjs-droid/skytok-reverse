// @function 121158   
sub_121158:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3194880
	ldr	x1, [x8, #2712]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L121204
	adrp	x8, #3149824
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3174400
	ldr	x0, [x8, #2696]
	adrp	x8, #3149824
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L12120c
	mov	x0, x19
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L121210
L121204:
	mov	x21, #0
	b	L121218
L12120c:
	mov	x21, #0
L121210:
	mov	x0, x20
	bl	imp_objc_release
L121218:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 121234   
sub_121234:
	sub	sp, sp, #304
	stp	d9, d8, [sp, #192]
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	bl	sub_3df60
	tbnz	w0, #0, L121b50
	adrp	x24, #3174400
	ldr	x0, [x24, #2568]
	adrp	x8, #3149824
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2891776  // str "feature.profileBanner"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #3153920
	cbz	x19, L1212c8
	adrp	x8, #3153920
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L121314
L1212c8:
	adrp	x0, #2609152
	add	x0, x0, #1446
	bl	imp_objc_getClass
	ldr	x1, [x21, #1192]
	adr	x2, #2272
	nop
	adrp	x3, #3219456
	add	x3, x3, #64
	bl	imp_MSHookMessageEx
	adrp	x0, #2609152
	add	x0, x0, #2610
	bl	imp_objc_getClass
	adrp	x8, #3149824
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	adr	x2, #5284
	nop
	adrp	x3, #3219456
	add	x3, x3, #72
	bl	imp_MSHookMessageEx
L121314:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3149824
	ldr	x21, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2891776  // str "feature.m3TabBar"
	add	x2, x2, #2880
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x25, #3219456
	strb	w0, [x25, #80]
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2891776  // str "feature.m3Profile"
	add	x2, x2, #2944
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2965504  // str "m3.tabbarFails"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	ldrb	w8, [x25, #80]
	cbz	w8, L12143c
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2965504  // str "m3.tabbarLaunching"
	add	x2, x2, #3072
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w21, L12143c
	add	x21, x22, #1
	cmp	x22, #2
	b.lt	L121440
	ldrb	w8, [x25, #80]
	cbz	w8, L121440
	adrp	x8, #3174400
	ldr	x0, [x8, #2560]
	adrp	x8, #3149824
	ldr	x1, [x8, #2712]  // sel log:
	str	x21, [sp]
	adrp	x2, #2965504  // str "m3 tabbar: %ld launches did not get through \u2014 skipped this launch only"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x21, #0
	strb	wzr, [x25, #80]
	b	L121440
L12143c:
	mov	x21, #0
L121440:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2965504  // str "m3.tabbarFails"
	add	x3, x3, #3040
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldrb	w2, [x25, #80]
	adrp	x8, #3149824
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2965504  // str "m3.tabbarLaunching"
	add	x3, x3, #3072
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldrb	w9, [x25, #80]
	adrp	x24, #3174400
	adrp	x28, #3174400
	adrp	x8, #3149824
	cbz	w9, L121a70
	mov	x23, x28
	str	x19, [sp, #16]
	sub	x9, x29, #136
	stp	xzr, x9, [x29, #-136]
	adrp	x10, #1306624
	ldr	d0, [x10, #2280]
	stur	d0, [x29, #-120]
	sturb	wzr, [x29, #-112]
	adrp	x28, #2797568
	ldr	x28, [x28, #768]
	str	x28, [sp, #112]
	nop
	ldr	d8, [x10, #1600]
	adr	x10, #5144
	nop
	adrp	x11, #2871296
	add	x11, x11, #3592
	str	d8, [sp, #120]
	stp	x10, x11, [sp, #128]
	str	x9, [sp, #144]
	ldr	x0, [x24, #2616]
	ldr	x1, [x8, #2888]
	mov	x20, x1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	ldr	x0, [x23, #2984]
	adrp	x8, #3153920
	ldr	x21, [x8, #848]  // sel mainQueue
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2797568
	ldr	x8, [x8, #384]
	ldr	x25, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x28, [sp, #72]
	str	d8, [sp, #80]
	adr	x8, #5228
	nop
	adrp	x19, #2871296
	add	x19, x19, #3640
	stp	x8, x19, [sp, #88]
	add	x0, sp, #112
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #104]
	adrp	x8, #3149824
	ldr	x22, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	add	x5, sp, #72
	ldr	x0, [sp, #24]
	mov	x1, x22
	mov	x2, x25
	mov	x3, #0
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x23, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2797568
	ldr	x8, [x8, #392]
	ldr	x27, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x28, [sp, #32]
	str	d8, [sp, #40]
	adr	x8, #5152
	nop
	stp	x8, x19, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #64]
	add	x5, sp, #32
	ldr	x0, [sp, #24]
	mov	x1, x22
	mov	x2, x27
	mov	x3, #0
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	mov	x28, x23
	ldr	x0, [x23, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2797568
	ldr	x8, [x8, #408]
	ldr	x27, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x5, #2871296
	add	x5, x5, #3688
	ldr	x0, [sp, #24]
	mov	x1, x22
	mov	x2, x27
	mov	x3, #0
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x28, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x5, #2871296
	add	x5, x5, #3688
	ldr	x0, [sp, #24]
	mov	x1, x22
	mov	x2, x25
	mov	x3, #0
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	adrp	x0, #2605056
	add	x0, x0, #3220
	bl	imp_objc_getClass
	mov	x26, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	adr	x2, #5496
	nop
	adrp	x3, #3219456
	add	x3, x3, #96
	bl	imp_MSHookMessageEx
	adrp	x8, #3153920
	ldr	x1, [x8, #1488]  // sel pointInside:withEvent:
	adr	x2, #5900
	nop
	adrp	x3, #3219456
	add	x3, x3, #104
	mov	x0, x26
	bl	imp_MSHookMessageEx
	adrp	x8, #3153920
	ldr	x25, [x8, #1192]  // sel layoutSubviews
	adr	x2, #5992
	nop
	adrp	x3, #3219456
	add	x3, x3, #112
	mov	x0, x26
	mov	x1, x25
	bl	imp_MSHookMessageEx
	adrp	x0, #2215936
	add	x0, x0, #1115
	bl	imp_objc_getClass
	adrp	x8, #3153920
	ldr	x1, [x8, #1376]  // sel hitTest:withEvent:
	adr	x2, #13348
	nop
	adrp	x3, #3219456
	add	x3, x3, #120
	bl	imp_MSHookMessageEx
	adrp	x0, #2613248
	add	x0, x0, #1532
	bl	imp_objc_getClass
	mov	x27, x0
	adrp	x8, #3166208
	ldr	x26, [x8, #1696]  // sel setSelectedIndex:
	adr	x2, #14596
	nop
	adrp	x3, #3219456
	add	x3, x3, #128
	mov	x1, x26
	bl	imp_MSHookMessageEx
	adrp	x8, #3166208
	ldr	x1, [x8, #1704]  // sel setSelectedButtonType:
	adr	x2, #14608
	nop
	adrp	x3, #3219456
	add	x3, x3, #136
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x8, #3166208
	ldr	x1, [x8, #1712]  // sel updateSelectedButtonType:
	adr	x2, #14620
	nop
	adrp	x3, #3219456
	add	x3, x3, #144
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x8, #3166208
	ldr	x1, [x8, #1720]  // sel updateTabStatusWithSelectedTab:allowsRepeatSelect:
	adr	x2, #14632
	nop
	adrp	x3, #3219456
	add	x3, x3, #152
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x0, #2613248
	add	x0, x0, #1552
	bl	imp_objc_getClass
	adr	x2, #14640
	nop
	adrp	x3, #3219456
	add	x3, x3, #160
	mov	x1, x25
	bl	imp_MSHookMessageEx
	adrp	x0, #2613248
	add	x0, x0, #1572
	bl	imp_objc_getClass
	mov	x27, x0
	adr	x2, #14944
	nop
	adrp	x3, #3219456
	add	x3, x3, #168
	mov	x1, x25
	bl	imp_MSHookMessageEx
	adrp	x8, #3166208
	ldr	x1, [x8, #1728]  // sel setShowsUnreadDot:withCount:
	adr	x2, #15256
	nop
	adrp	x3, #3219456
	add	x3, x3, #176
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x8, #3166208
	ldr	x1, [x8, #1736]  // sel setShowsUnreadDot:withCount:maxShowCount:
	adr	x2, #15540
	nop
	adrp	x3, #3219456
	add	x3, x3, #184
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x8, #3166208
	ldr	x1, [x8, #1744]  // sel setStatus:
	adr	x2, #15824
	nop
	adrp	x3, #3219456
	add	x3, x3, #192
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x0, #2613248
	add	x0, x0, #1588
	bl	imp_objc_getClass
	mov	x27, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #984]  // sel didMoveToSuperview
	adr	x2, #15844
	nop
	adrp	x3, #3219456
	add	x3, x3, #200
	bl	imp_MSHookMessageEx
	adrp	x8, #3149824
	ldr	x1, [x8, #3120]  // sel setFrame:
	adr	x2, #15860
	nop
	adrp	x3, #3219456
	add	x3, x3, #208
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adrp	x8, #3153920
	ldr	x1, [x8, #200]  // sel setCenter:
	adr	x2, #15896
	nop
	adrp	x3, #3219456
	add	x3, x3, #216
	mov	x0, x27
	bl	imp_MSHookMessageEx
	adr	x2, #15940
	nop
	adrp	x3, #3219456
	add	x3, x3, #224
	mov	x0, x27
	mov	x1, x25
	bl	imp_MSHookMessageEx
	adrp	x0, #2613248
	add	x0, x0, #1615
	bl	imp_objc_getClass
	mov	x27, x0
	adrp	x8, #3166208
	ldr	x1, [x8, #1752]  // sel setSelectedViewController:
	adr	x2, #15932
	nop
	adrp	x3, #3219456
	add	x3, x3, #232
	bl	imp_MSHookMessageEx
	adr	x2, #16044
	nop
	adrp	x3, #3219456
	add	x3, x3, #240
	mov	x0, x27
	mov	x1, x26
	bl	imp_MSHookMessageEx
	adrp	x0, #2605056
	add	x0, x0, #3193
	bl	imp_objc_getClass
	adr	x2, #16096
	nop
	adrp	x3, #3219456
	add	x3, x3, #248
	mov	x1, x25
	bl	imp_MSHookMessageEx
	adrp	x0, #2609152
	add	x0, x0, #346
	bl	imp_objc_getClass
	adrp	x8, #3153920
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #17792
	nop
	adrp	x3, #3219456
	add	x3, x3, #256
	bl	imp_MSHookMessageEx
	adrp	x8, #3174400
	ldr	x0, [x8, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x28, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2801664
	nop
	ldr	x27, [x8, #1680]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x5, #2871296
	add	x5, x5, #3752
	mov	x0, x25
	mov	x1, x22
	mov	x2, x27
	mov	x3, #0
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	sub	x0, x29, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x19, [sp, #16]
	adrp	x24, #3174400
	b	L121a84
L121a70:
	ldr	x20, [x8, #2888]
	adrp	x8, #3153920
	ldr	x21, [x8, #848]  // sel mainQueue
	adrp	x8, #3149824
	ldr	x22, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
L121a84:
	adrp	x0, #2215936
	add	x0, x0, #2249
	bl	imp_objc_getClass
	adrp	x8, #3153920
	ldr	x23, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #18104
	nop
	adrp	x3, #3219456
	add	x3, x3, #264
	mov	x1, x23
	bl	imp_MSHookMessageEx
	adrp	x0, #2215936
	add	x0, x0, #2278
	bl	imp_objc_getClass
	adr	x2, #18132
	nop
	adrp	x3, #3219456
	add	x3, x3, #272
	mov	x1, x23
	bl	imp_MSHookMessageEx
	ldr	x0, [x24, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2863104
	nop
	ldr	x23, [x8, #160]
	ldr	x0, [x28, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #2871296
	add	x5, x5, #3784
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L121b50:
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	ldp	d9, d8, [sp, #192]
	add	sp, sp, #304
	ret
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
	b	L121b9c
L121b9c:
	mov	x19, x0
	sub	x0, x29, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 121bb8   
sub_121bb8:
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
	sub	sp, sp, #848
	mov	x19, x0
	adrp	x8, #2797568
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #3219456
	ldr	x8, [x8, #64]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3153920
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	adrp	x8, #3149824
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	str	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #144]
	cbz	x8, L1226b8
	mov	v9.16b, v3.16b
	adrp	x8, #3153920
	ldr	x22, [x8, #1464]  // sel isHidden
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fcmp	d9, d0
	cset	w8, mi
	orr	w8, w8, w0
	tbnz	w8, #0, L1226b8
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	adrp	x8, #1306624
	ldr	d0, [x8, #1568]
	fmul	d0, d2, d0
	fcmp	d8, d0
	b.mi	L1226b8
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	adrp	x8, #1306624
	ldr	d0, [x8, #3448]
	fmul	d0, d3, d0
	fcmp	d9, d0
	b.hi	L121ed4
	adrp	x8, #3174400
	ldr	x20, [x8, #2784]
	adrp	x8, #3153920
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	str	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3149824
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	x0, L121f84
	mov	w26, #0
	adrp	x8, #3149824
	ldr	x21, [x8, #3560]  // sel firstObject
	adrp	x8, #3153920
	ldr	x23, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x9, [x8, #1472]
	adrp	x8, #3149824
	ldr	x8, [x8, #2928]  // sel class
	stp	x8, x9, [sp, #184]
	adrp	x8, #3149824
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #176]
	adrp	x8, #3149824
	ldr	x9, [x8, #3600]  // sel text
	nop
	ldr	x8, [x8, #2944]
	stp	x8, x9, [sp, #128]
	adrp	x8, #3153920
	mov	w24, #1
	adrp	x9, #1306624
	ldr	d10, [x9, #1648]
	ldr	x8, [x8, #1504]
	str	x8, [sp, #152]
L121d94:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L121ea0
	mov	x0, x27
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L121ea0
	adrp	x8, #3174400
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cbz	w0, L121e34
	mov	x0, x27
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	w28, #1
	cbz	x0, L121e38
	mov	w25, #1
	b	L121e60
L121e34:
	mov	w28, #0
L121e38:
	adrp	x8, #3174400
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x25, x0
	cbz	w28, L121e68
L121e60:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
L121e68:
	cmp	w25, #0
	csel	w24, wzr, w24, ne
	mov	x0, x27
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	ldr	x1, [sp, #152]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L121ea0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	tbz	w24, #0, L121ec8
	cmp	w26, #298
	b.hi	L121ec8
	add	w26, w26, #1
	cbnz	x0, L121d94
L121ec8:
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w24, #0, L121f8c
L121ed4:
	cbz	x19, L121ef0
	adrp	x8, #3149824
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #704
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L121efc
L121ef0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	str	q0, [sp, #704]
L121efc:
	add	x0, sp, #704
	bl	imp_CGAffineTransformIsIdentity
	tbnz	w0, #0, L1226b8
	adrp	x8, #2797568
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #576]
	ldr	q0, [x8, #32]
	str	q0, [sp, #608]
	adrp	x8, #3149824
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #576
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3174400
	ldr	x20, [x8, #2560]
	adrp	x8, #3149824
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #2712]  // sel log:
	str	d9, [sp, #8]
	str	x0, [sp]
	adrp	x2, #2969600  // str "banner: not a pure banner (%@, h=%.0f) \u2014 left as TikTok laid it out"
	add	x2, x2, #512
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	b	L1226b4
L121f84:
	mov	x0, x20
	bl	imp_objc_release
L121f8c:
	adrp	x8, #3153920
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3158016
	ldr	x21, [x8, #56]  // sel center
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d13, #0.50000000
	fmul	d0, d8, d13
	fsub	d0, d10, d0
	fmul	d2, d9, d13
	fsub	d1, d1, d2
	adrp	x8, #3153920
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	str	x1, [sp, #184]
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	fcmp	d0, d13
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fccmp	d8, d0, #0, hi
	b.gt	L1226b8
	adrp	x20, #3190784
	ldr	x1, [x20, #2736]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	fmov	d13, #1.00000000
	cbz	x0, L122084
	adrp	x8, #3149824
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x21, x0
	bl	imp_objc_msgSend
	fadd	d0, d0, d13
	fcmp	d8, d0
	mov	x0, x21
	b.gt	L1226b4
L122084:
	str	x0, [sp, #24]
	ldr	x20, [x20, #2736]
	adrp	x8, #3170304
	ldr	x0, [x8, #2576]
	adrp	x8, #3145728
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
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
	fadd	d0, d9, d8
	fdiv	d0, d0, d9
	add	x8, sp, #480
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	fmov	d0, #-0.50000000
	fmul	d1, d8, d0
	add	x8, sp, #432
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	add	x8, sp, #528
	add	x0, sp, #480
	add	x1, sp, #432
	bl	imp_CGAffineTransformConcat
	ldp	q0, q1, [sp, #528]
	stp	q0, q1, [sp, #384]
	ldr	q0, [sp, #560]
	str	q0, [sp, #416]
	adrp	x8, #3145728
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #384
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x20, #3190784
	ldr	x1, [x20, #2744]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	cbnz	x0, L12217c
	adrp	x8, #3170304
	ldr	x0, [x8, #3640]
	adrp	x8, #3153920
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x1, [x20, #2744]
	mov	x0, x19
	str	x2, [sp, #128]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L12217c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	adrp	x8, #3149824
	ldr	x1, [x8, #3800]  // sel allObjects
	ldr	x0, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	add	x3, sp, #704
	str	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L122260
	ldr	x8, [sp, #336]
	ldr	x25, [x8]
	adrp	x26, #3149824
	fmov	d9, #1.00000000
L1221d4:
	mov	x27, #0
	adrp	x8, #3149824
	ldr	x21, [x8, #32]  // sel setAlpha:
	ldr	x23, [x26, #3776]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1221ec:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L122204
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L122204:
	ldr	x8, [sp, #328]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	bl	sub_128f48
	cbz	w0, L122238
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #128]
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
L122238:
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L1221ec
	add	x2, sp, #320
	add	x3, sp, #704
	mov	x0, x20
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1221d4
L122260:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3149824
	ldr	x1, [x8, #976]  // sel rootViewController
	ldr	x0, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	ldr	x8, [sp, #144]
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3170304
	ldr	x0, [x8, #2784]
	adrp	x8, #3149824
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x23, [sp, #16]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	mov	x21, #0
	mov	w23, #0
	adrp	x8, #3145728
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #32]
	fmov	d0, #2.00000000
	fadd	d14, d8, d0
	adrp	x8, #1302528
	ldr	d15, [x8, #1672]
	nop
	ldr	d0, [x8, #1856]
	str	d0, [sp, #72]
L122318:
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cmp	x21, #1499
	b.hi	L122698
	cbz	x0, L122698
	adrp	x8, #3170304
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #256
	add	x3, sp, #576
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w23, [sp, #44]
	str	x20, [sp, #168]
	cbz	x0, L122678
	ldr	x8, [sp, #272]
	ldr	x25, [x8]
L12238c:
	str	x21, [sp, #152]
	mov	x23, #0
	adrp	x8, #3149824
	ldr	x20, [x8, #1552]  // sel isDescendantOfView:
	nop
	ldr	x8, [x8, #1536]
	str	x8, [sp, #192]
	adrp	x8, #3149824
	ldr	x27, [x8, #1800]  // sel getWhite:alpha:
	nop
	ldr	x8, [x8, #1472]
	str	x8, [sp, #136]
	adrp	x8, #3145728
	ldr	x8, [x8, #3928]  // sel containsObject:
	str	x8, [sp, #120]
	adrp	x8, #3149824
	ldr	x9, [x8, #32]  // sel setAlpha:
	adrp	x8, #3145728
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #96]
	adrp	x8, #3145728
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2712]
	stp	x8, x9, [sp, #80]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	adrp	x8, #3149824
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #176]
L122404:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L12241c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L12241c:
	ldr	x8, [sp, #264]
	ldr	x21, [x8, x23, lsl #3]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x21, x19
	cset	w8, eq
	orr	w8, w0, w8
	tbnz	w8, #0, L12252c
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12252c
	mov	x0, x21
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #184]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	str	xzr, [sp, #248]
	mov	x0, x21
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x3, sp, #248
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1224e4
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	fcmp	d0, d13
	b.ls	L12253c
L1224e4:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	fcmp	d0, d8
	b.hi	L12252c
	mov	x0, x21
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x0, x1, [sp, #168]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L12252c:
	add	x23, x23, #1
	cmp	x28, x23
	b.ne	L122404
	b	L122654
L12253c:
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	fmov	d1, #10.00000000
	fcmp	d12, d1
	b.lt	L1224e4
	fcmp	d0, d14
	b.hi	L1224e4
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	fmul	d0, d2, d15
	fcmp	d11, d0
	b.lt	L1224e4
	ldr	d0, [sp, #248]
	fcmp	d0, d15
	b.lt	L1224e4
	mov	x0, x21
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	ldr	d1, [sp, #72]
	fcmp	d0, d1
	b.le	L1224e4
	ldp	x1, x0, [sp, #120]
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1224e4
	mov	x0, x21
	bl	sub_128f48
	tbnz	w0, #0, L1224e4
	fmov	d0, xzr
	mov	x0, x21
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #96]
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #3170304
	ldr	x8, [x8, #2560]
	str	x8, [sp, #48]
	mov	x0, x21
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x8, [sp, #56]
	stp	x8, x0, [sp]
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #80]
	adrp	x2, #2965504  // str "banner: hid %@ %@ over the banner"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	b	L1224e4
L122654:
	add	x2, sp, #256
	add	x3, sp, #576
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x21, [sp, #152]
	add	x21, x28, x21
	cbnz	x0, L12238c
L122678:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	w23, [sp, #44]
	add	w23, w23, #1
	cmp	w23, #14
	b.ne	L122318
L122698:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
L1226b4:
	bl	imp_objc_release
L1226b8:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1226c8:
	adrp	x8, #2793472
	ldr	x8, [x8, #768]
	str	x8, [sp, #208]
	adrp	x8, #1302528
	ldr	d0, [x8, #1600]
	adr	x8, #17828
	nop
	str	d0, [sp, #216]
	adrp	x9, #2793472
	add	x9, x9, #2368
	stp	x8, x9, [sp, #224]
	str	x19, [sp, #240]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2793472
	ldr	x0, [x0, #808]
	add	x1, sp, #208
	bl	imp_dispatch_async
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2793472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12276c
	add	sp, sp, #848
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
L12276c:
	bl	imp___stack_chk_fail
	b	L122788
	b	L122788
	b	L122788
	b	L122788
	b	L122788
	b	L122788
L122788:
	cmp	w1, #1
	b.ne	L12279c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1226c8
L12279c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1227a4   
sub_1227a4:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_CFAbsoluteTimeGetCurrent
	fmov	d1, #1.50000000
	fcmp	d0, d1
	b.pl	L1228c8
	adrp	x8, #3145728
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3149824
	ldr	x25, [x8, #616]  // sel containsString:
	adrp	x2, #2965504  // str "Background"
	add	x2, x2, #832
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L122894
	adrp	x2, #2957312  // str "Preview"
	add	x2, x2, #2112
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L122894
	adrp	x2, #2957312  // str "Photo"
	add	x2, x2, #2048
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L122894
	adrp	x2, #2965504  // str "Browser"
	add	x2, x2, #864
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L122894
	adrp	x2, #2965504  // str "Viewer"
	add	x2, x2, #896
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1228c0
L122894:
	adrp	x8, #3170304
	ldr	x0, [x8, #2560]
	adrp	x8, #3145728
	ldr	x1, [x8, #2712]  // sel log:
	str	x24, [sp]
	adrp	x2, #2965504  // str "banner: auto-tap would open %@ \u2014 dropped, this profile is not tapped again"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L1228e8
L1228c0:
	mov	x0, x24
	bl	imp_objc_release
L1228c8:
	adrp	x8, #3215360
	ldr	x8, [x8, #72]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blr	x8
L1228e8:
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

// @function 122910   
sub_122910:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L122940
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L122940:
	mov	w9, #1
	strb	w9, [x8, #24]
	adrp	x21, #3170304
	ldr	x0, [x21, #2568]
	adrp	x8, #3145728
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2961408  // str "m3.tabbarLaunching"
	add	x3, x3, #3072
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2961408  // str "m3.tabbarFails"
	add	x3, x3, #3040
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1229d0   
sub_1229d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	mov	x0, #0
	mov	w1, #51712
	movk	w1, #15258, lsl #16
	bl	imp_dispatch_time
	ldr	x2, [x19, #32]
	adrp	x1, #2793472
	ldr	x1, [x1, #808]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_after

// @function 122a08   
sub_122a08:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 122a14   
sub_122a14:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2793472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x22, #3170304
	ldr	x0, [x22, #2576]
	adrp	x8, #3145728
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1302528
	ldr	d0, [x8, #1888]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #64]
	ldr	x0, [x22, #2576]
	adrp	x8, #1302528
	ldr	d0, [x8, #1672]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #72]
	ldr	x0, [x22, #2576]
	fmov	d0, #2.00000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
	adrp	x8, #3170304
	ldr	x0, [x8, #2592]
	adrp	x8, #3145728
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3145728
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #88
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L122bcc
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #3149824
	adrp	x8, #1302528
	ldr	d8, [x8, #2424]
	adrp	x22, #2793472
	ldr	x22, [x22, #808]
	adrp	x23, #2867200
	add	x23, x23, #3720
L122b54:
	mov	x27, #0
	ldr	x24, [x26, #648]
L122b5c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L122b74
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L122b74:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	fmul	d0, d0, d8
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x1, x22
	mov	x2, x23
	bl	imp_dispatch_after
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L122b5c
	mov	x2, sp
	add	x3, sp, #88
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L122b54
L122bcc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #2793472
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L122c10
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L122c10:
	bl	imp___stack_chk_fail

// @function 122c14   
sub_122c14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #3215360
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3162112
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 122c60   
sub_122c60:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3170304
	ldr	x0, [x8, #2568]
	adrp	x8, #3145728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2887680  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #1
	b.ne	L122d90
	adrp	x8, #3190784
	ldr	x1, [x8, #2800]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L122d90
	mov	x22, x0
	adrp	x25, #3190784
	ldr	x1, [x25, #2808]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L122d90
	adrp	x26, #3170304
	cbz	x19, L122dcc
	ldr	x0, [x26, #2696]
	adrp	x8, #3145728
	ldr	x22, [x8, #3280]  // sel clearColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3149824
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L122dd4
	ldr	x1, [x25, #2808]
	mov	x0, x20
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L122dd4
L122d90:
	adrp	x8, #3215360
	ldr	x8, [x8, #96]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
L122da8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L122dcc:
	adrp	x8, #3145728
	ldr	x22, [x8, #3280]  // sel clearColor
L122dd4:
	adrp	x8, #3215360
	ldr	x23, [x8, #96]
	ldr	x0, [x26, #2696]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	blr	x23
	mov	x0, x22
	bl	imp_objc_release
	b	L122da8

// @function 122e10   
sub_122e10:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	adrp	x8, #3215360
	ldr	x8, [x8, #104]
	blr	x8
	tbz	w0, #0, L122e40
	mov	w0, #1
	b	L122e5c
L122e40:
	adrp	x19, #3215360
	add	x19, x19, #32
	ldp	d0, d1, [x19]
	ldp	d2, d3, [x19, #16]
	bl	imp_CGRectIsEmpty
	tbz	w0, #0, L122e6c
	mov	w0, #0
L122e5c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret
L122e6c:
	ldp	d0, d1, [x19]
	ldp	d2, d3, [x19, #16]
	mov	v4.16b, v9.16b
	mov	v5.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_CGRectContainsPoint

// @function 122e8c   
sub_122e8c:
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
	sub	sp, sp, #1648
	mov	x19, x0
	adrp	x8, #2793472
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3215360
	ldr	x8, [x8, #112]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #24]
	bl	sub_1c1af0
	cbz	w0, L12319c
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x19, #3190784
	ldr	x1, [x19, #2800]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L123194
	adrp	x8, #3149824
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2800]
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x0, #3215360
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cmp	x21, x23
	b.ne	L122f64
	adrp	x0, #3215360
	add	x0, x0, #88
	mov	x1, #0
	bl	imp_objc_storeWeak
L122f64:
	adrp	x0, #3215360
	add	x0, x0, #280
	mov	x1, #0
	bl	imp_objc_storeWeak
	adrp	x8, #2793472
	ldr	x8, [x8, #168]
	adrp	x9, #3215360
	add	x9, x9, #32
	ldp	q0, q1, [x8]
	stp	q0, q1, [x9]
	movi	v0.16b, #0
	str	q0, [sp, #1488]
	str	q0, [sp, #1504]
	str	q0, [sp, #1520]
	str	q0, [sp, #1536]
	mov	x0, x20
	bl	sub_118ad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3145728
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #1488
	add	x3, sp, #1360
	str	x0, [sp, #280]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x23, x20, [sp, #264]
	cbz	x0, L123158
	ldr	x8, [sp, #1504]
	ldr	x8, [x8]
	str	x8, [sp, #288]
	fmov	d8, #1.00000000
	adrp	x20, #2793472
	ldr	x20, [x20, #144]
L122ff0:
	mov	x19, #0
	adrp	x8, #3149824
	ldr	x23, [x8, #32]  // sel setAlpha:
	adrp	x8, #3145728
	ldr	x8, [x8, #3712]  // sel setTransform:
	str	x8, [sp, #296]
	adrp	x8, #3145728
	ldr	x25, [x8, #1304]  // sel subviews
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L123018:
	ldr	x8, [sp, #1504]
	ldr	x8, [x8]
	ldr	x9, [sp, #288]
	cmp	x8, x9
	b.eq	L123034
	ldr	x0, [sp, #280]
	bl	imp_objc_enumerationMutation
L123034:
	ldr	x8, [sp, #1496]
	ldr	x26, [x8, x19, lsl #3]
	adrp	x8, #3186688
	ldr	x1, [x8, #2704]
	mov	x0, x26
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	q0, q1, [x20]
	stp	q0, q1, [sp, #688]
	ldr	q0, [x20, #32]
	str	q0, [sp, #720]
	add	x2, sp, #688
	mov	x0, x26
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #784]
	stp	q0, q0, [sp, #752]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #752
	add	x3, sp, #1232
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L123128
	ldr	x8, [sp, #768]
	ldr	x28, [x8]
L1230c8:
	mov	x27, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1230d4:
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1230ec
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1230ec:
	ldr	x8, [sp, #760]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	L1230d4
	add	x2, sp, #752
	add	x3, sp, #1232
	mov	x0, x26
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1230c8
L123128:
	mov	x0, x26
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x21
	b.ne	L123018
	add	x2, sp, #1488
	add	x3, sp, #1360
	ldr	x0, [sp, #280]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L122ff0
L123158:
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	adrp	x8, #3149824
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	ldr	x20, [sp, #272]
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x23, [sp, #264]
	adrp	x8, #3166208
	ldr	x0, [x8, #2560]
	adrp	x8, #3141632
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2961408  // str "m3 tabbar: TikTok's Liquid Glass bar is up \u2014 capsule removed"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
L123194:
	mov	x0, x23
	b	L124a6c
L12319c:
	adrp	x20, #3186688
	ldr	x1, [x20, #2800]
	ldr	x0, [sp, #24]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x25, #3141632
	cbnz	x0, L123258
	adrp	x8, #3170304
	ldr	x0, [x8, #136]
	bl	imp_objc_alloc
	adrp	x8, #3141632
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #2789376
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #1824]  // sel setTabBar:
	ldr	x2, [sp, #24]
	bl	imp_objc_msgSend
	ldr	x1, [x20, #2800]
	ldr	x0, [sp, #24]
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3166208
	ldr	x20, [x8, #2560]
	ldr	x0, [sp, #24]
	bl	sub_118ad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x25, #3520]
	bl	imp_objc_msgSend
	adrp	x8, #3141632
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2961408  // str "m3 tabbar: capsule added (%lu tabs)"
	add	x2, x2, #960
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L123258:
	adrp	x8, #3145728
	ldr	x1, [x8, #1280]  // sel window
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L12328c
	adrp	x0, #3211264
	add	x0, x0, #88
	mov	x1, x19
	bl	imp_objc_storeWeak
L12328c:
	adrp	x8, #3145728
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x19
	str	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	cmp	x21, x8
	b.eq	L1232d0
	adrp	x8, #3141632
	ldr	x1, [x8, #3032]  // sel addSubview:
	ldr	x0, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
L1232d0:
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x24, #3145728
	cbz	x0, L123374
	mov	x0, x27
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x21
	b.eq	L123314
	bl	imp_objc_release
	b	L123374
L123314:
	ldr	x1, [x24, #1304]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #1448]  // sel lastObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, x27
	b.eq	L123374
	adrp	x8, #3145728
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	mov	x0, x21
	mov	x2, x27
	bl	imp_objc_msgSend
L123374:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3158016
	ldr	x1, [x8, #1832]  // sel lensView
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x21
	b.ne	L1233d8
	adrp	x8, #3158016
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x0, x21
	mov	x2, x20
	mov	x3, x27
	bl	imp_objc_msgSend
L1233d8:
	adrp	x1, #2961408  // str "separatorLine"
	add	x1, x1, #992
	mov	x0, x21
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3166208
	ldr	x0, [x8, #2744]
	adrp	x8, #3141632
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3141632
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L12343c
	adrp	x8, #3141632
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
L12343c:
	adrp	x8, #3141632
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	adrp	x8, #3145728
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	str	x21, [sp, #120]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v11.16b, v2.16b
	stp	x19, x20, [sp, #8]
	fcmp	d2, #0.0
	fmov	d0, #-6.00000000
	fadd	d10, d9, d0
	mov	x8, #4632796641680687104
	fmov	d0, x8
	fccmp	d10, d0, #0, le
	fcsel	d12, d0, d10, gt
	adrp	x8, #3166208
	ldr	x0, [x8, #2568]
	adrp	x8, #3141632
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3141632
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2883584  // str "design.style"
	add	x2, x2, #1120
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d11, #0.0
	mov	x8, #4633359591634108416
	fmov	d0, x8
	fccmp	d10, d0, #0, le
	fcsel	d0, d0, d10, gt
	cmp	x28, #1
	fcsel	d10, d0, d12, eq
	movi	v0.16b, #0
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #560]
	ldr	x1, [x24, #1304]
	ldr	x21, [sp, #120]
	mov	x0, x21
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3141632
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #560
	add	x3, sp, #1104
	mov	x20, x0
	str	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L123624
	stp	x28, x27, [sp, #264]
	ldr	x8, [sp, #576]
	ldr	x19, [x8]
	adrp	x24, #2961408  // str "BackgroundView"
	add	x24, x24, #1024
L123554:
	mov	x21, #0
	adrp	x8, #3145728
	ldr	x25, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L123568:
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L123580
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L123580:
	ldr	x8, [sp, #568]
	ldr	x26, [x8, x21, lsl #3]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L1235fc
	add	x21, x21, #1
	cmp	x23, x21
	b.ne	L123568
	add	x2, sp, #560
	add	x3, sp, #1104
	mov	x0, x20
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L123554
	mov	w19, #0
	ldr	x21, [sp, #120]
	adrp	x25, #3141632
	ldp	x28, x27, [sp, #264]
	b	L12364c
L1235fc:
	adrp	x8, #3145728
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x26
	bl	imp_objc_msgSend
	ldr	x21, [sp, #120]
	adrp	x25, #3141632
	ldp	x28, x27, [sp, #264]
	tbz	w0, #0, L12362c
	mov	w19, #1
	b	L12364c
L123624:
	mov	w19, #0
	b	L12364c
L12362c:
	adrp	x8, #3145728
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #1298432
	ldr	d1, [x8, #1912]
	fcmp	d0, d1
	cset	w19, mi
L12364c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3211264
	ldrb	w9, [x8, #380]
	cmp	w9, w19
	b.eq	L12367c
	strb	w19, [x8, #380]
	adrp	x0, #2789376
	ldr	x0, [x0, #808]
	adrp	x1, #2867200
	add	x1, x1, #72
	bl	imp_dispatch_async
L12367c:
	cmp	x28, #1
	fmov	d0, #12.00000000
	fmov	d1, #18.00000000
	fcsel	d12, d1, d0, eq
	fmov	d0, #5.00000000
	fmov	d1, #3.00000000
	fcsel	d0, d1, d0, eq
	fsub	d1, d9, d10
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fcmp	d11, #0.0
	fcsel	d9, d0, d1, gt
	adrp	x8, #3145728
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x27
	bl	imp_objc_msgSend
	fadd	d4, d12, d12
	fsub	d8, d8, d4
	mov	v4.16b, v12.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v8.16b
	mov	v7.16b, v10.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L123748
	adrp	x8, #3166208
	ldr	x19, [x8, #2744]
	adrp	x8, #2789376
	ldr	x8, [x8, #760]
	str	x8, [sp, #488]
	adrp	x8, #1298432
	ldr	d0, [x8, #1776]
	str	d0, [sp, #496]
	adr	x8, #24828
	nop
	adrp	x9, #2867200
	add	x9, x9, #40
	stp	x8, x9, [sp, #504]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #520]
	str	d12, [sp, #528]
	str	d9, [sp, #536]
	str	d8, [sp, #544]
	str	d10, [sp, #552]
	adrp	x8, #3153920
	ldr	x1, [x8, #336]  // sel performWithoutAnimation:
	add	x2, sp, #488
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #520]
	bl	imp_objc_release
L123748:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3145728
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	str	x0, [sp, #184]
	mov	x0, x19
	bl	imp_objc_release
	mov	w21, #0
	adrp	x8, #3141632
	ldr	x1, [x25, #3520]
	ldr	x8, [x8, #3920]
	stp	x1, x8, [sp, #136]
	fmov	d8, #20.00000000
L12379c:
	ldr	x0, [sp, #184]
	bl	imp_objc_msgSend
	cbz	x0, L123bb8
	adrp	x8, #3166208
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	str	q0, [sp, #1488]
	str	q0, [sp, #1504]
	str	q0, [sp, #1520]
	str	q0, [sp, #1536]
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #1488
	add	x3, sp, #1360
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w21, [sp, #128]
	str	x19, [sp, #184]
	cbz	x0, L123b94
	ldr	x8, [sp, #1504]
	ldr	x27, [x8]
L12380c:
	mov	x25, #0
	adrp	x8, #3145728
	ldr	x28, [x8, #616]  // sel containsString:
	nop
	ldr	x8, [x8, #1464]
	str	x8, [sp, #200]
	adrp	x8, #3141632
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #176]
	adrp	x8, #3141632
	ldr	x9, [x8, #3280]  // sel clearColor
	nop
	ldr	x8, [x8, #2976]
	stp	x8, x9, [sp, #256]
	adrp	x8, #3141632
	ldr	x8, [x8, #2984]  // sel layer
	str	x8, [sp, #272]
	adrp	x8, #3141632
	ldr	x9, [x8, #3128]  // sel setBorderWidth:
	adrp	x8, #3145728
	ldr	x8, [x8, #1720]  // sel setShadowOpacity:
	stp	x8, x9, [sp, #240]
	adrp	x8, #3145728
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #192]
	adrp	x8, #3149824
	ldr	x9, [x8, #1064]  // sel effect
	nop
	ldr	x10, [x8, #1072]
	adrp	x8, #3141632
	ldr	x8, [x8, #2968]  // sel contentView
	stp	x8, x9, [sp, #224]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	adrp	x8, #3141632
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x10, x8, [sp, #208]
L1238a0:
	ldr	x8, [sp, #1504]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1238b8
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1238b8:
	ldr	x8, [sp, #1496]
	ldr	x24, [x8, x25, lsl #3]
	cmp	x24, x20
	b.eq	L123b2c
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	adrp	x2, #2957312  // str "TabBarButton"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123b24
	mov	x0, x21
	mov	x1, x28
	adrp	x2, #2961408  // str "PlusButton"
	add	x2, x2, #1088
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123b24
	mov	x0, x21
	mov	x1, x28
	adrp	x2, #2961408  // str "TabBarBackgroundView"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123b24
	mov	x0, x21
	mov	x1, x28
	adrp	x2, #2961408  // str "TabBarBlurView"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123b24
	adrp	x8, #3166208
	ldr	x0, [x8, #3520]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L123a60
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L12399c
	mov	x0, x24
	ldr	x1, [sp, #208]
	mov	x2, #0
	bl	imp_objc_msgSend
L12399c:
	adrp	x8, #3166208
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #256]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, xzr
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	s0, wzr
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	b	L123b20
L123a60:
	mov	x0, x24
	bl	sub_129968
	cbz	w0, L123b3c
	adrp	x8, #3166208
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #256]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, xzr
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	s0, wzr
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	x0, x1, [sp, #184]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
L123b20:
	bl	imp_objc_release
L123b24:
	mov	x0, x21
	bl	imp_objc_release
L123b2c:
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1238a0
	b	L123b78
L123b3c:
	mov	x0, x24
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123b24
	mov	x0, x24
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetHeight
	fcmp	d0, d8
	b.le	L123b24
	mov	x0, x24
	ldr	x1, [sp, #176]
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L123b24
L123b78:
	add	x2, sp, #1488
	add	x3, sp, #1360
	mov	x0, x23
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L12380c
L123b94:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	w21, [sp, #128]
	add	w21, w21, #1
	cmp	w21, #7
	ldr	x1, [sp, #136]
	b.ne	L12379c
L123bb8:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3166208
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	ldr	x21, [sp, #120]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #2883584  // str "design.style"
	add	x2, x2, #1120
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	str	x0, [sp, #264]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #272]
	adrp	x8, #3166208
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #752]
	stp	q0, q0, [sp, #784]
	adrp	x8, #2953216  // str "backgroundView"
	add	x8, x8, #736
	adrp	x9, #2961408  // str "blurView"
	add	x9, x9, #1184
	stp	x8, x9, [x29, #-160]
	adrp	x8, #3166208
	ldr	x0, [x8, #2592]
	adrp	x8, #3141632
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #160
	str	x1, [sp, #80]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #752
	add	x3, sp, #1360
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L123d60
	ldr	x8, [sp, #768]
	ldr	x25, [x8]
L123c98:
	mov	x27, #0
	adrp	x8, #3141632
	ldr	x23, [x8, #3928]  // sel containsObject:
	nop
	ldr	x24, [x8, #3936]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L123cb4:
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L123ccc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L123ccc:
	ldr	x8, [sp, #760]
	ldr	x1, [x8, x27, lsl #3]
	ldr	x0, [sp, #272]
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3166208
	ldr	x0, [x8, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L123d30
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123d30
	mov	x0, x19
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
L123d30:
	mov	x0, x26
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L123cb4
	add	x2, sp, #752
	add	x3, sp, #1360
	mov	x0, x21
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L123c98
L123d60:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #688]
	ldr	x0, [sp, #272]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #688
	add	x3, sp, #1232
	str	x0, [sp, #280]
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L123eac
	ldr	x8, [sp, #704]
	ldr	x25, [x8]
L123dac:
	mov	x24, #0
	adrp	x8, #3145728
	ldr	x28, [x8, #616]  // sel containsString:
	adrp	x8, #3141632
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x23, [x8, #3928]
	nop
	ldr	x8, [x8, #3936]
	stp	x9, x8, [sp, #248]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L123ddc:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L123df4
	ldr	x0, [sp, #280]
	bl	imp_objc_enumerationMutation
L123df4:
	ldr	x8, [sp, #696]
	ldr	x27, [x8, x24, lsl #3]
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	adrp	x2, #2961408  // str "BackgroundView"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123e5c
	mov	x0, x21
	mov	x1, x28
	adrp	x2, #2961408  // str "BlurView"
	add	x2, x2, #1216
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123e5c
	mov	x0, x21
	ldr	x1, [sp, #248]
	adrp	x2, #2961408  // str "_UIBarBackground"
	add	x2, x2, #1248
	bl	imp_objc_msgSend
	cbz	w0, L123e80
L123e5c:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L123e80
	mov	x0, x19
	ldr	x1, [sp, #256]
	mov	x2, x27
	bl	imp_objc_msgSend
L123e80:
	mov	x0, x21
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	L123ddc
	add	x2, sp, #688
	add	x3, sp, #1232
	ldp	x0, x1, [sp, #280]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L123dac
L123eac:
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #656]
	stp	q0, q0, [sp, #624]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #624
	add	x3, sp, #1488
	str	x0, [sp, #280]
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x28, #3186688
	cbz	x0, L1240e8
	ldr	x8, [sp, #264]
	cmp	x8, #1
	cset	w8, ne
	ldr	x9, [sp, #640]
	ldr	x19, [x9]
	eor	w8, w8, #0x1
	str	w8, [sp, #248]
L123f04:
	mov	x26, #0
	adrp	x8, #3141632
	ldr	x21, [x8, #2984]  // sel layer
	adrp	x8, #3145728
	ldr	x22, [x8, #4040]  // sel mask
	nop
	ldr	x8, [x8, #4064]
	str	x8, [sp, #256]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L123f2c:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L123f44
	ldr	x0, [sp, #280]
	bl	imp_objc_enumerationMutation
L123f44:
	ldr	x8, [sp, #632]
	ldr	x24, [x8, x26, lsl #3]
	ldr	x1, [x28, #2808]
	mov	x0, x24
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x8, [sp, #264]
	cmp	x8, #1
	b.ne	L124024
	cbz	x27, L123fb8
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x28, x27
	adrp	x28, #3186688
	b.eq	L1240bc
L123fb8:
	adrp	x8, #3166208
	ldr	x0, [x8, #3496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #256]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x1, [x28, #2808]
	mov	x0, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x27, x23
	b	L1240bc
L124024:
	cmp	x27, #0
	cset	w8, eq
	ldr	w9, [sp, #248]
	orr	w8, w8, w9
	tbnz	w8, #0, L1240bc
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x28, x27
	adrp	x28, #3182592
	b.ne	L1240a8
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #256]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L1240a8:
	ldr	x1, [x28, #2808]
	mov	x0, x24
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1240bc:
	mov	x0, x27
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x25, x26
	b.ne	L123f2c
	add	x2, sp, #624
	add	x3, sp, #1488
	ldp	x0, x1, [sp, #280]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L123f04
L1240e8:
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x1, [x28, #2808]
	ldr	x0, [sp, #272]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [sp, #264]
	cmp	x8, #1
	b.ne	L124124
	cbz	x21, L124180
	adrp	x8, #3141632
	ldr	x22, [x8, #1536]  // sel backgroundColor
	b	L124204
L124124:
	cbz	x21, L1242d0
	adrp	x8, #3162112
	ldr	x0, [x8, #3320]
	adrp	x8, #3141632
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x21, x0
	csel	x2, xzr, x21, eq
	adrp	x8, #3137536
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #272]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x1, [x28, #2808]
	ldr	x0, [sp, #272]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L1242d0
L124180:
	ldr	x24, [x28, #2808]
	adrp	x8, #3141632
	ldr	x22, [x8, #1536]  // sel backgroundColor
	ldr	x0, [sp, #272]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1241c0
	ldr	x0, [sp, #272]
	mov	x1, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L1241fc
L1241c0:
	adrp	x8, #3162112
	ldr	x0, [x8, #3320]
	adrp	x8, #3141632
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #272]
	mov	x1, x24
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x26
	bl	imp_objc_release
L1241fc:
	mov	x0, x23
	bl	imp_objc_release
L124204:
	ldr	x0, [sp, #272]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1242c8
	ldr	x0, [sp, #272]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3162112
	ldr	x0, [x8, #2696]
	adrp	x8, #3137536
	ldr	x22, [x8, #3280]  // sel clearColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3141632
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x0, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w26, #0, L1242d0
	adrp	x8, #3162112
	ldr	x0, [x8, #2696]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3137536
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #272]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	b	L1242cc
L1242c8:
	mov	x0, x23
L1242cc:
	bl	imp_objc_release
L1242d0:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	adrp	x8, #3153920
	ldr	x1, [x8, #1536]  // sel sync:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3153920
	ldr	x1, [x8, #1656]  // sel plusItem
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #448]
	ldr	x0, [sp, #272]
	bl	sub_118ad4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #416
	add	x3, sp, #976
	str	x0, [sp, #240]
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L124a50
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	str	x8, [sp, #256]
	fmov	d8, #1.00000000
	stp	x25, x20, [sp, #152]
L124364:
	str	xzr, [sp, #280]
	adrp	x8, #3153920
	ldr	x8, [x8, #1512]  // sel source
	str	x8, [sp, #248]
	adrp	x8, #3137536
	ldr	x9, [x8, #2728]  // sel numberWithBool:
	adrp	x8, #3141632
	ldr	x26, [x8, #32]  // sel setAlpha:
	adrp	x8, #3137536
	ldr	x8, [x8, #3280]  // sel clearColor
	stp	x8, x9, [sp, #120]
	adrp	x8, #3137536
	ldr	x9, [x8, #2976]  // sel setBackgroundColor:
	nop
	ldr	x8, [x8, #3712]
	stp	x8, x9, [sp, #104]
	adrp	x8, #3153920
	ldr	x8, [x8, #1664]  // sel plusTargetInBar
	str	x8, [sp, #96]
	adrp	x8, #3153920
	ldr	x8, [x8, #1680]  // sel topPlus
	str	x8, [sp, #232]
	adrp	x8, #3141632
	ldr	x8, [x8, #1464]  // sel isHidden
	str	x8, [sp, #32]
	adrp	x8, #3141632
	ldr	x9, [x8, #872]  // sel subarrayWithRange:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #264]
	adrp	x8, #3153920
	ldr	x8, [x8, #1840]  // sel isEqualToArray:
	stp	x8, x9, [sp, #56]
L1243e8:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	ldr	x9, [sp, #256]
	cmp	x8, x9
	b.eq	L124404
	ldr	x0, [sp, #240]
	bl	imp_objc_enumerationMutation
L124404:
	ldr	x8, [sp, #424]
	ldr	x9, [sp, #280]
	ldr	x22, [x8, x9, lsl #3]
	cbz	x25, L124438
	mov	x0, x25
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x21, x22
	b.eq	L12444c
L124438:
	fmov	d0, xzr
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	b	L1249a8
L12444c:
	adrp	x8, #3182592
	ldr	x21, [x8, #2704]
	adrp	x8, #3162112
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #128]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3162112
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #352]
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #352
	add	x3, sp, #848
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L124578
	ldr	x8, [sp, #368]
	ldr	x19, [x8]
L124518:
	mov	x20, #0
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L124524:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L12453c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L12453c:
	ldr	x8, [sp, #360]
	ldr	x0, [x8, x20, lsl #3]
	fmov	d0, xzr
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	L124524
	add	x2, sp, #352
	add	x3, sp, #848
	mov	x0, x21
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L124518
L124578:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #304]
	ldr	q0, [x8, #32]
	str	q0, [sp, #336]
	add	x2, sp, #304
	mov	x0, x22
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #160]
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	sub_11f7e0
	adrp	x8, #3207168
	add	x8, x8, #32
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	bl	imp_CGRectIsEmpty
	cmp	w0, #0
	csel	x1, xzr, x22, ne
	adrp	x0, #3207168
	add	x0, x0, #280
	bl	imp_objc_storeWeak
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	cbz	x0, L12464c
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [sp, #272]
	str	x0, [sp, #176]
	cmp	x0, x8
	b.eq	L124658
	str	wzr, [sp, #208]
	mov	w8, #1
	str	w8, [sp, #216]
	b	L124694
L12464c:
	str	wzr, [sp, #216]
	str	wzr, [sp, #208]
	b	L124694
L124658:
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1249c4
	mov	w8, #1
	str	w8, [sp, #216]
	ldr	x8, [sp, #272]
	str	x8, [sp, #176]
	mov	w8, #1
	str	w8, [sp, #208]
L124694:
	str	x22, [sp, #824]
	adrp	x8, #3162112
	ldr	x0, [x8, #2592]
	add	x2, sp, #824
	ldr	x1, [sp, #80]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	wzr, [sp, #192]
	mov	w8, #1
	str	w8, [sp, #200]
	str	x0, [sp, #184]
L1246cc:
	ldr	x0, [sp, #272]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3162112
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	str	q0, [sp, #1488]
	str	q0, [sp, #1504]
	str	q0, [sp, #1520]
	str	q0, [sp, #1536]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #1488
	add	x3, sp, #1360
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1247d0
	ldr	x8, [sp, #1504]
	ldr	x25, [x8]
L124740:
	mov	x19, #0
	adrp	x8, #3137536
	ldr	x24, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L124754:
	ldr	x8, [sp, #1504]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L12476c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L12476c:
	ldr	x8, [sp, #1496]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	cmp	x28, x22
	b.ne	L1247a8
	mov	x0, x23
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
L1247a8:
	add	x19, x19, #1
	cmp	x20, x19
	b.ne	L124754
	add	x2, sp, #1488
	add	x3, sp, #1360
	mov	x0, x21
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L124740
L1247d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	ldp	x25, x20, [sp, #152]
	ldr	x19, [sp, #136]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.hi	L124930
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x3, x0
	sub	x2, x27, x28
	mov	x0, x24
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #56]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L124930
	movi	v0.16b, #0
	stp	q0, q0, [sp, #784]
	stp	q0, q0, [sp, #752]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x28, x0
	add	x2, sp, #752
	add	x3, sp, #1232
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L124924
	ldr	x8, [sp, #768]
	ldr	x19, [x8]
L1248bc:
	mov	x20, #0
	adrp	x8, #3141632
	ldr	x27, [x8, #1848]  // sel bringSubviewToFront:
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1248d0:
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1248e8
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1248e8:
	ldr	x8, [sp, #760]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x25, x20
	b.ne	L1248d0
	add	x2, sp, #752
	add	x3, sp, #1232
	mov	x0, x28
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1248bc
L124924:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x25, x20, [sp, #152]
L124930:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	w8, [sp, #200]
	cbz	w8, L124960
	ldr	x0, [sp, #184]
	bl	imp_objc_release
L124960:
	ldr	w8, [sp, #192]
	cbz	w8, L124978
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L124978:
	ldr	w8, [sp, #208]
	cbz	w8, L124988
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L124988:
	ldr	w8, [sp, #216]
	cbz	w8, L1249a0
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L1249a0:
	ldr	x0, [sp, #224]
	bl	imp_objc_release
L1249a8:
	ldr	x8, [sp, #280]
	add	x8, x8, #1
	str	x8, [sp, #280]
	ldr	x9, [sp, #264]
	cmp	x8, x9
	b.ne	L1243e8
	b	L124a34
L1249c4:
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #832]
	str	x22, [sp, #840]
	adrp	x8, #3162112
	ldr	x0, [x8, #2592]
	add	x2, sp, #832
	ldr	x1, [sp, #80]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	wzr, [sp, #200]
	mov	w8, #1
	str	w8, [sp, #216]
	ldr	x8, [sp, #272]
	str	x8, [sp, #176]
	mov	w8, #1
	str	w8, [sp, #208]
	mov	w8, #1
	str	w8, [sp, #192]
	str	x0, [sp, #40]
	b	L1246cc
L124a34:
	add	x2, sp, #416
	add	x3, sp, #976
	ldr	x0, [sp, #240]
	ldr	x1, [sp, #288]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L124364
L124a50:
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
L124a6c:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	b	L124b28
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
	b	L124b0c
L124b0c:
	cmp	w1, #1
	b.ne	L124b70
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
L124b28:
	ldur	x8, [x29, #-144]
	adrp	x9, #2785280
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L124b6c
	add	sp, sp, #1648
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
L124b6c:
	bl	imp___stack_chk_fail
L124b70:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 124b78   
sub_124b78:
	sub	sp, sp, #176
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x23, x1
	mov	x24, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3207168
	add	x0, x0, #280
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L124c18
	adrp	x8, #3141632
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, x24
	b.ne	L124c10
	adrp	x26, #3207168
	add	x26, x26, #32
	ldp	d0, d1, [x26]
	ldp	d2, d3, [x26, #16]
	bl	imp_CGRectIsEmpty
	cbz	w0, L124c84
L124c10:
	mov	x0, x21
L124c14:
	bl	imp_objc_release
L124c18:
	adrp	x8, #3207168
	ldr	x8, [x8, #120]
	mov	x0, x24
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L124c44:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	add	sp, sp, #176
	b	imp_objc_autoreleaseReturnValue
L124c84:
	adrp	x8, #3141632
	ldr	x22, [x8, #1408]  // sel superview
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x21, L124c18
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3141632
	ldr	x27, [x8, #1544]  // sel convertRect:toView:
	ldp	d0, d1, [x26]
	ldp	d2, d3, [x26, #16]
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3141632
	ldr	x1, [x8, #976]  // sel rootViewController
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	mov	v4.16b, v9.16b
	mov	v5.16b, v8.16b
	bl	imp_CGRectContainsPoint
	cbz	w0, L124d5c
	adrp	x8, #3137536
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L124d64
L124d58:
	bl	imp_objc_release
L124d5c:
	mov	x0, x26
	b	L124c14
L124d64:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, L124e1c
	str	x27, [sp, #8]
	str	x26, [sp, #24]
	adrp	x8, #3141632
	ldr	x28, [x8, #1464]  // sel isHidden
	nop
	ldr	x26, [x8, #1472]
	adrp	x8, #1294336
	ldr	d10, [x8, #1856]
	str	x21, [sp, #16]
L124dc0:
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L124e2c
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	fcmp	d0, d10
	mov	x27, x25
	b.mi	L124e3c
	cmp	x21, x27
	b.eq	L124e68
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x27
	cbnz	x27, L124dc0
	b	L124e34
L124e1c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	b	L124d58
L124e2c:
	mov	x0, x21
	bl	imp_objc_release
L124e34:
	mov	x0, x25
	b	L124e48
L124e3c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
L124e48:
	bl	imp_objc_release
	ldr	x21, [sp, #16]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x26, [sp, #24]
	b	L124d5c
L124e68:
	adrp	x8, #3137536
	ldr	x21, [x8, #3008]  // sel bounds
	ldr	x26, [sp, #16]
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #8]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectIntersectsRect
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x26, [sp, #24]
	tbz	w21, #0, L124d5c
	adrp	x8, #3207168
	ldr	x8, [x8, #120]
	mov	x0, x27
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
	mov	x25, x24
	cbz	x0, L125048
	mov	w27, #0
	adrp	x8, #3137536
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #3141632
	ldr	x8, [x8, #1512]  // sel isUserInteractionEnabled
	str	x8, [sp, #16]
	mov	x28, x23
L124f70:
	cmp	x28, x24
	b.eq	L125034
	adrp	x8, #3162112
	ldr	x0, [x8, #3056]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L124fac
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L125078
L124fac:
	adrp	x8, #3162112
	ldr	x0, [x8, #2824]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12502c
	adrp	x8, #3162112
	ldr	x0, [x8, #3424]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L12502c
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	cmp	w27, #3
	b.hi	L125038
	add	w27, w27, #1
	mov	x28, x21
	cbnz	x21, L124f70
	b	L125038
L12502c:
	mov	x21, x28
	b	L125038
L125034:
	mov	x21, x24
L125038:
	mov	x25, x24
L12503c:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x26, [sp, #24]
L125048:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L124c44
L125078:
	mov	x21, x28
	mov	x25, x23
	b	L12503c

// @function 125084   
sub_125084:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #128]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129b1c

// @function 1250b0   
sub_1250b0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #136]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129b1c

// @function 1250dc   
sub_1250dc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #144]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129b1c

// @function 125108   
sub_125108:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #152]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129b1c

// @function 125134   
sub_125134:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3203072
	ldr	x8, [x8, #160]
	blr	x8
	adrp	x8, #3178496
	ldr	x1, [x8, #2704]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L125254
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3137536
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3133440
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12524c
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #3137536
L1251ec:
	mov	x25, #0
	ldr	x22, [x24, #32]
L1251f4:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L12520c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L12520c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	fmov	d0, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L1251f4
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1251ec
L12524c:
	mov	x0, x19
	bl	imp_objc_release
L125254:
	ldur	x8, [x29, #-72]
	adrp	x9, #2781184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L125288
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L125288:
	bl	imp___stack_chk_fail

// @function 12528c   
sub_12528c:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, #3203072
	ldr	x8, [x8, #168]
	blr	x8
	adrp	x8, #3178496
	ldr	x1, [x8, #2704]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1253ac
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3137536
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3133440
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1253a4
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #3137536
L125344:
	mov	x25, #0
	ldr	x22, [x24, #32]
L12534c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L125364
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L125364:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	fmov	d0, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L12534c
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L125344
L1253a4:
	mov	x0, x19
	bl	imp_objc_release
L1253ac:
	ldur	x8, [x29, #-72]
	adrp	x9, #2781184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1253e0
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L1253e0:
	bl	imp___stack_chk_fail

// @function 1253e4   
sub_1253e4:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x3
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3203072
	ldr	x8, [x8, #176]
	blr	x8
	adrp	x8, #3178496
	ldr	x22, [x8, #2696]
	adrp	x23, #3158016
	ldr	x0, [x23, #2576]
	adrp	x8, #3133440
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #8]
	ldr	x0, [x23, #2576]
	adrp	x8, #3137536
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x8, #3158016
	ldr	x0, [x8, #2592]
	adrp	x8, #3133440
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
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
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_129d78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_129bb4
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #2781184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12551c
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
L12551c:
	bl	imp___stack_chk_fail

// @function 125520   
sub_125520:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x3
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3203072
	ldr	x8, [x8, #184]
	blr	x8
	adrp	x8, #3178496
	ldr	x22, [x8, #2696]
	adrp	x23, #3158016
	ldr	x0, [x23, #2576]
	adrp	x8, #3133440
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #8]
	ldr	x0, [x23, #2576]
	adrp	x8, #3137536
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x8, #3158016
	ldr	x0, [x8, #2592]
	adrp	x8, #3133440
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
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
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_129d78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_129bb4
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #2781184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L125658
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
L125658:
	bl	imp___stack_chk_fail

// @function 12565c   
sub_12565c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #192]
	blr	x8
	mov	x0, x19
	bl	sub_129d78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_129bb4
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1256a0   
sub_1256a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #200]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129e5c

// @function 1256cc   
sub_1256cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #208]
	blr	x8
	adrp	x8, #3203072
	ldrb	w8, [x8, #392]
	tbz	w8, #0, L125700
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L125700:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129e5c

// @function 125710   
sub_125710:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #216]
	blr	x8
	adrp	x8, #3203072
	ldrb	w8, [x8, #392]
	tbz	w8, #0, L125744
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L125744:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129e5c

// @function 125754   
sub_125754:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #224]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_129e5c

// @function 125780   
sub_125780:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #232]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x8, #3137536
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_129bb4
	mov	x0, x20
	bl	imp_objc_release
L1257e4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1257e4

// @function 125804   
sub_125804:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #240]
	blr	x8
	adrp	x8, #3137536
	ldr	x1, [x8, #1840]  // sel tabBar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_129bb4
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 125860   
sub_125860:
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
	sub	sp, sp, #560
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, #3203072
	ldr	x8, [x8, #248]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3203072
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	mov	x27, x0
	adrp	x20, #3203072
	ldr	x0, [x20, #288]
	cbnz	x0, L125904
	adrp	x8, #3158016
	ldr	x0, [x8, #3640]
	adrp	x8, #3141632
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #288]
	str	x0, [x20, #288]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #288]
L125904:
	adrp	x8, #3133440
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3137536
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	mov	v8.16b, v3.16b
	adrp	x8, #3137536
	ldr	x23, [x8, #1280]  // sel window
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x28, #3133440
	cbz	x0, L1259bc
	cbz	x19, L125988
	ldr	x1, [x28, #3720]
	add	x8, sp, #368
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	d0, [sp, #408]
	b	L125998
L125988:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #384]
	str	q0, [sp, #368]
	fmov	d0, xzr
L125998:
	fabd	d0, d9, d0
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.pl	L1259bc
	adrp	x8, #1290240
	ldr	d0, [x8, #1832]
	fcmp	d8, d0
	cset	w25, gt
	b	L1259c0
L1259bc:
	mov	w25, #0
L1259c0:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x20, #3178496
	ldr	x1, [x20, #2824]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	tbz	w25, #0, L125a84
	ldr	x1, [x20, #2824]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3203072
	ldrb	w8, [x8, #380]
	cbz	w8, L125b74
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x22, x0
	b.ne	L125a70
	adrp	x8, #3137536
	ldr	x24, [x8, #1464]  // sel isHidden
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L125ba8
L125a70:
	mov	x0, x23
L125a74:
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L125b74
L125a84:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x22, #3
	b.gt	L125b74
	cbz	x21, L125b74
	ldr	x21, [x20, #2824]
	adrp	x8, #3158016
	ldr	x0, [x8, #2576]
	add	x2, x22, #1
	adrp	x8, #3137536
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	add	x0, sp, #160
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #2781184
	ldr	x8, [x8, #768]
	str	x8, [sp, #328]
	adrp	x8, #1290240
	ldr	d0, [x8, #1600]
	str	d0, [sp, #336]
	adr	x8, #18836
	nop
	adrp	x9, #2781184
	add	x9, x9, #2176
	stp	x8, x9, [sp, #344]
	add	x8, sp, #328
	add	x22, x8, #32
	add	x1, sp, #160
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #2781184
	ldr	x1, [x1, #808]
	add	x2, sp, #328
	mov	x0, x21
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #160
	bl	imp_objc_destroyWeak
L125b74:
	add	x20, sp, #160
	adrp	x8, #2781184
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	ldr	q2, [x8, #32]
	stp	q1, q2, [x20, #16]
	str	q0, [x20]
	cbz	x19, L125e44
L125b94:
	ldr	x1, [x28, #3720]
	add	x8, sp, #112
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L125e50
L125ba8:
	adrp	x8, #3137536
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L125c00
	mov	x23, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L125c08
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L125c00:
	mov	x0, x22
	b	L125a74
L125c08:
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3137536
	ldr	x1, [x8, #1472]  // sel alpha
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1290240
	ldr	d10, [x8, #1648]
	fcmp	d8, d10
	b.le	L125b74
	adrp	x8, #3137536
	ldr	x1, [x8, #1480]  // sel convertPoint:toView:
	adrp	x8, #2781184
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	cbz	x19, L125ca8
	ldr	x1, [x28, #3720]
	add	x8, sp, #272
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	d11, [sp, #312]
	b	L125cb8
L125ca8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	str	q0, [sp, #272]
	fmov	d11, xzr
L125cb8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	adrp	x8, #3137536
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #416
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x27, [sp]
	cbz	x0, L125dec
	ldr	x8, [sp, #224]
	ldr	x23, [x8]
	fmov	d12, xzr
	adrp	x8, #1290240
	ldr	d13, [x8, #1672]
L125d18:
	mov	x28, #0
	adrp	x8, #3137536
	ldr	x24, [x8, #1464]  // sel isHidden
	nop
	ldr	x25, [x8, #1472]
	nop
	ldr	x26, [x8, #160]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L125d3c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L125d54
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L125d54:
	ldr	x8, [sp, #216]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L125dc0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L125dc0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d3, d13
	fcmp	d9, d0
	b.ge	L125dc0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fcmp	d12, d0
	fcsel	d12, d0, d12, mi
L125dc0:
	add	x28, x28, #1
	cmp	x20, x28
	b.ne	L125d3c
	add	x2, sp, #208
	add	x3, sp, #416
	mov	x0, x22
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L125d18
	b	L125df0
L125dec:
	fmov	d12, xzr
L125df0:
	fadd	d8, d8, d11
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #-6.00000000
	fadd	d0, d8, d0
	fcmp	d12, d0
	ldr	x27, [sp]
	adrp	x28, #3133440
	b.le	L125b74
	fsub	d0, d12, d0
	mov	x8, #4638144666238189568
	fmov	d1, x8
	fmin	d0, d0, d1
	fcmp	d0, #0.0
	b.le	L125b74
	add	x20, sp, #160
	fneg	d1, d0
	add	x8, sp, #160
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	cbnz	x19, L125b94
L125e44:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	str	q0, [sp, #112]
L125e50:
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #80]
	str	q0, [sp, #64]
	add	x0, sp, #112
	add	x1, sp, #64
	bl	imp_CGAffineTransformEqualToTransform
	tbnz	w0, #0, L125e94
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #32]
	str	q0, [sp, #16]
	adrp	x8, #3133440
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #16
	mov	x0, x19
	bl	imp_objc_msgSend
L125e94:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L125ea4:
	ldur	x8, [x29, #-144]
	adrp	x9, #2781184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L125ee8
	add	sp, sp, #560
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
L125ee8:
	bl	imp___stack_chk_fail
	b	L125f10
	b	L125f10
	b	L125f10
	b	L125f10
	b	L125f10
	b	L125f10
	b	L125f10
	b	L125f10
	b	L125f10
L125f10:
	cmp	w1, #1
	b.ne	L125f24
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L125ea4
L125f24:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 125f2c   
sub_125f2c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	adrp	x8, #3203072
	ldr	x8, [x8, #256]
	blr	x8
	adrp	x0, #2949120  // str "bottomEdgeEffect"
	add	x0, x0, #1120
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #3137536
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L12601c
	adrp	x8, #3133440
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w23, #0, L126034
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3133440
	ldr	x2, [x8, #3160]  // sel setHidden:
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L12601c
	adrp	x8, #3158016
	ldr	x0, [x8, #2576]
	adrp	x8, #3133440
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3141632
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2945024  // str "hidden"
	add	x3, x3, #1152
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L12601c:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L126034:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
	b	L12604c
L12604c:
	cmp	w1, #1
	b.ne	L12606c
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_end_catch
L12606c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 126074   
sub_126074:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x0, #3198976
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	cbz	x0, L126124
	adrp	x8, #3153920
	ldr	x19, [x8, #2744]
	adrp	x8, #1286144
	nop
	ldr	d8, [x8, #2440]
	adrp	x8, #2777088
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1286144
	ldr	d0, [x8, #1600]
	adr	x8, #120
	nop
	adrp	x9, #2777088
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	adrp	x8, #3133440
	ldr	x20, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	bl	imp_objc_retain
	mov	x21, x0
	fmov	d1, xzr
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	w2, #6
	movk	w2, #2, lsl #16
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L126124:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	ret

// @function 12613c   
sub_12613c:
	ldr	x0, [x0, #32]
	adrp	x8, #3145728
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #0
	b	imp_objc_msgSend

// @function 126150   
sub_126150:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x8, [x8, #264]
	blr	x8
	mov	x0, x19
	bl	sub_12a4f0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 126190   
sub_126190:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x8, [x8, #272]
	blr	x8
	mov	x0, x19
	bl	sub_12a4f0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1261d0   
sub_1261d0:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3153920
	ldr	x0, [x8, #2568]
	adrp	x8, #3129344
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2871296  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #3198976
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L126294
	adrp	x8, #3153920
	ldr	x20, [x8, #2744]
	adrp	x8, #2777088
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1286144
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #92
	nop
	adrp	x9, #2777088
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3133440
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #1286144
	ldr	d0, [x8, #1632]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L126294:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1262ac   
sub_1262ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3145728
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3137536
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3133440
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1262f8   
sub_1262f8:
	fmov	d6, #0.50000000
	fmul	d18, d2, d6
	fmul	d16, d3, d6
	fcmp	d18, d16
	fcsel	d3, d18, d16, mi
	fabd	d2, d0, d18
	fsub	d2, d2, d18
	fadd	d7, d2, d3
	fabd	d2, d1, d16
	fsub	d2, d2, d16
	fadd	d19, d3, d2
	fmov	d6, xzr
	fmax	d2, d7, d6
	fmax	d20, d19, d6
	fmul	d17, d2, d2
	fmul	d20, d20, d20
	fadd	d2, d17, d20
	fsqrt	d2, d2
	fcmp	d7, d19
	fcsel	d21, d19, d7, mi
	fminnm	d21, d21, d6
	fadd	d2, d21, d2
	fsub	d2, d2, d3
	fcmp	d2, #0.0
	b.ge	L126448
	fsub	d21, d0, d18
	fsub	d1, d1, d16
	fmov	d0, #1.00000000
	fadd	d21, d21, d0
	fabs	d21, d21
	fsub	d18, d21, d18
	fadd	d18, d3, d18
	fmax	d21, d18, d6
	fmul	d21, d21, d21
	fadd	d20, d21, d20
	fsqrt	d20, d20
	fcmp	d18, d19
	fcsel	d18, d19, d18, mi
	fminnm	d18, d18, d6
	fadd	d18, d18, d20
	fsub	d18, d18, d3
	fadd	d1, d1, d0
	fabs	d1, d1
	fsub	d1, d1, d16
	fadd	d1, d3, d1
	fmax	d16, d1, d6
	fmul	d16, d16, d16
	fadd	d16, d17, d16
	fsqrt	d16, d16
	fcmp	d7, d1
	fcsel	d1, d1, d7, mi
	fminnm	d1, d1, d6
	fadd	d1, d1, d16
	fsub	d3, d1, d3
	fadd	d1, d2, d4
	fmax	d1, d1, d6
	fdiv	d7, d1, d4
	fmul	d1, d7, d7
	fsub	d1, d0, d1
	fmaxnm	d1, d1, d6
	fsqrt	d6, d1
	fsub	d1, d18, d2
	fmul	d1, d1, d7
	fsub	d3, d3, d2
	fmul	d3, d3, d7
	fmul	d7, d1, d1
	fmul	d16, d3, d3
	fadd	d7, d7, d16
	fmul	d16, d6, d6
	fadd	d7, d7, d16
	fsqrt	d7, d7
	adrp	x8, #1662976
	ldr	d16, [x8, #1728]
	fcmp	d7, d16
	b.mi	L126448
	fdiv	d6, d6, d7
	fmul	d16, d6, d6
	fsub	d16, d0, d16
	adrp	x8, #1662976
	ldr	d17, [x8, #1736]
	fmul	d16, d16, d17
	fadd	d0, d16, d0
	fcmp	d0, #0.0
	b.pl	L126458
L126448:
	adrp	x8, #2777088
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	ret
L126458:
	fdiv	d3, d3, d7
	fdiv	d1, d1, d7
	adrp	x8, #1662976
	ldr	d7, [x8, #1744]
	fmul	d16, d6, d7
	fsqrt	d0, d0
	fadd	d0, d0, d16
	fneg	d16, d0
	fmul	d1, d1, d16
	fmul	d3, d3, d16
	fmul	d0, d6, d0
	fsub	d0, d7, d0
	fneg	d6, d4
	fcmp	d2, d6
	fmov	d6, #-2.00000000
	fmul	d6, d4, d6
	fsub	d6, d6, d2
	fmul	d2, d2, d6
	fmov	d6, xzr
	fmaxnm	d2, d2, d6
	fsqrt	d2, d2
	fcsel	d2, d4, d2, mi
	fmov	d6, #8.00000000
	fmul	d4, d4, d6
	fadd	d2, d4, d2
	fneg	d0, d0
	nop
	ldr	d4, [x8, #1752]
	fmaxnm	d0, d0, d4
	fdiv	d2, d2, d0
	fmul	d0, d1, d2
	fmul	d0, d0, d5
	fmul	d1, d3, d2
	fmul	d1, d1, d5
	ret

// @function 1264e4   
sub_1264e4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #2945024  // str "CAMeshTransform"
	add	x0, x0, #3136
	bl	imp_NSClassFromString
	adrp	x19, #3198976
	str	x0, [x19, #296]
	adrp	x0, #2945024  // str "meshTransformWithVertexCount:vertices:faceCount:faces:depthNormalization:"
	add	x0, x0, #3168
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #3198976
	str	x0, [x8, #304]
	ldr	x0, [x19, #296]
	cbz	x0, L126538
	adrp	x8, #3129344
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	bl	imp_objc_msgSend
	tbnz	w0, #0, L126538
	str	xzr, [x19, #296]
L126538:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 126544   
sub_126544:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #2777088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L126600
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1267cc
	adrp	x8, #3153920
	ldr	x0, [x8, #2584]
	adrp	x8, #3129344
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L126608
	adrp	x8, #3129344
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L126868
L126600:
	mov	x23, #0
	b	L126880
L126608:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L126638
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L126644
L126638:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L126644:
	mov	x25, x0
	cbz	x0, L1266ac
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1267cc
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
L126688:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L1267d8
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L1267d4
	add	x8, x8, #1
	b	L126688
L1266ac:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L1267cc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3129344
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2875392  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #3153920
	ldr	x0, [x8, #2592]
	adrp	x8, #3129344
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3129344
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1267c4
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #3133440
L12674c:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L12675c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L126774
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L126774:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L1267f0
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L12675c
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3133440
	cbnz	x0, L12674c
L1267c4:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L1267cc:
	mov	x23, #0
	b	L126870
L1267d4:
	cbz	x12, L1267e0
L1267d8:
	cmp	w11, #35
	b.ne	L126824
L1267e0:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L126864
L1267f0:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L1268cc
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L1268cc
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1268d0
L126824:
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
	b.eq	L1267cc
	adrp	x8, #3133440
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L126864:
	mov	x29, x29
L126868:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L126870:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L126880:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2777088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1268dc
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L1268cc:
	mov	x23, #0
L1268d0:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L126870
L1268dc:
	bl	imp___stack_chk_fail
	b	L126908
	b	L126908
	b	L126908
	b	L126908
	b	L126908
	b	L126908
	b	L126908
	b	L126908
	b	L126908
	b	L126908
L126908:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L126924
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1267cc
L126924:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 12692c   
sub_12692c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x2
	mov	x19, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	sub_126988
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	sub_126988
	mov	v9.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d8, d9
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 126988   
sub_126988:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x1, [x8, #2720]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1269d0
	adrp	x8, #3133440
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1269e0
L1269d0:
	adrp	x8, #3133440
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
L1269e0:
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 126a08   
sub_126a08:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3153920
	ldr	x0, [x8, #2768]
	adrp	x8, #3129344
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3198976
	ldr	x8, [x9, #336]
	str	x0, [x9, #336]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 126a3c   
sub_126a3c:
	ldr	d2, [x0, #32]
	fmul	d0, d2, d0
	mov	x8, #4651655465120301056
	fmov	d3, x8
	fadd	d1, d1, d3
	fmul	d1, d1, d2
	ret

// @function 126a58   
sub_126a58:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	mov	w8, #1
	mov	x9, #17596481011712
L126a78:
	ldr	x10, [x20, #32]
	ldr	x11, [x10, #8]
	ldr	x0, [x11, #24]
	ldrb	w10, [x0]
	cmp	w10, #46
	b.hi	L126af0
	lsl	x12, x8, x10
	tst	x12, x9
	b.eq	L126aa8
	add	x10, x0, #1
	str	x10, [x11, #24]
	b	L126a78
L126aa8:
	mov	w8, #1
	lsl	x8, x8, x10
	mov	x9, #114349209288704
	tst	x8, x9
	b.eq	L126af0
L126abc:
	str	xzr, [sp, #8]
	add	x1, sp, #8
	bl	imp_strtod
	ldr	x8, [sp, #8]
	ldr	x9, [x20, #32]
	ldr	x9, [x9, #8]
	ldr	x10, [x9, #24]
	cmp	x8, x10
	b.eq	L126afc
	str	x8, [x9, #24]
	str	d0, [x19]
	mov	w0, #1
	b	L126b00
L126af0:
	sub	w8, w10, #48
	cmp	w8, #9
	b.ls	L126abc
L126afc:
	mov	w0, #0
L126b00:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 126b10   
sub_126b10:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3153920
	ldr	x0, [x8, #2696]
	adrp	x8, #3129344
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3133440
	ldr	x1, [x8, #2264]  // sel fill
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 126b6c   
sub_126b6c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	cbz	x1, L126bac
	mov	x2, x1
	adrp	x8, #3153920
	ldr	x0, [x8, #2664]
	adrp	x8, #3129344
	ldr	x1, [x8, #3968]  // sel imageWithData:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L126bb0
L126bac:
	mov	x20, #0
L126bb0:
	adrp	x8, #2777088
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1286144
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #104
	nop
	adrp	x9, #2850816
	add	x9, x9, #272
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2777088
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

// @function 126c30   
sub_126c30:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3198976
	strb	wzr, [x8, #368]
	ldr	x1, [x0, #32]
	cbz	x1, L126c74
	mov	x19, x0
	adrp	x0, #3198976
	add	x0, x0, #24
	bl	imp_objc_storeStrong
	ldr	x0, [x19, #40]
	cbz	x0, L126c74
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x1
L126c74:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 126c80   
sub_126c80:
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
	sub	sp, sp, #1504
	adrp	x8, #2777088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	adrp	x8, #3133440
	ldr	x1, [x8, #1304]  // sel subviews
	str	x0, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3129344
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #224
	add	x3, sp, #352
	str	x0, [sp, #208]
	str	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L127028
	str	xzr, [sp, #184]
	str	xzr, [sp, #200]
	ldr	x8, [sp, #240]
	ldr	x21, [x8]
	adrp	x8, #1286144
	ldr	d9, [x8, #1568]
	adrp	x20, #3153920
L126d2c:
	mov	x23, #0
	adrp	x8, #3129344
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	nop
	ldr	x25, [x8, #3592]
	nop
	ldr	x27, [x8, #3008]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	adrp	x8, #3133440
	ldr	x8, [x8, #1464]  // sel isHidden
	str	x8, [sp, #192]
L126d64:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L126d7c
	ldr	x0, [sp, #208]
	bl	imp_objc_enumerationMutation
L126d7c:
	ldr	x8, [sp, #232]
	ldr	x26, [x8, x23, lsl #3]
	adrp	x8, #3153920
	ldr	x0, [x8, #2648]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L126e0c
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L126e0c
	mov	x19, x0
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [sp, #216]
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d10, d2, d9
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, d10
	b.lt	L126e0c
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	str	x19, [sp, #200]
L126e0c:
	ldr	x0, [x20, #3520]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L126e7c
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [sp, #216]
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d0, d2, d9
	fcmp	d8, d0
	b.lt	L126e7c
	mov	x0, x26
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L126e7c
	mov	x0, x26
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	str	x19, [sp, #184]
L126e7c:
	add	x23, x23, #1
	cmp	x28, x23
	b.ne	L126d64
	add	x2, sp, #224
	add	x3, sp, #352
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L126d2c
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x19, [sp, #200]
	cbz	x19, L127038
	adrp	x8, #3133440
	ldr	x23, [x8, #1408]  // sel superview
	ldr	x0, [sp, #216]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L127058
	mov	x28, x0
	mov	w20, #0
	adrp	x8, #3129344
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	nop
	ldr	x25, [x8, #2832]
	adrp	x8, #3133440
	ldr	x8, [x8, #1664]  // sel valueForKey:
	str	x8, [sp, #208]
	adrp	x8, #3129344
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #192]
	adrp	x8, #3129344
	adrp	x9, #3137536
	adrp	x27, #2945024  // str "topEdgeEffect"
	add	x27, x27, #1088
	adrp	x21, #3153920
	ldr	x10, [x8, #2728]
	ldr	x8, [x9, #760]
	stp	x8, x10, [sp, #160]
L126f24:
	ldr	x0, [x21, #2824]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L126fd4
	mov	x0, x27
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L126fd4
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	ldr	x2, [sp, #192]
	bl	imp_objc_msgSend
	cbz	w0, L126fcc
	adrp	x8, #3153920
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #168]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #160]
	mov	x2, x19
	adrp	x3, #2945024  // str "hidden"
	add	x3, x3, #1152
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L126fcc:
	mov	x0, x26
	bl	imp_objc_release
L126fd4:
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	cmp	w20, #6
	b.hi	L127044
	add	w20, w20, #1
	mov	x28, x19
	cbnz	x19, L126f24
	b	L127044
	mov	x19, x1
	mov	x26, x0
	cmp	w19, #1
	b.ne	L128f1c
	mov	x0, x26
	mov	x1, x19
	bl	sub_2573cc
	b	L126fd4
L127028:
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	mov	x19, #0
	str	xzr, [sp, #184]
L127038:
	mov	w8, #1
	str	w8, [sp, #140]
	b	L12705c
L127044:
	mov	x0, x19
	bl	imp_objc_release
	str	wzr, [sp, #140]
	ldr	x19, [sp, #200]
	b	L12705c
L127058:
	str	wzr, [sp, #140]
L12705c:
	ldr	x0, [sp, #216]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #168]
	adrp	x19, #3170304
	ldr	x1, [x19, #2760]
	str	x20, [sp, #192]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]
	adrp	x8, #3170304
	ldr	x1, [x8, #2768]
	ldr	x0, [sp, #192]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	ldr	w8, [sp, #140]
	cbz	w8, L127108
	adrp	x8, #3133440
	ldr	x20, [x8, #192]  // sel removeFromSuperlayer
	ldr	x0, [sp, #216]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2760]
	ldr	x0, [sp, #192]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x0, [sp, #200]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3170304
	ldr	x1, [x8, #2768]
	ldr	x0, [sp, #192]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L128d20
L127108:
	ldr	x8, [sp, #216]
	cbnz	x8, L127158
	adrp	x8, #3149824
	ldr	x0, [x8, #2832]
	adrp	x8, #3125248
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3125248
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2945024  // str "cld.bannerFade"
	add	x2, x2, #576
	str	x0, [sp, #216]
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2760]
	ldr	x0, [sp, #192]
	ldr	x2, [sp, #216]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L127158:
	adrp	x8, #3129344
	ldr	x1, [x8, #1464]  // sel isHidden
	ldr	x0, [sp, #216]
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	str	w0, [sp, #88]
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	str	w0, [sp, #84]
	adrp	x8, #3125248
	ldr	x1, [x8, #3160]  // sel setHidden:
	ldr	x0, [sp, #216]
	str	x1, [sp, #128]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #128]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #192]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	str	x0, [sp, #160]
	adrp	x8, #3129344
	ldr	x1, [x8, #1280]  // sel window
	str	x19, [sp, #208]
	mov	x0, x19
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #3149824
	ldr	x21, [x8, #2632]
	adrp	x8, #3125248
	ldr	x1, [x8, #3592]  // sel image
	ldr	x0, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #560]  // sel traitCollection
	ldr	x0, [sp, #208]
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x19, x0
	bl	sub_11df00
	adrp	x8, #3129344
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp, #16]
	stp	x20, x19, [sp]
	adrp	x2, #2945024  // str "%p|%ld|%.3f"
	add	x2, x2, #672
	mov	x0, x21
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3170304
	ldr	x1, [x8, #2712]
	ldr	x0, [sp, #208]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_CACurrentMediaTime
	str	d0, [sp, #56]
	adrp	x8, #3125248
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x28
	str	x1, [sp, #144]
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.lo	L127354
	adrp	x8, #3125248
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x28
	mov	x1, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3129344
	ldr	x21, [x8, #648]  // sel doubleValue
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [sp, #56]
	fsub	d8, d1, d0
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d8, d0
	b.pl	L127354
	mov	x0, x28
	mov	x1, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	str	d0, [sp, #120]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1276f8
L127354:
	adrp	x8, #3129344
	ldr	x25, [x8, #1408]  // sel superview
	ldr	x0, [sp, #208]
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x28, [sp, #152]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L127440
	mov	x20, x0
	adrp	x8, #3125248
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #3141632
	ldr	x27, [x8, #712]  // sel isTracking
	nop
	ldr	x24, [x8, #1808]
	nop
	adrp	x28, #3149824
	ldr	x21, [x8, #1816]
L1273a8:
	ldr	x0, [x28, #2824]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L127418
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L127400
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L127400
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L127410
L127400:
	ldp	x1, x0, [sp, #144]
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.hs	L127704
L127410:
	mov	x0, x22
	bl	imp_objc_release
L127418:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x19
	cbnz	x19, L1273a8
L127440:
	adrp	x8, #3125248
	ldr	x23, [x8, #3560]  // sel firstObject
	ldr	x28, [sp, #152]
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3129344
	ldr	x26, [x8, #904]  // sel isEqual:
	mov	x1, x26
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1274d0
	adrp	x8, #3125248
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x28
	mov	x1, x20
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3125248
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lt	L127658
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3129344
	ldr	x24, [x8, #648]  // sel doubleValue
	b	L1276b4
L1274d0:
	mov	x0, x21
	bl	imp_objc_release
L1274d8:
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x26
	ldr	x2, [sp, #112]
	bl	imp_objc_msgSend
	cbz	w0, L12753c
	adrp	x8, #3125248
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x28
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	add	x27, x0, #1
	mov	x0, x19
	bl	imp_objc_release
	b	L127540
L12753c:
	mov	w27, #1
L127540:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #104]
	cbz	x8, L127f34
	adrp	x8, #3125248
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #160]
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x20, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #160]
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v2.16b
	mov	v13.16b, v3.16b
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #208]
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	str	d3, [sp, #120]
	mov	v14.16b, v0.16b
	mov	v15.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxY
	mov	v8.16b, v0.16b
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v9.16b
	ldr	d3, [sp, #120]
	bl	imp_CGRectGetMaxY
	mov	v9.16b, v0.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxY
	mov	x8, #4635329916471083008
	fmov	d1, x8
	fadd	d0, d0, d1
	fcmp	d9, d0
	fcsel	d0, d9, d0, mi
	fcmp	d8, d0
	fcsel	d14, d0, d8, mi
	ldr	x0, [sp, #104]
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #1282048
	ldr	d0, [x8, #1592]
	fadd	d0, d14, d0
	fmov	d8, #-2.00000000
	fadd	d1, d3, d8
	fmov	d2, xzr
	str	d2, [sp, #120]
	fcmp	d0, d1
	b.le	L127774
	mov	x19, #0
	b	L127b54
L127658:
	mov	x0, x28
	mov	x1, x20
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3129344
	ldr	x24, [x8, #648]  // sel doubleValue
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	d1, [sp, #56]
	fsub	d8, d1, d0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1282048
	ldr	d0, [x8, #1624]
	fcmp	d8, d0
	b.pl	L1274d8
L1276b4:
	mov	x0, x28
	mov	x1, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	str	d0, [sp, #120]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
L1276f8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L1280b0
L127704:
	adrp	x8, #3125248
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x28, [sp, #152]
	mov	x0, x28
	mov	x1, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	str	d0, [sp, #120]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L1280b0
L127774:
	str	x27, [sp, #24]
	mov	x22, #0
	add	x21, sp, #1040
	add	x8, x21, #434
	str	x8, [sp, #40]
	adrp	x19, #2945024  // str "left"
	add	x19, x19, #800
	mov	w8, #1
	add	x23, sp, #592
	adrp	x9, #1658880
	ldr	d9, [x9, #1760]
	adrp	x24, #1658880
	add	x24, x24, #1824
	adrp	x9, #1282048
	ldr	d15, [x9, #1648]
	nop
	ldr	d8, [x9, #2960]
	adrp	x26, #2945024  // str "right"
	add	x26, x26, #768
L1277c0:
	mov	x27, x8
	str	xzr, [sp, #1472]
	movi	v0.16b, #0
	str	q0, [sp, #1456]
	str	q0, [sp, #1440]
	str	q0, [sp, #1424]
	str	q0, [sp, #1408]
	str	q0, [sp, #1392]
	str	q0, [sp, #1376]
	str	q0, [sp, #1360]
	str	q0, [sp, #1344]
	str	q0, [sp, #1328]
	str	q0, [sp, #1312]
	str	q0, [sp, #1296]
	str	q0, [sp, #1280]
	str	q0, [sp, #1264]
	str	q0, [sp, #1248]
	str	q0, [sp, #1232]
	str	q0, [sp, #1216]
	str	q0, [sp, #1200]
	str	q0, [sp, #1184]
	str	q0, [sp, #1168]
	str	q0, [sp, #1152]
	str	q0, [sp, #1136]
	str	q0, [sp, #1120]
	str	q0, [sp, #1104]
	str	q0, [sp, #1088]
	str	q0, [sp, #1072]
	str	q0, [sp, #1056]
	str	q0, [sp, #1040]
	str	xzr, [sp, #1024]
	stp	q0, q0, [sp, #992]
	stp	q0, q0, [sp, #960]
	stp	q0, q0, [sp, #928]
	stp	q0, q0, [sp, #896]
	stp	q0, q0, [sp, #864]
	stp	q0, q0, [sp, #832]
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #768]
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #704]
	stp	q0, q0, [sp, #672]
	stp	q0, q0, [sp, #640]
	stp	q0, q0, [sp, #608]
	str	q0, [sp, #592]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMinX
	lsl	x8, x22, #4
	ldr	d1, [x24, x8]
	fmul	d1, d12, d1
	fadd	d0, d0, d1
	add	x1, sp, #1040
	mov	x0, x20
	mov	v1.16b, v14.16b
	bl	sub_129704
	cbz	w0, L1279e4
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMinX
	add	x8, x24, x22, lsl #4
	ldr	d1, [x8, #8]
	fmul	d1, d12, d1
	fadd	d0, d0, d1
	add	x1, sp, #592
	mov	x0, x20
	mov	v1.16b, v14.16b
	bl	sub_129704
	cbz	w0, L1279e4
	ldr	x8, [sp, #40]
	mov	w9, #109
L1278ec:
	mov	w10, #3
	bfi	x10, x9, #2, #62
	ldrb	w11, [x21, x10]
	cmp	w11, #200
	b.lo	L127968
	ldrb	w10, [x23, x10]
	cmp	w10, #200
	b.lo	L127968
	lsl	x11, x9, #2
	add	x10, x21, x11
	add	x11, x23, x11
	ldr	b0, [x10]
	ucvtf	d0, d0
	ldr	b1, [x11]
	ucvtf	d1, d1
	fabd	d2, d0, d1
	ldr	b1, [x10, #1]
	ucvtf	d1, d1
	ldr	b3, [x11, #1]
	ucvtf	d3, d3
	fabd	d3, d1, d3
	fadd	d3, d2, d3
	ldr	b2, [x10, #2]
	ucvtf	d2, d2
	ldr	b4, [x11, #2]
	ucvtf	d4, d4
	fabd	d4, d2, d4
	fadd	d3, d3, d4
	fdiv	d3, d3, d9
	fcmp	d3, d15
	b.le	L127984
L127968:
	mov	x22, #0
L12796c:
	cmp	x9, #56
	b.lo	L1279e0
	sub	x9, x9, #1
	sub	x8, x8, #4
	cbz	x22, L1278ec
	b	L1279e0
L127984:
	mov	x11, x8
	mov	w12, #1
L12798c:
	ldur	b3, [x11, #-2]
	ucvtf	d3, d3
	fabd	d3, d0, d3
	ldur	b4, [x11, #-1]
	ucvtf	d4, d4
	fabd	d4, d1, d4
	fadd	d3, d3, d4
	ldr	b4, [x11]
	ucvtf	d4, d4
	fabd	d4, d2, d4
	fadd	d3, d3, d4
	fdiv	d3, d3, d9
	cmp	x12, #4
	b.hi	L1279d4
	add	x12, x12, #1
	sub	x11, x11, #4
	fcmp	d3, d8
	b.mi	L12798c
L1279d4:
	fcmp	d3, d8
	csel	x22, x10, xzr, mi
	b	L12796c
L1279e0:
	cbnz	x22, L127a04
L1279e4:
	mov	w8, #0
	mov	x19, x26
	mov	w22, #1
	tbnz	w27, #0, L1277c0
	mov	x19, #0
	ldr	x27, [sp, #24]
	fmov	d8, #-2.00000000
	b	L127b54
L127a04:
	mov	x21, #0
	ldr	b0, [x22]
	ucvtf	d0, d0
	ldr	b1, [x22, #1]
	ucvtf	d1, d1
	ldr	b2, [x22, #2]
	ucvtf	d2, d2
	add	x8, sp, #1040
	orr	x8, x8, #0x2
	add	x9, sp, #592
	orr	x9, x9, #0x2
	adrp	x10, #1282048
	ldr	d3, [x10, #2968]
	ldr	x27, [sp, #24]
L127a3c:
	ldur	b4, [x8, #-2]
	ucvtf	d4, d4
	fabd	d4, d4, d0
	ldur	b5, [x8, #-1]
	ucvtf	d5, d5
	fabd	d5, d5, d1
	fadd	d4, d4, d5
	ldr	b5, [x8]
	ucvtf	d5, d5
	fabd	d5, d5, d2
	fadd	d4, d4, d5
	fdiv	d4, d4, d9
	fcmp	d4, d3
	b.gt	L127aac
	ldur	b4, [x9, #-2]
	ucvtf	d4, d4
	fabd	d4, d4, d0
	ldur	b5, [x9, #-1]
	ucvtf	d5, d5
	fabd	d5, d5, d1
	fadd	d4, d4, d5
	ldr	b5, [x9]
	ucvtf	d5, d5
	fabd	d5, d5, d2
	fadd	d4, d4, d5
	fdiv	d4, d4, d9
	fcmp	d4, d3
	b.le	L127ac0
L127aac:
	add	x21, x21, #1
	add	x8, x8, #4
	add	x9, x9, #4
	cmp	x21, #55
	b.ne	L127a3c
L127ac0:
	adrp	x8, #3194880
	ldr	w9, [x8, #376]
	add	w10, w9, #1
	str	w10, [x8, #376]
	cmp	w9, #1
	fmov	d8, #-2.00000000
	b.gt	L127b14
	adrp	x8, #3149824
	ldr	x0, [x8, #2560]
	adrp	x8, #3125248
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x21, [sp]
	adrp	x2, #2945024  // str "banner: page colour read at the %@ edge, band %d pt"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	ldr	b0, [x22]
	ucvtf	d0, d0
	ldr	b1, [x22, #1]
	ucvtf	d1, d1
	ldr	b2, [x22, #2]
	ucvtf	d2, d2
L127b14:
	adrp	x8, #3149824
	ldr	x0, [x8, #2696]
	adrp	x8, #1282048
	ldr	d3, [x8, #3168]
	fdiv	d0, d0, d3
	fdiv	d1, d1, d3
	adrp	x8, #3129344
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fdiv	d2, d2, d3
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	scvtf	d0, w21
	str	d0, [sp, #120]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
L127b54:
	mov	x0, x20
	bl	imp_objc_release
	str	x19, [sp, #40]
	cbz	x19, L127b88
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxY
	fsub	d0, d14, d0
	ldr	d1, [sp, #120]
	fadd	d1, d1, d0
	str	d1, [sp, #120]
L127b88:
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMaxY
	ldr	x19, [sp, #40]
	cbnz	x19, L127e0c
	fmov	d1, #3.00000000
	fadd	d14, d0, d1
	fcmp	d14, #0.0
	b.le	L127e0c
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	fadd	d0, d3, d8
	fcmp	d14, d0
	b.pl	L127f34
	adrp	x8, #3149824
	ldr	x0, [x8, #2784]
	adrp	x8, #3125248
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #624]
	adrp	x19, #3149824
	ldr	x0, [x19, #2576]
	adrp	x8, #3125248
	ldr	x24, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1576960
	ldr	d0, [x8, #1840]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #560]
	ldr	x0, [x19, #2576]
	fmov	d0, #0.50000000
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #568]
	ldr	x0, [x19, #2576]
	adrp	x8, #1286144
	ldr	d0, [x8, #560]
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #576]
	adrp	x8, #3149824
	ldr	x0, [x8, #2592]
	adrp	x8, #3125248
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #560
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #592
	add	x3, sp, #1040
	mov	x0, x26
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x27, [sp, #24]
	cbz	x0, L127d90
	ldr	x8, [sp, #608]
	ldr	x24, [x8]
L127ccc:
	mov	x28, #0
	adrp	x8, #3129344
	ldr	x21, [x8, #648]  // sel doubleValue
	adrp	x8, #3125248
	ldr	x22, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L127ce8:
	ldr	x8, [sp, #608]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L127d00
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L127d00:
	ldr	x8, [sp, #600]
	ldr	x19, [x8, x28, lsl #3]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d12, d0
	fadd	d0, d8, d0
	mov	x0, x20
	mov	v1.16b, v14.16b
	bl	sub_129104
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L127d60
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
L127d60:
	mov	x0, x19
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L127ce8
	add	x2, sp, #592
	add	x3, sp, #1040
	mov	x0, x26
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L127ccc
L127d90:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3129344
	ldr	x1, [x8, #560]  // sel sortUsingComparator:
	adrp	x2, #2850816
	add	x2, x2, #8
	mov	x0, x23
	bl	imp_objc_msgSend
	ldr	x28, [sp, #152]
	ldr	x27, [sp, #24]
	mov	x0, x23
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	cbz	x0, L127e00
	mov	x0, x23
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	lsr	x2, x0, #1
	adrp	x8, #3125248
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	b	L127e04
L127e00:
	mov	x19, #0
L127e04:
	mov	x0, x23
	bl	imp_objc_release
L127e0c:
	cbz	x19, L127f34
	adrp	x8, #3170304
	ldr	x21, [x8, #2712]
	ldr	x8, [sp, #112]
	stp	x8, x19, [sp, #480]
	mov	x24, x19
	adrp	x23, #3149824
	ldr	x0, [x23, #2576]
	adrp	x8, #3129344
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x27
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #496]
	ldr	x0, [x23, #2576]
	adrp	x8, #3125248
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x19
	ldr	d0, [sp, #56]
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #504]
	ldr	x0, [x23, #2576]
	mov	x1, x19
	ldr	d0, [sp, #120]
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #512]
	adrp	x8, #3149824
	ldr	x0, [x8, #2592]
	adrp	x8, #3125248
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #480
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #208]
	mov	x1, x21
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #0.50000000
	ldr	d1, [sp, #120]
	fcmp	d1, d0
	b.le	L1280b0
	adrp	x8, #3194880
	ldr	w9, [x8, #372]
	add	w10, w9, #1
	str	w10, [x8, #372]
	cmp	w9, #2
	b.gt	L1280b0
	adrp	x8, #3149824
	ldr	x0, [x8, #2560]
	adrp	x8, #3125248
	ldr	x1, [x8, #2712]  // sel log:
	ldr	d0, [sp, #120]
	str	d0, [sp]
	adrp	x2, #2945024  // str "banner: %.0f pt band under the banner filled with the page colour"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	b	L1280b0
L127f34:
	ldr	x0, [sp, #208]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L128030
	mov	x20, x0
	adrp	x8, #3129344
	ldr	x21, [x8, #1536]  // sel backgroundColor
	nop
	ldr	x22, [x8, #1808]
	adrp	x8, #3125248
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x27, #3149824
	adrp	x8, #1282048
	ldr	d8, [x8, #1672]
L127f7c:
	str	xzr, [sp, #480]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L127fd0
	add	x5, sp, #480
	mov	x0, x26
	mov	x1, x22
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	ldr	d0, [sp, #480]
	fcmp	d0, d8
	cset	w8, le
	eor	w9, w0, #0x1
	orr	w8, w9, w8
	tbz	w8, #0, L128ea8
L127fd0:
	ldr	x0, [x27, #3424]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w19, #0, L128028
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x19
	cbnz	x19, L127f7c
	b	L128030
L128028:
	mov	x0, x20
	bl	imp_objc_release
L128030:
	adrp	x8, #3145728
	ldr	x0, [x8, #2696]
	adrp	x8, #3129344
	ldr	x1, [x8, #2520]  // sel systemBackgroundColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L128050:
	mov	x0, x26
	bl	imp_objc_autorelease
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #912]  // sel resolvedColorWithTraitCollection:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, xzr
	str	d0, [sp, #120]
L1280b0:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	ldr	x1, [sp, #128]
	ldr	w2, [sp, #88]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #128]
	ldr	w2, [sp, #84]
	bl	imp_objc_msgSend
	adrp	x8, #3145728
	ldr	x0, [x8, #2856]
	adrp	x8, #3125248
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	adrp	x8, #3145728
	ldr	x0, [x8, #2856]
	adrp	x8, #3125248
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3125248
	ldr	x1, [x8, #160]  // sel frame
	ldr	x0, [sp, #160]
	bl	imp_objc_msgSend
	str	d1, [sp, #176]
	mov	v10.16b, v0.16b
	mov	v9.16b, v2.16b
	mov	v12.16b, v3.16b
	ldr	d1, [sp, #176]
	bl	imp_CGRectGetMaxY
	mov	v13.16b, v0.16b
	mov	v0.16b, v10.16b
	ldr	d1, [sp, #176]
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	mov	v8.16b, v0.16b
	adrp	x8, #3121152
	ldr	x28, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #208]
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v11.16b, v0.16b
	mov	v0.16b, v10.16b
	ldr	d1, [sp, #176]
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	mov	x8, #4635329916471083008
	fmov	d1, x8
	fadd	d0, d0, d1
	fcmp	d11, d0
	fcsel	d0, d11, d0, mi
	fcmp	d8, d0
	fcsel	d0, d0, d8, mi
	str	d0, [sp, #152]
	mov	v0.16b, v10.16b
	ldr	d1, [sp, #176]
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	mov	v14.16b, v0.16b
	adrp	x8, #3121152
	ldr	x20, [x8, #4024]  // sel colorWithAlphaComponent:
	fmov	d0, xzr
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #3121152
	ldr	x25, [x8, #3136]  // sel CGColor
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #560]
	adrp	x8, #1277952
	ldr	d0, [x8, #1904]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #568]
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #576]
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #584]
	adrp	x8, #3145728
	ldr	x0, [x8, #2592]
	adrp	x8, #3121152
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #560
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #4064]  // sel setColors:
	ldr	x0, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x27, #3145728
	ldr	x0, [x27, #2576]
	adrp	x8, #3121152
	ldr	x23, [x8, #2736]  // sel numberWithInt:
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	adrp	x8, #1277952
	ldr	d1, [x8, #1720]
	fmul	d1, d12, d1
	fadd	d13, d13, d1
	ldr	d1, [sp, #152]
	fsub	d1, d1, d13
	fadd	d1, d1, d0
	fmaxnm	d15, d1, d0
	fsub	d0, d14, d13
	fdiv	d8, d0, d15
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #528]
	ldr	x0, [x27, #2576]
	adrp	x8, #1277952
	ldr	d0, [x8, #1616]
	fmul	d0, d8, d0
	adrp	x8, #3121152
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #536]
	ldr	x0, [x27, #2576]
	mov	x1, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #544]
	ldr	x0, [x27, #2576]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #552]
	adrp	x8, #3145728
	ldr	x0, [x8, #2592]
	add	x2, sp, #528
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #200]  // sel setLocations:
	ldr	x0, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3121152
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #216]
	str	x1, [sp, #112]
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v15.16b
	bl	imp_objc_msgSend
	adrp	x8, #3129344
	ldr	x1, [x8, #208]  // sel superlayer
	ldr	x0, [sp, #216]
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3121152
	ldr	x21, [x8, #2984]  // sel layer
	ldr	x0, [sp, #208]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x20, x19
	b.eq	L128488
	ldr	x0, [sp, #208]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x1, [x8]  // sel addSublayer:
	ldr	x2, [sp, #216]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L128488:
	adrp	x8, #3137536
	ldr	x1, [x8, #392]  // sel zPosition
	ldr	x0, [sp, #216]
	bl	imp_objc_msgSend
	mov	x8, #4650248090236747776
	fmov	d1, x8
	fcmp	d0, d1
	b.eq	L1284c0
	adrp	x8, #3125248
	ldr	x1, [x8, #240]  // sel setZPosition:
	mov	x8, #4650248090236747776
	fmov	d0, x8
	ldr	x0, [sp, #216]
	bl	imp_objc_msgSend
L1284c0:
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [sp, #160]
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #3125248
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #160]
	str	x1, [sp, #144]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	v15.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #3145728
	ldr	x0, [x8, #2632]
	str	x26, [sp, #8]
	ldr	d0, [sp, #120]
	str	d0, [sp]
	adrp	x2, #2871296  // str "%.0f|%@"
	add	x2, x2, #1184
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	fmov	d0, #0.50000000
	ldr	d1, [sp, #120]
	fcmp	d1, d0
	adrp	x24, #3166208
	adrp	x23, #3121152
	b.le	L1289ac
	cbz	x27, L1289ac
	adrp	x22, #3166208
	ldr	x1, [x22, #2784]
	ldr	x0, [sp, #208]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x1, [x8, #904]  // sel isEqual:
	ldr	x2, [sp, #160]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w20, #0, L1289ac
	ldr	x1, [x22, #2784]
	ldr	x0, [sp, #208]
	ldr	x2, [sp, #160]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMinX
	mov	v11.16b, v0.16b
	mov	v0.16b, v13.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMaxY
	mov	v13.16b, v0.16b
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #128]
	mov	w2, #1
	bl	imp_objc_msgSend
	fmov	d0, #3.00000000
	fadd	d8, d11, d0
	fmov	d0, #0.50000000
	ldr	d1, [sp, #120]
	fmul	d0, d1, d0
	fmov	d1, #6.00000000
	fminnm	d0, d0, d1
	fadd	d13, d0, d13
	mov	x0, x27
	mov	v0.16b, v8.16b
	mov	v1.16b, v13.16b
	bl	sub_129104
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #128]
	mov	x2, x20
	bl	imp_objc_msgSend
	stp	xzr, xzr, [sp, #336]
	str	xzr, [sp, #328]
	adrp	x8, #3125248
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #344
	add	x3, sp, #336
	add	x4, sp, #328
	mov	x0, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	add	x19, sp, #592
	str	xzr, [sp, #592]
	str	x19, [sp, #600]
	adrp	x8, #1277952
	ldr	d0, [x8, #1824]
	str	d0, [sp, #608]
	adr	x8, #3000
	nop
	adr	x9, #3008
	nop
	str	x8, [sp, #616]
	str	x9, [sp, #624]
	str	xzr, [sp, #632]
	add	x8, sp, #296
	stp	xzr, x8, [sp, #296]
	adrp	x9, #1277952
	ldr	d1, [x9, #2280]
	str	d1, [sp, #312]
	str	wzr, [sp, #320]
	str	x22, [sp, #96]
	add	x23, sp, #480
	stp	xzr, x23, [sp, #480]
	str	d0, [sp, #496]
	adr	x9, #2956
	nop
	adr	x10, #2988
	nop
	stp	x9, x10, [sp, #504]
	str	xzr, [sp, #520]
	adrp	x9, #2768896
	ldr	x9, [x9, #768]
	str	x9, [sp, #1040]
	adrp	x9, #1277952
	ldr	d0, [x9, #1600]
	adr	x9, #2960
	nop
	adrp	x10, #2842624
	add	x10, x10, #4024
	str	d0, [sp, #1048]
	str	x9, [sp, #1056]
	str	x10, [sp, #1064]
	str	x8, [sp, #1088]
	str	d8, [sp, #1112]
	str	d13, [sp, #1120]
	ldr	x0, [sp, #208]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #1072]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	ldp	x9, x8, [sp, #336]
	ldr	x10, [sp, #328]
	str	x9, [sp, #1136]
	str	x10, [sp, #1144]
	str	x0, [sp, #1080]
	str	x19, [sp, #1096]
	str	x8, [sp, #1128]
	str	x23, [sp, #1104]
	add	x0, sp, #1040
	bl	imp_objc_retainBlock
	ldr	x9, [sp, #488]
	ldr	x8, [x9, #40]
	str	x0, [x9, #40]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [sp, #96]
	cbz	x8, L12878c
	ldr	x8, [sp, #1056]
	add	x0, sp, #1040
	mov	x1, x22
	blr	x8
L12878c:
	str	x27, [sp, #88]
	ldr	x8, [sp, #488]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	bl	imp_objc_release
	ldr	x1, [x24, #2776]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	adrp	x22, #3121152
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x22, #3176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x23, L128864
	ldr	x8, [sp, #600]
	ldr	x8, [x8, #40]
	cmp	x23, x8
	b.eq	L128864
	adrp	x27, #3166208
	ldr	x1, [x27, #2792]
	mov	x0, x23
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3145728
	ldr	x0, [x8, #3320]
	adrp	x8, #3125248
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x22, x0
	csel	x2, xzr, x22, eq
	adrp	x8, #3121152
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x27, #2792]
	mov	x0, x23
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
L128864:
	adrp	x8, #3149824
	ldr	x0, [x8, #128]
	adrp	x8, #3121152
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x27, x0
	ldr	x8, [sp, #600]
	ldr	x2, [x8, #40]
	adrp	x8, #3129344
	ldr	x1, [x8, #1576]  // sel setView:
	bl	imp_objc_msgSend
	ldr	x1, [x24, #2776]
	ldr	x8, [sp, #600]
	ldr	x8, [x8, #40]
	cmp	x8, #0
	csel	x2, xzr, x27, eq
	mov	x0, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x8, [sp, #600]
	ldr	x0, [x8, #40]
	cbz	x0, L128940
	adrp	x8, #3145728
	ldr	x20, [x8, #2560]
	adrp	x8, #3121152
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #600]
	ldr	x19, [x8, #40]
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #144]
	mov	x2, #0
	bl	imp_objc_msgSend
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #2712]  // sel log:
	stp	x22, x0, [sp]
	adrp	x2, #2940928  // str "banner: band is %@ %@, given the page colour"
	add	x2, x2, #608
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L128940:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #1040
	bl	imp_objc_release
	ldr	x0, [sp, #1080]
	bl	imp_objc_release
	ldr	x0, [sp, #1072]
	bl	imp_objc_release
	add	x0, sp, #480
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #520]
	bl	imp_objc_release
	add	x0, sp, #296
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #592
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #632]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x27, [sp, #88]
	adrp	x23, #3121152
L1289ac:
	ldr	x1, [x24, #2776]
	ldr	x0, [sp, #208]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x23, #3176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L128ae4
	adrp	x22, #3166208
	ldr	x1, [x22, #2792]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L128a14
	adrp	x8, #3125248
	ldr	x22, [x8, #1536]  // sel backgroundColor
	b	L128a98
L128a14:
	ldr	x24, [x22, #2792]
	adrp	x8, #3125248
	ldr	x22, [x8, #1536]  // sel backgroundColor
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L128a54
	mov	x0, x20
	mov	x1, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L128a90
L128a54:
	adrp	x8, #3145728
	ldr	x0, [x8, #3320]
	adrp	x8, #3125248
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	imp_objc_release
L128a90:
	mov	x0, x23
	bl	imp_objc_release
L128a98:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x1, [x8, #904]  // sel isEqual:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w22, #0, L128ae4
	adrp	x8, #3121152
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x26
	bl	imp_objc_msgSend
L128ae4:
	mov	v0.16b, v10.16b
	ldr	d1, [sp, #176]
	mov	v2.16b, v9.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	mov	v8.16b, v0.16b
	adrp	x8, #3125248
	ldr	x1, [x8, #1408]  // sel superview
	ldr	x0, [sp, #208]
	bl	imp_objc_msgSend
	ldr	d0, [sp, #152]
	fsub	d0, d0, d8
	ldr	d1, [sp, #120]
	fsub	d8, d1, d0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d0, #0.50000000
	fcmp	d8, d0
	b.le	L128cb0
	mov	x8, #4636455816377925632
	fmov	d0, x8
	fcmp	d8, d0
	b.hi	L128cb0
	cbz	x23, L128cb0
	ldr	x8, [sp, #200]
	cbnz	x8, L128b94
	adrp	x8, #3145728
	ldr	x0, [x8, #3496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3121152
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2940928  // str "cld.bannerStrip"
	add	x2, x2, #640
	str	x0, [sp, #200]
	bl	imp_objc_msgSend
	adrp	x8, #3166208
	ldr	x1, [x8, #2768]
	ldp	x2, x0, [sp, #200]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L128b94:
	fmov	d0, #-1.00000000
	ldr	d1, [sp, #152]
	fadd	d1, d1, d0
	fmov	d0, #2.00000000
	fadd	d3, d8, d0
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #144]
	mov	v0.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #200]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #128]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x22, x19
	b.eq	L128ce4
	adrp	x8, #3129344
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	ldr	x0, [sp, #200]
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #208]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #3376]  // sel insertSublayer:above:
	mov	x0, x22
	ldr	x2, [sp, #200]
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L128ce4
L128cb0:
	ldr	x0, [sp, #200]
	cbz	x0, L128ce0
	adrp	x8, #3129344
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	bl	imp_objc_msgSend
	adrp	x8, #3166208
	ldr	x1, [x8, #2768]
	ldr	x0, [sp, #208]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L128ce4
L128ce0:
	str	xzr, [sp, #200]
L128ce4:
	adrp	x8, #3145728
	ldr	x0, [x8, #2856]
	adrp	x8, #3125248
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L128d20:
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	cbz	x0, L128e4c
	adrp	x19, #3166208
	ldr	x1, [x19, #2752]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	w8, [sp, #140]
	tbz	w8, #0, L128da8
	cbz	x20, L128e40
	adrp	x8, #3129344
	ldr	x1, [x8, #2872]  // sel floatValue
	mov	x0, x20
	bl	imp_objc_msgSend
	fcvt	d0, s0
	adrp	x8, #3125248
	ldr	x1, [x8, #32]  // sel setAlpha:
	ldr	x0, [sp, #184]
	bl	imp_objc_msgSend
	ldr	x1, [x19, #2752]
	ldr	x0, [sp, #184]
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L128e40
L128da8:
	cbz	x20, L128db8
	adrp	x8, #3125248
	ldr	x21, [x8, #1472]  // sel alpha
	b	L128e10
L128db8:
	ldr	x22, [x19, #2752]
	adrp	x8, #3145728
	ldr	x19, [x8, #2576]
	adrp	x8, #3125248
	ldr	x21, [x8, #1472]  // sel alpha
	ldr	x0, [sp, #184]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3121152
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #184]
	mov	x1, x22
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	imp_objc_release
L128e10:
	ldr	x0, [sp, #184]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d1, #0.25000000
	fcmp	d0, d1
	b.le	L128e40
	adrp	x8, #3125248
	ldr	x1, [x8, #32]  // sel setAlpha:
	adrp	x8, #1277952
	ldr	d0, [x8, #1792]
	ldr	x0, [sp, #184]
	bl	imp_objc_msgSend
L128e40:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #184]
L128e4c:
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
L128e60:
	ldur	x8, [x29, #-160]
	adrp	x9, #2768896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L128eb4
	add	sp, sp, #1504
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
L128ea8:
	mov	x0, x20
	bl	imp_objc_release
	b	L128050
L128eb4:
	bl	imp___stack_chk_fail
	b	L128ec8
	b	L128ec8
	b	L128ec8
	b	L128f14
L128ec8:
	mov	x19, x1
	mov	x26, x0
	add	x0, sp, #480
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #296
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #592
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	L128f1c
	b	L128f14
	b	L128f14
	b	L128f14
	b	L128f14
	b	L128f14
	b	L128f14
	b	L128f14
L128f14:
	mov	x19, x1
	mov	x26, x0
L128f1c:
	mov	x0, x26
	cmp	w19, #1
	b.ne	L128f40
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L128e60
L128f40:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 128f48   
sub_128f48:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x2, x0
	adrp	x8, #3145728
	ldr	x0, [x8, #2784]
	adrp	x8, #3125248
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, #3121152
	ldr	x28, [x20, #3520]  // sel count
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L1290d4
	mov	w22, #0
	adrp	x8, #3121152
	ldr	x9, [x8, #3560]  // sel firstObject
	adrp	x8, #3125248
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x9, [sp, #16]
	adrp	x8, #3121152
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #8]
	adrp	x8, #3121152
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3125248
	ldr	x24, [x8, #1384]  // sel gestureRecognizers
	nop
	ldr	x25, [x8, #1304]
	nop
	ldr	x26, [x8, #1504]
	ldr	x27, [x20, #3520]
L128fe8:
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #16]
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3141632
	ldr	x0, [x8, #3056]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1290c4
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x28, L1290c4
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	w20, #0
	cmp	w22, #198
	b.hi	L1290d8
	add	w22, w22, #1
	mov	x28, x27
	cbnz	x0, L128fe8
	b	L1290d8
L1290c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	w20, #1
	b	L1290d8
L1290d4:
	mov	w20, #0
L1290d8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret

// @function 129104   
sub_129104:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	str	wzr, [sp, #12]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	add	x0, sp, #12
	mov	w1, #1
	mov	w2, #1
	mov	w3, #8
	mov	w4, #4
	mov	x5, x21
	mov	w6, #1
	bl	imp_CGBitmapContextCreate
	mov	x20, x0
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	cbz	x20, L129218
	fneg	d0, d9
	fneg	d1, d8
	mov	x0, x20
	bl	imp_CGContextTranslateCTM
	adrp	x8, #3117056
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #3784]  // sel renderInContext:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_CGContextRelease
	ldrb	w8, [sp, #15]
	cmp	w8, #200
	b.hs	L1291c8
	mov	x20, #0
	b	L129218
L1291c8:
	adrp	x8, #3141632
	ldr	x0, [x8, #2696]
	ldr	b0, [sp, #12]
	ucvtf	d0, d0
	adrp	x8, #1273856
	ldr	d2, [x8, #3168]
	fdiv	d0, d0, d2
	ldr	b1, [sp, #13]
	ucvtf	d1, d1
	fdiv	d1, d1, d2
	ldr	b3, [sp, #14]
	ucvtf	d3, d3
	adrp	x8, #3121152
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fdiv	d2, d3, d2
	fmov	d3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L129218:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 12923c   
sub_12923c:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret

// @function 12924c   
sub_12924c:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 129254   
sub_129254:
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

// @function 12927c   
sub_12927c:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 129284   
sub_129284:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x0
	adrp	x8, #2764800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x8, [x20, #48]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	add	w10, w9, #1
	str	w10, [x8, #24]
	cmp	w9, #1500
	b.gt	L129528
	adrp	x8, #3121152
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L129528
	adrp	x8, #3121152
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1273856
	ldr	d1, [x8, #1648]
	fcmp	d0, d1
	b.mi	L129528
	adrp	x8, #3117056
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3121152
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	ldp	d4, d5, [x20, #72]
	bl	imp_CGRectContainsPoint
	tbz	w0, #0, L129454
	ldr	x2, [x20, #32]
	cmp	x2, x19
	b.eq	L129468
	adrp	x8, #3121152
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, #4635329916471083008
	fmov	d0, x8
	fcmp	d9, d0
	b.hi	L129468
	tbnz	w0, #0, L129468
	ldr	x0, [x20, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #1273856
	ldr	d9, [x8, #1672]
	fmul	d0, d2, d9
	fcmp	d8, d0
	b.lt	L129468
	stp	xzr, xzr, [sp, #88]
	stp	xzr, xzr, [sp, #72]
	adrp	x8, #3121152
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #96
	add	x3, sp, #88
	add	x4, sp, #80
	add	x5, sp, #72
	bl	imp_objc_msgSend
	cbz	w0, L129448
	ldr	d0, [sp, #72]
	fcmp	d0, d9
	b.le	L129448
	ldr	d0, [sp, #96]
	ldp	d1, d2, [x20, #88]
	fabd	d0, d0, d1
	ldr	d1, [sp, #88]
	fabd	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #80]
	ldr	d2, [x20, #104]
	fabd	d1, d1, d2
	fadd	d8, d0, d1
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1273856
	ldr	d0, [x8, #1840]
	fcmp	d8, d0
	b.pl	L129468
	ldr	x8, [x20, #56]
	ldr	x22, [x8, #8]
	mov	x0, x19
	bl	imp_objc_retain
	ldr	x21, [x22, #40]
	str	x0, [x22, #40]
L129448:
	mov	x0, x21
	bl	imp_objc_release
	b	L129468
L129454:
	adrp	x8, #3121152
	ldr	x1, [x8, #1496]  // sel clipsToBounds
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L129528
L129468:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3121152
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3117056
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #104
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L129520
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
L1294bc:
	mov	x25, #0
L1294c0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1294d8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1294d8:
	ldr	x8, [sp, #8]
	ldr	x1, [x8, x25, lsl #3]
	ldr	x8, [x20, #64]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	ldr	x8, [x0, #16]
	blr	x8
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1294c0
	mov	x2, sp
	add	x3, sp, #104
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1294bc
L129520:
	mov	x0, x21
	bl	imp_objc_release
L129528:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2764800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L129568
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	d9, d8, [sp, #240]
	add	sp, sp, #336
	ret
L129568:
	bl	imp___stack_chk_fail

// @function 12956c   
sub_12956c:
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
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 1295c8   
sub_1295c8:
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
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 129614   
sub_129614:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x2
	mov	x20, x1
	stp	xzr, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	xzr, xzr, [sp]
	adrp	x8, #3121152
	ldr	x21, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #40
	add	x3, sp, #32
	add	x4, sp, #24
	mov	x0, x20
	mov	x1, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	add	x2, sp, #16
	add	x3, sp, #8
	mov	x4, sp
	mov	x0, x19
	mov	x1, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldp	d2, d0, [sp, #32]
	adrp	x8, #1650688
	ldr	d1, [x8, #1768]
	fmul	d0, d0, d1
	nop
	ldr	d3, [x8, #1776]
	fmul	d2, d2, d3
	fadd	d0, d0, d2
	ldr	d2, [sp, #24]
	nop
	ldr	d4, [x8, #1784]
	fmul	d2, d2, d4
	fadd	d0, d0, d2
	ldr	d2, [sp, #16]
	fmul	d1, d2, d1
	ldr	d2, [sp, #8]
	fmul	d2, d2, d3
	fadd	d1, d1, d2
	ldr	d2, [sp]
	fmul	d2, d2, d4
	fadd	d1, d1, d2
	fcmp	d0, d1
	cset	w8, gt
	csinv	x0, x8, xzr, pl
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 129704   
sub_129704:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x21, x0
	mov	x0, x20
	mov	w1, #1
	mov	w2, #110
	mov	w3, #8
	mov	w4, #4
	mov	x5, x21
	mov	w6, #1
	bl	imp_CGBitmapContextCreate
	mov	x20, x0
	mov	x0, x21
	bl	imp_CGColorSpaceRelease
	cbz	x20, L1297d8
	adrp	x8, #1273856
	ldr	d1, [x8, #1592]
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_CGContextTranslateCTM
	fmov	d0, #1.00000000
	fmov	d1, #-1.00000000
	mov	x0, x20
	bl	imp_CGContextScaleCTM
	fneg	d0, d9
	fneg	d1, d8
	mov	x0, x20
	bl	imp_CGContextTranslateCTM
	adrp	x8, #3117056
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #3784]  // sel renderInContext:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_CGContextRelease
	mov	w20, #1
L1297d8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret

// @function 1297f8   
sub_1297f8:
	ldp	d0, d1, [x0, #40]
	ldp	d2, d3, [x0, #56]
	ldr	x0, [x0, #32]
	adrp	x8, #3117056
	ldr	x1, [x8, #3120]  // sel setFrame:
	b	imp_objc_msgSend

// @function 129810   
sub_129810:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #2764800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #3186688
	ldr	x0, [x8, #288]
	adrp	x8, #3121152
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L129924
	mov	x21, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x28, #3125248
L12989c:
	mov	x27, #0
	adrp	x8, #3121152
	ldr	x22, [x8, #1280]  // sel window
	ldr	x23, [x28, #848]
L1298ac:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1298c4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1298c4:
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cbz	x25, L1298f8
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
L1298f8:
	add	x27, x27, #1
	cmp	x27, x21
	b.lo	L1298ac
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L12989c
L129924:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2764800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L129964
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L129964:
	bl	imp___stack_chk_fail

// @function 129968   
sub_129968:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2764800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3121152
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3117056
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L129ad0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x8, #3117056
	adrp	x9, #3121152
	adrp	x21, #2932736  // str "TabBarButton"
	add	x21, x21, #3840
	adrp	x22, #2936832  // str "PlusButton"
	add	x22, x22, #1088
	str	x20, [sp, #8]
L129a00:
	mov	x28, #0
	ldr	x23, [x8, #2928]
	ldr	x24, [x9, #616]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L129a14:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L129a2c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L129a2c:
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L129ac0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L129ac0
	mov	x0, x25
	bl	sub_129968
	tbnz	w0, #0, L129ac0
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x20, x28
	b.ne	L129a14
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x19
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w23, #0
	adrp	x8, #3117056
	adrp	x9, #3121152
	cbnz	x0, L129a00
	b	L129ad4
L129ac0:
	mov	x0, x26
	bl	imp_objc_release
	mov	w23, #1
	b	L129ad4
L129ad0:
	mov	w23, #0
L129ad4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2764800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L129b18
	mov	x0, x23
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L129b18:
	bl	imp___stack_chk_fail

// @function 129b1c   
sub_129b1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x20, [x8, #1840]  // sel tabBar
	adrp	x8, #3117056
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L129b74
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L129b78
	mov	x0, x20
	bl	sub_129bb4
	b	L129b78
L129b74:
	mov	x20, #0
L129b78:
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2764800
	ldr	x1, [x1, #808]
	adrp	x2, #2842624
	add	x2, x2, #104
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 129bb4   
sub_129bb4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3162112
	ldr	x1, [x8, #2800]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L129cb8
	adrp	x21, #3162112
	ldr	x1, [x21, #2816]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L129cb8
	ldr	x20, [x21, #2816]
	adrp	x8, #3141632
	ldr	x0, [x8, #2576]
	adrp	x8, #3117056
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
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2764800
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1273856
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #176
	nop
	adrp	x9, #2764800
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, sp, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #2764800
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L129cb8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 129cd4   
sub_129cd4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x0, #3186688
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3133440
	ldr	x1, [x8, #1536]  // sel sync:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 129d20   
sub_129d20:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L129d68
	adrp	x8, #3162112
	ldr	x1, [x8, #2816]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #3133440
	ldr	x1, [x8, #1536]  // sel sync:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
L129d68:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 129d78   
sub_129d78:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #3186688
	ldr	x2, [x23, #384]
	cbz	x2, L129da8
	cbnz	x19, L129dc0
	b	L129e44
L129da8:
	adrp	x0, #2936832  // str "TTKTabBar"
	add	x0, x0, #1280
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x23, #384]
	cbz	x19, L129e44
L129dc0:
	mov	w24, #0
	adrp	x8, #3117056
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #3121152
	ldr	x21, [x8, #1408]  // sel superview
	cbz	x2, L129de8
L129dd8:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L129e2c
L129de8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, #0
	cbz	x22, L129e3c
	cmp	w24, #4
	b.hi	L129e3c
	add	w24, w24, #1
	ldr	x2, [x23, #384]
	mov	x19, x22
	cbnz	x2, L129dd8
	b	L129de8
L129e2c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	mov	x19, x0
L129e3c:
	mov	x0, x22
	bl	imp_objc_release
L129e44:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 129e5c   
sub_129e5c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_129f08
L129e78:
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2764800
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1273856
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #1472
	nop
	adrp	x9, #2764800
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	sub	x1, x29, #24
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #2764800
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L129e78

// @function 129f08   
sub_129f08:
	sub	sp, sp, #416
	stp	d13, d12, [sp, #272]
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	adrp	x8, #2764800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x21, [x8, #1408]  // sel superview
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x0, #3186688
	add	x0, x0, #88
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L129fb4
	adrp	x8, #3121152
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L129fc0
	mov	x0, x22
	bl	imp_objc_release
	b	L129fec
L129fb4:
	mov	x0, x22
	bl	imp_objc_release
	b	L12a168
L129fc0:
	adrp	x8, #3121152
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1273856
	ldr	d0, [x8, #1856]
	fcmp	d8, d0
	b.pl	L129ff4
L129fec:
	mov	x22, #0
	b	L12a168
L129ff4:
	str	x21, [sp, #40]
	stp	x28, x19, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3117056
	ldr	x1, [x8, #1304]  // sel subviews
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3112960
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #56]
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12a138
	ldr	x8, [sp, #80]
	ldr	x19, [x8]
	adrp	x8, #3112960
	adrp	x9, #3112960
	adrp	x10, #3129344
	adrp	x27, #3141632
L12a060:
	mov	x24, #0
	ldr	x25, [x8, #2928]
	ldr	x26, [x9, #2936]
	ldr	x8, [x10, #1512]
	str	x8, [sp, #48]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L12a07c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L12a094
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
L12a094:
	ldr	x8, [sp, #72]
	ldr	x28, [x8, x24, lsl #3]
	ldr	x0, [x27, #112]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L12a104
	mov	x0, x28
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_11dc78
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_113314
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x20, #2
	b.eq	L12a148
L12a104:
	add	x24, x24, #1
	cmp	x23, x24
	b.ne	L12a07c
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #56]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3112960
	adrp	x9, #3112960
	adrp	x10, #3129344
	cbnz	x0, L12a060
L12a138:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x22, #0
	b	L12a15c
L12a148:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_release
L12a15c:
	ldp	x28, x19, [sp, #16]
	ldr	x21, [sp, #40]
	ldr	x20, [sp, #8]
L12a168:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x1, #2932736  // str "bubbleSmallTriangleView"
	add	x1, x1, #1312
	mov	x0, x19
	bl	sub_126544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x22, L12a3f4
	cbz	x28, L12a3f4
	adrp	x27, #3182592
	ldrb	w8, [x27, #392]
	cbnz	w8, L12a3f4
	adrp	x8, #3137536
	ldr	x0, [x8, #2744]
	adrp	x8, #3112960
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L12a3f4
	adrp	x8, #3117056
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L12a3f4
	adrp	x8, #3112960
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d12, #8.00000000
	fcmp	d2, d12
	b.mi	L12a3f4
	mov	v8.16b, v2.16b
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3121152
	ldr	x25, [x8, #56]  // sel center
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3117056
	str	x21, [sp, #40]
	ldr	x26, [x8, #1480]
	mov	x0, x20
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3112960
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3125248
	ldr	x1, [x8, #3792]  // sel position
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3129344
	ldr	x1, [x8, #1848]  // sel anchorPoint
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	fmul	d0, d8, d11
	fsub	d10, d10, d0
	fadd	d9, d9, d10
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fmov	d1, xzr
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	fabd	d1, d0, d9
	fmov	d11, #0.50000000
	fcmp	d1, d11
	b.mi	L12a3f4
	fsub	d0, d0, d9
	fadd	d13, d10, d0
	fmax	d9, d13, d12
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d0, d2, d0
	fsub	d0, d0, d8
	fmaxnm	d0, d0, d12
	fcmp	d9, d0
	fcsel	d12, d9, d0, mi
	mov	w8, #1
	strb	w8, [x27, #392]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fsub	d1, d12, d10
	fadd	d9, d0, d1
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3117056
	ldr	x26, [x8, #200]  // sel setCenter:
	mov	x0, x19
	mov	x1, x26
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	fabd	d0, d13, d12
	fcmp	d0, d11
	b.lt	L12a3f0
	fsub	d9, d13, d12
	fmul	d0, d8, d11
	fmov	d1, #18.00000000
	fmin	d10, d0, d1
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	fadd	d0, d9, d0
	fcmp	d0, d10
	fcsel	d9, d10, d0, mi
	mov	x0, x23
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	fsub	d10, d2, d10
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d9, d10
	fcsel	d0, d9, d10, mi
	mov	x0, x23
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
L12a3f0:
	strb	wzr, [x27, #392]
L12a3f4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2760704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12a458
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	ldp	d13, d12, [sp, #272]
	add	sp, sp, #416
	ret
L12a458:
	bl	imp___stack_chk_fail

// @function 12a45c   
sub_12a45c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L12a4a0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_129f08
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L12a4a0:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12a4bc   
sub_12a4bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 12a4f0   
sub_12a4f0:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #2760704
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #2416]  // sel isViewLoaded
	bl	imp_objc_msgSend
	cbz	w0, L12a6d4
	adrp	x8, #3112960
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3117056
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L12a6d4
	adrp	x8, #3158016
	ldr	x1, [x8, #2832]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3158016
	ldr	x1, [x8, #2840]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #3117056
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3112960
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12a698
	mov	x24, x0
	ldr	x8, [sp, #112]
	ldr	x26, [x8]
	adrp	x27, #3112960
	adrp	x8, #2760704
	ldr	x8, [x8, #144]
	ldr	q1, [x8]
	ldr	q0, [x8, #16]
	stp	q0, q1, [sp, #16]
	ldr	q0, [x8, #32]
	str	q0, [sp]
L12a624:
	mov	x28, #0
	ldr	x25, [x27, #3712]
L12a62c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L12a644
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L12a644:
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x28, lsl #3]
	ldr	q1, [sp, #32]
	ldr	q0, [sp, #16]
	stp	q1, q0, [sp, #48]
	ldr	q0, [sp]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L12a62c
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L12a624
L12a698:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3117056
	ldr	x1, [x8, #376]  // sel removeAllObjects
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3112960
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L12a6d4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2760704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12a714
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L12a714:
	bl	imp___stack_chk_fail

// @function 12b004   
sub_12b004:
	stp	d13, d12, [sp, #-128]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1168
	mov	v8.16b, v0.16b
	mov	x19, x0
	mov	x20, #0
	adrp	x8, #2756608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	fmov	d9, xzr
	adrp	x8, #1265664
	ldr	d10, [x8, #3392]
	mov	x21, #4639270566145032192
	nop
	ldr	d11, [x8, #1704]
	add	x22, sp, #8
L12b064:
	scvtf	d0, w20
	fmul	d0, d0, d10
	fmov	d1, x21
	fdiv	d0, d0, d1
	fadd	d0, d0, d11
	blr	x19
	str	d0, [x22, x20, lsl #3]
	fcmp	d9, d0
	fcsel	d9, d0, d9, mi
	add	x20, x20, #1
	cmp	x20, #144
	b.ne	L12b064
	adrp	x8, #3133440
	ldr	x0, [x8, #3200]
	adrp	x8, #3112960
	ldr	x1, [x8, #2232]  // sel bezierPath
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x20, #0
	adrp	x8, #3112960
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	nop
	ldr	x22, [x8, #2240]
	mov	x23, #4639270566145032192
	add	x24, sp, #8
L12b0d0:
	scvtf	d0, w20
	fmul	d0, d0, d10
	fmov	d1, x23
	fdiv	d0, d0, d1
	fadd	d0, d0, d11
	ldr	d1, [x24, x20, lsl #3]
	fmul	d1, d1, d8
	fdiv	d12, d1, d9
	bl	imp___sincos_stret
	fmul	d2, d1, d12
	fmul	d1, d0, d12
	cmp	x20, #0
	csel	x1, x22, x21, eq
	mov	x0, x19
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, #144
	b.ne	L12b0d0
	adrp	x8, #3117056
	ldr	x1, [x8, #88]  // sel closePath
	mov	x0, x19
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-120]
	adrp	x9, #2756608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12b170
	mov	x0, x19
	add	sp, sp, #1168
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #128
	b	imp_objc_autoreleaseReturnValue
L12b170:
	bl	imp___stack_chk_fail

// @function 12b174   
sub_12b174:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	fmov	d1, #5.00000000
	fmul	d0, d0, d1
	bl	imp_cos
	adrp	x8, #1560576
	ldr	d1, [x8, #2616]
	fmul	d0, d0, d1
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	ldp	x29, x30, [sp], #16
	ret

// @function 12c87c   
sub_12c87c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp___sincos_stret
	adrp	x8, #1261568
	ldr	d2, [x8, #1904]
	fmul	d1, d1, d2
	fmul	d1, d1, d1
	fmul	d0, d0, d0
	fadd	d0, d0, d1
	fsqrt	d0, d0
	fdiv	d0, d2, d0
	ldp	x29, x30, [sp], #16
	ret

// @function 12c8b0   
sub_12c8b0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	fmov	d1, #8.00000000
	fmul	d0, d0, d1
	bl	imp_cos
	adrp	x8, #1261568
	ldr	d1, [x8, #3056]
	fmul	d0, d0, d1
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	ldp	x29, x30, [sp], #16
	ret

// @function 12c8e0   
sub_12c8e0:
	stp	d11, d10, [sp, #-48]!
	stp	d9, d8, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp___sincos_stret
	mov	v8.16b, v0.16b
	fabs	d0, d1
	fmov	d9, #4.00000000
	mov	v1.16b, v9.16b
	bl	imp_pow
	mov	v10.16b, v0.16b
	fabs	d0, d8
	mov	v1.16b, v9.16b
	bl	imp_pow
	fadd	d0, d10, d0
	fmov	d1, #0.25000000
	bl	imp_pow
	fmov	d1, #1.00000000
	fdiv	d0, d1, d0
	ldp	x29, x30, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #48
	ret

// @function 12c93c   
sub_12c93c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	fmov	d1, #9.00000000
	fmul	d0, d0, d1
	bl	imp_cos
	adrp	x8, #1261568
	ldr	d1, [x8, #2968]
	fmul	d0, d0, d1
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	ldp	x29, x30, [sp], #16
	ret

// @function 12cae8   
sub_12cae8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L12cb10
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L12cb10:
	adrp	x0, #2572288
	add	x0, x0, #1715
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3108864
	ldr	x20, [x8, #1192]  // sel layoutSubviews
	adr	x2, #204
	nop
	adrp	x3, #3174400
	add	x3, x3, #400
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #3121152
	ldr	x21, [x8, #1912]  // sel startLoading
	adr	x2, #292
	nop
	adrp	x3, #3174400
	add	x3, x3, #408
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #3121152
	ldr	x22, [x8, #1920]  // sel stopLoading
	adr	x2, #320
	nop
	adrp	x3, #3174400
	add	x3, x3, #416
	mov	x0, x19
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2572288
	add	x0, x0, #1743
	bl	imp_objc_getClass
	mov	x19, x0
	adr	x2, #376
	nop
	adrp	x3, #3174400
	add	x3, x3, #424
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #420
	nop
	adrp	x3, #3174400
	add	x3, x3, #432
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #456
	nop
	adrp	x3, #3174400
	add	x3, x3, #440
	mov	x0, x19
	mov	x1, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx

// @function 12cbf4   
sub_12cbf4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #400]
	blr	x8
	adrp	x8, #3108864
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2924544  // str "animating"
	add	x2, x2, #1536
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3108864
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x19
	bl	sub_12cdf8
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12cc6c   
sub_12cc6c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #408]
	blr	x8
	mov	x0, x19
	bl	sub_12d390
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12ccac   
sub_12ccac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #416]
	blr	x8
	adrp	x8, #3149824
	ldr	x1, [x8, #2848]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #1872]  // sel stopAnimating
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12cd10   
sub_12cd10:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #424]
	blr	x8
	mov	x0, x19
	mov	w1, #0
	bl	sub_12cdf8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12cd54   
sub_12cd54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #432]
	blr	x8
	mov	x0, x19
	bl	sub_12d390
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12cd94   
sub_12cd94:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #440]
	blr	x8
	adrp	x8, #3149824
	ldr	x1, [x8, #2848]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3121152
	ldr	x1, [x8, #1872]  // sel stopAnimating
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 12cdf8   
sub_12cdf8:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3129344
	ldr	x0, [x8, #2568]
	adrp	x8, #3104768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2846720  // str "feature.loader"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	sub_12cfb4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	tbz	w22, #0, L12cf5c
	adrp	x8, #3108864
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x19
	b.eq	L12ceb4
	adrp	x8, #3104768
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
L12ceb4:
	adrp	x8, #3104768
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d8, d3
	fcsel	d0, d8, d3, mi
	mov	x8, #4631389266797133824
	fmov	d1, x8
	fminnm	d8, d0, d1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmov	d10, #0.50000000
	fmul	d9, d0, d10
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	d0, d3, d8
	fmul	d1, d0, d10
	adrp	x8, #3104768
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x21
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	w1, #1
	mov	x2, x21
	bl	sub_12d058
	cbz	w20, L12cf90
	adrp	x8, #3121152
	ldr	x1, [x8, #1880]  // sel startAnimating
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L12cf90
L12cf5c:
	cbz	x21, L12cf90
	adrp	x8, #3121152
	ldr	x1, [x8, #1872]  // sel stopAnimating
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3108864
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	w1, #0
	mov	x2, x21
	bl	sub_12d058
L12cf90:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_release

// @function 12cfb4   
sub_12cfb4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #3149824
	ldr	x1, [x22, #2848]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	ccmp	w21, #0, #4, eq
	b.eq	L12d03c
	adrp	x8, #3133440
	ldr	x0, [x8, #144]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3100672
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x1, [x22, #2848]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L12d03c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 12d058   
sub_12d058:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	mov	x19, x2
	mov	x22, x1
	adrp	x8, #2748416
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x19, #3145728
	ldr	x1, [x19, #2856]
	mov	x0, x26
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	w22, L12d26c
	cbnz	x27, L12d0fc
	adrp	x8, #3125248
	ldr	x0, [x8, #3640]
	adrp	x8, #3108864
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [x19, #2856]
	mov	x0, x26
	mov	x2, x27
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L12d0fc:
	str	x27, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	adrp	x8, #3100672
	ldr	x22, [x8, #2984]  // sel layer
	str	x26, [sp, #8]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3100672
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x27, x20
	mov	x0, x20
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12d258
	mov	x25, x0
	ldr	x8, [sp, #128]
	ldr	x20, [x8]
L12d184:
	mov	x23, #0
	adrp	x8, #3104768
	ldr	x26, [x8, #1464]  // sel isHidden
	adrp	x8, #3100672
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #32]
	adrp	x8, #3100672
	ldr	x28, [x8, #3936]  // sel addObject:
L12d1a4:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L12d1bc
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L12d1bc:
	ldr	x8, [sp, #120]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [sp, #40]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, x19
	b.eq	L12d224
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w21, #0, L12d22c
	mov	x0, x19
	ldr	x1, [sp, #32]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #24]
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L12d22c
L12d224:
	mov	x0, x24
	bl	imp_objc_release
L12d22c:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L12d1a4
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x27
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L12d184
L12d258:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x26, [sp, #8]
	ldr	x27, [sp, #24]
	b	L12d33c
L12d26c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #3104768
	ldr	x1, [x8, #3800]  // sel allObjects
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3100672
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12d324
	mov	x24, x0
	ldr	x8, [sp, #64]
	ldr	x20, [x8]
	adrp	x21, #3100672
L12d2c4:
	mov	x25, #0
	ldr	x19, [x21, #3160]
L12d2cc:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L12d2e4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L12d2e4:
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x24
	b.lo	L12d2cc
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L12d2c4
L12d324:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3104768
	ldr	x1, [x8, #376]  // sel removeAllObjects
	mov	x0, x27
	bl	imp_objc_msgSend
L12d33c:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2748416
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12d38c
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L12d38c:
	bl	imp___stack_chk_fail

// @function 12d390   
sub_12d390:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x0, [x8, #2568]
	adrp	x8, #3100672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2842624  // str "feature.loader"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L12d3f8
	mov	x0, x19
	mov	w1, #1
	bl	sub_12cdf8
L12d3f8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 12d40c   
sub_12d40c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x20, [x8, #2736]
	adrp	x8, #3100672
	ldr	x21, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3100672
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3100672
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.hs	L12d4a0
	mov	w20, #0
	b	L12d4d4
L12d4a0:
	adrp	x21, #3170304
	add	x21, x21, #448
	mov	x0, x21
	bl	imp_os_unfair_lock_lock
	adrp	x8, #3170304
	ldr	x0, [x8, #456]
	adrp	x8, #3100672
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_os_unfair_lock_unlock
L12d4d4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 12d770   
sub_12d770:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3125248
	ldr	x0, [x8, #2928]
	adrp	x8, #3100672
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3170304
	ldr	x8, [x9, #464]
	str	x0, [x9, #464]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 12dce8   
sub_12dce8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3125248
	ldr	x0, [x8, #2992]
	adrp	x8, #3104768
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L12dd48
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L12dd48:
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3104768
	ldr	x1, [x8, #3144]  // sel refreshShared
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 12e828   
sub_12e828:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x6
	mov	x20, x5
	mov	x0, x4
	mov	x22, x3
	mov	x23, x2
	mov	x24, x1
	adrp	x8, #3125248
	ldr	x25, [x8, #152]
	adrp	x8, #3096576
	ldr	x26, [x8, #3184]  // sel new
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3112960
	ldr	x1, [x8, #1960]  // sel setBid:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3100672
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3112960
	ldr	x1, [x8, #1968]  // sel setDesc:
	mov	x0, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3112960
	ldr	x1, [x8, #1976]  // sel setSymbol:
	mov	x0, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3112960
	ldr	x1, [x8, #1984]  // sel setC1:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #3112960
	ldr	x1, [x8, #1992]  // sel setC2:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x25
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 12f144   
sub_12f144:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #2740224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L12f200
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L12f3cc
	adrp	x8, #3117056
	ldr	x0, [x8, #2584]
	adrp	x8, #3092480
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L12f208
	adrp	x8, #3092480
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L12f468
L12f200:
	mov	x23, #0
	b	L12f480
L12f208:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L12f238
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L12f244
L12f238:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L12f244:
	mov	x25, x0
	cbz	x0, L12f2ac
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L12f3cc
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
L12f288:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L12f3d8
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L12f3d4
	add	x8, x8, #1
	b	L12f288
L12f2ac:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L12f3cc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #3092480
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2838528  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #3117056
	ldr	x0, [x8, #2592]
	adrp	x8, #3092480
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3092480
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L12f3c4
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #3096576
L12f34c:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L12f35c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L12f374
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L12f374:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L12f3f0
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L12f35c
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #3096576
	cbnz	x0, L12f34c
L12f3c4:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L12f3cc:
	mov	x23, #0
	b	L12f470
L12f3d4:
	cbz	x12, L12f3e0
L12f3d8:
	cmp	w11, #35
	b.ne	L12f424
L12f3e0:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L12f464
L12f3f0:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L12f4cc
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L12f4cc
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L12f4d0
L12f424:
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
	b.eq	L12f3cc
	adrp	x8, #3096576
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L12f464:
	mov	x29, x29
L12f468:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L12f470:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L12f480:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2740224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L12f4dc
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L12f4cc:
	mov	x23, #0
L12f4d0:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L12f470
L12f4dc:
	bl	imp___stack_chk_fail
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
	b	L12f508
L12f508:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L12f524
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L12f3cc
L12f524:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 12fe04   
sub_12fe04:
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
	adrp	x8, #3117056
	ldr	x22, [x8, #2584]
	adrp	x8, #3092480
	ldr	x23, [x8, #2928]  // sel class
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3092480
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2740224
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2912256  // str "_deleted"
	add	x2, x2, #2048
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3096576
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x21, #32]
	cbz	w24, L12fee0
	adrp	x8, #3096576
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L12fef4
L12fee0:
	adrp	x8, #3096576
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
L12fef4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
