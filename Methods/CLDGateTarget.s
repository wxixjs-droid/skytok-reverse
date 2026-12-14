// @function 3e140 CLDGateTarget +verify v16@0:8
CLDGateTarget_class_verify_3e140:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #4141056
	ldr	x0, [x8, #3744]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4079616
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3727360
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2236416
	ldr	d0, [x8, #1600]
	adr	x8, #84
	nop
	str	d0, [sp, #16]
	adrp	x9, #3727360
	add	x9, x9, #3584
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x1, sp, #8
	mov	x0, #0
	bl	sub_227460
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 3e2fc CLDGateTarget +update v16@0:8
CLDGateTarget_class_update_3e2fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4104192
	ldr	x0, [x8, #2992]
	adrp	x8, #4083712
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4104192
	ldr	x0, [x8, #2792]
	adrp	x8, #4079616
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3842048  // str "https://skytok.site/patcher.ipa"
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3727360
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #4087808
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

// @function 3e38c CLDGateTarget +close v16@0:8
CLDGateTarget_class_close_3e38c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #4141056
	ldr	x0, [x8, #3744]
	bl	imp_objc_retain
	adrp	x8, #4104192
	ldr	x19, [x8, #2744]
	adrp	x20, #3727360
	ldr	x20, [x20, #768]
	str	x20, [sp, #40]
	adrp	x8, #2236416
	ldr	d8, [x8, #1600]
	str	d8, [sp, #48]
	adr	x8, #148
	nop
	adrp	x9, #3727360
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x20, [sp]
	adr	x8, #136
	nop
	adrp	x9, #3727360
	add	x9, x9, #3584
	str	d8, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x0, [sp, #32]
	adrp	x8, #4083712
	ldr	x20, [x8, #1256]  // sel animateWithDuration:animations:completion:
	bl	imp_objc_retain
	mov	x21, x0
	fmov	d0, #0.25000000
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret
