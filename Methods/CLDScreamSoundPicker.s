// @function 1df774 CLDScreamSoundPicker -documentPicker:didPickDocumentsAtURLs: v32@0:8@16@24
CLDScreamSoundPicker_documentPicker_didPickDocumentsAtURLs__1df774:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #120]  // sel done
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4624384
	ldr	x0, [x8, #2744]
	str	xzr, [x8, #2744]
	bl	imp_objc_release
	adrp	x0, #2170880  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u044d\u0442\u043e\u0442 \u0437\u0432\u0443\u043a"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x19, L1dfab8
	adrp	x8, #2396160
	ldr	x0, [x8, #3744]
	bl	imp_objc_alloc
	adrp	x8, #2392064
	ldr	x1, [x8, #3400]  // sel initWithContentsOfURL:error:
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	cbz	x0, L1dfab8
	str	x0, [sp, #8]
	adrp	x0, #2129920  // str "screamer"
	add	x0, x0, #128
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2396160
	ldr	x0, [x8, #2776]
	adrp	x8, #2371584
	ldr	x25, [x8, #3864]  // sel defaultManager
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #2336]  // sel createDirectoryAtURL:withIntermediateDirectories:attributes:error:
	mov	x22, x23
	mov	x2, x23
	mov	w3, #1
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2379776
	ldr	x24, [x8, #2504]  // sel pathExtension
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1df8f0
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	w23, #1
	b	L1df8fc
L1df8f0:
	mov	w23, #0
	adrp	x28, #2174976  // str "m4a"
	add	x28, x28, #1120
L1df8fc:
	adrp	x8, #2371584
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2240512  // str "sound."
	add	x0, x0, #928
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	w23, L1df934
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L1df934:
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2375680
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x23, x22
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x22, #2396160
	ldr	x0, [x22, #2776]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2375680
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x22, #2776]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2383872
	ldr	x1, [x8, #2272]  // sel copyItemAtURL:toURL:error:
	mov	x2, x19
	mov	x3, x26
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w27, L1dfa94
	adrp	x8, #2396160
	ldr	x0, [x8, #2568]
	adrp	x8, #2371584
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2371584
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2244608  // str "screamer.sound"
	add	x3, x3, #672
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x25, [x8, #2632]
	adrp	x0, #2240512  // str "\u0421\u0432\u043e\u0439 \u0437\u0432\u0443\u043a: %.1f \u0441"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2379776
	ldr	x1, [x8, #720]  // sel duration
	ldr	x22, [sp, #8]
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #1241088
	ldr	d1, [x8, #848]
	fminnm	d0, d0, d1
	adrp	x8, #2375680
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	mov	x0, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x21, x25
	b	L1dfa98
L1dfa94:
	ldr	x22, [sp, #8]
L1dfa98:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1dfab8:
	adrp	x8, #2019328
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #527224
	str	d0, [sp, #24]
	adr	x8, #136
	nop
	adrp	x9, #2019328
	add	x9, x9, #2560
	stp	x8, x9, [sp, #32]
	stp	x20, x21, [sp, #48]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2019328
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 1dfb74 CLDScreamSoundPicker -documentPickerWasCancelled: v24@0:8@16
CLDScreamSoundPicker_documentPickerWasCancelled__1dfb74:
	adrp	x8, #4624384
	ldr	x0, [x8, #2744]
	str	xzr, [x8, #2744]
	b	imp_objc_release

// @function 1dfb84 CLDScreamSoundPicker -done @?16@0:8
CLDScreamSoundPicker_done_1dfb84:
	mov	w2, #8
	mov	w3, #0
	b	imp_objc_getProperty

// @function 1dfb90 CLDScreamSoundPicker -setDone: v24@0:8@?16
CLDScreamSoundPicker_setDone__1dfb90:
	mov	w3, #8
	b	imp_objc_setProperty_nonatomic_copy

// @function 1dfb98 CLDScreamSoundPicker -.cxx_destruct v16@0:8
CLDScreamSoundPicker__cxx_destruct_1dfb98:
	add	x0, x0, #8
	mov	x1, #0
	b	imp_objc_storeStrong
