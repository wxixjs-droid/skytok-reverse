// @function 22024c   
sub_22024c:
	mov	x8, x0
	ldr	x0, [x0, #32]
	cbz	x0, L220264
	ldr	x1, [x8, #40]
	ldr	x2, [x0, #16]
	br	x2
L220264:
	ret

// @function 220324   
sub_220324:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x3
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4362240
	ldr	x8, [x8, #184]
	cmn	x8, #1
	b.ne	L220458
	cbz	x19, L220470
L220384:
	ldr	x0, [x22, #32]
	adrp	x8, #2105344
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1990656  // str "/rec.json"
	add	x2, x2, #320
	bl	imp_objc_msgSend
	tbnz	w0, #0, L220428
	adrp	x26, #4362240
	ldr	x0, [x26, #176]
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_sync_enter
	ldr	x0, [x26, #176]
	ldr	x2, [x22, #32]
	adrp	x8, #2109440
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2121728
	ldr	x1, [x8, #2176]  // sel isEqualToData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbz	w25, #0, L220400
	mov	x0, x23
	bl	imp_objc_sync_exit
	b	L22050c
L220400:
	ldr	x0, [x26, #176]
	ldr	x3, [x22, #32]
	adrp	x8, #2109440
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_sync_exit
	mov	x0, x23
	bl	imp_objc_release
L220428:
	adrp	x8, #2129920
	ldr	x0, [x8, #2960]
	adrp	x8, #2113536
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L220474
L220458:
	adrp	x0, #4362240
	add	x0, x0, #184
	adrp	x1, #1843200
	add	x1, x1, #1328
	bl	imp_dispatch_once
	cbnz	x19, L220384
L220470:
	mov	x23, #0
L220474:
	adrp	x8, #2129920
	ldr	x0, [x8, #2584]
	adrp	x8, #2105344
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L22050c
	adrp	x8, #1753088
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #262544
	adr	x8, #232
	nop
	str	d0, [sp, #8]
	adrp	x9, #1753088
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	ldr	x0, [x22, #40]
	bl	imp_objc_retain
	stp	x0, x23, [sp, #32]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #1753088
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	b	L220510
L22050c:
	mov	x0, x23
L220510:
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 220560   
sub_220560:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2129920
	ldr	x0, [x8, #2912]
	adrp	x8, #2109440
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4362240
	ldr	x8, [x9, #176]
	str	x0, [x9, #176]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 22059c   
sub_22059c:
	ldp	x8, x1, [x0, #32]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 2205ac   
sub_2205ac:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x24, #2129920
	ldr	x0, [x24, #2568]
	adrp	x8, #2105344
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2105344
	ldr	x23, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1912832  // str "social.meCache"
	add	x2, x2, #2176
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #1990656  // str "social.recCache"
	add	x2, x2, #352
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4362240
	ldr	x8, [x8, #128]
	cbnz	x8, L22069c
	adrp	x8, #2129920
	ldr	x0, [x8, #2584]
	adrp	x8, #2105344
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L22069c
	adrp	x0, #4362240
	add	x0, x0, #128
	mov	x1, x22
	bl	imp_objc_storeStrong
L22069c:
	adrp	x8, #4362240
	ldr	x8, [x8, #152]
	cbnz	x8, L2206e4
	adrp	x8, #2129920
	ldr	x0, [x8, #2584]
	adrp	x8, #2105344
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L2206e4
	adrp	x0, #4362240
	add	x0, x0, #152
	mov	x1, x20
	bl	imp_objc_storeStrong
L2206e4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 220704   
sub_220704:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #1753088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	adrp	x8, #1753088
	ldr	x8, [x8, #1248]
	adrp	x9, #1753088
	ldr	x9, [x9, #1256]
	adrp	x10, #1753088
	ldr	x10, [x10, #1240]
	ldr	x8, [x8]
	ldr	x10, [x10]
	stp	x8, x10, [sp, #8]
	adrp	x8, #1990656  // str "skytok.social"
	add	x8, x8, #1056
	ldr	x9, [x9]
	stp	x9, x8, [sp, #32]
	adrp	x8, #1753088
	ldr	x8, [x8, #1192]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	str	x0, [sp, #48]
	adrp	x8, #2129920
	ldr	x19, [x8, #2584]
	adrp	x8, #2105344
	ldr	x20, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #32
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-40]
	adrp	x9, #1753088
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2207e4
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue
L2207e4:
	bl	imp___stack_chk_fail

// @function 2207e8   
sub_2207e8:
	sub	sp, sp, #192
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x22, x3
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2129920
	ldr	x0, [x8, #2808]
	adrp	x8, #2105344
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2105344
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L2208b0
	adrp	x8, #2105344
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	cbz	x19, L2208b8
L220880:
	adrp	x8, #2129920
	ldr	x0, [x8, #2960]
	adrp	x8, #2113536
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L2208bc
L2208b0:
	mov	x24, #0
	cbnz	x19, L220880
L2208b8:
	mov	x23, #0
L2208bc:
	adrp	x8, #2129920
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L220908
	adrp	x8, #2109440
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1851392  // str "error"
	add	x2, x2, #1568
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L22090c
L220908:
	mov	x25, #0
L22090c:
	adrp	x8, #2129920
	ldr	x0, [x8, #2560]
	ldp	x8, x9, [x21, #32]
	adrp	x10, #1847296  // str ""
	add	x10, x10, #2368
	cmp	x25, #0
	csel	x10, x10, x25, eq
	adrp	x11, #2105344
	ldr	x1, [x11, #2712]  // sel log:
	stp	x24, x10, [sp, #16]
	stp	x8, x9, [sp]
	adrp	x2, #1990656  // str "social: %@ %@ \u2192 %ld %@"
	add	x2, x2, #1088
	bl	imp_objc_msgSend
	adrp	x8, #1753088
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	nop
	ldr	d0, #261356
	adr	x8, #216
	nop
	adrp	x9, #1843200
	add	x9, x9, #1440
	str	d0, [sp, #40]
	stp	x8, x9, [sp, #48]
	str	x24, [sp, #104]
	str	x25, [sp, #64]
	ldr	x0, [x21, #48]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	ldr	x0, [x21, #56]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	ldr	x0, [x21, #64]
	bl	imp_objc_retain
	stp	x0, x22, [sp, #88]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #1753088
	ldr	x0, [x0, #808]
	add	x1, sp, #32
	bl	imp_dispatch_async
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	add	sp, sp, #192
	ret

// @function 220a30   
sub_220a30:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #72]
	adrp	x22, #2105344
	cmp	x8, #403
	b.ne	L220a78
	ldr	x0, [x19, #32]
	ldr	x1, [x22, #3512]
	adrp	x2, #1990656  // str "other_device"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	ldr	x8, [x19, #72]
	b	L220a7c
L220a78:
	mov	w0, #0
L220a7c:
	adrp	x9, #4362240
	strb	w0, [x9, #160]
	cmp	x8, #428
	b.ne	L220ac4
	ldr	x0, [x19, #32]
	ldr	x1, [x22, #3512]
	adrp	x2, #1933312  // str "verify"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	adrp	x8, #4362240
	strb	w0, [x8, #112]
	cbz	w0, L220acc
	ldr	x0, [x19, #40]
	cbz	x0, L220acc
	ldr	x8, [x19, #48]
	cbz	x8, L220acc
	bl	sub_221284
	b	L220acc
L220ac4:
	adrp	x8, #4362240
	strb	wzr, [x8, #112]
L220acc:
	ldr	x8, [x19, #72]
	cmp	x8, #200
	b.ne	L220b00
	adrp	x0, #1990656  // str "/me.json"
	add	x0, x0, #288
	adrp	x1, #1843200
	add	x1, x1, #880
	bl	sub_218680
	adrp	x0, #1990656  // str "/rec.json"
	add	x0, x0, #320
	adrp	x1, #1843200
	add	x1, x1, #912
	bl	sub_218680
L220b00:
	ldr	x20, [x19, #56]
	cbz	x20, L220b44
	ldr	x23, [x19, #72]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x22, [x22, #3512]
	adrp	x2, #1990656  // str "uid owned by another device"
	add	x2, x2, #1152
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220b5c
	adrp	x0, #1990656  // str "\u042d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0443\u0436\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a SkyTok \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 (\u0438\u043b\u0438 \u0434\u043e \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438). \u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0447\u0435\u0440\u0435\u0437 \u00ab\u042d\u043a\u0441\u043f\u043e\u0440\u0442 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a\u00bb \u0438\u043b\u0438 \u043f\u043e\u043f\u0440\u043e\u0441\u0438 \u0430\u0434\u043c\u0438\u043d\u0430 \u0441\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0443"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220b44:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret
L220b5c:
	adrp	x2, #1990656  // str "other_device"
	add	x2, x2, #1120
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220b88
	adrp	x0, #1990656  // str "\u042d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a SkyTok \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0438\u043b\u0438 \u0432 \u0434\u0440\u0443\u0433\u043e\u0439 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0435. \u041f\u043e\u043f\u0440\u043e\u0441\u0438 \u043f\u0435\u0440\u0435\u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0443 (\u0435\u0451 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0430\u044e\u0442 \u0430\u0434\u043c\u0438\u043d\u044b SkyTok) \u0438\u043b\u0438 \u0432\u0432\u0435\u0434\u0438 \u043a\u043e\u0434 \u0441 \u0442\u043e\u0433\u043e \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"
	add	x0, x0, #1216
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220b88:
	adrp	x2, #1990656  // str "no secret"
	add	x2, x2, #1248
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220bb4
	adrp	x0, #1990656  // str "\u041e\u0431\u043d\u043e\u0432\u0438 SkyTok: \u044d\u0442\u0430 \u0432\u0435\u0440\u0441\u0438\u044f \u043d\u0435 \u0443\u043c\u0435\u0435\u0442 \u043f\u043e\u0434\u043f\u0438\u0441\u044b\u0432\u0430\u0442\u044c \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f."
	add	x0, x0, #1280
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220bb4:
	adrp	x2, #1990656  // str "storage full"
	add	x2, x2, #1312
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220be0
	adrp	x0, #1990656  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435 \u043f\u0440\u0438\u043d\u0438\u043c\u0430\u0435\u0442 \u043d\u043e\u0432\u044b\u0435 \u0437\u0430\u043f\u0438\u0441\u0438, \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u043f\u043e\u0437\u0436\u0435."
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220be0:
	adrp	x2, #1990656  // str "too_many_requests"
	add	x2, x2, #1376
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220c0c
	adrp	x0, #1990656  // str "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0439 \u043f\u043e\u0434\u0440\u044f\u0434, \u043f\u043e\u0434\u043e\u0436\u0434\u0438 \u043c\u0438\u043d\u0443\u0442\u0443."
	add	x0, x0, #1408
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220c0c:
	adrp	x2, #1990656  // str "bad description"
	add	x2, x2, #1440
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220c38
	adrp	x0, #1990656  // str "\u0412 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u0438 \u0435\u0441\u0442\u044c \u043d\u0435\u0432\u0438\u0434\u0438\u043c\u044b\u0435 \u0441\u0438\u043c\u0432\u043e\u043b\u044b, \u0443\u0431\u0435\u0440\u0438 \u0438\u0445."
	add	x0, x0, #1472
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220c38:
	adrp	x2, #1990656  // str "reserved name"
	add	x2, x2, #1504
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220c64
	adrp	x0, #1990656  // str "\u0422\u0430\u043a\u043e\u0435 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0437\u0430\u043d\u044f\u0442\u043e \u0431\u0435\u0439\u0434\u0436\u0435\u043c SkyTok, \u0432\u044b\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433\u043e\u0435."
	add	x0, x0, #1536
	bl	sub_38ac0
	mov	x29, x29
	b	L220c8c
L220c64:
	adrp	x2, #1990656  // str "not your custom badge"
	add	x2, x2, #1568
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L220d70
	adrp	x0, #1990656  // str "\u042d\u0442\u043e\u0442 \u043a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436 \u0432\u044b\u0434\u0430\u043d \u043d\u0435 \u0442\u0435\u0431\u0435."
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
L220c8c:
	bl	imp_objc_retainAutoreleasedReturnValue
L220c90:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L220cbc
	cmp	x23, #200
	cset	w1, eq
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x2, x22
	blr	x8
	b	L220d54
L220cbc:
	ldr	x8, [x19, #72]
	cbz	x8, L220d14
	cmp	x23, #200
	cset	w19, eq
	adrp	x9, #2129920
	ldr	x0, [x9, #2632]
	adrp	x9, #2109440
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	adrp	x2, #1851392  // str "%ld"
	add	x2, x2, #2336
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x21
	b	L220d50
L220d14:
	cmp	x23, #200
	cset	w21, eq
	ldr	x0, [x19, #64]
	adrp	x8, #2109440
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	mov	x0, x19
L220d50:
	bl	imp_objc_release
L220d54:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
L220d70:
	mov	x0, x21
	bl	imp_objc_retain
	b	L220c90

// @function 220d7c   
sub_220d7c:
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
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #64]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 220dc8   
sub_220dc8:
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
	add	x0, x20, #64
	ldr	x1, [x19, #64]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 220e14   
sub_220e14:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	cbz	w1, L220f68
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2109440
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1912832  // str "frame"
	add	x2, x2, #2208
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	adrp	x23, #2129920
	adrp	x24, #2105344
	adrp	x22, #2105344
	cbz	x21, L220ea0
	ldr	x0, [x23, #2568]
	ldr	x1, [x24, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, #40]
	ldr	x1, [x22, #2848]
	adrp	x3, #1990656  // str "social.frameSent"
	add	x3, x3, #1664
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L220ea0:
	ldr	x0, [x19, #32]
	adrp	x2, #1978368  // str "jc"
	add	x2, x2, #3680
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L220efc
	ldr	x0, [x23, #2568]
	ldr	x1, [x24, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, #48]
	ldr	x1, [x22, #2848]
	adrp	x3, #1990656  // str "social.jcSent"
	add	x3, x3, #1632
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L220efc:
	ldr	x0, [x19, #32]
	adrp	x2, #1859584  // str "name"
	add	x2, x2, #1792
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L220f68
	ldr	x0, [x23, #2568]
	ldr	x1, [x24, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #56]
	ldr	x1, [x22, #2848]
	adrp	x3, #1990656  // str "social.nameSent"
	add	x3, x3, #1696
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L220f68:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 220f7c   
sub_220f7c:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2105344
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L22102c
	adrp	x25, #4362240
	ldr	x0, [x25, #200]
	cbnz	x0, L220ff0
	adrp	x8, #2129920
	ldr	x0, [x8, #2912]
	adrp	x8, #2109440
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #200]
	str	x0, [x25, #200]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x25, #200]
L220ff0:
	adrp	x8, #2109440
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L221034
	mov	x22, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x22, eq
	bl	imp_objc_retain
	mov	x20, x0
	b	L221170
L22102c:
	mov	x20, #0
	b	L221178
L221034:
	mov	x0, x19
	bl	sub_2211a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2125824
	ldr	x0, [x8, #2576]
	adrp	x8, #2101248
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1748992
	ldr	x8, [x8, #1296]
	ldr	x3, [x8]
	adrp	x8, #2105344
	ldr	x23, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1748992
	ldr	x8, [x8, #1280]
	ldr	x2, [x8]
	adrp	x8, #1748992
	ldr	x8, [x8, #1272]
	ldr	x3, [x8]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	str	xzr, [sp, #8]
	add	x1, sp, #8
	mov	x0, x21
	bl	imp_SecItemCopyMatching
	mov	x22, #0
	cbnz	w0, L221120
	ldr	x24, [sp, #8]
	cbz	x24, L221120
	adrp	x8, #2125824
	ldr	x0, [x8, #2632]
	bl	imp_objc_alloc
	adrp	x8, #2105344
	ldr	x1, [x8, #408]  // sel initWithData:encoding:
	mov	x2, x24
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
L221120:
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1843200  // str ""
	add	x8, x8, #2368
	cmp	x0, #64
	csel	x2, x22, x8, eq
	ldr	x0, [x25, #200]
	mov	x1, x23
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #64
	csel	x0, x22, xzr, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
L221170:
	mov	x0, x22
	bl	imp_objc_release
L221178:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 2211a0   
sub_2211a0:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #1748992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	adrp	x8, #1748992
	ldr	x8, [x8, #1248]
	adrp	x9, #1748992
	ldr	x9, [x9, #1256]
	adrp	x10, #1748992
	ldr	x10, [x10, #1240]
	ldr	x8, [x8]
	ldr	x10, [x10]
	stp	x8, x10, [sp, #8]
	adrp	x8, #1986560  // str "skytok.verify"
	add	x8, x8, #2624
	ldr	x9, [x9]
	stp	x9, x8, [sp, #32]
	adrp	x8, #1748992
	ldr	x8, [x8, #1192]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	str	x0, [sp, #48]
	adrp	x8, #2125824
	ldr	x19, [x8, #2584]
	adrp	x8, #2101248
	ldr	x20, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #32
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-40]
	adrp	x9, #1748992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L221280
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue
L221280:
	bl	imp___stack_chk_fail

// @function 221284   
sub_221284:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x1, #0
	bl	sub_2212e0
	adrp	x8, #2125824
	ldr	x0, [x8, #2616]
	adrp	x8, #2101248
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1863680  // str "CLDVerifyChanged"
	add	x2, x2, #2848
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2212e0   
sub_2212e0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2101248
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L221448
	mov	x0, x19
	bl	sub_2211a0
	bl	imp_SecItemDelete
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x24, #2105344
	cbz	x0, L2213f0
	mov	x0, x19
	bl	sub_2211a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2113536
	ldr	x1, [x8, #2440]  // sel dataUsingEncoding:
	mov	x0, x20
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1748992
	ldr	x8, [x8, #1304]
	ldr	x3, [x8]
	ldr	x23, [x24, #656]
	mov	x0, x22
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1748992
	ldr	x8, [x8, #1176]
	ldr	x2, [x8]
	adrp	x8, #1748992
	ldr	x8, [x8, #1168]
	ldr	x3, [x8]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, #0
	bl	imp_SecItemAdd
	mov	x0, x22
	bl	imp_objc_release
L2213f0:
	adrp	x21, #4358144
	ldr	x0, [x21, #200]
	cbnz	x0, L22142c
	adrp	x8, #2125824
	ldr	x0, [x8, #2912]
	adrp	x8, #2105344
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #200]
	str	x0, [x21, #200]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #200]
L22142c:
	adrp	x8, #1843200  // str ""
	add	x8, x8, #2368
	cmp	x20, #0
	csel	x2, x8, x20, eq
	ldr	x1, [x24, #656]
	mov	x3, x19
	bl	imp_objc_msgSend
L221448:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 221468   
sub_221468:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2125824
	ldr	x0, [x8, #2928]
	adrp	x8, #2101248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w21, ne
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2214ec   
sub_2214ec:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L221658
	adrp	x8, #2125824
	ldr	x21, [x8, #3408]
	nop
	ldr	x22, [x8, #2792]
	adrp	x8, #2101248
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #1986560  // str "/verify.json"
	add	x2, x2, #1760
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2101248
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2109440
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #10.00000000
	mov	x0, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2125824
	ldr	x0, [x8, #2800]
	adrp	x8, #2101248
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1748992
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #258148
	str	d0, [sp, #16]
	adr	x8, #176
	nop
	adrp	x9, #1748992
	add	x9, x9, #3072
	stp	x8, x9, [sp, #24]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2105344
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #8
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2101248
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L22166c
L221658:
	cbz	x19, L22166c
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	blr	x8
L22166c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 221694   
sub_221694:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2125824
	ldr	x0, [x8, #2808]
	adrp	x8, #2101248
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2101248
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L221740
	adrp	x8, #2101248
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x19, L221748
L221710:
	adrp	x8, #2125824
	ldr	x0, [x8, #2960]
	adrp	x8, #2109440
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L22174c
L221740:
	mov	x22, #0
	cbnz	x19, L221710
L221748:
	mov	x23, #0
L22174c:
	adrp	x8, #1748992
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #257764
	adr	x8, #136
	nop
	adrp	x9, #1830912
	add	x9, x9, #864
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x22, [sp, #56]
	str	x23, [sp, #40]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #1748992
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function 2217e8   
sub_2217e8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x8, [x0, #48]
	adrp	x23, #2150400
	cmp	x8, #200
	b.ne	L2218b4
	ldr	x22, [x19, #32]
	adrp	x8, #2125824
	ldr	x0, [x8, #2584]
	adrp	x8, #2101248
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2101248
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L2218b0
	ldr	x0, [x19, #32]
	adrp	x8, #2105344
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1859584  // str "aweme"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2125824
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w20, L2218b0
	mov	w8, #1
	str	w8, [x23, #32]
	ldr	x0, [x19, #32]
	bl	sub_2218fc
	b	L2218bc
L2218b0:
	ldr	x8, [x19, #48]
L2218b4:
	cbz	x8, L2218bc
	str	wzr, [x23, #32]
L2218bc:
	ldr	x0, [x19, #40]
	cbz	x0, L2218e8
	ldr	w8, [x23, #32]
	cmp	w8, #1
	cset	w1, eq
	ldr	x2, [x0, #16]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x2
L2218e8:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 2218fc   
sub_2218fc:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #1748992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2105344
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1859584  // str "aweme"
	add	x2, x2, #2912
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2125824
	ldr	x0, [x8, #2632]
	adrp	x8, #2101248
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2101248
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L221a04
	adrp	x8, #2125824
	ldr	x0, [x8, #2568]
	adrp	x8, #2101248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #1859584  // str "aweme"
	add	x2, x2, #2912
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #1986560  // str "verify.aweme"
	add	x3, x3, #2144
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L221a04:
	adrp	x2, #1912832  // str "author"
	add	x2, x2, #448
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2125824
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w23, L221ac0
	adrp	x8, #2125824
	ldr	x0, [x8, #2568]
	adrp	x8, #2101248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #1912832  // str "author"
	add	x2, x2, #448
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #1986560  // str "verify.author"
	add	x3, x3, #2656
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L221ac0:
	adrp	x2, #1986560  // str "videos"
	add	x2, x2, #2688
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2125824
	ldr	x0, [x8, #2592]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L221c98
	adrp	x8, #2101248
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L221c98
	str	x22, [sp]
	str	x25, [sp, #16]
	adrp	x8, #2125824
	ldr	x0, [x8, #2784]
	adrp	x8, #2101248
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2101248
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L221c34
	mov	x27, x0
	ldr	x8, [sp, #48]
	ldr	x26, [x8]
L221b8c:
	mov	x23, #0
	adrp	x8, #2101248
	ldr	x28, [x8, #2944]  // sel length
	nop
	ldr	x24, [x8, #3936]
L221ba0:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L221bb8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L221bb8:
	ldr	x8, [sp, #40]
	ldr	x19, [x8, x23, lsl #3]
	adrp	x8, #2125824
	ldr	x0, [x8, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L221c08
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #29
	b.hi	L221c08
	mov	x0, x22
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
L221c08:
	add	x23, x23, #1
	cmp	x23, x27
	b.lo	L221ba0
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L221b8c
L221c34:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	cbz	x0, L221c8c
	adrp	x8, #2125824
	ldr	x0, [x8, #2568]
	adrp	x8, #2101248
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #1986560  // str "verify.videos"
	add	x3, x3, #2720
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L221c8c:
	mov	x0, x22
	bl	imp_objc_release
	ldp	x19, x25, [sp, #8]
L221c98:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1748992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L221ce0
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L221ce0:
	bl	imp___stack_chk_fail

// @function 2223f8   
sub_2223f8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x8, [x0, #32]
	adrp	x9, #2129920
	ldrsw	x9, [x9, #764]
	ldr	x0, [x8, x9]
	adrp	x8, #1744896
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2097152
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 223364   
sub_223364:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x1
	adrp	x8, #2117632
	ldr	x19, [x8, #2640]
	adrp	x8, #2093056
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2117632
	ldr	x0, [x8, #2848]
	adrp	x8, #2097152
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1740800
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2093056
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #16.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2093056
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #20.00000000
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #1740800
	ldr	x8, [x8, #840]
	ldr	x23, [x8]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2093056
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	w21, L223524
	adrp	x8, #2093056
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x1, [x8, #96]  // sel controlOnFg
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L223540
L223524:
	adrp	x8, #2097152
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L223580
L223540:
	adrp	x8, #2117632
	ldr	x0, [x8, #2696]
	adrp	x8, #2097152
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2097152
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L223580:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 223ad8   
sub_223ad8:
	ldr	d0, [x0, #40]
	adrp	x8, #4349952
	ldr	d1, [x8, #216]
	fmul	d2, d0, d1
	ldr	x8, [x0, #32]
	adrp	x9, #2125824
	ldrsw	x9, [x9, #796]
	ldr	x0, [x8, x9]
	adrp	x8, #2093056
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d3, #3.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	b	imp_objc_msgSend

// @function 223f08   
sub_223f08:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2125824
	ldrsw	x9, [x9, #784]
	ldr	x0, [x8, x9]
	adrp	x8, #2097152
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #2125824
	ldrsw	x9, [x9, #788]
	ldr	x0, [x8, x9]
	adrp	x8, #1740800
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2093056
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 2240c0   
sub_2240c0:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x8, [x0, #32]
	adrp	x9, #2121728
	ldrsw	x9, [x9, #784]
	ldr	x0, [x8, x9]
	adrp	x8, #2093056
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x8, [x19, #32]
	adrp	x9, #2121728
	ldrsw	x20, [x9, #788]
	ldr	x0, [x8, x20]
	adrp	x8, #2088960
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	mov	x8, #4630826316843712512
	fmov	d0, x8
	fadd	d1, d3, d0
	add	x8, sp, #48
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x8, [x19, #32]
	ldr	x0, [x8, x20]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2088960
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 224160   
sub_224160:
	ldr	x0, [x0, #32]
	adrp	x8, #2093056
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 2241d8   
sub_2241d8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2097152
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2093056
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 224940   
sub_224940:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2113536
	ldr	x0, [x8, #2928]
	adrp	x8, #2088960
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2093056
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L224a18
	mov	x0, x20
	bl	sub_22797c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L224a48
	adrp	x0, #1974272  // str "holder"
	add	x0, x0, #2336
	mov	x1, x20
	bl	sub_22681c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L224a48
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x21
	mov	x2, #0
	b	L224a40
L224a18:
	adrp	x0, #1888256  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0439\u0434\u0438 \u0432 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 TikTok."
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	mov	x2, x21
L224a40:
	blr	x8
	b	L224b4c
L224a48:
	adrp	x8, #2113536
	ldr	x0, [x8, #2912]
	adrp	x8, #2093056
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #1974272  // str "holder"
	add	x0, x0, #2336
	mov	x1, x20
	bl	sub_22681c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L224aac
	adrp	x8, #2093056
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1974272  // str "holder"
	add	x3, x3, #2336
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
L224aac:
	adrp	x8, #2088960
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1974272  // str "/verify/"
	add	x0, x0, #2752
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1736704
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #244576
	str	d0, [sp, #8]
	adr	x8, #12184
	nop
	adrp	x9, #1826816
	add	x9, x9, #1808
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x2, sp
	mov	x0, x23
	mov	x1, x22
	bl	sub_22658c
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L224b4c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 224b7c   
sub_224b7c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x0, x21, #32
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	cbz	x0, L224c8c
	adrp	x8, #2121728
	ldrsw	x22, [x8, #812]
	cbz	x19, L224c74
	ldr	x0, [x21, x22]
	adrp	x8, #2093056
	ldr	x1, [x8, #3176]  // sel setState:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #2097152
	ldr	x1, [x8, #3680]  // sel detail
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x23, [x8, #3192]  // sel setText:
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2121728
	ldrsw	x22, [x8, #808]
	ldr	x0, [x21, x22]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, x22]
	adrp	x8, #2088960
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2101248
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #244488
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2113536
	ldr	x1, [x8, #1640]  // sel post:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L224c8c
L224c74:
	ldr	x2, [x21, x22]
	adrp	x8, #2113536
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x21
	mov	x3, x20
	bl	imp_objc_msgSend
L224c8c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 225898   
sub_225898:
	sub	sp, sp, #144
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #1732608
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #2109440
	ldr	x0, [x8, #2568]
	adrp	x8, #2084864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1970176  // str "verify.videos"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2109440
	ldr	x0, [x20, #2592]
	adrp	x8, #2084864
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L22594c
	adrp	x8, #2084864
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L22594c
	mov	x0, x19
	bl	imp_objc_retain
	b	L2259e4
L22594c:
	adrp	x8, #1970176  // str "7712247526111317270"
	add	x8, x8, #2976
	adrp	x9, #1970176  // str "7711112281345543446"
	add	x9, x9, #3008
	adrp	x10, #1970176  // str "7710678832746974486"
	add	x10, x10, #3040
	adrp	x11, #1970176  // str "7709641738192751894"
	add	x11, x11, #3072
	stp	x8, x9, [sp, #8]
	adrp	x8, #1970176  // str "7708852990991453462"
	add	x8, x8, #3104
	adrp	x9, #1970176  // str "7708323326476782870"
	add	x9, x9, #3136
	stp	x10, x11, [sp, #24]
	adrp	x10, #1970176  // str "7707294608442526998"
	add	x10, x10, #3168
	adrp	x11, #1970176  // str "7706118036377341206"
	add	x11, x11, #3200
	stp	x8, x9, [sp, #40]
	adrp	x8, #1970176  // str "7704749705783168278"
	add	x8, x8, #3232
	adrp	x9, #1970176  // str "7704718717166325014"
	add	x9, x9, #3264
	stp	x10, x11, [sp, #56]
	adrp	x10, #1970176  // str "7704361408892472598"
	add	x10, x10, #3296
	adrp	x11, #1970176  // str "7703566683591462166"
	add	x11, x11, #3328
	stp	x8, x9, [sp, #72]
	stp	x10, x11, [sp, #88]
	ldr	x0, [x20, #2592]
	adrp	x8, #2084864
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #12
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L2259e4:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #1732608
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L225a1c
	mov	x0, x20
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	add	sp, sp, #144
	b	imp_objc_autoreleaseReturnValue
L225a1c:
	bl	imp___stack_chk_fail

// @function 225a20   
sub_225a20:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x22, x2
	mov	x24, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x0, x23, #40
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	tbz	w24, #0, L225b5c
	ldr	x1, [x23, #32]
	adrp	x0, #4341760
	add	x0, x0, #224
	bl	imp_objc_storeStrong
	adrp	x0, #4341760
	add	x0, x0, #232
	mov	x1, x22
	bl	imp_objc_storeStrong
	cbz	x21, L225b80
	adrp	x8, #2117632
	ldrsw	x8, [x8, #816]
	ldr	x0, [x21, x8]
	adrp	x8, #2088960
	ldr	x22, [x8, #3176]  // sel setState:
	mov	x1, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2097152
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #240532
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2117632
	ldrsw	x23, [x8, #820]
	ldr	x0, [x21, x23]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #1970176  // str "\u0436\u0434\u0451\u043c, \u043f\u043e\u043a\u0430 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0443 TikTok"
	add	x0, x0, #2208
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x21, x23]
	adrp	x8, #2093056
	ldr	x1, [x8, #3680]  // sel detail
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2109440
	ldr	x1, [x8, #1648]  // sel checkSoon:
	fmov	d0, #2.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L225b80
L225b5c:
	cbz	x21, L225b80
	adrp	x8, #2117632
	ldrsw	x8, [x8, #816]
	ldr	x2, [x21, x8]
	adrp	x8, #2109440
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x21
	mov	x3, x20
	bl	imp_objc_msgSend
L225b80:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 225c60   
sub_225c60:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L225da4
	adrp	x8, #2117632
	ldrsw	x8, [x8, #844]
	ldrb	w8, [x19, x8]
	cbnz	w8, L225da4
	adrp	x8, #2117632
	ldrsw	x23, [x8, #852]
	ldr	w8, [x19, x23]
	add	w8, w8, #1
	str	w8, [x19, x23]
	adrp	x8, #2109440
	ldr	x21, [x8, #2632]
	adrp	x0, #1970176  // str "\u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 %d \u0438\u0437 40"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	ldr	w8, [x19, x23]
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2117632
	ldrsw	x8, [x8, #820]
	ldr	x0, [x19, x8]
	adrp	x8, #2093056
	ldr	x1, [x8, #3680]  // sel detail
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2109440
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1732608
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #239836
	str	d0, [sp, #16]
	adr	x8, #672
	nop
	adrp	x9, #1822720
	add	x9, x9, #1680
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_copyWeak
	add	x0, sp, #8
	bl	sub_225ddc
	mov	x0, x21
	bl	imp_objc_destroyWeak
L225da4:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 225ddc   
sub_225ddc:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2109440
	ldr	x0, [x8, #2928]
	adrp	x8, #2084864
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #1970176  // str "holder"
	add	x0, x0, #2336
	mov	x1, x20
	bl	sub_22681c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2084864
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L225ea8
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L225ea8
	adrp	x8, #4341760
	ldrb	w9, [x8, #248]
	cmp	w9, #1
	b.ne	L225ed8
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	mov	x2, #0
	blr	x8
	b	L225fdc
L225ea8:
	adrp	x0, #1970176  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0437\u044c\u043c\u0438 \u043a\u043e\u0434."
	add	x0, x0, #3840
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #-1
	mov	x2, x22
	blr	x8
	b	L225fd4
L225ed8:
	mov	w9, #1
	strb	w9, [x8, #248]
	adrp	x8, #2109440
	ldr	x0, [x8, #2912]
	adrp	x8, #2101248
	ldr	x1, [x8, #2112]  // sel dictionaryWithObject:forKey:
	adrp	x3, #1970176  // str "holder"
	add	x3, x3, #2336
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x24, #4341760
	ldr	x0, [x24, #224]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L225f3c
	ldr	x2, [x24, #224]
	adrp	x8, #2088960
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1843200  // str "aweme"
	add	x3, x3, #2912
	mov	x0, x22
	bl	imp_objc_msgSend
L225f3c:
	adrp	x8, #2109440
	ldr	x0, [x8, #2632]
	adrp	x8, #2088960
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x20, [sp]
	adrp	x2, #1970176  // str "/verify/%@/check"
	add	x2, x2, #3872
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1732608
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #239304
	str	d0, [sp, #24]
	adr	x8, #10500
	nop
	adrp	x9, #1822720
	add	x9, x9, #1952
	stp	x8, x9, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	add	x2, sp, #16
	mov	x0, x23
	mov	x1, x22
	bl	sub_22658c
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L225fd4:
	mov	x0, x22
	bl	imp_objc_release
L225fdc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function 22600c   
sub_22600c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	add	x21, x20, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	cbz	x0, L2261f8
	mov	x20, x0
	cbz	x22, L226160
	cmp	x22, #1
	b.ne	L22618c
	adrp	x8, #2113536
	ldrsw	x23, [x8, #820]
	ldr	x0, [x20, x23]
	adrp	x8, #2084864
	ldr	x22, [x8, #3176]  // sel setState:
	mov	x1, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x20, x23]
	adrp	x8, #2088960
	ldr	x1, [x8, #3680]  // sel detail
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2093056
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #238992
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2113536
	ldrsw	x8, [x8, #824]
	ldr	x0, [x20, x8]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #2048
	movk	w1, #12207, lsl #16
	bl	imp_dispatch_time
	mov	x22, x0
	adrp	x8, #1728512
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #238896
	str	d0, [sp, #16]
	adr	x8, #256
	nop
	adrp	x9, #1728512
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x23, x8, #32
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x1, #1728512
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x22
	bl	imp_dispatch_after
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	L2261f0
L226160:
	adrp	x8, #2113536
	ldrsw	x8, [x8, #852]
	ldr	w8, [x20, x8]
	cmp	w8, #39
	b.gt	L22618c
	adrp	x8, #2105344
	ldr	x1, [x8, #1648]  // sel checkSoon:
	fmov	d0, #2.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L2261f0
L22618c:
	adrp	x8, #2113536
	ldrsw	x8, [x8, #820]
	ldr	x21, [x20, x8]
	cbz	x19, L2261b8
	adrp	x8, #2105344
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	b	L2261f0
L2261b8:
	adrp	x0, #1966080  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u043f\u043e\u043a\u0430 \u043d\u0435 \u0432\u0438\u0434\u0438\u0442 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439. \u0415\u0441\u043b\u0438 TikTok \u0441\u043a\u0440\u044b\u043b \u0435\u0433\u043e, \u043d\u0430\u043f\u0438\u0448\u0438 \u043a\u043e\u0434 \u0432\u0440\u0443\u0447\u043d\u0443\u044e."
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2105344
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L2261f0:
	mov	x0, x20
	bl	imp_objc_release
L2261f8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 226218   
sub_226218:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2105344
	ldr	x0, [x8, #3240]
	adrp	x8, #2080768
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2105344
	ldr	x1, [x8, #1608]  // sel showVerified
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 22633c   
sub_22633c:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x2
	mov	x21, x0
	adrp	x8, #1728512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	add	x22, x21, #32
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	cbz	x0, L226520
	adrp	x8, #2113536
	ldrsw	x8, [x8, #812]
	cbz	x19, L226508
	ldr	x0, [x21, x8]
	adrp	x8, #2084864
	ldr	x1, [x8, #3176]  // sel setState:
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	ldr	x0, [x8, #2928]
	adrp	x8, #2080768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2105344
	ldr	x0, [x8, #2632]
	adrp	x8, #2084864
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x23, [sp]
	adrp	x2, #1966080  // str "/verify/%@/tg"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #1966080  // str "holder"
	add	x0, x0, #2336
	str	x0, [sp, #56]
	mov	x1, x23
	bl	sub_22681c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1822720  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	str	x8, [sp, #64]
	adrp	x8, #2105344
	ldr	x0, [x8, #2584]
	adrp	x8, #2080768
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #64
	add	x3, sp, #56
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1728512
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #237988
	str	d0, [sp, #24]
	adr	x8, #1188
	nop
	adrp	x9, #1818624
	add	x9, x9, #1728
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x26, x8, #32
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_copyWeak
	add	x2, sp, #16
	mov	x0, x24
	mov	x1, x27
	bl	sub_22658c
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	b	L226520
L226508:
	ldr	x2, [x21, x8]
	adrp	x8, #2105344
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x21
	mov	x3, x20
	bl	imp_objc_msgSend
L226520:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #1728512
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L226570
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L226570:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 22658c   
sub_22658c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x2
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L2267cc
	adrp	x8, #2105344
	ldr	x23, [x8, #2952]
	nop
	ldr	x24, [x8, #2792]
	adrp	x8, #2080768
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2084864
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #1826816  // str "POST"
	add	x2, x2, #2144
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	mov	x8, #4633641066610819072
	fmov	d0, x8
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #1826816  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #1826816  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	adrp	x9, #1728512
	ldr	x9, [x9, #784]
	ldr	x0, [x8, #2960]
	ldr	x8, [x9]
	cmp	x20, #0
	csel	x2, x8, x20, eq
	adrp	x8, #2084864
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2105344
	ldr	x0, [x8, #2800]
	adrp	x8, #2080768
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1728512
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #237316
	str	d0, [sp, #8]
	adr	x8, #10792
	nop
	adrp	x9, #1818624
	add	x9, x9, #1360
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2084864
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	mov	x3, sp
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L2267e0
L2267cc:
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, #0
	mov	x2, #0
	blr	x8
L2267e0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function 22681c   
sub_22681c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x23, #2105344
	cbz	x1, L2268ec
	mov	x19, x0
	adrp	x8, #2105344
	ldr	x20, [x8, #2568]
	adrp	x8, #2080768
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, #2632]
	adrp	x8, #2084864
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x22, [sp]
	adrp	x2, #1966080  // str "verify.%@.%@"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L2268f0
L2268ec:
	mov	x19, #0
L2268f0:
	ldr	x0, [x23, #2632]
	adrp	x8, #2080768
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 226948   
sub_226948:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L226bd0
	adrp	x8, #2084864
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1839104  // str "link"
	add	x2, x2, #1632
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2105344
	ldr	x0, [x8, #2632]
	adrp	x8, #2080768
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L2269f8
	adrp	x2, #1839104  // str "link"
	add	x2, x2, #1632
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L2269fc
L2269f8:
	mov	x21, #0
L2269fc:
	mov	x0, x23
	bl	imp_objc_release
	cmp	x22, #409
	b.eq	L226b8c
	cmp	x22, #200
	b.ne	L226b80
	adrp	x8, #2084864
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1966080  // str "https://t.me/"
	add	x2, x2, #2368
	mov	x0, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L226b80
	adrp	x8, #2113536
	ldrsw	x24, [x8, #816]
	ldr	x0, [x20, x24]
	adrp	x8, #2084864
	ldr	x22, [x8, #3176]  // sel setState:
	mov	x1, x22
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x0, #1966080  // str "\u043d\u0430\u0436\u043c\u0438 \u00ab\u0421\u0442\u0430\u0440\u0442\u00bb \u0432 \u0431\u043e\u0442\u0435"
	add	x0, x0, #2464
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, x24]
	adrp	x8, #2088960
	ldr	x1, [x8, #3680]  // sel detail
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2113536
	ldrsw	x8, [x8, #820]
	ldr	x0, [x20, x8]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2113536
	ldrsw	x8, [x8, #852]
	str	wzr, [x20, x8]
	adrp	x8, #2093056
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #236412
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	ldr	x1, [x8, #1616]  // sel relayout
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2105344
	ldr	x0, [x8, #2992]
	adrp	x8, #2084864
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2105344
	ldr	x0, [x8, #2792]
	adrp	x8, #2080768
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1728512
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #2088960
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x0, x22
	mov	x2, x23
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2105344
	ldr	x1, [x8, #1648]  // sel checkSoon:
	fmov	d0, #3.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L226bc8
L226b80:
	adrp	x0, #1966080  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u043d\u0435 \u0434\u0430\u043b \u0441\u0441\u044b\u043b\u043a\u0443. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0435\u0449\u0451 \u0440\u0430\u0437 \u0438\u043b\u0438 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u043c."
	add	x0, x0, #2432
	b	L226b94
L226b8c:
	adrp	x0, #1966080  // str "\u041a \u0442\u0432\u043e\u0435\u043c\u0443 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0443 SkyStore \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d Telegram. \u0412\u043e\u0439\u0434\u0438 \u0432 SkyStore \u0447\u0435\u0440\u0435\u0437 \u043c\u043e\u0434, \u043f\u0440\u0438\u0432\u044f\u0436\u0438 Telegram \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0441\u043d\u043e\u0432\u0430."
	add	x0, x0, #2400
L226b94:
	bl	sub_38ac0
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2113536
	ldrsw	x8, [x8, #816]
	ldr	x2, [x20, x8]
	adrp	x8, #2105344
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L226bc8:
	mov	x0, x21
	bl	imp_objc_release
L226bd0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 226c94   
sub_226c94:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #560
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #1728512
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	cbz	x22, L227088
	str	x19, [sp, #40]
	add	x21, sp, #208
	adrp	x8, #2105344
	ldr	x0, [x8, #3248]
	adrp	x8, #2084864
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2105344
	ldr	x0, [x8, #2568]
	adrp	x8, #2080768
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1966080  // str "verify.aweme"
	add	x2, x2, #2144
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2105344
	ldr	x0, [x8, #2632]
	adrp	x8, #2080768
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2080768
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L226dc4
	adrp	x8, #2080768
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x24
	bl	imp_objc_msgSend
	cbnz	x0, L226e00
L226dc4:
	bl	sub_225898
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x24, x20
L226e00:
	str	x22, [sp, #48]
	adrp	x0, #4337664
	add	x0, x0, #224
	mov	x1, x24
	bl	imp_objc_storeStrong
	adrp	x8, #2105344
	ldr	x19, [x8, #2792]
	adrp	x8, #2080768
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1966080  // str "snssdk1233://aweme/detail/"
	add	x0, x0, #2496
	str	x24, [sp, #24]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x1, [x8, #2360]  // sel dismiss
	str	x23, [sp, #32]
	mov	x0, x23
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [x21, #32]
	stp	q0, q0, [sp, #208]
	adrp	x8, #2105344
	ldr	x0, [x8, #2992]
	adrp	x8, #2084864
	ldr	x1, [x8, #944]  // sel sharedApplication
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #232
	str	x21, [sp, #96]
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2270b8
	mov	x22, x0
	mov	x25, #0
	ldr	x8, [sp, #224]
	ldr	x21, [x8]
	adrp	x23, #2105344
	stp	x28, x26, [sp, #64]
	str	x21, [sp, #56]
L226f14:
	mov	x27, #0
	adrp	x8, #2084864
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x22, [sp, #80]
L226f24:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L226f3c
	ldr	x0, [sp, #96]
	bl	imp_objc_enumerationMutation
L226f3c:
	ldr	x8, [sp, #216]
	ldr	x19, [x8, x27, lsl #3]
	ldr	x0, [x23, #3000]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L227058
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x19
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #144
	add	x3, sp, #280
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L227040
	mov	x19, x0
	ldr	x8, [sp, #160]
	ldr	x26, [x8]
L226fac:
	mov	x24, #0
	adrp	x8, #2084864
	ldr	x22, [x8, #968]  // sel isKeyWindow
	nop
	ldr	x28, [x8, #976]
L226fc0:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L226fd8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L226fd8:
	ldr	x8, [sp, #152]
	ldr	x23, [x8, x24, lsl #3]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L227014
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x23
L227014:
	add	x24, x24, #1
	cmp	x24, x19
	b.lo	L226fc0
	add	x2, sp, #144
	add	x3, sp, #280
	mov	x0, x21
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L226fac
L227040:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x28, x26, [sp, #64]
	ldr	x21, [sp, #56]
	ldr	x22, [sp, #88]
	adrp	x23, #2101248
L227058:
	add	x27, x27, #1
	cmp	x27, x22
	b.lo	L226f24
	add	x2, sp, #208
	sub	x3, x29, #232
	ldr	x0, [sp, #96]
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L226f14
	b	L2270bc
L227088:
	cbz	x23, L2270ac
	adrp	x8, #2109440
	ldrsw	x8, [x8, #812]
	ldr	x2, [x23, x8]
	adrp	x8, #2101248
	ldr	x1, [x8, #1632]  // sel fail:message:
	mov	x0, x23
	mov	x3, x19
	bl	imp_objc_msgSend
L2270ac:
	mov	x0, x23
	bl	imp_objc_release
	b	L227240
L2270b8:
	mov	x25, #0
L2270bc:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	adrp	x8, #1724416
	ldr	x8, [x8, #768]
	str	x8, [sp, #104]
	nop
	ldr	d0, #234860
	str	d0, [sp, #112]
	adr	x8, #432
	nop
	adrp	x9, #1724416
	add	x9, x9, #2368
	stp	x8, x9, [sp, #120]
	ldr	x0, [sp, #16]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #136]
	adrp	x8, #2076672
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L227144
	adrp	x8, #2080768
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	add	x23, sp, #104
	add	x3, sp, #104
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L22718c
L227144:
	add	x23, sp, #104
	adrp	x8, #2101248
	ldr	x0, [x8, #2992]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x2, [sp, #136]
	adrp	x8, #1724416
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #2084864
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L22718c:
	adrp	x8, #2101248
	ldr	x0, [x8, #3872]
	adrp	x8, #2088960
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #1961984  // str "\u041a\u043e\u0434 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"
	add	x0, x0, #2528
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #1961984  // str "\u0432\u0441\u0442\u0430\u0432\u044c \u0435\u0433\u043e \u0432 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439, \u043c\u043e\u0434 \u0441\u0430\u043c \u0432\u0441\u0451 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442"
	add	x0, x0, #2560
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x19
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x19, x22, [sp, #40]
L227240:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #1724416
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L227288
	add	sp, sp, #560
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L227288:
	bl	imp___stack_chk_fail

// @function 22728c   
sub_22728c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2101248
	ldr	x0, [x8, #2992]
	adrp	x8, #2080768
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #1724416
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #2084864
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 227460   
sub_227460:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_221468
	cbz	w0, L22749c
	cbz	x19, L227500
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #1
	blr	x8
	b	L227500
L22749c:
	adrp	x21, #2105344
	ldr	x0, [x21, #992]
	adrp	x8, #2093056
	ldr	x1, [x8, #4032]  // sel shown
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L227500
	ldr	x0, [x21, #992]
	adrp	x8, #2076672
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2088960
	ldr	x1, [x8, #2136]  // sel present
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L227500:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 227514   
sub_227514:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L227534
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L227534:
	adrp	x0, #1572864
	add	x0, x0, #2796
	bl	imp_objc_getClass
	cbz	x0, L2275d4
	mov	x19, x0
	adrp	x0, #1961984  // str "notifyInsertComment:toReplaceFakeComment:error:trigger:"
	add	x0, x0, #2592
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L2275d4
	mov	x19, x0
	bl	imp_method_getNumberOfArguments
	cmp	w0, #6
	b.ne	L2275d4
	mov	x0, x19
	mov	w1, #5
	bl	imp_method_copyArgumentType
	cbz	x0, L2275d4
	mov	x19, x0
	ldrsb	w1, [x0]
	adrp	x0, #1572864
	add	x0, x0, #2878
	mov	w2, #13
	bl	imp_memchr
	mov	x20, x0
	mov	x0, x19
	bl	imp_free
	cbz	x20, L2275d4
	adrp	x0, #1572864
	add	x0, x0, #2796
	bl	imp_objc_getClass
	adrp	x8, #2101248
	ldr	x1, [x8, #1656]  // sel notifyInsertComment:toReplaceFakeComment:error:trigger:
	adr	x2, #68
	nop
	adrp	x3, #4333568
	add	x3, x3, #240
	bl	imp_MSHookMessageEx
L2275d4:
	mov	x0, #0
	mov	x1, #48128
	movk	x1, #26016, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #1724416
	ldr	x1, [x1, #808]
	adrp	x2, #1814528
	add	x2, x2, #1776
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_after

// @function 227604   
sub_227604:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x5
	mov	x21, x4
	mov	x20, x3
	mov	x23, x1
	mov	x25, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #4333568
	ldr	x8, [x8, #240]
	mov	x0, x25
	mov	x1, x23
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	mov	x5, x22
	blr	x8
	cbz	x19, L227734
	cbnz	x21, L227734
	adrp	x8, #2101248
	ldr	x0, [x8, #2928]
	adrp	x8, #2076672
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_22797c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L227724
	mov	x0, x22
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L2276fc
L2276f4:
	bl	imp_objc_release
	b	L227724
L2276fc:
	adrp	x8, #2105344
	ldr	x0, [x8, #992]
	adrp	x8, #2093056
	ldr	x1, [x8, #4032]  // sel shown
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L227768
L227724:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L227734:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	b	imp_objc_release
L227768:
	adrp	x1, #1880064  // str "content"
	add	x1, x1, #3648
	mov	x0, x19
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2101248
	ldr	x0, [x8, #2632]
	adrp	x8, #2076672
	ldr	x27, [x8, #2928]  // sel class
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2076672
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L227940
	adrp	x8, #2093056
	ldr	x1, [x8, #2752]  // sel rangeOfString:options:
	mov	x0, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	L227940
	adrp	x1, #1888256  // str "commentID"
	add	x1, x1, #3808
	mov	x0, x19
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x1, #1941504  // str "awemeID"
	add	x1, x1, #1920
	mov	x0, x19
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L227824
	mov	x0, x26
	bl	imp_objc_retain
	b	L22783c
L227824:
	adrp	x1, #1912832  // str "awemeId"
	add	x1, x1, #1728
	mov	x0, x25
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L22783c:
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #24]
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L227880
	adrp	x8, #2076672
	ldr	x1, [x8, #3992]  // sel copy
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	b	L227884
L227880:
	mov	x0, #0
L227884:
	adrp	x26, #4333568
	ldr	x8, [x26, #232]
	str	x0, [x26, #232]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L2278d0
	adrp	x8, #2076672
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x25
	bl	imp_objc_msgSend
	b	L2278d4
L2278d0:
	mov	x0, #0
L2278d4:
	adrp	x27, #4333568
	ldr	x8, [x27, #224]
	str	x0, [x27, #224]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2101248
	ldr	x0, [x8, #2560]
	ldr	x8, [x26, #232]
	adrp	x9, #1822720  // str "?"
	add	x9, x9, #1152
	cmp	x8, #0
	csel	x8, x9, x8, eq
	ldr	x10, [x27, #224]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	adrp	x10, #2076672
	ldr	x1, [x10, #2712]  // sel log:
	stp	x8, x9, [sp]
	adrp	x2, #1966080  // str "verify: the code was posted by hand (comment %@ under %@), checking"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	mov	w0, #0
	bl	sub_2293fc
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L227940:
	mov	x0, x24
	b	L2276f4
	b	L227958
	b	L227958
	b	L227958
	b	L227958
L227958:
	cmp	w1, #1
	b.ne	L22796c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L227734
L22796c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 227974   
sub_227974:
	mov	x0, #0
	b	sub_2214ec

// @function 22797c   
sub_22797c:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #1835008  // str "code"
	add	x0, x0, #2240
	mov	x1, x19
	bl	sub_22681c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2076672
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L227a50
	adrp	x0, #1961984  // str "until"
	add	x0, x0, #2816
	mov	x1, x19
	bl	sub_22681c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2101248
	ldr	x0, [x8, #2872]
	adrp	x8, #2080768
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fadd	d0, d0, d1
	fcmp	d8, d0
	csel	x0, x20, xzr, gt
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L227a54
L227a50:
	mov	x21, #0
L227a54:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret

// @function 227a80   
sub_227a80:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x23, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2080768
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1835008  // str "code"
	add	x2, x2, #2240
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x23, #200
	b.ne	L227c50
	adrp	x26, #2101248
	ldr	x0, [x26, #2632]
	adrp	x8, #2076672
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2076672
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L227c50
	adrp	x2, #1961984  // str "holder"
	add	x2, x2, #2336
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x26, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	tbz	w23, #0, L227c50
	ldr	x23, [x21, #40]
	adrp	x24, #1961984  // str "holder"
	add	x24, x24, #2336
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	sub_227cb0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x1, [x21, #40]
	adrp	x0, #1835008  // str "code"
	add	x0, x0, #2240
	mov	x2, x20
	bl	sub_227cb0
	ldr	x23, [x21, #40]
	ldr	x24, [x26, #2632]
	adrp	x25, #1961984  // str "until"
	add	x25, x25, #2816
	mov	x0, x19
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	adrp	x8, #2080768
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #1961984  // str "%.0f"
	add	x2, x2, #2848
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	bl	sub_227cb0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	sub_2218fc
	ldr	x0, [x21, #32]
	ldr	x8, [x0, #16]
	mov	x1, x20
	mov	x2, #0
	blr	x8
	b	L227c88
L227c50:
	ldr	x21, [x21, #32]
	adrp	x0, #1961984  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u043a\u043e\u0434, \u043f\u0440\u043e\u0432\u0435\u0440\u044c \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0435\u0449\u0451 \u0440\u0430\u0437."
	add	x0, x0, #2784
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x21, #16]
	mov	x0, x21
	mov	x1, #0
	mov	x2, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
L227c88:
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

// @function 227cb0   
sub_227cb0:
	cbz	x1, L227da4
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x21, x1
	mov	x20, x0
	adrp	x8, #2101248
	ldr	x22, [x8, #2568]
	adrp	x8, #2076672
	ldr	x23, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2101248
	ldr	x0, [x8, #2632]
	adrp	x8, #2080768
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x20, x21, [sp]
	adrp	x2, #1961984  // str "verify.%@.%@"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2076672
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x22
	mov	x2, x19
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
L227da4:
	ret

// @function 227da8   
sub_227da8:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x2
	mov	x20, x0
	mov	x0, x1
	bl	sub_227ea8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	sub_227ea8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1724416
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #231492
	str	d0, [sp, #16]
	adr	x8, #320
	nop
	adrp	x9, #1814528
	add	x9, x9, #1856
	stp	x8, x9, [sp, #24]
	ldr	x8, [x20, #48]
	str	x8, [sp, #72]
	stp	x21, x0, [sp, #40]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #1724416
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret

// @function 227ea8   
sub_227ea8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	cmp	x0, #256, lsl #12
	b.hs	L227ec8
L227ec0:
	mov	x19, #0
	b	L227f30
L227ec8:
	mov	x19, x0
	tbnz	x0, #63, L227edc
	mov	x0, x19
	bl	imp_malloc_zone_from_ptr
	cbz	x0, L227ec0
L227edc:
	adrp	x8, #2101248
	ldr	x20, [x8, #3864]
	adrp	x8, #2076672
	ldr	x21, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2076672
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
L227f30:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 227f44   
sub_227f44:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	ldr	x8, [x0, #64]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L227f8c
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L227f8c:
	mov	x19, x0
	mov	w9, #1
	strb	w9, [x8, #24]
	mov	x23, x0
	ldr	x22, [x23, #32]!
	adrp	x24, #2101248
	ldr	x0, [x24, #3168]
	adrp	x8, #2076672
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2076672
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x23
	tbnz	w0, #0, L228000
	mov	x25, x19
	ldr	x22, [x25, #40]!
	ldr	x0, [x24, #3168]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L228008
L228000:
	ldr	x0, [x25]
	b	L22800c
L228008:
	mov	x0, #0
L22800c:
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x23]
	bl	sub_2281b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L228038
	mov	x0, x22
	bl	imp_objc_retain
	b	L228048
L228038:
	ldr	x0, [x19, #40]
	bl	sub_2281b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L228048:
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x22, [x8, #2560]
	ldr	x25, [x19, #48]
	adrp	x8, #1957888  // str "id "
	add	x8, x8, #3520
	adrp	x9, #1957888  // str "no id"
	add	x9, x9, #3552
	cmp	x21, #0
	csel	x26, x9, x8, eq
	cbz	x20, L22813c
	adrp	x8, #2076672
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1814528  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #2072576
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1957888  // str ", error "
	add	x0, x0, #3584
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #2712]  // sel log:
	stp	x26, x0, [sp, #8]
	str	x25, [sp]
	adrp	x2, #1957888  // str "verify: comment posted under %@ (%@%@)"
	add	x2, x2, #3488
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x19, [x19, #56]
	cbnz	x21, L228170
	adrp	x0, #1957888  // str "TikTok \u043d\u0435 \u0434\u0430\u043b \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u043d\u0430\u043f\u0438\u0448\u0438 \u043a\u043e\u0434 \u0432\u0440\u0443\u0447\u043d\u0443\u044e."
	add	x0, x0, #3616
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	mov	x2, #0
	mov	x3, x22
	blr	x8
	mov	x0, x22
	bl	imp_objc_release
	b	L22818c
L22813c:
	adrp	x8, #1814528  // str ""
	add	x8, x8, #2368
	cmp	x21, #0
	csel	x8, x8, x21, eq
	adrp	x9, #2072576
	ldr	x1, [x9, #2712]  // sel log:
	stp	x26, x8, [sp, #8]
	str	x25, [sp]
	adrp	x2, #1957888  // str "verify: comment posted under %@ (%@%@)"
	add	x2, x2, #3488
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x19, [x19, #56]
L228170:
	add	x8, x19, #16
	ldr	x8, [x8]
	mov	x0, x19
	mov	w1, #1
	mov	x2, x21
	mov	x3, #0
	blr	x8
L22818c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	b	imp_objc_release

// @function 2281b4   
sub_2281b4:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #1720320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #1527808
	add	x0, x0, #3289
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x25, #2072576
	cbz	x0, L228274
	ldr	x20, [x25, #2936]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L228274
	adrp	x1, #1884160  // str "commentID"
	add	x1, x1, #3808
	mov	x0, x19
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2097152
	ldr	x0, [x8, #2632]
	adrp	x8, #2072576
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	b	L2283f0
L228274:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	adrp	x8, #1884160  // str "comment"
	add	x8, x8, #3744
	stp	q0, q0, [sp]
	adrp	x9, #1884160  // str "commentModel"
	add	x9, x9, #3776
	adrp	x10, #1896448  // str "data"
	add	x10, x10, #3680
	stp	x8, x9, [sp, #72]
	str	x10, [sp, #88]
	adrp	x8, #2097152
	ldr	x0, [x8, #2592]
	adrp	x8, #2072576
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2072576
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #96
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22837c
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
L2282f0:
	mov	x27, #0
	ldr	x23, [x25, #2936]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L228300:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L228318
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L228318:
	ldr	x8, [sp, #8]
	ldr	x1, [x8, x27, lsl #3]
	mov	x0, x19
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x21, L22834c
	mov	x0, x24
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22838c
L22834c:
	mov	x0, x24
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L228300
	mov	x2, sp
	add	x3, sp, #96
	mov	x0, x20
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L2282f0
L22837c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x21, #0
	b	L2283f4
L22838c:
	adrp	x1, #1884160  // str "commentID"
	add	x1, x1, #3808
	mov	x0, x24
	bl	sub_2284c4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2097152
	ldr	x0, [x8, #2632]
	adrp	x8, #2072576
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
L2283f0:
	bl	imp_objc_release
L2283f4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1720320
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L228438
	mov	x0, x21
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L228438:
	bl	imp___stack_chk_fail

// @function 22843c   
sub_22843c:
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
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #64
	ldr	x1, [x19, #64]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 228490   
sub_228490:
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbz	w9, L2284a4
	ret
L2284a4:
	mov	w9, #1
	strb	w9, [x8, #24]
	ldr	x0, [x0, #32]
	ldr	x4, [x0, #16]
	mov	w1, #1
	mov	x2, #0
	mov	x3, #0
	br	x4

// @function 2284c4   
sub_2284c4:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #1720320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L228734
	adrp	x8, #2072576
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L228734
	adrp	x8, #2097152
	ldr	x0, [x8, #2584]
	adrp	x8, #2072576
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L22856c
	adrp	x8, #2072576
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L2287d0
L22856c:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, L22859c
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	L2285a8
L22859c:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
L2285a8:
	mov	x23, x0
	cbz	x0, L228610
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L228734
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	sub	x1, x29, #128
	mov	x0, x23
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #128
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L2285ec:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L228740
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L22873c
	add	x8, x8, #1
	b	L2285ec
L228610:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L228734
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2072576
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1818624  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #2097152
	ldr	x0, [x8, #2592]
	adrp	x8, #2072576
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2072576
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22872c
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #2076672
L2286b0:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L2286c0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L2286d8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L2286d8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, L228758
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L2286c0
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2076672
	cbnz	x0, L2286b0
L22872c:
	mov	x0, x22
	bl	imp_objc_release
L228734:
	mov	x21, #0
	b	L2287d8
L22873c:
	cbz	x12, L228748
L228740:
	cmp	w11, #35
	b.ne	L22878c
L228748:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L2287cc
L228758:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L228824
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L228824
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L228828
L22878c:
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
	b.eq	L228734
	adrp	x8, #2076672
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L2287cc:
	mov	x29, x29
L2287d0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L2287d8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1720320
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L228834
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L228824:
	mov	x21, #0
L228828:
	mov	x0, x22
	bl	imp_objc_release
	b	L2287d8
L228834:
	bl	imp___stack_chk_fail
	b	L228860
	b	L228860
	b	L228860
	b	L228860
	b	L228860
	b	L228860
	b	L228860
	b	L228860
	b	L228860
	b	L228860
L228860:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L22887c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L228734
L22887c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 228884   
sub_228884:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x23, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4329472
	strb	wzr, [x8, #248]
	adrp	x8, #2076672
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1957888  // str "token"
	add	x2, x2, #3904
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x23, #200
	b.ne	L2289d0
	adrp	x28, #2097152
	ldr	x0, [x28, #2632]
	adrp	x8, #2072576
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2072576
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L228a14
	adrp	x8, #2072576
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #64
	b.ne	L228a14
	ldr	x0, [x21, #32]
	mov	x1, x20
	bl	sub_2212e0
	ldr	x1, [x21, #32]
	adrp	x0, #1830912  // str "code"
	add	x0, x0, #2240
	mov	x2, #0
	bl	sub_227cb0
	ldr	x1, [x21, #32]
	adrp	x0, #1957888  // str "until"
	add	x0, x0, #2816
	mov	x2, #0
	bl	sub_227cb0
	adrp	x2, #1884160  // str "cid"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x28, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #4329472
	tbz	w0, #0, L228b30
	adrp	x2, #1884160  // str "cid"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L228b38
L2289d0:
	adrp	x2, #1818624  // str "error"
	add	x2, x2, #1568
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x23, #429
	b.eq	L228a5c
	cmp	x23, #410
	b.eq	L228a90
	cmp	x23, #404
	b.ne	L228ae0
	ldr	x0, [x21, #40]
	ldr	x8, [x0, #16]
	b	L228af4
L228a14:
	adrp	x2, #1818624  // str "error"
	add	x2, x2, #1568
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x21, [x21, #40]
L228a38:
	add	x24, x21, #16
	adrp	x0, #1957888  // str "TikTok \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u0441\u0435\u0440\u0432\u0435\u0440\u0443, \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0435\u0449\u0451 \u0440\u0430\u0437."
	add	x0, x0, #4064
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [x24]
	b	L228ac4
L228a5c:
	adrp	x8, #2076672
	ldr	x1, [x8, #904]  // sel isEqual:
	adrp	x2, #1957888  // str "too often"
	add	x2, x2, #4000
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x21, [x21, #40]
	cbnz	w0, L228aec
	adrp	x0, #1957888  // str "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u0440\u043e\u0432\u0435\u0440\u043e\u043a \u044d\u0442\u043e\u0433\u043e \u043a\u043e\u0434\u0430, \u0432\u043e\u0437\u044c\u043c\u0438 \u043d\u043e\u0432\u044b\u0439."
	add	x0, x0, #4032
	bl	sub_38ac0
	mov	x29, x29
	b	L228ab8
L228a90:
	ldr	x1, [x21, #32]
	adrp	x0, #1830912  // str "code"
	add	x0, x0, #2240
	mov	x2, #0
	bl	sub_227cb0
	ldr	x21, [x21, #40]
	adrp	x0, #1957888  // str "\u041a\u043e\u0434 \u0443\u0441\u0442\u0430\u0440\u0435\u043b, \u0432\u043e\u0437\u044c\u043c\u0438 \u043d\u043e\u0432\u044b\u0439."
	add	x0, x0, #3968
	bl	sub_38ac0
	mov	x29, x29
L228ab8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x8, [x21, #16]
L228ac4:
	mov	x0, x21
	mov	x1, #-1
	mov	x2, x23
	blr	x8
	mov	x0, x23
L228ad8:
	bl	imp_objc_release
	b	L228b00
L228ae0:
	ldr	x21, [x21, #40]
	cmp	x23, #503
	b.ne	L228a38
L228aec:
	ldr	x8, [x21, #16]
	mov	x0, x21
L228af4:
	mov	x1, #0
	mov	x2, #0
	blr	x8
L228b00:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release
L228b30:
	ldr	x0, [x8, #232]
	bl	imp_objc_retain
L228b38:
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #1830912  // str "aweme"
	add	x2, x2, #2912
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x0, [x28, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x28, #4329472
	tbz	w0, #0, L228ba8
	adrp	x2, #1830912  // str "aweme"
	add	x2, x2, #2912
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L228bb0
L228ba8:
	ldr	x0, [x28, #224]
	bl	imp_objc_retain
L228bb0:
	mov	x24, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #4329472
	ldr	x25, [x8, #232]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L228c04
	mov	x0, x22
	mov	x1, x24
	bl	sub_228d18
L228c04:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L228c38
	adrp	x8, #2072576
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L228c38
	mov	x0, x25
	mov	x1, x24
	bl	sub_228d18
L228c38:
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x26, #2097152
	adrp	x27, #2072576
	cbnz	x0, L228c74
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	x0, L228c74
	ldr	x0, [x26, #2560]
	ldr	x1, [x27, #2712]
	adrp	x2, #1961984  // str "verify: no comment id to remove"
	add	x2, x2, #0
	bl	imp_objc_msgSend
L228c74:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x28, #224]
	str	xzr, [x28, #224]
	bl	imp_objc_release
	adrp	x8, #4329472
	ldr	x0, [x8, #232]
	str	xzr, [x8, #232]
	bl	imp_objc_release
	ldr	x0, [x26, #2560]
	ldr	x1, [x27, #2712]
	adrp	x2, #1957888  // str "verify: account verified"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
	adrp	x8, #2097152
	ldr	x0, [x8, #2616]
	adrp	x8, #2072576
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	adrp	x2, #1835008  // str "CLDVerifyChanged"
	add	x2, x2, #2848
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x21, #40]
	ldr	x8, [x0, #16]
	mov	w1, #1
	mov	x2, #0
	blr	x8
	mov	x0, x24
	b	L228ad8

// @function 228d18   
sub_228d18:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x1
	adrp	x8, #1720320
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #1568768
	add	x0, x0, #3253
	bl	imp_objc_getClass
	mov	x25, x0
	adrp	x0, #1961984  // str "deleteCommentItemWithID:shouldUnfavorite:referString:requestPosition:completion:"
	add	x0, x0, #32
	bl	imp_NSSelectorFromString
	cbz	x25, L228f50
	mov	x23, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_class_getClassMethod
	cbz	x0, L228f3c
	mov	x19, x0
	bl	imp_method_getNumberOfArguments
	cmp	w0, #7
	b.ne	L228f3c
	adrp	x8, #2097152
	ldr	x22, [x8, #3160]
	mov	x0, x19
	stp	x21, x20, [sp, #16]
	str	x25, [sp, #8]
	bl	imp_method_getTypeEncoding
	mov	x2, x0
	adrp	x8, #2076672
	ldr	x1, [x8, #1928]  // sel signatureWithObjCTypes:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2101248
	ldr	x0, [x8, #1000]
	adrp	x8, #2097152
	ldr	x1, [x8, #1672]  // sel invocationWithMethodSignature:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2076672
	ldr	x1, [x8, #1792]  // sel setTarget:
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2097152
	ldr	x1, [x8, #1680]  // sel setSelector:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	str	xzr, [sp, #40]
	adrp	x8, #2076672
	ldr	x26, [x8, #1920]  // sel getArgumentTypeAtIndex:
	adrp	x8, #2097152
	ldr	x27, [x8, #1688]  // sel setArgument:atIndex:
	mov	w28, #2
	adrp	x20, #1810432
	add	x20, x20, #2032
	adrp	x21, #1961984  // str "comment_panel"
	add	x21, x21, #96
	adrp	x19, #1568768
	add	x19, x19, #3644
L228e60:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	ldrsb	w1, [x0]
	cmp	w1, #64
	b.ne	L228ec4
	cmp	x28, #6
	csel	x8, x20, xzr, eq
	cmp	x28, #4
	csel	x8, x8, x21, ne
	cmp	x28, #2
	csel	x0, x23, x8, eq
	bl	imp_objc_retain
	str	x0, [sp, #32]
	add	x2, sp, #32
	mov	x0, x22
	mov	x1, x27
	mov	x3, x28
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	b	L228ee8
L228ec4:
	mov	x0, x19
	mov	w2, #12
	bl	imp_memchr
	cbz	x0, L228f60
	add	x2, sp, #40
	mov	x0, x22
	mov	x1, x27
	mov	x3, x28
	bl	imp_objc_msgSend
L228ee8:
	add	x8, x28, #1
	cmp	x28, #6
	mov	x28, x8
	b.lo	L228e60
	adrp	x8, #2097152
	ldr	x1, [x8, #1696]  // sel retainArguments
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2097152
	ldr	x1, [x8, #1704]  // sel invoke
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2097152
	ldr	x0, [x8, #2560]
	adrp	x8, #2072576
	ldr	x1, [x8, #2712]  // sel log:
	str	x23, [sp]
	adrp	x2, #1961984  // str "verify: asked TikTok to remove the code's comment %@"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	b	L228f7c
L228f3c:
	adrp	x0, #1961984  // str "deleteCommentsWithCids:itemID:completion:"
	add	x0, x0, #224
	bl	imp_NSSelectorFromString
	mov	x19, x0
	b	L228fac
L228f50:
	adrp	x0, #1961984  // str "deleteCommentsWithCids:itemID:completion:"
	add	x0, x0, #224
	bl	imp_NSSelectorFromString
	b	L22902c
L228f60:
	adrp	x8, #2097152
	ldr	x0, [x8, #2560]
	adrp	x8, #2072576
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1961984  // str "verify: the removal call has another shape here"
	add	x2, x2, #160
	bl	imp_objc_msgSend
L228f7c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L228f94:
	adrp	x0, #1961984  // str "deleteCommentsWithCids:itemID:completion:"
	add	x0, x0, #224
	bl	imp_NSSelectorFromString
	mov	x19, x0
	ldp	x21, x20, [sp, #16]
	ldr	x25, [sp, #8]
L228fac:
	adrp	x8, #2072576
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L22902c
	mov	x0, x25
	mov	x1, x19
	bl	imp_class_getClassMethod
	cbz	x0, L22902c
	bl	imp_method_getNumberOfArguments
	cmp	w0, #5
	b.ne	L22902c
	str	x20, [sp, #48]
	adrp	x8, #2097152
	ldr	x0, [x8, #2592]
	adrp	x8, #2072576
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x4, #1806336
	add	x4, x4, #2064
	mov	x0, x25
	mov	x1, x19
	mov	x2, x22
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L22902c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #1716224
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L229074
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
L229074:
	bl	imp___stack_chk_fail
	mov	x19, x0
	cmp	w1, #1
	b.ne	L229120
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L22902c
	b	L2290a4
	b	L2290a4
	b	L2290a4
	b	L2290a4
L2290a4:
	mov	x19, x0
	cmp	w1, #1
	b.ne	L229120
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2093056
	ldr	x22, [x8, #2560]
	adrp	x8, #2072576
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #1957888  // str "verify: removal call failed %@"
	add	x2, x2, #192
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L228f94
	mov	x19, x0
	bl	imp_objc_end_catch
L229120:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 22912c   
sub_22912c:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2093056
	ldr	x0, [x8, #2560]
	and	x8, x1, #0xff
	adrp	x9, #2068480
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #1957888  // str "verify: TikTok answered the removal of the code's comment (%ld)"
	add	x2, x2, #64
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret

// @function 229168   
sub_229168:
	ret

// @function 22916c   
sub_22916c:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2093056
	ldr	x0, [x8, #2808]
	adrp	x8, #2068480
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2068480
	ldr	x25, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L229228
	adrp	x8, #2068480
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x19, L229230
L2291f8:
	adrp	x8, #2093056
	ldr	x0, [x8, #2960]
	adrp	x8, #2076672
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L229234
L229228:
	mov	x22, #0
	cbnz	x19, L2291f8
L229230:
	mov	x23, #0
L229234:
	adrp	x8, #2093056
	ldr	x26, [x8, #2560]
	ldr	x27, [x21, #32]
	nop
	ldr	x0, [x8, #2584]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L2292c4
	adrp	x8, #2072576
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1814528  // str "error"
	add	x2, x2, #1568
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1810432  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2068480
	ldr	x1, [x9, #2712]  // sel log:
	stp	x22, x8, [sp, #8]
	str	x27, [sp]
	adrp	x2, #1957888  // str "verify: POST %@ \u2192 %ld %@"
	add	x2, x2, #256
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L2292ec
L2292c4:
	adrp	x8, #2068480
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x8, #1810432  // str ""
	add	x8, x8, #2368
	stp	x22, x8, [sp, #8]
	str	x27, [sp]
	adrp	x2, #1957888  // str "verify: POST %@ \u2192 %ld %@"
	add	x2, x2, #256
	mov	x0, x26
	bl	imp_objc_msgSend
L2292ec:
	adrp	x8, #1716224
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #226116
	adr	x8, #140
	nop
	str	d0, [sp, #32]
	adrp	x9, #1716224
	add	x9, x9, #3024
	stp	x8, x9, [sp, #40]
	ldr	x0, [x21, #40]
	bl	imp_objc_retain
	stp	x23, x22, [sp, #64]
	str	x0, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #1716224
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret

// @function 22938c   
sub_22938c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x0
	ldp	x22, x19, [x0, #40]
	ldr	x20, [x0, #32]
	adrp	x8, #2093056
	ldr	x0, [x8, #2584]
	adrp	x8, #2068480
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L2293dc
	ldr	x2, [x21, #40]
	b	L2293e0
L2293dc:
	mov	x2, #0
L2293e0:
	ldr	x3, [x20, #16]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3

// @function 2293fc   
sub_2293fc:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	cmp	w0, #9
	b.gt	L229484
	mov	x19, x0
	bl	sub_221468
	tbnz	w0, #0, L229484
	adr	x8, #938304
	nop
	ldr	d0, [x8, w19, sxtw #3]
	nop
	ldr	d1, #226632
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	adrp	x8, #1716224
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #225980
	adr	x8, #60
	nop
	str	d0, [sp, #16]
	adrp	x9, #1716224
	add	x9, x9, #3664
	stp	x8, x9, [sp, #24]
	str	w19, [sp, #40]
	adrp	x1, #1716224
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	bl	imp_dispatch_after
L229484:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 229494   
sub_229494:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	bl	sub_221468
	tbnz	w0, #0, L2294ec
	adrp	x8, #1716224
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #225872
	str	d0, [sp, #16]
	adr	x8, #52
	nop
	adrp	x9, #1806336
	add	x9, x9, #2096
	stp	x8, x9, [sp, #24]
	ldr	w8, [x19, #32]
	str	w8, [sp, #40]
	add	x0, sp, #8
	bl	sub_225ddc
L2294ec:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 2294fc   
sub_2294fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x21, #1
	b.ne	L2295a4
	adrp	x8, #2093056
	ldr	x0, [x8, #3872]
	adrp	x8, #2080768
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #1847296  // str "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d"
	add	x0, x0, #288
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #1957888  // str "\u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u0441 \u043a\u043e\u0434\u043e\u043c \u0443\u0434\u0430\u043b\u0451\u043d"
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L2295dc
L2295a4:
	cbz	x21, L2295e8
	cbz	x19, L2295e8
	adrp	x8, #2093056
	ldr	x0, [x8, #3872]
	adrp	x8, #2080768
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x2, x19
	bl	imp_objc_msgSend
L2295dc:
	mov	x0, x20
	bl	imp_objc_release
	b	L2295f4
L2295e8:
	ldr	w8, [x20, #32]
	add	w0, w8, #1
	bl	sub_2293fc
L2295f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2296d4   
sub_2296d4:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x28, #2093056
	ldr	x0, [x28, #2880]
	adrp	x8, #2072576
	ldr	x22, [x8, #384]  // sel string
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #2068480
	ldr	x21, [x26, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x9, #2076672
	adrp	x8, #2072576
	cbz	x0, L2297d8
	mov	x23, #0
	ldr	x24, [x9, #600]
	ldr	x25, [x8, #424]
	adrp	x27, #1957888  // str "%C"
	add	x27, x27, #576
	ldr	x26, [x26, #2944]
L229758:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.hs	L2297d8
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	sub	w8, w0, #48
	cmp	w8, #10
	b.lo	L22979c
	and	w8, w0, #0xffffffdf
	sub	w8, w8, #65
	and	w8, w8, #0xffff
	cmp	w8, #25
	b.hi	L2297b8
L22979c:
	bl	imp___toupper
	and	w8, w0, #0xffff
	str	x8, [sp]
	mov	x0, x20
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
L2297b8:
	add	x23, x23, #1
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x21, x26
	cmp	x23, x0
	b.lo	L229758
	mov	x21, x26
L2297d8:
	ldr	x0, [x28, #2880]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L229884
	mov	x23, #0
	adrp	x8, #2072576
	ldr	x24, [x8, #1424]  // sel appendString:
	adrp	x8, #2076672
	ldr	x25, [x8, #600]  // sel characterAtIndex:
	adrp	x8, #2072576
	ldr	x26, [x8, #424]  // sel appendFormat:
	adrp	x27, #1810432  // str "-"
	add	x27, x27, #4000
	adrp	x28, #1957888  // str "%C"
	add	x28, x28, #576
L22982c:
	cbz	x23, L229848
	and	x8, x23, #0x3
	cbnz	x8, L229848
	mov	x0, x22
	mov	x1, x24
	mov	x2, x27
	bl	imp_objc_msgSend
L229848:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	str	x0, [sp]
	mov	x0, x22
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	add	x23, x23, #1
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.lo	L22982c
L229884:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 2298b8   
sub_2298b8:
	sub	sp, sp, #272
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_221468
	tbz	w0, #0, L229c18
	adrp	x8, #2097152
	ldr	x21, [x8, #368]
	adrp	x0, #1847296  // str "\u041f\u043e\u0434\u0430\u0440\u043e\u0447\u043d\u044b\u0439 \u043a\u043e\u0434"
	add	x0, x0, #384
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #80]  // sel withTitle:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #1957888  // str "\u0412\u0432\u0435\u0434\u0438 \u043a\u043e\u0434 \u0446\u0435\u043b\u0438\u043a\u043e\u043c, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 ABCD-EFGH-JKLM. \u041e\u0434\u0438\u043d \u043a\u043e\u0434 \u043c\u043e\u0436\u043d\u043e \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043e\u0434\u0438\u043d \u0440\u0430\u0437."
	add	x0, x0, #352
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #128]  // sel subtitle:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x1, [x8, #88]  // sel field:text:
	adrp	x2, #1957888  // str "XXXX-XXXX-XXXX"
	add	x2, x2, #384
	mov	x0, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #3032]  // sel setAutocapitalizationType:
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #2072576
	ldr	x1, [x8, #3040]  // sel setAutocorrectionType:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2076672
	ldr	x1, [x8, #2288]  // sel setSpellCheckingType:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x1, [x8, #1712]  // sel setKeyboardType:
	mov	x0, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x0, [x8, #3112]
	adrp	x8, #1716224
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	adrp	x8, #2072576
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2097152
	ldr	x0, [x8, #1008]
	adrp	x8, #2068480
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2076672
	ldr	x24, [x8, #1568]  // sel changed:
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2072576
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x24
	mov	w4, #131072
	bl	imp_objc_msgSend
	add	x0, sp, #120
	mov	x1, x21
	bl	imp_objc_initWeak
	add	x0, sp, #112
	mov	x1, x22
	bl	imp_objc_initWeak
	add	x27, sp, #80
	stp	xzr, x27, [sp, #80]
	nop
	ldr	d0, #224812
	str	d0, [sp, #96]
	strb	wzr, [sp, #104]
	adrp	x0, #1957888  // str "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c"
	add	x0, x0, #416
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1716224
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #224080
	str	d0, [sp, #16]
	adr	x8, #532
	nop
	adrp	x9, #1806336
	add	x9, x9, #2208
	stp	x8, x9, [sp, #24]
	add	x25, sp, #8
	add	x24, x25, #56
	add	x1, sp, #112
	mov	x0, x24
	bl	imp_objc_copyWeak
	add	x25, x25, #64
	add	x1, sp, #120
	mov	x0, x25
	bl	imp_objc_copyWeak
	str	x27, [sp, #56]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #2088960
	ldr	x1, [x8, #104]  // sel primary:keepOpen:tap:
	add	x4, sp, #8
	mov	x0, x21
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	adrp	x0, #1822720  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2088960
	ldr	x1, [x8, #112]  // sel quiet:tap:
	mov	x0, x21
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x1, [x8, #120]  // sel show
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp_objc_destroyWeak
	add	x0, sp, #80
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #112
	bl	imp_objc_destroyWeak
	add	x0, sp, #120
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L229c78
L229c18:
	adrp	x8, #1716224
	ldr	x8, [x8, #768]
	str	x8, [sp, #128]
	nop
	ldr	d0, #223768
	str	d0, [sp, #136]
	adr	x8, #200
	nop
	adrp	x9, #1781760
	add	x9, x9, #1248
	stp	x8, x9, [sp, #144]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #160]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #168]
	add	x1, sp, #128
	mov	x0, x21
	bl	sub_227460
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x21, [sp, #160]
L229c78:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	add	sp, sp, #272
	ret
	b	L229cbc
	mov	x19, x0
	b	L229cd0
L229cbc:
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp_objc_destroyWeak
L229cd0:
	add	x0, sp, #80
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #112
	bl	imp_objc_destroyWeak
	add	x0, sp, #120
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 229cf8   
sub_229cf8:
	cbz	w1, L229d08
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	b	sub_2298b8
L229d08:
	ret

// @function 229d0c   
sub_229d0c:
	sub	sp, sp, #272
	stp	d9, d8, [sp, #160]
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x21, x0
	adrp	x8, #1716224
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	add	x20, x0, #56
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1810432  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	sub_2296d4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2068480
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #14
	b.ne	L22a110
	ldr	x8, [x21, #48]
	ldr	x8, [x8, #8]
	ldrb	w9, [x8, #24]
	cbnz	w9, L22a240
	mov	w9, #1
	strb	w9, [x8, #24]
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2080768
	ldr	x1, [x8, #1376]  // sel resignFirstResponder
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1716224
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d8, #223296
	str	d8, [sp, #16]
	adr	x8, #1176
	nop
	adrp	x9, #1806336
	add	x9, x9, #2160
	stp	x8, x9, [sp, #24]
	ldr	x8, [x21, #48]
	str	x8, [sp, #56]
	add	x8, sp, #8
	add	x20, x8, #56
	add	x1, x21, #64
	mov	x0, x20
	bl	imp_objc_copyWeak
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x21, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	add	x0, sp, #8
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2093056
	ldr	x0, [x8, #2928]
	adrp	x8, #2068480
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	bl	sub_2184dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L22a15c
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L22a188
	cbz	x24, L22a1d0
	adrp	x8, #2093056
	ldr	x26, [x8, #2952]
	nop
	ldr	x28, [x8, #2792]
	adrp	x8, #2068480
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x2, #1957888  // str "/promo/redeem"
	add	x2, x2, #640
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2072576
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #1814528  // str "POST"
	add	x2, x2, #2144
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2072576
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2072576
	ldr	x27, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #1814528  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #1814528  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x3, #1830912  // str "x-skytok-verify"
	add	x3, x3, #3136
	mov	x0, x26
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2093056
	ldr	x28, [x8, #2960]
	adrp	x8, #1814528  // str "uid"
	add	x8, x8, #2048
	adrp	x9, #1826816  // str "code"
	add	x9, x9, #2240
	stp	x8, x9, [sp, #112]
	stp	x23, x21, [sp, #128]
	adrp	x8, #2093056
	ldr	x0, [x8, #2584]
	adrp	x8, #2064384
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #128
	add	x3, sp, #112
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x0, x28
	mov	x2, x27
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x0, [x8, #2800]
	adrp	x8, #2064384
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1712128
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	str	d8, [sp, #80]
	adr	x8, #2632
	nop
	adrp	x9, #1712128
	add	x9, x9, #3072
	stp	x8, x9, [sp, #88]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x8, #2068480
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #72
	mov	x0, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	b	L22a1f8
L22a110:
	add	x0, x21, #64
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x0, #1953792  // str "\u0412 \u043a\u043e\u0434\u0435 12 \u0431\u0443\u043a\u0432 \u0438 \u0446\u0438\u0444\u0440: XXXX-XXXX-XXXX."
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #96]  // sel setError:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L22a240
L22a15c:
	adrp	x0, #1863680  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0439\u0434\u0438 \u0432 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 TikTok."
	add	x0, x0, #608
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x8, [x22, #16]
	mov	x0, x22
	mov	x1, #0
	mov	x2, x26
	blr	x8
	b	L22a1f8
L22a188:
	adrp	x8, #2064384
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x0, #1953792  // str "need_verify"
	add	x0, x0, #608
	mov	x2, x0
	bl	imp_objc_msgSend
	adrp	x0, #1953792  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0432 \u00ab\u041c\u043e\u0438\u0445 \u0437\u043d\u0430\u0447\u043a\u0430\u0445\u00bb."
	add	x0, x0, #704
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x8, [x22, #16]
	mov	x0, x22
	mov	x1, #0
	mov	x2, x26
	blr	x8
	b	L22a1f8
L22a1d0:
	mov	x0, #0
	mov	x1, #0
	bl	sub_22a970
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x8, [x22, #16]
	mov	x0, x22
	mov	x1, #0
	mov	x2, x26
	blr	x8
L22a1f8:
	mov	x0, x26
	bl	imp_objc_release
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
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
L22a240:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1712128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22a284
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	d9, d8, [sp, #160]
	add	sp, sp, #272
	ret
L22a284:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 22a2a0   
sub_22a2a0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #480
	mov	x19, x2
	mov	x22, x0
	adrp	x8, #1712128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x8, [x22, #48]
	ldr	x8, [x8, #8]
	strb	wzr, [x8, #24]
	cbz	x0, L22a328
	add	x0, x22, #56
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2084864
	ldr	x1, [x8, #96]  // sel setError:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	L22a7f0
L22a328:
	str	x21, [sp, #16]
	adrp	x8, #2088960
	ldr	x0, [x8, #3240]
	adrp	x8, #2064384
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x0, [x8, #2928]
	adrp	x8, #2064384
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #3144]  // sel refreshShared
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	str	x22, [sp, #32]
	add	x0, x22, #56
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #448]  // sel close
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x0, [x8, #2784]
	adrp	x8, #2064384
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	str	x20, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #224
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22a514
	mov	x26, x0
	ldr	x8, [sp, #144]
	ldr	x23, [x8]
L22a420:
	mov	x22, #0
	adrp	x8, #2064384
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #2068480
	ldr	x19, [x8, #2496]  // sel badgeForID:
	adrp	x8, #2064384
	ldr	x21, [x8, #3936]  // sel addObject:
L22a444:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L22a45c
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L22a45c:
	ldr	x8, [sp, #136]
	ldr	x20, [x8, x22, lsl #3]
	adrp	x8, #2088960
	ldr	x0, [x8, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L22a4dc
	adrp	x8, #2088960
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x20, L22a4e0
	ldr	x0, [sp, #48]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L22a4e0
L22a4dc:
	mov	x20, #0
L22a4e0:
	mov	x0, x20
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x26
	b.lo	L22a444
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L22a420
L22a514:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x1, [x8, #3520]  // sel count
	ldr	x19, [sp, #48]
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	cbz	x0, L22a554
	adrp	x8, #2088960
	ldr	x0, [x8, #3848]
	adrp	x8, #2076672
	ldr	x1, [x8, #776]  // sel showBadges:startingAt:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
L22a554:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #64
	add	x3, sp, #208
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22a7c8
	ldr	x8, [sp, #80]
	ldr	x20, [x8]
	adrp	x22, #2068480
	adrp	x19, #1814528  // str "frame:"
	add	x19, x19, #3616
L22a598:
	mov	x23, #0
	adrp	x8, #2064384
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	ldr	x28, [x22, #520]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L22a5b8:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L22a5d0
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L22a5d0:
	ldr	x8, [sp, #72]
	ldr	x26, [x8, x23, lsl #3]
	adrp	x8, #2088960
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L22a610
	mov	x0, x26
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	cbnz	w0, L22a63c
L22a610:
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L22a5b8
	add	x2, sp, #64
	add	x3, sp, #208
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L22a598
	b	L22a7c8
L22a63c:
	adrp	x8, #2068480
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x26
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2088960
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #1851392  // str "avatar.frameID"
	add	x3, x3, #1152
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_21c4cc
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cbnz	x0, L22a7c0
	ldr	x8, [sp, #32]
	ldr	x19, [x8, #32]
	cbz	x19, L22a7c0
	adrp	x8, #2088960
	ldr	x21, [x8, #2728]
	adrp	x0, #1953792  // str "\u041d\u043e\u0432\u0430\u044f \u0440\u0430\u043c\u043a\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u0430"
	add	x0, x0, #480
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #1953792  // str "\u041e\u043d\u0430 \u0443\u0436\u0435 \u043d\u0430\u0434\u0435\u0442\u0430. \u0421\u043c\u0435\u043d\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0432 \u00ab\u041c\u043e\u0438 \u0431\u0435\u0439\u0434\u0436\u0438\u00bb."
	add	x0, x0, #512
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x0, #1953792  // str "\u041a\u043b\u0430\u0441\u0441"
	add	x0, x0, #544
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
	adrp	x22, #2088960
	ldr	x0, [x22, #2592]
	adrp	x8, #2064384
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #200
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1810432  // str "sparkles"
	add	x8, x8, #640
	str	x8, [sp, #192]
	ldr	x0, [x22, #2592]
	add	x2, sp, #192
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2068480
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #1802240
	add	x8, x8, #2128
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x19
	mov	x3, x23
	mov	x4, x26
	mov	x5, x28
	mov	x6, x20
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L22a7c0:
	mov	x0, x24
	bl	imp_objc_release
L22a7c8:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x8, [sp, #32]
	ldr	x0, [x8, #40]
	cbz	x0, L22a7e4
	ldr	x8, [x0, #16]
	blr	x8
L22a7e4:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x21, x20, [sp, #16]
L22a7f0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1712128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22a838
	add	sp, sp, #480
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L22a838:
	bl	imp___stack_chk_fail

// @function 22a83c   
sub_22a83c:
	ret

// @function 22a840   
sub_22a840:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x1, x19, #56
	add	x0, x20, #56
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 22a890   
sub_22a890:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #56
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 22a8cc   
sub_22a8cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	add	x0, x20, #48
	ldr	x1, [x19, #48]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x1, x19, #56
	add	x0, x20, #56
	bl	imp_objc_copyWeak
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 22a928   
sub_22a928:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x20, x0, #56
	add	x0, x0, #64
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #48]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 22a970   
sub_22a970:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1953792  // str "need_verify"
	add	x2, x2, #608
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x0, #1953792  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0432 \u00ab\u041c\u043e\u0438\u0445 \u0437\u043d\u0430\u0447\u043a\u0430\u0445\u00bb."
	add	x0, x0, #704
	cmp	x20, #401
	b.eq	L22aac0
	tbnz	w8, #0, L22aac0
	adrp	x2, #1953792  // str "not_found"
	add	x2, x2, #736
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x0, #1953792  // str "\u0422\u0430\u043a\u043e\u0433\u043e \u043a\u043e\u0434\u0430 \u043d\u0435\u0442. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0431\u0443\u043a\u0432\u044b \u0438 \u0446\u0438\u0444\u0440\u044b."
	add	x0, x0, #768
	cmp	x20, #404
	b.eq	L22aac0
	tbnz	w8, #0, L22aac0
	adrp	x2, #1953792  // str "expired"
	add	x2, x2, #800
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L22aa10
	adrp	x0, #1953792  // str "\u0421\u0440\u043e\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f \u043a\u043e\u0434\u0430 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0441\u044f."
	add	x0, x0, #832
	b	L22aac0
L22aa10:
	adrp	x2, #1822720  // str "revoked"
	add	x2, x2, #480
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L22aa34
	adrp	x0, #1953792  // str "\u042d\u0442\u043e\u0442 \u043a\u043e\u0434 \u043e\u0442\u043e\u0437\u0432\u0430\u043d."
	add	x0, x0, #864
	b	L22aac0
L22aa34:
	adrp	x2, #1953792  // str "used_up"
	add	x2, x2, #896
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L22aa58
	adrp	x0, #1953792  // str "\u041a\u043e\u0434 \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u0432\u0441\u0435, \u0434\u043b\u044f \u043a\u043e\u0433\u043e \u043e\u043d \u0431\u044b\u043b."
	add	x0, x0, #928
	b	L22aac0
L22aa58:
	adrp	x2, #1953792  // str "already"
	add	x2, x2, #960
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L22aa7c
	adrp	x0, #1953792  // str "\u0422\u044b \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043b \u044d\u0442\u043e\u0442 \u043a\u043e\u0434."
	add	x0, x0, #992
	b	L22aac0
L22aa7c:
	adrp	x2, #1953792  // str "slow_down"
	add	x2, x2, #1024
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #1953792  // str "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u043e\u043f\u044b\u0442\u043e\u043a. \u041f\u043e\u0434\u043e\u0436\u0434\u0438 \u043f\u0430\u0440\u0443 \u043c\u0438\u043d\u0443\u0442."
	add	x8, x8, #1056
	adrp	x9, #1953792  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u0434. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u043f\u043e\u0437\u0436\u0435."
	add	x9, x9, #1120
	adrp	x10, #1953792  // str "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0435\u0449\u0451 \u0440\u0430\u0437."
	add	x10, x10, #1088
	cmp	x20, #0
	csel	x9, x10, x9, eq
	tst	w0, #0x1
	csel	x9, x8, x9, ne
	cmp	x20, #429
	csel	x0, x8, x9, eq
L22aac0:
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 22aaec   
sub_22aaec:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x20, x2
	str	x0, [sp, #24]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x0, [x8, #2808]
	adrp	x8, #2064384
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2064384
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L22ab78
	adrp	x8, #2064384
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	b	L22ab7c
L22ab78:
	mov	x23, #0
L22ab7c:
	str	x19, [sp, #16]
	cbz	x19, L22abb4
	adrp	x8, #2088960
	ldr	x0, [x8, #2960]
	adrp	x8, #2072576
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L22abb8
L22abb4:
	mov	x22, #0
L22abb8:
	adrp	x19, #2088960
	ldr	x0, [x19, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2068480
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1810432  // str "error"
	add	x2, x2, #1568
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2088960
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L22ac54
	adrp	x2, #1810432  // str "error"
	add	x2, x2, #1568
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L22ac58
L22ac54:
	mov	x27, #0
L22ac58:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x0, [x8, #2560]
	adrp	x8, #1806336  // str ""
	add	x8, x8, #2368
	cmp	x27, #0
	csel	x8, x8, x27, eq
	adrp	x9, #2064384
	ldr	x1, [x9, #2712]  // sel log:
	stp	x23, x8, [sp]
	adrp	x2, #1953792  // str "promo: redeem \u2192 %ld %@"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	cmp	x23, #200
	str	x20, [sp, #32]
	b.ne	L22ad04
	adrp	x2, #1814528  // str "badges"
	add	x2, x2, #3648
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2088960
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L22ad14
	adrp	x2, #1814528  // str "badges"
	add	x2, x2, #3648
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L22ad18
L22ad04:
	mov	x21, #0
	mov	x25, #0
	ldp	x19, x10, [sp, #16]
	b	L22ad98
L22ad14:
	mov	x21, #0
L22ad18:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #1822720  // str "fake"
	add	x2, x2, #96
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x19, [sp, #16]
	cbz	w0, L22ad88
	adrp	x2, #1822720  // str "fake"
	add	x2, x2, #96
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	L22ad8c
L22ad88:
	mov	x25, #0
L22ad8c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x10, [sp, #24]
L22ad98:
	adrp	x8, #1712128
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #219288
	str	d0, [sp, #48]
	adr	x8, #212
	nop
	adrp	x9, #1802240
	add	x9, x9, #2256
	stp	x8, x9, [sp, #56]
	str	x25, [sp, #72]
	ldr	x0, [x10, #32]
	bl	imp_objc_retain
	stp	x0, x21, [sp, #80]
	stp	x27, x23, [sp, #96]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #1712128
	ldr	x0, [x0, #808]
	add	x1, sp, #40
	bl	imp_dispatch_async
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret

// @function 22ae84   
sub_22ae84:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #608
	mov	x20, x0
	adrp	x8, #1712128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	ldr	x8, [x0, #32]
	cbz	x8, L22af68
	ldr	x0, [x20, #40]
	adrp	x8, #1712128
	ldr	x8, [x8, #776]
	ldr	x1, [x8]
	ldr	x8, [x0, #16]
	mov	x2, #0
	blr	x8
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2068480
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1810432  // str "kind"
	add	x2, x2, #2688
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2088960
	ldr	x0, [x8, #2632]
	adrp	x8, #2064384
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2064384
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L22afd8
	adrp	x2, #1810432  // str "kind"
	add	x2, x2, #2688
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L22afe0
L22af68:
	ldr	x0, [x20, #64]
	ldr	x19, [x20, #40]
	cmp	x0, #200
	b.ne	L22b42c
	ldr	x8, [x20, #48]
	adrp	x9, #1712128
	ldr	x9, [x9, #776]
	ldr	x9, [x9]
	cmp	x8, #0
	csel	x1, x9, x8, eq
	ldr	x3, [x19, #16]
	ldur	x8, [x29, #-112]
	adrp	x9, #1712128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22b9fc
	mov	x0, x19
	mov	x2, #0
	add	sp, sp, #608
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	br	x3
L22afd8:
	adrp	x20, #1806336  // str ""
	add	x20, x20, #2368
L22afe0:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x19, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1822720  // str "screamer"
	add	x2, x2, #128
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L22b030
	mov	x0, #0
	mov	w1, #29824
	movk	w1, #6866, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1708032
	ldr	x1, [x1, #808]
	adrp	x2, #1798144
	add	x2, x2, #2304
	bl	imp_dispatch_after
	b	L22b9b0
L22b030:
	adrp	x2, #1806336  // str "text"
	add	x2, x2, #1984
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L22b9b0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2084864
	ldr	x0, [x8, #2992]
	adrp	x8, #2064384
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2060288
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #272
	sub	x3, x29, #240
	mov	x0, x27
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22b494
	mov	x9, x0
	stp	x24, x21, [sp, #16]
	str	x20, [sp, #8]
	mov	x21, #0
	ldr	x8, [sp, #288]
	ldr	x20, [x8]
	adrp	x25, #2064384
	stp	x23, x22, [sp, #48]
	mov	x24, x0
	stp	x20, x27, [sp, #32]
L22b0e0:
	mov	x28, #0
	adrp	x8, #2064384
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x24, [sp, #64]
L22b0f0:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L22b108
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L22b108:
	ldr	x8, [sp, #280]
	ldr	x19, [x8, x28, lsl #3]
	adrp	x8, #2084864
	ldr	x0, [x8, #3000]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L22b20c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #208
	add	x3, sp, #336
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22b1f8
	mov	x20, x0
	ldr	x8, [sp, #224]
	ldr	x24, [x8]
L22b17c:
	mov	x27, #0
	ldr	x19, [x25, #968]
L22b184:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L22b19c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L22b19c:
	ldr	x8, [sp, #216]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L22b1cc
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x23
L22b1cc:
	add	x27, x27, #1
	cmp	x27, x20
	b.lo	L22b184
	add	x2, sp, #208
	add	x3, sp, #336
	mov	x0, x22
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L22b17c
L22b1f8:
	mov	x0, x22
	bl	imp_objc_release
	ldp	x23, x22, [sp, #48]
	ldp	x20, x27, [sp, #32]
	ldr	x24, [sp, #72]
L22b20c:
	add	x28, x28, #1
	cmp	x28, x24
	b.lo	L22b0f0
	add	x2, sp, #272
	sub	x3, x29, #240
	mov	x0, x27
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L22b0e0
	mov	x0, x27
	bl	imp_objc_release
	ldp	x20, x24, [sp, #8]
	ldr	x25, [sp, #24]
	cbz	x21, L22b9b0
	adrp	x8, #2084864
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x22, [x8, #2952]  // sel initWithFrame:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #2060288
	ldr	x28, [x8, #3024]  // sel setAutoresizingMask:
	mov	x1, x28
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x0, [x8, #2696]
	adrp	x8, #2060288
	ldr	x1, [x8, #4008]  // sel blackColor
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x19, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x20, x0
	mov	x0, x27
	str	x26, [sp, #64]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x25
	mov	x25, x0
	str	x28, [sp, #72]
	mov	x1, x28
	mov	w2, #18
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x25
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	nop
	ldr	d0, #217836
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x28, [x8, #3032]  // sel addSubview:
	mov	x0, x27
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x0, [x8, #2656]
	adrp	x8, #2060288
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x2, #1806336  // str "text"
	add	x2, x2, #1984
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2084864
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L22b4a0
	adrp	x2, #1806336  // str "text"
	add	x2, x2, #1984
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	L22b4b8
L22b42c:
	ldr	x1, [x20, #56]
	bl	sub_22a970
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	mov	x2, x20
	blr	x8
	ldur	x8, [x29, #-112]
	adrp	x9, #1708032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22b9fc
	mov	x0, x20
	add	sp, sp, #608
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_release
L22b494:
	mov	x0, x27
	bl	imp_objc_release
	b	L22b9b0
L22b4a0:
	adrp	x8, #2060288
	ldr	x1, [x8, #3192]  // sel setText:
	adrp	x2, #1802240  // str ""
	add	x2, x2, #2368
	mov	x0, x26
	bl	imp_objc_msgSend
L22b4b8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2084864
	ldr	x0, [x20, #2696]
	adrp	x8, #2064384
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2084864
	ldr	x0, [x8, #3112]
	adrp	x8, #1708032
	ldr	x8, [x8, #504]
	ldr	d1, [x8]
	adrp	x8, #2064384
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	x8, #4629981891913580544
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2060288
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x1, [x8, #3216]  // sel setAdjustsFontSizeToFitWidth:
	mov	x0, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x1, [x8, #3224]  // sel setMinimumScaleFactor:
	nop
	ldr	d0, #217236
	mov	x0, x26
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2696]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2060288
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	nop
	ldr	s0, #512148
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #6.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x8, #4638144666238189568
	fmov	d5, x8
	fmov	d4, #24.00000000
	bl	imp_CGRectInset
	adrp	x8, #2060288
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #72]
	mov	w2, #18
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x28
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x0, [x8, #3352]
	bl	imp_objc_alloc
	adrp	x8, #2064384
	ldr	x3, [x8, #1248]  // sel removeFromSuperview
	nop
	ldr	x1, [x8, #3880]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #3896]  // sel addGestureRecognizer:
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x28
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x19, [x8, #2744]
	adrp	x28, #1708032
	ldr	x28, [x28, #768]
	str	x28, [sp, #168]
	nop
	ldr	d8, #216856
	str	d8, [sp, #176]
	adr	x8, #832
	nop
	adrp	x9, #1708032
	add	x9, x9, #2368
	stp	x8, x9, [sp, #184]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #200]
	adrp	x8, #2064384
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	fmov	d0, #0.25000000
	add	x2, sp, #168
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2084864
	ldr	x0, [x8, #3240]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x2, #1818624  // str "img"
	add	x2, x2, #1664
	mov	x0, x24
	ldr	x20, [sp, #24]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2084864
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L22b804
	adrp	x2, #1818624  // str "img"
	add	x2, x2, #1664
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L22b808
L22b804:
	mov	x22, #0
L22b808:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #1818624  // str "https://"
	add	x2, x2, #1760
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L22b904
	add	x0, sp, #80
	mov	x1, x25
	bl	imp_objc_initWeak
	adrp	x8, #2084864
	ldr	x0, [x8, #2800]
	adrp	x8, #2060288
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2084864
	ldr	x0, [x8, #2792]
	adrp	x8, #2060288
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x28, [sp, #128]
	str	d8, [sp, #136]
	adr	x8, #512
	nop
	adrp	x9, #1798144
	add	x9, x9, #2336
	stp	x8, x9, [sp, #144]
	add	x8, sp, #128
	add	x20, x8, #32
	add	x1, sp, #80
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x8, #2060288
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #128
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #80
	bl	imp_objc_destroyWeak
L22b904:
	add	x0, sp, #120
	mov	x1, x27
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	x1, #20480
	movk	x1, #56534, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	mov	x19, x0
	str	x28, [sp, #80]
	str	d8, [sp, #88]
	adr	x8, #656
	nop
	adrp	x9, #1708032
	add	x9, x9, #2176
	stp	x8, x9, [sp, #96]
	add	x8, sp, #80
	add	x20, x8, #32
	add	x1, sp, #120
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x1, #1708032
	ldr	x1, [x1, #808]
	add	x2, sp, #80
	mov	x0, x19
	bl	imp_dispatch_after
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #120
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x20, x24, [sp, #8]
L22b9b0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1708032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22b9fc
	add	sp, sp, #608
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L22b9fc:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	b	L22ba14
	mov	x19, x0
L22ba14:
	add	x0, sp, #80
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 22ba28   
sub_22ba28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 22ba6c   
sub_22ba6c:
	b	sub_1dda98

// @function 22ba70   
sub_22ba70:
	ldr	x0, [x0, #32]
	adrp	x8, #2064384
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 22ba84   
sub_22ba84:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	lsr	x8, x0, #20
	cmp	x8, #14
	b.hi	L22bb5c
	adrp	x8, #2084864
	ldr	x0, [x8, #2664]
	adrp	x8, #2060288
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L22bb60
	adrp	x8, #1708032
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #215880
	adr	x8, #136
	nop
	adrp	x9, #1712128
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, x20, #32
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #32]
	adrp	x0, #1708032
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	b	L22bb60
L22bb5c:
	mov	x21, #0
L22bb60:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 22bb84   
sub_22bb84:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 22bbc0   
sub_22bbc0:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	adrp	x8, #2084864
	ldr	x21, [x8, #2744]
	adrp	x20, #1708032
	ldr	x20, [x20, #768]
	str	x20, [sp, #40]
	nop
	ldr	d8, #215632
	adr	x8, #200
	nop
	adrp	x9, #1708032
	add	x9, x9, #2176
	str	d8, [sp, #48]
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x19, x8, #32
	add	x22, x0, #32
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_copyWeak
	str	x20, [sp]
	str	d8, [sp, #8]
	adr	x8, #200
	nop
	adrp	x9, #1773568
	add	x9, x9, #2960
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_copyWeak
	adrp	x8, #2064384
	ldr	x1, [x8, #1256]  // sel animateWithDuration:animations:completion:
	nop
	ldr	d0, #215800
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 22bcbc   
sub_22bcbc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 22bcf4   
sub_22bcf4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 22bd28   
sub_22bd28:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L22bda8
	adrp	x8, #4317184
	ldr	x8, [x8, #280]
	cmn	x8, #1
	b.ne	L22be10
L22bd64:
	adrp	x8, #4317184
	ldr	x0, [x8, #256]
	adrp	x8, #2064384
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2060288
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L22bdb0
	mov	w21, #1
	b	L22bde8
L22bda8:
	mov	w21, #0
	b	L22bdf0
L22bdb0:
	adrp	x8, #4317184
	ldr	x0, [x8, #264]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w21, ne
	mov	x0, x23
	bl	imp_objc_release
L22bde8:
	mov	x0, x20
	bl	imp_objc_release
L22bdf0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L22be10:
	adrp	x0, #4317184
	add	x0, x0, #280
	adrp	x1, #1798144
	add	x1, x1, #2512
	bl	imp_dispatch_once
	b	L22bd64

// @function 22be28   
sub_22be28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L22be84
	adrp	x8, #4317184
	ldr	x8, [x8, #280]
	cmn	x8, #1
	b.ne	L22bea0
L22be5c:
	adrp	x8, #4317184
	ldr	x0, [x8, #264]
	adrp	x8, #2064384
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L22be88
L22be84:
	mov	x20, #0
L22be88:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue
L22bea0:
	adrp	x0, #4317184
	add	x0, x0, #280
	adrp	x1, #1798144
	add	x1, x1, #2512
	bl	imp_dispatch_once
	b	L22be5c

// @function 22beb8   
sub_22beb8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #1708032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x23, x0
	bl	sub_22bd28
	cbz	w0, L22c590
	adrp	x22, #4317184
	ldr	x0, [x22, #256]
	adrp	x8, #2064384
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L22c590
	adrp	x8, #2084864
	ldr	x0, [x8, #2784]
	adrp	x8, #2060288
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	ldr	x0, [x22, #256]
	mov	x1, x20
	str	x23, [sp]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2060288
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #224
	sub	x3, x29, #224
	str	x0, [sp, #104]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22c580
	mov	x28, x0
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	str	x8, [sp, #112]
L22bfb8:
	mov	x25, #0
	adrp	x8, #2060288
	ldr	x9, [x8, #3184]  // sel new
	nop
	ldr	x8, [x8, #3912]
	str	x8, [sp, #200]
	adrp	x8, #2076672
	ldr	x8, [x8, #1960]  // sel setBid:
	stp	x8, x9, [sp, #176]
	adrp	x8, #2064384
	ldr	x9, [x8, #2416]  // sel setTitle:
	adrp	x8, #2060288
	ldr	x24, [x8, #2944]  // sel length
	adrp	x8, #2076672
	ldr	x8, [x8, #1968]  // sel setDesc:
	stp	x8, x9, [sp, #160]
	adrp	x8, #2076672
	ldr	x9, [x8, #1976]  // sel setSymbol:
	adrp	x8, #2080768
	ldr	x8, [x8, #1720]  // sel setExternal:
	stp	x8, x9, [sp, #144]
	adrp	x8, #2056192
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #208]
	adrp	x8, #2064384
	ldr	x9, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x8, #2056192
	ldr	x8, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	stp	x8, x9, [sp, #80]
	adrp	x8, #2064384
	ldr	x9, [x8, #576]  // sel scannerWithString:
	nop
	ldr	x8, [x8, #584]
	stp	x8, x9, [sp, #56]
	adrp	x8, #2072576
	ldr	x9, [x8, #1984]  // sel setC1:
	nop
	ldr	x8, [x8, #1992]
	stp	x8, x9, [sp, #128]
	adrp	x8, #2080768
	ldr	x9, [x8, #1728]  // sel setHasTint:
	nop
	ldr	x8, [x8, #1736]
	stp	x8, x9, [sp, #40]
	adrp	x8, #2060288
	ldr	x8, [x8, #616]  // sel containsString:
	str	x8, [sp, #72]
	adrp	x8, #2080768
	ldr	x9, [x8, #1744]  // sel URLQueryAllowedCharacterSet
	adrp	x8, #2076672
	ldr	x8, [x8, #2664]  // sel stringByAddingPercentEncodingWithAllowedCharacters:
	stp	x8, x9, [sp, #24]
	adrp	x8, #2072576
	ldr	x8, [x8, #2072]  // sel setImageURL:
	str	x8, [sp, #16]
	adrp	x8, #2056192
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #120]
	str	x24, [sp, #192]
	str	x28, [sp, #96]
L22c0b0:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	ldr	x9, [sp, #112]
	cmp	x8, x9
	b.eq	L22c0cc
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L22c0cc:
	ldr	x8, [sp, #232]
	ldr	x27, [x8, x25, lsl #3]
	adrp	x8, #2084864
	ldr	x0, [x8, #152]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x27
	mov	x1, x20
	adrp	x2, #1884160  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #1945600  // str "mg:"
	add	x0, x0, #1216
	ldr	x1, [sp, #200]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #176]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	adrp	x1, #1822720  // str "title"
	add	x1, x1, #4000
	bl	sub_22c5ec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L22c17c
	mov	x0, x22
	ldr	x1, [sp, #168]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L22c1ac
L22c17c:
	adrp	x0, #1880064  // str "\u0417\u043d\u0430\u0447\u043e\u043a \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043c\u043e\u0434\u0430"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	ldr	x1, [sp, #168]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L22c1ac:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	adrp	x1, #1802240  // str "text"
	add	x1, x1, #1984
	bl	sub_22c5ec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L22c1f0
	mov	x0, x22
	ldr	x1, [sp, #160]
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L22c220
L22c1f0:
	adrp	x0, #1945600  // str "\u0417\u043d\u0430\u0447\u043e\u043a \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043c\u043e\u0434\u0430 \u2014 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0438\u0437 \u0435\u0433\u043e \u0441\u043f\u0438\u0441\u043a\u0430."
	add	x0, x0, #1248
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	ldr	x1, [sp, #160]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L22c220:
	mov	x0, x22
	ldr	x1, [sp, #152]
	adrp	x2, #1806336  // str "seal.fill"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #144]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x20
	adrp	x2, #1863680  // str "colour"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2080768
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cbz	w0, L22c3a4
	mov	x28, x20
	mov	x20, x26
	adrp	x8, #2080768
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #88]
	adrp	x2, #1945600  // str "# "
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	ldr	x1, [sp, #80]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	L22c390
	stur	wzr, [x29, #-228]
	adrp	x8, #2080768
	ldr	x0, [x8, #3448]
	ldr	x1, [sp, #64]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	sub	x2, x29, #228
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldur	w8, [x29, #-228]
	cmp	w24, #0
	csel	w23, w8, wzr, ne
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	w2, #53680
	movk	w2, #141, lsl #16
	mov	w19, #43146
	movk	w19, #95, lsl #16
	mov	x26, x20
	mov	x20, x28
	ldr	x28, [sp, #96]
	cbz	w24, L22c3bc
	mov	x0, x22
	ldr	x1, [sp, #48]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #40]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x2, x23
	mov	x19, x23
	b	L22c3bc
L22c390:
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x20
	mov	x20, x28
	ldr	x28, [sp, #96]
L22c3a4:
	mov	x0, x19
	bl	imp_objc_release
	mov	w2, #53680
	movk	w2, #141, lsl #16
	mov	w19, #43146
	movk	w19, #95, lsl #16
L22c3bc:
	mov	x0, x22
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #128]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x20
	adrp	x23, #1867776  // str "image"
	add	x23, x23, #4000
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2080768
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	cbz	w0, L22c440
	mov	x0, x27
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L22c444
L22c440:
	mov	x27, #0
L22c444:
	ldr	x24, [sp, #192]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L22c52c
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #119
	b.hi	L22c52c
	mov	x0, x27
	ldr	x1, [sp, #72]
	adrp	x2, #1945600  // str ".."
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22c52c
	mov	x0, x27
	ldr	x1, [sp, #72]
	adrp	x2, #1945600  // str "://"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22c52c
	adrp	x8, #2080768
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x2, x27, x0, eq
	adrp	x0, #1945600  // str "https://margy.narez.xyz/api/icon/"
	add	x0, x0, #1184
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x24, [sp, #192]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L22c52c:
	mov	x0, x26
	ldr	x1, [sp, #120]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x28
	b.lo	L22c0b0
	add	x2, sp, #224
	sub	x3, x29, #224
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L22bfb8
L22c580:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x23, [sp]
	b	L22c5a4
L22c590:
	adrp	x8, #1703936
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x26, x0
L22c5a4:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1703936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22c5e8
	mov	x0, x26
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L22c5e8:
	bl	imp___stack_chk_fail

// @function 22c5ec   
sub_22c5ec:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x20, x1
	adrp	x8, #1703936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x20, #2080768
	ldr	x0, [x20, #3392]
	adrp	x8, #2064384
	ldr	x21, [x8, #256]  // sel preferredLanguages
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2056192
	ldr	x22, [x8, #3560]  // sel firstObject
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x20, #3392]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #2944]  // sel length
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cmp	x27, #2
	mov	w8, #2
	csel	x2, x27, x8, lo
	adrp	x8, #2060288
	ldr	x1, [x8, #624]  // sel substringToIndex:
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	nop
	ldr	x0, [x20, #2632]
	adrp	x8, #1798144  // str ""
	add	x8, x8, #2368
	cmp	x21, #0
	csel	x8, x8, x21, eq
	adrp	x9, #2060288
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x28, x8, [sp]
	adrp	x2, #1945600  // str "%@_%@"
	add	x2, x2, #1472
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stp	x0, x28, [sp, #112]
	str	x28, [sp, #24]
	adrp	x8, #2080768
	ldr	x0, [x8, #2592]
	adrp	x8, #2056192
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #112
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2056192
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #128
	mov	x0, x23
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22c8a0
	str	x21, [sp, #16]
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
	adrp	x8, #2060288
	adrp	x9, #2056192
	adrp	x10, #2056192
L22c7d8:
	mov	x24, #0
	ldr	x25, [x8, #456]
	ldr	x26, [x9, #2928]
	ldr	x27, [x10, #2936]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L22c7f0:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L22c808
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L22c808:
	ldr	x8, [sp, #56]
	ldr	x2, [x8, x24, lsl #3]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x20, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L22c858
	mov	x0, x28
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	cbnz	x0, L22c898
L22c858:
	mov	x0, x28
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x21, x24
	b.ne	L22c7f0
	add	x2, sp, #48
	add	x3, sp, #128
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	adrp	x9, #2056192
	adrp	x10, #2056192
	cbnz	x0, L22c7d8
	mov	x28, #0
L22c898:
	ldr	x21, [sp, #16]
	b	L22c8a4
L22c8a0:
	mov	x28, #0
L22c8a4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1703936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22c900
	mov	x0, x28
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L22c900:
	bl	imp___stack_chk_fail

// @function 22c904   
sub_22c904:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L22c91c
	ldp	x29, x30, [sp], #16
	ret
L22c91c:
	adrp	x0, #1703936
	ldr	x0, [x0, #808]
	adrp	x1, #1794048
	add	x1, x1, #2384
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_async

// @function 22c934   
sub_22c934:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4313088
	ldr	x8, [x8, #280]
	cmn	x8, #1
	b.ne	L22ca3c
L22c954:
	mov	x0, #0
	mov	w1, #10240
	movk	w1, #61035, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #1703936
	ldr	x1, [x1, #808]
	adrp	x2, #1794048
	add	x2, x2, #2416
	bl	imp_dispatch_after
	adrp	x8, #2080768
	ldr	x0, [x8, #2976]
	adrp	x8, #2060288
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #1794048
	add	x3, x3, #2448
	nop
	ldr	d0, #212340
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x8, #2080768
	ldr	x0, [x8, #2616]
	adrp	x8, #2056192
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1769472
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #2080768
	ldr	x0, [x8, #2984]
	adrp	x8, #2060288
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1794048
	add	x5, x5, #2480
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
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L22ca3c:
	adrp	x0, #4313088
	add	x0, x0, #280
	adrp	x1, #1794048
	add	x1, x1, #2512
	bl	imp_dispatch_once
	b	L22c954

// @function 22ca54   
sub_22ca54:
	b	sub_22ca58

// @function 22ca58   
sub_22ca58:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2080768
	ldr	x19, [x8, #3408]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #2056192
	ldr	x1, [x8, #3944]  // sel URLWithString:
	adrp	x2, #1945600  // str "https://margy.narez.xyz/api/badges"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x0, [x8, #2800]
	adrp	x8, #2056192
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #1794048
	add	x3, x3, #2544
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #3984]  // sel resume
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

// @function 22cb3c   
sub_22cb3c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2080768
	ldr	x0, [x8, #2992]
	adrp	x8, #2060288
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L22cb90
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L22cb90:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_22ca58

// @function 22cb9c   
sub_22cb9c:
	ret

// @function 22cba0   
sub_22cba0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2080768
	ldr	x19, [x8, #2888]
	bl	sub_22cc28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2060288
	ldr	x1, [x8, #400]  // sel dataWithContentsOfFile:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L22cc14
	mov	x0, x20
	bl	sub_22cd20
	cbz	w0, L22cc14
	adrp	x0, #4313088
	add	x0, x0, #272
	mov	x1, x19
	bl	imp_objc_storeStrong
L22cc14:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 22cc28   
sub_22cc28:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	w0, #13
	mov	w1, #1
	mov	w2, #1
	bl	imp_NSSearchPathForDirectoriesInDomains
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2056192
	ldr	x21, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #1880064  // str "skytok-badges"
	add	x2, x2, #2080
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2080768
	ldr	x0, [x8, #2776]
	adrp	x8, #2056192
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #3872]  // sel createDirectoryAtPath:withIntermediateDirectories:attributes:error:
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x2, #1945600  // str "peer-badges.json"
	add	x2, x2, #1344
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 22cd20   
sub_22cd20:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #992
	adrp	x8, #1703936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2056192
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L22cd9c
	adrp	x8, #2080768
	ldr	x0, [x8, #2960]
	adrp	x8, #2064384
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L22cda0
L22cd9c:
	mov	x19, #0
L22cda0:
	adrp	x8, #2080768
	ldr	x0, [x8, #2584]
	adrp	x8, #2056192
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2056192
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x26, #2060288
	str	x19, [sp, #8]
	cbz	w0, L22ce00
	ldr	x1, [x26, #456]
	adrp	x2, #1806336  // str "badges"
	add	x2, x2, #3648
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L22ce04
L22ce00:
	mov	x23, #0
L22ce04:
	adrp	x25, #2080768
	ldr	x0, [x25, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L22d224
	str	x20, [sp]
	add	x28, sp, #320
	adrp	x8, #2080768
	ldr	x0, [x8, #2912]
	adrp	x8, #2060288
	ldr	x1, [x8, #632]  // sel dictionary
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	str	x0, [sp, #56]
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [x28, #64]
	stp	q0, q0, [x28, #96]
	mov	x0, x23
	bl	imp_objc_retain
	adrp	x8, #2056192
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #384
	sub	x3, x29, #232
	str	x0, [sp, #80]
	str	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #40]
	stp	x21, x22, [sp, #168]
	str	x0, [sp, #96]
	cbz	x0, L22d22c
	ldr	x8, [x28, #80]
	ldr	x8, [x8]
	str	x8, [sp, #88]
L22cea8:
	mov	x19, #0
	adrp	x8, #2060288
	ldr	x26, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #1703936
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	str	x26, [sp, #144]
L22cec8:
	ldr	x8, [x28, #80]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	L22cee4
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L22cee4:
	ldr	x8, [x28, #72]
	ldr	x23, [x8, x19, lsl #3]
	adrp	x8, #2080768
	ldr	x0, [x8, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L22d1f0
	mov	x0, x23
	mov	x1, x26
	adrp	x2, #1884160  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x19, [sp, #104]
	mov	x19, x0
	adrp	x8, #2080768
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	ldr	x19, [sp, #104]
	bl	imp_objc_release
	cbz	w20, L22d1f0
	mov	x0, x23
	mov	x1, x26
	adrp	x20, #1945600  // str "users"
	add	x20, x20, #1376
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x23, [sp, #136]
	tbz	w0, #0, L22cfcc
	mov	x0, x23
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L22cfd4
L22cfcc:
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
L22cfd4:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [x28, #32]
	stp	q0, q0, [x28]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
	add	x2, sp, #320
	add	x3, sp, #712
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22d1d4
	mov	x19, x0
	ldr	x8, [x28, #16]
	ldr	x26, [x8]
L22d01c:
	mov	x25, #0
	adrp	x8, #2056192
	ldr	x9, [x8, #936]  // sel stringValue
	adrp	x8, #2052096
	ldr	x10, [x8, #3920]  // sel array
	adrp	x8, #2056192
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	stp	x8, x10, [sp, #120]
	adrp	x8, #2052096
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #152]
L22d048:
	ldr	x8, [x28, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L22d060
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L22d060:
	ldr	x8, [x28, #8]
	ldr	x20, [x8, x25, lsl #3]
	adrp	x8, #2076672
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L22d098
	mov	x0, x20
	bl	imp_objc_retain
	b	L22d0d0
L22d098:
	adrp	x8, #2076672
	ldr	x0, [x8, #2576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L22d0d8
	mov	x0, x20
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L22d0d0:
	mov	x20, x0
	b	L22d0dc
L22d0d8:
	mov	x20, #0
L22d0dc:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.lo	L22d1a0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #25
	b.hi	L22d1a0
	mov	x0, x27
	ldr	x22, [sp, #144]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x27
	mov	x27, x0
	bl	imp_objc_release
	cbnz	x27, L22d168
	adrp	x8, #2076672
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #120]
	mov	x2, x27
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
L22d168:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #152]
	ldr	x2, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x21
	ldp	x21, x22, [sp, #168]
L22d1a0:
	mov	x0, x20
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x19
	b.lo	L22d048
	add	x2, sp, #320
	add	x3, sp, #712
	mov	x0, x23
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L22d01c
L22d1d4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #2076672
	ldr	x26, [sp, #144]
	ldr	x19, [sp, #104]
L22d1f0:
	add	x19, x19, #1
	ldr	x8, [sp, #96]
	cmp	x19, x8
	b.lo	L22cec8
	add	x2, sp, #384
	sub	x3, x29, #232
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #96]
	cbnz	x0, L22cea8
	b	L22d230
L22d224:
	mov	w19, #0
	b	L22d708
L22d22c:
	ldr	x26, [x26, #456]
L22d230:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	adrp	x0, #4308992
	add	x0, x0, #256
	ldr	x1, [sp, #56]
	bl	imp_objc_storeStrong
	adrp	x8, #2076672
	ldr	x0, [x8, #2912]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	adrp	x2, #1941504  // str "gradients"
	add	x2, x2, #1408
	ldr	x20, [sp, #8]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2076672
	ldr	x0, [x8, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L22d2d0
	adrp	x2, #1941504  // str "gradients"
	add	x2, x2, #1408
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L22d2d4
L22d2d0:
	mov	x20, #0
L22d2d4:
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #256
	add	x3, sp, #584
	str	x0, [sp, #88]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	ldr	x23, [sp, #40]
	cbz	x0, L22d6d0
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	str	x8, [sp, #64]
	str	x26, [sp, #144]
	str	x27, [sp, #24]
L22d328:
	mov	x19, #0
	adrp	x8, #2052096
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #48]
	adrp	x8, #2056192
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #32]
L22d34c:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L22d368
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L22d368:
	ldr	x8, [sp, #264]
	str	x19, [sp, #80]
	ldr	x19, [x8, x19, lsl #3]
	adrp	x8, #2076672
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x19, xzr, ne
	bl	imp_objc_retain
	str	x0, [sp, #96]
	ldr	x0, [sp, #88]
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x25, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	str	xzr, [sp, #104]
	cbz	w0, L22d400
	ldr	x0, [sp, #88]
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
L22d400:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #96]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #5
	ldr	x20, [sp, #104]
	b.lo	L22d690
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #25
	b.hi	L22d690
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	x0, L22d690
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cmp	x0, #8
	b.hi	L22d690
	adrp	x8, #2076672
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #192
	add	x3, sp, #456
	mov	x21, x0
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22d640
	mov	x25, x0
	ldr	x8, [sp, #208]
	ldr	x26, [x8]
L22d4b4:
	mov	x27, #0
	adrp	x8, #2060288
	ldr	x9, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x8, #2052096
	ldr	x23, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	adrp	x8, #2060288
	ldr	x8, [x8, #576]  // sel scannerWithString:
	stp	x8, x9, [sp, #152]
	adrp	x8, #2060288
	ldr	x9, [x8, #584]  // sel scanHexInt:
	adrp	x8, #2064384
	ldr	x8, [x8, #448]  // sel numberWithUnsignedInt:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2052096
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #120]
L22d4f4:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L22d50c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L22d50c:
	ldr	x8, [sp, #200]
	ldr	x20, [x8, x27, lsl #3]
	adrp	x8, #2076672
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L22d614
	adrp	x8, #2076672
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #160]
	adrp	x2, #1941504  // str "# "
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	str	wzr, [sp, #188]
	mov	x0, x20
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	L22d60c
	adrp	x8, #2076672
	ldr	x0, [x8, #3448]
	ldr	x1, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #188
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	cbz	w19, L22d60c
	adrp	x8, #2076672
	ldr	x0, [x8, #2576]
	ldr	w2, [sp, #188]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	ldr	x1, [sp, #120]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L22d60c:
	mov	x0, x20
	bl	imp_objc_release
L22d614:
	add	x27, x27, #1
	cmp	x27, x25
	b.lo	L22d4f4
	add	x2, sp, #192
	add	x3, sp, #456
	mov	x0, x21
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L22d4b4
L22d640:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #96]
	cbz	x0, L22d670
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #32]
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
L22d670:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x23, [sp, #40]
	adrp	x25, #2076672
	ldr	x27, [sp, #24]
	ldp	x21, x22, [sp, #168]
	ldr	x26, [sp, #144]
	ldr	x20, [sp, #104]
L22d690:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x8, x19, [sp, #72]
	add	x19, x19, #1
	cmp	x19, x8
	b.lo	L22d34c
	add	x2, sp, #256
	add	x3, sp, #584
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #112]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	cbnz	x0, L22d328
L22d6d0:
	ldr	x19, [sp, #88]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #4308992
	ldr	x0, [x8, #264]
	ldr	x9, [sp, #16]
	str	x9, [x8, #264]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	w19, #1
	ldr	x20, [sp]
L22d708:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #1699840
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22d75c
	mov	x0, x19
	add	sp, sp, #992
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L22d75c:
	bl	imp___stack_chk_fail

// @function 22d760   
sub_22d760:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x3
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2076672
	ldr	x0, [x8, #2808]
	adrp	x8, #2052096
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L22d820
	adrp	x8, #2052096
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	cmp	x0, #200
	b.ne	L22d824
	adrp	x8, #2052096
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L22d818
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1024, lsl #12
	b.ls	L22d8c4
L22d818:
	mov	w22, #200
	b	L22d824
L22d820:
	mov	x22, #0
L22d824:
	adrp	x8, #4308992
	ldr	w9, [x8, #288]
	add	w10, w9, #1
	str	w10, [x8, #288]
	cmp	w9, #2
	b.gt	L22d894
	adrp	x8, #2076672
	ldr	x23, [x8, #2560]
	adrp	x8, #2056192
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1794048  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2052096
	ldr	x1, [x9, #2712]  // sel log:
	stp	x22, x8, [sp]
	adrp	x2, #1941504  // str "peer badges: list not loaded (%ld %@)"
	add	x2, x2, #1504
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x24
L22d890:
	bl	imp_objc_release
L22d894:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
L22d8c4:
	adrp	x8, #1699840
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #208236
	str	d0, [sp, #32]
	adr	x8, #56
	nop
	adrp	x9, #1699840
	add	x9, x9, #2368
	stp	x8, x9, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #1699840
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	b	L22d890

// @function 22d914   
sub_22d914:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #4308992
	ldr	x2, [x8, #272]
	adrp	x8, #2068480
	ldr	x1, [x8, #2176]  // sel isEqualToData:
	bl	imp_objc_msgSend
	tbnz	w0, #0, L22da38
	ldr	x0, [x19, #32]
	bl	sub_22cd20
	tbz	w0, #0, L22da1c
	ldr	x1, [x19, #32]
	adrp	x0, #4308992
	add	x0, x0, #272
	bl	imp_objc_storeStrong
	ldr	x19, [x19, #32]
	bl	sub_22cc28
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #3848]  // sel writeToFile:atomically:
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2076672
	ldr	x19, [x8, #2560]
	adrp	x8, #4308992
	ldr	x0, [x8, #256]
	adrp	x8, #2052096
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2052096
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #1941504  // str "peer badges: %lu accounts with badges"
	add	x2, x2, #1568
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2076672
	ldr	x0, [x8, #2616]
	adrp	x8, #2052096
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1777664
	nop
	ldr	x2, [x8, #568]
	adrp	x8, #2060288
	ldr	x1, [x8, #224]  // sel postNotificationName:object:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release
L22da1c:
	adrp	x8, #2076672
	ldr	x0, [x8, #2560]
	adrp	x8, #2052096
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1941504  // str "peer badges: unexpected answer, ignored"
	add	x2, x2, #1536
	bl	imp_objc_msgSend
L22da38:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 22e648   
sub_22e648:
	adrp	x0, #1695744
	ldr	x0, [x0, #808]
	adrp	x1, #1785856
	add	x1, x1, #2576
	b	imp_dispatch_async

// @function 22e65c   
sub_22e65c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L22e684
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L22e684:
	adrp	x8, #2072576
	ldr	x19, [x8, #2976]
	adrp	x8, #2076672
	ldr	x0, [x8, #1016]
	adrp	x8, #2048000
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2056192
	ldr	x3, [x8, #1584]  // sel tick:
	adrp	x8, #2072576
	ldr	x1, [x8, #104]  // sel timerWithTimeInterval:target:selector:userInfo:repeats:
	fmov	d0, #30.00000000
	mov	x0, x19
	mov	x4, #0
	mov	w5, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #840]  // sel setTolerance:
	fmov	d0, #5.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2072576
	ldr	x0, [x8, #3584]
	adrp	x8, #2056192
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1695744
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #2064384
	ldr	x1, [x8, #2432]  // sel addTimer:forMode:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2072576
	ldr	x0, [x8, #2616]
	adrp	x8, #2048000
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1695744
	ldr	x8, [x8, #384]
	ldr	x21, [x8]
	adrp	x8, #2072576
	ldr	x0, [x8, #2984]
	adrp	x8, #2052096
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1785856
	add	x5, x5, #2608
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 22e7c4   
sub_22e7c4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, #0
	mov	x1, #20480
	movk	x1, #56534, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #1695744
	ldr	x1, [x1, #808]
	adrp	x2, #1785856
	add	x2, x2, #2640
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 22e7f8   
sub_22e7f8:
	adrp	x8, #2076672
	ldr	x0, [x8, #1016]
	adrp	x8, #2056192
	ldr	x1, [x8, #1584]  // sel tick:
	mov	x2, #0
	b	imp_objc_msgSend

// @function 22e810   
sub_22e810:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2072576
	ldr	x24, [x8, #2992]
	adrp	x8, #2052096
	ldr	x25, [x8, #944]  // sel sharedApplication
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x24, L22e9d8
	adrp	x8, #2076672
	ldr	x0, [x8, #1024]
	adrp	x8, #2048000
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1789952  // str ""
	add	x8, x8, #2368
	cmp	x23, #0
	csel	x2, x8, x23, eq
	adrp	x8, #2072576
	ldr	x1, [x8, #1752]  // sel setBody:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2076672
	ldr	x22, [x8, #1032]
	adrp	x8, #2072576
	ldr	x23, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #2052096
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #2052096
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #1937408  // str "skytok.grant.%.0f"
	add	x2, x2, #1856
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #1760]  // sel requestWithIdentifier:content:trigger:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2076672
	ldr	x0, [x8, #1040]
	adrp	x8, #2072576
	ldr	x1, [x8, #1768]  // sel currentNotificationCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2072576
	ldr	x1, [x8, #1776]  // sel addNotificationRequest:withCompletionHandler:
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L22ea28
L22e9d8:
	adrp	x8, #2072576
	ldr	x24, [x8, #3552]
	nop
	ldr	x0, [x8, #2664]
	adrp	x8, #2048000
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x24
	mov	x2, x21
	mov	x3, x20
	mov	x4, x22
	mov	x5, x23
	mov	x6, #0
	bl	imp_objc_msgSend
L22ea28:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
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

// @function 22ea68   
sub_22ea68:
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	v8.16b, v0.16b
	adrp	x8, #1695744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2064384
	ldr	x1, [x8, #1000]  // sel scheme
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2052096
	ldr	x26, [x8, #608]  // sel lowercaseString
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2048000
	ldr	x21, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1798144  // str "skytok"
	add	x2, x2, #2496
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L22ed7c
	adrp	x8, #2060288
	ldr	x1, [x8, #2352]  // sel host
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #1937408  // str "patcher-login"
	add	x2, x2, #1920
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w24, L22ed8c
	adrp	x8, #2076672
	ldr	x0, [x8, #536]
	adrp	x8, #2072576
	ldr	x1, [x8, #1784]  // sel componentsWithURL:resolvingAgainstBaseURL:
	mov	x2, x25
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #2072576
	ldr	x1, [x8, #1792]  // sel queryItems
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2048000
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #176
	str	x0, [sp, #64]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22eda4
	stp	x19, x25, [sp, #8]
	str	x26, [sp, #40]
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
L22ebdc:
	mov	x28, #0
	adrp	x8, #2052096
	ldr	x27, [x8, #192]  // sel name
	adrp	x8, #2056192
	ldr	x9, [x8, #2208]  // sel value
	nop
	ldr	x8, [x8, #176]
	stp	x8, x9, [sp, #48]
	adrp	x8, #2048000
	ldr	x24, [x8, #3888]  // sel invertedSet
	nop
	ldr	x19, [x8, #2944]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
	adrp	x8, #2056192
	ldr	x8, [x8, #592]  // sel rangeOfCharacterFromSet:
	str	x8, [sp, #32]
L22ec20:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L22ec38
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L22ec38:
	ldr	x8, [sp, #120]
	ldr	x20, [x8, x28, lsl #3]
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	adrp	x2, #1806336  // str "code"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w23, L22ed4c
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	adrp	x8, #1789952  // str ""
	add	x8, x8, #2368
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2072576
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #48]
	adrp	x2, #1937408  // str "abcdefghijklmnopqrstuvwxyz0123456789"
	add	x2, x2, #2624
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #16
	b.ne	L22ed3c
	mov	x0, x26
	ldr	x1, [sp, #32]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	L22ed94
L22ed3c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L22ed4c:
	add	x28, x28, #1
	cmp	x22, x28
	b.ne	L22ec20
	add	x2, sp, #112
	add	x3, sp, #176
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L22ebdc
	mov	x26, #0
	b	L22ed9c
L22ed7c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L22ed8c:
	mov	w19, #0
	b	L22ee58
L22ed94:
	mov	x0, x20
	bl	imp_objc_release
L22ed9c:
	ldp	x19, x25, [sp, #8]
	b	L22eda8
L22eda4:
	mov	x26, #0
L22eda8:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x26, L22ee30
	nop
	ldr	d0, #203704
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x19, x0
	adrp	x8, #1695744
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	nop
	ldr	d0, #202840
	str	d0, [sp, #80]
	adr	x8, #180
	nop
	adrp	x9, #1695744
	add	x9, x9, #2368
	stp	x8, x9, [sp, #88]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x1, #1695744
	ldr	x1, [x1, #808]
	add	x2, sp, #72
	mov	x0, x19
	bl	imp_dispatch_after
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	b	L22ee4c
L22ee30:
	adrp	x8, #2072576
	ldr	x0, [x8, #2560]
	adrp	x8, #2048000
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1937408  // str "patcher account: login link without a valid code"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
L22ee4c:
	mov	x0, x26
	bl	imp_objc_release
	mov	w19, #1
L22ee58:
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1695744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22eea0
	mov	x0, x19
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	add	sp, sp, #432
	ret
L22eea0:
	bl	imp___stack_chk_fail

// @function 22eea4   
sub_22eea4:
	sub	sp, sp, #272
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x28, x0
	adrp	x8, #1695744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	sub_22f2cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x21, #2072576
	ldr	x0, [x21, #2928]
	adrp	x8, #2048000
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #3504]  // sel currentUsername
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x19, L22f280
	ldr	x0, [x21, #2928]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2048000
	ldr	x24, [x8, #2944]  // sel length
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L22f124
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2072576
	ldr	x8, [x8, #2728]
	str	x8, [sp, #24]
	cbz	x24, L22f140
	adrp	x8, #2072576
	ldr	x24, [x8, #2632]
	adrp	x0, #1937408  // str "\u0412\u043e\u0439\u0442\u0438 \u0432 SkyStore \u043a\u0430\u043a @%@?"
	add	x0, x0, #2048
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2052096
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x20, x0, [sp]
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #1937408  // str "SkyStore \u043f\u043e\u043b\u0443\u0447\u0438\u0442 \u0442\u0432\u043e\u0439 @\u044e\u0437\u0435\u0440\u043d\u0435\u0439\u043c, \u043d\u0438\u043a \u0438 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0443. \u041f\u0430\u0440\u043e\u043b\u044c \u0438 \u0432\u0445\u043e\u0434 TikTok \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u0432 TikTok."
	add	x0, x0, #2080
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #1937408  // str "\u0412\u043e\u0439\u0442\u0438"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #128]
	adrp	x0, #1798144  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #136]
	adrp	x23, #2068480
	ldr	x0, [x23, #2592]
	adrp	x8, #2043904
	str	x20, [sp, #16]
	mov	x20, x28
	ldr	x28, [x8, #2768]
	add	x2, sp, #128
	mov	x1, x28
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1843200  // str "checkmark.circle"
	add	x8, x8, #864
	adrp	x9, #1798144  // str "xmark"
	add	x9, x9, #288
	stp	x8, x9, [sp, #112]
	ldr	x0, [x23, #2592]
	add	x2, sp, #112
	mov	x1, x28
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1691648
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	nop
	ldr	d0, #202132
	adr	x8, #1712
	nop
	adrp	x9, #1757184
	add	x9, x9, #3984
	str	d0, [sp, #40]
	stp	x8, x9, [sp, #48]
	add	x22, sp, #32
	add	x23, x22, #32
	ldr	x0, [x20, #32]
	ldr	x20, [sp, #16]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	adrp	x8, #2048000
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x22, [sp]
	ldr	x22, [sp, #8]
	ldr	x0, [sp, #24]
	mov	x2, x19
	mov	x3, x24
	mov	x4, x25
	mov	x5, x21
	mov	x6, x28
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L22f250
L22f124:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2068480
	ldr	x8, [x8, #2728]
	str	x8, [sp, #24]
L22f140:
	adrp	x0, #1933312  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0439\u0434\u0438 \u0432 TikTok"
	add	x0, x0, #1984
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #1933312  // str "\u0412 SkyStore \u0432\u0445\u043e\u0434\u044f\u0442 \u0447\u0435\u0440\u0435\u0437 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 TikTok, \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0439 \u0432 SkyTok."
	add	x0, x0, #2016
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #1798144  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-104]
	adrp	x21, #2068480
	ldr	x0, [x21, #2592]
	adrp	x8, #2043904
	ldr	x27, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #104
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1843200  // str "person.crop.circle.badge.exclamationmark"
	add	x8, x8, #640
	stur	x8, [x29, #-112]
	ldr	x0, [x21, #2592]
	sub	x2, x29, #112
	mov	x1, x27
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1691648
	ldr	x8, [x8, #768]
	str	x8, [sp, #72]
	nop
	ldr	d0, #201804
	adr	x8, #1132
	nop
	adrp	x9, #1757184
	add	x9, x9, #3984
	str	d0, [sp, #80]
	stp	x8, x9, [sp, #88]
	add	x21, sp, #72
	add	x23, x21, #32
	ldr	x0, [x28, #32]
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x8, #2048000
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	str	x21, [sp]
	ldr	x0, [sp, #24]
	mov	x2, x19
	mov	x3, x22
	mov	x4, x24
	mov	x5, x26
	mov	x6, x27
	mov	x7, #-1
	bl	imp_objc_msgSend
L22f250:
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
	ldr	x0, [x23]
	bl	imp_objc_release
L22f280:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1691648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22f2c8
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	add	sp, sp, #272
	ret
L22f2c8:
	bl	imp___stack_chk_fail

// @function 22f2cc   
sub_22f2cc:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	adrp	x8, #1691648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	adrp	x8, #2068480
	ldr	x0, [x8, #2992]
	adrp	x8, #2048000
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2043904
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	str	x20, [sp, #40]
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22f4fc
	mov	x23, x0
	mov	x19, #0
	ldr	x8, [sp, #128]
	ldr	x20, [x8]
	adrp	x24, #2068480
	adrp	x25, #2048000
	str	x20, [sp]
L22f38c:
	mov	x22, #0
	adrp	x8, #2043904
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #2048000
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #8]
	stp	x27, x23, [sp, #24]
L22f3b0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L22f3c8
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L22f3c8:
	ldr	x8, [sp, #120]
	ldr	x26, [x8, x22, lsl #3]
	ldr	x0, [x24, #3000]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L22f4cc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x26
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L22f4b4
	mov	x27, x0
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
L22f438:
	mov	x24, #0
	ldr	x28, [x25, #968]
L22f440:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L22f458
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L22f458:
	ldr	x8, [sp, #56]
	ldr	x20, [x8, x24, lsl #3]
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L22f488
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x20
L22f488:
	add	x24, x24, #1
	cmp	x24, x27
	b.lo	L22f440
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x26
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L22f438
L22f4b4:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x20, [sp]
	ldp	x27, x23, [sp, #24]
	adrp	x24, #2068480
	ldr	x28, [sp, #16]
L22f4cc:
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L22f3b0
	add	x2, sp, #112
	sub	x3, x29, #224
	ldr	x0, [sp, #40]
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L22f38c
	b	L22f500
L22f4fc:
	mov	x19, #0
L22f500:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #2048000
	ldr	x1, [x8, #976]  // sel rootViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x22, #2043904
	ldr	x23, [x22, #3816]  // sel presentedViewController
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L22f60c
	adrp	x8, #2048000
	ldr	x21, [x8, #1296]  // sel isBeingDismissed
	ldr	x22, [x22, #3816]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w26, #0, L22f614
L22f588:
	mov	x24, x20
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L22f608
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x22
	tbz	w25, #0, L22f588
	b	L22f614
L22f608:
	mov	x24, #0
L22f60c:
	mov	x0, x24
	bl	imp_objc_release
L22f614:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-96]
	adrp	x9, #1691648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22f660
	mov	x0, x20
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L22f660:
	bl	imp___stack_chk_fail

// @function 22f664   
sub_22f664:
	ldr	x0, [x0, #32]
	mov	w1, #1
	b	sub_22f670

// @function 22f670   
sub_22f670:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2068480
	ldr	x8, [x8, #2632]
	adrp	x9, #1785856  // str ""
	add	x9, x9, #2368
	adrp	x10, #1933312  // str "&cancel=1"
	add	x10, x10, #2688
	cmp	w1, #0
	csel	x9, x10, x9, ne
	adrp	x10, #2048000
	ldr	x1, [x10, #352]  // sel stringWithFormat:
	stp	x0, x9, [sp]
	adrp	x2, #1933312  // str "skytokpatcher://login?code=%@%@"
	add	x2, x2, #2656
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2992]
	adrp	x8, #2048000
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2792]
	adrp	x8, #2043904
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1691648
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #2052096
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	adrp	x4, #1781760
	add	x4, x4, #2864
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release

// @function 22f760   
sub_22f760:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #1691648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	cbz	x1, L22f7f4
	adrp	x8, #1802240  // str "code"
	add	x8, x8, #2240
	str	x8, [sp, #40]
	ldr	x8, [x19, #32]
	stur	x8, [x29, #-32]
	adrp	x8, #2068480
	ldr	x0, [x8, #2584]
	adrp	x8, #2043904
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #32
	add	x3, sp, #40
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #1933312  // str "/account/login/cancel"
	add	x0, x0, #2144
	mov	x1, x20
	mov	x2, #0
	bl	sub_22f868
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	mov	w1, #1
	bl	sub_22f670
	b	L22f83c
L22f7f4:
	adrp	x8, #1691648
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #200252
	adr	x8, #1868
	nop
	str	d0, [sp, #8]
	adrp	x9, #1773568
	add	x9, x9, #3296
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, sp
	bl	sub_22fac0
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L22f83c:
	ldur	x8, [x29, #-24]
	adrp	x9, #1691648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22f864
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret
L22f864:
	bl	imp___stack_chk_fail

// @function 22f868   
sub_22f868:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2068480
	ldr	x20, [x8, #2952]
	nop
	ldr	x24, [x8, #2792]
	adrp	x8, #2043904
	ldr	x25, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #1933312  // str "https://skytok.site"
	add	x0, x0, #1888
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2048000
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #1789952  // str "POST"
	add	x2, x2, #2144
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2048000
	ldr	x1, [x8, #776]  // sel setTimeoutInterval:
	fmov	d0, #20.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2048000
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #1789952  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #1933312  // str "content-type"
	add	x3, x3, #2752
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2068480
	ldr	x0, [x8, #2960]
	adrp	x8, #2048000
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x22
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2048000
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2068480
	ldr	x0, [x8, #2800]
	adrp	x8, #2043904
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1691648
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #199744
	str	d0, [sp, #8]
	adr	x8, #5196
	nop
	adrp	x9, #1781760
	add	x9, x9, #1360
	stp	x8, x9, [sp, #16]
	stp	x19, x21, [sp, #32]
	adrp	x8, #2048000
	ldr	x23, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x3, sp
	mov	x0, x22
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret

// @function 22fac0   
sub_22fac0:
	sub	sp, sp, #240
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	adrp	x8, #1691648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2928]
	adrp	x8, #2043904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #3504]  // sel currentUsername
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2043904
	ldr	x25, [x8, #2944]  // sel length
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L22fc04
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L22fc04
	adrp	x8, #2056192
	ldr	x1, [x8, #416]  // sel currentUserModel
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2048000
	ldr	x26, [x8, #1664]  // sel valueForKey:
	mov	x24, #0
	adrp	x2, #1818624  // str "nickname"
	add	x2, x2, #3136
	stp	x0, x23, [sp, #24]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2632]
	adrp	x8, #2043904
	ldr	x1, [x8, #2928]  // sel class
	mov	x24, #0
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x24, #0
	mov	x0, x27
	mov	x21, x1
	bl	imp_objc_msgSend
	cbz	w0, L22fc18
	mov	x0, x27
	bl	imp_objc_retain
	mov	x24, x0
	b	L22fc1c
L22fc04:
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, #0
	blr	x8
	b	L22fec4
L22fc18:
	mov	x24, #0
L22fc1c:
	adrp	x2, #1851392  // str "avatarThumb"
	add	x2, x2, #1984
	ldr	x0, [sp, #24]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x2, #1847296  // str "originURLList"
	add	x2, x2, #1728
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L22fc68:
	adrp	x8, #1789952  // str "uid"
	add	x8, x8, #2048
	adrp	x9, #1933312  // str "handle"
	add	x9, x9, #2240
	stp	x8, x9, [sp, #88]
	ldr	x8, [sp, #32]
	stp	x8, x22, [sp, #112]
	adrp	x8, #1835008  // str "nick"
	add	x8, x8, #1984
	str	x8, [sp, #104]
	cmp	x24, #0
	csel	x8, x22, x24, eq
	str	x8, [sp, #128]
	adrp	x8, #2068480
	ldr	x0, [x8, #2584]
	adrp	x8, #2043904
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #112
	add	x3, sp, #88
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2068480
	ldr	x0, [x8, #2592]
	ldr	x28, [sp, #16]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x26, x21
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x23, [sp, #8]
	cbz	w0, L22fd74
	str	x27, [sp]
	adrp	x8, #2043904
	ldr	x27, [x8, #3560]  // sel firstObject
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L22fd7c
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L22fd80
L22fd74:
	mov	x23, #0
	b	L22fd8c
L22fd7c:
	mov	x23, #0
L22fd80:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x27, [sp]
L22fd8c:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L22fe88
	adrp	x8, #2068480
	ldr	x0, [x8, #2800]
	adrp	x8, #2043904
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2792]
	adrp	x8, #2043904
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1691648
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #198736
	str	d0, [sp, #48]
	adr	x8, #4780
	nop
	adrp	x9, #1781760
	add	x9, x9, #1360
	stp	x8, x9, [sp, #56]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #80]
	adrp	x8, #2043904
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #40
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x27
	mov	x27, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	b	L22fe98
L22fe88:
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x27
	blr	x8
L22fe98:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x23, [sp, #32]
L22fec4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #1691648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L22ff1c
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	add	sp, sp, #240
	ret
L22ff1c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L22ff4c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, #0
	adrp	x8, #2043904
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #16]
	adrp	x8, #2043904
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	b	L22fc68
L22ff4c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 22ff54   
sub_22ff54:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L230068
	adrp	x8, #2048000
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x2, [x21, #32]
	adrp	x8, #2048000
	ldr	x22, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1802240  // str "code"
	add	x3, x3, #2240
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2048000
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1789952  // str "uid"
	add	x2, x2, #2048
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2068480
	ldr	x0, [x8, #2632]
	adrp	x8, #2043904
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L230078
	adrp	x2, #1785856  // str "uid"
	add	x2, x2, #2048
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_220f7c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, L230084
	adrp	x3, #1867776  // str "verify"
	add	x3, x3, #1280
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L230084
L230068:
	ldr	x0, [x21, #32]
	mov	w1, #1
	bl	sub_22f670
	b	L2300fc
L230078:
	mov	x0, x24
	bl	imp_objc_release
	mov	x23, #0
L230084:
	adrp	x8, #1687552
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #198060
	str	d0, [sp, #8]
	adr	x8, #132
	nop
	adrp	x9, #1777664
	add	x9, x9, #2672
	stp	x8, x9, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldr	x0, [x21, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #1929216  // str "/account/login/confirm"
	add	x0, x0, #2176
	mov	x2, sp
	mov	x1, x20
	bl	sub_22f868
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L2300fc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	add	sp, sp, #128
	ret
