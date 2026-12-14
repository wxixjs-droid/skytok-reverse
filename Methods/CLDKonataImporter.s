// @function 1cdd8c CLDKonataImporter -finish: v24@0:8@16
CLDKonataImporter_finish__1cdd8c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #120]  // sel done
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4698112
	ldr	x0, [x8, #2560]
	str	xzr, [x8, #2560]
	bl	imp_objc_release
	adrp	x8, #2093056
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #600128
	str	d0, [sp, #8]
	adr	x8, #116
	nop
	adrp	x9, #2093056
	add	x9, x9, #2560
	stp	x8, x9, [sp, #16]
	stp	x21, x20, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2093056
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1cde98 CLDKonataImporter -documentPicker:didPickDocumentsAtURLs: v32@0:8@16@24
CLDKonataImporter_documentPicker_didPickDocumentsAtURLs__1cde98:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x21, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1cdfa8
	adrp	x8, #2469888
	ldr	x0, [x8, #3744]
	bl	imp_objc_alloc
	str	xzr, [sp, #88]
	adrp	x8, #2465792
	ldr	x1, [x8, #3400]  // sel initWithContentsOfURL:error:
	add	x3, sp, #88
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [sp, #88]
	bl	imp_objc_retain
	mov	x22, x0
	cbz	x20, L1cdfc0
	adrp	x8, #2453504
	ldr	x1, [x8, #720]  // sel duration
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #1277952
	ldr	d0, [x8, #3472]
	fcmp	d8, d0
	b.le	L1cdff0
	str	x22, [sp, #16]
	adrp	x8, #2469888
	ldr	x23, [x8, #2792]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x26, [x8, #2504]  // sel pathExtension
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1ce0c8
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w22, #1
	b	L1ce0d4
L1cdfa8:
	adrp	x8, #2465792
	ldr	x1, [x8, #3392]  // sel finish:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L1ce4e0
L1cdfc0:
	adrp	x0, #2244608  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u044d\u0442\u043e\u0442 \u0437\u0432\u0443\u043a"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2465792
	ldr	x1, [x8, #3392]  // sel finish:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	b	L1ce4c8
L1cdff0:
	adrp	x8, #2469888
	ldr	x0, [x8, #2776]
	adrp	x8, #2445312
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2191360  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x0, x23
	mov	x2, x24
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x0, #2310144  // str "sound."
	add	x0, x0, #928
	bl	sub_1ce6d4
	adrp	x8, #2449408
	ldr	x24, [x8, #2504]  // sel pathExtension
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1ce304
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	b	L1ce30c
L1ce0c8:
	mov	w22, #0
	adrp	x26, #2244608  // str "m4a"
	add	x26, x26, #1120
L1ce0d4:
	adrp	x8, #2441216
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2310144  // str "konata-src."
	add	x0, x0, #896
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x23
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	cbz	w22, L1ce154
	mov	x0, x26
	bl	imp_objc_release
L1ce154:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x22, #2465792
	ldr	x0, [x22, #2776]
	adrp	x8, #2441216
	ldr	x24, [x8, #3864]  // sel defaultManager
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x22, #2776]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2272]  // sel copyItemAtURL:toURL:error:
	mov	x2, x19
	mov	x3, x23
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	tbz	w25, #0, L1ce2c8
	adrp	x8, #2445312
	ldr	x1, [x8, #120]  // sel done
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2453504
	ldr	x1, [x8, #2352]  // sel host
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2449408
	ldr	x1, [x8, #2512]  // sel setDone:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4694016
	ldr	x0, [x8, #2560]
	str	xzr, [x8, #2560]
	bl	imp_objc_release
	adrp	x8, #2088960
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	nop
	ldr	d0, #599024
	adr	x8, #696
	nop
	str	d0, [sp, #40]
	adrp	x9, #2088960
	add	x9, x9, #2416
	stp	x8, x9, [sp, #48]
	str	x25, [sp, #64]
	mov	x0, x23
	bl	imp_objc_retain
	stp	x0, x24, [sp, #72]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x0, #2088960
	ldr	x0, [x0, #808]
	add	x1, sp, #32
	bl	imp_dispatch_async
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L1ce2f4
L1ce2c8:
	adrp	x0, #2240512  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u044d\u0442\u043e\u0442 \u0437\u0432\u0443\u043a"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #3392]  // sel finish:
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
L1ce2f4:
	ldr	x22, [sp, #16]
	mov	x0, x24
	bl	imp_objc_release
	b	L1ce4c8
L1ce304:
	adrp	x24, #2244608  // str "m4a"
	add	x24, x24, #1120
L1ce30c:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2310144  // str "sound."
	add	x0, x0, #928
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x0, #2191360  // str "konata"
	add	x0, x0, #2656
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	str	x22, [sp, #24]
	adrp	x8, #2453504
	ldr	x1, [x8, #2272]  // sel copyItemAtURL:toURL:error:
	add	x4, sp, #24
	mov	x0, x23
	mov	x2, x19
	mov	x3, x26
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x0, [sp, #24]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w28, #0, L1ce478
	adrp	x8, #2465792
	ldr	x0, [x8, #2568]
	adrp	x8, #2441216
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2183168  // str "konata.sound"
	add	x3, x3, #2784
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2465792
	ldr	x0, [x8, #2560]
	adrp	x8, #2441216
	ldr	x1, [x8, #2712]  // sel log:
	str	d8, [sp, #8]
	str	x25, [sp]
	adrp	x2, #2310144  // str "konata: own sound %@ (%.1f s)"
	add	x2, x2, #960
	bl	imp_objc_msgSend
	adrp	x8, #2465792
	ldr	x28, [x8, #2632]
	adrp	x0, #2310144  // str "\u0421\u0432\u043e\u0439 \u0437\u0432\u0443\u043a: %.1f \u0441"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d8, [sp]
	mov	x0, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #3392]  // sel finish:
	mov	x0, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	b	L1ce4a4
L1ce478:
	adrp	x0, #2240512  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0437\u0432\u0443\u043a"
	add	x0, x0, #1920
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2461696
	ldr	x1, [x8, #3392]  // sel finish:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L1ce4a4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x22, x27
L1ce4c8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1ce4e0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #208
	ret

// @function 1ce918 CLDKonataImporter -documentPickerWasCancelled: v24@0:8@16
CLDKonataImporter_documentPickerWasCancelled__1ce918:
	adrp	x8, #2461696
	ldr	x1, [x8, #3392]  // sel finish:
	mov	x2, #0
	b	imp_objc_msgSend

// @function 1ce928 CLDKonataImporter -done @?16@0:8
CLDKonataImporter_done_1ce928:
	mov	w2, #8
	mov	w3, #0
	b	imp_objc_getProperty

// @function 1ce934 CLDKonataImporter -setDone: v24@0:8@?16
CLDKonataImporter_setDone__1ce934:
	mov	w3, #8
	b	imp_objc_setProperty_nonatomic_copy

// @function 1ce93c CLDKonataImporter -host @16@0:8
CLDKonataImporter_host_1ce93c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	add	x0, x0, #16
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1ce954 CLDKonataImporter -setHost: v24@0:8@16
CLDKonataImporter_setHost__1ce954:
	mov	x1, x2
	add	x0, x0, #16
	b	imp_objc_storeWeak

// @function 1ce960 CLDKonataImporter -.cxx_destruct v16@0:8
CLDKonataImporter__cxx_destruct_1ce960:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #16
	bl	imp_objc_destroyWeak
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
