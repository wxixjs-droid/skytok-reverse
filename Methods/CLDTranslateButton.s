// @function fbf68 CLDTranslateButton -cldRestyle v16@0:8
CLDTranslateButton_cldRestyle_fbf68:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3321856
	ldr	x1, [x8, #848]  // sel isSelected
	bl	imp_objc_msgSend
	adrp	x22, #3330048
	tbz	w0, #0, Lfbff0
	adrp	x8, #3330048
	ldr	x0, [x8, #2640]
	adrp	x8, #3305472
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3305472
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3305472
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x21, #3309568
	add	x21, x21, #104
	b	Lfc030
Lfbff0:
	ldr	x0, [x22, #2696]
	adrp	x8, #3321856
	ldr	x1, [x8, #744]  // sel colorWithDynamicProvider:
	adrp	x2, #3026944
	add	x2, x2, #2376
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x21, #3317760
	add	x21, x21, #856
Lfc030:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	ldr	x1, [x21]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function fc0d8 CLDTranslateButton -cldTap v16@0:8
CLDTranslateButton_cldTap_fc0d8:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	adrp	x8, #3325952
	ldr	x0, [x8, #2720]
	adrp	x8, #3301376
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #3366912
	add	x0, x0, #3616
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbnz	x0, Lfc17c
	adrp	x8, #3305472
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w1, #40
	bl	sub_fc3e0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3366912
	add	x0, x0, #3616
	mov	x1, x19
	bl	imp_objc_storeWeak
	mov	x0, x21
	bl	imp_objc_release
Lfc17c:
	adrp	x0, #3112960  // str "_translateComments:skipRefresh:forceTranslate:extraParams:"
	add	x0, x0, #3040
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	sub_fc660
	mov	x21, x0
	adrp	x8, #3325952
	ldr	x22, [x8, #2560]
	cbz	x19, Lfc2d8
	adrp	x8, #3301376
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2712]  // sel log:
	stp	x0, x21, [sp]
	adrp	x2, #3112960  // str "translate-all: tap, translator=%@ usable=%d"
	add	x2, x2, #3072
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	tbz	w21, #0, Lfc300
Lfc1ec:
	adrp	x21, #3366912
	ldrb	w8, [x21, #3624]
	cmp	w8, #0
	cset	w2, eq
	eor	w8, w8, #0x1
	strb	w8, [x21, #3624]
	adrp	x8, #3317760
	ldr	x1, [x8, #864]  // sel setSelected:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3325952
	ldr	x0, [x8, #2744]
	adrp	x8, #2949120
	ldr	x8, [x8, #768]
	stp	x20, x8, [sp, #48]
	adrp	x9, #1458176
	ldr	d0, [x9, #1600]
	str	d0, [sp, #64]
	adr	x9, #2864
	nop
	adrp	x10, #2949120
	add	x10, x10, #2368
	stp	x9, x10, [sp, #72]
	str	x20, [sp, #88]
	str	x8, [sp, #16]
	adr	x8, #2948
	nop
	adrp	x9, #2949120
	add	x9, x9, #3584
	str	d0, [sp, #24]
	stp	x8, x9, [sp, #32]
	adrp	x8, #3305472
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	adrp	x8, #1458176
	ldr	d0, [x8, #2976]
	add	x2, sp, #56
	add	x3, sp, #16
	bl	imp_objc_msgSend
	ldrb	w8, [x21, #3624]
	cbz	w8, Lfc30c
	adrp	x8, #3366912
	ldr	x0, [x8, #3632]
	adrp	x8, #3305472
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	adrp	x8, #3305472
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w1, #40
	bl	sub_fcec8
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #3112960  // str "\u041f\u0435\u0440\u0435\u0432\u043e\u0436\u0443 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438\u2026"
	add	x0, x0, #3136
	b	Lfc3a0
Lfc2d8:
	adrp	x8, #3301376
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #3084288  // str "\u043d\u0435\u0442"
	add	x8, x8, #1440
	stp	x8, x21, [sp]
	adrp	x2, #3112960  // str "translate-all: tap, translator=%@ usable=%d"
	add	x2, x2, #3072
	mov	x0, x22
	bl	imp_objc_msgSend
	tbnz	w21, #0, Lfc1ec
Lfc300:
	adrp	x0, #3112960  // str "\u041f\u0435\u0440\u0435\u0432\u043e\u0434 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0432 \u044d\u0442\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0438 TikTok"
	add	x0, x0, #3104
	b	Lfc3a0
Lfc30c:
	adrp	x0, #3112960  // str "_showOriginalContentForCommentIDs:skipRefresh:"
	add	x0, x0, #3168
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Lfc384
	adrp	x21, #3366912
	ldr	x0, [x21, #3632]
	adrp	x8, #3301376
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, Lfc384
	ldr	x0, [x21, #3632]
	adrp	x8, #3305472
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lfc384:
	adrp	x8, #3366912
	ldr	x0, [x8, #3632]
	adrp	x8, #3305472
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	adrp	x0, #3112960  // str "\u041f\u043e\u043a\u0430\u0437\u0430\u043d\u044b \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044b"
	add	x0, x0, #3200
Lfc3a0:
	bl	sub_fc7b8
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret
	cmp	w1, #1
	b.ne	Lfc3d8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lfc384
Lfc3d8:
	bl	imp__Unwind_Resume
	brk	#0x1
