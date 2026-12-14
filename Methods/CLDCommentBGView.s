// @function 1674d4 CLDCommentBGView -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDCommentBGView_initWithFrame__1674d4:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2891776
	ldr	x8, [x8, #1520]
	stp	x0, x8, [sp]
	adrp	x8, #2863104
	ldr	x20, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	mov	x1, x20
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1676dc
	adrp	x8, #2867200
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2863104
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2887680
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #2863104
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2863104
	ldr	x23, [x8, #3592]  // sel image
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2863104
	ldr	x22, [x8, #3024]  // sel setAutoresizingMask:
	mov	x1, x22
	mov	w2, #18
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2863104
	ldr	x23, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2887680
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x24, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3440]  // sel setVeil:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x20, [x8, #3448]  // sel veil
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	mov	w2, #18
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1676dc:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 1676f8 CLDCommentBGView -layoutSubviews v16@0:8
CLDCommentBGView_layoutSubviews_1676f8:
	sub	sp, sp, #112
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2891776
	ldr	x8, [x8, #1520]
	stp	x0, x8, [sp]
	adrp	x8, #2867200
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2863104
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #2879488
	ldr	x1, [x8, #3456]  // sel playerLayer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2871296
	ldr	x1, [x8, #560]  // sel traitCollection
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #568]  // sel userInterfaceStyle
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2887680
	ldr	x0, [x8, #2696]
	adrp	x8, #2867200
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	cmp	x21, #2
	b.ne	L167800
	fmov	d1, #0.50000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w23, #0
	mov	w22, #1
	b	L16781c
L167800:
	nop
	ldr	d1, #1019476
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w22, #0
	mov	w23, #1
L16781c:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3448]  // sel veil
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L167868
	mov	x0, x20
	bl	imp_objc_release
L167868:
	cbz	w22, L167874
	mov	x0, x20
	bl	imp_objc_release
L167874:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #112
	ret

// @function 167894 CLDCommentBGView -loadURL: v24@0:8@16
CLDCommentBGView_loadURL__167894:
	sub	sp, sp, #240
	stp	d11, d10, [sp, #112]
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x0
	adrp	x8, #2510848
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #104]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3464]  // sel loaded
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2867200
	ldr	x21, [x8, #416]  // sel lastPathComponent
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w24, #0, L167f4c
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3472]  // sel setLoaded:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x22, [x8, #1016]  // sel player
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3376]  // sel pause
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x23, [x8, #3456]  // sel playerLayer
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x28, [x8, #3480]  // sel setPlayer:
	mov	x0, x20
	mov	x1, x28
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2879488
	ldr	x27, [x8, #3488]  // sel setLooper:
	mov	x0, x20
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2879488
	ldr	x26, [x8, #3496]  // sel setPlayerLayer:
	mov	x0, x20
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2863104
	ldr	x24, [x8, #3592]  // sel image
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2871296
	ldr	x1, [x8, #2504]  // sel pathExtension
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2662400  // str "mp4"
	add	x8, x8, #1344
	adrp	x9, #2662400  // str "mov"
	add	x9, x9, #1376
	adrp	x10, #2662400  // str "m4v"
	add	x10, x10, #1408
	stp	x8, x9, [sp, #80]
	str	x10, [sp, #96]
	adrp	x8, #2887680
	ldr	x0, [x8, #2592]
	adrp	x8, #2863104
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3928]  // sel containsObject:
	str	x21, [sp, #8]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w21, L167e00
	adrp	x8, #2891776
	ldr	x0, [x8, #248]
	adrp	x8, #2879488
	ldr	x1, [x8, #3504]  // sel playerItemWithURL:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2891776
	ldr	x0, [x8, #256]
	adrp	x8, #2510848
	ldr	x8, [x8, #776]
	ldr	x2, [x8]
	adrp	x8, #2879488
	ldr	x1, [x8, #3512]  // sel queuePlayerWithItems:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3520]  // sel setMuted:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3528]  // sel setPreventsDisplaySleepDuringVideoPlayback:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2891776
	ldr	x21, [x8, #264]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3536]  // sel playerLooperWithPlayer:templateItem:
	mov	x0, x21
	mov	x2, x28
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2891776
	ldr	x21, [x8, #48]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3544]  // sel playerLayerWithPlayer:
	mov	x0, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2510848
	ldr	x8, [x8, #32]
	ldr	x21, [x8]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3552]  // sel setVideoGravity:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2863104
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2863104
	ldr	x21, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #3376]  // sel insertSublayer:above:
	mov	x0, x26
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #3400]  // sel play
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L167f44
L167e00:
	adrp	x24, #2887680
	ldr	x0, [x24, #3368]
	adrp	x8, #2867200
	ldr	x21, [x8, #3960]  // sel mainScreen
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2863104
	ldr	x23, [x8, #3008]  // sel bounds
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #3368]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	mov	x0, x22
	bl	imp_objc_release
	fcmp	d8, d9
	fcsel	d8, d9, d8, mi
	ldr	x0, [x24, #3368]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	fmul	d8, d8, d0
	mov	x0, x21
	bl	imp_objc_release
	add	x0, sp, #72
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	w0, #25
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2510848
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #1017704
	str	d0, [sp, #24]
	adr	x8, #184
	nop
	adrp	x9, #2580480
	add	x9, x9, #944
	stp	x8, x9, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #48]
	str	d8, [sp, #64]
	add	x8, sp, #16
	add	x21, x8, #40
	add	x1, sp, #72
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #16
	mov	x0, x20
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
L167f44:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L167f4c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #104]
	adrp	x9, #2510848
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L167f94
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	ldp	d11, d10, [sp, #112]
	add	sp, sp, #240
	ret
L167f94:
	bl	imp___stack_chk_fail

// @function 168528 CLDCommentBGView -didMoveToWindow v16@0:8
CLDCommentBGView_didMoveToWindow_168528:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2887680
	ldr	x8, [x8, #1520]
	stp	x0, x8, [sp]
	adrp	x8, #2863104
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2863104
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	adrp	x8, #2875392
	ldr	x1, [x8, #1016]  // sel player
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2875392
	add	x8, x8, #3376
	adrp	x9, #2867200
	add	x9, x9, #3400
	cmp	x20, #0
	csel	x8, x8, x9, eq
	ldr	x1, [x8]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 16869c CLDCommentBGView -.cxx_destruct v16@0:8
CLDCommentBGView__cxx_destruct_16869c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2887680
	ldrsw	x8, [x8, #3672]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2887680
	ldrsw	x8, [x8, #3668]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2887680
	ldrsw	x8, [x8, #3664]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2887680
	ldrsw	x8, [x8, #3660]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2887680
	ldrsw	x8, [x8, #3656]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2887680
	ldrsw	x8, [x8, #3652]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
