// @function fd058 CLDPhotoSaver +shared @16@0:8
CLDPhotoSaver_class_shared_fd058:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3362816
	ldr	x8, [x8, #3648]
	cmn	x8, #1
	b.ne	Lfd080
Lfd070:
	adrp	x8, #3362816
	ldr	x0, [x8, #3640]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
Lfd080:
	adrp	x0, #3362816
	add	x0, x0, #3648
	adrp	x1, #3018752
	add	x1, x1, #2408
	bl	imp_dispatch_once
	b	Lfd070

// @function fd0cc CLDPhotoSaver -gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer: B32@0:8@16@24
CLDPhotoSaver_gestureRecognizer_shouldBeRequiredToFailByGestureRecognizer__fd0cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x3
	adrp	x8, #3321856
	ldr	x20, [x8, #3344]
	adrp	x8, #3297280
	ldr	x21, [x8, #2928]  // sel class
	mov	x0, x3
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3297280
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function fd13c CLDPhotoSaver +pressShared: v24@0:8@16
CLDPhotoSaver_class_pressShared__fd13c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x2
	adrp	x8, #3325952
	ldr	x19, [x8, #16]
	adrp	x8, #3297280
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3313664
	ldr	x1, [x8, #880]  // sel press:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function fd1ac CLDPhotoSaver -press: v24@0:8@16
CLDPhotoSaver_press__fd1ac:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #2016
	mov	x20, x0
	adrp	x8, #2945024
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #1400]  // sel state
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	Lfe5b0
	stp	x20, x19, [sp, #88]
	adrp	x8, #3297280
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3321856
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3301376
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3325952
	ldr	x0, [x8, #24]
	adrp	x8, #3313664
	ldr	x1, [x8, #888]  // sel alertControllerWithTitle:message:preferredStyle:
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	xzr, [sp, #488]
	add	x1, sp, #488
	mov	x0, x19
	bl	sub_fe674
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #488]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x26, #3301376
	cbz	x20, Lfd2bc
	stp	x21, x20, [sp, #128]
	b	Lfd374
Lfd2bc:
	ldr	x23, [x26, #1408]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lfd300
	mov	x0, x24
	bl	imp_objc_release
	mov	x23, x22
	b	Lfd330
Lfd300:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, Lfe668
	mov	x22, x23
Lfd330:
	str	x21, [sp, #480]
	add	x1, sp, #480
	mov	x0, x23
	bl	sub_fe674
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	ldr	x0, [sp, #480]
	bl	imp_objc_retain
	str	x0, [sp, #128]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x23, x22
Lfd36c:
	mov	x0, x23
	bl	imp_objc_release
Lfd374:
	mov	x0, x19
	bl	imp_objc_retain
	bl	imp_objc_retain
	adrp	x28, #3297280
	adrp	x25, #3297280
	str	x27, [sp, #184]
	str	x0, [sp, #104]
	cbz	x0, Lfd3e4
	ldr	x20, [x26, #1408]
	mov	x19, x0
Lfd39c:
	mov	x0, x19
	bl	sub_101140
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, Lfd3f0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
	cbnz	x21, Lfd39c
	b	Lfd4ac
Lfd3e4:
	bl	imp_objc_retain
	mov	x23, #0
	b	Lfd554
Lfd3f0:
	adrp	x8, #3297280
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #12
	bl	sub_fea60
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, Lfd49c
	adrp	x8, #3313664
	ldr	x1, [x8, #1000]  // sel scheme
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3100672  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	cbz	w0, Lfd46c
	mov	x0, x20
	bl	imp_objc_release
	b	Lfd48c
Lfd46c:
	adrp	x8, #3313664
	ldr	x1, [x8, #1008]  // sel isFileURL
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, Lfd49c
Lfd48c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x24, x22
	b	Lfddb4
Lfd49c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
Lfd4ac:
	ldr	x0, [sp, #104]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3301376
	ldr	x19, [x8, #3832]  // sel null
	ldr	x20, [x26, #1408]
	adrp	x24, #3321856
Lfd4c8:
	mov	x0, x21
	bl	sub_101140
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lfd514
	ldr	x0, [x24, #3320]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cmp	x22, x23
	b.eq	Lfd514
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	b	Lfd518
Lfd514:
	mov	x23, #0
Lfd518:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x23, Lfd54c
	mov	x21, x22
	cbnz	x22, Lfd4c8
Lfd54c:
	mov	x0, x22
	bl	imp_objc_release
Lfd554:
	adrp	x1, #3108864  // str "stickerData"
	add	x1, x1, #4032
	mov	x0, x23
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #816]
	stp	q0, q0, [sp, #848]
	adrp	x8, #3108864  // str "animatedUrl"
	add	x8, x8, #4064
	stur	x8, [x29, #-248]
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	ldr	x21, [x28, #2768]
	sub	x2, x29, #248
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x25, #2776]
	add	x2, sp, #816
	sub	x3, x29, #240
	str	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfd850
	ldr	x8, [sp, #832]
	adrp	x22, #3112960  // str "highResolutionURL"
	add	x22, x22, #0
	adrp	x24, #3112960  // str "midResolutionURL"
	add	x24, x24, #32
	adrp	x26, #3112960  // str "lowResolutionURL"
	add	x26, x26, #64
	ldr	x9, [x8]
	stp	x20, x23, [sp, #152]
	str	x21, [sp, #112]
	str	x19, [sp, #144]
	str	x9, [sp, #80]
Lfd5fc:
	mov	x10, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #72]
Lfd60c:
	ldr	x8, [sp, #832]
	ldr	x8, [x8]
	cmp	x8, x9
	b.eq	Lfd62c
	mov	x0, x19
	mov	x23, x10
	bl	imp_objc_enumerationMutation
	mov	x10, x23
Lfd62c:
	ldr	x8, [sp, #824]
	str	x10, [sp, #120]
	ldr	x1, [x8, x10, lsl #3]
	mov	x0, x20
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #752]
	stp	q0, q0, [sp, #784]
	str	x22, [sp, #1712]
	str	x24, [sp, #1720]
	str	x26, [sp, #1728]
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	add	x2, sp, #1712
	mov	x1, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #752
	add	x3, sp, #1736
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfd7e0
	ldr	x8, [sp, #768]
	ldr	x25, [x8]
	str	x23, [sp, #176]
Lfd6ac:
	mov	x24, #0
	adrp	x8, #3297280
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	nop
	ldr	x22, [x8, #3560]
	nop
	ldr	x27, [x8, #2944]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
Lfd6d8:
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	Lfd6f0
	mov	x0, x26
	bl	imp_objc_enumerationMutation
Lfd6f0:
	ldr	x8, [sp, #760]
	ldr	x1, [x8, x24, lsl #3]
	mov	x0, x23
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x1, #3100672  // str "originURLList"
	add	x1, x1, #1728
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, Lfd76c
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	Lfd770
Lfd76c:
	mov	x23, #0
Lfd770:
	adrp	x8, #3321856
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, Lfd7a4
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, Lfdd3c
Lfd7a4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x19, x24
	ldr	x23, [sp, #176]
	b.ne	Lfd6d8
	add	x2, sp, #752
	add	x3, sp, #1736
	mov	x0, x26
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lfd6ac
Lfd7e0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldp	x21, x10, [sp, #112]
	add	x10, x10, #1
	ldp	x8, x9, [sp, #72]
	cmp	x10, x8
	ldr	x27, [sp, #184]
	adrp	x25, #3297280
	adrp	x28, #3297280
	ldp	x20, x23, [sp, #152]
	ldr	x19, [sp, #144]
	adrp	x22, #3112960  // str "highResolutionURL"
	add	x22, x22, #0
	adrp	x24, #3112960  // str "midResolutionURL"
	add	x24, x24, #32
	adrp	x26, #3112960  // str "lowResolutionURL"
	add	x26, x26, #64
	b.ne	Lfd60c
	add	x2, sp, #816
	sub	x3, x29, #240
	mov	x0, x19
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x9, [sp, #80]
	cbnz	x0, Lfd5fc
Lfd850:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #3112960  // str "imageList"
	add	x1, x1, #96
	mov	x0, x23
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	adrp	x8, #3297280
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3297280
	ldr	x19, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, Lfe5f4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #688]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #688
	add	x3, sp, #1584
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x22, [sp, #176]
	cbz	x0, Lfe660
	adrp	x22, #3112960  // str "originUrl"
	add	x22, x22, #128
	ldr	x8, [sp, #704]
	adrp	x11, #3112960  // str "cropUrl"
	add	x11, x11, #160
	ldr	x9, [x8]
	stp	x20, x23, [sp, #152]
	str	x21, [sp, #112]
	str	x9, [sp, #32]
Lfd900:
	mov	x24, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #24]
Lfd910:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x9
	b.eq	Lfd938
	ldr	x0, [sp, #176]
	mov	x22, x11
	bl	imp_objc_enumerationMutation
	mov	x11, x22
	adrp	x22, #3112960  // str "originUrl"
	add	x22, x22, #128
Lfd938:
	ldr	x8, [sp, #696]
	str	x24, [sp, #56]
	ldr	x8, [x8, x24, lsl #3]
	str	x8, [sp, #120]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #656]
	str	x22, [sp, #1440]
	str	x11, [sp, #1448]
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	add	x2, sp, #1440
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #624
	add	x3, sp, #1456
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfdce8
	ldr	x8, [sp, #640]
	ldr	x9, [x8]
	str	x24, [sp, #72]
	str	x9, [sp, #48]
Lfd9a8:
	mov	x10, #0
	adrp	x8, #3297280
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #80]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #40]
Lfd9c4:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	cmp	x8, x9
	b.eq	Lfd9e4
	mov	x0, x24
	mov	x20, x10
	bl	imp_objc_enumerationMutation
	mov	x10, x20
Lfd9e4:
	ldr	x8, [sp, #632]
	str	x10, [sp, #64]
	ldr	x1, [x8, x10, lsl #3]
	ldr	x0, [sp, #120]
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3321856
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #592]
	adrp	x8, #3100672  // str "originURLList"
	add	x8, x8, #1728
	str	x8, [sp, #1296]
	adrp	x8, #3100672  // str "URLList"
	add	x8, x8, #608
	str	x8, [sp, #1304]
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	add	x2, sp, #1296
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #560
	add	x3, sp, #1312
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lfdb34
	mov	x22, x0
	ldr	x8, [sp, #576]
	ldr	x24, [x8]
Lfda8c:
	mov	x25, #0
	adrp	x8, #3301376
	ldr	x27, [x8, #1504]  // sel addObjectsFromArray:
Lfda98:
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lfdab0
	mov	x0, x21
	bl	imp_objc_enumerationMutation
Lfdab0:
	ldr	x8, [sp, #568]
	ldr	x1, [x8, x25, lsl #3]
	mov	x0, x23
	bl	sub_101284
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, Lfdb00
	mov	x0, x20
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
Lfdb00:
	mov	x0, x28
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	Lfda98
	add	x2, sp, #560
	add	x3, sp, #1312
	mov	x0, x21
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lfda8c
Lfdb34:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #528]
	stp	q0, q0, [sp, #496]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #496
	add	x3, sp, #1168
	str	x0, [sp, #144]
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x27, [sp, #184]
	cbz	x0, Lfdc80
	ldr	x8, [sp, #512]
	ldr	x24, [x8]
Lfdb78:
	mov	x25, #0
	adrp	x8, #3301376
	ldr	x20, [x8, #608]  // sel lowercaseString
	nop
	ldr	x21, [x8, #616]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Lfdb94:
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lfdbac
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
Lfdbac:
	ldr	x8, [sp, #504]
	ldr	x22, [x8, x25, lsl #3]
	adrp	x8, #3321856
	ldr	x0, [x8, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, Lfdc58
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x21
	adrp	x2, #3096576  // str "gif"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfe5fc
	mov	x0, x27
	mov	x1, x21
	adrp	x2, #3092480  // str "webp"
	add	x2, x2, #4064
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfe5fc
	mov	x0, x27
	mov	x1, x21
	adrp	x2, #3112960  // str "anim"
	add	x2, x2, #192
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfe5fc
	mov	x0, x27
	mov	x1, x21
	adrp	x2, #3112960  // str ".mp4"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lfe5fc
	mov	x0, x27
	bl	imp_objc_release
	ldr	x27, [sp, #184]
Lfdc58:
	add	x25, x25, #1
	cmp	x28, x25
	b.ne	Lfdb94
	add	x2, sp, #496
	add	x3, sp, #1168
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Lfdb78
Lfdc80:
	ldr	x20, [sp, #144]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldp	x10, x24, [sp, #64]
	add	x10, x10, #1
	ldp	x8, x9, [sp, #40]
	cmp	x10, x8
	adrp	x25, #3297280
	adrp	x28, #3297280
	ldp	x20, x23, [sp, #152]
	ldr	x21, [sp, #112]
	adrp	x22, #3112960  // str "originUrl"
	add	x22, x22, #128
	b.ne	Lfd9c4
	add	x2, sp, #624
	add	x3, sp, #1456
	mov	x0, x24
	ldr	x1, [sp, #168]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x9, [sp, #48]
	cbnz	x0, Lfd9a8
Lfdce8:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [sp, #56]
	add	x24, x24, #1
	ldp	x8, x9, [sp, #24]
	cmp	x24, x8
	adrp	x11, #3112960  // str "cropUrl"
	add	x11, x11, #160
	b.ne	Lfd910
	add	x2, sp, #688
	add	x3, sp, #1584
	ldp	x1, x0, [sp, #168]
	mov	w4, #16
	mov	x24, x11
	bl	imp_objc_msgSend
	mov	x11, x24
	ldr	x9, [sp, #32]
	cbnz	x0, Lfd900
	mov	x19, #0
	ldr	x22, [sp, #176]
	b	Lfdd8c
Lfdd3c:
	adrp	x8, #3321856
	ldr	x0, [x8, #2792]
	adrp	x8, #3297280
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x27, [sp, #184]
	adrp	x25, #3297280
	adrp	x28, #3297280
	ldp	x20, x23, [sp, #152]
	ldr	x22, [sp, #144]
Lfdd8c:
	ldr	x0, [sp, #176]
	bl	imp_objc_release
Lfdd94:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x24, x19
	mov	x22, x19
Lfddb4:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	adrp	x8, #3321856
	ldr	x19, [x8, #2560]
	adrp	x8, #3297280
	ldr	x20, [x8, #3520]  // sel count
	ldr	x23, [sp, #136]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #416]  // sel lastPathComponent
	str	x22, [sp, #168]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3039232  // str "-"
	add	x8, x8, #4000
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #3297280
	ldr	x1, [x9, #2712]  // sel log:
	stp	x21, x8, [sp]
	adrp	x2, #3108864  // str "sticker press: %lu frames on screen, file %@"
	add	x2, x2, #3232
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x26, #3325952
	adrp	x23, #3313664
	cmp	x0, #2
	b.lo	Lfe0f4
	cbz	x24, Lfdeac
	adrp	x8, #3297280
	ldr	x1, [x8, #2984]  // sel layer
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #12
	bl	sub_fea60
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #904]  // sel isEqual:
	ldr	x2, [sp, #168]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w21, #0, Lfe0f8
Lfdeac:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #416]
	adrp	x21, #3321856
	ldr	x0, [x21, #2576]
	adrp	x8, #3297280
	ldr	x19, [x8, #2728]  // sel numberWithBool:
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #1024]
	ldr	x0, [x21, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #1032]
	adrp	x8, #3321856
	ldr	x0, [x8, #2592]
	ldr	x1, [x28, #2768]
	add	x2, sp, #1024
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x25, #2776]
	add	x2, sp, #416
	add	x3, sp, #1040
	str	x19, [sp, #144]
	mov	x0, x19
	str	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #176]
	cbz	x0, Lfe0dc
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	str	x8, [sp, #160]
	adrp	x8, #1454080
	ldr	d8, [x8, #1600]
Lfdf74:
	mov	x19, #0
	adrp	x8, #3301376
	ldr	x22, [x8, #856]  // sel boolValue
	adrp	x8, #3313664
	ldr	x21, [x8, #896]  // sel actionWithTitle:style:handler:
	nop
	ldr	x20, [x8, #904]
Lfdf90:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	ldr	x9, [sp, #160]
	cmp	x8, x9
	b.eq	Lfdfac
	ldr	x0, [sp, #144]
	bl	imp_objc_enumerationMutation
Lfdfac:
	ldr	x8, [sp, #424]
	ldr	x25, [x8, x19, lsl #3]
	ldr	x27, [x26, #32]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, Lfdfe4
	adrp	x0, #3108864  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043a\u0430\u043a \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	w24, #0
	mov	w28, #1
	str	x0, [sp, #152]
	b	Lfdffc
Lfdfe4:
	adrp	x0, #3108864  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043a\u0430\u043a GIF"
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	w28, #0
	mov	w24, #1
	mov	x23, x0
Lfdffc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #360]
	str	d8, [sp, #368]
	adr	x9, #3220
	nop
	adrp	x8, #3014656
	add	x8, x8, #2440
	stp	x9, x8, [sp, #376]
	ldr	x0, [sp, #136]
	bl	imp_objc_retain
	str	x0, [sp, #392]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	stp	x0, x25, [sp, #400]
	add	x4, sp, #360
	mov	x0, x27
	mov	x1, x21
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x27, [sp, #184]
	mov	x0, x27
	mov	x1, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w24, Lfe08c
	mov	x0, x23
	bl	imp_objc_release
Lfe08c:
	cbz	w28, Lfe098
	ldr	x0, [sp, #152]
	bl	imp_objc_release
Lfe098:
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #176]
	cmp	x19, x8
	adrp	x26, #3321856
	b.lo	Lfdf90
	add	x2, sp, #416
	add	x3, sp, #1040
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #176]
	cbnz	x0, Lfdf74
Lfe0dc:
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x24, #0
	ldr	x0, [sp, #168]
	adrp	x23, #3309568
	b	Lfe32c
Lfe0f4:
	cbz	x24, Lfe330
Lfe0f8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	adrp	x21, #3317760
	ldr	x0, [x21, #2576]
	adrp	x8, #3293184
	ldr	x19, [x8, #2728]  // sel numberWithBool:
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #880]
	ldr	x0, [x21, #2576]
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #888]
	adrp	x8, #3317760
	ldr	x0, [x8, #2592]
	ldr	x1, [x28, #2768]
	add	x2, sp, #880
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x25, #2776]
	add	x2, sp, #288
	add	x3, sp, #896
	mov	x0, x19
	str	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #176]
	cbz	x0, Lfe328
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	str	x8, [sp, #160]
	adrp	x8, #1449984
	ldr	d8, [x8, #1600]
	str	x19, [sp, #120]
Lfe1c0:
	mov	x24, #0
	adrp	x8, #3297280
	ldr	x21, [x8, #856]  // sel boolValue
	adrp	x8, #3309568
	ldr	x23, [x8, #896]  // sel actionWithTitle:style:handler:
	nop
	ldr	x27, [x8, #904]
Lfe1dc:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	ldr	x9, [sp, #160]
	cmp	x8, x9
	b.eq	Lfe1f8
	ldr	x0, [sp, #120]
	bl	imp_objc_enumerationMutation
Lfe1f8:
	ldr	x8, [sp, #296]
	ldr	x28, [x8, x24, lsl #3]
	ldr	x25, [x26, #32]
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, Lfe230
	adrp	x0, #3104768  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043a\u0430\u043a \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	w22, #0
	mov	w26, #1
	str	x0, [sp, #152]
	b	Lfe248
Lfe230:
	adrp	x0, #3104768  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043a\u0430\u043a GIF"
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	w26, #0
	mov	w22, #1
	str	x0, [sp, #144]
Lfe248:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #240]
	str	d8, [sp, #248]
	adr	x9, #2884
	nop
	adrp	x8, #3014656
	add	x8, x8, #2488
	stp	x9, x8, [sp, #256]
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	mov	x20, x0
	stp	x0, x28, [sp, #272]
	add	x4, sp, #240
	mov	x0, x25
	mov	x1, x23
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #184]
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, Lfe2cc
	ldr	x0, [sp, #144]
	bl	imp_objc_release
Lfe2cc:
	cbz	w26, Lfe2d8
	ldr	x0, [sp, #152]
	bl	imp_objc_release
Lfe2d8:
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	add	x24, x24, #1
	ldr	x8, [sp, #176]
	cmp	x24, x8
	adrp	x26, #3321856
	b.lo	Lfe1dc
	add	x2, sp, #288
	add	x3, sp, #896
	ldp	x1, x19, [sp, #112]
	mov	x0, x19
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #176]
	cbnz	x0, Lfe1c0
	mov	x0, x19
	ldr	x27, [sp, #184]
	adrp	x23, #3309568
	mov	x24, x20
	b	Lfe32c
Lfe328:
	mov	x0, x19
Lfe32c:
	bl	imp_objc_release
Lfe330:
	adrp	x8, #3317760
	ldr	x0, [x8, #2648]
	adrp	x8, #3293184
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3293184
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x22, [sp, #104]
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, Lfe414
	ldr	x20, [x26, #32]
	adrp	x0, #3104768  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0444\u043e\u0442\u043e"
	add	x0, x0, #3424
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #192]
	adrp	x8, #1449984
	ldr	d0, [x8, #1600]
	adr	x8, #2816
	nop
	str	d0, [sp, #200]
	adrp	x9, #3014656
	add	x9, x9, #2488
	stp	x8, x9, [sp, #208]
	ldr	x8, [sp, #88]
	str	x8, [sp, #224]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #232]
	adrp	x8, #3309568
	ldr	x19, [x8, #896]  // sel actionWithTitle:style:handler:
	add	x4, sp, #192
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x23, #904]
	mov	x0, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	b	Lfe41c
Lfe414:
	adrp	x8, #3309568
	ldr	x19, [x8, #896]  // sel actionWithTitle:style:handler:
Lfe41c:
	ldr	x20, [x26, #32]
	adrp	x0, #3047424  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x23, #904]
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3301376
	ldr	x1, [x8, #2448]  // sel popoverPresentationController
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2472]  // sel setSourceView:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3297280
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3297280
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x22, #3293184
	ldr	x21, [x22, #3816]  // sel presentedViewController
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lfe560
	ldr	x20, [x22, #3816]
Lfe518:
	mov	x22, x19
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x21, x20
	cbnz	x22, Lfe518
Lfe560:
	adrp	x8, #3293184
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x27
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x19, [sp, #96]
Lfe5b0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2940928
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lfe670
	add	sp, sp, #2016
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
Lfe5f4:
	mov	x19, #0
	b	Lfdd94
Lfe5fc:
	adrp	x8, #3317760
	ldr	x0, [x8, #2792]
	adrp	x8, #3293184
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	ldr	x20, [sp, #144]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldp	x22, x27, [sp, #176]
	adrp	x25, #3293184
	adrp	x28, #3293184
	ldp	x20, x23, [sp, #152]
	b	Lfdd8c
Lfe660:
	mov	x19, #0
	b	Lfdd8c
Lfe668:
	stp	x21, xzr, [sp, #128]
	b	Lfd36c
Lfe670:
	bl	imp___stack_chk_fail

// @function feea4 CLDPhotoSaver -saveImage: v24@0:8@16
CLDPhotoSaver_saveImage__feea4:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, Lfef28
	adrp	x8, #3317760
	ldr	x20, [x8, #3968]
	adrp	x8, #2940928
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1449984
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #104
	nop
	adrp	x9, #3006464
	add	x9, x9, #3984
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3305472
	ldr	x1, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	add	x3, sp, #8
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	b	Lfef34
Lfef28:
	adrp	x0, #3104768  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0444\u043e\u0442\u043e"
	add	x0, x0, #3456
	bl	sub_fc7b8
Lfef34:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function ff0f4 CLDPhotoSaver -saveFrom: v24@0:8@16
CLDPhotoSaver_saveFrom__ff0f4:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x0
	adrp	x8, #2936832
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2748416
	add	x0, x0, #1746
	bl	imp_sel_registerName
	adrp	x26, #3313664
	adrp	x27, #3289088
	adrp	x25, #3289088
	cbz	x19, Lff22c
	mov	x22, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, Lff22c
	mov	x0, x19
	bl	imp_object_getClass
	mov	x1, x22
	bl	imp_class_getInstanceMethod
	mov	x21, x0
	cbz	x0, Lff230
	mov	x0, x21
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	Lff22c
	stp	xzr, xzr, [sp, #56]
	add	x1, sp, #56
	mov	x0, x21
	mov	w2, #16
	bl	imp_method_getReturnType
	mov	x21, #0
	ldrb	w8, [sp, #56]
	cmp	w8, #64
	b.ne	Lff230
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x0, Lff230
	tbnz	x21, #63, Lff1e0
	mov	x0, x21
	bl	imp_malloc_zone_from_ptr
	cbz	x0, Lff22c
Lff1e0:
	ldr	x22, [x26, #2792]
	ldr	x23, [x27, #2928]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x25, #2936]
	mov	x0, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x24, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	b	Lff230
Lff22c:
	mov	x21, #0
Lff230:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3289088
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x26, #2792]
	ldr	x1, [x27, #2928]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x25, #2936]
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, Lff31c
	adrp	x8, #3313664
	ldr	x0, [x8, #2800]
	adrp	x8, #3289088
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2936832
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1445888
	ldr	d0, [x8, #1600]
	adr	x8, #220
	nop
	str	d0, [sp, #16]
	adrp	x9, #3010560
	add	x9, x9, #2680
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3289088
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #8
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3289088
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	b	Lff330
Lff31c:
	adrp	x8, #3305472
	ldr	x1, [x8, #920]  // sel saveImage:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
Lff330:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #2936832
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lff380
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
Lff380:
	bl	imp___stack_chk_fail

// @function ff53c CLDPhotoSaver -saveData:fallback: v32@0:8@16@24
CLDPhotoSaver_saveData_fallback__ff53c:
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
	adrp	x8, #3313664
	ldr	x19, [x8, #3968]
	adrp	x8, #2936832
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1445888
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #128
	nop
	adrp	x9, #3010560
	add	x9, x9, #2808
	stp	x8, x9, [sp, #24]
	stp	x21, x20, [sp, #40]
	str	x0, [sp, #56]
	adrp	x8, #3301376
	ldr	x20, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
