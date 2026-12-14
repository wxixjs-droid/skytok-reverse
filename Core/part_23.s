// @function 230120   
sub_230120:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x22, x1
	mov	x20, x0
	adrp	x8, #1687552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1929216  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0441\u043d\u043e\u0432\u0430."
	add	x8, x8, #2368
	adrp	x25, #2043904
	cmp	x22, #408
	b.gt	L230190
	cmp	x22, #200
	b.eq	L23039c
	cmp	x22, #400
	adrp	x9, #1929216  // str "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0435 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043b\u0441\u044f. \u041e\u0442\u043a\u0440\u043e\u0439 \u0441\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0432 TikTok \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0441\u043d\u043e\u0432\u0430."
	add	x9, x9, #2336
	b	L2301ac
L230190:
	adrp	x9, #1929216  // str "\u042d\u0442\u043e\u0442 \u043a\u043e\u0434 \u0432\u0445\u043e\u0434\u0430 \u0443\u0436\u0435 \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u043d. \u041d\u0430\u0447\u043d\u0438 \u0432\u0445\u043e\u0434 \u0432 SkyStore \u0437\u0430\u043d\u043e\u0432\u043e."
	add	x9, x9, #2304
	cmp	x22, #410
	adrp	x10, #1929216  // str "\u041a\u043e\u0434 \u0432\u0445\u043e\u0434\u0430 \u0443\u0441\u0442\u0430\u0440\u0435\u043b. \u041d\u0430\u0447\u043d\u0438 \u0432\u0445\u043e\u0434 \u0432 SkyStore \u0437\u0430\u043d\u043e\u0432\u043e."
	add	x10, x10, #2272
	csel	x8, x10, x8, eq
	cmp	x22, #409
L2301ac:
	csel	x0, x9, x8, eq
