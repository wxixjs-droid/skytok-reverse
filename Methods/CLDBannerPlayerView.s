// @function 24b17c CLDBannerPlayerView +layerClass #16@0:8
CLDBannerPlayerView_class_layerClass_24b17c:
	adrp	x8, #1957888
	ldr	x0, [x8, #48]
	adrp	x8, #1929216
	ldr	x1, [x8, #2928]  // sel class
	b	imp_objc_msgSend

// @function 24b190 CLDBannerPlayerView -playURL: v24@0:8@16
CLDBannerPlayerView_playURL__24b190:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x20, x0
	adrp	x8, #1576960
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #3656]  // sel url
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x27, #1945600
	tbz	w0, #0, L24b244
	ldr	x1, [x27, #1016]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L24b24c
	adrp	x8, #1929216
	ldr	x1, [x8, #3984]  // sel resume
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L24b63c
L24b244:
	mov	x0, x21
	bl	imp_objc_release
L24b24c:
	adrp	x8, #1929216
	ldr	x1, [x8, #3608]  // sel setUrl:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #1933312
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1814528  // str "/"
	add	x2, x2, #992
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #1953792
	ldr	x0, [x8, #2792]
	cbz	w22, L24b2b8
	adrp	x8, #1941504
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w28, #0
	mov	x26, #0
	adrp	x8, #1953792
	ldr	x23, [x8, #3984]
	b	L24b368
L24b2b8:
	adrp	x8, #1929216
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1953792
	ldr	x23, [x8, #3984]
	adrp	x8, #1822720  // str "AVURLAssetHTTPHeaderFieldsKey"
	add	x8, x8, #2624
	str	x8, [sp, #72]
	adrp	x8, #1732608  // str "User-Agent"
	add	x8, x8, #1408
	str	x8, [sp, #56]
	bl	sub_24b680
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #64]
	adrp	x27, #1953792
	ldr	x0, [x27, #2584]
	adrp	x8, #1929216
	ldr	x26, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	mov	w28, #1
	add	x2, sp, #64
	add	x3, sp, #56
	mov	x1, x26
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #80]
	ldr	x0, [x27, #2584]
	adrp	x27, #1945600
	add	x2, sp, #80
	add	x3, sp, #72
	mov	x1, x26
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L24b368:
	adrp	x8, #1941504
	ldr	x1, [x8, #2896]  // sel URLAssetWithURL:options:
	mov	x0, x23
	mov	x2, x21
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	w28, L24b3a8
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L24b3a8:
	adrp	x8, #1957888
	ldr	x0, [x8, #248]
	adrp	x8, #1949696
	ldr	x1, [x8, #3360]  // sel playerItemWithAsset:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1957888
	ldr	x0, [x8, #256]
	adrp	x8, #1576960
	ldr	x8, [x8, #776]
	ldr	x2, [x8]
	adrp	x8, #1945600
	ldr	x1, [x8, #3512]  // sel queuePlayerWithItems:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1945600
	ldr	x26, [x8, #3480]  // sel setPlayer:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x25, [x27, #1016]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3520]  // sel setMuted:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3528]  // sel setPreventsDisplaySleepDuringVideoPlayback:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #1957888
	ldr	x27, [x8, #264]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3536]  // sel playerLooperWithPlayer:templateItem:
	mov	x0, x27
	mov	x2, x28
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3488]  // sel setLooper:
	mov	x0, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #1929216
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1576960
	ldr	x8, [x8, #32]
	ldr	x2, [x8]
	adrp	x8, #1945600
	ldr	x1, [x8, #3552]  // sel setVideoGravity:
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #1933312
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3400]  // sel play
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x0, sp, #48
	mov	x1, x20
	bl	imp_objc_initWeak
	cmp	w22, #0
	mov	w8, #37760
	movk	w8, #5340, lsl #16
	mov	w9, #61568
	movk	w9, #762, lsl #16
	csel	x1, x9, x8, ne
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #1576960
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #86136
	str	d0, [sp, #16]
	adr	x8, #484
	nop
	adrp	x9, #1576960
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	add	x1, sp, #48
	mov	x0, x22
	bl	imp_objc_copyWeak
	adrp	x1, #1576960
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #48
	bl	imp_objc_destroyWeak
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L24b63c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	adrp	x9, #1576960
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L24b67c
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
L24b67c:
	bl	imp___stack_chk_fail

// @function 24b7ec CLDBannerPlayerView -revealWhenReady: v20@0:8i16
CLDBannerPlayerView_revealWhenReady__24b7ec:
	sub	sp, sp, #176
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x21, x2
	mov	x22, x0
	adrp	x8, #1929216
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #2280]  // sel isReadyForDisplay
	bl	imp_objc_msgSend
	cbz	w0, L24b8bc
	adrp	x8, #1953792
	ldr	x0, [x8, #2744]
	adrp	x8, #1576960
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	nop
	ldr	d0, #85492
	adr	x8, #524
	nop
	adrp	x9, #1576960
	add	x9, x9, #2368
	str	d0, [sp, #80]
	stp	x8, x9, [sp, #88]
	str	x22, [sp, #104]
	adrp	x8, #1933312
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #85640
	add	x2, sp, #72
	bl	imp_objc_msgSend
	adrp	x8, #4186112
	ldr	w9, [x8, #640]
	add	w10, w9, #1
	str	w10, [x8, #640]
	cmp	w9, #2
	b.gt	L24ba3c
	adrp	x8, #1953792
	ldr	x0, [x8, #2560]
	adrp	x8, #1929216
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1822720  // str "profile banner: preview playing"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	b	L24ba3c
L24b8bc:
	adrp	x8, #1945600
	ldr	x1, [x8, #1016]  // sel player
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #1024]  // sel currentItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1941504
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	w21, #100
	b.gt	L24b9a4
	cmp	x0, #2
	b.eq	L24b9a4
	add	x0, sp, #64
	mov	x1, x22
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	w1, #57600
	movk	w1, #1525, lsl #16
	bl	imp_dispatch_time
	mov	x22, x0
	adrp	x8, #1576960
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #85240
	str	d0, [sp, #24]
	adr	x8, #288
	nop
	adrp	x9, #1646592
	add	x9, x9, #3696
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x23, x8, #32
	add	x1, sp, #64
	mov	x0, x23
	bl	imp_objc_copyWeak
	str	w21, [sp, #56]
	adrp	x1, #1576960
	ldr	x1, [x1, #808]
	add	x2, sp, #16
	mov	x0, x22
	bl	imp_dispatch_after
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #64
	bl	imp_objc_destroyWeak
	b	L24ba34
L24b9a4:
	adrp	x8, #4186112
	ldr	w9, [x8, #644]
	add	w10, w9, #1
	str	w10, [x8, #644]
	cmp	w9, #3
	b.gt	L24ba34
	adrp	x8, #1953792
	ldr	x21, [x8, #2560]
	adrp	x8, #1949696
	ldr	x1, [x8, #3952]  // sel error
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1822720  // str "timeout"
	add	x8, x8, #2720
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #1929216
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #1822720  // str "profile banner: preview failed (%@)"
	add	x2, x2, #2688
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L24ba34:
	mov	x0, x20
	bl	imp_objc_release
L24ba3c:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	add	sp, sp, #176
	ret

// @function 24bab0 CLDBannerPlayerView -resume v16@0:8
CLDBannerPlayerView_resume_24bab0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L24bb5c
	adrp	x8, #1953792
	ldr	x0, [x8, #2992]
	adrp	x8, #1933312
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1933312
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, L24bb34
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L24bb34:
	adrp	x8, #1945600
	ldr	x1, [x8, #1016]  // sel player
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1937408
	ldr	x1, [x8, #3400]  // sel play
	bl	imp_objc_msgSend
L24bb5c:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 24bb70 CLDBannerPlayerView -didMoveToWindow v16@0:8
CLDBannerPlayerView_didMoveToWindow_24bb70:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1957888
	ldr	x8, [x8, #1728]
	stp	x0, x8, [sp]
	adrp	x8, #1933312
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #1933312
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L24bbd8
	adrp	x8, #1929216
	ldr	x1, [x8, #3984]  // sel resume
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L24bc08
L24bbd8:
	adrp	x8, #1945600
	ldr	x1, [x8, #1016]  // sel player
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3376]  // sel pause
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L24bc08:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 24bc18 CLDBannerPlayerView -stop v16@0:8
CLDBannerPlayerView_stop_24bc18:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #1016]  // sel player
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1945600
	ldr	x1, [x8, #3376]  // sel pause
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1953792
	ldr	x1, [x8, #2288]  // sel looper
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1953792
	ldr	x1, [x8, #2296]  // sel disableLooping
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1929216
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1945600
	ldr	x21, [x8, #3480]  // sel setPlayer:
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1945600
	ldr	x1, [x8, #3488]  // sel setLooper:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #1933312
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 24bd80 CLDBannerPlayerView -.cxx_destruct v16@0:8
CLDBannerPlayerView__cxx_destruct_24bd80:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #1961984
	ldrsw	x8, [x8, #960]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #1961984
	ldrsw	x8, [x8, #956]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #1961984
	ldrsw	x8, [x8, #952]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #1961984
	ldrsw	x8, [x8, #948]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
