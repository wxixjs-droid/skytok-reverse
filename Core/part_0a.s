// @function a0008   
sub_a0008:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, La0034
	mov	x0, x19
	bl	sub_1e950
	b	La003c
La0034:
	bl	sub_1ec24
	cbz	w0, La0048
La003c:
	ldr	x0, [x20, #32]
	ldr	x8, [x0, #16]
	blr	x8
La0048:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a0058   
sub_a0058:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	adrp	x8, #3702784
	ldr	x0, [x8, #2568]
	adrp	x8, #3678208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3678208
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3428352  // str "particles.where"
	add	x3, x3, #2432
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a00b0   
sub_a00b0:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #3325952
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #3702784
	ldr	x21, [x8, #2728]
	add	x23, x0, #32
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3465216  // str "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u044f \u043b\u0430\u0439\u043a\u0430"
	add	x0, x0, #2912
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3465216  // str "\u041f\u0435\u0447\u0435\u043d\u044c\u0435 \u2014 \u0441\u0435\u0440\u0434\u0446\u0435 \u0432 \u043a\u043d\u043e\u043f\u043a\u0435 \u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0441\u044f \u043f\u0435\u0447\u0435\u043d\u044c\u0435\u043c"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #40]
	adrp	x0, #3465216  // str "\u041b\u0435\u0442\u0438\u0442 \u0432 \u043a\u043d\u043e\u043f\u043a\u0443 \u2014 \u0434\u0432\u043e\u0439\u043d\u043e\u0439 \u0442\u0430\u043f, \u0441\u0435\u0440\u0434\u0446\u0435 \u043b\u0435\u0442\u0438\u0442 \u043a \u043b\u0430\u0439\u043a\u0443"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #48]
	adrp	x8, #3702784
	ldr	x0, [x8, #2592]
	adrp	x8, #3678208
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2568]
	adrp	x8, #3678208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3678208
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3420160  // str "like.anim"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #3325952
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1835008
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #220
	nop
	adrp	x9, #3330048
	add	x9, x9, #560
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x26, x8, #32
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3682304
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	mov	x7, sp
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x25
	mov	x5, #0
	mov	x6, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	ldr	x8, [sp, #56]
	adrp	x9, #3325952
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La0280
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
La0280:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a029c   
sub_a029c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2568]
	adrp	x8, #3678208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3678208
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3420160  // str "like.anim"
	add	x3, x3, #1472
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function a0320   
sub_a0320:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	adrp	x8, #3325952
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #3702784
	ldr	x21, [x8, #2728]
	add	x23, x0, #32
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3465216  // str "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3465216  // str "\u0424\u0438\u0433\u0443\u0440\u044b: \u0444\u043e\u0440\u043c\u0430 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u0438 \u043a\u0440\u0443\u0442\u0438\u0442\u0441\u044f"
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #40]
	adrp	x0, #3465216  // str "\u041e\u0431\u043b\u0430\u0447\u043a\u043e \u043d\u0430 \u0432\u0435\u0442\u0440\u0443: \u043e\u0431\u043b\u0430\u043a\u043e \u0438\u0437 \u043b\u043e\u0433\u043e\u0442\u0438\u043f\u0430 \u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f \u043d\u0430 \u0432\u0435\u0442\u0440\u0443"
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #48]
	adrp	x8, #3702784
	ldr	x0, [x8, #2592]
	adrp	x8, #3678208
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2568]
	adrp	x8, #3678208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3678208
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3465216  // str "loader.style"
	add	x2, x2, #3232
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #3325952
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1835008
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #220
	nop
	adrp	x9, #3330048
	add	x9, x9, #560
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x26, x8, #32
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3682304
	ldr	x1, [x8, #3624]  // sel showOptionsFrom:title:options:swatches:selected:onPick:
	mov	x7, sp
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x25
	mov	x5, #0
	mov	x6, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	ldr	x8, [sp, #56]
	adrp	x9, #3325952
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La04f0
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
La04f0:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a050c   
sub_a050c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2568]
	adrp	x8, #3678208
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3678208
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3465216  // str "loader.style"
	add	x3, x3, #3232
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3686400
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function a0590   
sub_a0590:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_2072a4
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a05bc   
sub_a05bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_1da890
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a05e8   
sub_a05e8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3702784
	ldr	x0, [x8, #2992]
	adrp	x8, #3682304
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2792]
	adrp	x8, #3678208
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3465216  // str "https://pay.cloudtips.ru/p/acf818f8"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3325952
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #3686400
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

// @function a0678   
sub_a0678:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3702784
	ldr	x0, [x8, #2992]
	adrp	x8, #3682304
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2792]
	adrp	x8, #3678208
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3465216  // str "https://yoomoney.ru/to/4100118196133693"
	add	x2, x2, #4032
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3325952
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #3686400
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

// @function a0708   
sub_a0708:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #3702784
	ldr	x0, [x8, #2992]
	adrp	x8, #3682304
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3702784
	ldr	x0, [x8, #2792]
	adrp	x8, #3678208
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #3469312  // str "https://pay.cloudtips.ru/p/1f4e54c0"
	add	x2, x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3325952
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #3686400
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

// @function a0798   
sub_a0798:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_175e40
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a07c4   
sub_a07c4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #1272]  // sel showMore
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a07f8   
sub_a07f8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #1280]  // sel reportBug
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a082c   
sub_a082c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #1288]  // sel exportSettings
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a0860   
sub_a0860:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3690496
	ldr	x1, [x8, #1296]  // sel importSettings
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a1288   
sub_a1288:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #864
	mov	x19, x0
	add	x9, sp, #320
	adrp	x8, #3321856
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	movi	v0.16b, #0
	stp	q0, q0, [x9, #64]
	stp	q0, q0, [x9, #96]
	ldr	x0, [x0, #32]
	adrp	x8, #3682304
	ldr	x1, [x8, #3008]  // sel stack
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3674112
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #384
	sub	x3, x29, #248
	mov	x0, x27
	str	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, La19ac
	mov	x24, x0
	mov	x21, #0
	ldr	x8, [sp, #400]
	ldr	x25, [x8]
	mov	w26, #24263
	adrp	x8, #1830912
	ldr	d8, [x8, #1776]
	adrp	x28, #3698688
	stp	x25, x27, [sp, #16]
La1358:
	mov	x22, #0
	adrp	x8, #3678208
	ldr	x23, [x8, #256]  // sel tag
	adrp	x8, #3674112
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #200]
	adrp	x8, #3674112
	ldr	x9, [x8, #2944]  // sel length
	adrp	x8, #3678208
	ldr	x8, [x8, #1464]  // sel isHidden
	stp	x8, x9, [sp, #120]
	adrp	x8, #3674112
	ldr	x8, [x8, #3160]  // sel setHidden:
	stp	x24, x8, [sp, #64]
	adrp	x8, #3674112
	ldr	x9, [x8, #2968]  // sel contentView
	adrp	x8, #3678208
	ldr	x8, [x8, #1304]  // sel subviews
	stp	x8, x9, [sp, #48]
	adrp	x8, #3674112
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #40]
	adrp	x8, #3682304
	ldr	x8, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	str	x8, [sp, #8]
	str	x23, [sp, #112]
La13c8:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	La13e0
	mov	x0, x27
	bl	imp_objc_enumerationMutation
La13e0:
	ldr	x8, [sp, #392]
	ldr	x20, [x8, x22, lsl #3]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, x26
	b.ne	La1450
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbz	x0, La15dc
	mov	x0, x20
	bl	sub_a1b80
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x19, #48]
	bl	sub_a1a00
	ldr	x8, [x19, #64]
	strb	w0, [x8]
	mov	x0, x21
	bl	imp_objc_release
	b	La15e4
La1450:
	adrp	x8, #3698688
	ldr	x0, [x8, #3600]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	tbz	w0, #0, La1560
	stp	x22, x21, [sp, #96]
	add	x8, sp, #320
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #320]
	str	x20, [sp, #88]
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	add	x2, sp, #320
	add	x3, sp, #584
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, La1558
	ldr	x8, [sp, #336]
	ldr	x22, [x8]
La14e4:
	mov	x23, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
La14f0:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	La1508
	mov	x0, x20
	bl	imp_objc_enumerationMutation
La1508:
	ldr	x8, [sp, #328]
	ldr	x21, [x8, x23, lsl #3]
	ldr	x0, [x28, #3040]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbnz	w0, La15ec
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	La14f0
	add	x2, sp, #320
	add	x3, sp, #584
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, La14e4
La1558:
	mov	x21, #0
	b	La15f8
La1560:
	mov	x26, x25
	mov	x25, x27
	mov	x23, x22
	mov	x27, x21
	ldr	x0, [x19, #40]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x21, x0
	cmp	x0, #0
	cset	w22, ne
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	w22, w0
	b.eq	La15b8
	cmp	x21, #0
	cset	w2, ne
	mov	x0, x20
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
La15b8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x21, x27
	mov	x22, x23
	ldr	x23, [sp, #112]
	mov	x27, x25
	mov	x25, x26
	mov	w26, #24263
	b	La197c
La15dc:
	ldr	x8, [x19, #64]
	strb	wzr, [x8]
La15e4:
	mov	x21, x20
	b	La197c
La15ec:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
La15f8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3698688
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	str	x21, [sp, #80]
	mov	x0, x21
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #256
	add	x3, sp, #456
	str	x0, [sp, #192]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, La185c
	mov	x23, x0
	mov	x28, #0
	ldr	x8, [sp, #272]
	ldr	x25, [x8]
La166c:
	mov	x22, #0
	adrp	x8, #3674112
	ldr	x20, [x8, #2944]  // sel length
	adrp	x8, #3678208
	ldr	x24, [x8, #1464]  // sel isHidden
	adrp	x8, #3674112
	ldr	x8, [x8, #3160]  // sel setHidden:
	str	x8, [sp, #184]
	adrp	x8, #3686400
	ldr	x9, [x8, #1384]  // sel showSeparator
	adrp	x8, #3674112
	ldr	x10, [x8, #3520]  // sel count
	adrp	x8, #3682304
	ldr	x8, [x8, #3576]  // sel setShowSeparator:
	stp	x10, x8, [sp, #144]
	adrp	x8, #3674112
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #160]
La16b4:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	La16cc
	ldr	x0, [sp, #192]
	bl	imp_objc_enumerationMutation
La16cc:
	ldr	x8, [sp, #264]
	ldr	x26, [x8, x22, lsl #3]
	ldr	x0, [x19, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, La16f0
	ldr	x8, [x19, #64]
	ldrb	w8, [x8]
	cbz	w8, La1784
La16f0:
	mov	w27, #1
La16f4:
	eor	w21, w27, #0x1
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, w21
	b.eq	La1724
	mov	x0, x26
	ldr	x1, [sp, #184]
	mov	x2, x21
	bl	imp_objc_msgSend
La1724:
	mov	x0, x26
	bl	imp_objc_release
	add	x28, x28, x27
	cbz	w27, La182c
	adrp	x8, #3698688
	ldr	x0, [x8, #3688]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	w0, La182c
	mov	x0, x26
	bl	imp_objc_retain
	mov	x26, x0
	ldrb	w8, [x19, #72]
	cbz	w8, La17dc
	mov	x0, x26
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	tbz	w0, #0, La1814
	mov	w21, #0
	b	La1804
La1784:
	adrp	x8, #3698688
	ldr	x0, [x8, #3688]
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	cbz	w0, La17d4
	mov	x0, x26
	bl	sub_a1b80
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x19, #48]
	bl	sub_a1a00
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	b	La16f4
La17d4:
	mov	w27, #0
	b	La16f4
La17dc:
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w21, ne
	mov	x0, x26
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cmp	w21, w0
	b.eq	La1814
La1804:
	mov	x0, x26
	ldr	x1, [sp, #152]
	mov	x2, x21
	bl	imp_objc_msgSend
La1814:
	ldr	x0, [sp, #176]
	ldr	x1, [sp, #160]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
La182c:
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	La16b4
	add	x2, sp, #256
	add	x3, sp, #456
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, La166c
	b	La1860
La185c:
	mov	x28, #0
La1860:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldrb	w8, [x19, #72]
	cbz	w8, La18b4
	adrp	x8, #3321856
	ldr	x8, [x8, #760]
	str	x8, [sp, #216]
	str	d8, [sp, #224]
	adr	x9, #1268
	nop
	adrp	x8, #3391488
	add	x8, x8, #1936
	stp	x9, x8, [sp, #232]
	ldr	x0, [sp, #176]
	bl	imp_objc_retain
	str	x0, [sp, #248]
	add	x2, sp, #216
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #248]
	bl	imp_objc_release
La18b4:
	cmp	x28, #0
	cset	w21, eq
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	w21, w0
	ldp	x25, x27, [sp, #16]
	ldr	x24, [sp, #64]
	mov	w26, #24263
	ldp	x22, x23, [sp, #104]
	b.eq	La18fc
	cmp	x28, #0
	cset	w2, eq
	mov	x0, x20
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
La18fc:
	mov	x0, x20
	bl	imp_objc_release
	cbz	x22, La1948
	cmp	x28, #0
	cset	w21, eq
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	w21, w0
	b.eq	La1940
	cmp	x28, #0
	cset	w2, eq
	mov	x0, x20
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
La1940:
	mov	x0, x20
	bl	imp_objc_release
La1948:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [x19, #56]
	ldr	x9, [x8]
	add	x9, x9, x28
	str	x9, [x8]
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x21, #0
	adrp	x28, #3698688
	ldr	x22, [sp, #96]
La197c:
	add	x22, x22, #1
	cmp	x22, x24
	b.lo	La13c8
	add	x2, sp, #384
	sub	x3, x29, #248
	mov	x0, x27
	ldr	x1, [sp, #136]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, La1358
	b	La19b0
La19ac:
	mov	x21, #0
La19b0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #3321856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La19fc
	add	sp, sp, #864
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
La19fc:
	bl	imp___stack_chk_fail

// @function a1a00   
sub_a1a00:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x20, x1
	adrp	x8, #3321856
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3674112
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x20
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, La1b1c
	ldr	x8, [sp, #32]
	ldr	x25, [x8]
	adrp	x8, #3674112
	adrp	x9, #3678208
La1a8c:
	mov	x28, #0
	mov	x27, x8
	ldr	x22, [x8, #2944]
	mov	x21, x9
	ldr	x23, [x9, #616]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
La1aa8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	La1ac0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
La1ac0:
	ldr	x8, [sp, #24]
	ldr	x24, [x8, x28, lsl #3]
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, La1aec
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, La1b24
La1aec:
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	La1aa8
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x8, x27
	mov	x9, x21
	cbnz	x0, La1a8c
La1b1c:
	mov	w21, #1
	b	La1b28
La1b24:
	mov	w21, #0
La1b28:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3321856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La1b7c
	mov	x0, x21
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
La1b7c:
	bl	imp___stack_chk_fail

// @function a1b80   
sub_a1b80:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x25, #3719168
	ldr	x1, [x25, #1616]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, La1d34
	adrp	x8, #3698688
	ldr	x0, [x8, #3688]
	adrp	x8, #3674112
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3674112
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, La1cdc
	adrp	x8, #3698688
	ldr	x21, [x8, #2632]
	adrp	x8, #3682304
	ldr	x20, [x8, #3592]  // sel titleText
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #3416064  // str ""
	add	x26, x26, #2368
	cmp	x0, #0
	csel	x27, x26, x0, eq
	adrp	x8, #3682304
	ldr	x1, [x8, #3688]  // sel subtitleText
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	csel	x28, x26, x0, eq
	adrp	x8, #3682304
	ldr	x1, [x8, #3680]  // sel detail
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, #0
	csel	x8, x26, x24, eq
	adrp	x9, #3678208
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x28, x8, [sp, #8]
	str	x27, [sp]
	adrp	x2, #3473408  // str "%@\n%@\n%@"
	add	x2, x2, #3712
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_7a80c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	La1d18
La1cdc:
	adrp	x8, #3678208
	ldr	x1, [x8, #1856]  // sel accessibilityLabel
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3416064  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	sub_7a80c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
La1d18:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x25, #1616]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
La1d34:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret

// @function a1d74   
sub_a1d74:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3682304
	ldr	x20, [x8, #2768]  // sel setTileTop:
	adrp	x8, #3674112
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, La1e3c
	cmp	x21, #0
	fmov	d8, #4.00000000
	fmov	d10, #16.00000000
	fcsel	d9, d10, d8, eq
	add	x21, x21, #1
	ldr	x0, [x22, #32]
	adrp	x8, #3674112
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x21, x0
	fcsel	d8, d10, d8, eq
	adrp	x8, #3686400
	ldr	x1, [x8, #1392]  // sel tileTop
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.eq	La1e10
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
La1e10:
	adrp	x8, #3686400
	ldr	x1, [x8, #1400]  // sel tileBottom
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.eq	La1e3c
	adrp	x8, #3682304
	ldr	x1, [x8, #2776]  // sel setTileBottom:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
La1e3c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_release

// @function a2658   
sub_a2658:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x0, [x8, #2568]
	adrp	x8, #3670016
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3670016
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3670016
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3461120  // str "ghost."
	add	x0, x0, #1152
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3670016
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x0, x22
	mov	x2, x20
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3678208
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function a28bc   
sub_a28bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	ldr	w8, [x19, #48]
	add	w3, w8, #1
	adrp	x8, #3682304
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a2bf4   
sub_a2bf4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	adrp	x8, #3670016
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3682304
	ldr	x1, [x8, #1448]  // sel drawViewHierarchyInRect:afterScreenUpdates:
	mov	x0, x19
	mov	w2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function a2c30   
sub_a2c30:
	sub	sp, sp, #176
	stp	d9, d8, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x21, [x8, #2736]
	adrp	x8, #3670016
	ldr	x22, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3670016
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3670016
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.hs	La2cf0
	mov	x0, x20
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #176
	b	imp_objc_release
La2cf0:
	adrp	x22, #3317760
	ldr	x22, [x22, #768]
	str	x22, [sp, #56]
	adrp	x8, #1826816
	ldr	d8, [x8, #1600]
	adr	x8, #216
	nop
	str	d8, [sp, #64]
	adrp	x9, #3387392
	add	x9, x9, #2096
	stp	x8, x9, [sp, #72]
	str	x20, [sp, #88]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	str	x22, [sp]
	adr	x8, #572
	nop
	str	d8, [sp, #8]
	adrp	x9, #3387392
	add	x9, x9, #2192
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x8, sp
	add	x22, x8, #48
	add	x1, x19, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x8, sp, #56
	str	x8, [sp, #40]
	adrp	x1, #3317760
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #176
	ret

// @function a2ddc   
sub_a2ddc:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3694592
	ldr	x20, [x8, #3872]
	adrp	x8, #3682304
	ldr	x21, [x8, #1456]  // sel showInKeyWindow
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3317760
	ldr	x8, [x8, #768]
	ldr	x19, [x19, #32]
	str	x8, [sp, #8]
	adrp	x8, #1826816
	ldr	d0, [x8, #1600]
	adr	x8, #96
	nop
	str	d0, [sp, #16]
	adrp	x9, #3387392
	add	x9, x9, #2048
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #8
	mov	x0, x19
	mov	x1, x22
	bl	sub_128fc
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function a2e9c   
sub_a2e9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x20, [x20, #32]
	cbz	w21, La2f1c
	adrp	x0, #3461120  // str "\u041e\u0442\u0447\u0451\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3461120  // str "\u0441\u043f\u0430\u0441\u0438\u0431\u043e, \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a \u043f\u043e\u0441\u043c\u043e\u0442\u0440\u0438\u0442"
	add	x0, x0, #1408
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	La2f64
La2f1c:
	cbz	x19, La2f38
	adrp	x8, #3682304
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	b	La2f6c
La2f38:
	adrp	x0, #3424256  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3682304
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
La2f64:
	mov	x0, x21
	bl	imp_objc_release
La2f6c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function a2f80   
sub_a2f80:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x21, x0
	adrp	x8, #3317760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x22, #3694592
	ldr	x0, [x22, #2784]
	adrp	x8, #3670016
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x22, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x21, #32]
	cbz	x8, La3044
	adrp	x0, #3461120  // str "\u0421\u043d\u0438\u043c\u043e\u043a \u044d\u043a\u0440\u0430\u043d\u0430 \u043f\u043e\u0434 \u043c\u0435\u043d\u044e"
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3665920
	ldr	x23, [x8, #3936]  // sel addObject:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x2, #3457024  // str "rectangle.dashed"
	add	x2, x2, #1472
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
La3044:
	adrp	x0, #3424256  // str "\u0418\u0437 \u0433\u0430\u043b\u0435\u0440\u0435\u0438"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #88]
	adrp	x0, #3457024  // str "\u0411\u0435\u0437 \u0444\u043e\u0442\u043e"
	add	x0, x0, #1504
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #96]
	adrp	x27, #3690496
	ldr	x0, [x27, #2592]
	adrp	x8, #3665920
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3670016
	ldr	x26, [x8, #1504]  // sel addObjectsFromArray:
	mov	x0, x19
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3411968  // str "photo"
	add	x8, x8, #2080
	adrp	x9, #3420160  // str "text.alignleft"
	add	x9, x9, #544
	stp	x8, x9, [sp, #72]
	ldr	x0, [x27, #2592]
	add	x2, sp, #72
	mov	x1, x24
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3690496
	ldr	x24, [x8, #2728]
	add	x25, x21, #48
	mov	x0, x25
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x0, #3457024  // str "\u0424\u043e\u0442\u043e \u043a \u043e\u0442\u0447\u0451\u0442\u0443"
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3313664
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #1822720
	ldr	d0, [x8, #1600]
	adr	x8, #252
	nop
	str	d0, [sp, #24]
	adrp	x9, #3383296
	add	x9, x9, #2144
	stp	x8, x9, [sp, #32]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x21, #40]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	add	x26, sp, #16
	add	x21, x26, #48
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_copyWeak
	adrp	x8, #3670016
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x26, [sp]
	mov	x0, x24
	mov	x2, x22
	mov	x3, x23
	mov	x4, #0
	mov	x5, x19
	mov	x6, x20
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3313664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La3248
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
La3248:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a3264   
sub_a3264:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x8, x1
	mov	x19, x0
	ldr	x1, [x0, #32]
	cmp	x1, #0
	cinc	x8, x8, eq
	cmp	x8, #1
	b.eq	La32a0
	cbnz	x8, La3310
	ldr	x0, [x19, #40]
	ldr	x2, [x0, #16]
	b	La331c
La32a0:
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3313664
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1822720
	ldr	d0, [x8, #1600]
	adr	x8, #108
	nop
	str	d0, [sp, #16]
	adrp	x9, #3383296
	add	x9, x9, #1760
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x1, sp, #8
	mov	x0, x20
	bl	sub_1d0784
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
La3310:
	ldr	x0, [x19, #40]
	ldr	x2, [x0, #16]
	mov	x1, #0
La331c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	br	x2

// @function a332c   
sub_a332c:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	br	x2

// @function a3afc   
sub_a3afc:
	ret

// @function a4a10   
sub_a4a10:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x2, x1
	mov	x20, x0
	adrp	x8, #3686400
	ldr	x0, [x8, #2928]
	adrp	x8, #3665920
	ldr	x1, [x8, #3568]  // sel normalizeUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, La4a70
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3674112
	ldr	x1, [x8, #600]  // sel ownerEditUID:name:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
La4a70:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a4bd0   
sub_a4bd0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3686400
	ldr	x20, [x8, #2928]
	adrp	x8, #3661824
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3665920
	ldr	x1, [x8, #3576]  // sel setServerURL:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3670016
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function a4d88   
sub_a4d88:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3686400
	ldr	x20, [x8, #2928]
	adrp	x8, #3661824
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3665920
	ldr	x1, [x8, #3584]  // sel setPublishToken:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3670016
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function a5520   
sub_a5520:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	adrp	x19, #3657728
	tbnz	x1, #63, La55a4
	ldr	x0, [x20, #32]
	ldr	x1, [x19, #3520]
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.le	La55a4
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3657728
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3670016
	ldr	x1, [x8, #600]  // sel ownerEditUID:name:
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	La5600
La55a4:
	ldrb	w8, [x20, #56]
	cbz	w8, La55d8
	ldr	x0, [x20, #32]
	ldr	x1, [x19, #3520]
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.ne	La55d8
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x8, [x20, #48]
	add	x2, x8, #1
	b	La55f4
La55d8:
	ldrb	w8, [x20, #57]
	cbz	w8, La5614
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x8, [x20, #48]
	sub	x2, x8, #1
La55f4:
	adrp	x8, #3670016
	ldr	x1, [x8, #632]  // sel ownerShowGrantedPage:
	bl	imp_objc_msgSend
La5600:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
La5614:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function a5e94   
sub_a5e94:
	cmp	x1, #3
	b.hi	La5ee0
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #1818624
	add	x8, x8, #880
	adr	x9, #16
	ldrb	w10, [x8, x1]
	add	x9, x9, x10, lsl #2
	br	x9
	add	x0, x19, #56
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldp	x2, x3, [x19, #32]
	adrp	x8, #3670016
	ldr	x1, [x8, #1664]  // sel ownerPickBadges:name:
	b	La5f70
La5ee0:
	ret
	add	x0, x19, #56
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldp	x2, x3, [x19, #32]
	adrp	x8, #3670016
	ldr	x1, [x8, #1672]  // sel ownerCreateCustomFor:name:
	b	La5f70
	adrp	x8, #3682304
	ldr	x0, [x8, #2928]
	adrp	x8, #3657728
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3661824
	ldr	x1, [x8, #2912]  // sel removeUID:
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #56
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3665920
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	b	La5f74
	add	x0, x19, #56
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	ldr	x3, [x19, #48]
	adrp	x8, #3670016
	ldr	x1, [x8, #1680]  // sel ownerPickPictureFor:among:
La5f70:
	bl	imp_objc_msgSend
La5f74:
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a62e4   
sub_a62e4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	tbnz	x1, #63, La6398
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3653632
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x20
	b.le	La6398
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3653632
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x3, [x19, #40]
	adrp	x8, #3665920
	ldr	x1, [x8, #1688]  // sel pickBadgePicture:uid:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
La6398:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function a64fc   
sub_a64fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3665920
	ldr	x1, [x8, #1704]  // sel uploadBadgePicture:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a6700   
sub_a6700:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x22, x1
	mov	x19, x0
	adrp	x8, #3301376
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #3678208
	ldr	x21, [x8, #3240]
	adrp	x8, #3653632
	ldr	x23, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	cmp	w22, #0
	mov	w8, #2
	csel	x2, xzr, x8, ne
	adrp	x8, #3657728
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3678208
	ldr	x23, [x8, #2728]
	add	x19, x19, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	cbz	w22, La67bc
	adrp	x0, #3399680  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x22, x0
	mov	w8, #1
	stp	wzr, w8, [sp, #16]
	b	La67d4
La67bc:
	adrp	x0, #3407872  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x22, x0
	mov	w8, #1
	stp	w8, wzr, [sp, #16]
La67d4:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3407872  // str "\u041e\u043a"
	add	x0, x0, #224
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #32]
	adrp	x28, #3678208
	ldr	x0, [x28, #2592]
	adrp	x8, #3653632
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #32
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3407872  // str "checkmark"
	add	x8, x8, #256
	str	x8, [sp, #24]
	ldr	x0, [x28, #2592]
	add	x2, sp, #24
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3371008
	add	x8, x8, #2416
	str	x8, [sp]
	mov	x0, x23
	mov	x2, x21
	mov	x3, x25
	mov	x4, x20
	mov	x5, x27
	mov	x6, x26
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	w8, [sp, #16]
	cbz	w8, La68b8
	mov	x0, x22
	bl	imp_objc_release
La68b8:
	ldr	w8, [sp, #20]
	cbz	w8, La68c8
	mov	x0, x22
	bl	imp_objc_release
La68c8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3661824
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3301376
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La6928
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
La6928:
	bl	imp___stack_chk_fail

// @function a692c   
sub_a692c:
	ret

// @function a6ab8   
sub_a6ab8:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3678208
	ldr	x0, [x8, #2736]
	adrp	x8, #3653632
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	x0, La6c60
	add	x22, x20, #48
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, La6c60
	adrp	x8, #3678208
	ldr	x23, [x8, #2728]
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #3407872  // str "\u041e\u043f\u0438\u0441\u0430\u043d\u0438\u0435"
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3407872  // str "\u0437\u0430 \u0447\u0442\u043e \u0432\u044b\u0434\u0430\u043d"
	add	x0, x0, #960
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3301376
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1810432
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #240
	nop
	adrp	x9, #3371008
	add	x9, x9, #2448
	stp	x8, x9, [sp, #16]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #32]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x8, sp
	add	x20, x8, #56
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_copyWeak
	adrp	x8, #3653632
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	mov	x6, sp
	mov	x0, x23
	mov	x2, x21
	mov	x3, x25
	mov	x4, x26
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
La6c60:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a6ca4   
sub_a6ca4:
	sub	sp, sp, #240
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x0
	adrp	x8, #3301376
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #3678208
	ldr	x0, [x8, #2928]
	adrp	x8, #3653632
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	x22, x23, [x20, #32]
	add	x21, x20, #56
	ldr	x24, [x20, #48]
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	ldr	x2, [x20, #40]
	adrp	x8, #3657728
	ldr	x1, [x8, #2624]  // sel nickForUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #2944]  // sel createCustomBadgeTitled:desc:forUID:name:nick:
	mov	x0, x19
	mov	x2, x22
	mov	x3, x27
	mov	x4, x23
	mov	x5, x24
	mov	x6, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3661824
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, La6fa8
	str	x27, [sp, #16]
	adrp	x8, #3678208
	ldr	x0, [x8, #3240]
	adrp	x8, #3653632
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3678208
	ldr	x8, [x8, #2728]
	str	x8, [sp, #40]
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	str	x0, [sp, #32]
	adrp	x0, #3407872  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #480
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x0, #3444736  // str "\u0441\u0432\u043e\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0432\u043c\u0435\u0441\u0442\u043e \u0437\u043d\u0430\u0447\u043a\u0430-\u043f\u0435\u0447\u0430\u0442\u0438 (\u043a\u0432\u0430\u0434\u0440\u0430\u0442, 96 px)"
	add	x0, x0, #2144
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #3444736  // str "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"
	add	x0, x0, #2176
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-104]
	adrp	x0, #3411968  // str "\u0411\u0435\u0437 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-96]
	adrp	x26, #3678208
	ldr	x0, [x26, #2592]
	adrp	x8, #3653632
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #104
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3399680  // str "photo"
	add	x8, x8, #2080
	adrp	x9, #3407872  // str "xmark"
	add	x9, x9, #288
	stp	x8, x9, [sp, #104]
	ldr	x0, [x26, #2592]
	add	x2, sp, #104
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3301376
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x8, #1810432
	ldr	d0, [x8, #1600]
	str	d0, [sp, #56]
	adr	x8, #316
	nop
	adrp	x9, #3371008
	add	x9, x9, #2368
	stp	x8, x9, [sp, #64]
	add	x24, sp, #48
	add	x26, x24, #48
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_copyWeak
	mov	x0, x22
	ldr	x22, [sp, #24]
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #80]
	ldr	x0, [x20, #40]
	ldr	x20, [sp, #32]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #3657728
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x24, [sp]
	ldr	x0, [sp, #40]
	mov	x2, x20
	mov	x3, x22
	mov	x4, x25
	mov	x5, x19
	mov	x6, x23
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
	ldr	x27, [sp, #16]
	b	La6fb0
La6fa8:
	mov	x0, x22
	bl	imp_objc_release
La6fb0:
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3301376
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La6ff0
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	add	sp, sp, #240
	ret
La6ff0:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a700c   
sub_a700c:
	cbz	x1, La7014
	ret
La7014:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldp	x2, x3, [x19, #32]
	adrp	x8, #3661824
	ldr	x1, [x8, #1688]  // sel pickBadgePicture:uid:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function a727c   
sub_a727c:
	ret

// @function a7a54   
sub_a7a54:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #3674112
	ldr	x0, [x8, #2928]
	adrp	x8, #3649536
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x21, #32]
	adrp	x8, #3649536
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldp	x23, x24, [x21, #40]
	add	x25, x21, #56
	mov	x0, x25
	bl	imp_objc_loadWeakRetained
	mov	x26, x0
	ldr	x2, [x21, #40]
	adrp	x8, #3653632
	ldr	x1, [x8, #2624]  // sel nickForUID:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #2808]  // sel setBadge:granted:forUID:name:nick:
	mov	x0, x22
	mov	x2, x20
	mov	x3, x19
	mov	x4, x23
	mov	x5, x24
	mov	x6, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function a81d8   
sub_a81d8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #3670016
	ldr	x0, [x8, #2928]
	adrp	x8, #3645440
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3645440
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	eor	w3, w20, #0x1
	adrp	x8, #3653632
	ldr	x1, [x8, #2744]  // sel setBadge:hidden:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x19, x19, #40
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #1720]  // sel publishVisibleBadges
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function a8794   
sub_a8794:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	x22, [x0, #32]
	adrp	x8, #3649536
	ldr	x23, [x8, #2464]  // sel bid
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3649536
	ldr	x25, [x8, #3840]  // sel indexOfObject:
	mov	x0, x22
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x21, #32]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x22, x20
	mov	x8, #-1
	cneg	x8, x8, hs
	csel	x0, xzr, x8, eq
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function a8874   
sub_a8874:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	str	x0, [sp]
	adrp	x8, #3293184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3670016
	ldr	x0, [x8, #2784]
	adrp	x8, #3645440
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #3645440
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x0, [sp, #24]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, La89f8
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
La8918:
	mov	x19, #0
	adrp	x8, #3645440
	ldr	x25, [x8, #2720]  // sel shared
	adrp	x8, #3653632
	ldr	x26, [x8, #2712]  // sel isBadgeHidden:
	adrp	x8, #3645440
	ldr	x27, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #16]
La8940:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	La8958
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
La8958:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x19, lsl #3]
	adrp	x8, #3670016
	ldr	x0, [x8, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, La8998
	mov	x0, x21
	bl	imp_objc_release
	b	La89c8
La8998:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #28
	b.hi	La89c8
	mov	x0, x24
	ldr	x1, [sp, #16]
	mov	x2, x28
	bl	imp_objc_msgSend
La89c8:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	La8940
	add	x2, sp, #32
	add	x3, sp, #96
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, La8918
	b	La8a04
La89f8:
	adrp	x8, #3645440
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #16]
La8a04:
	ldr	x20, [sp, #24]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #3436544  // str "_v"
	add	x2, x2, #2528
	mov	x19, x24
	mov	x0, x24
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	ldr	x23, [sp]
	add	x21, x23, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #704]  // sel myBadgesRow:
	mov	x2, x24
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3670016
	ldr	x22, [x8, #3864]
	add	x23, x23, #40
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	adrp	x8, #3657728
	ldr	x25, [x8, #1744]  // sel sendMyBadgeOrder:
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x26, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #1360]  // sel cancelPreviousPerformRequestsWithTarget:selector:object:
	mov	x0, x22
	mov	x2, x24
	mov	x3, x25
	mov	x4, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #1368]  // sel performSelector:withObject:afterDelay:
	adrp	x8, #1802240
	ldr	d0, [x8, #1568]
	mov	x0, x22
	mov	x2, x25
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3670016
	ldr	x0, [x8, #2616]
	adrp	x8, #3645440
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #3411968  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3293184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La8b80
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
La8b80:
	bl	imp___stack_chk_fail

// @function a8b84   
sub_a8b84:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3293184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldr	x8, [x19, #32]
	str	x8, [sp]
	adrp	x8, #3670016
	ldr	x0, [x8, #2592]
	adrp	x8, #3645440
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #296]  // sel toggleDisclosure:key:rows:
	adrp	x3, #3436544  // str "myBadges"
	add	x3, x3, #2496
	mov	x0, x20
	mov	x2, x21
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #3293184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La8c58
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret
La8c58:
	bl	imp___stack_chk_fail

// @function a8e48   
sub_a8e48:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	tbz	w20, #0, La8e94
	adrp	x0, #3436544  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e, \u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435"
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x21, x0
	mov	w25, #0
	mov	w24, #1
	b	La8ee0
La8e94:
	bl	sub_218640
	cbz	w0, La8ec8
	add	x0, x22, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	w2, #0
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	La8f20
La8ec8:
	adrp	x0, #3436544  // str "\u043d\u0435\u0442 \u0441\u0435\u0442\u0438: \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044e, \u043a\u043e\u0433\u0434\u0430 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x21, x0
	mov	w24, #0
	mov	w25, #1
La8ee0:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x0, x22, #40
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #3657728
	ldr	x1, [x8, #1032]  // sel setSubtitleOverride:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbnz	w25, La8f3c
	cbnz	w24, La8f48
La8f18:
	tbnz	w20, #0, La8f20
La8f1c:
	bl	sub_21c4cc
La8f20:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
La8f3c:
	mov	x0, x21
	bl	imp_objc_release
	cbz	w24, La8f18
La8f48:
	mov	x0, x21
	bl	imp_objc_release
	tbz	w20, #0, La8f1c
	b	La8f20

// @function a9440   
sub_a9440:
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	adrp	x8, #3289088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #3665920
	ldr	x0, [x24, #2928]
	adrp	x8, #3641344
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #1776]  // sel setMyOwnGradient:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, La9520
	ldr	x0, [x24, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #464]  // sel nickGradientOn
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, La9520
	ldr	x0, [x24, #2928]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #3280]  // sel setNickGradientOn:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
La9520:
	adrp	x8, #3665920
	ldr	x0, [x8, #2616]
	adrp	x8, #3641344
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #3407872  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #3432448  // str "\u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"
	add	x0, x0, #2560
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x21, x20, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #1032]  // sel setSubtitleOverride:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3432448  // str "ng"
	add	x8, x8, #2784
	str	x8, [sp, #56]
	cbz	x19, La95c4
	mov	w25, #0
	mov	x22, x19
	b	La95e8
La95c4:
	adrp	x8, #3665920
	ldr	x0, [x8, #3320]
	adrp	x8, #3645440
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w25, #1
La95e8:
	str	x22, [sp, #64]
	adrp	x8, #3665920
	ldr	x0, [x8, #2584]
	adrp	x8, #3641344
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #64
	add	x3, sp, #56
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3289088
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1798144
	ldr	d0, [x8, #1600]
	adr	x8, #204
	nop
	adrp	x9, #3358720
	add	x9, x9, #2672
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x26, sp, #8
	add	x23, x26, #32
	add	x1, x20, #40
	mov	x0, x23
	bl	imp_objc_copyWeak
	add	x20, x26, #40
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x24
	bl	sub_219ed0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w25, La9688
	mov	x0, x22
	bl	imp_objc_release
La9688:
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #3289088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La96d4
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	add	sp, sp, #160
	ret
La96d4:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function a96f8   
sub_a96f8:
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
	tbz	w20, #0, La9774
	adrp	x8, #3665920
	ldr	x0, [x8, #3240]
	adrp	x8, #3641344
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3645440
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #3432448  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e, \u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435"
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x22, x0
	mov	w24, #0
	mov	w25, #1
	b	La97f0
La9774:
	bl	sub_218640
	cbz	w0, La97a8
	add	x0, x21, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	w2, #0
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	La9830
La97a8:
	adrp	x8, #3665920
	ldr	x0, [x8, #3240]
	adrp	x8, #3641344
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #3645440
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	w24, #1
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #3432448  // str "\u043d\u0435\u0442 \u0441\u0435\u0442\u0438: \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044e, \u043a\u043e\u0433\u0434\u0430 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x22, x0
	mov	w25, #0
La97f0:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #1032]  // sel setSubtitleOverride:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbnz	w24, La984c
	cbnz	w25, La9858
La9828:
	tbnz	w20, #0, La9830
La982c:
	bl	sub_21c4cc
La9830:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
La984c:
	mov	x0, x22
	bl	imp_objc_release
	cbz	w25, La9828
La9858:
	mov	x0, x22
	bl	imp_objc_release
	tbz	w20, #0, La982c
	b	La9830

// @function a9868   
sub_a9868:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3289088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldr	x8, [x19, #32]
	str	x8, [sp]
	adrp	x8, #3665920
	ldr	x0, [x8, #2592]
	adrp	x8, #3641344
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3653632
	ldr	x1, [x8, #296]  // sel toggleDisclosure:key:rows:
	adrp	x3, #3432448  // str "ownGrad"
	add	x3, x3, #2752
	mov	x0, x20
	mov	x2, x21
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	adrp	x9, #3289088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	La993c
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret
La993c:
	bl	imp___stack_chk_fail

// @function aa5d4   
sub_aa5d4:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #3284992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x24, #3661824
	ldr	x0, [x24, #2928]
	adrp	x8, #3637248
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3637248
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3641344
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #1808]  // sel setPickedGradient:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3645440
	ldr	x1, [x8, #3280]  // sel setNickGradientOn:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #1760]  // sel myOwnGradient
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, Laa7a0
	ldr	x0, [x24, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3649536
	ldr	x1, [x8, #1776]  // sel setMyOwnGradient:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3428352  // str "ng"
	add	x8, x8, #2784
	str	x8, [sp, #8]
	adrp	x8, #3661824
	ldr	x0, [x8, #3320]
	adrp	x8, #3641344
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x8, #3661824
	ldr	x0, [x8, #2584]
	adrp	x8, #3637248
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, #0
	bl	sub_219ed0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Laa7a0:
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3645440
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3661824
	ldr	x0, [x8, #2616]
	adrp	x8, #3637248
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3645440
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #3403776  // str "CLDSocialChanged"
	add	x2, x2, #3232
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3284992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Laa830
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
Laa830:
	bl	imp___stack_chk_fail

// @function ab2a4   
sub_ab2a4:
	ret

// @function ab2a8   
sub_ab2a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3657728
	ldr	x0, [x8, #3200]
	adrp	x8, #3641344
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d2, #30.00000000
	fmov	d4, #7.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3641344
	ldr	x1, [x8, #1616]  // sel addClip
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	cbz	x0, Lab32c
	adrp	x8, #3637248
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d2, #30.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
Lab32c:
	adrp	x8, #3657728
	ldr	x0, [x8, #2640]
	adrp	x8, #3633152
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	fmov	d2, #30.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_UIRectFill

// @function ab39c   
sub_ab39c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3641344
	ldr	x1, [x8, #4016]  // sel appIconIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3657728
	ldr	x0, [x8, #2992]
	adrp	x8, #3637248
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x24, xzr, x23, eq
	adrp	x8, #3280896
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1789952
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #160
	nop
	adrp	x9, #3350528
	add	x9, x9, #2800
	stp	x8, x9, [sp, #16]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #32]
	mov	x8, sp
	add	x22, x8, #40
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_copyWeak
	adrp	x8, #3641344
	ldr	x1, [x8, #4048]  // sel setAlternateIconName:completionHandler:
	mov	x3, sp
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ab4fc   
sub_ab4fc:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3280896
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1789952
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #140
	nop
	adrp	x9, #3350528
	add	x9, x9, #512
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	add	x8, sp, #8
	add	x21, x8, #48
	add	x19, x19, #40
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_copyWeak
	adrp	x0, #3280896
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function ab5c4   
sub_ab5c4:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #32]
	cbz	x8, Lab604
	adrp	x9, #3657728
	ldr	x0, [x9, #2560]
	adrp	x9, #3633152
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3407872  // str "app icon: %@"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	b	Lab644
Lab604:
	adrp	x8, #3657728
	ldr	x0, [x8, #2568]
	adrp	x8, #3633152
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3633152
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3407872  // str "app.icon"
	add	x3, x3, #1472
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Lab644:
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3641344
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function ab71c   
sub_ab71c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3645440
	ldr	x1, [x8, #1824]  // sel shareIconProfileWithImage:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function ab954   
sub_ab954:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3657728
	ldr	x0, [x8, #2664]
	adrp	x8, #3633152
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, Laba18
	adrp	x8, #3280896
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1789952
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #120
	nop
	adrp	x9, #3350528
	add	x9, x9, #2848
	stp	x8, x9, [sp, #24]
	ldrb	w8, [x20, #40]
	strb	w8, [sp, #56]
	add	x8, sp, #8
	add	x21, x8, #40
	add	x1, x20, #32
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #3280896
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
Laba18:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function aba34   
sub_aba34:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldrb	w21, [x0, #48]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3645440
	add	x8, x8, #1824
	ldr	x2, [x19, #32]
	adrp	x9, #3645440
	add	x9, x9, #1704
	cmp	w21, #0
	csel	x8, x8, x9, eq
	ldr	x1, [x8]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function ac1e8   
sub_ac1e8:
	stp	d11, d10, [sp, #-80]!
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	d0, [x0, #40]
	adrp	x8, #1785856
	ldr	d1, [x8, #3336]
	ldr	x20, [x0, #32]
	adrp	x8, #3633152
	ldr	x21, [x8, #696]  // sel size
	fdiv	d11, d1, d0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d1, [x19, #40]
	fsub	d0, d0, d1
	fmov	d9, #-0.50000000
	fmul	d0, d0, d9
	fmul	d8, d11, d0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [x19, #40]
	fsub	d0, d1, d0
	fmul	d0, d0, d9
	fmul	d9, d11, d0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d10, d11, d0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d3, d11, d1
	adrp	x8, #3633152
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #80
	b	imp_objc_msgSend

// @function ac2ac   
sub_ac2ac:
	sub	sp, sp, #272
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	adrp	x8, #3276800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	cbnz	x1, Lac450
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	mov	x19, x0
	mov	w21, #1
	mov	w0, #2
	mov	w1, #1
	mov	w2, #0
	bl	imp_socket
	tbnz	w0, #31, Lac374
	mov	x20, x0
	stur	w21, [x29, #-92]
	sub	x3, x29, #92
	mov	w1, #65535
	mov	w2, #4
	mov	w4, #4
	bl	imp_setsockopt
	mov	x8, #528
	movk	x8, #127, lsl #32
	movk	x8, #256, lsl #48
	stp	x8, xzr, [x29, #-88]
	mov	w8, #16
	stur	w8, [x29, #-96]
	sub	x1, x29, #88
	mov	x0, x20
	mov	w2, #16
	bl	imp_bind
	cbnz	w0, Lac36c
	mov	x0, x20
	mov	w1, #4
	bl	imp_listen
	cbnz	w0, Lac36c
	sub	x1, x29, #88
	sub	x2, x29, #96
	mov	x0, x20
	bl	imp_getsockname
	cbz	w0, Lac484
Lac36c:
	mov	x0, x20
	bl	imp_close
Lac374:
	mov	w23, #0
Lac378:
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, Lac434
	adrp	x8, #3653632
	ldr	x19, [x8, #2792]
	nop
	ldr	x0, [x8, #2632]
	adrp	x8, #3633152
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x23, [sp]
	adrp	x2, #3424256  // str "http://127.0.0.1:%d/skytok-icon.mobileconfig"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3629056
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x0, [x8, #2992]
	adrp	x8, #3633152
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3276800
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #3637248
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x2, x19
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	Lac450
Lac434:
	adrp	x8, #3653632
	ldr	x0, [x8, #2560]
	adrp	x8, #3629056
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3424256  // str "icon profile: no local port"
	add	x2, x2, #448
	bl	imp_objc_msgSend
Lac450:
	ldur	x8, [x29, #-72]
	adrp	x9, #3276800
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lac5bc
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	add	sp, sp, #272
	ret
Lac484:
	ldurh	w8, [x29, #-86]
	rev	w8, w8
	lsr	w23, w8, #16
	adrp	x8, #3653632
	ldr	x0, [x8, #2992]
	adrp	x8, #3633152
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x24, sp, #128
	stp	xzr, x24, [sp, #128]
	adrp	x8, #1785856
	ldr	d0, [x8, #2280]
	str	d0, [sp, #144]
	adrp	x25, #3276800
	ldr	x25, [x25, #768]
	str	x25, [sp, #88]
	nop
	ldr	d0, [x8, #1808]
	adr	x8, #76572
	nop
	adrp	x9, #3276800
	add	x9, x9, #3664
	str	d0, [sp, #96]
	stp	x8, x9, [sp, #104]
	str	w20, [sp, #120]
	adrp	x8, #3641344
	ldr	x1, [x8, #2296]  // sel beginBackgroundTaskWithName:expirationHandler:
	adrp	x2, #3428352  // str "cld.iconProfile"
	add	x2, x2, #3744
	add	x3, sp, #88
	bl	imp_objc_msgSend
	str	x0, [sp, #152]
	mov	w0, #25
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x25, [sp, #16]
	adrp	x8, #1785856
	ldr	d0, [x8, #1600]
	str	d0, [sp, #24]
	adr	x8, #76484
	nop
	adrp	x9, #3346432
	add	x9, x9, #4064
	stp	x8, x9, [sp, #32]
	str	w20, [sp, #80]
	adrp	x8, #3424256  // str "application/x-apple-aspen-config"
	add	x8, x8, #416
	str	x8, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	stp	x0, x21, [sp, #56]
	str	x24, [sp, #72]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	add	x1, sp, #16
	mov	x0, x22
	bl	imp_dispatch_async
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #128
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	Lac378
Lac5bc:
	bl	imp___stack_chk_fail

// @function aca10   
sub_aca10:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #656
	str	x0, [sp, #16]
	adrp	x8, #3276800
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3653632
	ldr	x0, [x8, #2608]
	adrp	x8, #3629056
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	adrp	x21, #3653632
	ldr	x0, [x21, #2784]
	adrp	x8, #3629056
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x21, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	ldr	x0, [x21, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #3629056
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	sub	x3, x29, #224
	str	x0, [sp, #168]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #192]
	cbz	x0, Laceac
	mov	x26, x0
	ldr	x8, [sp, #336]
	ldr	x27, [x8]
Lacb0c:
	mov	x24, #0
	adrp	x8, #3633152
	ldr	x28, [x8, #2408]  // sel uid
	adrp	x8, #3629056
	ldr	x25, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3928]
	str	x8, [sp, #200]
	adrp	x8, #3641344
	ldr	x9, [x8, #1872]  // sel status
	nop
	ldr	x8, [x8, #1880]
	stp	x8, x9, [sp, #176]
	adrp	x8, #3629056
	ldr	x9, [x8, #3936]  // sel addObject:
	adrp	x8, #3641344
	ldr	x8, [x8, #1888]  // sel username
	stp	x8, x9, [sp, #152]
	adrp	x8, #3629056
	ldr	x9, [x8, #3912]  // sel stringByAppendingString:
	adrp	x8, #3641344
	ldr	x8, [x8, #1896]  // sel nickname
	stp	x8, x9, [sp, #96]
	adrp	x8, #3629056
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #88]
	adrp	x8, #3633152
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #3641344
	ldr	x8, [x8, #1904]  // sel isConsented:
	stp	x8, x9, [sp, #120]
	adrp	x8, #3629056
	ldr	x8, [x8, #2728]  // sel numberWithBool:
	str	x8, [sp, #112]
Lacb94:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lacbac
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
Lacbac:
	ldr	x8, [sp, #328]
	ldr	x22, [x8, x24, lsl #3]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, Laccd4
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	ldr	x1, [sp, #200]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w21, #0, Lace80
	mov	x0, x22
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.eq	Lace80
	mov	x0, x22
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	Lace80
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #160]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldr	x20, [sp, #152]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, Lacce0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3379200  // str "@"
	add	x0, x0, #2912
	ldr	x1, [sp, #104]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	Lacda4
Laccd4:
	mov	x0, x19
	bl	imp_objc_release
	b	Lace80
Lacce0:
	mov	x0, x22
	ldr	x23, [sp, #96]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, Lacd58
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x20, [sp, #80]
	mov	x0, x20
	ldr	x1, [sp, #88]
	str	x2, [sp, #64]
	bl	imp_objc_msgSend
	tbz	w0, #0, Lacd7c
	mov	w20, #1
	b	Lacd5c
Lacd58:
	mov	w20, #0
Lacd5c:
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	w20, Lacd94
	b	Lacda4
Lacd7c:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lacd94:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
Lacda4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x19, [x8, #2632]
	mov	x0, x22
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	stp	x23, x0, [sp]
	mov	x0, x19
	ldr	x1, [sp, #128]
	adrp	x2, #3424256  // str "%@ \u00b7 \ud83d\udd25 %ld"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #144]
	ldr	x21, [sp, #160]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x19, [x8, #2576]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #120]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #136]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #192]
Lace80:
	add	x24, x24, #1
	cmp	x24, x26
	b.lo	Lacb94
	add	x2, sp, #320
	sub	x3, x29, #224
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Lacb0c
Laceac:
	ldr	x19, [sp, #168]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	adrp	x8, #3629056
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, Lacef4
	adrp	x8, #3276800
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x28, x0
	ldr	x27, [sp, #72]
	b	Lacf14
Lacef4:
	adrp	x8, #3641344
	ldr	x1, [x8, #1912]  // sel knownUIDs
	ldr	x27, [sp, #72]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lacf14:
	add	x2, sp, #256
	add	x3, sp, #384
	mov	x0, x28
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #200]
	cbz	x0, Lad350
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	str	x8, [sp, #184]
	adrp	x22, #3653632
	str	x28, [sp, #80]
Lacf48:
	mov	x21, #0
	adrp	x8, #3629056
	ldr	x20, [x8, #3928]  // sel containsObject:
	nop
	ldr	x8, [x8, #2832]
	str	x8, [sp, #152]
	adrp	x8, #3633152
	ldr	x9, [x8, #1664]  // sel valueForKey:
	adrp	x8, #3629056
	ldr	x8, [x8, #2800]  // sel objectForKey:
	stp	x8, x9, [sp, #48]
	adrp	x8, #3629056
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #3633152
	ldr	x8, [x8, #456]  // sel objectForKeyedSubscript:
	str	x8, [sp, #176]
	adrp	x8, #3629056
	ldr	x8, [x8, #2824]  // sel integerValue
	str	x8, [sp, #128]
	adrp	x8, #3629056
	ldr	x24, [x8, #3936]  // sel addObject:
	nop
	ldr	x9, [x8, #2944]
	nop
	ldr	x8, [x8, #3912]
	str	x8, [sp, #64]
	adrp	x8, #3633152
	ldr	x10, [x8, #2632]  // sel nameForUID:
	nop
	ldr	x8, [x8, #352]
	stp	x8, x10, [sp, #32]
	adrp	x8, #3641344
	ldr	x8, [x8, #1904]  // sel isConsented:
	stp	x8, x9, [sp, #96]
	adrp	x8, #3629056
	ldr	x8, [x8, #2728]  // sel numberWithBool:
	str	x8, [sp, #88]
	stp	x26, x25, [sp, #112]
	str	x20, [sp, #160]
Lacfec:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #184]
	cmp	x8, x9
	b.eq	Lad008
	mov	x0, x28
	bl	imp_objc_enumerationMutation
Lad008:
	ldr	x8, [sp, #264]
	ldr	x19, [x8, x21, lsl #3]
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lad320
	adrp	x20, #3420160  // str "contacts"
	add	x20, x20, #768
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	cbz	w0, Lad088
	mov	x0, x27
	ldr	x1, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #48]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	b	Lad08c
Lad088:
	mov	x23, #0
Lad08c:
	ldr	x0, [x22, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lad0ec
	mov	x0, x23
	ldr	x1, [sp, #176]
	adrp	x2, #3420160  // str "days"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x22, #1
	adrp	x22, #3649536
	b.lt	Lad310
Lad0ec:
	mov	x1, x24
	mov	x24, x27
	ldr	x0, [sp, #192]
	mov	x20, x22
	mov	x22, x1
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x27, [sp, #176]
	cbz	w0, Lad194
	mov	x0, x23
	mov	x1, x27
	adrp	x28, #3420160  // str "username"
	add	x28, x28, #832
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3649536
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lad1a0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	Lad1a4
Lad194:
	mov	x28, #0
	mov	x27, x24
	b	Lad1b0
Lad1a0:
	mov	x28, #0
Lad1a4:
	mov	x27, x24
	mov	x0, x20
	bl	imp_objc_release
Lad1b0:
	mov	x24, x22
	mov	x0, x28
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	ldp	x26, x25, [sp, #112]
	adrp	x22, #3649536
	cbz	x0, Lad1e0
	adrp	x0, #3375104  // str "@"
	add	x0, x0, #2912
	ldr	x1, [sp, #64]
	mov	x2, x28
	b	Lad1ec
Lad1e0:
	mov	x0, x27
	ldr	x1, [sp, #40]
	mov	x2, x19
Lad1ec:
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lad29c
	mov	x0, x23
	ldr	x1, [sp, #176]
	adrp	x2, #3420160  // str "days"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x27
	ldr	x27, [sp, #72]
	bl	imp_objc_release
	cmp	x22, #0
	b.le	Lad29c
	adrp	x8, #3649536
	ldr	x0, [x8, #2632]
	stp	x20, x22, [sp]
	ldr	x1, [sp, #32]
	adrp	x2, #3420160  // str "%@ \u00b7 \ud83d\udd25 %ld"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #144]
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	Lad2ac
Lad29c:
	ldr	x0, [sp, #144]
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
Lad2ac:
	adrp	x8, #3649536
	ldr	x22, [x8, #2576]
	mov	x0, x27
	ldr	x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #136]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x28, [sp, #80]
	adrp	x22, #3649536
Lad310:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #192]
	ldr	x20, [sp, #160]
Lad320:
	add	x21, x21, #1
	ldr	x8, [sp, #200]
	cmp	x21, x8
	b.lo	Lacfec
	add	x2, sp, #256
	add	x3, sp, #384
	mov	x0, x28
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #200]
	cbnz	x0, Lacf48
Lad350:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x8, [sp, #16]
	add	x21, x8, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	cbz	x0, Lad46c
	mov	x19, x0
	adrp	x8, #3649536
	ldr	x22, [x8, #2728]
	adrp	x0, #3411968  // str "\u041a\u043e\u043c\u0443 \u043f\u0440\u043e\u0434\u043b\u0435\u0432\u0430\u0442\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3420160  // str "\u0432\u043a\u043b \u2014 \u043f\u0440\u043e\u0434\u043b\u0435\u0432\u0430\u0442\u044c \u043e\u0433\u043e\u043d\u0451\u043a \u044d\u0442\u043e\u043c\u0443 \u0447\u0435\u043b\u043e\u0432\u0435\u043a\u0443"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x23
	mov	x23, x0
	adrp	x0, #3420160  // str "\u041f\u0443\u0441\u0442\u043e. \u0427\u0435\u043b\u043e\u0432\u0435\u043a \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c, \u043a\u043e\u0433\u0434\u0430 TikTok \u043f\u043e\u043a\u0430\u0436\u0435\u0442 \u043e\u0433\u043e\u043d\u0451\u043a \u0441 \u043d\u0438\u043c \u0432 \u0447\u0430\u0442\u0435."
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3272704
	ldr	x8, [x8, #768]
	str	x8, [sp, #208]
	adrp	x8, #1781760
	ldr	d0, [x8, #1600]
	str	d0, [sp, #216]
	adr	x8, #268
	nop
	adrp	x9, #3342336
	add	x9, x9, #2000
	stp	x8, x9, [sp, #224]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #240]
	add	x26, sp, #208
	add	x25, x26, #40
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3629056
	ldr	x1, [x8, #3784]  // sel showSwitchListFrom:title:subtitle:items:states:emptyText:onToggle:
	str	x26, [sp]
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	ldp	x6, x5, [sp, #136]
	mov	x7, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x23, [sp, #192]
Lad46c:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3272704
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lad4cc
	add	sp, sp, #656
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
Lad4cc:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ad4e8   
sub_ad4e8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #3649536
	ldr	x0, [x8, #2608]
	adrp	x8, #3624960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x21, #32]
	adrp	x8, #3624960
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x1, [x8, #1920]  // sel setConsented:forUID:
	mov	x0, x22
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x0, x21, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function ad958   
sub_ad958:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function adcb4   
sub_adcb4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	cmp	x1, #2
	b.eq	Ladd7c
	cmp	x1, #1
	b.eq	Laddcc
	cbnz	x1, Ladd68
	adrp	x8, #3649536
	ldr	x0, [x8, #2608]
	adrp	x8, #3624960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3272704
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1781760
	ldr	d0, [x8, #1600]
	adr	x8, #324
	nop
	adrp	x9, #3342336
	add	x9, x9, #2944
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	add	x1, x19, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3637248
	ldr	x1, [x8, #1928]  // sel reloadAllStreaksWithPagination:completion:
	add	x3, sp, #8
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
Ladd68:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
Ladd7c:
	adrp	x8, #3649536
	ldr	x0, [x8, #2608]
	adrp	x8, #3624960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x1, [x8, #1944]  // sel clearJournal
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	b	Lade28
Laddcc:
	ldr	x0, [x19, #32]
	adrp	x8, #3624960
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3371008  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3649536
	ldr	x0, [x8, #3248]
	adrp	x8, #3629056
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3629056
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Lade28:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_release
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ade58   
sub_ade58:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3649536
	ldr	x0, [x8, #2608]
	adrp	x8, #3624960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3637248
	ldr	x1, [x8, #1936]  // sel diagnosticReport
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3637248
	ldr	x1, [x8, #1488]  // sel saveDiagnostic:name:
	adrp	x3, #3420160  // str "skytok-streak.txt"
	add	x3, x3, #1120
	mov	x0, x19
	mov	x2, x21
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

// @function ae3fc   
sub_ae3fc:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x23, x2
	mov	x25, x1
	mov	x19, x0
	adrp	x26, #3645440
	ldr	x0, [x26, #2568]
	adrp	x8, #3620864
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x21, #3407872  // str "hide.topTabs"
	add	x21, x21, #1760
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3645440
	ldr	x24, [x8, #3096]
	nop
	ldr	x0, [x8, #2592]
	adrp	x8, #3620864
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3268608
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x2, x20, x8, ne
	adrp	x8, #3624960
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3620864
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3624960
	add	x8, x8, #3776
	adrp	x9, #3620864
	add	x9, x9, #3936
	cmp	w23, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x26, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3624960
	ldr	x1, [x8, #3800]  // sel allObjects
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3629056
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function aea58   
sub_aea58:
	sub	sp, sp, #176
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	cmp	x1, #9
	b.hi	Laed30
	mov	x19, x0
	adrp	x8, #1781760
	add	x8, x8, #884
	adr	x9, #16
	ldrb	w10, [x8, x1]
	add	x9, x9, x10, lsl #2
	br	x9
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #1952]  // sel logReport
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3645440
	ldr	x0, [x8, #3248]
	adrp	x8, #3624960
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3624960
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	Laeca0
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #1960]  // sel shareLogs
	b	Laec9c
	adrp	x8, #3645440
	ldr	x0, [x8, #2560]
	adrp	x8, #3633152
	ldr	x1, [x8, #1968]  // sel clear
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	add	sp, sp, #176
	b	imp_objc_msgSend
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #1976]  // sel shareUISnapshot
	b	Laec9c
	adrp	x8, #3268608
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-72]
	adrp	x8, #1777664
	ldr	d0, [x8, #1600]
	adr	x8, #512
	nop
	adrp	x9, #3338240
	add	x9, x9, #2992
	stur	d0, [x29, #-64]
	stp	x8, x9, [x29, #-56]
	sub	x8, x29, #72
	add	x20, x8, #32
	add	x1, x19, #32
	mov	x0, x20
	bl	imp_objc_copyWeak
	sub	x0, x29, #72
	bl	sub_1a9b68
	b	Laed28
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #1992]  // sel shareDeveloperReport
	b	Laec9c
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #2000]  // sel copyDeveloperReport
	b	Laec9c
	adrp	x8, #3645440
	ldr	x0, [x8, #2568]
	adrp	x8, #3620864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldrb	w8, [x19, #40]
	cmp	w8, #0
	cset	w2, eq
	adrp	x8, #3620864
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3416064  // str "debug.flex"
	add	x3, x3, #1600
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldrb	w8, [x19, #40]
	cbnz	w8, Laed30
	mov	x0, #0
	mov	w1, #25856
	movk	w1, #7629, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #3268608
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x8, #1777664
	ldr	d0, [x8, #1600]
	adr	x8, #376
	nop
	adrp	x9, #3268608
	add	x9, x9, #2176
	str	d0, [sp, #56]
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x21, x8, #32
	add	x1, x19, #32
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x1, #3268608
	ldr	x1, [x1, #808]
	add	x2, sp, #48
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x21
	b	Laed2c
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #2008]  // sel removeCustomFont
Laec9c:
	bl	imp_objc_msgSend
Laeca0:
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	add	sp, sp, #176
	b	imp_objc_release
	add	x21, x19, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3268608
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1777664
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #604
	nop
	adrp	x9, #3268608
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3633152
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #8
	mov	x0, x19
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
Laed28:
	mov	x0, x20
Laed2c:
	bl	imp_objc_destroyWeak
Laed30:
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	add	sp, sp, #176
	ret
	b	Laed48
Laed48:
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function aed60   
sub_aed60:
	cbz	x1, Laedb4
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3633152
	ldr	x1, [x8, #1984]  // sel shareFile:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
Laedb4:
	ret

// @function aedb8   
sub_aedb8:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3268608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #3645440
	ldr	x21, [x8, #2728]
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3416064  // str "\u0424\u043b\u0435\u043a\u0441 \u0432\u043a\u043b\u044e\u0447\u0451\u043d"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3416064  // str "\u041d\u0430\u0436\u043c\u0438 \u043a\u0440\u0443\u0436\u043e\u043a, \u043f\u043e\u0442\u043e\u043c \u043b\u044e\u0431\u043e\u0439 \u044d\u043b\u0435\u043c\u0435\u043d\u0442 \u2014 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0435\u0433\u043e \u0430\u0434\u0440\u0435\u0441, \u00ab\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c\u00bb \u2014 \u0438 \u043f\u0440\u0438\u0448\u043b\u0438 \u0435\u0433\u043e. \u0423\u0434\u0435\u0440\u0436\u0438 \u043a\u0440\u0443\u0436\u043e\u043a \u2014 \u0436\u0443\u0440\u043d\u0430\u043b \u043c\u043e\u0434\u0430 \u0438 \u0441\u0435\u0442\u044c. \u041a\u0440\u0443\u0436\u043e\u043a \u043c\u043e\u0436\u043d\u043e \u043f\u0435\u0440\u0435\u0442\u0430\u0441\u043a\u0438\u0432\u0430\u0442\u044c."
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3375104  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]
	adrp	x26, #3645440
	ldr	x0, [x26, #2592]
	adrp	x8, #3620864
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3375104  // str "checkmark"
	add	x8, x8, #256
	str	x8, [sp, #8]
	ldr	x0, [x26, #2592]
	add	x2, sp, #8
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3624960
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3338240
	add	x8, x8, #3040
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x22
	mov	x5, x25
	mov	x6, x24
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3268608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Laef34
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
Laef34:
	bl	imp___stack_chk_fail

// @function aef38   
sub_aef38:
	ret

// @function aef3c   
sub_aef3c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	sub_175e40
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function af12c   
sub_af12c:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #512
	adrp	x8, #3264512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #3641344
	ldr	x0, [x8, #2880]
	adrp	x8, #3620864
	ldr	x1, [x8, #1936]  // sel stringWithString:
	adrp	x2, #3411968  // str "skytok UI dump (whole screen)\n"
	add	x2, x2, #2016
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	xzr, [sp, #232]
	adrp	x8, #3678208
	str	wzr, [x8, #3904]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	adrp	x8, #3641344
	ldr	x0, [x8, #2992]
	adrp	x8, #3620864
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3616768
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #240
	str	x21, [sp, #64]
	mov	x0, x21
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Laf410
	mov	x21, x0
	ldr	x8, [sp, #176]
	adrp	x22, #3641344
	ldr	x23, [x8]
	str	x23, [sp, #32]
Laf21c:
	mov	x25, #0
	adrp	x8, #3616768
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #3620864
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x26, [sp, #40]
	str	x21, [sp, #56]
Laf240:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Laf258
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
Laf258:
	ldr	x8, [sp, #168]
	ldr	x20, [x8, x25, lsl #3]
	ldr	x0, [x22, #3000]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Laf3e4
	str	x25, [sp, #72]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x20
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #96
	add	x3, sp, #240
	str	x0, [sp, #88]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Laf3cc
	mov	x28, x0
	ldr	x8, [sp, #112]
	ldr	x23, [x8]
Laf2cc:
	mov	x27, #0
	adrp	x8, #3620864
	ldr	x20, [x8, #1432]  // sel windowLevel
	nop
	ldr	x26, [x8, #1464]
	nop
	ldr	x22, [x8, #424]
Laf2e8:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	Laf300
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
Laf300:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x27, lsl #3]
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #3358720  // str ""
	add	x8, x8, #2368
	adrp	x9, #3411968  // str " HIDDEN"
	add	x9, x9, #2080
	csel	x8, x9, x8, ne
	str	x8, [sp, #16]
	str	d8, [sp, #8]
	str	x21, [sp]
	mov	x0, x19
	mov	x1, x22
	adrp	x2, #3411968  // str "== %@ level=%.0f%@\n"
	add	x2, x2, #2048
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Laf3a4
	add	x3, sp, #232
	mov	x0, x25
	mov	w1, #0
	mov	x2, x19
	bl	sub_af5e8
Laf3a4:
	add	x27, x27, #1
	cmp	x27, x28
	b.lo	Laf2e8
	add	x2, sp, #96
	add	x3, sp, #240
	ldp	x1, x0, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, Laf2cc
Laf3cc:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldp	x26, x21, [sp, #48]
	adrp	x22, #3641344
	ldr	x23, [sp, #32]
	ldr	x25, [sp, #72]
Laf3e4:
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	Laf240
	add	x2, sp, #160
	sub	x3, x29, #240
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, Laf21c
Laf410:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3264512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Laf458
	mov	x0, x19
	add	sp, sp, #512
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_autoreleaseReturnValue
Laf458:
	bl	imp___stack_chk_fail

// @function af5e4   
sub_af5e4:
	ret

// @function af5e8   
sub_af5e8:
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
	sub	sp, sp, #496
	mov	x21, x3
	mov	x20, x2
	mov	x24, x1
	adrp	x8, #3264512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cmp	w24, #45
	b.gt	Lb00c8
	ldr	x8, [x21]
	cmp	x8, #1500
	b.hi	Lb00c8
	adrp	x8, #3616768
	ldr	x28, [x8, #2928]  // sel class
	mov	x0, x27
	bl	imp_objc_retain
	mov	x23, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3620864
	ldr	x25, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3366912  // str "CLD"
	add	x2, x2, #768
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x19, #3616768
	cbz	w26, Laf6dc
	ldr	x1, [x19, #3008]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1777664
	ldr	d0, [x8, #552]
	fcmp	d8, d0
	b.le	Laf804
	b	Lb00c8
Laf6dc:
	stp	x27, x24, [sp, #240]
	adrp	x8, #3620864
	ldr	x1, [x8, #1592]  // sel nextResponder
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3641344
	ldr	x0, [x8, #3008]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3616768
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, Laf788
	adrp	x8, #3624960
	ldr	x1, [x8, #2920]  // sel viewControllers
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3616768
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x19
	mov	x19, x28
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x26, x28
	mov	x28, x19
	mov	x19, x24
Laf788:
	adrp	x8, #3641344
	ldr	x0, [x8, #3104]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, Laf7f8
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #3366912  // str "CLD"
	add	x2, x2, #768
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldp	x27, x24, [sp, #240]
	tbz	w25, #0, Laf804
	b	Lb00c8
Laf7f8:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x27, x24, [sp, #240]
Laf804:
	ldr	x1, [x19, #3008]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #3620864
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectGetMaxY
	fmov	d12, #1.00000000
	fcmp	d11, d12
	b.mi	Lb00c8
	fcmp	d0, #0.0
	b.mi	Lb00c8
	fcmp	d10, d12
	b.mi	Lb00c8
	stp	xzr, xzr, [sp, #336]
	stp	xzr, xzr, [sp, #320]
	adrp	x8, #3620864
	ldr	x1, [x8, #1536]  // sel backgroundColor
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #344
	add	x3, sp, #336
	add	x4, sp, #328
	add	x5, sp, #320
	bl	imp_objc_msgSend
	adrp	x9, #3641344
	adrp	x11, #3620864
	adrp	x8, #3358720  // str ""
	add	x8, x8, #2368
	str	x27, [sp, #240]
	cbz	w0, Laf90c
	ldr	x0, [x9, #2632]
	ldr	d0, [sp, #344]
	adrp	x8, #1773568
	ldr	d1, [x8, #3168]
	fmul	d0, d0, d1
	fcvtzs	w8, d0
	ldr	d0, [sp, #336]
	fmul	d0, d0, d1
	fcvtzs	w9, d0
	ldr	d0, [sp, #328]
	fmul	d0, d0, d1
	fcvtzs	w10, d0
	ldr	d0, [sp, #320]
	ldr	x1, [x11, #352]
	str	d0, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
	adrp	x2, #3416064  // str " bg=%02X%02X%02X/%.2f"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	b	Laf910
Laf90c:
	str	x8, [sp, #208]
Laf910:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3616768
	ldr	x25, [x8, #3600]  // sel text
	nop
	ldr	x27, [x8, #2832]
	mov	x0, x23
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, Laf958
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	Laf95c
Laf958:
	mov	x19, #0
Laf95c:
	adrp	x8, #3641344
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3616768
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	str	x19, [sp, #248]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, Laf998
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	str	xzr, [sp, #248]
Laf998:
	adrp	x0, #3416064  // str "textLayout"
	add	x0, x0, #3840
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, Laf9e0
	adrp	x8, #3620864
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3416064  // str "textLayout"
	add	x2, x2, #3840
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x19, x28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Laf9e8
Laf9e0:
	mov	x19, x28
	mov	x0, #0
Laf9e8:
	str	x0, [sp, #224]
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, Lafa24
	adrp	x8, #3620864
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #3362816  // str "text"
	add	x2, x2, #1984
	ldr	x0, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	Lafa28
Lafa24:
	mov	x28, #0
Lafa28:
	adrp	x8, #3641344
	ldr	x0, [x8, #3120]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lafabc
	adrp	x8, #3616768
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x28
	bl	imp_objc_msgSend
	cbz	x0, Lafabc
	adrp	x8, #3264512
	ldr	x8, [x8, #208]
	ldr	x2, [x8]
	adrp	x8, #3629056
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x0, x28
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x8, [sp, #248]
	cbnz	x8, Lafac0
	adrp	x8, #3620864
	ldr	x1, [x8, #384]  // sel string
	str	xzr, [sp, #248]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	b	Lafac0
Lafabc:
	mov	x25, #0
Lafac0:
	cbnz	x25, Lafb08
	ldr	x8, [sp, #248]
	cbz	x8, Lafb08
	adrp	x8, #3620864
	ldr	x22, [x8, #1608]  // sel font
	mov	x0, x23
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, Lafb04
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	Lafb08
Lafb04:
	mov	x25, #0
Lafb08:
	adrp	x8, #3641344
	ldr	x0, [x8, #3112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, Lafb98
	adrp	x8, #3641344
	ldr	x22, [x8, #2632]
	adrp	x8, #3629056
	ldr	x1, [x8, #2472]  // sel fontName
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #1616]  // sel pointSize
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #3620864
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp, #8]
	str	x26, [sp]
	adrp	x2, #3416064  // str " font=%@/%.0f"
	add	x2, x2, #3872
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	mov	x0, x26
	bl	imp_objc_release
	b	Lafba4
Lafb98:
	adrp	x8, #3358720  // str ""
	add	x8, x8, #2368
	str	x8, [sp, #232]
Lafba4:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
Lafbbc:
	ldr	x27, [sp, #248]
	adrp	x26, #3358720  // str ""
	add	x26, x26, #2368
	mov	x0, x23
	str	x19, [sp, #200]
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	adrp	x8, #3620864
	ldr	x25, [x8, #1464]  // sel isHidden
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #3411968  // str " HIDDEN"
	add	x8, x8, #2080
	cmp	w0, #0
	csel	x19, x8, x26, ne
	adrp	x8, #3620864
	ldr	x22, [x8, #1472]  // sel alpha
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d12
	adrp	x28, #3641344
	str	x25, [sp, #192]
	b.pl	Lafc74
	ldr	x25, [x28, #2632]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3620864
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #3416064  // str " a=%.2f"
	add	x2, x2, #3936
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]
	mov	w8, #1
	str	w8, [sp, #188]
	b	Lafc7c
Lafc74:
	str	wzr, [sp, #188]
	str	x26, [sp, #216]
Lafc7c:
	adrp	x8, #3616768
	ldr	x25, [x8, #2984]  // sel layer
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3620864
	ldr	x1, [x8, #4040]  // sel mask
	str	x0, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3416064  // str " MASK"
	add	x8, x8, #3968
	str	x0, [sp, #160]
	cmp	x0, #0
	csel	x8, x26, x8, eq
	str	x8, [sp, #144]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3624960
	ldr	x22, [x8, #1080]  // sel cornerRadius
	str	x0, [sp, #152]
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	str	x25, [sp, #128]
	str	x19, [sp, #176]
	b.le	Lafd94
	ldr	x19, [x28, #2632]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3629056
	ldr	x1, [x8, #2480]  // sel masksToBounds
	str	x0, [sp, #112]
	bl	imp_objc_msgSend
	adrp	x8, #3416064  // str "c"
	add	x8, x8, #4032
	cmp	w0, #0
	csel	x8, x8, x26, ne
	adrp	x9, #3620864
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp, #8]
	str	d12, [sp]
	adrp	x2, #3416064  // str " r=%.0f%@"
	add	x2, x2, #4000
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w8, #1
	str	w8, [sp, #140]
	b	Lafd98
Lafd94:
	str	wzr, [sp, #140]
Lafd98:
	ldr	x25, [x28, #2632]
	adrp	x8, #3616768
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	str	x27, [sp, #248]
	cbz	x0, Lafe24
	ldr	x28, [x28, #2632]
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #30
	mov	w8, #30
	csel	x2, x0, x8, lo
	adrp	x8, #3620864
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3620864
	ldr	x22, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #3420160  // str " '%@'"
	add	x2, x2, #0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	w19, #1
	b	Lafe38
Lafe24:
	mov	w19, #0
	adrp	x8, #3620864
	ldr	x22, [x8, #352]  // sel stringWithFormat:
	adrp	x28, #3358720  // str ""
	add	x28, x28, #2368
Lafe38:
	ldr	x8, [sp, #232]
	stp	x28, x8, [sp]
	adrp	x2, #3416064  // str "%@%@"
	add	x2, x2, #4064
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3620864
	ldr	x1, [x8, #424]  // sel appendFormat:
	stp	x26, x0, [sp, #88]
	ldr	x8, [sp, #144]
	ldr	x25, [sp, #208]
	stp	x25, x8, [sp, #72]
	ldp	x10, x9, [sp, #216]
	ldr	x8, [sp, #176]
	stp	x8, x10, [sp, #56]
	stp	d10, d11, [sp, #40]
	stp	d8, d9, [sp, #24]
	adrp	x8, #2678784
	add	x8, x8, #2508
	adrp	x2, #3416064  // str "%*s%@ (%.0f,%.0f %.0fx%.0f)%@%@%@%@%@%@\n"
	add	x2, x2, #3904
	stp	x8, x9, [sp, #8]
	str	x24, [sp]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	w19, Lafec8
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
Lafec8:
	ldr	w8, [sp, #140]
	cbz	w8, Lafee8
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
Lafee8:
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x27, [sp, #240]
	ldr	x19, [sp, #200]
	ldr	w8, [sp, #188]
	cbz	w8, Laff18
	ldr	x0, [sp, #216]
	bl	imp_objc_release
Laff18:
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x8, [x21]
	add	x8, x8, #1
	str	x8, [x21]
	mov	x0, x23
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lb00b0
	mov	x22, x24
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x19, #3678208
	ldr	w8, [x19, #3904]
	cmp	w8, #5
	b.gt	Laffdc
	adrp	x8, #3616768
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3420160  // str "TTKStoryAvatarView"
	add	x2, x2, #32
	mov	x0, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, Laffa4
	adrp	x8, #3620864
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #3420160  // str "AvatarRingView"
	add	x2, x2, #64
	mov	x0, x24
	bl	imp_objc_msgSend
	cbz	w0, Laffdc
Laffa4:
	ldr	w8, [x19, #3904]
	add	w8, w8, #1
	str	w8, [x19, #3904]
	mov	x0, x23
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	w1, w22, #1
	mov	x2, x20
	mov	x3, x21
	bl	sub_bf340
	b	Lb00a0
Laffdc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	adrp	x8, #3620864
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3612672
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	add	x3, sp, #352
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lb009c
	mov	x26, x0
	mov	x28, x27
	ldr	x8, [sp, #272]
	ldr	x19, [x8]
	add	w22, w22, #1
Lb0038:
	mov	x27, #0
Lb003c:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lb0054
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lb0054:
	ldr	x8, [sp, #264]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x22
	mov	x2, x20
	mov	x3, x21
	bl	sub_af5e8
	add	x27, x27, #1
	cmp	x27, x26
	b.lo	Lb003c
	add	x2, sp, #256
	add	x3, sp, #352
	mov	x0, x23
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Lb0038
	mov	x27, x28
Lb009c:
	ldr	x25, [sp, #208]
Lb00a0:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
Lb00b0:
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
Lb00c8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #3260416
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb011c
	add	sp, sp, #496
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
Lb011c:
	bl	imp___stack_chk_fail
	mov	x19, x28
	b	Lb0128
Lb0128:
	cmp	w1, #1
	b.ne	Lb0148
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	adrp	x8, #3354624  // str ""
	add	x8, x8, #2368
	str	x8, [sp, #232]
	b	Lafbbc
Lb0148:
	bl	imp__Unwind_Resume
	brk	#0x1
