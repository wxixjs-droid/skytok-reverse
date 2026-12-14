// @function 70a74   
sub_70a74:
	tbnz	w1, #0, L70aec
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3522560
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2031616
	ldr	d0, [x8, #1600]
	adr	x8, #84
	nop
	adrp	x9, #3522560
	add	x9, x9, #2176
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x19, x8, #32
	add	x1, x0, #32
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #3522560
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
L70aec:
	ret

// @function 70af0   
sub_70af0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L70bc8
	adrp	x8, #3899392
	ldr	x20, [x8, #2728]
	adrp	x0, #3645440  // str "SkyStore \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3645440  // str "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0432 Telegram \u043f\u043e\u0441\u0442, \u0433\u0434\u0435 \u043c\u043e\u0436\u043d\u043e \u0441\u043a\u0430\u0447\u0430\u0442\u044c SkyStore?"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3645440  // str "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0432 Telegram"
	add	x0, x0, #1216
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #3629056  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3878912
	ldr	x1, [x8, #2904]  // sel showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm:
	adrp	x7, #3588096
	add	x7, x7, #3088
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	x4, x22
	mov	x5, x23
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L70bc8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 70be0   
sub_70be0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3899392
	ldr	x0, [x8, #2992]
	adrp	x8, #3878912
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3899392
	ldr	x0, [x8, #2792]
	adrp	x8, #3874816
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3645440  // str "https://t.me/SkyTok_Mod/68"
	add	x2, x2, #1248
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3522560
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #3883008
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x0, x19
	mov	x2, x20
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 72540   
sub_72540:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3870720
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 729cc   
sub_729cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3891200
	ldr	x0, [x8, #3152]
	adrp	x8, #3866624
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3870720
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3891200
	ldr	x0, [x8, #2992]
	adrp	x8, #3870720
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3891200
	ldr	x0, [x8, #2792]
	ldr	x2, [x19, #32]
	adrp	x8, #3866624
	ldr	x1, [x8, #3944]  // sel URLWithString:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3514368
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #3874816
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x0, x20
	mov	x2, x19
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 739c4   
sub_739c4:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3887104
	ldr	x0, [x8, #2568]
	adrp	x8, #3862528
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3862528
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3633152  // str "home.supportCard.off"
	add	x3, x3, #1440
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3887104
	ldr	x22, [x8, #2744]
	adrp	x24, #3510272
	ldr	x24, [x24, #768]
	str	x24, [sp, #40]
	adrp	x8, #2019328
	ldr	d8, [x8, #1600]
	adr	x8, #208
	nop
	adrp	x9, #3510272
	add	x9, x9, #2176
	str	d8, [sp, #48]
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x20, x8, #32
	add	x23, x21, #32
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_copyWeak
	str	x24, [sp]
	str	d8, [sp, #8]
	adr	x8, #248
	nop
	adrp	x9, #3575808
	add	x9, x9, #2960
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3866624
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #160
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 73b1c   
sub_73b1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3862528
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3866624
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 73b7c   
sub_73b7c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3866624
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 73bb0   
sub_73bb0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3887104
	ldr	x0, [x8, #3152]
	adrp	x8, #3862528
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3866624
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3629056  // str "\u041f\u043e\u0436\u0435\u0440\u0442\u0432\u043e\u0432\u0430\u043d\u0438\u044f"
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3870720
	ldr	x1, [x8, #3480]  // sel openSection:from:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 74a6c   
sub_74a6c:
	adrp	x8, #3883008
	ldr	x8, [x8, #3552]
	ldp	x4, x5, [x0, #32]
	adrp	x9, #3506176
	ldr	x9, [x9, #776]
	ldr	x6, [x9]
	adrp	x9, #3866624
	ldr	x1, [x9, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x8
	mov	x2, #0
	mov	x3, #0
	b	imp_objc_msgSend

// @function 74a9c   
sub_74a9c:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x23, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3883008
	ldr	x0, [x8, #3152]
	adrp	x8, #3858432
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3862528
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #3883008
	ldr	x0, [x24, #2568]
	adrp	x8, #3858432
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x23, #32]
	adrp	x8, #3866624
	ldr	x1, [x8, #312]  // sel storedBoolForKey:
	bl	imp_objc_msgSend
	mov	x26, x0
	eor	w22, w0, #0x1
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x3, [x23, #32]
	adrp	x8, #3858432
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3883008
	ldr	x27, [x8, #2744]
	adrp	x8, #3506176
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2015232
	ldr	d0, [x8, #1600]
	adr	x8, #448
	nop
	adrp	x9, #3571712
	add	x9, x9, #3408
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x24, sp
	add	x20, x24, #56
	add	x25, x23, #64
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_copyWeak
	strb	w22, [sp, #88]
	ldr	x0, [x23, #40]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	add	x21, x24, #64
	add	x1, x23, #72
	mov	x0, x21
	bl	imp_objc_copyWeak
	ldr	x0, [x23, #48]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x23, #56]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	add	x22, x24, #72
	add	x1, x23, #80
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x24, x24, #80
	add	x1, x23, #88
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x8, #3862528
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	fmov	d0, #0.25000000
	fmov	d1, xzr
	mov	x3, sp
	mov	x0, x27
	mov	w2, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	tbz	w26, #0, L74c58
	adrp	x0, #3624960  // str "\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x0, x0, #2496
	bl	sub_38ac0
	mov	x23, x0
	mov	w27, #0
	mov	w28, #1
	b	L74c70
L74c58:
	adrp	x0, #3624960  // str "\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x0, x0, #2464
	bl	sub_38ac0
	mov	x23, x0
	mov	w28, #0
	mov	w27, #1
L74c70:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	adrp	x8, #3866624
	ldr	x1, [x8, #2224]  // sel setAccessibilityValue:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	cbz	w28, L74cac
	mov	x0, x23
	bl	imp_objc_release
L74cac:
	cbz	w27, L74cb8
	mov	x0, x23
	bl	imp_objc_release
L74cb8:
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
	b	L74d1c
L74d1c:
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 74d4c   
sub_74d4c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldrb	w8, [x0, #88]
	ldr	x0, [x0, #32]
	cbz	w8, L74d8c
	adrp	x8, #3862528
	ldr	x1, [x8, #1088]  // sel accentPillBg
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w24, #0
	mov	w23, #1
	b	L74da4
L74d8c:
	adrp	x8, #3858432
	ldr	x1, [x8, #3208]  // sel surface
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w23, #0
	mov	w24, #1
L74da4:
	mov	x0, x20
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x0, x19, #56
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3858432
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L74de0
	mov	x0, x20
	bl	imp_objc_release
L74de0:
	cbz	w23, L74dec
	mov	x0, x20
	bl	imp_objc_release
L74dec:
	ldrb	w8, [x19, #88]
	add	x23, x19, #40
	add	x9, x19, #48
	cmp	w8, #0
	csel	x8, x9, x23, eq
	ldr	x21, [x8]
	add	x0, x19, #64
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3858432
	ldr	x20, [x8, #3104]  // sel setTintColor:
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldrb	w8, [x19, #88]
	cbz	w8, L74e40
	mov	w24, #0
	ldr	x21, [x23]
	b	L74e60
L74e40:
	ldr	x0, [x19, #32]
	adrp	x8, #3858432
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w24, #1
L74e60:
	add	x0, x19, #72
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3858432
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L74e90
	mov	x0, x21
	bl	imp_objc_release
L74e90:
	ldrb	w8, [x19, #88]
	cbz	w8, L74ec0
	ldr	x0, [x23]
	adrp	x8, #3858432
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2015232
	ldr	d0, [x8, #2008]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w24, #0
	mov	w23, #1
	b	L74edc
L74ec0:
	ldr	x0, [x19, #32]
	adrp	x8, #3858432
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w23, #0
	mov	w24, #1
L74edc:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x0, x19, #80
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cbz	w24, L74f14
	mov	x0, x21
	bl	imp_objc_release
L74f14:
	cbz	w23, L74f30
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L74f30:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 74f44   
sub_74f44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	add	x1, x19, #56
	add	x0, x20, #56
	bl	imp_objc_copyWeak
	add	x1, x19, #64
	add	x0, x20, #64
	bl	imp_objc_copyWeak
	add	x1, x19, #72
	add	x0, x20, #72
	bl	imp_objc_copyWeak
	add	x1, x19, #80
	add	x0, x20, #80
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 74fa8   
sub_74fa8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #56
	add	x21, x0, #64
	add	x22, x0, #72
	add	x0, x0, #80
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 7500c   
sub_7500c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	add	x1, x19, #64
	add	x0, x20, #64
	bl	imp_objc_copyWeak
	add	x1, x19, #72
	add	x0, x20, #72
	bl	imp_objc_copyWeak
	add	x1, x19, #80
	add	x0, x20, #80
	bl	imp_objc_copyWeak
	add	x1, x19, #88
	add	x0, x20, #88
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 75078   
sub_75078:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #64
	add	x21, x0, #72
	add	x22, x0, #80
	add	x0, x0, #88
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 75ed0   
sub_75ed0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3620864  // str "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3862528
	ldr	x1, [x8, #3480]  // sel openSection:from:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 75f30   
sub_75f30:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	adrp	x8, #3502080
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2011136
	ldr	d0, [x8, #1600]
	adr	x8, #88
	nop
	adrp	x9, #3567616
	add	x9, x9, #3504
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, x0, #32
	mov	x0, x20
	bl	imp_objc_copyWeak
	str	x19, [sp, #40]
	adrp	x0, #3502080
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 75fb0   
sub_75fb0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3862528
	ldr	x1, [x8, #3512]  // sel applyDesign:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 7632c   
sub_7632c:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x2
	mov	x20, x1
	adrp	x8, #3497984
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3874816
	ldr	x21, [x8, #3040]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_alloc
	mov	x21, x0
	stp	x20, x19, [sp, #8]
	adrp	x8, #3874816
	ldr	x0, [x8, #2592]
	adrp	x8, #3850240
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3854336
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3858432
	ldr	x1, [x8, #2184]  // sel setDistribution:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3854336
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #8.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3497984
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L76434
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue
L76434:
	bl	imp___stack_chk_fail

// @function 77770   
sub_77770:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x2
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3854336
	ldr	x23, [x8, #2792]  // sel preferredHeight
	adrp	x8, #3846144
	ldr	x22, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L777c8
	mov	x0, x19
	mov	x1, x23
	b	L777d4
L777c8:
	ldr	x0, [x20, #32]
	adrp	x8, #3854336
	ldr	x1, [x8, #1344]  // sel rowHeight
L777d4:
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3846144
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3850240
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L77848
	ldrb	w8, [x20, #56]
	cmp	w8, #0
	cset	w2, eq
	b	L7784c
L77848:
	mov	w2, #0
L7784c:
	adrp	x8, #3854336
	ldr	x1, [x8, #3576]  // sel setShowSeparator:
	mov	x0, x19
	bl	imp_objc_msgSend
	ldrb	w8, [x20, #56]
	cbz	w8, L77900
	adrp	x8, #3854336
	ldr	x23, [x8, #2784]  // sel setTileFill:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L77900
	ldr	x0, [x20, #32]
	adrp	x8, #3846144
	ldr	x1, [x8, #3208]  // sel surface
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cmp	x21, #0
	fmov	d8, #4.00000000
	fmov	d9, #16.00000000
	fcsel	d0, d9, d8, eq
	adrp	x8, #3854336
	ldr	x1, [x8, #2768]  // sel setTileTop:
	mov	x0, x19
	bl	imp_objc_msgSend
	add	x21, x21, #1
	ldr	x0, [x20, #40]
	adrp	x8, #3846144
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x21, x0
	fcsel	d0, d9, d8, eq
	adrp	x8, #3854336
	ldr	x1, [x8, #2776]  // sel setTileBottom:
	mov	x0, x19
	bl	imp_objc_msgSend
L77900:
	adrp	x8, #3870720
	ldr	x0, [x8, #3344]
	bl	imp_objc_alloc
	ldr	x2, [x20, #48]
	adrp	x8, #3854336
	ldr	x3, [x8, #3584]  // sel rowLongPressed:
	adrp	x8, #3850240
	ldr	x1, [x8, #3880]  // sel initWithTarget:action:
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3850240
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 77db4   
sub_77db4:
	sub	sp, sp, #224
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x19, x1
	mov	x21, x0
	add	x20, x0, #48
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	cmp	x19, #1
	b.ne	L77e24
	ldr	x2, [x21, #32]
	adrp	x8, #3854336
	ldr	x1, [x8, #3608]  // sel showDetailOf:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	add	sp, sp, #224
	b	imp_objc_release
L77e24:
	adrp	x8, #3854336
	ldr	x1, [x8, #3600]  // sel pinnedTitles
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3850240
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldrb	w8, [x21, #56]
	cbz	w8, L77e74
	adrp	x8, #3850240
	add	x8, x8, #3776
	b	L77ea8
L77e74:
	adrp	x8, #3846144
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.lo	L77ea0
	adrp	x8, #3850240
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
L77ea0:
	adrp	x8, #3846144
	add	x8, x8, #3936
L77ea8:
	ldr	x2, [x21, #40]
	ldr	x1, [x8]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3870720
	ldr	x0, [x8, #2568]
	adrp	x8, #3846144
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3616768  // str "menu.pinned"
	add	x3, x3, #2368
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3854336
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3854336
	ldr	x1, [x8, #3008]  // sel stack
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3854336
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x22, L780ec
	ldrb	w8, [x21, #56]
	cbnz	w8, L780ec
	adrp	x8, #2002944
	ldr	d0, [x8, #1672]
	add	x8, sp, #96
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #128]
	str	q0, [sp, #80]
	adrp	x8, #3846144
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #48
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3850240
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #3870720
	ldr	x21, [x8, #2744]
	adrp	x8, #3493888
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2002944
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #284
	nop
	adrp	x9, #3489792
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3842048
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1998848
	ldr	d0, [x8, #1656]
	nop
	ldr	d1, [x8, #1648]
	nop
	ldr	d2, [x8, #2008]
	fmov	d3, #0.50000000
	add	x3, sp, #8
	mov	x0, x21
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3850240
	ldr	x23, [x8, #2992]  // sel scroll
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3360]  // sel adjustedContentInset
	bl	imp_objc_msgSend
	fneg	d1, d0
	adrp	x8, #3846144
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	fmov	d0, xzr
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L780ec:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	add	sp, sp, #224
	ret

// @function 78118   
sub_78118:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3489792
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #3842048
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3846144
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 792ac   
sub_792ac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #3862528
	ldr	x0, [x8, #2720]
	adrp	x8, #3837952
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3837952
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L79394
	mov	x19, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3616]  // sel trailingKind
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.ne	L793a4
	adrp	x8, #3846144
	ldr	x21, [x8, #1368]  // sel onToggle
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L79378
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3842048
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w1, w0, #0x1
	ldr	x8, [x21, #16]
	mov	x0, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
L79378:
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	b	L793ec
L79394:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L793a4:
	adrp	x8, #3846144
	ldr	x20, [x8, #1376]  // sel onTap
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L793f4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x0, #16]
	blr	x8
L793ec:
	mov	x0, x20
	bl	imp_objc_release
L793f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 79408   
sub_79408:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #3862528
	ldr	x0, [x8, #3768]
	adrp	x8, #3837952
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x2, [x20, #32]
	adrp	x8, #3846144
	ldr	x1, [x8, #3632]  // sel setPage:
	bl	imp_objc_msgSend
	add	x20, x20, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3640]  // sel uiSnapshot
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3648]  // sel setUiSnapshot:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3656]  // sel contextAweme
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3846144
	ldr	x1, [x8, #3664]  // sel setContextAweme:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3842048
	ldr	x1, [x8, #2920]  // sel navigationController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3842048
	ldr	x1, [x8, #3240]  // sel pushViewController:animated:
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 7a80c   
sub_7a80c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #3837952
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3842048
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #3633152  // str "\u0451"
	add	x2, x2, #3648
	adrp	x3, #3633152  // str "\u0435"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3858432
	ldr	x0, [x8, #2736]
	adrp	x8, #3833856
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3833856
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3575808  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 7cf88   
sub_7cf88:
	sub	sp, sp, #112
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3473408
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #3592192  // str "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435"
	add	x8, x8, #896
	adrp	x9, #3592192  // str "\u041f\u0440\u043e\u0444\u0438\u043b\u044c"
	add	x9, x9, #928
	stp	x8, x9, [sp, #8]
	adrp	x8, #3592192  // str "\u041b\u0435\u043d\u0442\u0430 \u0438 \u0432\u0438\u0434\u0435\u043e"
	add	x8, x8, #960
	adrp	x9, #3592192  // str "\u0427\u0430\u0442\u044b"
	add	x9, x9, #992
	stp	x8, x9, [sp, #24]
	adrp	x8, #3592192  // str "\u041e\u0433\u043e\u043d\u0451\u043a"
	add	x8, x8, #1024
	adrp	x9, #3592192  // str "\u041f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c"
	add	x9, x9, #1056
	stp	x8, x9, [sp, #40]
	adrp	x8, #3592192  // str "\u041c\u043e\u0438 \u0431\u0435\u0439\u0434\u0436\u0438"
	add	x8, x8, #1088
	adrp	x9, #3584000  // str "\u0421\u043c\u0438\u0444\u043d\u044f\u0444\u043a\u0438"
	add	x9, x9, #2592
	stp	x8, x9, [sp, #56]
	adrp	x8, #3592192  // str "\u041f\u043e\u0436\u0435\u0440\u0442\u0432\u043e\u0432\u0430\u043d\u0438\u044f"
	add	x8, x8, #1120
	adrp	x9, #3592192  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430"
	add	x9, x9, #1152
	stp	x8, x9, [sp, #72]
	adrp	x8, #3846144
	ldr	x0, [x8, #2592]
	adrp	x8, #3821568
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldur	x8, [x29, #-8]
	adrp	x9, #3469312
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L7d050
	ldp	x29, x30, [sp, #96]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue
L7d050:
	bl	imp___stack_chk_fail

// @function 7db04   
sub_7db04:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	x22, [x0, #32]
	adrp	x8, #3825664
	ldr	x23, [x8, #3840]  // sel indexOfObject:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x21, #32]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	cmp	x20, x19
	mov	x8, #-1
	cneg	x8, x8, hs
	csel	x0, xzr, x8, eq
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 7db90   
sub_7db90:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x21, [x19, #32]
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3829760
	ldr	x1, [x8, #3480]  // sel openSection:from:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 7dbf4   
sub_7dbf4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x1, x19, #40
	add	x0, x20, #40
	bl	imp_objc_copyWeak
	add	x1, x19, #48
	add	x0, x20, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 7dc30   
sub_7dc30:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	add	x22, x0, #40
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	ldr	x0, [x21, #32]
	adrp	x8, #3825664
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	csel	x2, x23, x0, eq
	adrp	x8, #3829760
	ldr	x1, [x8, #3728]  // sel tileFor:size:
	mov	x0, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 7dce4   
sub_7dce4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3829760
	ldr	x1, [x8, #3816]  // sel gridEditing:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 7e8f0   
sub_7e8f0:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v9.16b, v1.16b
	mov	v8.16b, v0.16b
	mov	x22, x0
	adrp	x24, #3842048
	ldr	x0, [x24, #3112]
	adrp	x8, #3821568
	ldr	x19, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3821568
	ldr	x1, [x8, #1624]  // sel fontDescriptor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x23, [x22, #40]
	tbnz	x23, #63, L7e998
	ldr	x0, [x22, #32]
	adrp	x8, #3817472
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ge	L7e998
	ldp	x0, x2, [x22, #32]
	adrp	x8, #3817472
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	w25, #1
	b	L7e9a8
L7e998:
	mov	w25, #0
	adrp	x8, #3465216
	ldr	x8, [x8, #448]
	ldr	x23, [x8]
L7e9a8:
	adrp	x8, #3825664
	ldr	x1, [x8, #536]  // sel fontDescriptorWithDesign:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	w25, L7e9d4
	mov	x0, x23
	bl	imp_objc_release
L7e9d4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #3112]
	cbz	x22, L7ea04
	adrp	x8, #3825664
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x2, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	b	L7ea14
L7ea04:
	mov	x1, x19
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
L7ea14:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 7ebe0   
sub_7ebe0:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x21, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #3842048
	ldr	x24, [x8, #2744]
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3817472
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #768]
	str	x8, [sp, #88]
	adrp	x8, #1974272
	ldr	d8, [x8, #1600]
	str	d8, [sp, #96]
	adr	x8, #692
	nop
	adrp	x9, #3465216
	add	x9, x9, #2176
	stp	x8, x9, [sp, #104]
	add	x8, sp, #88
	add	x19, x8, #32
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_copyWeak
	adrp	x8, #3825664
	ldr	x1, [x8, #1336]  // sel transitionWithView:duration:options:animations:completion:
	adrp	x8, #1974272
	ldr	d0, [x8, #1880]
	add	x4, sp, #88
	mov	x0, x24
	mov	x2, x23
	mov	w3, #5242880
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3842048
	ldr	x0, [x8, #2896]
	adrp	x8, #3821568
	ldr	x1, [x8, #464]  // sel processInfo
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3825664
	ldr	x1, [x8, #3880]  // sel isOperatingSystemAtLeastVersion:
	mov	w8, #26
	stp	xzr, xzr, [sp, #72]
	str	x8, [sp, #64]
	add	x2, sp, #64
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L7eea0
	ldr	x8, [x21, #40]
	cmp	x8, #1
	b.eq	L7ed20
	bl	sub_1c1ae4
	cbz	w0, L7eea0
L7ed20:
	adrp	x8, #3842048
	ldr	x8, [x8, #2728]
	str	x8, [sp, #8]
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	str	x0, [sp, #16]
	adrp	x0, #3592192  // str "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438 TikTok"
	add	x0, x0, #1088
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3592192  // str "\u0421\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u044b\u0435 \u0448\u0442\u043e\u0440\u043a\u0438 \u0438 \u043c\u0435\u043d\u044e TikTok \u0432\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435. TikTok \u0437\u0430\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u2014 \u043e\u0442\u043a\u0440\u043e\u0439 \u0435\u0433\u043e \u0441\u043d\u043e\u0432\u0430."
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3592192  // str "\u041f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-128]
	adrp	x0, #3592192  // str "\u041f\u043e\u0437\u0436\u0435"
	add	x0, x0, #1184
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x26, x0
	stur	x0, [x29, #-120]
	adrp	x28, #3842048
	ldr	x0, [x28, #2592]
	adrp	x8, #3817472
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3571712  // str "arrow.clockwise"
	add	x8, x8, #2496
	adrp	x9, #3592192  // str "clock"
	add	x9, x9, #1216
	stp	x8, x9, [sp, #128]
	ldr	x0, [x28, #2592]
	add	x2, sp, #128
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3465216
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	str	d8, [sp, #32]
	adr	x8, #352
	nop
	adrp	x9, #3469312
	add	x9, x9, #560
	stp	x8, x9, [sp, #40]
	add	x21, sp, #24
	add	x28, x21, #32
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_copyWeak
	adrp	x8, #3821568
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x21, [sp]
	ldp	x0, x20, [sp, #8]
	mov	x2, x20
	mov	x3, x22
	mov	x4, x24
	mov	x5, x27
	mov	x6, x23
	mov	x7, #-1
	bl	imp_objc_msgSend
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
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_destroyWeak
L7eea0:
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-112]
	adrp	x9, #3465216
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L7eee4
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
L7eee4:
	bl	imp___stack_chk_fail
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_destroyWeak
	b	L7ef00
	b	L7eefc
L7eefc:
	mov	x20, x0
L7ef00:
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 7ef14   
sub_7ef14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3825664
	ldr	x1, [x8, #3040]  // sel applyChrome
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3825664
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 7ef6c   
sub_7ef6c:
	cbz	x1, L7ef74
	ret
L7ef74:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3825664
	ldr	x1, [x8, #3888]  // sel relaunchApp
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 7f258   
sub_7f258:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	adrp	x8, #3461120
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1970176
	ldr	d0, [x8, #1600]
	adr	x8, #88
	nop
	adrp	x9, #3526656
	add	x9, x9, #3504
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, x0, #32
	mov	x0, x20
	bl	imp_objc_copyWeak
	str	x19, [sp, #40]
	adrp	x0, #3461120
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 7f2d8   
sub_7f2d8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3821568
	ldr	x1, [x8, #3512]  // sel applyDesign:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 7f7cc   
sub_7f7cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3821568
	ldr	x1, [x8, #3336]  // sel showCat
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