L2301b0:
	bl	sub_38ac0
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2064384
	ldr	x23, [x8, #2560]
	ldr	x1, [x25, #456]
	adrp	x2, #1785856  // str "error"
	add	x2, x2, #1568
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1781760  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2039808
	ldr	x1, [x9, #2712]  // sel log:
	stp	x22, x8, [sp]
	adrp	x2, #1929216  // str "patcher account: login refused (%ld %@)"
	add	x2, x2, #2400
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	bl	sub_22f2cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2064384
	ldr	x24, [x8, #2728]
	adrp	x0, #1929216  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u0432\u043e\u0439\u0442\u0438"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #1794048  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #64]
	adrp	x28, #2064384
	ldr	x0, [x28, #2592]
	adrp	x8, #2039808
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1798144  // str "exclamationmark.triangle"
	add	x8, x8, #960
	str	x8, [sp, #56]
	ldr	x0, [x28, #2592]
	add	x2, sp, #56
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1687552
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #197492
	adr	x8, #484
	nop
	str	d0, [sp, #24]
	adrp	x9, #1753088
	add	x9, x9, #3984
	stp	x8, x9, [sp, #32]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #2043904
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	add	x8, sp, #16
	str	x8, [sp]
	mov	x0, x24
	mov	x2, x22
	mov	x3, x23
	mov	x4, x21
	mov	x5, x27
	mov	x6, x26
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L23035c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #1687552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2304b0
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L23039c:
	ldr	x21, [x25, #456]
	adrp	x2, #1785856  // str "ok"
	add	x2, x2, #3008
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L2304a4
	adrp	x8, #2064384
	ldr	x0, [x8, #2568]
	adrp	x8, #2039808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, #32]
	adrp	x2, #1785856  // str "uid"
	add	x2, x2, #2048
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #1818624  // str "patcher.accountUID"
	add	x3, x3, #128
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x22, [x8, #2560]
	ldr	x0, [x20, #32]
	adrp	x2, #1929216  // str "handle"
	add	x2, x2, #2240
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #1929216  // str "patcher account: logged in as @%@"
	add	x2, x2, #2208
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, #40]
	mov	w1, #0
	bl	sub_22f670
	b	L23035c
L2304a4:
	adrp	x0, #1929216  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0441\u043d\u043e\u0432\u0430."
	add	x0, x0, #2368
	b	L2301b0
L2304b0:
	bl	imp___stack_chk_fail

// @function 2304b4   
sub_2304b4:
	ldr	x0, [x0, #32]
	mov	w1, #1
	b	sub_22f670

// @function 2304c0   
sub_2304c0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_230670
	cbz	x19, L23050c
	adrp	x8, #4296704
	ldr	x0, [x8, #296]
	adrp	x8, #2043904
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L230510
L23050c:
	mov	x20, #0
L230510:
	adrp	x8, #2064384
	ldr	x0, [x8, #2632]
	adrp	x8, #2039808
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L230624
	adrp	x24, #2064384
	ldr	x0, [x24, #2736]
	adrp	x8, #2048000
	ldr	x22, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #1929216  // str "@ "
	add	x2, x2, #2464
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #2736]
	adrp	x2, #1929216  // str "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"
	add	x2, x2, #2496
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #3888]  // sel invertedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2039808
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.lo	L23062c
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #40
	b.hi	L23062c
	adrp	x8, #2048000
	ldr	x1, [x8, #592]  // sel rangeOfCharacterFromSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	csel	x0, x21, xzr, eq
	b	L230630
L230624:
	mov	x23, #0
	b	L230648
L23062c:
	mov	x0, #0
L230630:
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L230648:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 230670   
sub_230670:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x19, #4296704
	ldrb	w8, [x19, #313]
	tbnz	w8, #0, L2306b8
	adrp	x8, #4296704
	ldr	x8, [x8, #296]
	cbz	x8, L2306c8
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #4296704
	ldr	d1, [x8, #304]
	fsub	d0, d0, d1
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	b.pl	L2306c8
L2306b8:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L2306c8:
	mov	w8, #1
	strb	w8, [x19, #313]
	adrp	x8, #2064384
	ldr	x19, [x8, #3408]
	nop
	ldr	x20, [x8, #2792]
	adrp	x8, #2039808
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1929216  // str "https://skytok.site"
	add	x0, x0, #1888
	adrp	x2, #1929216  // str "/tg.json"
	add	x2, x2, #2816
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #15.00000000
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x0, [x8, #2800]
	adrp	x8, #2039808
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	adrp	x3, #1777664
	add	x3, x3, #2896
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2039808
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

// @function 2307d4   
sub_2307d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L2308a4
	adrp	x8, #2064384
	ldr	x20, [x8, #2792]
	adrp	x8, #2039808
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1925120  // str "https://t.me/"
	add	x0, x0, #2368
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L23089c
	adrp	x8, #2064384
	ldr	x0, [x8, #2992]
	adrp	x8, #2043904
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1687552
	ldr	x8, [x8, #784]
	ldr	x3, [x8]
	adrp	x8, #2048000
	ldr	x1, [x8, #424]  // sel openURL:options:completionHandler:
	mov	x2, x20
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L23089c:
	mov	x0, x20
	bl	imp_objc_release
L2308a4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 2308b8   
sub_2308b8:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	adrp	x8, #1687552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2064384
	ldr	x0, [x8, #2928]
	adrp	x8, #2039808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2039808
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L230a18
	adrp	x8, #1785856  // str "uid"
	add	x8, x8, #2048
	adrp	x9, #1855488  // str "hidden"
	add	x9, x9, #1152
	str	x8, [sp, #56]
	stp	x9, x20, [sp, #64]
	adrp	x8, #2064384
	ldr	x0, [x8, #2576]
	adrp	x8, #2039808
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
	adrp	x8, #2064384
	ldr	x0, [x8, #2584]
	adrp	x8, #2039808
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #72
	add	x3, sp, #56
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1687552
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #195712
	adr	x8, #208
	nop
	str	d0, [sp, #16]
	adrp	x9, #1777664
	add	x9, x9, #2720
	stp	x8, x9, [sp, #24]
	strb	w21, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #1929216  // str "/account/tg/visibility"
	add	x0, x0, #2560
	add	x2, sp, #8
	mov	x1, x23
	bl	sub_22f868
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	b	L230a4c
L230a18:
	cbz	x19, L230a50
	adrp	x0, #1929216  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0439\u0434\u0438 \u0432 TikTok."
	add	x0, x0, #2528
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	mov	x2, x21
	blr	x8
	mov	x0, x21
L230a4c:
	bl	imp_objc_release
L230a50:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-56]
	adrp	x9, #1687552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L230a90
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret
L230a90:
	bl	imp___stack_chk_fail

// @function 230a94   
sub_230a94:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cmp	x21, #200
	b.ne	L230b64
	adrp	x8, #2043904
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1785856  // str "ok"
	add	x2, x2, #3008
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L230b94
	adrp	x8, #2064384
	ldr	x0, [x8, #2568]
	adrp	x8, #2039808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldrb	w2, [x20, #40]
	adrp	x8, #2039808
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #1818624  // str "tg.hidden"
	add	x3, x3, #256
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4296704
	str	xzr, [x8, #304]
	ldr	x0, [x20, #32]
	cbz	x0, L230bd4
	ldr	x8, [x0, #16]
	mov	w1, #1
	mov	x2, #0
	blr	x8
	b	L230bd4
L230b64:
	ldr	x20, [x20, #32]
	cbz	x20, L230bd4
	cmp	x21, #404
	b.ne	L230b9c
	adrp	x0, #1929216  // str "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043e\u0439\u0434\u0438 \u0432 SkyStore \u0447\u0435\u0440\u0435\u0437 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0438 \u043f\u0440\u0438\u0432\u044f\u0436\u0438 Telegram \u0432 @SkyTok_Robot."
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x20, #16]
	b	L230bbc
L230b94:
	ldr	x20, [x20, #32]
	cbz	x20, L230bd4
L230b9c:
	add	x22, x20, #16
	adrp	x0, #1929216  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0441\u043d\u043e\u0432\u0430."
	add	x0, x0, #2368
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x22]
L230bbc:
	mov	x0, x20
	mov	w1, #0
	mov	x2, x21
	blr	x8
	mov	x0, x21
	bl	imp_objc_release
L230bd4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 230be8   
sub_230be8:
	adrp	x0, #1687552
	ldr	x0, [x0, #808]
	adrp	x1, #1777664
	add	x1, x1, #2768
	b	imp_dispatch_async

// @function 230bfc   
sub_230bfc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L230c24
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L230c24:
	adrp	x8, #2064384
	ldr	x0, [x8, #2616]
	adrp	x8, #2039808
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1687552
	ldr	x8, [x8, #384]
	ldr	x20, [x8]
	adrp	x8, #2064384
	ldr	x0, [x8, #2984]
	adrp	x8, #2043904
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1777664
	add	x5, x5, #2800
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

// @function 230cb8   
sub_230cb8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_230670
	adrp	x8, #4296704
	ldrb	w9, [x8, #312]
	tbz	w9, #0, L230cd8
	ldp	x29, x30, [sp], #16
	ret
L230cd8:
	mov	w9, #1
	strb	w9, [x8, #312]
	mov	x0, #0
	mov	x1, #58368
	movk	x1, #21515, lsl #16
	movk	x1, #2, lsl #32
	bl	imp_dispatch_time
	adrp	x1, #1687552
	ldr	x1, [x1, #808]
	adrp	x2, #1777664
	add	x2, x2, #2832
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_after

// @function 230d0c   
sub_230d0c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2064384
	ldr	x0, [x8, #2568]
	adrp	x8, #2039808
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1818624  // str "patcher.accountUID"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x0, [x8, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2064384
	ldr	x0, [x8, #2632]
	adrp	x8, #2039808
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L230e08
	adrp	x8, #2039808
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L230e08
	adrp	x8, #2039808
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L230e08
	adrp	x0, #1777664
	add	x0, x0, #2928
	bl	sub_22fac0
L230e08:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 230e24   
sub_230e24:
	tbnz	w1, #0, L230e50
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2064384
	ldr	x0, [x8, #2560]
	adrp	x8, #2039808
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1929216  // str "patcher account: SkyStore did not open"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
L230e50:
	ret

// @function 230e54   
sub_230e54:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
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
	adrp	x8, #2064384
	ldr	x0, [x8, #2808]
	adrp	x8, #2039808
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L23100c
	adrp	x8, #2039808
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x19, L231014
L230ee8:
	adrp	x8, #2064384
	ldr	x0, [x8, #2960]
	adrp	x8, #2048000
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x21, L230f64
L230f18:
	adrp	x8, #2064384
	ldr	x25, [x8, #2560]
	ldr	x27, [x22, #32]
	adrp	x8, #2043904
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #2712]  // sel log:
	stp	x27, x0, [sp]
	adrp	x2, #1929216  // str "patcher account: %@ failed (%@)"
	add	x2, x2, #2784
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L230f64:
	adrp	x8, #1687552
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #194252
	adr	x8, #168
	nop
	str	d0, [sp, #32]
	adrp	x9, #1687552
	add	x9, x9, #3024
	stp	x8, x9, [sp, #40]
	ldr	x0, [x22, #40]
	bl	imp_objc_retain
	stp	x24, x23, [sp, #64]
	str	x0, [sp, #56]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #1687552
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x22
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
L23100c:
	mov	x23, #0
	cbnz	x19, L230ee8
L231014:
	mov	x24, #0
	cbnz	x21, L230f18
	b	L230f64

// @function 231020   
sub_231020:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldr	x19, [x0, #32]
	cbz	x19, L231074
	mov	x21, x0
	ldp	x22, x20, [x0, #40]
	adrp	x8, #2060288
	ldr	x0, [x8, #2584]
	adrp	x8, #2035712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L231084
	ldr	x2, [x21, #40]
	b	L231088
L231074:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L231084:
	mov	x2, #0
L231088:
	ldr	x3, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3

// @function 2310a4   
sub_2310a4:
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
	mov	x21, x3
	mov	x20, x2
	mov	x23, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x19, L231128
	adrp	x8, #2060288
	ldr	x0, [x8, #2664]
	adrp	x8, #2035712
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L23112c
L231128:
	mov	x22, #0
L23112c:
	adrp	x8, #2039808
	ldr	x1, [x8, #696]  // sel size
	mov	x0, x22
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.le	L2312b4
	str	x20, [sp]
	mov	w20, #57345
	movk	w20, #1, lsl #16
	adrp	x8, #2060288
	ldr	x0, [x8, #2936]
	adrp	x8, #2039808
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2060288
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2039808
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	x25, #4639833516098453504
	fmov	d0, x25
	mov	v1.16b, v0.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #1683456
	ldr	x8, [x8, #760]
	str	x8, [sp, #64]
	nop
	ldr	d0, #193840
	str	d0, [sp, #72]
	adr	x8, #484
	nop
	adrp	x9, #1683456
	add	x9, x9, #2992
	stp	x8, x9, [sp, #80]
	mov	x0, x22
	bl	imp_objc_retain
	stp	x22, x25, [sp, #96]
	adrp	x8, #2039808
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #64
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x28, #0
	adrp	x8, #2035712
	ldr	x27, [x8, #2944]  // sel length
	nop
	ldr	d8, #193536
	nop
	ldr	d9, #196464
	nop
	ldr	d10, #193832
L231234:
	mov	x0, x25
	mov	v0.16b, v8.16b
	bl	imp_UIImageJPEGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, x20
	b.lo	L231278
	fadd	d8, d8, d9
	fcmp	d8, d10
	mov	x28, x26
	b.ge	L231234
L231278:
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, x20
	ldr	x20, [sp]
	b.hs	L2312bc
	adrp	x8, #2039808
	ldr	x1, [x8, #752]  // sel base64EncodedStringWithOptions:
	mov	x0, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	b	L2312c0
L2312b4:
	mov	x27, #0
	b	L2312e0
L2312bc:
	mov	x27, #0
L2312c0:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L2312e0:
	adrp	x8, #1683456
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #193360
	str	d0, [sp, #16]
	adr	x8, #216
	nop
	adrp	x9, #1683456
	add	x9, x9, #2416
	stp	x8, x9, [sp, #24]
	str	x27, [sp, #40]
	ldr	x0, [x23, #32]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x23, #40]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #1683456
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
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

// @function 2313ac   
sub_2313ac:
	ldr	x8, [x0, #32]
	ldr	d2, [x0, #40]
	adrp	x9, #2039808
	ldr	x1, [x9, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x8
	mov	v3.16b, v2.16b
	b	imp_objc_msgSend

// @function 2313d0   
sub_2313d0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x2, [x0, #32]
	cbz	x2, L231400
	ldr	x0, [x19, #40]
	adrp	x8, #2039808
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #1847296  // str "avatar"
	add	x3, x3, #832
	bl	imp_objc_msgSend
L231400:
	ldp	x1, x0, [x19, #40]
	ldr	x2, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 231414   
sub_231414:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2060288
	ldr	x0, [x8, #2808]
	adrp	x8, #2035712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L2314c0
	adrp	x8, #2035712
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, #0
	cbz	x19, L2314c4
	cmp	x8, #200
	b.ne	L2314c4
	adrp	x8, #2060288
	ldr	x0, [x8, #2960]
	adrp	x8, #2043904
	ldr	x1, [x8, #344]  // sel JSONObjectWithData:options:error:
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L2314c4
L2314c0:
	mov	x0, #0
L2314c4:
	adrp	x8, #1683456
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #192876
	adr	x8, #104
	nop
	str	d0, [sp, #16]
	adrp	x9, #1683456
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #1683456
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 231540   
sub_231540:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4292608
	strb	wzr, [x8, #313]
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #4292608
	str	d0, [x8, #304]
	ldr	x20, [x19, #32]
	adrp	x8, #2060288
	ldr	x0, [x8, #2584]
	adrp	x8, #2035712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x20, #4292608
	cbz	w0, L2315a8
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	ldr	x19, [x20, #296]
	b	L2315cc
L2315a8:
	ldr	x19, [x20, #296]
	cbz	x19, L2315bc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L2315bc:
	adrp	x8, #1683456
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	bl	imp_objc_retain
L2315cc:
	str	x0, [x20, #296]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 2315e0   
sub_2315e0:
	cbz	x1, L2315f8
	adrp	x0, #1925120  // str "/account/refresh"
	add	x0, x0, #2848
	adrp	x2, #1773568
	add	x2, x2, #2992
	b	sub_22f868
L2315f8:
	ret

// @function 2315fc   
sub_2315fc:
	cmp	x1, #404
	b.ne	L231674
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2060288
	ldr	x0, [x8, #2568]
	adrp	x8, #2035712
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #1814528  // str "patcher.accountUID"
	add	x3, x3, #128
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2060288
	ldr	x0, [x8, #2560]
	adrp	x8, #2035712
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1925120  // str "patcher account: no account on the server, refresh off"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
L231674:
	ret

// @function 231678   
sub_231678:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	sub_3df60
	tbz	w0, #0, L2316b0
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L2316b0:
	adrp	x22, #2060288
	ldr	x0, [x22, #2568]
	adrp	x8, #2035712
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2035712
	ldr	x21, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1777664  // str "feature.feedTopTabs"
	add	x2, x2, #2400
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L23172c
	ldr	x0, [x22, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #1777664  // str "topTabs.new"
	add	x2, x2, #800
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4292608
	strb	w0, [x8, #320]
	mov	x0, x20
	bl	imp_objc_release
	b	L231734
L23172c:
	adrp	x8, #4292608
	strb	wzr, [x8, #320]
L231734:
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_23185c
	adrp	x25, #2060288
	ldr	x0, [x25, #2616]
	adrp	x8, #2035712
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1748992
	nop
	ldr	x21, [x8, #160]
	adrp	x26, #2060288
	ldr	x0, [x26, #2984]
	adrp	x8, #2039808
	ldr	x22, [x8, #848]  // sel mainQueue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2035712
	ldr	x24, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1773568
	add	x5, x5, #3024
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1687552
	nop
	ldr	x20, [x8, #1680]
	ldr	x0, [x26, #2984]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x5, #1773568
	add	x5, x5, #3056
	mov	x0, x19
	mov	x1, x24
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 23185c   
sub_23185c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4292608
	ldrb	w9, [x8, #352]
	tbnz	w9, #0, L2318fc
	adrp	x9, #4292608
	ldrb	w9, [x9, #320]
	cbz	w9, L2318fc
	mov	w9, #1
	strb	w9, [x8, #352]
	adrp	x0, #1490944
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #13040
	nop
	adrp	x3, #4292608
	add	x3, x3, #360
	bl	imp_MSHookMessageEx
	adrp	x8, #2039808
	ldr	x1, [x8, #32]  // sel setAlpha:
	adr	x2, #13056
	nop
	adrp	x3, #4292608
	add	x3, x3, #368
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2035712
	ldr	x1, [x8, #3072]  // sel setTextColor:
	adr	x2, #13176
	nop
	adrp	x3, #4292608
	add	x3, x3, #376
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx
L2318fc:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 231908   
sub_231908:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #4292608
	ldrb	w24, [x23, #320]
	adrp	x25, #2060288
	ldr	x0, [x25, #2568]
	adrp	x8, #2035712
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2035712
	ldr	x22, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1777664  // str "feature.feedTopTabs"
	add	x2, x2, #2400
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L2319ac
	ldr	x0, [x25, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #1777664  // str "topTabs.new"
	add	x2, x2, #800
	mov	x1, x22
	bl	imp_objc_msgSend
	strb	w0, [x23, #320]
	mov	x0, x21
	bl	imp_objc_release
	b	L2319b0
L2319ac:
	strb	wzr, [x23, #320]
L2319b0:
	mov	x0, x20
	bl	imp_objc_release
	bl	sub_23185c
	adrp	x0, #4292608
	add	x0, x0, #328
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L231a0c
	ldrb	w8, [x23, #320]
	cmp	w24, w8
	b.eq	L231a0c
	adrp	x21, #2084864
	add	x21, x21, #560
	ldr	x22, [x21]
	mov	x0, x21
	blr	x22
	mov	w8, #1
	strb	w8, [x0]
	mov	x0, x20
	bl	sub_231a4c
L231a00:
	mov	x0, x21
	blr	x22
	strb	wzr, [x0]
L231a0c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L231a44
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L231a00
L231a44:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 231a4c   
sub_231a4c:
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
	sub	sp, sp, #1872
	adrp	x8, #1683456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2039808
	ldr	x1, [x8, #1280]  // sel window
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L23471c
	adrp	x0, #4292608
	add	x0, x0, #328
	mov	x1, x20
	bl	imp_objc_storeWeak
	adrp	x19, #2060288
	ldr	x0, [x19, #2784]
	adrp	x8, #2035712
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	ldr	x0, [x19, #2784]
	adrp	x8, #2039808
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x20, [sp, #272]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w20, #0
	adrp	x8, #2035712
	ldr	x1, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #2776]
	str	x8, [sp, #240]
	str	x1, [sp, #80]
L231b2c:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L231d38
	str	w20, [sp, #216]
	adrp	x8, #2060288
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #752]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #720
	add	x3, sp, #1632
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L231d00
	mov	x23, x0
	ldr	x8, [sp, #736]
	ldr	x19, [x8]
L231b94:
	mov	x21, #0
	adrp	x8, #2035712
	ldr	x24, [x8, #2928]  // sel class
	nop
	ldr	x25, [x8, #2936]
	adrp	x8, #2039808
	ldr	x9, [x8, #1464]  // sel isHidden
	adrp	x8, #2035712
	ldr	x8, [x8, #3600]  // sel text
	stp	x8, x9, [sp, #256]
	adrp	x8, #2035712
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #232]
	adrp	x8, #2039808
	ldr	x20, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	str	x8, [sp, #280]
	str	x25, [sp, #248]
L231be0:
	ldr	x8, [sp, #736]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L231bf8
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L231bf8:
	ldr	x8, [sp, #728]
	ldr	x28, [x8, x21, lsl #3]
	adrp	x8, #2060288
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L231ca4
	mov	x0, x28
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L231ca4
	mov	x0, x28
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x24
	mov	x24, x23
	mov	x23, x20
	mov	x20, x19
	mov	x19, x26
	mov	x26, x27
	mov	x27, x0
	bl	sub_235250
	mov	x22, x0
	mov	x0, x27
	mov	x27, x26
	mov	x26, x19
	mov	x19, x20
	mov	x20, x23
	mov	x23, x24
	mov	x24, x25
	ldr	x25, [sp, #248]
	bl	imp_objc_release
	cbz	w22, L231ca4
	ldp	x0, x1, [sp, #224]
	mov	x2, x28
	bl	imp_objc_msgSend
	b	L231cd4
L231ca4:
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	ldr	x1, [sp, #280]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L231cd4:
	add	x21, x21, #1
	cmp	x21, x23
	b.lo	L231be0
	add	x2, sp, #720
	add	x3, sp, #1632
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L231b94
L231d00:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w20, [sp, #216]
	add	w20, w20, #1
	cmp	w20, #5
	ldr	x1, [sp, #80]
	b.ne	L231b2c
L231d38:
	str	x19, [sp, #32]
	adrp	x8, #2064384
	ldr	x0, [x8, #1048]
	adrp	x8, #2039808
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	adrp	x8, #2064384
	ldr	x0, [x8, #64]
	adrp	x8, #2060288
	ldr	x1, [x8, #1800]  // sel weakToWeakObjectsMapTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #656]
	stp	q0, q0, [sp, #688]
	ldr	x0, [sp, #224]
	bl	imp_objc_retain
	add	x2, sp, #656
	add	x3, sp, #1504
	str	x0, [sp, #248]
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L231f4c
	mov	x20, x0
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	str	x8, [sp, #256]
L231dbc:
	mov	x21, #0
	adrp	x8, #2039808
	ldr	x22, [x8, #1408]  // sel superview
	adrp	x8, #2035712
	ldr	x23, [x8, #2928]  // sel class
	adrp	x8, #2039808
	ldr	x8, [x8, #3832]  // sel null
	str	x8, [sp, #232]
	adrp	x8, #2035712
	ldr	x26, [x8, #3936]  // sel addObject:
	nop
	ldr	x27, [x8, #2848]
L231dec:
	ldr	x8, [sp, #672]
	ldr	x8, [x8]
	ldr	x9, [sp, #256]
	cmp	x8, x9
	b.eq	L231e08
	ldr	x0, [sp, #248]
	bl	imp_objc_enumerationMutation
L231e08:
	ldr	x8, [sp, #664]
	ldr	x28, [x8, x21, lsl #3]
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	cset	w8, eq
	cmp	x0, #0
	ldr	x9, [sp, #272]
	ccmp	x0, x9, #4, ne
	b.ne	L231e6c
L231e40:
	tbz	w8, #0, L231edc
	adrp	x8, #2060288
	ldr	x0, [x8, #3320]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L231ef0
L231e6c:
	adrp	x8, #2035712
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x19, x25
L231e78:
	adrp	x8, #2060288
	ldr	x0, [x8, #2824]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L231ee0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x25, #0
	cset	w8, eq
	cbz	x25, L231e40
	mov	x19, x25
	ldr	x9, [sp, #272]
	cmp	x25, x9
	b.ne	L231e78
	b	L231e40
L231edc:
	mov	x19, x25
L231ee0:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	mov	x19, x0
L231ef0:
	ldr	x0, [sp, #280]
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #264]
	mov	x1, x27
	mov	x2, x19
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x20
	b.lo	L231dec
	add	x2, sp, #656
	add	x3, sp, #1504
	ldp	x1, x0, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L231dbc
L231f4c:
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #592]
	ldr	x0, [sp, #280]
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #592
	add	x3, sp, #1376
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	str	x26, [sp, #40]
	cbz	x0, L2320e8
	mov	x19, #0
	mov	x27, #0
	ldr	x8, [sp, #608]
	ldr	x23, [x8]
	adrp	x24, #2060288
L231fa0:
	mov	x25, #0
	ldr	x21, [x24, #1808]
L231fa8:
	ldr	x8, [sp, #608]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L231fc0
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L231fc0:
	ldr	x8, [sp, #600]
	ldr	x22, [x8, x25, lsl #3]
	mov	x0, x26
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	x0, x19
	b.ls	L23200c
	mov	x0, x26
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x22
L23200c:
	add	x25, x25, #1
	cmp	x25, x20
	b.lo	L231fa8
	add	x2, sp, #592
	add	x3, sp, #1376
	mov	x0, x26
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L231fa0
	mov	x0, x26
	bl	imp_objc_release
	cmp	x19, #2
	b.lo	L2320f8
	adrp	x8, #2056192
	ldr	x19, [x8, #3032]
	adrp	x8, #1679360
	ldr	x8, [x8, #768]
	str	x8, [sp, #544]
	nop
	ldr	d0, #189920
	str	d0, [sp, #552]
	adr	x8, #13780
	nop
	adrp	x9, #1769472
	add	x9, x9, #3120
	str	x8, [sp, #560]
	str	x9, [sp, #568]
	ldr	x0, [sp, #264]
	bl	imp_objc_retain
	str	x0, [sp, #576]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #584]
	adrp	x8, #2043904
	ldr	x1, [x8, #168]  // sel predicateWithBlock:
	add	x2, sp, #544
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2048000
	ldr	x1, [x8, #1856]  // sel filterUsingPredicate:
	ldr	x0, [sp, #248]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #584]
	bl	imp_objc_release
	ldr	x0, [sp, #576]
	b	L2320ec
L2320e8:
	mov	x0, x26
L2320ec:
	str	x20, [sp, #56]
	bl	imp_objc_release
	b	L2320fc
L2320f8:
	str	x27, [sp, #56]
L2320fc:
	adrp	x8, #2056192
	ldr	x0, [x8, #2744]
	adrp	x8, #2031616
	ldr	x28, [x8, #2928]  // sel class
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x19, [sp, #56]
	mov	x0, x19
	str	x1, [sp, #280]
	bl	imp_objc_msgSend
	cmp	w0, #0
	ldr	x8, [sp, #272]
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4288512
	ldrb	w8, [x8, #320]
	str	x0, [sp, #216]
	cbz	w8, L232408
	movi	v0.16b, #0
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #480]
	adrp	x8, #2035712
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	str	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #480
	add	x3, sp, #1248
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2323fc
	mov	x23, x0
	ldr	x8, [sp, #496]
	ldr	x21, [x8]
	adrp	x22, #1921024  // str "TabItem"
	add	x22, x22, #3424
	fmov	d9, #30.00000000
	stp	x21, x20, [sp, #168]
L2321b8:
	mov	x26, #0
	adrp	x8, #2035712
	ldr	x27, [x8, #616]  // sel containsString:
	adrp	x8, #2031616
	ldr	x24, [x8, #3008]  // sel bounds
	adrp	x8, #2035712
	ldr	x8, [x8, #1472]  // sel alpha
	stp	x23, x8, [sp, #192]
	adrp	x8, #2035712
	ldr	x8, [x8, #32]  // sel setAlpha:
	str	x8, [sp, #160]
	str	x27, [sp, #184]
	str	x24, [sp, #224]
L2321ec:
	ldr	x8, [sp, #496]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L232204
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L232204:
	ldr	x8, [sp, #488]
	ldr	x25, [x8, x26, lsl #3]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L23238c
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, d9
	b.ge	L232394
	movi	v0.16b, #0
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #416]
	str	x25, [sp, #256]
	mov	x0, x25
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #416
	add	x3, sp, #1120
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2323a4
	mov	x19, x0
	str	x26, [sp, #232]
	mov	w25, #0
	ldr	x8, [sp, #432]
	ldr	x27, [x8]
L2322ac:
	mov	x23, #0
	adrp	x8, #2031616
	ldr	x21, [x8, #3600]  // sel text
	nop
	ldr	x22, [x8, #2944]
L2322c0:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L2322d8
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L2322d8:
	ldr	x8, [sp, #424]
	ldr	x20, [x8, x23, lsl #3]
	adrp	x8, #2056192
	ldr	x0, [x8, #2656]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L232338
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w26, ne
	mov	x0, x20
	bl	imp_objc_release
	orr	w25, w25, w26
L232338:
	add	x23, x23, #1
	cmp	x23, x19
	b.lo	L2322c0
	add	x2, sp, #416
	add	x3, sp, #1120
	mov	x0, x24
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L2322ac
	mov	x0, x24
	bl	imp_objc_release
	ldp	x21, x20, [sp, #168]
	adrp	x22, #1921024  // str "TabItem"
	add	x22, x22, #3424
	ldp	x27, x23, [sp, #184]
	ldp	x24, x26, [sp, #224]
	ldr	x19, [sp, #256]
	tbnz	w25, #0, L232394
	b	L2323b4
L23238c:
	mov	x0, x19
	bl	imp_objc_release
L232394:
	add	x26, x26, #1
	cmp	x26, x23
	b.lo	L2321ec
	b	L2323dc
L2323a4:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [sp, #224]
	ldr	x19, [sp, #256]
L2323b4:
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L232394
	fmov	d0, xzr
	mov	x0, x19
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	b	L232394
L2323dc:
	add	x2, sp, #480
	add	x3, sp, #1248
	mov	x0, x20
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L2321b8
L2323fc:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #216]
L232408:
	adrp	x8, #2080768
	ldr	x1, [x8, #40]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	adrp	x8, #2080768
	ldr	x1, [x8, #48]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x21, #2056192
	ldr	x0, [x21, #2784]
	ldr	x20, [sp, #152]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	ldr	x0, [x21, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #1679360
	ldr	x8, [x8, #160]
	ldr	d1, [x8]
	ldr	d0, [x8, #8]
	stp	d0, d1, [sp, #160]
	ldp	d0, d11, [x8, #16]
	str	d0, [sp, #176]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #384]
	ldr	x0, [sp, #248]
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #352
	add	x3, sp, #992
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x21, [sp, #208]
	cbz	x0, L2329bc
	mov	x26, x0
	ldr	x8, [sp, #368]
	ldr	x22, [x8]
	adrp	x8, #1679360
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	nop
	ldr	d10, #483912
	fmov	d8, #4.00000000
L2324f0:
	mov	x20, #0
	adrp	x8, #2035712
	ldr	x25, [x8, #1464]  // sel isHidden
	nop
	ldr	x27, [x8, #1472]
	adrp	x8, #2031616
	ldr	x8, [x8, #3600]  // sel text
	str	x8, [sp, #232]
	adrp	x8, #2031616
	ldr	x9, [x8, #2944]  // sel length
	adrp	x8, #2035712
	ldr	x8, [x8, #1408]  // sel superview
	stp	x9, x8, [sp, #248]
	adrp	x8, #2031616
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #200]
	adrp	x8, #2035712
	ldr	x24, [x8, #1656]  // sel attributedText
	adrp	x8, #2056192
	ldr	x9, [x8, #1376]  // sel boundingRectWithSize:options:context:
	adrp	x8, #2035712
	ldr	x8, [x8, #1608]  // sel font
	stp	x9, x8, [sp, #144]
	adrp	x8, #2031616
	ldr	x9, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	adrp	x8, #2035712
	ldr	x8, [x8, #3688]  // sel sizeWithAttributes:
	stp	x8, x9, [sp, #96]
	adrp	x8, #2048000
	ldr	x9, [x8, #1760]  // sel textAlignment
	adrp	x8, #2035712
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x24, [sp, #184]
	adrp	x8, #2031616
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2035712
	ldr	x8, [x8, #3952]  // sel valueWithCGRect:
	str	x8, [sp, #120]
	str	x26, [sp, #224]
L232590:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L2325a8
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L2325a8:
	ldr	x8, [sp, #360]
	ldr	x23, [x8, x20, lsl #3]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L232990
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L232990
	mov	x0, x23
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbz	x0, L2326e8
	mov	x26, x22
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x23
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	ccmp	x0, x21, #4, ne
	b.ne	L2326f4
L23262c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v13.16b, v3.16b
	mov	x0, x23
	ldr	x24, [sp, #192]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L232778
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #9218868437227405311
	fmov	d0, x8
	ldr	x1, [sp, #144]
	mov	v1.16b, v0.16b
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	frintp	d15, d2
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d15, #0.0
	b.ls	L23277c
	b	L232858
L2326e8:
	mov	x0, x24
	bl	imp_objc_release
	b	L232990
L2326f4:
	mov	x22, x19
L2326f8:
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L232750
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L232750
	mov	x0, x22
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, L23262c
	mov	x22, x19
	cmp	x19, x21
	b.ne	L2326f8
	b	L23262c
L232750:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x21, x19, [sp, #208]
	mov	x22, x26
	ldr	x26, [sp, #224]
	b	L232990
L232778:
	fmov	d15, xzr
L23277c:
	mov	x0, x23
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbz	x0, L232850
	mov	x0, x23
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L232858
	mov	x0, x23
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [sp, #72]
	stur	x8, [x29, #-256]
	mov	x0, x23
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-208]
	adrp	x8, #2056192
	ldr	x0, [x8, #2584]
	sub	x2, x29, #208
	sub	x3, x29, #256
	ldr	x1, [sp, #104]
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #96]
	mov	x2, x24
	bl	imp_objc_msgSend
	frintp	d15, d0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L232850:
	mov	x0, x19
	bl	imp_objc_release
L232858:
	fcmp	d15, #0.0
	b.ls	L2328a0
	fcmp	d15, d9
	mov	x22, x26
	b.ge	L2328ac
	mov	x0, x23
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cmp	x0, #2
	ldr	x26, [sp, #224]
	mov	v0.16b, v14.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v13.16b
	b.ne	L2328b8
	bl	imp_CGRectGetMaxX
	fsub	d14, d0, d15
	b	L2328c8
L2328a0:
	mov	v15.16b, v9.16b
	mov	x22, x26
	b	L2328b0
L2328ac:
	mov	v15.16b, v9.16b
L2328b0:
	ldr	x26, [sp, #224]
	b	L2328c8
L2328b8:
	bl	imp_CGRectGetMidX
	fmov	d1, #-0.50000000
	fmul	d1, d15, d1
	fadd	d14, d0, d1
L2328c8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #184]
	mov	v0.16b, v14.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v13.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	fcmp	d2, d8
	b.mi	L23298c
	mov	v9.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v3.16b
	ldr	x0, [sp, #112]
	ldr	x21, [sp, #128]
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2056192
	ldr	x0, [x8, #3360]
	ldr	x1, [sp, #120]
	mov	v0.16b, v9.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #88]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	d1, d0, [sp, #160]
	ldr	d2, [sp, #176]
	mov	v3.16b, v11.16b
	mov	v4.16b, v9.16b
	mov	v5.16b, v12.16b
	mov	v6.16b, v13.16b
	mov	v7.16b, v14.16b
	bl	imp_CGRectUnion
	stp	d1, d0, [sp, #160]
	str	d2, [sp, #176]
	mov	v11.16b, v3.16b
L23298c:
	ldp	x21, x19, [sp, #208]
L232990:
	add	x20, x20, #1
	cmp	x20, x26
	b.lo	L232590
	add	x2, sp, #352
	add	x3, sp, #992
	mov	x0, x21
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L2324f0
L2329bc:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4288512
	ldrb	w8, [x8, #320]
	cbz	w8, L2329fc
	ldr	x25, [sp, #112]
	mov	x0, x25
	ldr	x19, [sp, #80]
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L232d84
	adrp	x8, #4288512
	ldrb	w23, [x8, #320]
	ldr	x19, [sp, #216]
	b	L232a04
L2329fc:
	mov	w23, #0
	ldr	x25, [sp, #112]
L232a04:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2056192
	ldr	x0, [x8, #2824]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	cbz	w0, L232d78
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L232d78
	mov	x24, x21
	cbz	x20, L232a74
	adrp	x8, #2031616
	ldr	x1, [x8, #3720]  // sel transform
	sub	x8, x29, #208
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L232a80
L232a74:
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-192]
	stur	q0, [x29, #-208]
L232a80:
	adrp	x22, #2080768
	ldr	x1, [x22, #72]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldur	d1, [x29, #-208]
	fmov	d0, #1.00000000
	fcmp	d1, d0
	mov	x21, x24
	b.ne	L232d78
	ldur	d1, [x29, #-184]
	fcmp	d1, d0
	b.ne	L232d78
	ldur	d0, [x29, #-200]
	fcmp	d0, #0.0
	b.ne	L232d78
	ldur	d0, [x29, #-192]
	fcmp	d0, #0.0
	b.ne	L232d78
	ldur	d0, [x29, #-176]
	fabs	d0, d0
	fmov	d8, #0.50000000
	fcmp	d0, d8
	cset	w8, gt
	bic	w8, w8, w19
	tbnz	w8, #0, L232d78
	adrp	x8, #2031616
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d10, xzr
	cbz	w23, L232c7c
	mov	v9.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v3.16b
	ldp	d1, d0, [sp, #160]
	ldr	d15, [sp, #176]
	mov	v2.16b, v15.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIsNull
	fmov	d0, #-16.00000000
	fadd	d0, d13, d0
	fcmp	d15, d0
	b.hi	L232c7c
	tbnz	w0, #0, L232c7c
	adrp	x8, #2048000
	ldr	x1, [x8, #1808]  // sel isDragging
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L232c7c
	adrp	x8, #2035712
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	ldp	d1, d0, [sp, #160]
	mov	v15.16b, v9.16b
	stp	d12, d9, [sp, #248]
	mov	v9.16b, v1.16b
	ldr	d2, [sp, #176]
	mov	v3.16b, v11.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	ldur	d1, [x29, #-176]
	fsub	d10, d0, d1
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x21
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	fmul	d0, d2, d8
	fsub	d0, d0, d10
	str	d0, [sp, #280]
	mov	x0, x21
	mov	x21, x23
	bl	imp_objc_release
	mov	v0.16b, v15.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinX
	fmov	d1, #4.00000000
	fadd	d15, d0, d1
	ldp	d10, d12, [sp, #168]
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fsub	d15, d15, d0
	ldp	d1, d0, [sp, #248]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMaxX
	fmov	d1, #-4.00000000
	fadd	d13, d0, d1
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	fsub	d0, d13, d0
	ldr	d1, [sp, #280]
	fcmp	d0, d1
	fcsel	d1, d0, d1, mi
	fcmp	d15, d1
	fcsel	d1, d1, d15, mi
	fcmp	d15, d0
	fmov	d0, xzr
	fcsel	d1, d0, d1, hi
	fabs	d2, d1
	fmov	d3, #1.50000000
	fcmp	d2, d3
	fcsel	d10, d0, d1, mi
L232c7c:
	ldur	d0, [x29, #-176]
	fabd	d0, d10, d0
	fcmp	d0, d8
	b.mi	L232d78
	ldr	x19, [x22, #72]
	fcmp	d10, #0.0
	b.eq	L232ce4
	adrp	x8, #2056192
	ldr	x0, [x8, #2576]
	adrp	x8, #2031616
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x21
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	mov	x21, x22
	bl	imp_objc_release
	b	L232cf8
L232ce4:
	mov	x0, x20
	mov	x1, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L232cf8:
	adrp	x8, #2056192
	ldr	x19, [x8, #2744]
	adrp	x8, #1679360
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-256]
	nop
	ldr	d0, #186672
	stur	d0, [x29, #-248]
	adr	x8, #11992
	nop
	adrp	x9, #1679360
	add	x9, x9, #3360
	stp	x8, x9, [x29, #-240]
	mov	x0, x20
	bl	imp_objc_retain
	stur	x0, [x29, #-224]
	stur	d10, [x29, #-216]
	adrp	x8, #2031616
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	nop
	ldr	d0, #186648
	nop
	ldr	d2, #186680
	fmov	d1, xzr
	fmov	d3, xzr
	sub	x3, x29, #256
	mov	x0, x19
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldur	x0, [x29, #-224]
	bl	imp_objc_release
L232d78:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #80]
L232d84:
	adrp	x8, #4288512
	ldrb	w8, [x8, #320]
	cbz	w8, L232db4
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	ldp	x24, x28, [sp, #40]
	ldr	x26, [sp, #56]
	b.hs	L232e44
	ldr	x19, [sp, #32]
	b	L2346bc
L232db4:
	adrp	x8, #2039808
	ldr	x19, [x8, #192]  // sel removeFromSuperlayer
	ldr	x0, [sp, #64]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x28, [sp, #48]
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2080768
	ldr	x1, [x8, #56]
	ldr	x20, [sp, #216]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #4288512
	add	x0, x0, #336
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	imp_objc_release
	cmp	x20, x19
	ldp	x19, x24, [sp, #32]
	ldr	x26, [sp, #56]
	b.ne	L2346bc
	adrp	x0, #4288512
	add	x0, x0, #336
	mov	x1, #0
	bl	imp_objc_storeWeak
	b	L2346bc
L232e44:
	ldr	x24, [sp, #216]
	mov	x0, x24
	ldp	d1, d0, [sp, #160]
	ldr	d2, [sp, #176]
	mov	v3.16b, v11.16b
	mov	x1, x24
	mov	w2, #0
	bl	sub_235688
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x23, #2031616
	adrp	x27, #2035712
	adrp	x22, #2031616
	str	x26, [sp, #56]
	cbz	x0, L232f74
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #152]
	bl	imp_objc_release
	adrp	x8, #2035712
	ldr	x19, [x8, #1544]  // sel convertRect:toView:
L232e9c:
	adrp	x8, #2031616
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x20, [sp, #152]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x19
	ldr	x2, [sp, #216]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v9.16b, v0.16b
	ldp	x1, x0, [sp, #80]
	bl	imp_objc_msgSend
	cbz	x0, L233058
	mov	x19, #0
	mov	x24, x23
	ldr	x21, [x23, #3632]
	ldr	x22, [x27, #4008]
	mov	x20, #9223372036854775807
	mov	x8, #9218868437227405311
	fmov	d8, x8
	ldp	x27, x26, [sp, #80]
L232ef4:
	mov	x0, x26
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	fabd	d10, d0, d9
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d10, d8
	fcsel	d8, d10, d8, mi
	csel	x20, x19, x20, mi
	add	x19, x19, #1
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.lo	L232ef4
	mov	x8, #4635329916471083008
	fmov	d0, x8
	fcmp	d8, d0
	mov	x8, #9223372036854775807
	ccmp	x20, x8, #4, le
	adrp	x22, #2031616
	adrp	x27, #2035712
	mov	x23, x24
	b.eq	L233058
	b	L233230
L232f74:
	adrp	x8, #2035712
	ldr	x19, [x8, #1408]  // sel superview
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L233048
	mov	x21, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2035712
	ldr	x19, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x24
	mov	x1, x19
	ldp	d1, d0, [sp, #160]
	ldr	d2, [sp, #176]
	mov	v3.16b, v11.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0
	bl	sub_235688
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	adrp	x23, #2027520
	bl	imp_objc_release
	mov	x0, x22
	adrp	x22, #2027520
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x25, [sp, #112]
	str	x24, [sp, #152]
	cbnz	x24, L232e9c
	b	L233058
L233048:
	mov	x0, x20
	bl	imp_objc_release
	str	xzr, [sp, #152]
	ldr	x25, [sp, #112]
L233058:
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	x0, L23322c
	mov	x21, #0
	ldr	x8, [x23, #3632]
	str	x8, [sp, #280]
	adrp	x8, #2031616
	ldr	x23, [x8, #1648]  // sel textColor
	nop
	mov	x19, x25
	ldr	x25, [x8, #1800]
	nop
	ldr	x8, [x8, #1808]
	str	x8, [sp, #256]
	adrp	x8, #2031616
	ldr	x27, [x8, #1472]  // sel alpha
	ldr	x28, [x22, #2984]
	adrp	x8, #2039808
	fmov	d8, #-1.00000000
	mov	x20, #9223372036854775807
	nop
	ldr	d10, #185768
	nop
	ldr	d12, #185712
	nop
	ldr	d13, #562728
	nop
	ldr	d14, #562728
	nop
	ldr	d15, #562728
	ldr	x26, [x8, #2504]
L2330d8:
	mov	x0, x19
	ldr	x1, [sp, #280]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stur	xzr, [x29, #-208]
	mov	x8, #4607182418800017408
	stur	x8, [x29, #-256]
	str	xzr, [sp, #808]
	str	xzr, [sp, #800]
	str	xzr, [sp, #792]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	sub	x2, x29, #208
	sub	x3, x29, #256
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23317c
	add	x2, sp, #808
	add	x3, sp, #800
	add	x4, sp, #792
	sub	x5, x29, #256
	mov	x0, x24
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cbz	w0, L23317c
	ldr	d0, [sp, #808]
	fmul	d0, d0, d13
	ldr	d1, [sp, #800]
	fmul	d1, d1, d14
	fadd	d0, d0, d1
	ldr	d1, [sp, #792]
	fmul	d1, d1, d15
	fadd	d0, d0, d1
	stur	d0, [x29, #-208]
L23317c:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	fcvt	d0, s0
	fmul	d0, d9, d0
	ldur	d1, [x29, #-256]
	fmul	d0, d1, d0
	ldur	d1, [x29, #-208]
	fmul	d1, d1, d10
	fadd	d1, d1, d12
	fmul	d9, d0, d1
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d9, d8
	fcsel	d8, d9, d8, gt
	csel	x20, x21, x20, gt
	add	x21, x21, #1
	ldr	x19, [sp, #112]
	mov	x0, x19
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.lo	L2330d8
	mov	x25, x19
	ldr	x28, [sp, #48]
	adrp	x27, #2031616
	adrp	x23, #2027520
	b	L233230
L23322c:
	mov	x20, #9223372036854775807
L233230:
	ldr	x19, [x23, #3632]
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #88]
	str	x19, [sp, #280]
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x27, #4008]
	bl	imp_objc_msgSend
	mov	v15.16b, v0.16b
	str	d1, [sp, #248]
	mov	v12.16b, v2.16b
	str	d3, [sp, #192]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #4284416
	add	x0, x0, #336
	bl	imp_objc_loadWeakRetained
	mov	x24, x0
	ldr	x25, [sp, #216]
	cbz	x0, L233364
	cmp	x25, x24
	b.eq	L233364
	adrp	x8, #2076672
	ldr	x19, [x8, #40]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2076672
	ldr	x1, [x8, #48]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2035712
	ldr	x22, [x8, #192]  // sel removeFromSuperlayer
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2076672
	ldr	x1, [x8, #56]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2031616
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldr	x25, [sp, #216]
	bl	imp_objc_release
L233364:
	str	x23, [sp, #144]
	adrp	x0, #4284416
	add	x0, x0, #336
	mov	x1, x25
	bl	imp_objc_storeWeak
	ldr	x22, [sp, #64]
	cbz	x22, L233388
	adrp	x27, #2027520
	b	L233464
L233388:
	adrp	x23, #2052096
	ldr	x0, [x23, #3496]
	adrp	x27, #2027520
	ldr	x19, [x27, #2984]  // sel layer
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2027520
	ldr	x20, [x8, #4088]  // sel setName:
	adrp	x2, #1916928  // str "cld.toptabs"
	add	x2, x2, #3456
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1675264
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	adrp	x8, #2027520
	ldr	x22, [x8, #3000]  // sel setCornerCurve:
	mov	x0, x26
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2076672
	ldr	x1, [x8, #40]
	mov	x0, x25
	mov	x2, x26
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	ldr	x0, [x23, #3496]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x2, #1916928  // str "cld.toptabs.pill"
	add	x2, x2, #3488
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2076672
	ldr	x1, [x8, #48]
	mov	x0, x25
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x22, x26
	mov	x28, x19
L233464:
	adrp	x8, #2035712
	ldr	x20, [x8, #208]  // sel superlayer
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	bl	imp_objc_release
	adrp	x8, #2035712
	ldr	x21, [x8, #1384]  // sel presentationLayer
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	csel	x0, x22, x0, eq
	adrp	x8, #2031616
	ldr	x23, [x8, #1536]  // sel backgroundColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	str	x21, [sp, #16]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	str	x28, [sp, #48]
	csel	x0, x28, x0, eq
	str	x23, [sp, #256]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x19, #2052096
	ldr	x0, [x19, #2856]
	adrp	x8, #2031616
	ldr	x1, [x8, #216]  // sel begin
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2856]
	adrp	x8, #2031616
	ldr	x1, [x8, #224]  // sel setDisableActions:
	str	x1, [sp]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x23, [x27, #2984]
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x26, #2035712
	cmp	x19, x0
	str	x22, [sp, #64]
	str	x24, [sp, #24]
	str	x23, [sp, #224]
	b.eq	L2335ac
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	L233628
L2335ac:
	mov	x28, x22
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	ldr	x23, [sp, #224]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x28, x24
	b.eq	L233658
L233628:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x26, #216]
	ldr	x2, [sp, #64]
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L233658:
	ldr	x28, [sp, #48]
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x19, x0
	b.eq	L2336a8
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	b	L233718
L2336a8:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #184]  // sel sublayers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x23, #1
	ldr	x23, [sp, #224]
	b.eq	L233748
L233718:
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x26, #216]
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L233748:
	fmov	d0, #12.00000000
	fadd	d14, d11, d0
	ldp	d13, d10, [sp, #160]
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	ldr	d9, [sp, #176]
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fmov	d8, #-9.00000000
	fadd	d0, d0, d8
	fmov	d1, #-3.00000000
	fadd	d0, d0, d1
	str	d0, [sp, #184]
	mov	v0.16b, v10.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	fmov	d13, #0.50000000
	fmul	d10, d14, d13
	fsub	d11, d0, d10
	fmov	d0, #24.00000000
	fadd	d0, d9, d0
	str	d0, [sp, #232]
	mov	v0.16b, v15.16b
	ldr	d1, [sp, #248]
	mov	v2.16b, v12.16b
	ldr	d3, [sp, #192]
	bl	imp_CGRectGetMinX
	fadd	d9, d0, d8
	fmov	d0, #3.00000000
	str	d11, [sp, #248]
	fadd	d0, d11, d0
	str	d0, [sp, #96]
	fmov	d0, #18.00000000
	fadd	d0, d12, d0
	str	d0, [sp, #192]
	fmov	d0, #-6.00000000
	mov	v15.16b, v14.16b
	fadd	d0, d14, d0
	str	d0, [sp, #160]
	adrp	x8, #2027520
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x25
	bl	imp_objc_msgSend
	fmov	d4, #1.00000000
	fmov	d5, xzr
	bl	imp_CGRectInset
	mov	v8.16b, v0.16b
	mov	v14.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	bl	imp_CGRectIsEmpty
	mov	x8, #4635329916471083008
	fmov	d0, x8
	fcmp	d11, d0
	b.le	L23399c
	ldr	x20, [sp, #64]
	ldr	x25, [sp, #112]
	cbnz	w0, L2339b0
	str	d10, [sp, #104]
	str	d9, [sp, #176]
	ldr	d9, [sp, #184]
	mov	v0.16b, v9.16b
	ldr	d1, [sp, #248]
	ldr	d13, [sp, #232]
	mov	v2.16b, v13.16b
	str	d15, [sp, #120]
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMinX
	mov	v10.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinX
	fcmp	d10, d0
	fcsel	d0, d0, d10, mi
	str	d0, [sp, #168]
	mov	v0.16b, v9.16b
	ldr	d1, [sp, #248]
	mov	v2.16b, v13.16b
	mov	v3.16b, v15.16b
	bl	imp_CGRectGetMaxX
	mov	v10.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxX
	fcmp	d10, d0
	fcsel	d0, d10, d0, mi
	ldp	d11, d2, [sp, #160]
	fsub	d0, d0, d2
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fcmp	d0, d1
	fcsel	d9, d2, d9, gt
	fcsel	d13, d0, d13, gt
	ldr	d0, [sp, #176]
	ldr	d15, [sp, #96]
	mov	v1.16b, v15.16b
	ldr	d12, [sp, #192]
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	mov	v10.16b, v0.16b
	mov	v0.16b, v9.16b
	ldr	d8, [sp, #248]
	mov	v1.16b, v8.16b
	mov	v2.16b, v13.16b
	ldr	d14, [sp, #120]
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinX
	fmov	d1, #3.00000000
	fadd	d0, d0, d1
	fcmp	d10, d0
	fcsel	d0, d0, d10, mi
	str	d0, [sp, #184]
	ldr	d0, [sp, #176]
	mov	v1.16b, v15.16b
	mov	v15.16b, v14.16b
	mov	v2.16b, v12.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	mov	v10.16b, v0.16b
	mov	v11.16b, v9.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	str	d13, [sp, #232]
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMaxX
	fmov	d1, #-3.00000000
	fadd	d0, d0, d1
	fcmp	d10, d0
	fcsel	d0, d10, d0, mi
	ldr	d2, [sp, #184]
	fsub	d14, d0, d2
	fmov	d0, #20.00000000
	fcmp	d14, d0
	b.le	L2339c4
	mov	v1.16b, v2.16b
	ldp	d9, d10, [sp, #96]
	fmov	d13, #0.50000000
	mov	v8.16b, v11.16b
	mov	v11.16b, v2.16b
	b	L2339dc
L23399c:
	mov	v11.16b, v9.16b
	ldr	d14, [sp, #192]
	ldr	x20, [sp, #64]
	ldr	x25, [sp, #112]
	b	L2339b8
L2339b0:
	mov	v11.16b, v9.16b
	ldr	d14, [sp, #192]
L2339b8:
	ldr	d9, [sp, #96]
	ldr	d8, [sp, #184]
	b	L2339dc
L2339c4:
	ldr	d0, [sp, #176]
	mov	v14.16b, v12.16b
	ldp	d9, d10, [sp, #96]
	fmov	d13, #0.50000000
	mov	v8.16b, v11.16b
	mov	v11.16b, v0.16b
L2339dc:
	adrp	x8, #2027520
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	str	x1, [sp, #104]
	mov	v0.16b, v8.16b
	ldr	d1, [sp, #248]
	ldr	d2, [sp, #232]
	mov	v3.16b, v15.16b
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x22, [x8, #2992]  // sel setCornerRadius:
	mov	x0, x20
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x19, [x8, #3160]  // sel setHidden:
	mov	x0, x20
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	sub_3841c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x26, #2052096
	cbz	x0, L233ae8
	mov	x20, x0
	stur	xzr, [x29, #-208]
	stur	xzr, [x29, #-256]
	str	xzr, [sp, #808]
	mov	x8, #4607182418800017408
	str	x8, [sp, #800]
	adrp	x8, #2027520
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	sub	x2, x29, #208
	sub	x3, x29, #256
	add	x4, sp, #808
	add	x5, sp, #800
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	ldur	d0, [x29, #-208]
	ldur	d1, [x29, #-256]
	nop
	ldr	d2, #183176
	fmul	d1, d1, d2
	fmov	d2, #1.00000000
	fmin	d1, d1, d2
	adrp	x8, #2027520
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	nop
	ldr	d2, #183372
	nop
	ldr	d3, #183876
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L233ae8
	mov	w21, #0
	str	x19, [sp, #80]
	b	L233b1c
L233ae8:
	ldr	x0, [x26, #2696]
	adrp	x8, #2031616
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #183224
	nop
	ldr	d1, #185688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	xzr, [sp, #80]
	mov	w21, #1
L233b1c:
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	adrp	x8, #2027520
	ldr	x1, [x8, #3136]  // sel CGColor
	mov	x27, x1
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2027520
	ldr	x20, [x8, #2976]  // sel setBackgroundColor:
	ldr	x0, [sp, #64]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w21, L233b58
	mov	x0, x19
	bl	imp_objc_release
L233b58:
	ldr	d0, [sp, #160]
	fmul	d12, d0, d13
	mov	x0, x28
	str	x22, [sp, #192]
	mov	x1, x22
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x24, #2052096
	ldr	x0, [x24, #2640]
	adrp	x8, #2027520
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #182972
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x21, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, xzr
	ldr	x0, [sp, #64]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2640]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2076672
	ldr	x1, [x8, #56]
	ldr	x0, [sp, #216]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2031616
	ldr	x19, [x8, #4032]  // sel design
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	str	x22, [sp, #72]
	b.ne	L233fe0
	mov	x28, x23
	cbnz	x23, L233d5c
	adrp	x8, #2052096
	ldr	x0, [x8, #3520]
	bl	imp_objc_alloc
	mov	x19, x0
	ldr	x0, [x24, #2640]
	adrp	x8, #2035712
	ldr	x1, [x8, #1048]  // sel glassEffectTint:clear:interactive:
	mov	x2, #0
	mov	w3, #0
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2035712
	ldr	x1, [x8, #1056]  // sel initWithEffect:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2031616
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x28
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #1675264
	ldr	x8, [x8, #840]
	ldr	x19, [x8]
	mov	x0, x28
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2076672
	ldr	x1, [x8, #56]
	ldr	x0, [sp, #216]
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L233d5c:
	mov	x23, x26
	adrp	x8, #2031616
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	ldr	x25, [sp, #216]
	cmp	x19, x25
	b.eq	L233da4
	adrp	x8, #2035712
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x25
	mov	x2, x28
	mov	x3, #0
	bl	imp_objc_msgSend
L233da4:
	mov	x0, x28
	ldr	x1, [sp, #104]
	mov	v0.16b, v8.16b
	ldr	d1, [sp, #248]
	ldr	d2, [sp, #232]
	mov	v3.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x26, [sp, #224]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #192]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x25, x23
	ldr	x0, [x23, #2696]
	adrp	x8, #2027520
	ldr	x22, [x8, #3280]  // sel clearColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	str	x28, [sp, #120]
	ldr	x28, [sp, #64]
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #0.50000000
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2696]
	adrp	x8, #2031616
	ldr	x23, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #183616
	fmov	d8, #1.00000000
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2027520
	ldr	x19, [x8, #3144]  // sel setBorderColor:
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2696]
	nop
	ldr	d1, #182396
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x24, [sp, #48]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, xzr
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2696]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x22, [sp, #216]
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #120]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2039808
	ldr	x21, [x8, #3376]  // sel insertSublayer:above:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x28
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	mov	x2, x24
	mov	x3, x28
	mov	x28, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [sp, #112]
	b	L23418c
L233fe0:
	adrp	x8, #2031616
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	str	x23, [sp, #120]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L23418c
	ldr	x0, [x26, #2696]
	adrp	x8, #2027520
	ldr	x22, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #182504
	fmov	d0, xzr
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x24, [sp, #64]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmov	d8, #1.00000000
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	nop
	ldr	d1, #181944
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2023424
	ldr	x19, [x8, #3144]  // sel setBorderColor:
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, #12.00000000
	fminnm	d0, d10, d0
	mov	x0, x24
	ldr	x24, [sp, #192]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	nop
	ldr	d1, #181712
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2696]
	nop
	ldr	d1, #181520
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #9.00000000
	fminnm	d0, d12, d0
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
L23418c:
	ldr	x24, [sp, #40]
	ldr	x26, [sp, #56]
	ldr	x8, [sp, #200]
	ldr	x27, [sp, #144]
	cbz	x8, L23452c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	ldr	x8, [sp, #64]
	str	x8, [sp, #832]
	ldr	x21, [sp, #136]
	cbz	x21, L2341c4
	mov	w24, #0
	b	L2341e8
L2341c4:
	adrp	x8, #2048000
	ldr	x0, [x8, #3320]
	adrp	x8, #2027520
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w24, #1
L2341e8:
	str	x21, [sp, #840]
	adrp	x25, #2048000
	ldr	x0, [x25, #2592]
	adrp	x8, #2023424
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #832
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #848]
	str	x28, [sp, #816]
	ldr	x22, [sp, #128]
	cbz	x22, L234230
	mov	w26, #0
	b	L234254
L234230:
	adrp	x8, #2048000
	ldr	x0, [x8, #3320]
	adrp	x8, #2027520
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w26, #1
L234254:
	str	x22, [sp, #824]
	ldr	x0, [x25, #2592]
	add	x2, sp, #816
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #856]
	ldr	x0, [x25, #2592]
	add	x2, sp, #848
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w26, L2342b0
	mov	x0, x22
	bl	imp_objc_release
L2342b0:
	mov	x0, x19
	bl	imp_objc_release
	cbz	w24, L2342c4
	mov	x0, x21
	bl	imp_objc_release
L2342c4:
	add	x2, sp, #288
	add	x3, sp, #864
	mov	x0, x20
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L234514
	mov	x21, x0
	ldr	x8, [sp, #304]
	ldr	x26, [x8]
	nop
	nop
	ldr	d10, #181908
	adrp	x8, #1671168
	ldr	x8, [x8, #992]
	ldr	x8, [x8]
	str	x8, [sp, #168]
	adrp	x23, #2048000
L23430c:
	mov	x25, #0
	adrp	x8, #2027520
	ldr	x27, [x8, #3832]  // sel null
	nop
	ldr	x8, [x8, #4088]
	str	x8, [sp, #248]
	adrp	x8, #2031616
	ldr	x9, [x8, #728]  // sel setFromValue:
	nop
	ldr	x8, [x8, #736]
	stp	x8, x9, [sp, #224]
	adrp	x8, #2031616
	ldr	x9, [x8, #8]  // sel setDuration:
	nop
	ldr	x8, [x8, #3080]
	stp	x8, x9, [sp, #192]
	adrp	x8, #2031616
	ldr	x9, [x8, #3088]  // sel setTimingFunction:
	nop
	ldr	x8, [x8, #24]
	stp	x8, x9, [sp, #176]
L234360:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L234378
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L234378:
	ldr	x8, [sp, #296]
	ldr	x19, [x8, x25, lsl #3]
	mov	x0, x19
	ldr	x22, [sp, #280]
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x23, #3320]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x22
	cmp	x22, x0
	b.eq	L2344d0
	mov	x24, x0
	mov	x0, x28
	ldr	x19, [sp, #256]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L2344cc
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x22
	bl	imp_CGColorEqualToColor
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w19, #0, L2344d8
	adrp	x8, #2048000
	ldr	x0, [x8, #3480]
	ldr	x1, [sp, #248]
	adrp	x2, #1835008  // str "backgroundColor"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #232]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #200]
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2048000
	ldr	x0, [x8, #3704]
	ldr	x1, [sp, #192]
	ldr	x2, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #184]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #176]
	mov	x2, x19
	adrp	x3, #1912832  // str "cld.colorflow"
	add	x3, x3, #3520
	bl	imp_objc_msgSend
	b	L2344d0
L2344cc:
	mov	x19, x24
L2344d0:
	mov	x0, x19
	bl	imp_objc_release
L2344d8:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L234360
	add	x2, sp, #288
	add	x3, sp, #864
	mov	x0, x20
	ldr	x1, [sp, #240]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L23430c
L234514:
	mov	x0, x20
	bl	imp_objc_release
	ldp	x24, x28, [sp, #40]
	ldr	x26, [sp, #56]
	ldr	x25, [sp, #112]
	ldr	x27, [sp, #144]
L23452c:
	adrp	x23, #2072576
	ldr	x1, [x23, #64]
	mov	x0, x28
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1765376  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x19, [x8, #160]  // sel frame
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectIsEmpty
	mov	x22, x0
	ldr	x1, [x23, #64]
	mov	x0, x28
	mov	x2, x21
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	cbz	x20, L234618
	tbnz	w22, #0, L234618
	adrp	x8, #2023424
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L234618
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v4.16b, v11.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v14.16b
	ldr	d7, [sp, #160]
	bl	imp_CGRectEqualToRect
	cbz	w0, L23476c
L234618:
	adrp	x8, #2027520
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #1835008  // str "cld.flow"
	add	x2, x2, #1280
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #104]
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v14.16b
	ldr	d3, [sp, #160]
	bl	imp_objc_msgSend
	adrp	x8, #2048000
	ldr	x0, [x8, #2856]
	adrp	x8, #2027520
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
L234660:
	ldr	x19, [sp, #24]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x19, [sp, #32]
	ldr	x21, [sp, #208]
L2346bc:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x20, [sp, #216]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [sp, #272]
L23471c:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1671168
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L234af4
	add	sp, sp, #1872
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
L23476c:
	mov	v10.16b, v9.16b
	mov	v15.16b, v11.16b
	adrp	x23, #2048000
	ldr	x0, [x23, #2856]
	adrp	x8, #2027520
	ldr	x22, [x8, #248]  // sel commit
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]
	cbnz	x0, L2347ac
	mov	x0, x28
L2347ac:
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	ldp	x19, x1, [sp]
	ldr	x0, [x23, #2856]
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #104]
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v14.16b
	ldr	d13, [sp, #160]
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x26, #2048000
	ldr	x0, [x26, #3560]
	adrp	x8, #2027520
	ldr	x24, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #1826816  // str "position"
	add	x2, x2, #3168
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x28, #2048000
	ldr	x19, [x28, #3360]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidX
	mov	v3.16b, v12.16b
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v9.16b, v3.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2035712
	ldr	x22, [x8, #3800]  // sel valueWithCGPoint:
	mov	x0, x19
	mov	x1, x22
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #728]  // sel setFromValue:
	str	x1, [sp, #256]
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x28, #3360]
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #736]  // sel setToValue:
	str	x1, [sp, #248]
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2031616
	ldr	x1, [x8, #1408]  // sel setMass:
	str	x1, [sp, #240]
	fmov	d8, #1.00000000
	mov	x0, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x1, [x8, #1400]  // sel setStiffness:
	str	x1, [sp, #232]
	mov	x8, #4644337115725824000
	fmov	d0, x8
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x22, [x8, #1392]  // sel setDamping:
	nop
	ldr	d0, #891972
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x19, [x8, #1416]  // sel settlingDuration
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x25, [x8, #8]  // sel setDuration:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x0, [x26, #3560]
	adrp	x2, #1912832  // str "bounds.size"
	add	x2, x2, #3552
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x28, #3360]
	adrp	x8, #2039808
	ldr	x26, [x8, #2672]  // sel valueWithCGSize:
	mov	x1, x26
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	ldr	x1, [sp, #256]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x28, #3360]
	mov	x1, x26
	mov	v0.16b, v14.16b
	mov	v1.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	ldr	x1, [sp, #248]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #240]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	nop
	ldr	d0, #179520
	mov	x0, x24
	ldr	x1, [sp, #232]
	ldr	x28, [sp, #48]
	bl	imp_objc_msgSend
	nop
	ldr	d0, #891728
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x19, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #1835008  // str "cld.flow"
	add	x3, x3, #1280
	mov	x0, x28
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x3, #1912832  // str "cld.flow.size"
	add	x3, x3, #3584
	mov	x0, x28
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldr	x24, [sp, #40]
	ldr	x26, [sp, #56]
	ldr	x25, [sp, #112]
	ldr	x27, [sp, #144]
	b	L234660
L234af4:
	bl	imp___stack_chk_fail

// @function 234af8   
sub_234af8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4280320
	add	x0, x0, #328
	bl	imp_objc_loadWeakRetained
	cbz	x0, L234b60
	mov	x20, x0
	adrp	x21, #2072576
	add	x21, x21, #560
	ldr	x22, [x21]
	mov	x0, x21
	blr	x22
	mov	w8, #1
	strb	w8, [x0]
	mov	x0, x20
	bl	sub_231a4c
L234b4c:
	mov	x0, x21
	blr	x22
	strb	wzr, [x0]
	mov	x0, x20
	bl	imp_objc_release
L234b60:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L234b88
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L234b4c
L234b88:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 234b90   
sub_234b90:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4280320
	ldr	x8, [x8, #360]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_234cec

// @function 234bbc   
sub_234bbc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4280320
	ldr	x8, [x8, #368]
	blr	x8
	adrp	x0, #2072576
	add	x0, x0, #560
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, L234c30
	adrp	x8, #2023424
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #19
	b.ls	L234c40
L234c30:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L234c40:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	sub_234cec

// @function 234c54   
sub_234c54:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4280320
	ldr	x8, [x8, #376]
	blr	x8
	adrp	x0, #2072576
	add	x0, x0, #560
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, L234cc8
	adrp	x8, #2023424
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #19
	b.ls	L234cd8
L234cc8:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L234cd8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	sub_234cec

// @function 234cec   
sub_234cec:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #432
	adrp	x8, #1671168
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x23, #2072576
	add	x23, x23, #560
	ldr	x24, [x23]
	mov	x0, x23
	blr	x24
	ldrb	w8, [x0]
	adrp	x9, #4280320
	ldrb	w9, [x9, #320]
	cmp	w9, #0
	ccmp	w8, #0, #0, ne
	b.ne	L235208
	adrp	x8, #2027520
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L235208
	mov	x19, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_235250
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w21, L235208
	adrp	x8, #2023424
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2027520
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	nop
	ldr	d1, #855552
	fcmp	d0, d1
	b.gt	L235208
	mov	x0, x23
	blr	x24
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #2027520
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x22
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L2351fc
	mov	x10, x0
	stp	x24, x22, [sp, #8]
	mov	w9, #0
	adrp	x8, #2027520
	ldr	x8, [x8, #1440]  // sel arrayWithObject:
	str	x8, [sp, #24]
	adrp	x8, #2023424
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #56]
	adrp	x25, #2048000
L234e3c:
	str	w9, [sp, #44]
	adrp	x8, #2048000
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #24]
	str	x10, [sp, #48]
	mov	x2, x10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w20, #0
	adrp	x8, #2023424
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #64]
	adrp	x8, #2023424
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	stp	x8, xzr, [sp, #80]
L234e80:
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	x0, L23502c
	str	w20, [sp, #76]
	adrp	x8, #2048000
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #128
	sub	x3, x29, #240
	str	x0, [sp, #104]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L235000
	mov	x20, x0
	ldr	x8, [sp, #144]
	ldr	x28, [x8]
L234eec:
	mov	x19, #0
	adrp	x8, #2023424
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x22, [x8, #2936]
	nop
	ldr	x8, [x8, #3600]
	str	x8, [sp, #96]
	adrp	x8, #2027520
	ldr	x9, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #112]
L234f20:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L234f38
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L234f38:
	ldr	x8, [sp, #136]
	ldr	x26, [x8, x19, lsl #3]
	ldr	x0, [x25, #2656]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L234fa4
	mov	x0, x26
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x27
	mov	x27, x0
	bl	sub_235250
	mov	x21, x0
	mov	x0, x27
	mov	x27, x24
	bl	imp_objc_release
	cbz	w21, L234fa4
	ldr	x8, [sp, #88]
	add	x8, x8, #1
	str	x8, [sp, #88]
	b	L234fd4
L234fa4:
	mov	x0, x26
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	ldr	x1, [sp, #112]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L234fd4:
	add	x19, x19, #1
	cmp	x19, x20
	b.lo	L234f20
	add	x2, sp, #128
	sub	x3, x29, #240
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L234eec
L235000:
	ldr	x19, [sp, #104]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w20, [sp, #76]
	add	w20, w20, #1
	mov	x19, x27
	cmp	w20, #4
	b.ne	L234e80
	b	L235030
L23502c:
	mov	x27, x19
L235030:
	ldr	x8, [sp, #88]
	cmp	x8, #1
	b.hi	L235088
	mov	x0, x27
	bl	imp_objc_release
	ldr	x19, [sp, #48]
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x26, L2351e8
	ldr	w9, [sp, #44]
	add	w8, w9, #1
	mov	x10, x26
	cmp	w9, #3
	mov	x9, x8
	b.lo	L234e3c
	b	L2351e8
L235088:
	ldr	x0, [sp, #48]
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x19, #4276224
	ldr	x0, [x19, #344]
	cbnz	x0, L2350d0
	adrp	x8, #2043904
	ldr	x0, [x8, #3640]
	adrp	x8, #2027520
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #344]
	str	x0, [x19, #344]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #344]
L2350d0:
	adrp	x8, #2019328
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2351d8
	ldr	x0, [x19, #344]
	adrp	x8, #2019328
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x26
	bl	imp_objc_msgSend
	sub	x0, x29, #248
	mov	x1, x26
	bl	imp_objc_initWeak
	adrp	x22, #1667072
	ldr	x22, [x22, #768]
	str	x22, [sp, #240]
	nop
	ldr	d8, #177452
	str	d8, [sp, #248]
	adr	x8, #952
	nop
	adrp	x9, #1667072
	add	x9, x9, #2176
	stp	x8, x9, [sp, #256]
	add	x8, sp, #240
	add	x19, x8, #32
	sub	x1, x29, #248
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x20, #1667072
	ldr	x20, [x20, #808]
	add	x1, sp, #240
	mov	x0, x20
	bl	imp_dispatch_async
	adrp	x8, #4276224
	ldr	x9, [x8, #400]
	add	x23, x9, #1
	str	x23, [x8, #400]
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	str	x22, [sp, #192]
	str	d8, [sp, #200]
	adr	x8, #1012
	nop
	adrp	x9, #1732608
	add	x9, x9, #3504
	stp	x8, x9, [sp, #208]
	add	x8, sp, #192
	add	x22, x8, #32
	sub	x1, x29, #248
	mov	x0, x22
	bl	imp_objc_copyWeak
	str	x23, [sp, #232]
	add	x2, sp, #192
	mov	x0, x21
	mov	x1, x20
	bl	imp_dispatch_after
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #248
	bl	imp_objc_destroyWeak
L2351d8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L2351e8:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x24, x22, [sp, #8]
	adrp	x23, #2068480
	add	x23, x23, #560
L2351fc:
	mov	x0, x23
	blr	x24
	strb	wzr, [x0]
L235208:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #1667072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23524c
	add	sp, sp, #432
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L23524c:
	bl	imp___stack_chk_fail

// @function 235250   
sub_235250:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4276224
	ldr	x8, [x8, #392]
	cmn	x8, #1
	b.ne	L23530c
L235278:
	adrp	x8, #2019328
	ldr	x20, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L2352ec
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #19
	b.hi	L2352ec
	adrp	x8, #4276224
	ldr	x20, [x8, #384]
	adrp	x8, #2023424
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2019328
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L2352f0
L2352ec:
	mov	w20, #0
L2352f0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L23530c:
	adrp	x0, #4276224
	add	x0, x0, #392
	adrp	x1, #1757184
	add	x1, x1, #3088
	bl	imp_dispatch_once
	b	L235278

// @function 235324   
sub_235324:
	sub	sp, sp, #240
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	adrp	x8, #1667072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #2043904
	adrp	x9, #1892352  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0438\u0438"
	add	x9, x9, #1504
	ldr	x19, [x8, #3216]
	adrp	x8, #1908736  // str "\u043f\u043e\u0434\u043f\u0438\u0441\u043a\u0438"
	add	x8, x8, #2912
	adrp	x10, #1892352  // str "\u0434\u043b\u044f \u0432\u0430\u0441"
	add	x10, x10, #1536
	stp	x9, x8, [sp]
	adrp	x8, #1908736  // str "\u0434\u0440\u0443\u0437\u044c\u044f"
	add	x8, x8, #2944
	adrp	x9, #1908736  // str "\u0438\u043d\u0442\u0435\u0440\u0435\u0441\u043d\u043e\u0435"
	add	x9, x9, #2976
	stp	x10, x8, [sp, #16]
	adrp	x8, #1908736  // str "\u043c\u0435\u0441\u0442\u043d\u043e\u0435"
	add	x8, x8, #3008
	adrp	x10, #1908736  // str "\u043c\u0430\u0433\u0430\u0437\u0438\u043d"
	add	x10, x10, #3040
	stp	x9, x8, [sp, #32]
	adrp	x8, #1908736  // str "\u0444\u043b\u0430\u0448\u0438\u043d\u0433"
	add	x8, x8, #3072
	adrp	x9, #1892352  // str "stem"
	add	x9, x9, #1408
	stp	x10, x8, [sp, #48]
	adrp	x8, #1892352  // str "for you"
	add	x8, x8, #1568
	adrp	x10, #1908736  // str "following"
	add	x10, x10, #3104
	stp	x9, x8, [sp, #64]
	adrp	x8, #1908736  // str "friends"
	add	x8, x8, #3136
	adrp	x9, #1835008  // str "explore"
	add	x9, x9, #3616
	stp	x10, x8, [sp, #80]
	adrp	x8, #1908736  // str "nearby"
	add	x8, x8, #3168
	adrp	x10, #1835008  // str "shop"
	add	x10, x10, #3552
	stp	x9, x8, [sp, #96]
	adrp	x8, #1892352  // str "\u0434\u043b\u044f \u0442\u0435\u0431\u0435"
	add	x8, x8, #1600
	adrp	x9, #1908736  // str "\u043f\u0456\u0434\u043f\u0438\u0441\u043a\u0438"
	add	x9, x9, #3200
	stp	x10, x8, [sp, #112]
	adrp	x8, #1892352  // str "\u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0456\u0457"
	add	x8, x8, #1632
	adrp	x10, #1892352  // str "\u0434\u043b\u044f \u0446\u044f\u0431\u0435"
	add	x10, x10, #1664
	stp	x9, x8, [sp, #128]
	adrp	x8, #1908736  // str "\u043f\u0430\u0434\u043f\u0456\u0441\u043a\u0456"
	add	x8, x8, #3232
	adrp	x9, #1908736  // str "\u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e"
	add	x9, x9, #3264
	stp	x10, x8, [sp, #144]
	adrp	x8, #1908736  // str "community"
	add	x8, x8, #3296
	adrp	x10, #1908736  // str "\u0441\u043f\u0456\u043b\u044c\u043d\u043e\u0442\u0430"
	add	x10, x10, #3328
	stp	x9, x8, [sp, #160]
	adrp	x8, #1908736  // str "\u0441\u0443\u043f\u043e\u043b\u044c\u043d\u0430\u0441\u0446\u044c"
	add	x8, x8, #3360
	adrp	x9, #1908736  // str "\u0441\u0443\u043f\u043e\u043b\u043a\u0430"
	add	x9, x9, #3392
	stp	x10, x8, [sp, #176]
	str	x9, [sp, #192]
	adrp	x8, #2043904
	ldr	x0, [x8, #2592]
	adrp	x8, #2019328
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4276224
	ldr	x8, [x9, #384]
	str	x0, [x9, #384]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #1667072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L2354d0
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	add	sp, sp, #240
	ret
L2354d0:
	bl	imp___stack_chk_fail

// @function 2354d4   
sub_2354d4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L235548
	adrp	x8, #4276224
	ldr	x0, [x8, #344]
	adrp	x8, #2023424
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #4276224
	ldrb	w8, [x8, #320]
	cbz	w8, L235548
	adrp	x20, #2068480
	add	x20, x20, #560
	ldr	x21, [x20]
	mov	x0, x20
	blr	x21
	mov	w8, #1
	strb	w8, [x0]
	mov	x0, x19
	bl	sub_231a4c
L23553c:
	mov	x0, x20
	blr	x21
	strb	wzr, [x0]
L235548:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L235570
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23553c
L235570:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 235578   
sub_235578:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L23560c
	ldr	x8, [x20, #40]
	adrp	x9, #4276224
	ldr	x9, [x9, #400]
	cmp	x8, x9
	b.ne	L23560c
	adrp	x8, #2023424
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L23560c
	adrp	x8, #4276224
	ldrb	w20, [x8, #320]
	bl	imp_objc_release
	cbz	w20, L23560c
	adrp	x20, #2068480
	add	x20, x20, #560
	ldr	x21, [x20]
	mov	x0, x20
	blr	x21
	mov	w8, #1
	strb	w8, [x0]
	mov	x0, x19
	bl	sub_231a4c
L235600:
	mov	x0, x20
	blr	x21
	strb	wzr, [x0]
L23560c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L235634
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L235600
L235634:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23563c   
sub_23563c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x2, x1
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2019328
	ldr	x1, [x8, #2800]  // sel objectForKey:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #40]
	cmp	x0, x8
	cset	w19, eq
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 235688   
sub_235688:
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
	sub	sp, sp, #544
	mov	x24, x2
	mov	x20, x1
	mov	v8.16b, v3.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v1.16b
	mov	v14.16b, v0.16b
	adrp	x8, #1667072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x28, #0
	cbz	x19, L235b58
	cmp	w24, #6
	b.gt	L235b58
	adrp	x8, #2023424
	ldr	x21, [x8, #1464]  // sel isHidden
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L235b54
	adrp	x8, #2023424
	ldr	x25, [x8, #1472]  // sel alpha
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	nop
	ldr	d10, #176164
	fcmp	d0, d10
	b.mi	L235b54
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	adrp	x8, #2023424
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2019328
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #400
	str	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L235b4c
	ldr	x8, [sp, #224]
	ldr	x26, [x8]
	add	w8, w24, #1
	str	w8, [sp, #100]
	adrp	x9, #2019328
	adrp	x10, #2019328
	adrp	x11, #2019328
	adrp	x12, #2023424
	adrp	x13, #2019328
	adrp	x14, #2023424
	adrp	x15, #2019328
	adrp	x16, #2023424
	nop
	ldr	d0, #176508
	str	d0, [sp, #64]
	nop
	ldr	d0, #175712
	str	d0, [sp, #40]
	stp	x20, x19, [sp, #24]
	stp	x25, x27, [sp, #8]
	str	d10, [sp, #80]
	str	x26, [sp]
L2357e0:
	mov	x22, #0
	ldr	x8, [x9, #2928]
	str	x8, [sp, #136]
	ldr	x8, [x10, #2936]
	str	x8, [sp, #128]
	ldr	x9, [x11, #3008]
	ldr	x8, [x12, #1544]
	stp	x8, x9, [sp, #104]
	ldr	x8, [x13, #2984]
	str	x8, [sp, #72]
	ldr	x24, [x14, #1536]
	ldr	x9, [x15, #3136]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
	ldr	x8, [x16, #184]
	stp	x9, x8, [sp, #48]
L235820:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L235838
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L235838:
	ldr	x8, [sp, #216]
	ldr	x28, [x8, x22, lsl #3]
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L235b04
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L235b04
	adrp	x8, #2043904
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L235b04
	mov	x0, x28
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #104]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v15.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v9.16b, v11.16b
	mov	v10.16b, v12.16b
	mov	v12.16b, v3.16b
	str	d0, [sp, #120]
	bl	imp_CGRectGetMinY
	mov	v11.16b, v8.16b
	mov	v8.16b, v0.16b
	mov	v0.16b, v14.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	fcmp	d8, d0
	b.lt	L235abc
	ldr	d0, [sp, #120]
	mov	v1.16b, v15.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	mov	v0.16b, v14.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	fmov	d1, #16.00000000
	fadd	d0, d0, d1
	ldr	d1, [sp, #64]
	fcmp	d13, d1
	fmov	d1, #8.00000000
	fccmp	d13, d1, #8, ls
	fmov	d1, #1.00000000
	fccmp	d12, d1, #8, ge
	fmov	d1, #4.50000000
	fccmp	d12, d1, #2, ge
	fccmp	d8, d0, #2, ls
	b.hi	L235abc
	mov	x0, x28
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L235978
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	d8, [sp, #40]
	b	L2359b8
L235978:
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	str	x0, [sp, #120]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	d8, [sp, #40]
	cbz	x26, L2359c8
L2359b8:
	mov	x0, x26
	bl	imp_CGColorGetAlpha
	fcmp	d0, d8
	b.gt	L235bdc
L2359c8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x28
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x0, x25
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L235aa8
	ldr	x8, [sp, #160]
	ldr	x20, [x8]
L235a2c:
	mov	x19, #0
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L235a38:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L235a50
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L235a50:
	ldr	x8, [sp, #152]
	ldr	x26, [x8, x19, lsl #3]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L235a80
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	fcmp	d0, d8
	b.gt	L235bb4
L235a80:
	add	x19, x19, #1
	cmp	x27, x19
	b.ne	L235a38
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x0, x25
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L235a2c
L235aa8:
	mov	x0, x25
	bl	imp_objc_release
	ldp	x20, x19, [sp, #24]
	ldp	x25, x27, [sp, #8]
	ldr	x26, [sp]
L235abc:
	mov	x0, x28
	mov	v0.16b, v14.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	mov	x1, x20
	ldr	w2, [sp, #100]
	bl	sub_235688
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbnz	x0, L235bd0
	mov	v8.16b, v11.16b
	mov	v11.16b, v9.16b
	mov	v12.16b, v10.16b
	mov	x0, x28
	bl	imp_objc_release
	ldr	d10, [sp, #80]
L235b04:
	add	x22, x22, #1
	cmp	x22, x23
	b.ne	L235820
	add	x2, sp, #208
	add	x3, sp, #400
	mov	x0, x27
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2019328
	adrp	x10, #2019328
	adrp	x11, #2019328
	adrp	x12, #2023424
	adrp	x13, #2019328
	adrp	x14, #2023424
	adrp	x15, #2019328
	adrp	x16, #2023424
	cbnz	x0, L2357e0
L235b4c:
	mov	x0, x27
	bl	imp_objc_release
L235b54:
	mov	x28, #0
L235b58:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1667072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L235bec
	mov	x0, x28
	add	sp, sp, #544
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
	b	imp_objc_autoreleaseReturnValue
L235bb4:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x25
	bl	imp_objc_release
	ldp	x20, x19, [sp, #24]
	ldr	x27, [sp, #16]
L235bd0:
	mov	x0, x27
	bl	imp_objc_release
	b	L235b58
L235bdc:
	mov	x0, x28
	bl	imp_objc_retain
	mov	x28, x0
	b	L235bd0
L235bec:
	bl	imp___stack_chk_fail

// @function 235bf0   
sub_235bf0:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	d0, [x0, #40]
	add	x8, sp, #48
	fmov	d1, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2019328
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 235c48   
sub_235c48:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4276224
	ldr	x8, [x8, #504]
	cmn	x8, #1
	b.ne	L235cd0
L235c68:
	adrp	x19, #4276224
	add	x19, x19, #408
	mov	x0, x19
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4276224
	ldr	x0, [x8, #416]
	adrp	x8, #2019328
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #1667072
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_os_unfair_lock_unlock
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
L235cd0:
	adrp	x0, #4276224
	add	x0, x0, #504
	adrp	x1, #1757184
	add	x1, x1, #3232
	bl	imp_dispatch_once
	b	L235c68

// @function 235ce8   
sub_235ce8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x21, #4276224
	add	x21, x21, #408
	mov	x0, x21
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4276224
	ldr	x0, [x8, #424]
	adrp	x8, #2019328
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_os_unfair_lock_unlock
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 235d54   
sub_235d54:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L235d7c
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L235d7c:
	adrp	x0, #1474560
	add	x0, x0, #3237
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2023424
	ldr	x20, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #416
	nop
	adrp	x3, #4276224
	add	x3, x3, #432
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2019328
	ldr	x1, [x8, #3072]  // sel setTextColor:
	adr	x2, #448
	nop
	adrp	x3, #4276224
	add	x3, x3, #440
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2019328
	ldr	x1, [x8, #3192]  // sel setText:
	adr	x2, #1064
	nop
	adrp	x3, #4276224
	add	x3, x3, #448
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2027520
	ldr	x21, [x8, #3328]  // sel setAttributedText:
	adr	x2, #1224
	nop
	adrp	x3, #4276224
	add	x3, x3, #456
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1474560
	add	x0, x0, #3281
	bl	imp_objc_getClass
	mov	x19, x0
	adr	x2, #1340
	nop
	adrp	x3, #4276224
	add	x3, x3, #464
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adr	x2, #1380
	nop
	adrp	x3, #4276224
	add	x3, x3, #472
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #1482752
	add	x0, x0, #299
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x19, x0
	adrp	x8, #2043904
	ldr	x1, [x8, #1816]  // sel enableCommentRepost
	adr	x2, #1484
	nop
	adrp	x3, #4276224
	add	x3, x3, #480
	bl	imp_MSHookMessageEx
	adrp	x8, #2043904
	ldr	x1, [x8, #1824]  // sel commentRepostEnabledAnyMode
	adr	x2, #1596
	nop
	adrp	x3, #4276224
	add	x3, x3, #488
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1519616
	add	x0, x0, #897
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #2043904
	ldr	x1, [x8, #1832]  // sel getExperimentValueForKey:withExposure:
	adr	x2, #1688
	nop
	adrp	x3, #4276224
	add	x3, x3, #496
	bl	imp_MSHookMessageEx
	adrp	x8, #2043904
	ldr	x0, [x8, #2616]
	adrp	x8, #2019328
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1667072
	ldr	x8, [x8, #392]
	ldr	x2, [x8]
	adrp	x8, #2019328
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #1757184
	add	x5, x5, #3168
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 235f34   
sub_235f34:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4276224
	ldr	x8, [x8, #432]
	blr	x8
	mov	x0, x19
	bl	sub_2371d4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 235f74   
sub_235f74:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4276224
	ldr	x8, [x8, #440]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x20, #2068480
	add	x20, x20, #584
	ldr	x28, [x20]
	mov	x0, x20
	blr	x28
	ldrb	w8, [x0]
	tbnz	w8, #0, L2361cc
	adrp	x23, #2068480
	ldr	x1, [x23, #88]
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L2361cc
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x1, [x23, #88]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	blr	x28
	ldrb	w8, [x0]
	tbnz	w8, #0, L2361bc
	adrp	x8, #2015232
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L2361bc
	adrp	x8, #2015232
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x22
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #2536]  // sel rangeValue
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x25, x1
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2019328
	ldr	x1, [x8, #1656]  // sel attributedText
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	add	x8, x26, x25
	cmp	x8, x0
	b.hi	L2361b4
	adrp	x8, #1662976
	ldr	x8, [x8, #216]
	ldr	x2, [x8]
	adrp	x8, #2027520
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x0, x23
	str	x2, [sp]
	mov	x3, x26
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	mov	x0, x22
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	cmp	x8, x27
	b.eq	L2361ac
	adrp	x8, #2019328
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	mov	x0, x27
	ldr	x2, [sp]
	mov	x3, x24
	mov	x4, x26
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	blr	x28
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #2023424
	ldr	x1, [x8, #3328]  // sel setAttributedText:
	mov	x0, x21
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	blr	x28
	strb	wzr, [x0]
	mov	x0, x27
	bl	imp_objc_release
L2361ac:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L2361b4:
	mov	x0, x23
	bl	imp_objc_release
L2361bc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2361cc:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L2361cc

// @function 2361fc   
sub_2361fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x8, [x8, #448]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x0, #2064384
	add	x0, x0, #584
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, L23629c
	adrp	x8, #2019328
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L23629c
	mov	x21, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #2
	b.lo	L23629c
	mov	x0, x20
	bl	sub_2371d4
L23629c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23629c

// @function 2362bc   
sub_2362bc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x8, [x8, #456]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x0, #2064384
	add	x0, x0, #584
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, L23633c
	adrp	x8, #2019328
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L23633c
	mov	x0, x20
	bl	sub_2371d4
L23633c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23633c

// @function 23635c   
sub_23635c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x8, [x8, #464]
	blr	x8
	mov	x0, x19
	bl	sub_2371d4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 23639c   
sub_23639c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x8, [x8, #472]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blr	x8
	adrp	x0, #2064384
	add	x0, x0, #584
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, L23641c
	adrp	x8, #2019328
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L23641c
	mov	x0, x20
	bl	sub_2371d4
L23641c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23641c

// @function 23643c   
sub_23643c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2039808
	ldr	x0, [x8, #2568]
	adrp	x8, #2015232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1757184  // str "comments.repost"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	tbz	w0, #0, L236494
	mov	w19, #1
	b	L2364ac
L236494:
	adrp	x8, #4272128
	ldr	x8, [x8, #480]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L2364ac:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 2364c8   
sub_2364c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2039808
	ldr	x0, [x8, #2568]
	adrp	x8, #2015232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1757184  // str "comments.repost"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	tbz	w0, #0, L236520
	mov	w19, #1
	b	L236538
L236520:
	adrp	x8, #4272128
	ldr	x8, [x8, #488]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L236538:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 236554   
sub_236554:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4272128
	ldr	x8, [x8, #496]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2039808
	ldr	x0, [x8, #2632]
	adrp	x8, #2015232
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2015232
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L2366c0
	adrp	x0, #4272128
	add	x0, x0, #408
	bl	imp_os_unfair_lock_lock
	adrp	x25, #4272128
	ldr	x8, [x25, #416]
	cbnz	x8, L236630
	adrp	x8, #2039808
	ldr	x0, [x8, #2912]
	adrp	x8, #2019328
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x25, #416]
	str	x0, [x25, #416]
	mov	x0, x8
	bl	imp_objc_release
L236630:
	adrp	x26, #4272128
	ldr	x8, [x26, #424]
	cbnz	x8, L236668
	adrp	x8, #2039808
	ldr	x0, [x8, #3096]
	adrp	x8, #2019328
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x26, #424]
	str	x0, [x26, #424]
	mov	x0, x8
	bl	imp_objc_release
L236668:
	ldr	x0, [x25, #416]
	adrp	x8, #2015232
	ldr	x23, [x8, #3520]  // sel count
	mov	x1, x23
	bl	imp_objc_msgSend
	lsr	x8, x0, #6
	cmp	x8, #125
	b.lo	L2366b0
	ldr	x0, [x25, #416]
	adrp	x8, #2019328
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L2367bc
L2366b0:
	cbz	x20, L236760
	mov	w27, #0
	mov	x24, x20
	b	L236784
L2366c0:
	adrp	x8, #2015232
	ldr	x23, [x8, #3512]  // sel isEqualToString:
L2366c8:
	adrp	x2, #1904640  // str "studio_selfie_fill_light_config"
	add	x2, x2, #3776
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x28, #2039808
	adrp	x8, #2015232
	adrp	x27, #2015232
	tbz	w0, #0, L236758
	ldr	x0, [x28, #2568]
	ldr	x24, [x8, #2720]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [x27, #2800]
	adrp	x2, #1765376  // str "camera.colorFlash"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x25, L236744
	adrp	x8, #2019328
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L236a10
L236744:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x21, #1904640  // str "{\"support_selfie_light_adjust\":true,\"selfie_fill_light_persist_memory\":true,\"selfie_fill_light_tab_memory\":true,\"selfie_fill_light_shutter_ring_shadow_order_fix"
	add	x21, x21, #3808
	b	L236b20
L236758:
	ldr	x24, [x8, #2720]
	b	L236a18
L236760:
	adrp	x8, #2039808
	ldr	x0, [x8, #3320]
	adrp	x8, #2019328
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w27, #1
L236784:
	ldr	x0, [x25, #416]
	adrp	x8, #2019328
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x24
	mov	x3, x19
	bl	imp_objc_msgSend
	cbz	w27, L2367a8
	mov	x0, x24
	bl	imp_objc_release
L2367a8:
	ldr	x0, [x26, #424]
	adrp	x8, #2015232
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
L2367bc:
	adrp	x0, #4272128
	add	x0, x0, #408
	bl	imp_os_unfair_lock_unlock
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x27, #4272128
	ldr	x0, [x27, #520]
	adrp	x28, #4272128
	cbz	x0, L236800
	ldr	d0, [x28, #528]
	fsub	d0, d8, d0
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.le	L23689c
L236800:
	adrp	x8, #2039808
	ldr	x0, [x8, #2568]
	adrp	x8, #2015232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1855488  // str "flags.overrides"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2039808
	ldr	x0, [x8, #2584]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #1662976
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x1, x24, x8, ne
	adrp	x26, #4272128
	add	x26, x26, #520
	mov	x0, x26
	bl	imp_objc_storeStrong
	str	d8, [x28, #528]
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26]
L23689c:
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L2368cc
	ldr	x0, [x27, #520]
	adrp	x8, #2019328
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L2368d0
L2368cc:
	mov	x24, #0
L2368d0:
	mov	x0, x25
	bl	imp_objc_release
	cbz	x24, L2368e4
	mov	x0, x24
	b	L236b10
L2368e4:
	adrp	x8, #2015232
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1904640  // str "enable_self_repost"
	add	x2, x2, #3712
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L236994
	adrp	x8, #2039808
	ldr	x0, [x8, #2568]
	adrp	x8, #2015232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1896448  // str "repost.own"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	x25, L236964
	adrp	x8, #2019328
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L236bb4
L236964:
	adrp	x8, #2039808
	ldr	x0, [x8, #2576]
	adrp	x8, #2015232
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	b	L236b18
L236994:
	adrp	x2, #1904640  // str "profile_left_align"
	add	x2, x2, #3744
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2366c8
	adrp	x8, #2039808
	ldr	x0, [x8, #2568]
	adrp	x8, #2015232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1757184  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w26, L2366c8
	adrp	x8, #2039808
	ldr	x0, [x8, #2576]
	adrp	x8, #2015232
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L236bac
L236a10:
	mov	x0, x25
	bl	imp_objc_release
L236a18:
	ldr	x0, [x28, #2568]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [x27, #2800]
	adrp	x2, #1757184  // str "comments.repost"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2039808
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L236b0c
	cbz	x24, L236a90
	adrp	x8, #2019328
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L236b0c
L236a90:
	adrp	x2, #1904640  // str "tt_comment_repost"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L236ad8
	adrp	x2, #1904640  // str "tt_comment_repost_interaction"
	add	x2, x2, #3872
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L236ad8
	adrp	x2, #1904640  // str "tt_audio_comment_repost"
	add	x2, x2, #3904
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L236bc0
L236ad8:
	adrp	x8, #2015232
	ldr	x21, [x8, #2824]  // sel integerValue
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L236b58
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L236b58
L236b0c:
	mov	x0, x20
L236b10:
	bl	imp_objc_retain
L236b14:
	mov	x21, x0
L236b18:
	mov	x0, x24
	bl	imp_objc_release
L236b20:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue
L236b58:
	adrp	x8, #4272128
	ldr	w9, [x8, #512]
	add	w10, w9, #1
	str	w10, [x8, #512]
	cmp	w9, #5
	b.gt	L236b90
	adrp	x8, #2039808
	ldr	x0, [x8, #2560]
	adrp	x8, #2015232
	ldr	x1, [x8, #2712]  // sel log:
	stp	x19, x20, [sp]
	adrp	x2, #1904640  // str "repost ab: %@ asked (TikTok: %@) \u2192 1"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
L236b90:
	adrp	x8, #2039808
	ldr	x0, [x8, #2576]
	adrp	x8, #2015232
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
L236bac:
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L236b14
L236bb4:
	mov	x0, x25
	bl	imp_objc_release
	b	L2366c8
L236bc0:
	mov	x0, x24
	bl	imp_objc_release
L236bc8:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	b	L236b20
	b	L236be8
	b	L236be8
	b	L236be8
	b	L236be8
L236be8:
	cmp	w1, #1
	b.ne	L236bfc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L236bc8
L236bfc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 236c04   
sub_236c04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	w0, #17
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #1753088
	add	x1, x1, #3200
	bl	imp_dispatch_async
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 236c44   
sub_236c44:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #1662976
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #4272128
	ldr	x8, [x8, #504]
	cmn	x8, #1
	b.ne	L236e80
L236c84:
	adrp	x0, #4272128
	add	x0, x0, #408
	bl	imp_os_unfair_lock_lock
	adrp	x8, #2039808
	ldr	x0, [x8, #2912]
	adrp	x8, #2019328
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #4272128
	ldr	x0, [x8, #416]
	bl	imp_objc_retain
	adrp	x8, #2015232
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x0, [sp, #24]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L236df8
	mov	x22, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
L236cf8:
	mov	x20, #0
	adrp	x8, #2019328
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x24, [x8, #3832]
	adrp	x8, #2039808
	ldr	x25, [x8, #1872]  // sel propertyList:isValidForFormat:
	adrp	x8, #2019328
	ldr	x26, [x8, #656]  // sel setObject:forKeyedSubscript:
L236d1c:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L236d34
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L236d34:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x20, lsl #3]
	adrp	x8, #4272128
	ldr	x0, [x8, #416]
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2039808
	ldr	x0, [x8, #3320]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x28, x21
	b.ne	L236d94
	mov	x0, x28
	bl	imp_objc_release
	adrp	x28, #1757184  // str ""
	add	x28, x28, #2368
L236d94:
	adrp	x8, #2039808
	ldr	x0, [x8, #3912]
	mov	x1, x25
	mov	x2, x28
	mov	w3, #200
	bl	imp_objc_msgSend
	cbz	w0, L236dc4
	ldr	x0, [sp, #16]
	mov	x1, x26
	mov	x2, x28
	mov	x3, x27
	bl	imp_objc_msgSend
L236dc4:
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x22
	b.lo	L236d1c
	add	x2, sp, #32
	add	x3, sp, #96
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L236cf8
L236df8:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x0, #4272128
	add	x0, x0, #408
	bl	imp_os_unfair_lock_unlock
	bl	sub_23714c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #3848]  // sel writeToFile:atomically:
	ldr	x19, [sp, #16]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1662976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L236e98
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L236e80:
	adrp	x0, #4272128
	add	x0, x0, #504
	adrp	x1, #1753088
	add	x1, x1, #3232
	bl	imp_dispatch_once
	b	L236c84
L236e98:
	bl	imp___stack_chk_fail

// @function 236e9c   
sub_236e9c:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #1662976
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x21, #2039808
	ldr	x19, [x21, #2584]
	bl	sub_23714c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2031616
	ldr	x1, [x8, #368]  // sel dictionaryWithContentsOfFile:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #4272128
	add	x0, x0, #408
	bl	imp_os_unfair_lock_lock
	adrp	x8, #4272128
	ldr	x8, [x8, #416]
	cbnz	x8, L236f54
	adrp	x8, #2039808
	ldr	x0, [x8, #2912]
	adrp	x8, #2019328
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4272128
	ldr	x8, [x9, #416]
	str	x0, [x9, #416]
	mov	x0, x8
	bl	imp_objc_release
L236f54:
	adrp	x19, #4272128
	ldr	x8, [x19, #424]
	cbnz	x8, L236f8c
	adrp	x8, #2039808
	ldr	x0, [x8, #3096]
	adrp	x8, #2019328
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #424]
	str	x0, [x19, #424]
	mov	x0, x8
	bl	imp_objc_release
L236f8c:
	ldr	x0, [x21, #2584]
	adrp	x8, #2015232
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2015232
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L2370fc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	str	x22, [sp, #8]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L2370f0
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
	adrp	x19, #2035712
L237008:
	mov	x26, #0
	adrp	x8, #2015232
	ldr	x25, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x8, [x8, #656]
	str	x8, [sp, #24]
L237020:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L237038
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L237038:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x26, lsl #3]
	ldr	x0, [x19, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L2370c4
	adrp	x8, #4268032
	ldr	x0, [x8, #416]
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	cbnz	x28, L2370c4
	mov	x0, x22
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4268032
	ldr	x0, [x8, #416]
	ldr	x1, [sp, #24]
	mov	x2, x28
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
L2370c4:
	add	x26, x26, #1
	cmp	x26, x24
	b.lo	L237020
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L237008
L2370f0:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #8]
L2370fc:
	adrp	x0, #4268032
	add	x0, x0, #408
	bl	imp_os_unfair_lock_unlock
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1658880
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L237148
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L237148:
	bl	imp___stack_chk_fail

// @function 23714c   
sub_23714c:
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
	adrp	x8, #2011136
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #1900544  // str "skytok-flags.plist"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 2371d4   
sub_2371d4:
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
	sub	sp, sp, #832
	adrp	x8, #1658880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #2060288
	add	x20, x20, #584
	ldr	x27, [x20]
	mov	x0, x20
	blr	x27
	ldrb	w8, [x0]
	tbnz	w8, #0, L2383d0
	adrp	x8, #2015232
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L2383d0
	mov	x21, x0
	adrp	x8, #2035712
	ldr	x0, [x8, #2568]
	adrp	x8, #2011136
	ldr	x28, [x8, #2720]  // sel shared
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1753088  // str "feature.badges"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L2383d0
	mov	x0, x19
	bl	sub_2384c0
	cbz	w0, L2383d0
	mov	x0, x19
	bl	sub_2386c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2011136
	ldr	x25, [x8, #2944]  // sel length
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L2383c8
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x0, #200
	b.hi	L2383c8
	adrp	x8, #2060288
	ldr	x1, [x8, #80]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L2383c8
	adrp	x8, #2015232
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1761280  // str "attributedText"
	add	x2, x2, #1248
	mov	x0, x19
	str	x1, [sp, #152]
	str	x27, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L237358:
	adrp	x8, #2035712
	ldr	x0, [x8, #3120]
	adrp	x8, #2011136
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	str	x1, [sp, #176]
	bl	imp_objc_msgSend
	str	x24, [sp, #216]
	str	x25, [sp, #232]
	cbz	w0, L237590
	str	x23, [sp, #224]
	adrp	x8, #2015232
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2035712
	ldr	x0, [x8, #2784]
	adrp	x8, #2011136
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #184]
	ldr	x24, [x8]
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #760]
	str	x8, [sp, #432]
	nop
	ldr	d0, #168696
	str	d0, [sp, #440]
	adr	x8, #5784
	nop
	adrp	x9, #1748992
	add	x9, x9, #3296
	stp	x8, x9, [sp, #448]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #464]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #472]
	adrp	x8, #2027520
	ldr	x1, [x8, #160]  // sel enumerateAttribute:inRange:options:usingBlock:
	add	x6, sp, #432
	mov	x0, x22
	mov	x2, x24
	mov	x3, #0
	mov	x4, x25
	mov	w5, #2
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2011136
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	add	x3, sp, #688
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L237518
	mov	x23, x0
	ldr	x8, [sp, #384]
	ldr	x27, [x8]
L23749c:
	mov	x20, #0
	adrp	x8, #2027520
	ldr	x21, [x8, #2536]  // sel rangeValue
	nop
	ldr	x26, [x8, #3168]
L2374b0:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L2374c8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L2374c8:
	ldr	x8, [sp, #376]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x3, x1
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	add	x20, x20, #1
	cmp	x20, x23
	b.lo	L2374b0
	add	x2, sp, #368
	add	x3, sp, #688
	mov	x0, x25
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L23749c
L237518:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x21, [sp, #472]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #464]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbz	x26, L2375a4
	adrp	x8, #2015232
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	str	wzr, [sp, #160]
	str	x26, [sp, #144]
	adrp	x20, #2060288
	add	x20, x20, #584
	ldr	x27, [sp, #200]
	b	L2375c0
L237590:
	str	xzr, [sp, #144]
	mov	x26, #0
	mov	w8, #1
	str	w8, [sp, #160]
	b	L2375c4
L2375a4:
	str	xzr, [sp, #144]
	mov	w8, #1
	str	w8, [sp, #160]
	adrp	x20, #2060288
	add	x20, x20, #584
	ldr	x27, [sp, #200]
	ldr	x23, [sp, #224]
L2375c0:
	ldr	x24, [sp, #216]
L2375c4:
	adrp	x8, #2035712
	ldr	x0, [x8, #2928]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x25, [x8, #2728]  // sel uidForDisplayName:
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	str	x22, [sp, #240]
	cbz	x22, L237620
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	b	L237624
L237620:
	mov	x21, #0
L237624:
	adrp	x8, #2011136
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #1814528  // str " "
	add	x2, x2, #1280
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2011136
	ldr	x1, [x8, #3520]  // sel count
	str	x0, [sp, #248]
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x8, #6
	mov	w9, #6
	csel	x22, x8, x9, lo
	cbz	x22, L237744
	ldr	x8, [sp, #240]
	cbnz	x8, L237744
	str	x21, [sp, #208]
	str	x26, [sp, #192]
	str	x23, [sp, #224]
	adrp	x8, #2015232
	ldr	x26, [x8, #872]  // sel subarrayWithRange:
	adrp	x8, #2011136
	ldr	x24, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x23, #1814528  // str " "
	add	x23, x23, #1280
L237698:
	ldr	x0, [sp, #248]
	mov	x1, x26
	mov	x2, #0
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2035712
	ldr	x0, [x8, #2928]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x8, x0
	mov	x0, x27
	mov	x27, x8
	bl	imp_objc_release
	cbnz	x27, L237750
	mov	x0, x21
	bl	imp_objc_release
	subs	x22, x22, #1
	b.eq	L237730
	cbz	x27, L237698
L237730:
	mov	x20, #0
	ldp	x24, x23, [sp, #216]
	ldr	x26, [sp, #192]
	ldr	x21, [sp, #208]
	b	L2383a0
L237744:
	ldr	x8, [sp, #240]
	cbnz	x8, L237764
	b	L23839c
L237750:
	str	x27, [sp, #240]
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldp	x26, x27, [sp, #192]
	ldp	x24, x23, [sp, #216]
L237764:
	mov	x0, x19
	bl	sub_2384c0
	ldr	x25, [sp, #232]
	cbz	w0, L23839c
	str	x26, [sp, #192]
	adrp	x8, #2035712
	ldr	x0, [x8, #2928]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x21, [sp, #208]
	mov	x21, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #408]  // sel styleForUID:
	ldr	x2, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	ldr	x21, [sp, #208]
	bl	imp_objc_release
	cbz	x24, L23838c
	adrp	x8, #2023424
	ldr	x28, [x8, #488]  // sel hasNickColor
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #2023424
	tbnz	w0, #0, L237814
	ldr	x1, [x8, #496]
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	ldr	x21, [sp, #208]
	bl	imp_objc_release
	cbz	x22, L23838c
L237814:
	str	x24, [sp, #80]
	ldr	w8, [sp, #160]
	str	x23, [sp, #224]
	tbz	w8, #0, L237844
	adrp	x8, #2039808
	ldr	x0, [x8, #1056]
	bl	imp_objc_alloc
	adrp	x8, #2035712
	ldr	x1, [x8, #1840]  // sel initWithString:
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L23784c
L237844:
	ldr	x0, [sp, #144]
	bl	imp_objc_retain
L23784c:
	str	x0, [sp, #32]
	adrp	x8, #1658880
	ldr	x8, [x8, #208]
	ldr	x24, [x8]
	adrp	x8, #2023424
	ldr	x1, [x8, #2464]  // sel attribute:atIndex:effectiveRange:
	mov	x2, x24
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x23, #2035712
	ldr	x0, [x23, #3112]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2378d4
	adrp	x2, #1900544  // str "font"
	add	x2, x2, #3648
	mov	x0, x19
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x26, x22
L2378d0:
	ldr	x21, [sp, #208]
L2378d4:
	ldr	x0, [x23, #3112]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	tbz	w0, #0, L2378fc
	str	x26, [sp, #160]
	b	L237938
L2378fc:
	ldr	x0, [x23, #3112]
	adrp	x8, #1658880
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2015232
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	str	x21, [sp, #160]
	ldr	x21, [sp, #208]
L237938:
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	ldr	x26, [sp, #80]
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L237bd8
	str	x24, [sp, #672]
	ldr	x22, [sp, #160]
	str	x22, [sp, #680]
	adrp	x8, #2035712
	ldr	x0, [x8, #2584]
	adrp	x8, #2011136
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #680
	add	x3, sp, #672
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x21
	mov	x21, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	mov	x0, x2
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	frintp	d10, d8
	nop
	ldr	d0, #167240
	fadd	d8, d10, d0
	adrp	x8, #2019328
	ldr	x1, [x8, #480]  // sel lineHeight
	str	x22, [sp, #160]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	adrp	x8, #2011136
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	fcmp	d9, d3
	fcsel	d0, d3, d9, mi
	frintp	d9, d0
	adrp	x8, #2023424
	ldr	x22, [x8, #440]  // sel nickHex
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2023424
	ldr	x21, [x8, #432]  // sel nickGradient
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x27, #2023424
	ldr	x8, [x27, #456]  // sel nickHex2
	cmp	w0, #0
	csel	x1, x8, x22, ne
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x0, x23
	bl	sub_238808
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L237be0
	mov	x24, x0
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L237b7c
	adrp	x8, #2035712
	ldr	x0, [x8, #2936]
	adrp	x8, #2015232
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2015232
	ldr	x1, [x8, #696]  // sel size
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	ldr	x23, [sp, #80]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x1, [x27, #456]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2035712
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2015232
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #760]
	str	x8, [sp, #320]
	nop
	ldr	d0, #166872
	str	d0, [sp, #328]
	adr	x8, #3580
	nop
	adrp	x9, #1748992
	add	x9, x9, #3264
	stp	x8, x9, [sp, #336]
	str	w21, [sp, #360]
	str	w22, [sp, #364]
	str	d10, [sp, #352]
	adrp	x8, #2015232
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #320
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x24, x21
	cbz	x21, L237be0
L237b7c:
	adrp	x8, #2035712
	ldr	x0, [x8, #2696]
	adrp	x8, #2027520
	ldr	x1, [x8, #2712]  // sel colorWithPatternImage:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #216]
	ldr	x2, [x8]
	adrp	x8, #2023424
	ldr	x1, [x8, #3184]  // sel addAttribute:value:range:
	ldp	x5, x26, [sp, #24]
	mov	x0, x26
	str	x3, [sp, #16]
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x27, [sp, #200]
	b	L237bec
L237bd8:
	str	xzr, [sp, #16]
	b	L237be8
L237be0:
	str	xzr, [sp, #16]
	ldr	x27, [sp, #200]
L237be8:
	ldr	x26, [sp, #32]
L237bec:
	adrp	x8, #2023424
	ldr	x22, [x8, #496]  // sel badges
	ldr	x23, [sp, #80]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cbz	x0, L23824c
	adrp	x8, #2035712
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w21, L238254
	adrp	x8, #2039808
	ldr	x0, [x8, #1056]
	adrp	x8, #2011136
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	str	x0, [sp, #144]
	adrp	x8, #2019328
	ldr	x1, [x8, #480]  // sel lineHeight
	ldr	x0, [sp, #160]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2011136
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	add	x3, sp, #544
	str	x0, [sp, #40]
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L238224
	str	xzr, [sp, #8]
	nop
	ldr	d0, #166528
	add	x8, sp, #480
	add	x24, x8, #32
	fmul	d0, d8, d0
	frinta	d8, d0
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	str	x8, [sp, #176]
	nop
	ldr	d9, #166404
	nop
	ldr	d10, #166244
	nop
	ldr	d11, #166436
	nop
	ldr	d12, #166204
	str	x24, [sp, #152]
L237d0c:
	mov	x27, #0
	adrp	x8, #2015232
	ldr	x28, [x8, #2712]  // sel imageURL
	ldr	x8, [sp, #8]
	adrp	x9, #2015232
	ldr	x10, [x9, #704]  // sel preferredFormat
	nop
	ldr	x9, [x9, #720]
	stp	x9, x10, [sp, #64]
	adrp	x9, #2015232
	ldr	x10, [x9, #728]  // sel initWithSize:format:
	nop
	ldr	x9, [x9, #744]
	stp	x9, x10, [sp, #48]
	adrp	x9, #2011136
	ldr	x10, [x9, #3536]  // sel setImage:
	adrp	x9, #2023424
	ldr	x9, [x9, #3208]  // sel descender
	stp	x9, x10, [sp, #128]
	adrp	x9, #2019328
	ldr	x10, [x9, #1168]  // sel setBounds:
	adrp	x9, #2035712
	ldr	x9, [x9, #1840]  // sel initWithString:
	stp	x9, x10, [sp, #112]
	cmp	x0, #1
	csinc	x10, x0, xzr, hi
	adrp	x9, #2035712
	ldr	x11, [x9, #1848]  // sel appendAttributedString:
	mov	w9, #4
	subs	x9, x9, x8
	str	x10, [sp, #168]
	add	x8, x8, x10
	str	x8, [sp, #8]
	csel	x8, xzr, x9, lo
	str	x8, [sp, #184]
	adrp	x8, #2035712
	ldr	x8, [x8, #1856]  // sel attributedStringWithAttachment:
	stp	x8, x11, [sp, #96]
	mov	x26, x28
L237da8:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #176]
	cmp	x8, x9
	b.eq	L237dc4
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L237dc4:
	ldr	x8, [sp, #184]
	cmp	x8, x27
	b.eq	L238224
	ldr	x8, [sp, #264]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, L237f5c
	str	xzr, [sp, #688]
	add	x8, sp, #688
	str	x8, [sp, #696]
	str	d11, [sp, #704]
	adr	x8, #3856
	nop
	str	x8, [sp, #712]
	adr	x8, #3860
	nop
	str	x8, [sp, #720]
	str	xzr, [sp, #728]
	add	x0, sp, #520
	mov	x1, x25
	bl	imp_objc_initWeak
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #768]
	str	x8, [sp, #432]
	str	d12, [sp, #440]
	adr	x9, #3800
	nop
	adrp	x8, #1748992
	add	x8, x8, #3360
	stp	x9, x8, [sp, #448]
	add	x8, sp, #688
	str	x8, [sp, #464]
	add	x1, sp, #432
	bl	sub_13ca54
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #696]
	ldr	x8, [x8, #40]
	cbz	x8, L237f64
	adrp	x8, #2035712
	ldr	x0, [x8, #2936]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #64]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2035712
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #760]
	str	x8, [sp, #368]
	str	d9, [sp, #376]
	adr	x9, #3924
	nop
	adrp	x8, #1748992
	add	x8, x8, #3408
	stp	x9, x8, [sp, #384]
	str	d8, [sp, #408]
	add	x8, sp, #688
	str	x8, [sp, #400]
	add	x2, sp, #368
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L237fcc
L237f5c:
	mov	x24, #0
	b	L237fe8
L237f64:
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1658880
	ldr	x8, [x8, #768]
	str	x8, [sp, #480]
	str	d12, [sp, #488]
	adr	x9, #3616
	nop
	adrp	x8, #1728512
	add	x8, x8, #1488
	stp	x9, x8, [sp, #496]
	add	x1, sp, #520
	mov	x0, x24
	bl	imp_objc_copyWeak
	add	x1, sp, #480
	mov	x0, x21
	bl	sub_13ca54
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x24, #0
L237fcc:
	add	x0, sp, #520
	bl	imp_objc_destroyWeak
	add	x0, sp, #688
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #728]
	bl	imp_objc_release
L237fe8:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L238004
	mov	x22, x24
	b	L238124
L238004:
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	mov	v0.16b, v8.16b
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L238100
	adrp	x8, #2031616
	ldr	x0, [x8, #2936]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #64]
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #1654784
	ldr	x8, [x8, #760]
	str	x8, [sp, #688]
	str	d9, [sp, #696]
	adr	x8, #3776
	nop
	str	x8, [sp, #704]
	adrp	x8, #1744896
	add	x8, x8, #3440
	str	x8, [sp, #712]
	str	d8, [sp, #736]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #720]
	str	d8, [sp, #744]
	str	d8, [sp, #752]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #728]
	add	x2, sp, #688
	mov	x0, x21
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #728]
	bl	imp_objc_release
	ldr	x0, [sp, #720]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L238104
L238100:
	mov	x22, #0
L238104:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x22
	cbz	x22, L2381e8
L238124:
	adrp	x8, #2035712
	ldr	x0, [x8, #1064]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x1, [sp, #136]
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #160]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	fmul	d1, d0, d10
	fmov	d0, xzr
	mov	x0, x23
	ldr	x1, [sp, #120]
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x24, #2031616
	ldr	x0, [x24, #3120]
	bl	imp_objc_alloc
	ldr	x1, [sp, #112]
	adrp	x2, #1810432  // str " "
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x25, [sp, #144]
	mov	x0, x25
	ldr	x28, [sp, #104]
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #3120]
	ldr	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x28
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L2381e8:
	mov	x0, x22
	bl	imp_objc_release
	add	x27, x27, #1
	ldr	x8, [sp, #168]
	cmp	x8, x27
	ldr	x24, [sp, #152]
	mov	x28, x26
	b.ne	L237da8
	add	x2, sp, #256
	add	x3, sp, #544
	ldr	x0, [sp, #40]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L237d0c
L238224:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #2031616
	ldr	x1, [x8, #1864]  // sel insertAttributedString:atIndex:
	ldp	x3, x26, [sp, #24]
	mov	x0, x26
	ldr	x24, [sp, #144]
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x27, [sp, #200]
L23824c:
	mov	x0, x24
	bl	imp_objc_release
L238254:
	mov	x0, x20
	blr	x27
	mov	w8, #1
	strb	w8, [x0]
	adrp	x8, #2015232
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #1757184  // str "attributedText"
	add	x3, x3, #1248
	mov	x0, x19
	mov	x2, x26
	bl	imp_objc_msgSend
L238280:
	adrp	x8, #2056192
	ldr	x21, [x8, #80]
	mov	x0, x19
	bl	sub_2386c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2056192
	ldr	x22, [x8, #88]
	ldr	x24, [sp, #16]
	cbz	x24, L238348
	adrp	x8, #2031616
	ldr	x0, [x8, #3360]
	adrp	x8, #2023424
	ldr	x1, [x8, #2464]  // sel valueWithRange:
	mov	x2, #0
	ldr	x3, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #528]
	str	x24, [sp, #536]
	adrp	x8, #2031616
	ldr	x0, [x8, #2592]
	adrp	x8, #2007040
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #528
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
	mov	x0, x21
	bl	imp_objc_release
	b	L23835c
L238348:
	mov	x0, x19
	mov	x1, x22
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L23835c:
	ldr	x23, [sp, #224]
	ldr	x21, [sp, #208]
	mov	x0, x20
	blr	x27
	strb	wzr, [x0]
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x24, [sp, #80]
L23838c:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [sp, #216]
	ldr	x26, [sp, #192]
L23839c:
	ldr	x20, [sp, #240]
L2383a0:
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L2383c8:
	mov	x0, x23
	bl	imp_objc_release
L2383d0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #1654784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23841c
	add	sp, sp, #832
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
L23841c:
	bl	imp___stack_chk_fail
	mov	x22, x0
	cmp	w1, #1
	b.ne	L2384b4
	mov	x0, x22
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x27, [sp, #200]
	b	L2378d0
	mov	x22, x0
	cmp	w1, #1
	b.ne	L2384b4
	mov	x0, x22
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x27, [sp, #200]
	ldr	x26, [sp, #32]
	b	L238280
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L2384a0
	mov	x22, x0
	cmp	w1, #1
	b.ne	L2384b4
	mov	x0, x22
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x24, #0
	ldr	x27, [sp, #200]
	b	L237358
	b	L23849c
L23849c:
	mov	x22, x0
L2384a0:
	add	x0, sp, #520
	bl	imp_objc_destroyWeak
	add	x0, sp, #688
	mov	w1, #8
	bl	imp__Block_object_dispose
L2384b4:
	mov	x0, x22
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 2384c0   
sub_2384c0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #2056192
	ldr	x1, [x22, #96]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L238518
	adrp	x8, #2011136
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	b	L238690
L238518:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	cbz	x0, L238624
	mov	w24, #0
	adrp	x8, #2007040
	ldr	x22, [x8, #2928]  // sel class
	adrp	x8, #2011136
	ldr	x23, [x8, #616]  // sel containsString:
	nop
	ldr	x27, [x8, #1408]
	mov	x28, x26
L238548:
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	adrp	x2, #1818624  // str "Notice"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	tbnz	w0, #0, L238604
	mov	x0, x25
	mov	x1, x23
	adrp	x2, #1896448  // str "Activity"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	tbnz	w0, #0, L238604
	mov	x0, x25
	mov	x1, x23
	adrp	x2, #1826816  // str "Viewer"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	tbnz	w0, #0, L238604
	mov	x0, x25
	mov	x1, x23
	adrp	x2, #1830912  // str "Repost"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
	tbnz	w0, #0, L238604
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	w25, #0
	cmp	w24, #6
	b.hi	L238614
	add	w24, w24, #1
	mov	x28, x21
	cbnz	x21, L238548
	b	L238614
L238604:
	mov	x0, x25
	bl	imp_objc_release
	mov	w25, #1
	mov	x21, x28
L238614:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #2056192
	b	L238628
L238624:
	mov	w25, #0
L238628:
	adrp	x8, #2011136
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L238690
	ldr	x21, [x22, #96]
	adrp	x8, #2031616
	ldr	x0, [x8, #2576]
	adrp	x8, #2007040
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
L238690:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 2386c0   
sub_2386c0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2011136
	ldr	x21, [x8, #1664]  // sel valueForKey:
	adrp	x2, #1757184  // str "attributedText"
	add	x2, x2, #1248
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L238700:
	adrp	x8, #2031616
	ldr	x0, [x8, #3120]
	adrp	x8, #2007040
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2007040
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L238750
	adrp	x8, #2011136
	ldr	x1, [x8, #384]  // sel string
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L2387a8
L238750:
	adrp	x2, #1753088  // str "text"
	add	x2, x2, #1984
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L23877c:
	adrp	x8, #2031616
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x20, xzr, ne
	bl	imp_objc_retain
L2387a8:
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L238800
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23877c
	cmp	w1, #1
	b.ne	L238800
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L238700
L238800:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 238808   
sub_238808:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	v9.16b, v0.16b
	fmov	d0, #1.00000000
	fcmp	d9, d0
	fccmp	d1, d0, #8, pl
	b.pl	L23883c
	mov	x19, #0
	b	L238900
L23883c:
	mov	x19, x1
	mov	x20, x0
	mov	v8.16b, v1.16b
	adrp	x8, #2031616
	ldr	x0, [x8, #2936]
	adrp	x8, #2011136
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2031616
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2011136
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #1654784
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #163392
	str	d0, [sp, #16]
	adr	x8, #776
	nop
	adrp	x9, #1744896
	add	x9, x9, #3328
	stp	x8, x9, [sp, #24]
	stp	w20, w19, [sp, #56]
	stp	d9, d8, [sp, #40]
	adrp	x8, #2011136
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L238900:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 23891c   
sub_23891c:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #1654784
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	ldr	w8, [x0, #40]
	dup	v0.2s, w8
	nop
	ldr	d1, #543656
	neg	v1.2s, v1.2s
	ushl	v0.2s, v0.2s, v1.2s
	movi	d2, #0x0000ff000000ff
	and	v0.8b, v0.8b, v2.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	mov	x9, #246290604621824
	movk	x9, #16495, lsl #48
	dup	v3.2d, x9
	fdiv	v0.2d, v0.2d, v3.2d
	str	q0, [sp, #16]
	and	w8, w8, #0xff
	ucvtf	d0, w8
	nop
	ldr	d4, #164556
	fdiv	d0, d0, d4
	str	d0, [sp, #32]
	mov	x8, #4607182418800017408
	str	x8, [sp, #40]
	ldr	w9, [x0, #44]
	dup	v0.2s, w9
	ushl	v0.2s, v0.2s, v1.2s
	and	v0.8b, v0.8b, v2.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	fdiv	v0.2d, v0.2d, v3.2d
	str	q0, [sp, #48]
	and	w9, w9, #0xff
	ucvtf	d0, w9
	fdiv	d0, d0, d4
	str	d0, [sp, #64]
	str	x8, [sp, #72]
	nop
	nop
	ldr	q0, #163532
	str	q0, [sp]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	add	x1, sp, #16
	mov	x2, sp
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x23, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #2224]  // sel CGContext
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	d2, [x19, #32]
	adrp	x8, #1654784
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	fmov	d3, xzr
	mov	x0, x20
	mov	x1, x23
	mov	w2, #2
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGGradientRelease
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	ldur	x8, [x29, #-56]
	adrp	x9, #1654784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L238a94
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret
L238a94:
	bl	imp___stack_chk_fail

// @function 238a98   
sub_238a98:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x2
	mov	x21, x0
	adrp	x8, #2035712
	ldr	x22, [x8, #1064]
	adrp	x8, #2007040
	ldr	x23, [x8, #2928]  // sel class
	mov	x0, x1
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w22, L238bac
	cbz	x20, L238b54
	ldr	x0, [x21, #32]
	adrp	x8, #2011136
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	sub	x22, x20, #1
	adrp	x8, #2015232
	ldr	x1, [x8, #600]  // sel characterAtIndex:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	w24, #32
	b.ne	L238b54
	add	x19, x19, #1
	mov	x20, x22
L238b54:
	ldr	x21, [x21, #40]
	adrp	x8, #2031616
	ldr	x0, [x8, #3360]
	adrp	x8, #2023424
	ldr	x1, [x8, #2464]  // sel valueWithRange:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2007040
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L238bac:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 238bc0   
sub_238bc0:
	sub	sp, sp, #160
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #1654784
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	nop
	nop
	ldr	q0, #163000
	str	q0, [sp, #64]
	ldr	w8, [x0, #48]
	dup	v0.2s, w8
	nop
	ldr	d1, #542964
	neg	v1.2s, v1.2s
	ushl	v0.2s, v0.2s, v1.2s
	movi	d2, #0x0000ff000000ff
	and	v0.8b, v0.8b, v2.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	mov	x9, #246290604621824
	movk	x9, #16495, lsl #48
	dup	v3.2d, x9
	fdiv	v0.2d, v0.2d, v3.2d
	str	q0, [sp]
	and	w8, w8, #0xff
	ucvtf	d0, w8
	nop
	ldr	d4, #163864
	fdiv	d0, d0, d4
	str	d0, [sp, #16]
	mov	x8, #4607182418800017408
	str	x8, [sp, #24]
	ldr	w9, [x0, #52]
	dup	v0.2s, w9
	ushl	v0.2s, v0.2s, v1.2s
	and	v0.8b, v0.8b, v2.8b
	ushll	v0.2d, v0.2s, #0
	ucvtf	v0.2d, v0.2d
	fdiv	v0.2d, v0.2d, v3.2d
	str	q0, [sp, #32]
	and	w9, w9, #0xff
	ucvtf	d0, w9
	fdiv	d0, d0, d4
	str	d0, [sp, #48]
	str	x8, [sp, #56]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	mov	x1, sp
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_CGGradientCreateWithColorComponents
	mov	x23, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #2224]  // sel CGContext
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	d2, [x19, #32]
	adrp	x8, #1654784
	ldr	x8, [x8, #152]
	ldp	d0, d1, [x8]
	fmov	d3, xzr
	mov	x0, x20
	mov	x1, x23
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x23
	bl	imp_CGGradientRelease
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	ldur	x8, [x29, #-56]
	adrp	x9, #1654784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L238d38
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	add	sp, sp, #160
	ret
L238d38:
	bl	imp___stack_chk_fail

// @function 238d3c   
sub_238d3c:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret

// @function 238d4c   
sub_238d4c:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 238d54   
sub_238d54:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x8, [x20, #32]
	ldr	x21, [x8, #8]
	ldr	x20, [x21, #40]
	cbnz	x20, L238d98
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [x21, #40]
	mov	x0, x20
	bl	imp_objc_release
L238d98:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 238dac   
sub_238dac:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L238e54
	mov	x19, x0
	adrp	x8, #2056192
	ldr	x1, [x8, #80]
	mov	x2, #0
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	sub	x0, x29, #24
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #1654784
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #161860
	str	d0, [sp, #8]
	adr	x8, #240
	nop
	adrp	x9, #1654784
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	sub	x1, x29, #24
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #1654784
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	sub	x0, x29, #24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
L238e54:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 238e64   
sub_238e64:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2031616
	ldr	x0, [x8, #3200]
	ldr	d2, [x19, #40]
	nop
	ldr	d0, #163268
	fmul	d4, d2, d0
	adrp	x8, #2015232
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #1616]  // sel addClip
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [x19, #32]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	ldr	d2, [x19, #40]
	adrp	x8, #2011136
	ldr	x1, [x8, #736]  // sel drawInRect:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 238ef4   
sub_238ef4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L238f18
	mov	x0, x19
	bl	sub_2371d4
L238f18:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L238f3c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L238f18
L238f3c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 238f44   
sub_238f44:
	stp	d13, d12, [sp, #-96]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	ldr	d8, [x0, #48]
	ldr	x0, [x0, #32]
	adrp	x8, #2011136
	ldr	x1, [x8, #696]  // sel size
	bl	imp_objc_msgSend
	ldr	d2, [x19, #48]
	fmov	d9, #1.00000000
	fmax	d3, d0, d9
	fdiv	d3, d2, d3
	fmax	d4, d1, d9
	fdiv	d4, d2, d4
	fcmp	d3, d4
	fcsel	d3, d3, d4, mi
	fmul	d10, d0, d3
	fsub	d0, d2, d10
	fmov	d4, #0.50000000
	fmul	d11, d0, d4
	fmul	d12, d1, d3
	fsub	d0, d2, d12
	fmul	d13, d0, d4
	ldr	x20, [x19, #32]
	adrp	x8, #2031616
	ldr	x0, [x8, #2696]
	adrp	x8, #2007040
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2023424
	ldr	x1, [x8, #304]  // sel imageWithTintColor:renderingMode:
	mov	x0, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2011136
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	v0.16b, v11.16b
	mov	v1.16b, v13.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	adrp	x8, #2007040
	ldr	x1, [x8, #2672]  // sel c1
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, #40]
	adrp	x8, #2015232
	ldr	x1, [x8, #1800]  // sel c2
	bl	imp_objc_msgSend
	mov	x1, x0
	ldp	d0, d1, [x19, #56]
	mov	x0, x20
	bl	sub_238808
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2015232
	ldr	x1, [x8, #2424]  // sel drawInRect:blendMode:alpha:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	mov	w2, #18
	mov	v4.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #96
	b	imp_objc_release

// @function 2396f0   
sub_2396f0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2007040
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #1826816  // str "reason"
	add	x2, x2, #3040
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2027520
	ldr	x0, [x8, #2632]
	adrp	x8, #2002944
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L23977c
	adrp	x2, #1826816  // str "reason"
	add	x2, x2, #3040
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L239784
L23977c:
	adrp	x20, #1744896  // str ""
	add	x20, x20, #2368
L239784:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x0, [x8, #2736]
	adrp	x8, #2002944
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 239d24   
sub_239d24:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2031616
	ldr	x0, [x8, #1080]
	adrp	x8, #2002944
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4259840
	ldr	x8, [x9, #536]
	str	x0, [x9, #536]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 239fd8   
sub_239fd8:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	nop
	ldr	d0, #159832
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #1998848
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 23a034   
sub_23a034:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2023424
	adrp	x9, #1646592
	ldr	x9, [x9, #768]
	ldr	x19, [x8, #2744]
	str	x9, [sp, #8]
	nop
	ldr	d0, #157156
	adr	x8, #88
	nop
	str	d0, [sp, #16]
	adrp	x9, #1646592
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2002944
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	nop
	ldr	d0, #157344
	add	x2, sp, #8
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 23a0b8   
sub_23a0b8:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #1646592
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #1998848
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 23a63c   
sub_23a63c:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L23a674
	nop
	ldr	d0, #155884
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L23a690
L23a674:
	add	x20, sp, #48
	adrp	x8, #1646592
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L23a690:
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #1998848
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 23b650   
sub_23b650:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1994752
	ldr	x20, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1753088  // str "catears"
	add	x2, x2, #1088
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L23b694
	adrp	x0, #1753088  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438"
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	b	L23b760
L23b694:
	adrp	x2, #1753088  // str "catears2"
	add	x2, x2, #1152
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L23b6c0
	adrp	x0, #1753088  // str "\u041a\u043e\u0448\u0430\u0447\u044c\u0438 \u0443\u0448\u043a\u0438 \u00b7 \u0442\u0451\u043c\u043d\u044b\u0435"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	b	L23b760
L23b6c0:
	adrp	x2, #1753088  // str "tilkayo"
	add	x2, x2, #1216
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L23b6ec
	adrp	x0, #1753088  // str "\u0422\u0438\u043b\u044c\u043a\u0430\u0439\u043e-\u043a\u043e\u043d\u0430\u0442\u0430"
	add	x0, x0, #1248
	bl	sub_38ac0
	mov	x29, x29
	b	L23b760
L23b6ec:
	adrp	x2, #1753088  // str "lace"
	add	x2, x2, #1280
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L23b718
	adrp	x0, #1753088  // str "\u041a\u0440\u0443\u0436\u0435\u0432\u043e"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	b	L23b760
L23b718:
	adrp	x2, #1761280  // str "rays"
	add	x2, x2, #2272
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23b750
	adrp	x8, #1994752
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L23b750
	mov	x0, x19
	bl	imp_objc_retain
	b	L23b764
L23b750:
	adrp	x0, #1794048  // str "\u0410\u043d\u0433\u0435\u043b\u044c\u0441\u043a\u043e\u0435 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435"
	add	x0, x0, #3552
	bl	sub_38ac0
	mov	x29, x29
L23b760:
	bl	imp_objc_retainAutoreleasedReturnValue
L23b764:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 23bc3c   
sub_23bc3c:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldrb	w8, [x0, #40]
	cbz	w8, L23bc74
	nop
	ldr	d0, #152556
	add	x20, sp, #48
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	b	L23bc90
L23bc74:
	add	x20, sp, #48
	adrp	x8, #1642496
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L23bc90:
	ldr	x0, [x19, #32]
	ldp	q0, q1, [x20]
	ldr	q2, [x20, #32]
	stp	q1, q2, [sp, #16]
	str	q0, [sp]
	adrp	x8, #1994752
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 23c0a4   
sub_23c0a4:
	sub	sp, sp, #480
	stp	x28, x27, [sp, #384]
	stp	x26, x25, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	mov	x19, x2
	mov	x20, x1
	adrp	x8, #1638400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2015232
	ldr	x0, [x8, #2784]
	adrp	x8, #1994752
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x19, #1990656
	ldr	x28, [x19, #3520]  // sel count
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L23c4ec
	mov	w24, #0
	adrp	x8, #1990656
	ldr	x21, [x8, #3560]  // sel firstObject
	adrp	x8, #1994752
	ldr	x23, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x12, [x8, #1464]
	adrp	x8, #1990656
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #152]
	adrp	x8, #1994752
	ldr	x13, [x8, #1552]  // sel isDescendantOfView:
	nop
	ldr	x10, [x8, #1384]
	nop
	ldr	x11, [x8, #1856]
	adrp	x8, #2015232
	adrp	x9, #2007040
	ldr	x8, [x8, #1960]
	stp	x8, x10, [sp, #32]
	adrp	x8, #1994752
	adrp	x10, #1990656
	ldr	x9, [x9, #120]
	stp	x9, x11, [sp, #88]
	adrp	x9, #1994752
	adrp	x11, #1994752
	ldr	x8, [x8, #608]
	stp	x21, x8, [sp, #72]
	ldr	x8, [x10, #2776]
	stp	x13, x8, [sp, #136]
	ldr	x10, [x9, #1304]
	ldr	x8, [x11, #1504]
	stp	x8, x10, [sp, #48]
	ldr	x8, [x19, #3520]
	str	x8, [sp, #168]
	mov	x19, x12
	stp	x25, x22, [sp, #120]
	stp	x27, x26, [sp, #104]
	str	x23, [sp, #64]
	str	x12, [sp, #24]
L23c1dc:
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	mov	x1, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23c250
	adrp	x8, #2019328
	ldr	x0, [x8, #1088]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23c250
	cbz	x26, L23c280
	mov	x0, x20
	ldr	x1, [sp, #136]
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L23c280
L23c250:
	ldr	x28, [sp, #168]
L23c254:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x20, #0
	cmp	w24, #1498
	b.hi	L23c4f0
	add	w24, w24, #1
	cbnz	x0, L23c1dc
	b	L23c4f0
L23c280:
	adrp	x8, #2015232
	ldr	x0, [x8, #3056]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23c2d4
	mov	x0, x20
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x23, L23c480
L23c2d4:
	mov	x0, x20
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x23, #1732608  // str ""
	add	x23, x23, #2368
	csel	x28, x23, x0, eq
	adrp	x8, #2015232
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	cbz	w0, L23c348
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	str	x0, [sp, #16]
	csel	x8, x23, x0, eq
	mov	w19, #1
	b	L23c350
L23c348:
	mov	w19, #0
	mov	x8, x23
L23c350:
	str	x8, [sp]
	mov	x0, x28
	ldr	x1, [sp, #88]
	adrp	x2, #1884160  // str " %@"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w19, L23c39c
	ldr	x0, [sp, #16]
	bl	imp_objc_release
L23c39c:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #176
	sub	x3, x29, #224
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23c464
	ldr	x8, [sp, #192]
	ldr	x25, [x8]
L23c3dc:
	mov	x19, #0
	adrp	x8, #1990656
	ldr	x26, [x8, #2944]  // sel length
	adrp	x8, #1994752
	ldr	x27, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L23c3f8:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L23c410
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L23c410:
	ldr	x8, [sp, #184]
	ldr	x23, [x8, x19, lsl #3]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L23c43c
	mov	x0, x28
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23c4bc
L23c43c:
	add	x19, x19, #1
	cmp	x22, x19
	b.ne	L23c3f8
	add	x2, sp, #176
	sub	x3, x29, #224
	mov	x0, x21
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L23c3dc
L23c464:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldp	x25, x22, [sp, #120]
	ldp	x27, x26, [sp, #104]
	ldr	x19, [sp, #24]
L23c480:
	ldr	x28, [sp, #168]
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	ldr	x1, [sp, #48]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldp	x23, x21, [sp, #64]
	b	L23c254
L23c4bc:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x25, x22, [sp, #120]
	ldp	x27, x26, [sp, #104]
	b	L23c4f0
L23c4ec:
	mov	x20, #0
L23c4f0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1638400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23c54c
	mov	x0, x20
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x26, x25, [sp, #400]
	ldp	x28, x27, [sp, #384]
	add	sp, sp, #480
	b	imp_objc_autoreleaseReturnValue
L23c54c:
	bl	imp___stack_chk_fail

// @function 23c550   
sub_23c550:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #1638400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2015232
	ldr	x0, [x8, #3056]
	adrp	x8, #1990656
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1990656
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L23c5d4
	adrp	x8, #1994752
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	x0, x19
	mov	w2, #64
	bl	imp_objc_msgSend
	b	L23c730
L23c5d4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #1994752
	ldr	x1, [x8, #1384]  // sel gestureRecognizers
	str	x19, [sp]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23c724
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
	adrp	x24, #2015232
L23c62c:
	mov	x26, #0
	adrp	x8, #1994752
	ldr	x25, [x8, #1392]  // sel isEnabled
	nop
	ldr	x9, [x8, #928]
	adrp	x8, #1998848
	ldr	x8, [x8, #760]  // sel setValue:forKey:
	stp	x8, x9, [sp, #16]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L23c654:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L23c66c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L23c66c:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x26, lsl #3]
	ldr	x0, [x24, #3352]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L23c6e4
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L23c6e4
	adrp	x8, #2015232
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #24]
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x28
	ldr	x1, [sp, #16]
	mov	x2, x19
	adrp	x3, #1839104  // str "state"
	add	x3, x3, #1504
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L23c6e4:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L23c654
	b	L23c708
	cmp	w1, #1
	b.ne	L23c774
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23c6e4
L23c708:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L23c62c
L23c724:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x19, [sp]
L23c730:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1638400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23c770
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L23c770:
	bl	imp___stack_chk_fail
L23c774:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23cdc0   
sub_23cdc0:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x1
	adrp	x8, #1638400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L23ce7c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L23d048
	adrp	x8, #2015232
	ldr	x0, [x8, #2584]
	adrp	x8, #1990656
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L23ce84
	adrp	x8, #1990656
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L23d0e4
L23ce7c:
	mov	x23, #0
	b	L23d0fc
L23ce84:
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x21
	bl	imp_object_getClass
	mov	x23, x0
	bl	imp_class_isMetaClass
	cbz	w0, L23ceb4
	mov	x0, x21
	mov	x1, x24
	bl	imp_class_getClassMethod
	b	L23cec0
L23ceb4:
	mov	x0, x23
	mov	x1, x24
	bl	imp_class_getInstanceMethod
L23cec0:
	mov	x25, x0
	cbz	x0, L23cf28
	mov	x0, x25
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L23d048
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
L23cf04:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L23d054
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L23d050
	add	x8, x8, #1
	b	L23cf04
L23cf28:
	mov	x0, x23
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L23d048
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	adrp	x8, #1990656
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #1736704  // str "_"
	add	x0, x0, #416
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stp	x0, x22, [sp, #80]
	adrp	x8, #2015232
	ldr	x0, [x8, #2592]
	adrp	x8, #1990656
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #96
	stp	x1, x24, [sp]
	mov	x0, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23d040
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #1994752
L23cfc8:
	mov	x25, #0
	ldr	x26, [x8, #360]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L23cfd8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L23cff0
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L23cff0:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	imp_class_getInstanceVariable
	mov	x27, x0
	cbnz	x0, L23d06c
	add	x25, x25, #1
	cmp	x24, x25
	b.ne	L23cfd8
	add	x2, sp, #16
	add	x3, sp, #96
	ldp	x1, x0, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #1990656
	cbnz	x0, L23cfc8
L23d040:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L23d048:
	mov	x23, #0
	b	L23d0ec
L23d050:
	cbz	x12, L23d05c
L23d054:
	cmp	w11, #35
	b.ne	L23d0a0
L23d05c:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L23d0e0
L23d06c:
	mov	x0, x27
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L23d148
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L23d148
	mov	x0, x21
	mov	x1, x27
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L23d14c
L23d0a0:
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
	b.eq	L23d048
	adrp	x8, #1990656
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L23d0e0:
	mov	x29, x29
L23d0e4:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L23d0ec:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L23d0fc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #1634304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23d158
	mov	x0, x23
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L23d148:
	mov	x23, #0
L23d14c:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L23d0ec
L23d158:
	bl	imp___stack_chk_fail
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
	b	L23d184
L23d184:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L23d1a0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23d048
L23d1a0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23d1a8   
sub_23d1a8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4243456
	ldr	x8, [x8, #560]
	cmn	x8, #1
	b.ne	L23d1d0
L23d1c0:
	adrp	x8, #4243456
	ldr	x0, [x8, #552]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L23d1d0:
	adrp	x0, #4243456
	add	x0, x0, #560
	adrp	x1, #1724416
	add	x1, x1, #3504
	bl	imp_dispatch_once
	b	L23d1c0

// @function 23d1e8   
sub_23d1e8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2011136
	ldr	x0, [x8, #3096]
	adrp	x8, #1990656
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4243456
	ldr	x8, [x9, #552]
	str	x0, [x9, #552]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 23db44   
sub_23db44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_dd7b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L23db70
	mov	x0, x19
	bl	imp_objc_retain
	b	L23db80
L23db70:
	mov	w0, #200
	bl	sub_da268
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L23db80:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 23db9c   
sub_23db9c:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1986560
	ldr	x22, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #1794048  // str "frame"
	add	x2, x2, #2208
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L23dc0c
	adrp	x0, #1880064  // str "\u0420\u0430\u043c\u043a\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u0430 SkyTok. \u0415\u0451 \u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435, \u0443 \u043a\u043e\u0433\u043e \u0441\u0442\u043e\u0438\u0442 \u043c\u043e\u0434."
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L23dd24
L23dc0c:
	mov	x0, x20
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_2396f0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x2, #1871872  // str "bad"
	add	x2, x2, #768
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L23dc8c
	adrp	x8, #2011136
	ldr	x23, [x8, #2632]
	cbz	w22, L23dca4
	adrp	x0, #1810432  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u043f\u043b\u043e\u0445\u043e\u0439. \u041f\u0440\u0438\u0447\u0438\u043d\u0430: \u00ab%@\u00bb."
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x22, x0
	mov	w25, #0
	mov	w24, #1
	b	L23dcbc
L23dc8c:
	tbz	w22, #0, L23dd04
	adrp	x0, #1810432  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u043f\u043b\u043e\u0445\u043e\u0439."
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	b	L23dd14
L23dca4:
	adrp	x0, #1810432  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439. \u041f\u0440\u0438\u0447\u0438\u043d\u0430: \u00ab%@\u00bb."
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x22, x0
	mov	w24, #0
	mov	w25, #1
L23dcbc:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x21, [sp]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	w25, L23dcf4
	mov	x0, x22
	bl	imp_objc_release
L23dcf4:
	cbz	w24, L23dd1c
	mov	x0, x22
	bl	imp_objc_release
	b	L23dd1c
L23dd04:
	adrp	x0, #1810432  // str "\u0410\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0446\u0438\u044f SkyTok \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0430 \u044d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u043a\u0430\u043a \u0445\u043e\u0440\u043e\u0448\u0438\u0439."
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
L23dd14:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
L23dd1c:
	mov	x0, x21
	bl	imp_objc_release
L23dd24:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 23df8c   
sub_23df8c:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v0.16b
	mov	x19, x0
	adrp	x8, #1634304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #2011136
	ldr	x21, [x8, #2640]
	adrp	x8, #1986560
	ldr	x22, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1634304
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #1986560
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #13.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	fmov	d0, #20.00000000
	fmaxnm	d8, d8, d0
	adrp	x8, #1630208
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	stp	x8, x21, [sp, #8]
	adrp	x8, #2007040
	ldr	x0, [x8, #2584]
	adrp	x8, #1982464
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #1360]  // sel boundingRectWithSize:options:attributes:context:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	w2, #1
	mov	x3, x22
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x20
	bl	imp_objc_release
	frintp	d8, d8
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x1, [x8, #480]  // sel lineHeight
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d1, #4.00000000
	fmul	d0, d0, d1
	frintp	d0, d0
	fcmp	d8, d0
	fcsel	d8, d8, d0, mi
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #1630208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23e100
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #96
	ret
L23e100:
	bl	imp___stack_chk_fail

// @function 23e224   
sub_23e224:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	sub_3df60
	tbnz	w0, #0, L23e340
	adrp	x0, #1474560
	add	x0, x0, #3894
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #2007040
	ldr	x20, [x8, #1952]  // sel viewHeight
	adr	x2, #252
	nop
	adrp	x3, #4239360
	add	x3, x3, #568
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #1986560
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #412
	nop
	adrp	x3, #4239360
	add	x3, x3, #576
	mov	x0, x21
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1482752
	add	x0, x0, #1543
	bl	imp_objc_getClass
	cbz	x0, L23e33c
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	str	wzr, [sp, #12]
	cbz	x0, L23e340
	add	x1, sp, #12
	mov	w2, #4
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #12]
	cmp	w8, #100
	b.ne	L23e340
	adrp	x0, #1482752
	add	x0, x0, #1543
	bl	imp_objc_getClass
	mov	x21, x0
	adrp	x8, #2002944
	ldr	x1, [x8, #728]  // sel height
	adr	x2, #2360
	nop
	adrp	x3, #4239360
	add	x3, x3, #584
	bl	imp_MSHookMessageEx
	adr	x2, #2468
	nop
	adrp	x3, #4239360
	add	x3, x3, #592
	mov	x0, x21
	mov	x1, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1482752
	add	x0, x0, #1566
	bl	imp_objc_getClass
	adr	x2, #5300
	nop
	adrp	x3, #4239360
	add	x3, x3, #600
	mov	x1, x19
	bl	imp_MSHookMessageEx
	b	L23e340
L23e33c:
	str	wzr, [sp, #12]
L23e340:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 23e354   
sub_23e354:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4239360
	ldr	x8, [x8, #568]
	blr	x8
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2031616
	ldr	x20, [x8, #104]
	adrp	x8, #2007040
	ldr	x0, [x8, #2576]
	adrp	x8, #1982464
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	fmov	d0, xzr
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
	fmov	d0, xzr
	fadd	d8, d8, d0
	mov	x0, x19
	bl	imp_objc_release
L23e3e0:
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
	cmp	w1, #1
	b.ne	L23e40c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23e3e0
L23e40c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23e414   
sub_23e414:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #496
	mov	x19, x0
	adrp	x8, #1630208
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #4239360
	ldr	x8, [x8, #576]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, x0
	bl	sub_23f814
L23e46c:
	mov	x0, x27
	bl	sub_243370
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x19, #2031616
	ldr	x1, [x19, #104]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	adrp	x26, #2031616
	ldr	x1, [x26, #112]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	bl	imp_objc_retain
	cbz	x20, L23e730
	str	x0, [sp, #32]
	adrp	x8, #1986560
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2007040
	ldr	x0, [x8, #3032]
	adrp	x8, #1994752
	ldr	x1, [x8, #168]  // sel predicateWithBlock:
	adrp	x2, #1720320
	add	x2, x2, #3568
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #1064]  // sel filteredArrayUsingPredicate:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #1982464
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x28, #0
	cset	w21, ne
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fcmp	d2, d0
	cset	w22, ge
	adrp	x8, #1982464
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x19, #104]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	adrp	x19, #2031616
	ldr	x1, [x19, #128]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x24, x0
	and	w21, w21, w22
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L23ea3c
	mov	x8, #-4591982770057641984
	fmov	d0, x8
	fadd	d0, d8, d0
	fabs	d0, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.le	L23e778
	cmp	x24, #2
	b.gt	L23ea3c
	ldr	x20, [x19, #128]
	adrp	x19, #2007040
	ldr	x0, [x19, #2576]
	add	x2, x24, #1
	adrp	x8, #1986560
	ldr	x1, [x8, #912]  // sel numberWithLong:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	mov	x1, x20
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #1875968  // str "setUpdateHeightIfNeed"
	add	x0, x0, #864
	bl	imp_NSSelectorFromString
	mov	x20, x0
	ldr	x0, [x19, #2576]
	adrp	x8, #1982464
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1990656
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #1875968  // str "needUpdateHeight"
	add	x3, x3, #896
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L23e6b8:
	adrp	x8, #1982464
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L23e6dc
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
L23e6dc:
	adrp	x8, #1630208
	ldr	x8, [x8, #768]
	str	x8, [sp, #144]
	nop
	ldr	d0, #139092
	str	d0, [sp, #152]
	adr	x8, #20924
	nop
	adrp	x9, #1630208
	add	x9, x9, #2368
	stp	x8, x9, [sp, #160]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #176]
	adrp	x0, #1630208
	ldr	x0, [x0, #808]
	add	x1, sp, #144
	bl	imp_dispatch_async
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	b	L23ea3c
L23e730:
	adrp	x8, #1986560
	ldr	x20, [x8, #1248]  // sel removeFromSuperview
	mov	x19, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2031616
	ldr	x1, [x8, #120]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	b	L23eb70
L23e778:
	ldr	x1, [x19, #128]
	mov	x0, x27
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	x23, L23ea3c
	ldr	x8, [sp, #32]
	cbnz	x8, L23e7c4
	adrp	x8, #2011136
	ldr	x0, [x8, #1096]
	adrp	x8, #1982464
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	ldr	x1, [x26, #112]
	mov	x0, x27
	ldr	x2, [sp, #32]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L23e7c4:
	adrp	x8, #1986560
	ldr	x1, [x8, #1408]  // sel superview
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x27
	b.eq	L23e800
	adrp	x8, #1982464
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x27
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
L23e800:
	adrp	x8, #1998848
	ldr	x1, [x8, #1520]  // sel fill:
	ldr	x0, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #1986560
	ldr	x24, [x8, #160]  // sel frame
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v8.16b, v0.16b
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d0, d2, d0
	adrp	x8, #2007040
	ldr	x1, [x8, #1968]  // sel setMaxW:
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #2007040
	ldr	x1, [x8, #1976]  // sel fitWidth
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	v2.16b, v0.16b
	fmov	d0, #4.00000000
	fadd	d1, d8, d0
	adrp	x8, #1982464
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4629981891913580544
	fmov	d3, x8
	fmov	d0, #16.00000000
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	sub	x3, x29, #256
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23eb50
	stp	x28, x27, [sp, #8]
	ldr	x8, [sp, #304]
	ldr	x22, [x8]
	fmov	d9, #-1.00000000
	adrp	x21, #1630208
	ldr	x21, [x21, #144]
L23e8e0:
	mov	x19, #0
	adrp	x8, #1982464
	ldr	x27, [x8, #3720]  // sel transform
	nop
	ldr	x28, [x8, #3712]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L23e8fc:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L23e914
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L23e914:
	ldr	x8, [sp, #296]
	ldr	x20, [x8, x19, lsl #3]
	cmp	x20, x23
	b.eq	L23ea10
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	cbz	x20, L23e954
	add	x8, sp, #192
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	d10, [sp, #232]
	b	L23e964
L23e954:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	fmov	d10, xzr
	str	q0, [sp, #192]
L23e964:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	fsub	d1, d8, d10
	fadd	d0, d0, d9
	fcmp	d1, d0
	b.ge	L23e9ac
	ldp	q0, q1, [x21]
	stp	q0, q1, [sp, #240]
	ldr	q0, [x21, #32]
	str	q0, [sp, #272]
	cbz	x20, L23e9c4
L23e998:
	add	x8, sp, #144
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	b	L23e9d0
L23e9ac:
	mov	x8, #4631389266797133824
	fmov	d1, x8
	add	x8, sp, #240
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	cbnz	x20, L23e998
L23e9c4:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	str	q0, [sp, #144]
L23e9d0:
	ldp	q0, q1, [sp, #240]
	stp	q0, q1, [sp, #96]
	ldr	q0, [sp, #272]
	str	q0, [sp, #128]
	add	x0, sp, #144
	add	x1, sp, #96
	bl	imp_CGAffineTransformEqualToTransform
	tbnz	w0, #0, L23ea10
	ldp	q0, q1, [sp, #240]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #272]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
L23ea10:
	add	x19, x19, #1
	cmp	x26, x19
	b.ne	L23e8fc
	add	x2, sp, #288
	sub	x3, x29, #256
	mov	x0, x25
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L23e8e0
	b	L23eb4c
L23ea3c:
	adrp	x8, #1986560
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #1982464
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	sub	x3, x29, #256
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23eb50
	stp	x28, x27, [sp, #8]
	ldr	x8, [sp, #304]
	ldr	x19, [x8]
	adrp	x28, #1630208
	ldr	x28, [x28, #144]
L23ea98:
	mov	x21, #0
	adrp	x8, #1982464
	ldr	x25, [x8, #3720]  // sel transform
	nop
	ldr	x26, [x8, #3712]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L23eab4:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L23eacc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L23eacc:
	ldr	x8, [sp, #296]
	ldr	x27, [x8, x21, lsl #3]
	cbz	x27, L23eb18
	add	x8, sp, #240
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d0, [sp, #280]
	fcmp	d0, #0.0
	b.eq	L23eb24
	ldp	q0, q1, [x28]
	stp	q0, q1, [sp, #192]
	ldr	q0, [x28, #32]
	str	q0, [sp, #224]
	add	x2, sp, #192
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	b	L23eb24
L23eb18:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	str	q0, [sp, #240]
L23eb24:
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L23eab4
	add	x2, sp, #288
	sub	x3, x29, #256
	mov	x0, x20
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L23ea98
L23eb4c:
	ldp	x28, x27, [sp, #8]
L23eb50:
	ldr	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #32]
L23eb70:
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L23eb84:
	ldur	x8, [x29, #-128]
	adrp	x9, #1630208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23ebc4
	add	sp, sp, #496
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L23ebc4:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L23ec00
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23e6b8
	cmp	w1, #1
	b.ne	L23ec00
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23e46c
	b	L23ec00
	b	L23ec00
	b	L23ec00
	b	L23ec00
L23ec00:
	cmp	w1, #1
	b.ne	L23ec14
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23eb84
L23ec14:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23ec1c   
sub_23ec1c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4239360
	ldr	x8, [x8, #584]
	blr	x8
	mov	v8.16b, v0.16b
	fcmp	d0, #0.0
	b.ls	L23ec88
	adrp	x8, #4239360
	ldrb	w8, [x8, #608]
	tbnz	w8, #0, L23ec88
	adrp	x8, #2031616
	ldr	x1, [x8, #296]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	fadd	d8, d8, d0
	mov	x0, x19
	bl	imp_objc_release
L23ec88:
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 23ec9c   
sub_23ec9c:
	sub	sp, sp, #400
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x19, x0
	adrp	x8, #1630208
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x20, #4239360
	ldrb	w21, [x20, #608]
	mov	w8, #1
	strb	w8, [x20, #608]
	adrp	x8, #4239360
	ldr	x8, [x8, #592]
	blr	x8
	mov	v8.16b, v0.16b
	strb	w21, [x20, #608]
	adrp	x0, #1863680  // str "getView"
	add	x0, x0, #800
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1982464
	ldr	x28, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L23ed4c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L23ed50
L23ed4c:
	mov	x20, #0
L23ed50:
	adrp	x8, #2007040
	ldr	x0, [x8, #2744]
	adrp	x8, #1982464
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L23ee50
	str	x19, [sp, #48]
	adrp	x23, #2007040
	ldr	x0, [x23, #2568]
	adrp	x8, #1982464
	ldr	x25, [x8, #2720]  // sel shared
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1982464
	ldr	x26, [x8, #2784]  // sel boolForKey:
	adrp	x2, #1724416  // str "feature.m3Profile"
	add	x2, x2, #2944
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	fmov	d9, #4.00000000
	fcmp	d8, d9
	cset	w22, gt
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #1875968  // str "profileContext"
	add	x1, x1, #1536
	ldr	x0, [sp, #48]
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x1, #1875968  // str "currentPageUser"
	add	x1, x1, #1568
	str	x0, [sp, #40]
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	cbz	x0, L23ee60
	adrp	x8, #2007040
	ldr	x0, [x8, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #568]  // sel uidFromUser:
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x27
	bl	imp_objc_release
	b	L23ee64
L23ee50:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	b	L23f63c
L23ee60:
	mov	x21, #0
L23ee64:
	adrp	x8, #1982464
	ldr	x27, [x8, #2944]  // sel length
	str	x21, [sp, #56]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, L23eea0
	mov	x0, x20
	bl	sub_243370
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	str	x21, [sp, #56]
L23eea0:
	adrp	x1, #1863680  // str "isCurrentUser"
	add	x1, x1, #1792
	ldr	x0, [sp, #40]
	bl	sub_23cdc0
	and	w21, w22, w24
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	w21, [sp, #20]
	str	x0, [sp, #24]
	cbz	w21, L23eef4
	adrp	x8, #1986560
	ldr	x24, [x8, #856]  // sel boolValue
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L23ef00
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L23ef70
	b	L23efbc
L23eef4:
	mov	w19, #0
	mov	w27, #0
	b	L23efc4
L23ef00:
	ldr	x0, [sp, #56]
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L23ef70
	adrp	x8, #2007040
	ldr	x0, [x8, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #1986560
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	ldr	x0, [sp, #56]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	tbnz	w21, #0, L23efbc
L23ef70:
	adrp	x8, #2031616
	ldr	x1, [x8, #152]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L23efa4
	mov	x0, x28
	bl	imp_objc_release
	b	L23efbc
L23efa4:
	mov	x0, x20
	bl	sub_243910
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	tbz	w21, #0, L23f684
L23efbc:
	mov	w27, #0
	mov	w19, #1
L23efc4:
	adrp	x8, #2031616
	ldr	x1, [x8, #136]
	mov	x0, x20
	ldr	x2, [sp, #56]
	mov	w3, #3
	bl	imp_objc_setAssociatedObject
	ldr	x0, [x23, #2568]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #1724416  // str "feature.m3Profile"
	add	x2, x2, #2944
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	fcmp	d8, d9
	cset	w26, gt
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #1978368
	ldr	x25, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x23, [sp, #48]
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fcmp	d2, d0
	b.le	L23f054
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	b	L23f088
L23f054:
	adrp	x8, #2002944
	ldr	x0, [x8, #3368]
	adrp	x8, #1982464
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x21
	bl	imp_objc_release
L23f088:
	str	w27, [sp, #8]
	eor	w8, w24, #0x1
	and	w8, w26, w8
	tbz	w8, #0, L23f21c
	ldr	x0, [sp, #56]
	bl	sub_244b10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #1978368
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d10, d9, d0
	fmov	d9, xzr
	mov	x8, #4638144666238189568
	fmov	d0, x8
	fcmp	d10, d0
	b.mi	L23f1c8
	cbz	x0, L23f1c8
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #1978368
	ldr	x27, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	sub	x8, x28, #1
	ucvtf	d0, x8
	fmov	d1, #8.00000000
	fmul	d0, d0, d1
	fmov	d1, #16.00000000
	fadd	d9, d0, d1
	cbz	x0, L23f1c0
	ldr	x8, [sp, #80]
	ldr	x21, [x8]
L23f15c:
	mov	x22, #0
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L23f168:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L23f180
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L23f180:
	ldr	x8, [sp, #72]
	ldr	x0, [x8, x22, lsl #3]
	mov	x1, x26
	mov	v0.16b, v10.16b
	bl	sub_244c60
	fadd	d9, d9, d0
	add	x22, x22, #1
	cmp	x28, x22
	b.ne	L23f168
	add	x2, sp, #64
	add	x3, sp, #128
	mov	x0, x24
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L23f15c
L23f1c0:
	mov	x0, x24
	bl	imp_objc_release
L23f1c8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x24, [x8, #216]
	fcmp	d9, #0.0
	b.le	L23f234
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	adrp	x8, #1978368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #1
	b	L23f23c
L23f21c:
	mov	w21, #0
	mov	x25, #0
	adrp	x8, #2027520
	ldr	x24, [x8, #216]
	fmov	d9, xzr
	b	L23f23c
L23f234:
	mov	w21, #0
	mov	x25, #0
L23f23c:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w21, L23f300
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L23f300
	mov	x24, x0
	adrp	x25, #4235264
	ldr	x8, [x25, #560]
	cmn	x8, #1
	b.ne	L23f748
L23f284:
	adrp	x26, #4235264
	ldr	x0, [x26, #552]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #1978368
	ldr	x1, [x8, #3928]  // sel containsObject:
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w21, #0, L23f300
	ldr	x8, [x25, #560]
	cmn	x8, #1
	b.ne	L23f760
L23f2c8:
	ldr	x0, [x26, #552]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #1978368
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #1626112
	ldr	x0, [x0, #808]
	adrp	x1, #1716224
	add	x1, x1, #3792
	bl	imp_dispatch_async
L23f300:
	ldr	w22, [sp, #20]
	cmp	w22, #0
	fmov	d0, xzr
	fmov	d1, #12.00000000
	fcsel	d10, d1, d0, ne
	ldr	w8, [sp, #8]
	cmp	w8, #0
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fcsel	d0, d1, d0, ne
	fadd	d0, d10, d0
	fadd	d9, d0, d9
	adrp	x8, #2027520
	ldr	x24, [x8, #184]
	fcmp	d9, #0.0
	b.le	L23f370
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	adrp	x8, #1978368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x27, [sp, #24]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #1
	b	L23f37c
L23f370:
	mov	w21, #0
	mov	x25, #0
	ldr	x27, [sp, #24]
L23f37c:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w21, L23f39c
	mov	x0, x25
	bl	imp_objc_release
L23f39c:
	adrp	x8, #2027520
	ldr	x24, [x8, #176]
	cbz	w22, L23f3d4
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	adrp	x8, #1978368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #1
	b	L23f3dc
L23f3d4:
	mov	w21, #0
	mov	x25, #0
L23f3dc:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w21, L23f3fc
	mov	x0, x25
	bl	imp_objc_release
L23f3fc:
	adrp	x8, #2027520
	ldr	x24, [x8, #144]
	cbz	w19, L23f438
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	adrp	x8, #1978368
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x8, #4633078116657397760
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w21, #1
	b	L23f440
L23f438:
	mov	w21, #0
	mov	x25, #0
L23f440:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	cbz	w21, L23f460
	mov	x0, x25
	bl	imp_objc_release
L23f460:
	fcmp	d9, #0.0
	cset	w8, gt
	fadd	d0, d8, d9
	mov	x9, #4633078116657397760
	fmov	d1, x9
	fadd	d1, d0, d1
	cmp	w19, #0
	fcsel	d8, d1, d0, ne
	orr	w8, w19, w8
	adrp	x9, #2027520
	ldr	x1, [x9, #272]
	ldr	x26, [sp, #56]
	tbz	w8, #0, L23f4c4
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	b	L23f4d8
L23f4c4:
	fmov	d10, xzr
	mov	x0, x20
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L23f4d8:
	fadd	d8, d8, d10
	adrp	x8, #2027520
	ldr	x24, [x8, #296]
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	cmp	w19, #0
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fmov	d1, xzr
	fcsel	d0, d0, d1, ne
	fadd	d0, d0, d9
	fadd	d0, d0, d10
	adrp	x8, #1978368
	ldr	x25, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x24, [x8, #264]
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	mov	x1, x25
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x24, [x8, #248]
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x24, [x8, #208]
	adrp	x8, #2002944
	ldr	x21, [x8, #2576]
	bl	imp_CACurrentMediaTime
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
L23f63c:
	bl	imp_objc_release
L23f640:
	ldur	x8, [x29, #-128]
	adrp	x9, #1626112
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L23f778
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	add	sp, sp, #400
	ret
L23f684:
	ldr	x0, [sp, #56]
	cbz	x0, L23f734
	bl	imp_objc_retain
	mov	x24, x0
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w8, ne
	stp	x8, x0, [sp]
	adrp	x8, #2002944
	ldr	x0, [x8, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #1986560
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	mov	x19, x0
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	sub_2304c0
	mov	x21, x0
	cmp	x22, #0
	ldr	x8, [sp]
	cinc	x22, x8, ne
	mov	x0, x24
	bl	imp_objc_release
	cmp	x21, #0
	cinc	x21, x22, ne
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	b	L23f738
L23f734:
	mov	x21, #0
L23f738:
	mov	w19, #0
	cmp	x21, #0
	cset	w27, ne
	b	L23efc4
L23f748:
	adrp	x0, #4235264
	add	x0, x0, #560
	adrp	x1, #1716224
	add	x1, x1, #3504
	bl	imp_dispatch_once
	b	L23f284
L23f760:
	adrp	x0, #4235264
	add	x0, x0, #560
	adrp	x1, #1716224
	add	x1, x1, #3504
	bl	imp_dispatch_once
	b	L23f2c8
L23f778:
	bl	imp___stack_chk_fail
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
	b	L23f7b8
L23f7b8:
	cmp	w1, #1
	b.ne	L23f7cc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L23f640
L23f7cc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 23f7d4   
sub_23f7d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4235264
	ldr	x8, [x8, #600]
	blr	x8
	mov	x0, x19
	bl	sub_244dec
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 23f814   
sub_23f814:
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
	sub	sp, sp, #2032
	adrp	x8, #1626112
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #2002944
	ldr	x0, [x8, #2784]
	adrp	x8, #1982464
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x1, [sp, #8]
	str	x2, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	xzr, [sp, #312]
	mov	w20, #0
	adrp	x8, #1978368
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	str	x8, [sp, #240]
	adrp	x8, #1978368
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	stp	x9, x8, [sp, #256]
	mov	w26, #-1
	nop
	ldr	d15, #134792
L23f8bc:
	mov	x0, x19
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cbz	x0, L23fb10
	str	w20, [sp, #248]
	adrp	x8, #2002944
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #832]
	stp	q0, q0, [sp, #864]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #832
	add	x3, sp, #1792
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L23fae4
	mov	x21, x0
	ldr	x8, [sp, #848]
	ldr	x27, [x8]
L23f928:
	mov	x25, #0
	adrp	x8, #1982464
	ldr	x22, [x8, #1280]  // sel window
	nop
	ldr	x23, [x8, #1464]
	nop
	ldr	x9, [x8, #1472]
	adrp	x8, #1978368
	ldr	x8, [x8, #3008]  // sel bounds
	stp	x8, x9, [sp, #296]
	adrp	x8, #1982464
	ldr	x9, [x8, #1304]  // sel subviews
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x9, [sp, #280]
L23f964:
	ldr	x8, [sp, #848]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L23f97c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L23f97c:
	ldr	x8, [sp, #840]
	ldr	x19, [x8, x25, lsl #3]
	adrp	x8, #2027520
	ldr	x1, [x8, #184]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L23f9a8
	bl	imp_objc_release
	b	L23f9cc
L23f9a8:
	adrp	x8, #2027520
	ldr	x1, [x8, #144]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	cbz	x28, L23fa70
L23f9cc:
	mov	w24, #1
L23f9d0:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L23fa2c
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L23fa2c
	mov	x0, x19
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	fcmp	d0, d15
	b.le	L23fa2c
	mov	x0, x19
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	fcmp	d3, #0.0
	b.le	L23fa2c
	mov	w8, #2
	b	L23fa30
L23fa2c:
	mov	w8, #0
L23fa30:
	orr	w24, w8, w24
	mov	x0, x28
	bl	imp_objc_release
	cmp	w24, w26
	b.le	L23fa60
	mov	x0, x19
	bl	imp_objc_retain
	ldr	x19, [sp, #312]
	mov	x26, x24
	str	x0, [sp, #312]
L23fa58:
	mov	x0, x19
	bl	imp_objc_release
L23fa60:
	add	x25, x25, #1
	cmp	x25, x21
	b.lo	L23f964
	b	L23fac4
L23fa70:
	adrp	x8, #2027520
	ldr	x1, [x8, #136]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	bl	imp_objc_release
	cbz	x28, L23fa9c
	mov	w24, #0
	b	L23f9d0
L23fa9c:
	mov	x0, x19
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	x0, x1, [sp, #272]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L23fa58
L23fac4:
	add	x2, sp, #832
	add	x3, sp, #1792
	mov	x0, x20
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L23f928
L23fae4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w20, [sp, #248]
	add	w20, w20, #1
	ldr	x0, [sp, #272]
	mov	x19, x0
	cmp	w20, #6
	b.ne	L23f8bc
	b	L23fb14
L23fb10:
	mov	x0, x19
L23fb14:
	bl	imp_objc_release
	ldr	x26, [sp, #224]
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2027520
	ldr	x1, [x8, #136]
	ldr	x25, [sp, #312]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L23fb58
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #136]
	b	L23fb74
L23fb58:
	mov	x0, x26
	bl	sub_243370
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #136]
	bl	imp_objc_release
L23fb74:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #2002944
	adrp	x24, #1978368
	adrp	x23, #1978368
	cbz	x25, L23fd50
	adrp	x8, #1982464
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L23fd50
	mov	x19, x0
	ldr	x0, [x21, #2568]
	ldr	x20, [x24, #2720]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x23, #2784]
	adrp	x2, #1720320  // str "feature.m3Profile"
	add	x2, x2, #2944
	bl	imp_objc_msgSend
	tbz	w0, #0, L23fcf0
	adrp	x8, #2027520
	ldr	x1, [x8, #144]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #2002944
	cbnz	x22, L23fd50
	adrp	x8, #2002944
	ldr	x0, [x8, #2928]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	sub_243910
	tbz	w0, #0, L23fd08
L23fc5c:
	adrp	x21, #2027520
	ldr	x1, [x21, #152]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L23fc9c
	adrp	x8, #2002944
	ldr	x0, [x8, #2560]
	adrp	x8, #1978368
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #1871872  // str "profile buttons: own profile known only on screen, asking TikTok to measure again"
	add	x2, x2, #928
	bl	imp_objc_msgSend
L23fc9c:
	ldr	x20, [x21, #152]
	adrp	x8, #2002944
	ldr	x0, [x8, #2576]
	adrp	x8, #1978368
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	sub_243a34
	adrp	x21, #2002944
	b	L23fd48
L23fcf0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #2002944
	b	L23fd50
L23fd08:
	adrp	x8, #1978368
	ldr	x20, [x8, #2944]  // sel length
	ldr	x0, [sp, #136]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L23fd48
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L23fd48
	adrp	x8, #1978368
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	ldr	x0, [sp, #136]
	mov	x2, x19
	bl	imp_objc_msgSend
	cbnz	w0, L23fc5c
L23fd48:
	mov	x0, x19
	bl	imp_objc_release
L23fd50:
	adrp	x8, #2002944
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x21, #2568]
	ldr	x1, [x24, #2720]
	str	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x23, #2784]
	adrp	x2, #1720320  // str "feature.m3Profile"
	add	x2, x2, #2944
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #136]
	cbz	x8, L23fe18
	cbz	w21, L23fe18
	ldr	x0, [sp, #136]
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L23fe18
	ldr	x0, [sp, #136]
	bl	sub_218f08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_21bc08
	adrp	x8, #1867776  // str "rec"
	add	x8, x8, #1632
	adrp	x9, #1863680  // str "bad"
	add	x9, x9, #768
	cmp	w0, #0
	csel	x2, x9, x8, ne
	adrp	x8, #1978368
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L23fe18:
	str	x26, [sp, #296]
	ldr	x8, [sp, #312]
	str	w21, [sp, #28]
	cbz	x8, L23febc
	eor	w8, w21, #0x1
	cbz	w8, L23febc
	ldr	x0, [sp, #312]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #184]
	ldr	x0, [sp, #136]
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2027520
	ldr	x1, [x8, #216]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	adrp	x19, #2027520
	ldr	x1, [x19, #224]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	fmov	d0, #1.00000000
	fcmp	d9, d0
	b.le	L23fec8
	mov	x0, x28
	bl	sub_244b10
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L23fed8
L23febc:
	ldr	x8, [sp, #136]
	cbnz	x8, L24037c
	b	L240424
L23fec8:
	adrp	x8, #1626112
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
L23fed8:
	mov	x24, x0
	ldr	x27, [sp, #256]
	cbnz	x23, L23ff30
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L23ff28
	adrp	x8, #2002944
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x19, #224]
	ldr	x0, [sp, #184]
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L23ff2c
L23ff28:
	mov	x23, #0
L23ff2c:
	ldr	x27, [sp, #256]
L23ff30:
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.ls	L23ffc4
	adrp	x8, #1982464
	ldr	x19, [x8, #1448]  // sel lastObject
	nop
	ldr	x20, [x8, #1248]
	nop
	ldr	x22, [x8, #1456]
L23ff6c:
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.hi	L23ff6c
L23ffc4:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L240348
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.hs	L240058
	adrp	x8, #1978368
	ldr	x19, [x8, #3184]  // sel new
	nop
	ldr	x20, [x8, #3936]
	adrp	x21, #2002944
L24000c:
	ldr	x0, [x21, #1112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.lo	L24000c
L240058:
	adrp	x8, #1974272
	ldr	x19, [x8, #3008]  // sel bounds
	ldr	x20, [sp, #184]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	mov	x0, x24
	mov	x1, x27
	mov	x27, x20
	bl	imp_objc_msgSend
	cbz	x0, L240334
	mov	x19, #0
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d8, d8, d0
	fsub	d0, d10, d9
	adrp	x8, #1974272
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	fmov	d1, #10.00000000
	fadd	d9, d0, d1
	adrp	x8, #1978368
	ldr	x9, [x8, #2304]  // sel kind
	adrp	x8, #1974272
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	stp	x9, x8, [sp, #280]
	adrp	x8, #1978368
	ldr	x8, [x8, #2408]  // sel uid
	str	x8, [sp, #200]
	adrp	x8, #1978368
	ldr	x9, [x8, #2504]  // sel title
	adrp	x8, #1974272
	ldr	x8, [x8, #3600]  // sel text
	stp	x8, x9, [sp, #168]
	adrp	x8, #1974272
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #160]
	adrp	x8, #1998848
	ldr	x8, [x8, #1984]  // sel fillKind:uid:
	str	x8, [sp, #232]
	adrp	x8, #1978368
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp, #272]
	adrp	x8, #1974272
	ldr	x8, [x8, #3032]  // sel addSubview:
	stp	x28, x8, [sp, #208]
	adrp	x8, #1974272
	ldr	x8, [x8, #3120]  // sel setFrame:
	str	x8, [sp, #248]
	fmov	d10, #16.00000000
	fmov	d12, #8.00000000
L240134:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	ldr	x1, [sp, #288]
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L24023c
	mov	x0, x20
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x28
	mov	x28, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	tbz	w0, #0, L240230
	mov	x0, x20
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	str	x0, [sp, #192]
	mov	x0, x27
	ldr	x27, [sp, #184]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x28, [sp, #208]
	ldr	x8, [sp, #192]
	cbnz	x8, L240284
	b	L24024c
L240230:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x28, [sp, #208]
L24023c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L24024c:
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #232]
	mov	x2, x21
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L240284:
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	sub_244c60
	mov	v11.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x21, x27
	ldr	x26, [sp, #296]
	b.eq	L2402f0
	mov	x0, x27
	ldr	x1, [sp, #216]
	mov	x2, x20
	bl	imp_objc_msgSend
L2402f0:
	mov	x0, x20
	ldr	x1, [sp, #248]
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	fadd	d0, d11, d12
	fadd	d9, d9, d0
	mov	x0, x20
	bl	imp_objc_release
	add	x19, x19, #1
	mov	x0, x24
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.lo	L240134
L240334:
	mov	x0, x27
	mov	x1, x23
	bl	sub_243fd4
	mov	w19, #1
	b	L240350
L240348:
	mov	w19, #0
	ldr	x27, [sp, #184]
L240350:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x8, [sp, #136]
	cbz	x8, L240424
	tbnz	w19, #0, L2403f0
L24037c:
	adrp	x8, #1998848
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #3952]  // sel frameIDForUID:
	ldr	x2, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L2403f0
	adrp	x8, #1974272
	ldr	x1, [x8, #3936]  // sel addObject:
	adrp	x2, #1781760  // str "frame"
	add	x2, x2, #2208
	mov	x0, x26
	bl	imp_objc_msgSend
L2403f0:
	ldr	x0, [sp, #136]
	bl	sub_2304c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L240424
	adrp	x8, #1974272
	ldr	x1, [x8, #3936]  // sel addObject:
	adrp	x2, #1863680  // str "tg"
	add	x2, x2, #4064
	mov	x0, x26
	bl	imp_objc_msgSend
L240424:
	adrp	x19, #2023424
	ldr	x1, [x19, #160]
	ldr	x0, [sp, #224]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L240474
	adrp	x8, #1998848
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x19, #160]
	ldr	x0, [sp, #224]
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L240474:
	mov	x0, x24
	ldr	x23, [sp, #256]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.ls	L24050c
	adrp	x8, #1978368
	ldr	x19, [x8, #1448]  // sel lastObject
	nop
	ldr	x20, [x8, #1248]
	nop
	ldr	x21, [x8, #1456]
L2404b4:
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hi	L2404b4
L24050c:
	str	x24, [sp, #128]
	ldr	x0, [sp, #224]
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #312]
	bl	imp_objc_retain
	str	x0, [sp, #144]
	adrp	x26, #2023424
	ldr	x1, [x26, #232]
	str	x19, [sp, #120]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #144]
	cbz	x8, L240bf4
	adrp	x8, #2023424
	ldr	x1, [x8, #144]
	ldr	x0, [sp, #144]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1978368
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.ls	L240bf4
	cbnz	x20, L2407f0
	adrp	x20, #2002944
	ldr	x0, [x20, #1088]
	adrp	x8, #1974272
	ldr	x19, [x8, #3184]  // sel new
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x20, #1088]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #1998848
	ldr	x1, [x8, #1992]  // sel setPrimary:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x0, #1867776  // str "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c"
	add	x0, x0, #1408
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #1982464
	ldr	x19, [x8, #2312]  // sel label
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1974272
	ldr	x20, [x8, #3192]  // sel setText:
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #1867776  // str "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x27, #1998848
	ldr	x0, [x27, #2664]
	adrp	x8, #1974272
	ldr	x19, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #1728512  // str "pencil"
	add	x2, x2, #1120
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1990656
	ldr	x20, [x8, #1064]  // sel icon
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1974272
	ldr	x22, [x8, #3536]  // sel setImage:
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x27, #2664]
	adrp	x2, #1728512  // str "square.and.arrow.up"
	add	x2, x2, #2528
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x22, #2002944
	ldr	x0, [x22, #1120]
	adrp	x8, #1974272
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1998848
	ldr	x3, [x8, #2000]  // sel edit:
	adrp	x8, #1978368
	ldr	x19, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x21
	mov	x1, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x22, #1120]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1998848
	ldr	x3, [x8, #2008]  // sel share:
	mov	x0, x23
	mov	x1, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	stp	x21, x23, [x29, #-256]
	adrp	x8, #1998848
	ldr	x0, [x8, #2592]
	adrp	x8, #1974272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x26, #232]
	ldr	x0, [sp, #120]
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L2407f0:
	ldr	x0, [sp, #144]
	bl	sub_244dec
	adrp	x8, #1998848
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	str	xzr, [sp, #824]
	adrp	x8, #1974272
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x4, sp, #824
	str	x21, [sp, #280]
	mov	x0, x21
	mov	x2, #0
	mov	x3, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #1978368
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	ldr	x0, [sp, #144]
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	cmp	w0, #0
	ldr	x8, [sp, #120]
	ldr	x19, [sp, #144]
	csel	x0, x8, x19, ne
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #1978368
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	ldr	x0, [sp, #144]
	mov	x2, x23
	bl	imp_objc_msgSend
	str	d0, [sp, #288]
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	ldr	d0, [sp, #288]
	bl	imp_CGRectGetMinY
	mov	v14.16b, v0.16b
	mov	x0, x20
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cbz	x0, L240bd8
	mov	x24, #0
	fmov	d0, #-24.00000000
	fadd	d0, d11, d0
	fmov	d1, #-8.00000000
	fadd	d0, d0, d1
	fmov	d1, #0.50000000
	adrp	x8, #1974272
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #272]
	adrp	x8, #1978368
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp, #248]
	adrp	x8, #1974272
	ldr	x9, [x8, #3032]  // sel addSubview:
	adrp	x8, #1978368
	ldr	x10, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #1472]
	stp	x8, x9, [sp, #184]
	fmul	d13, d0, d1
	adrp	x8, #1974272
	ldr	x8, [x8, #3160]  // sel setHidden:
	stp	x8, x10, [sp, #224]
	fmov	d0, #4.00000000
	fadd	d14, d14, d0
	fmov	d0, #-16.00000000
	fadd	d8, d8, d0
	adrp	x8, #1974272
	ldr	x9, [x8, #3120]  // sel setFrame:
	adrp	x8, #1998848
	ldr	x26, [x8, #2016]  // sel primary
	adrp	x8, #1974272
	ldr	x8, [x8, #4024]  // sel colorWithAlphaComponent:
	str	x8, [sp, #176]
	adrp	x8, #1974272
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	stp	x8, x9, [sp, #208]
	fmov	d0, #8.00000000
	fadd	d9, d13, d0
	adrp	x8, #1990656
	ldr	x8, [x8, #856]  // sel labelColor
	str	x8, [sp, #160]
	adrp	x8, #1978368
	ldr	x9, [x8, #104]  // sel whiteColor
	nop
	ldr	x8, [x8, #24]
	stp	x8, x9, [sp, #104]
	adrp	x8, #1982464
	ldr	x8, [x8, #2312]  // sel label
	str	x8, [sp, #200]
	adrp	x8, #1974272
	ldr	x25, [x8, #3072]  // sel setTextColor:
	adrp	x8, #1990656
	ldr	x27, [x8, #1064]  // sel icon
	adrp	x8, #1974272
	ldr	x21, [x8, #3104]  // sel setTintColor:
	nop
	ldr	d0, #130588
	str	d0, [sp, #152]
	nop
	ldr	d0, #130280
	str	d0, [sp, #96]
	nop
	ldr	d0, #131700
	str	d0, [sp, #168]
L2409dc:
	mov	x0, x20
	ldr	x1, [sp, #272]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x23
	b.eq	L240a28
	mov	x0, x23
	ldr	x1, [sp, #192]
	mov	x2, x19
	bl	imp_objc_msgSend
L240a28:
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	tbz	w0, #0, L240a40
	mov	w2, #1
	b	L240a54
L240a40:
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	fcmp	d0, d15
	cset	w2, mi
L240a54:
	mov	x0, x19
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	ldr	d0, [sp, #288]
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinX
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
	ucvtf	d1, x24
	fmul	d1, d9, d1
	fadd	d0, d1, d0
	mov	x0, x19
	ldr	x1, [sp, #216]
	mov	v1.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L240ac4
	mov	x0, x19
	ldr	x1, [sp, #208]
	ldr	x2, [sp, #280]
	bl	imp_objc_msgSend
	b	L240af8
L240ac4:
	ldr	x0, [sp, #280]
	ldr	x1, [sp, #176]
	ldr	d0, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	ldr	x1, [sp, #208]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L240af8:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L240b34
	ldr	d0, [sp, #824]
	adrp	x8, #1998848
	ldr	x0, [x8, #2696]
	ldr	d1, [sp, #152]
	fcmp	d0, d1
	b.le	L240b48
	ldr	x1, [sp, #104]
	ldr	d0, [sp, #96]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	b	L240b50
L240b34:
	adrp	x8, #1998848
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	b	L240b50
L240b48:
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
L240b50:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x0
	b.lo	L2409dc
L240bd8:
	mov	x0, x23
	mov	x1, x20
	bl	sub_243fd4
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	b	L240cd4
L240bf4:
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-224]
	stp	q0, q0, [x29, #-256]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	sub	x2, x29, #256
	add	x3, sp, #1792
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x26, [sp, #296]
	cbz	x0, L240c94
	ldur	x8, [x29, #-240]
	ldr	x21, [x8]
	adrp	x22, #1978368
L240c34:
	mov	x23, #0
	ldr	x19, [x22, #1248]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L240c44:
	ldur	x8, [x29, #-240]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L240c5c
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L240c5c:
	ldur	x8, [x29, #-248]
	ldr	x0, [x8, x23, lsl #3]
	mov	x1, x19
	bl	imp_objc_msgSend
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L240c44
	sub	x2, x29, #256
	add	x3, sp, #1792
	mov	x0, x20
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L240c34
L240c94:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	cbz	x0, L240cac
	bl	sub_244dec
	b	L240cd8
L240cac:
	adrp	x1, #1867776  // str "TTKProfileBIOSectionView"
	add	x1, x1, #1376
	ldr	x0, [sp, #120]
	mov	w2, #6
	bl	sub_243d4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_244dec
	mov	x0, x19
L240cd4:
	bl	imp_objc_release
L240cd8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x26, [sp, #296]
L240cf4:
	mov	x0, x26
	ldr	x23, [sp, #256]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L2432c4
	ldr	x24, [sp, #128]
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.hs	L240d90
	adrp	x8, #1974272
	ldr	x19, [x8, #3184]  // sel new
	nop
	ldr	x20, [x8, #3936]
	adrp	x22, #2002944
L240d44:
	ldr	x0, [x22, #1104]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.lo	L240d44
L240d90:
	adrp	x8, #1998848
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1974272
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L241520
	mov	x20, #0
	adrp	x8, #1974272
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #1978368
	ldr	x8, [x8, #2312]  // sel setKind:
	str	x8, [sp, #248]
	adrp	x8, #1978368
	ldr	x28, [x8, #3536]  // sel setUid:
	adrp	x8, #1982464
	adrp	x9, #1974272
	ldr	x12, [x8, #3952]
	adrp	x8, #1974272
	adrp	x10, #1990656
	adrp	x11, #1974272
	ldr	x9, [x9, #3512]
	stp	x9, x12, [sp, #224]
	adrp	x9, #1974272
	adrp	x12, #1978368
	ldr	x8, [x8, #3080]
	str	x8, [sp, #152]
	adrp	x8, #1974272
	adrp	x13, #1974272
	ldr	x10, [x10, #1064]
	str	x10, [sp, #280]
	adrp	x10, #1982464
	adrp	x14, #1974272
	ldr	x11, [x11, #3536]
	str	x11, [sp, #216]
	adrp	x11, #1990656
	adrp	x15, #1974272
	ldr	x9, [x9, #3160]
	str	x9, [sp, #208]
	adrp	x9, #1974272
	adrp	x16, #1974272
	ldr	x12, [x12, #2760]
	str	x12, [sp, #40]
	adrp	x12, #1978368
	ldr	x8, [x8, #3104]
	str	x8, [sp, #200]
	ldr	x8, [x13, #3912]
	str	x8, [sp, #16]
	ldr	x8, [x10, #2312]
	str	x8, [sp, #272]
	ldr	x13, [x14, #3192]
	nop
	ldr	x10, [x11, #856]
	stp	x10, x13, [sp, #184]
	nop
	nop
	ldr	x13, [x15, #3072]
	str	x13, [sp, #176]
	fmov	d8, #1.00000000
	ldr	d9, #806436
	ldr	d10, #841488
	ldr	d11, #841492
	nop
	ldr	d12, #130348
	nop
	ldr	d13, #129204
	ldr	x10, [x9, #4024]
	ldr	x8, [x16, #2976]
	stp	x8, x10, [sp, #160]
	ldr	x8, [x12, #1816]
	stp	x8, x28, [sp, #96]
	str	x24, [sp, #112]
L240ee0:
	ldr	x0, [sp, #128]
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x1, [sp, #248]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x28
	ldr	x21, [sp, #136]
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #1998848
	ldr	x0, [x8, #2928]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #232]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x21, [sp, #224]
	mov	x1, x21
	adrp	x2, #1781760  // str "frame"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	adrp	x2, #1859584  // str "bad"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	adrp	x2, #1859584  // str "tg"
	add	x2, x2, #4064
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x25, [sp, #288]
	cbz	w26, L2411dc
	adrp	x27, #1994752
	ldr	x0, [x27, #2696]
	ldr	x1, [sp, #96]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #1994752
	ldr	x0, [x8, #2664]
	ldr	x1, [sp, #152]
	adrp	x2, #1740800  // str "paperplane.fill"
	add	x2, x2, #2176
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	ldr	x21, [sp, #280]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #216]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #208]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #200]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldr	x21, [sp, #272]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #192]
	adrp	x2, #1753088  // str "Telegram"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	ldr	x25, [sp, #184]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #176]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #168]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	ldr	x1, [sp, #160]
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L2414bc
L2411dc:
	tbz	w22, #0, L2411ec
	mov	x0, x25
	bl	sub_23db44
	b	L241214
L2411ec:
	adrp	x8, #1994752
	ldr	x0, [x8, #2664]
	cmp	w27, #0
	adrp	x8, #1724416  // str "checkmark.seal.fill"
	add	x8, x8, #0
	adrp	x9, #1720320  // str "minus.circle.fill"
	add	x9, x9, #3872
	csel	x2, x9, x8, ne
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
L241214:
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x23
	ldr	x21, [sp, #280]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #216]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	cmp	x26, #0
	cset	w19, eq
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w27, L2412b4
	adrp	x8, #1994752
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w21, #1
	str	x0, [sp, #88]
	b	L2412bc
L2412b4:
	mov	w21, #0
	ldr	x19, [sp, #72]
L2412bc:
	mov	x0, x23
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #200]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	cbz	w21, L2412f4
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L2412f4:
	mov	x0, x25
	bl	sub_23b650
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	w22, L241328
	cbz	x26, L241378
	mov	w25, #0
	mov	w24, #0
	mov	w21, #0
	mov	w28, #0
	mov	x22, x19
	b	L2413cc
L241328:
	cbz	w27, L241350
	adrp	x0, #1863680  // str "\u041d\u0435 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e"
	add	x0, x0, #992
	bl	sub_38ac0
	mov	w25, #0
	mov	w24, #0
	mov	w28, #0
	mov	w21, #1
	str	x0, [sp, #80]
	b	L2413c4
L241350:
	cbz	x26, L2413a4
	adrp	x0, #1863680  // str "\u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e"
	add	x0, x0, #1024
	bl	sub_38ac0
	mov	w25, #0
	mov	w21, #0
	mov	w28, #0
	mov	w24, #1
	str	x0, [sp, #56]
	b	L2413c4
L241378:
	adrp	x0, #1863680  // str "\ud83d\uddbc "
	add	x0, x0, #960
	ldr	x1, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	w25, #0
	mov	w24, #0
	mov	w21, #0
	mov	w28, #1
	str	x0, [sp, #64]
	b	L2413c4
L2413a4:
	adrp	x0, #1863680  // str "\u2705 \u0420\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u043e\u0432\u0430\u043d\u043e"
	add	x0, x0, #1056
	bl	sub_38ac0
	mov	w24, #0
	mov	w21, #0
	mov	w28, #0
	mov	w25, #1
	str	x0, [sp, #48]
L2413c4:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
L2413cc:
	mov	x0, x23
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #192]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	cbnz	w25, L241504
	cbnz	w24, L241510
L241400:
	cbz	w21, L24140c
L241404:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L24140c:
	ldr	x24, [sp, #112]
	cbz	w28, L24141c
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L24141c:
	adrp	x21, #1994752
	ldr	x0, [x21, #2696]
	ldr	x25, [sp, #184]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #176]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, #2696]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #168]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	ldr	x1, [sp, #160]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x28, [sp, #104]
L2414bc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x26, [sp, #296]
	mov	x0, x26
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.lo	L240ee0
	b	L241520
L241504:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	cbz	w24, L241400
L241510:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	cbnz	w21, L241404
	b	L24140c
L241520:
	adrp	x8, #1994752
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #1712128  // str "feature.m3Profile"
	add	x2, x2, #2944
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w20, #0, L2415f0
	adrp	x1, #1863680  // str "TTKProfileAdvancedSectionView"
	add	x1, x1, #1088
	ldr	x0, [sp, #120]
	mov	w2, #8
	bl	sub_243d4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1994752
	ldr	x0, [x8, #2824]
	adrp	x8, #1970176
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #1970176
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L2415e8
	adrp	x8, #1974272
	ldr	x24, [x8, #1464]  // sel isHidden
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2415e8
	adrp	x8, #1970176
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #24.00000000
	fcmp	d3, d0
	b.ge	L241f30
L2415e8:
	mov	x0, x19
	bl	imp_objc_release
L2415f0:
	ldr	x8, [sp, #312]
	cmp	x8, #0
	cset	w21, eq
	adrp	x8, #2019328
	ldr	x1, [x8, #176]
	ldr	x22, [sp, #144]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1974272
	ldr	x19, [x8, #648]  // sel doubleValue
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x20
	bl	imp_objc_release
	ldr	w8, [sp, #28]
	eor	w8, w8, #0x1
	orr	w8, w21, w8
	tbnz	w8, #0, L241928
	adrp	x8, #2019328
	ldr	x1, [x8, #184]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	fmov	d0, #1.00000000
	fadd	d10, d8, d0
	mov	x0, x20
	bl	imp_objc_release
	fcmp	d9, d10
	b.le	L241928
	adrp	x8, #1970176
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #656]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	add	x2, sp, #624
	add	x3, sp, #1408
	str	x0, [sp, #280]
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #312]
	cbz	x0, L241900
	fsub	d0, d10, d8
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d0, d0, d1
	fmov	d1, #6.00000000
	fadd	d8, d0, d1
	fmov	d0, #-16.00000000
	fadd	d14, d9, d0
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	str	x8, [sp, #288]
	adrp	x8, #1617920
	ldr	x8, [x8, #536]
	ldr	d9, [x8]
	fmov	d10, #16.00000000
	fmov	d11, #13.00000000
	fmov	d12, #28.00000000
	fmov	d15, #8.00000000
L24172c:
	mov	x20, #0
	adrp	x8, #1970176
	ldr	x21, [x8, #3232]  // sel bodyFontOfSize:weight:
	adrp	x8, #1978368
	ldr	x22, [x8, #2312]  // sel label
	adrp	x8, #1970176
	ldr	x23, [x8, #3056]  // sel setFont:
	adrp	x8, #1978368
	ldr	x24, [x8, #1168]  // sel setBounds:
	adrp	x8, #1994752
	ldr	x25, [x8, #1976]  // sel fitWidth
	adrp	x8, #1974272
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp, #272]
	adrp	x8, #1970176
	ldr	x9, [x8, #3032]  // sel addSubview:
	nop
	ldr	x8, [x8, #3120]
	str	x8, [sp, #256]
	adrp	x8, #1974272
	ldr	x8, [x8, #1248]  // sel removeFromSuperview
	stp	x9, x8, [sp, #240]
L241784:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	ldr	x9, [sp, #288]
	cmp	x8, x9
	b.eq	L2417a0
	ldr	x0, [sp, #280]
	bl	imp_objc_enumerationMutation
L2417a0:
	ldr	x8, [sp, #632]
	ldr	x19, [x8, x20, lsl #3]
	adrp	x8, #1994752
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x8, #4636737291354636288
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x19
	mov	x1, x24
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	fsub	d1, d14, d10
	fcmp	d0, d1
	fcsel	d13, d0, d1, mi
	mov	x8, #4630263366890291200
	fmov	d0, x8
	fcmp	d13, d0
	b.pl	L241874
	mov	x0, x19
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	b	L2418cc
L241874:
	mov	x0, x19
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	cmp	x26, x0
	b.eq	L2418a8
	ldr	x1, [sp, #240]
	mov	x2, x19
	bl	imp_objc_msgSend
L2418a8:
	mov	x0, x19
	ldr	x1, [sp, #256]
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	fadd	d0, d13, d15
	fadd	d10, d10, d0
L2418cc:
	ldr	x26, [sp, #296]
	add	x20, x20, #1
	ldr	x8, [sp, #312]
	cmp	x20, x8
	b.lo	L241784
	add	x2, sp, #624
	add	x3, sp, #1408
	ldr	x0, [sp, #280]
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #312]
	cbnz	x0, L24172c
L241900:
	ldr	x20, [sp, #280]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #144]
	mov	x0, x19
	mov	x1, x20
	bl	sub_243fd4
	mov	x0, x19
	bl	sub_2442d8
	b	L2432bc
L241928:
	adrp	x1, #1708032
	add	x1, x1, #3600
	ldr	x19, [sp, #120]
	mov	x0, x19
	mov	w2, #12
	bl	sub_2444b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	xzr, [sp, #272]
	adrp	x23, #1974272
	str	x0, [sp, #112]
	cbz	x0, L241a04
	mov	x22, x0
	cmp	x0, x19
	b.eq	L241a1c
	adrp	x8, #1970176
	ldr	x19, [x8, #3008]  // sel bounds
	ldr	x20, [x23, #1408]
	fmov	d9, #26.00000000
	mov	x24, #4631952216750555136
	fmov	d10, #10.00000000
	ldr	x21, [sp, #112]
L241984:
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d3, d9
	fmov	d0, x24
	fccmp	d3, d0, #2, ge
	b.hi	L2419c8
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	ldr	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	fadd	d0, d2, d10
	fcmp	d8, d0
	b.gt	L241a0c
L2419c8:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L2419fc
	mov	x21, x22
	ldr	x8, [sp, #120]
	cmp	x22, x8
	b.ne	L241984
L2419fc:
	str	xzr, [sp, #272]
	b	L241a1c
L241a04:
	mov	x22, x0
	b	L241a1c
L241a0c:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #272]
L241a1c:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x24, [x23, #1408]
	ldr	x19, [sp, #272]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x19, L241c4c
	cbz	x20, L241c4c
	str	x24, [sp, #184]
	adrp	x8, #1974272
	ldr	x19, [x8, #160]  // sel frame
	ldr	x0, [sp, #272]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v10.16b, v3.16b
	bl	imp_CGRectGetMaxX
	fmov	d1, #8.00000000
	fadd	d8, d0, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMidY
	mov	v9.16b, v0.16b
	mov	x8, #4630263366890291200
	str	x8, [sp, #312]
	adrp	x8, #1970176
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	str	d2, [sp, #288]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #592]
	adrp	x8, #1974272
	ldr	x1, [x8, #1304]  // sel subviews
	str	x20, [sp, #192]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #560
	add	x3, sp, #1280
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L241c24
	mov	x21, x0
	ldr	x8, [sp, #576]
	ldr	x26, [x8]
	adrp	x27, #1998848
	fmov	d14, #6.00000000
L241b0c:
	mov	x28, #0
	adrp	x8, #1974272
	ldr	x22, [x8, #1464]  // sel isHidden
	adrp	x8, #1970176
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
L241b28:
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L241b40
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L241b40:
	ldr	x8, [sp, #568]
	ldr	x25, [x8, x28, lsl #3]
	ldr	x8, [sp, #272]
	cmp	x8, x25
	b.eq	L241bf8
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L241bf8
	ldr	x0, [x27, #1104]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L241bf8
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	fabd	d0, d0, d9
	fcmp	d0, d14
	b.pl	L241bf8
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	mov	v15.16b, v0.16b
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v10.16b
	bl	imp_CGRectGetMaxX
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
	fcmp	d15, d0
	b.lt	L241bf8
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #8.00000000
	fadd	d0, d0, d1
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
L241bf8:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L241b28
	add	x2, sp, #560
	add	x3, sp, #1280
	mov	x0, x20
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L241b0c
L241c24:
	ldr	d0, [sp, #312]
	fminnm	d10, d10, d0
	ldr	d0, [sp, #288]
	fmov	d1, #-8.00000000
	fadd	d15, d0, d1
	mov	x0, x20
	bl	imp_objc_release
	str	wzr, [sp, #280]
	ldr	x26, [sp, #296]
	b	L242ed0
L241c4c:
	adrp	x1, #1708032
	add	x1, x1, #3632
	ldr	x19, [sp, #120]
	mov	x0, x19
	mov	w2, #10
	bl	sub_2444b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L241c78
	str	wzr, [sp, #280]
	b	L2423c0
L241c78:
	str	x0, [sp, #312]
	mov	x0, x19
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L24230c
	adrp	x8, #1970176
	ldr	x22, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x23, [x8, #2776]
	adrp	x8, #1974272
	adrp	x25, #1724416  // str "user"
	add	x25, x25, #1920
	ldr	x27, [x8, #1592]
	adrp	x28, #1794048  // str "userModel"
	add	x28, x28, #3744
	adrp	x8, #1863680  // str "profileUser"
	add	x8, x8, #640
	movi	v0.16b, #0
	adrp	x9, #1994752
	stp	x22, x19, [sp, #240]
	stp	x24, x20, [sp, #184]
	str	x23, [sp, #280]
	str	x27, [sp, #232]
L241cd8:
	stp	q0, q0, [sp, #864]
	stp	q0, q0, [sp, #832]
	stp	x25, x28, [x29, #-184]
	stur	x8, [x29, #-168]
	ldr	x0, [x9, #2592]
	sub	x2, x29, #184
	mov	x1, x22
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #832
	add	x3, sp, #1792
	str	x0, [sp, #288]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L241e6c
	ldr	x8, [sp, #848]
	ldr	x25, [x8]
L241d28:
	mov	x20, #0
	adrp	x8, #1970176
	ldr	x28, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x24, [x8, #2928]
	nop
	ldr	x22, [x8, #2936]
	nop
	ldr	x27, [x8, #2944]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L241d54:
	ldr	x8, [sp, #848]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L241d6c
	ldr	x0, [sp, #288]
	bl	imp_objc_enumerationMutation
L241d6c:
	ldr	x8, [sp, #840]
	ldr	x21, [x8, x20, lsl #3]
	mov	x0, x21
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L241dcc
	mov	x0, x19
	mov	x1, x21
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L241dd8
	mov	x0, x23
	adrp	x1, #1744896  // str "nickname"
	add	x1, x1, #3136
	bl	sub_23cdc0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L241ddc
L241dcc:
	mov	x21, #0
	mov	x23, #0
	b	L241ddc
L241dd8:
	mov	x21, #0
L241ddc:
	adrp	x8, #1994752
	ldr	x0, [x8, #2632]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L241e10
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, L241eb8
L241e10:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x26, x20
	b.ne	L241d54
	add	x2, sp, #832
	add	x3, sp, #1792
	ldp	x23, x0, [sp, #280]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L241d28
	mov	x21, x19
	ldr	x26, [sp, #296]
	ldp	x24, x20, [sp, #184]
	ldp	x27, x22, [sp, #232]
	adrp	x25, #1724416  // str "user"
	add	x25, x25, #1920
	adrp	x28, #1794048  // str "userModel"
	add	x28, x28, #3744
	b	L241e70
L241e6c:
	mov	x21, x19
L241e70:
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1863680  // str "profileUser"
	add	x8, x8, #640
	movi	v0.16b, #0
	adrp	x9, #1994752
	cbnz	x19, L241cd8
	mov	x0, #0
	ldr	x19, [sp, #248]
	b	L242310
L241eb8:
	adrp	x8, #1994752
	ldr	x0, [x8, #2736]
	adrp	x8, #1970176
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #1970176
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x26, [sp, #296]
	ldp	x24, x20, [sp, #184]
	ldr	x19, [sp, #248]
	b	L242320
L241f30:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d0, #-4.00000000
	fadd	d0, d3, d0
	fmov	d1, #28.00000000
	fmin	d8, d0, d1
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	d0, d3, d8
	fmov	d1, #0.50000000
	fmul	d9, d0, d1
	adrp	x8, #1970176
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	str	x20, [sp, #208]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #1974272
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	fmov	d0, xzr
	str	x19, [sp, #272]
	mov	x0, x19
	str	x1, [sp, #312]
	str	d9, [sp, #200]
	mov	v1.16b, v9.16b
	mov	v3.16b, v8.16b
	ldr	x20, [sp, #120]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v14.16b, v3.16b
	adrp	x8, #1994752
	ldr	x19, [x8, #2784]
	adrp	x8, #1974272
	ldr	x22, [x8, #1304]  // sel subviews
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #1982464
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	adrp	x9, #1970176
	cbz	x0, L242670
	str	x22, [sp, #248]
	stp	d10, d9, [sp, #280]
	mov	w25, #0
	adrp	x8, #1966080
	ldr	x19, [x8, #3560]  // sel firstObject
	adrp	x8, #1970176
	ldr	x22, [x8, #1032]  // sel removeObjectAtIndex:
	nop
	ldr	x27, [x8, #1472]
	nop
	ldr	x20, [x8, #1552]
	nop
	ldr	x8, [x8, #1504]
	str	x8, [sp, #232]
	nop
	ldr	d0, #124344
	fmul	d13, d11, d0
	adrp	x8, #1970176
	ldr	x10, [x8, #1480]  // sel convertPoint:toView:
	ldr	x8, [x9, #232]
	stp	x8, x10, [sp, #152]
	fmov	d0, #16.00000000
	str	d0, [sp, #216]
	nop
	ldr	d12, #124388
	fmov	d15, #20.00000000
L242094:
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	mov	x1, x22
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L2420f4
L2420cc:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cmp	w25, #598
	b.hi	L242678
	add	w25, w25, #1
	cbnz	x0, L242094
	b	L242678
L2420f4:
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x8, [sp, #272]
	cmp	x8, x26
	b.eq	L2420cc
	fcmp	d0, d12
	b.mi	L2420cc
	mov	x0, x26
	mov	x1, x20
	ldr	x2, [sp, #272]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2420cc
	adrp	x8, #1994752
	ldr	x0, [x8, #1104]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L2420cc
	adrp	x8, #1990656
	ldr	x0, [x8, #3056]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L242194
	adrp	x8, #1990656
	ldr	x0, [x8, #2656]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L2422c8
L242194:
	mov	x0, x26
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x1, [sp, #312]
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	fcmp	d2, d15
	b.mi	L2420cc
	mov	v10.16b, v2.16b
	fcmp	d2, d13
	b.gt	L2420cc
	str	d13, [sp, #224]
	stp	d1, d0, [sp, #176]
	mov	v2.16b, v10.16b
	str	d3, [sp, #168]
	bl	imp_CGRectGetMaxY
	mov	v13.16b, v0.16b
	ldp	d15, d9, [sp, #280]
	mov	v0.16b, v9.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMinY
	fmov	d1, #4.00000000
	fadd	d0, d0, d1
	fcmp	d13, d0
	b.ls	L2422bc
	ldp	d1, d0, [sp, #176]
	mov	v2.16b, v10.16b
	ldr	d3, [sp, #168]
	bl	imp_CGRectGetMinY
	mov	v13.16b, v0.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMaxY
	fmov	d1, #-4.00000000
	fadd	d0, d0, d1
	fcmp	d13, d0
	b.ge	L2422bc
	str	x20, [sp, #192]
	ldp	d1, d0, [sp, #176]
	mov	v2.16b, v10.16b
	ldr	d3, [sp, #168]
	bl	imp_CGRectGetMaxX
	fmov	d1, xzr
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #160]
	ldr	x20, [sp, #272]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	x0, x20
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	fsub	d9, d10, d0
	ldp	d0, d13, [sp, #216]
	fcmp	d9, d0
	fmov	d15, #20.00000000
	b.le	L242304
	mov	x0, x20
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	fmov	d0, #0.75000000
	fmul	d0, d2, d0
	fcmp	d9, d0
	ldr	x20, [sp, #192]
	b.pl	L2420cc
	fmov	d0, #8.00000000
	fadd	d0, d9, d0
	str	d0, [sp, #216]
	b	L2420cc
L2422bc:
	ldr	d13, [sp, #224]
	fmov	d15, #20.00000000
	b	L2420cc
L2422c8:
	mov	x0, x26
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x20, [sp, #192]
	mov	x20, x0
	mov	x0, x28
	ldr	x1, [sp, #232]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x20, [sp, #192]
	bl	imp_objc_release
	b	L2420cc
L242304:
	ldr	x20, [sp, #192]
	b	L2420cc
L24230c:
	mov	x0, x19
L242310:
	bl	imp_objc_release
	mov	x22, #0
	adrp	x8, #1966080
	ldr	x27, [x8, #2944]  // sel length
L242320:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L2423a4
	adrp	x8, #1613824
	ldr	x8, [x8, #768]
	str	x8, [sp, #520]
	nop
	ldr	d0, #123640
	str	d0, [sp, #528]
	adr	x8, #9444
	nop
	adrp	x9, #1703936
	add	x9, x9, #3664
	str	x8, [sp, #536]
	str	x9, [sp, #544]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #552]
	add	x1, sp, #520
	mov	x0, x19
	mov	w2, #12
	bl	sub_2444b4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #552]
	bl	imp_objc_release
	b	L2423a8
L2423a4:
	mov	x19, #0
L2423a8:
	cmp	x19, #0
	cset	w8, ne
	str	w8, [sp, #280]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
L2423c0:
	str	x0, [sp, #312]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L2424a4
	adrp	x8, #1966080
	ldr	x19, [x8, #3008]  // sel bounds
	mov	x20, #4641240890982006784
	mov	x23, x25
L24240c:
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [sp, #120]
	cmp	x0, x8
	b.eq	L2424ac
	mov	x22, x0
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, x20
	fcmp	d8, d0
	b.pl	L2424bc
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x25, x23
	cbnz	x0, L24240c
	mov	x25, x23
	b	L2424b4
L2424a4:
	mov	x23, x25
	b	L2424b4
L2424ac:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
L2424b4:
	mov	x0, x21
	bl	imp_objc_release
L2424bc:
	ldr	x19, [sp, #312]
	cbz	x19, L2425b0
	cbz	x23, L2425b0
	adrp	x8, #1966080
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	str	x1, [sp, #232]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x21, #1966080
	adrp	x28, #1966080
	ldr	w8, [sp, #280]
	cbz	w8, L242668
	adrp	x8, #1990656
	ldr	x0, [x8, #2656]
	ldr	x1, [x21, #2928]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x28, #2936]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L242668
	mov	x20, x21
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #1970176
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #9218868437227405311
	fmov	d0, x8
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	fcmp	d8, d0
	fcsel	d13, d8, d0, mi
	adrp	x8, #1982464
	ldr	x21, [x8, #1760]  // sel textAlignment
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L242ae8
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fsub	d1, d8, d13
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fadd	d12, d1, d0
	b	L242b20
L2425b0:
	mov	x25, x23
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #448
	add	x3, sp, #1152
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L242650
	mov	x21, x0
	ldr	x8, [sp, #464]
	ldr	x20, [x8]
	adrp	x23, #1970176
L2425f4:
	mov	x24, #0
	ldr	x22, [x23, #1248]
L2425fc:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L242614
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L242614:
	ldr	x8, [sp, #456]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x22
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x21
	b.lo	L2425fc
	add	x2, sp, #448
	add	x3, sp, #1152
	mov	x0, x19
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L2425f4
L242650:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	mov	x19, x25
	b	L2432a4
L242668:
	mov	v13.16b, v8.16b
	b	L242b2c
L242670:
	fmov	d0, #16.00000000
	str	d0, [sp, #216]
L242678:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #1990656
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #752]
	stp	q0, q0, [sp, #784]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	add	x2, sp, #752
	add	x3, sp, #1664
	str	x0, [sp, #224]
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	d14, [sp, #216]
	ldr	x22, [sp, #272]
	str	x0, [sp, #312]
	cbz	x0, L2428bc
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	str	x8, [sp, #240]
	adrp	x8, #1613824
	ldr	x8, [x8, #536]
	ldr	d10, [x8]
	mov	x8, #4636737291354636288
	fmov	d11, x8
	fmov	d12, #13.00000000
	nop
	ldr	d15, #123032
	fmov	d9, #8.00000000
	ldr	d14, [sp, #216]
L24270c:
	mov	x24, #0
	adrp	x8, #1966080
	ldr	x9, [x8, #3232]  // sel bodyFontOfSize:weight:
	adrp	x8, #1974272
	ldr	x8, [x8, #2312]  // sel label
	stp	x8, x9, [sp, #280]
	adrp	x8, #1966080
	ldr	x26, [x8, #3056]  // sel setFont:
	adrp	x8, #1974272
	ldr	x27, [x8, #1168]  // sel setBounds:
	adrp	x8, #1990656
	ldr	x28, [x8, #1976]  // sel fitWidth
	adrp	x8, #1970176
	ldr	x20, [x8, #1408]  // sel superview
	adrp	x8, #1966080
	ldr	x8, [x8, #3032]  // sel addSubview:
	str	x8, [sp, #232]
	adrp	x8, #1966080
	ldr	x19, [x8, #3936]  // sel addObject:
L242758:
	ldr	x8, [sp, #768]
	ldr	x8, [x8]
	ldr	x9, [sp, #240]
	cmp	x8, x9
	b.eq	L242774
	ldr	x0, [sp, #224]
	bl	imp_objc_enumerationMutation
L242774:
	ldr	x8, [sp, #760]
	ldr	x21, [x8, x24, lsl #3]
	adrp	x8, #1990656
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #288]
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x21
	mov	x1, x27
	mov	v2.16b, v11.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	fmin	d13, d0, d15
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	ldr	x8, [sp, #272]
	cmp	x22, x8
	mov	x22, x8
	b.eq	L242858
	mov	x0, x22
	ldr	x1, [sp, #232]
	mov	x2, x21
	bl	imp_objc_msgSend
L242858:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x21
	mov	x1, x27
	mov	v2.16b, v13.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [sp, #248]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	fadd	d0, d13, d9
	fadd	d14, d14, d0
	add	x24, x24, #1
	ldr	x8, [sp, #312]
	cmp	x24, x8
	b.lo	L242758
	add	x2, sp, #752
	add	x3, sp, #1664
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #312]
	cbnz	x0, L24270c
L2428bc:
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldp	x0, x1, [sp, #248]
	bl	imp_objc_msgSend
	fmov	d0, #-16.00000000
	fadd	d0, d14, d0
	cmp	x0, #0
	fmov	d1, xzr
	fcsel	d10, d1, d0, eq
	adrp	x20, #2015232
	ldr	x1, [x20, #168]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #1970176
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	fabd	d0, d10, d11
	fmov	d1, #0.50000000
	fcmp	d0, d1
	ldr	x26, [sp, #296]
	ldr	x27, [sp, #208]
	ldr	d12, [sp, #200]
	b.le	L2429e0
	fsub	d9, d10, d11
	adrp	x8, #1974272
	ldr	x1, [x8, #3048]  // sel contentInset
	mov	x0, x22
	bl	imp_objc_msgSend
	fadd	d11, d9, d1
	adrp	x8, #1974272
	ldr	x1, [x8, #1520]  // sel setContentInset:
	mov	x0, x22
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	ldr	x19, [x8, #232]  // sel contentOffset
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.hi	L24299c
	fneg	d11, d11
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #1970176
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	mov	x0, x22
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
L24299c:
	ldr	x19, [x20, #168]
	adrp	x8, #1990656
	ldr	x0, [x8, #2576]
	adrp	x8, #1966080
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	mov	x1, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
L2429e0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #688]
	ldr	x0, [sp, #248]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #688
	add	x3, sp, #1536
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L242ab8
	mov	x20, x0
	ldr	d0, [sp, #216]
	fsub	d10, d0, d10
	ldr	x8, [sp, #704]
	ldr	x23, [x8]
	adrp	x24, #1966080
	fmov	d9, #8.00000000
L242a2c:
	mov	x25, #0
	ldr	x21, [x24, #3120]
L242a34:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L242a4c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L242a4c:
	ldr	x8, [sp, #696]
	ldr	x22, [x8, x25, lsl #3]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v12.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	fadd	d0, d2, d9
	fadd	d10, d10, d0
	add	x25, x25, #1
	cmp	x25, x20
	b.lo	L242a34
	add	x2, sp, #688
	add	x3, sp, #1536
	mov	x0, x19
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L242a2c
L242ab8:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x20, [sp, #272]
	mov	x0, x20
	mov	x1, x19
	bl	sub_243fd4
	mov	x0, x20
	bl	sub_2442d8
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L2432b8
L242ae8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	cmp	x0, #2
	b.ne	L242b18
	bl	imp_CGRectGetMaxX
	fsub	d12, d0, d13
	b	L242b20
L242b18:
	bl	imp_CGRectGetMinX
	mov	v12.16b, v0.16b
L242b20:
	mov	x21, x20
	mov	x0, x19
	bl	imp_objc_release
L242b2c:
	stp	x24, x23, [sp, #184]
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v9.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	fmov	d1, #6.00000000
	fadd	d8, d0, d1
	movi	v0.16b, #0
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #416]
	adrp	x8, #1970176
	ldr	x1, [x8, #1304]  // sel subviews
	str	x25, [sp, #224]
	mov	x0, x25
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #384
	add	x3, sp, #1024
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L242d00
	mov	x22, x0
	ldr	x8, [sp, #400]
	ldr	x24, [x8]
	adrp	x20, #1994752
	fmov	d15, #9.00000000
L242bc0:
	mov	x27, #0
	adrp	x8, #1970176
	ldr	x25, [x8, #1464]  // sel isHidden
	ldr	x23, [x21, #2928]
	ldr	x21, [x28, #2936]
	nop
	ldr	x8, [x8, #1552]
	str	x8, [sp, #288]
	adrp	x8, #1970176
	ldr	x28, [x8, #160]  // sel frame
L242be8:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L242c00
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L242c00:
	ldr	x8, [sp, #392]
	ldr	x26, [x8, x27, lsl #3]
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L242cc8
	ldr	x0, [x20, #1104]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L242cc8
	ldr	w8, [sp, #280]
	cbz	w8, L242c5c
	ldr	x0, [sp, #312]
	cmp	x0, x26
	b.eq	L242cc8
	ldr	x1, [sp, #288]
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L242cc8
L242c5c:
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	fabd	d0, d0, d9
	fcmp	d0, d15
	b.pl	L242cc8
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinX
	mov	v14.16b, v0.16b
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fcmp	d14, d0
	b.lt	L242cc8
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #6.00000000
	fadd	d0, d0, d1
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
L242cc8:
	add	x27, x27, #1
	cmp	x27, x22
	ldr	x26, [sp, #296]
	b.lo	L242be8
	add	x2, sp, #384
	add	x3, sp, #1024
	mov	x0, x19
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x28, #1966080
	adrp	x21, #1966080
	cbnz	x0, L242bc0
L242d00:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	adrp	x0, #1859584  // str "CLDBadgeView"
	add	x0, x0, #1184
	bl	imp_NSClassFromString
	mov	x22, x0
	adrp	x8, #1990656
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #8]
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cbz	x22, L242eb4
	cbz	x0, L242eb4
	mov	w20, #0
	adrp	x8, #1966080
	ldr	x24, [x8, #3560]  // sel firstObject
	adrp	x8, #1970176
	ldr	x25, [x8, #1032]  // sel removeObjectAtIndex:
	ldr	x27, [x28, #2936]
	nop
	ldr	x28, [x8, #1464]
	nop
	ldr	x8, [x8, #1472]
	str	x8, [sp, #288]
	adrp	x8, #1970176
	ldr	x21, [x8, #1504]  // sel addObjectsFromArray:
	nop
	ldr	d15, #121056
L242d94:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x25
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L242e5c
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L242e5c
	mov	x0, x23
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	fcmp	d0, d15
	b.le	L242e5c
	mov	x0, x23
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #232]
	ldr	x2, [sp, #192]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v3.16b
	bl	imp_CGRectGetMidY
	fabd	d0, d0, d9
	fmov	d1, #14.00000000
	fcmp	d0, d1
	b.pl	L242e90
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMaxX
	fmov	d1, #6.00000000
	fadd	d0, d0, d1
	fcmp	d8, d0
	fcsel	d8, d0, d8, mi
	b	L242e90
L242e5c:
	mov	x0, x23
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x26, [sp, #296]
	bl	imp_objc_release
L242e90:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	cmp	w20, #398
	b.hi	L242eb4
	add	w20, w20, #1
	cbnz	x0, L242d94
L242eb4:
	fmov	d0, #-6.00000000
	fadd	d15, d10, d0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	fmov	d10, #24.00000000
L242ed0:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	ldr	x0, [sp, #128]
	bl	imp_objc_retain
	add	x2, sp, #320
	add	x3, sp, #896
	str	x0, [sp, #248]
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #312]
	cbz	x0, L243288
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	str	x8, [sp, #288]
	fmov	d0, #30.00000000
	fcmp	d10, d0
	fmov	d0, #12.00000000
	fmov	d1, #14.00000000
	fcsel	d11, d1, d0, ge
	adrp	x8, #1613824
	ldr	x8, [x8, #536]
	ldr	d12, [x8]
	mov	x8, #4636737291354636288
	fmov	d13, x8
	fmov	d0, #-0.50000000
	fmul	d0, d10, d0
	fadd	d0, d9, d0
	frinta	d9, d0
	ldr	w8, [sp, #280]
	eor	w8, w8, #0x1
	str	w8, [sp, #280]
L242f54:
	mov	x21, #0
	adrp	x8, #1966080
	ldr	x24, [x8, #3232]  // sel bodyFontOfSize:weight:
	adrp	x8, #1974272
	ldr	x19, [x8, #2312]  // sel label
	adrp	x8, #1966080
	ldr	x22, [x8, #3056]  // sel setFont:
	adrp	x8, #1990656
	ldr	x25, [x8, #1976]  // sel fitWidth
	adrp	x8, #1982464
	ldr	x9, [x8, #1064]  // sel icon
	adrp	x8, #1966080
	ldr	x8, [x8, #3592]  // sel image
	stp	x8, x9, [sp, #232]
	adrp	x8, #1970176
	ldr	x9, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #2304]
	str	x8, [sp, #176]
	adrp	x8, #1966080
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	stp	x9, x8, [sp, #160]
	adrp	x8, #1966080
	ldr	x9, [x8, #3192]  // sel setText:
	adrp	x8, #1974272
	ldr	x8, [x8, #1168]  // sel setBounds:
	stp	x8, x9, [sp, #216]
	adrp	x8, #1966080
	ldr	x8, [x8, #3032]  // sel addSubview:
	str	x8, [sp, #152]
	adrp	x8, #1966080
	ldr	x9, [x8, #3120]  // sel setFrame:
	adrp	x8, #1970176
	ldr	x8, [x8, #1248]  // sel removeFromSuperview
	stp	x8, x9, [sp, #200]
L242fe0:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	ldr	x9, [sp, #288]
	cmp	x8, x9
	b.eq	L242ffc
	ldr	x0, [sp, #248]
	bl	imp_objc_enumerationMutation
L242ffc:
	ldr	x8, [sp, #328]
	ldr	x20, [x8, x21, lsl #3]
	adrp	x8, #1986560
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	fadd	d0, d8, d0
	fcmp	d0, d15
	cset	w8, le
	ldr	w9, [sp, #280]
	orr	w8, w9, w8
	tbnz	w8, #0, L2431e4
	mov	x0, x20
	ldr	x26, [sp, #240]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L243124
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbnz	w26, L243134
	mov	w27, #0
	adrp	x23, #1703936  // str ""
	add	x23, x23, #2368
	b	L243178
L243124:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L243134:
	mov	x0, x20
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	ldr	x1, [sp, #168]
	adrp	x2, #1851392  // str "rec"
	add	x2, x2, #1632
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #1855488  // str "\ud83d\ude07"
	add	x8, x8, #1248
	adrp	x9, #1855488  // str "\u2705"
	add	x9, x9, #1216
	csel	x23, x9, x8, ne
	mov	w27, #1
L243178:
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #224]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	cbz	w27, L2431b0
	ldr	x0, [sp, #256]
	bl	imp_objc_release
L2431b0:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	ldr	x1, [sp, #216]
	mov	v2.16b, v13.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	fadd	d0, d8, d0
	ldr	x26, [sp, #296]
L2431e4:
	fcmp	d0, d15
	b.le	L2431fc
	mov	x0, x20
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	b	L243258
L2431fc:
	mov	x0, x20
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	cmp	x23, x0
	b.eq	L243230
	ldr	x1, [sp, #152]
	mov	x2, x20
	bl	imp_objc_msgSend
L243230:
	mov	x0, x20
	ldr	x1, [sp, #208]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v14.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fmov	d0, #6.00000000
	fadd	d0, d14, d0
	fadd	d8, d8, d0
L243258:
	add	x21, x21, #1
	ldr	x8, [sp, #312]
	cmp	x21, x8
	b.lo	L242fe0
	add	x2, sp, #320
	add	x3, sp, #896
	ldr	x0, [sp, #248]
	ldr	x1, [sp, #264]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #312]
	cbnz	x0, L242f54
L243288:
	ldr	x20, [sp, #248]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #192]
	mov	x0, x19
	mov	x1, x20
	bl	sub_243fd4
L2432a4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
L2432b8:
	bl	imp_objc_release
L2432bc:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L2432c4:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1609728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L243334
	add	sp, sp, #2032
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
L243334:
	bl	imp___stack_chk_fail
	b	L243340
	b	L243348
L243340:
	ldr	x26, [sp, #296]
	b	L243348
L243348:
	cmp	w1, #1
	b.ne	L243368
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L240cf4
L243368:
	bl	imp__Unwind_Resume
	brk	#0x1
