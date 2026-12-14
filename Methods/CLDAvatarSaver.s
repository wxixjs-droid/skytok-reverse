// @function e22ec CLDAvatarSaver +save: v24@0:8@16
CLDAvatarSaver_class_save__e22ec:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #880
	mov	x0, x2
	adrp	x8, #3055616
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3424256
	ldr	x1, [x8, #192]  // sel save:
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, Le26e4
	adrp	x1, #3162112  // str "user"
	add	x1, x1, #1920
	mov	x0, x27
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Le26e4
	str	x27, [sp, #72]
	add	x21, sp, #208
	bl	imp_objc_retain
	str	x0, [sp, #96]
	movi	v0.16b, #0
	stp	q0, q0, [x21, #128]
	adrp	x8, #3215360  // str "avatarLarger"
	add	x8, x8, #2048
	stp	q0, q0, [x21, #160]
	adrp	x9, #3219456  // str "avatar1080x1080"
	add	x9, x9, #320
	adrp	x10, #3219456  // str "avatar720x720"
	add	x10, x10, #352
	str	x8, [sp, #688]
	str	x9, [sp, #696]
	adrp	x8, #3215360  // str "avatarMedium"
	add	x8, x8, #2016
	adrp	x9, #3215360  // str "avatarThumb"
	add	x9, x9, #1984
	str	x10, [sp, #704]
	str	x8, [sp, #712]
	str	x9, [sp, #720]
	adrp	x22, #3432448
	ldr	x0, [x22, #2592]
	adrp	x8, #3407872
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #688
	mov	x1, x23
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3407872
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	sub	x3, x29, #248
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le2744
	ldr	x8, [sp, #352]
	adrp	x27, #3211264  // str "URLList"
	add	x27, x27, #608
	ldr	x9, [x8]
	adrp	x28, #3432448
	stp	x19, x20, [sp, #40]
	str	x23, [sp, #8]
	str	x24, [sp, #64]
	str	x9, [sp, #32]
Le242c:
	mov	x26, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #24]
Le243c:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	cmp	x8, x9
	b.eq	Le2454
	mov	x0, x19
	bl	imp_objc_enumerationMutation
Le2454:
	ldr	x8, [sp, #344]
	ldr	x1, [x8, x26, lsl #3]
	ldr	x0, [sp, #96]
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	movi	v0.16b, #0
	stp	q0, q0, [x21, #64]
	stp	q0, q0, [x21, #96]
	adrp	x8, #3211264  // str "originURLList"
	add	x8, x8, #1728
	str	x8, [sp, #536]
	str	x27, [sp, #544]
	adrp	x8, #3215360  // str "urlList"
	add	x8, x8, #2144
	str	x8, [sp, #552]
	ldr	x0, [x22, #2592]
	add	x2, sp, #536
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #272
	add	x3, sp, #560
	str	x0, [sp, #104]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le269c
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	str	x26, [sp, #16]
Le24e0:
	mov	x19, #0
	adrp	x8, #3407872
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #80]
	ldr	x20, [sp, #112]
Le2504:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	Le2520
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
Le2520:
	cbz	x20, Le2544
	ldr	x8, [sp, #280]
	ldr	x1, [x8, x19, lsl #3]
	mov	x0, x20
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	Le2548
Le2544:
	mov	x25, #0
Le2548:
	ldr	x0, [x22, #2592]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Le2660
	movi	v0.16b, #0
	str	q0, [x21, #48]
	stp	q0, q0, [sp, #224]
	str	q0, [sp, #208]
	str	x25, [sp, #56]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #208
	add	x3, sp, #408
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Le2640
	ldr	x8, [sp, #224]
	ldr	x27, [x8]
Le25a8:
	mov	x25, #0
	adrp	x8, #3411968
	ldr	x21, [x8, #520]  // sel hasPrefix:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
Le25bc:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Le25d4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Le25d4:
	ldr	x8, [sp, #216]
	ldr	x24, [x8, x25, lsl #3]
	ldr	x0, [x28, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Le2614
	mov	x0, x24
	mov	x1, x21
	adrp	x2, #3211264  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	tbnz	w0, #0, Le2710
Le2614:
	add	x25, x25, #1
	cmp	x22, x25
	b.ne	Le25bc
	add	x2, sp, #208
	add	x3, sp, #408
	mov	x0, x20
	ldr	x24, [sp, #64]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, Le25a8
Le2640:
	mov	x0, x20
	bl	imp_objc_release
	add	x21, sp, #208
	adrp	x22, #3432448
	adrp	x27, #3211264  // str "URLList"
	add	x27, x27, #608
	ldr	x20, [sp, #112]
	ldr	x25, [sp, #56]
Le2660:
	mov	x0, x25
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #80]
	cmp	x19, x8
	b.ne	Le2504
	add	x2, sp, #272
	add	x3, sp, #560
	ldr	x0, [sp, #104]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	ldp	x19, x20, [sp, #40]
	ldp	x23, x26, [sp, #8]
	cbnz	x0, Le24e0
Le269c:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	add	x26, x26, #1
	ldp	x8, x9, [sp, #24]
	cmp	x26, x8
	b.ne	Le243c
	add	x2, sp, #336
	sub	x3, x29, #248
	mov	x0, x19
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x9, [sp, #32]
	mov	x26, #0
	cbnz	x0, Le242c
	b	Le2748
Le26e4:
	mov	x26, #0
	mov	x28, #0
	cbz	x27, Le2764
Le26f0:
	adrp	x1, #3215360  // str "avatarImageView"
	add	x1, x1, #2400
	mov	x0, x27
	bl	sub_ef9f8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	Le2768
Le2710:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldp	x19, x20, [sp, #40]
	b	Le2748
Le2744:
	mov	x26, #0
Le2748:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x28, [sp, #96]
	mov	x0, x28
	bl	imp_objc_release
	ldr	x27, [sp, #72]
	cbnz	x27, Le26f0
Le2764:
	mov	x22, #0
Le2768:
	adrp	x19, #3055616
	ldr	x19, [x19, #768]
	str	x19, [sp, #168]
	adrp	x8, #1564672
	ldr	d8, [x8, #1600]
	str	d8, [sp, #176]
	adr	x8, #548
	nop
	adrp	x9, #3125248
	add	x9, x9, #2096
	stp	x8, x9, [sp, #184]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #200]
	adrp	x0, #3215360  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u2026"
	add	x0, x0, #2464
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3411968
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x21
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	x26, Le28b4
	adrp	x8, #3432448
	ldr	x0, [x8, #2800]
	adrp	x8, #3407872
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3432448
	ldr	x0, [x8, #2792]
	adrp	x8, #3407872
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x19, [sp, #120]
	str	d8, [sp, #128]
	adr	x8, #556
	nop
	adrp	x9, #3129344
	add	x9, x9, #1336
	stp	x8, x9, [sp, #136]
	add	x0, sp, #168
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #152]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #160]
	adrp	x8, #3407872
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #120
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3407872
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	b	Le2914
Le28b4:
	adrp	x8, #3432448
	ldr	x0, [x8, #2648]
	adrp	x8, #3407872
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3407872
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	add	x20, sp, #168
	tbz	w0, #0, Le298c
	adrp	x8, #3407872
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [sp, #184]
	add	x0, sp, #168
	mov	x1, x23
	blr	x8
	mov	x0, x23
Le2914:
	bl	imp_objc_release
Le2918:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #3055616
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Le29a0
	add	sp, sp, #880
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
Le298c:
	ldr	x8, [sp, #184]
	add	x0, sp, #168
	mov	x1, #0
	blr	x8
	b	Le2918
Le29a0:
	bl	imp___stack_chk_fail
