// @function 18ab70 CLDStreak +shared @16@0:8
CLDStreak_class_shared_18ab70:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4972544
	ldr	x8, [x8, #1392]
	cmn	x8, #1
	b.ne	L18ab98
L18ab88:
	adrp	x8, #4972544
	ldr	x0, [x8, #1384]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L18ab98:
	adrp	x0, #4972544
	add	x0, x0, #1392
	adrp	x1, #2449408
	add	x1, x1, #2064
	bl	imp_dispatch_once
	b	L18ab88

// @function 18abdc CLDStreak -init @16@0:8
CLDStreak_init_18abdc:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #400
	adrp	x8, #2367488
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2748416
	ldr	x8, [x8, #1544]
	stp	x0, x8, [sp, #240]
	adrp	x8, #2727936
	ldr	x1, [x8, #264]  // sel init
	add	x0, sp, #240
	bl	imp_objc_msgSendSuper2
	str	x0, [sp, #40]
	cbz	x0, L18b378
	adrp	x19, #2744320
	ldr	x0, [x19, #2904]
	bl	imp_objc_alloc
	adrp	x8, #2727936
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #2478080  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x20, x0
	cbz	x0, L18ac68
	mov	w22, #0
	mov	x21, x20
	b	L18ac88
L18ac68:
	ldr	x0, [x19, #2904]
	adrp	x8, #2723840
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w22, #1
L18ac88:
	ldr	x8, [sp, #40]
	add	x19, x8, #8
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_storeStrong
	cbz	w22, L18aca8
	mov	x0, x21
	bl	imp_objc_release
L18aca8:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2199552
	add	x0, x0, #305
	mov	x1, #0
	bl	imp_dispatch_queue_create
	ldr	x24, [sp, #40]
	ldr	x8, [x24, #16]
	str	x0, [x24, #16]
	mov	x0, x8
	bl	imp_objc_release
	bl	sub_18b3bc
	strb	w0, [x24, #32]
	adrp	x22, #2744320
	ldr	x0, [x22, #2784]
	adrp	x8, #2719744
	ldr	x20, [x8, #3920]  // sel array
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #64]
	str	x0, [x24, #64]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x23, #2744320
	ldr	x0, [x23, #3096]
	adrp	x8, #2723840
	ldr	x21, [x8, #1528]  // sel set
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #96]
	str	x0, [x24, #96]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2744320
	ldr	x0, [x8, #3936]
	adrp	x8, #2732032
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #104]
	str	x0, [x24, #104]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2748416
	ldr	x0, [x8, #64]
	adrp	x8, #2740224
	ldr	x1, [x8, #440]  // sel strongToWeakObjectsMapTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #112]
	str	x0, [x24, #112]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2744320
	ldr	x0, [x8, #2912]
	adrp	x8, #2723840
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #72]
	str	x0, [x24, #72]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #2784]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #80]
	str	x0, [x24, #80]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #3096]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x24, #88]
	str	x0, [x24, #88]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x24, #8]
	adrp	x8, #2719744
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2564096  // str "streak.schedule.hour"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L18ae6c
	ldr	x0, [x19]
	adrp	x8, #2719744
	ldr	x20, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2564096  // str "streak.schedule.hour"
	add	x3, x3, #224
	mov	x1, x20
	mov	w2, #12
	bl	imp_objc_msgSend
	ldr	x0, [x19]
	adrp	x3, #2564096  // str "streak.schedule.minute"
	add	x3, x3, #256
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
L18ae6c:
	ldr	x0, [x19]
	adrp	x8, #2736128
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2564096  // str "streak.stickers.captured"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2744320
	ldr	x0, [x8, #2592]
	adrp	x8, #2719744
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2719744
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18b32c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2719744
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #240
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18b320
	mov	x25, x0
	ldr	x8, [sp, #192]
	ldr	x24, [x8]
	adrp	x26, #2744320
	nop
	ldr	d8, #876020
	stp	x22, x20, [sp, #24]
L18af1c:
	mov	x23, #0
	adrp	x8, #2723840
	ldr	x28, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2719744
	ldr	x9, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3184]
	stp	x8, x9, [sp, #160]
	adrp	x8, #2740224
	ldr	x9, [x8, #448]  // sel setStickerID:
	nop
	ldr	x8, [x8, #456]
	stp	x8, x9, [sp, #144]
	adrp	x8, #2740224
	ldr	x9, [x8, #464]  // sel setResourceID:
	nop
	ldr	x8, [x8, #472]
	stp	x8, x9, [sp, #128]
	adrp	x8, #2740224
	ldr	x9, [x8, #480]  // sel setAnimateURL:
	nop
	ldr	x8, [x8, #488]
	stp	x8, x9, [sp, #112]
	adrp	x8, #2719744
	ldr	x9, [x8, #2824]  // sel integerValue
	adrp	x8, #2740224
	ldr	x8, [x8, #496]  // sel setStickerType:
	stp	x8, x9, [sp, #96]
	adrp	x8, #2723840
	ldr	x9, [x8, #648]  // sel doubleValue
	adrp	x8, #2740224
	ldr	x8, [x8, #504]  // sel setWidth:
	stp	x8, x9, [sp, #80]
	adrp	x8, #2740224
	ldr	x9, [x8, #512]  // sel setHeight:
	adrp	x8, #2723840
	ldr	x8, [x8, #856]  // sel boolValue
	stp	x8, x9, [sp, #64]
	adrp	x8, #2740224
	ldr	x9, [x8, #520]  // sel setIsFireDefault:
	adrp	x8, #2723840
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	stp	x8, x9, [sp, #48]
L18afc8:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L18afe0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L18afe0:
	ldr	x8, [sp, #184]
	ldr	x27, [x8, x23, lsl #3]
	ldr	x0, [x26, #2584]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18b2f4
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2543616  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2740224
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18b2ec
	mov	x0, x19
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	cbz	x0, L18b2ec
	adrp	x8, #2744320
	ldr	x0, [x8, #424]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x1, [sp, #152]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2560000  // str "pkg"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #144]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2560000  // str "res"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #136]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2469888  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	adrp	x8, #2560000  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u043e\u0433\u043e\u043d\u044c\u043a\u0430"
	add	x8, x8, #640
	csel	x2, x8, x0, eq
	mov	x0, x26
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2531328  // str "anim"
	add	x2, x2, #192
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #120]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2560000  // str "stat"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #112]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2535424  // str "type"
	add	x2, x2, #192
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2560000  // str "w"
	add	x2, x2, #704
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x22, x21
	mov	x21, x25
	mov	x25, x24
	ldr	x24, [sp, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, ne
	mov	x0, x26
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2519040  // str "h"
	add	x2, x2, #864
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	mov	x24, x25
	mov	x25, x21
	mov	x21, x22
	ldr	x22, [sp, #24]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, ne
	mov	x0, x26
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x28
	adrp	x2, #2560000  // str "fire"
	add	x2, x2, #736
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x20, [sp, #32]
	bl	imp_objc_release
	ldp	x8, x1, [sp, #40]
	ldr	x0, [x8, #72]
	mov	x2, x26
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x26
	adrp	x26, #2740224
	bl	imp_objc_release
L18b2ec:
	mov	x0, x19
	bl	imp_objc_release
L18b2f4:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L18afc8
	add	x2, sp, #176
	sub	x3, x29, #240
	mov	x0, x20
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L18af1c
L18b320:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L18b32c:
	adrp	x8, #2736128
	ldr	x1, [x8, #528]  // sel currentAccountUID
	ldr	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #56]
	str	x0, [x19, #56]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2719744
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4972544
	strb	w0, [x8, #1112]
	mov	x0, x20
	bl	imp_objc_release
L18b378:
	ldur	x8, [x29, #-112]
	adrp	x9, #2363392
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18b3b8
	ldr	x0, [sp, #40]
	add	sp, sp, #400
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L18b3b8:
	bl	imp___stack_chk_fail

// @function 18b480 CLDStreak -isEnabled B16@0:8
CLDStreak_isEnabled_18b480:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x24, #2740224
	ldr	x0, [x24, #2568]
	adrp	x8, #2715648
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2715648
	ldr	x20, [x8, #2784]  // sel boolForKey:
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L18b518
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2457600  // str "feature.streak"
	add	x2, x2, #3456
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L18b53c
	mov	w19, #1
	b	L18b554
L18b518:
	ldr	x0, [x19, #8]
	adrp	x2, #2457600  // str "feature.streak"
	add	x2, x2, #3456
	mov	x1, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend
L18b53c:
	ldr	x0, [x19, #8]
	adrp	x2, #2457600  // str "feature.streak"
	add	x2, x2, #3456
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
L18b554:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 18b574 CLDStreak -setEnabled: v20@0:8B16
CLDStreak_setEnabled__18b574:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x2
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2457600  // str "feature.streak"
	add	x3, x3, #3456
	bl	imp_objc_msgSend
	adrp	x0, #2560000  // str "setBool:forKey:"
	add	x0, x0, #768
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x25, #2740224
	ldr	x0, [x25, #2568]
	adrp	x8, #2715648
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L18b634
	ldr	x0, [x25, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2457600  // str "feature.streak"
	add	x3, x3, #3456
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L18b634:
	adrp	x8, #4972544
	strb	w20, [x8, #1112]
	adrp	x8, #2715648
	ldr	x1, [x8, #2896]  // sel settingsChanged
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_msgSend
	cmp	w1, #1
	b.ne	L18b684
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18b634
L18b684:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18b68c CLDStreak -scheduledHour q16@0:8
CLDStreak_scheduledHour_18b68c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2560000  // str "streak.schedule.hour"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	cmp	x0, #24
	mov	w8, #12
	csel	x0, x0, x8, lo
	ldp	x29, x30, [sp], #16
	ret

// @function 18b6c0 CLDStreak -setScheduledHour: v24@0:8q16
CLDStreak_setScheduledHour__18b6c0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2680]  // sel setScheduledHour:minute:
	mov	x0, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 18b700 CLDStreak -scheduledMinute q16@0:8
CLDStreak_scheduledMinute_18b700:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2560000  // str "streak.schedule.minute"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	cmp	x0, #60
	csel	x0, x0, xzr, lo
	ldp	x29, x30, [sp], #16
	ret

// @function 18b730 CLDStreak -setScheduledMinute: v24@0:8q16
CLDStreak_setScheduledMinute__18b730:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2600]  // sel scheduledHour
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2680]  // sel setScheduledHour:minute:
	mov	x0, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 18b770 CLDStreak -setScheduledHour:minute: v32@0:8q16q24
CLDStreak_setScheduledHour_minute__18b770:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	cmp	x2, #23
	mov	w8, #23
	csel	x8, x2, x8, lt
	bic	x20, x8, x8, asr #63
	cmp	x3, #59
	mov	w8, #59
	csel	x8, x3, x8, lt
	bic	x21, x8, x8, asr #63
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x22, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2560000  // str "streak.schedule.hour"
	add	x3, x3, #224
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	adrp	x3, #2560000  // str "streak.schedule.minute"
	add	x3, x3, #256
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2744320
	ldr	x0, [x8, #224]
	adrp	x8, #2736128
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2719744
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2736128
	ldr	x1, [x8, #552]  // sel journal:
	stp	x21, x0, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2560000  // str "\u0420\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u043e: \u0435\u0436\u0435\u0434\u043d\u0435\u0432\u043d\u043e \u0432 %02ld:%02ld (%@)"
	add	x2, x2, #800
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2736128
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2560000  // str "\u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"
	add	x2, x2, #832
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_msgSend

// @function 18b898 CLDStreak -recipientMode q16@0:8
CLDStreak_recipientMode_18b898:
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2560000  // str "streak.recipient.mode"
	add	x2, x2, #288
	b	imp_objc_msgSend

// @function 18b8b0 CLDStreak -setRecipientMode: v24@0:8q16
CLDStreak_setRecipientMode__18b8b0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2560000  // str "streak.recipient.mode"
	add	x3, x3, #288
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 18b8f0 CLDStreak -contentType q16@0:8
CLDStreak_contentType_18b8f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2560000  // str "streak.content.type"
	add	x2, x2, #320
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L18b94c
	ldr	x0, [x19, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2560000  // str "streak.content.type"
	add	x2, x2, #320
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L18b94c:
	mov	w0, #1
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 18b95c CLDStreak -setContentType: v24@0:8q16
CLDStreak_setContentType__18b95c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2560000  // str "streak.content.type"
	add	x3, x3, #320
	bl	imp_objc_msgSend
	adrp	x8, #2736128
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 18b99c CLDStreak -customText @16@0:8
CLDStreak_customText_18b99c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #8]
	adrp	x8, #2719744
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2457600  // str "streak.text"
	add	x2, x2, #3552
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	adrp	x8, #2457600  // str "\ud83d\udd25"
	add	x8, x8, #3584
	cmp	x0, #0
	csel	x0, x8, x19, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 18ba08 CLDStreak -setCustomText: v24@0:8@16
CLDStreak_setCustomText__18ba08:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x0
	ldr	x21, [x0, #8]
	adrp	x8, #2715648
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2457600  // str "\ud83d\udd25"
	add	x8, x8, #3584
	cmp	x0, #0
	csel	x2, x8, x23, eq
	adrp	x8, #2715648
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2457600  // str "streak.text"
	add	x3, x3, #3552
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2736128
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend

// @function 18ba98 CLDStreak -selectedStickerID @16@0:8
CLDStreak_selectedStickerID_18ba98:
	ldr	x0, [x0, #8]
	adrp	x8, #2719744
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2560000  // str "streak.sticker.id"
	add	x2, x2, #352
	b	imp_objc_msgSend

// @function 18bab0 CLDStreak -setSelectedStickerID: v24@0:8@16
CLDStreak_setSelectedStickerID__18bab0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x0, [x19, #8]
	cbz	x8, L18bb00
	adrp	x8, #2715648
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2560000  // str "streak.sticker.id"
	add	x3, x3, #352
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L18bb14
L18bb00:
	adrp	x8, #2719744
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2560000  // str "streak.sticker.id"
	add	x2, x2, #352
	bl	imp_objc_msgSend
L18bb14:
	adrp	x8, #2736128
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 18bb34 CLDStreak -dryRunTestMode B16@0:8
CLDStreak_dryRunTestMode_18bb34:
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2560000  // str "streak.test.dryRun"
	add	x2, x2, #416
	b	imp_objc_msgSend

// @function 18bb4c CLDStreak -setDryRunTestMode: v20@0:8B16
CLDStreak_setDryRunTestMode__18bb4c:
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2560000  // str "streak.test.dryRun"
	add	x3, x3, #416
	b	imp_objc_msgSend

// @function 18bb64 CLDStreak -testTargetUID @16@0:8
CLDStreak_testTargetUID_18bb64:
	ldr	x0, [x0, #8]
	adrp	x8, #2719744
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2560000  // str "streak.test.targetUID"
	add	x2, x2, #448
	b	imp_objc_msgSend

// @function 18bb7c CLDStreak -setTestTargetUID: v24@0:8@16
CLDStreak_setTestTargetUID__18bb7c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x0, [x20, #8]
	cbz	x8, L18bbcc
	adrp	x8, #2715648
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2560000  // str "streak.test.targetUID"
	add	x3, x3, #448
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L18bbe0
L18bbcc:
	adrp	x8, #2719744
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2560000  // str "streak.test.targetUID"
	add	x2, x2, #448
	bl	imp_objc_msgSend
L18bbe0:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 18bbf0 CLDStreak -isNetworkReachable B16@0:8
CLDStreak_isNetworkReachable_18bbf0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	bl	sub_18b3bc
	strb	w0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 18bc14 CLDStreak -currentAccountUID @16@0:8
CLDStreak_currentAccountUID_18bc14:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #576
	adrp	x8, #2363392
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x0, #2478080  // str "CLDRegistry"
	add	x0, x0, #3392
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x8, #2715648
	ldr	x21, [x8, #2720]  // sel shared
	nop
	ldr	x19, [x8, #2832]
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L18bc90
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L18bc94
L18bc90:
	mov	x22, #0
L18bc94:
	adrp	x0, #2478080  // str "currentUID"
	add	x0, x0, #3456
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x22
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L18bd88
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2740224
	ldr	x0, [x8, #2576]
	adrp	x8, #2715648
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2715648
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L18bd2c
	adrp	x8, #2719744
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x23, x21
L18bd2c:
	adrp	x8, #2740224
	ldr	x0, [x8, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L18bd80
	adrp	x8, #2715648
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L18bd80
	adrp	x8, #2715648
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2547712  // str "0"
	add	x2, x2, #1024
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L18c1dc
L18bd80:
	mov	x0, x23
	bl	imp_objc_release
L18bd88:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	adrp	x8, #2560000  // str "AWEAccountManager"
	add	x8, x8, #864
	stp	q0, q0, [sp, #160]
	adrp	x9, #2560000  // str "TTKAccountManager"
	add	x9, x9, #896
	adrp	x10, #2560000  // str "AWCAccountService"
	add	x10, x10, #928
	stp	x8, x9, [x29, #-248]
	stur	x10, [x29, #-232]
	adrp	x21, #2740224
	ldr	x0, [x21, #2592]
	adrp	x8, #2715648
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #248
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2715648
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	sub	x3, x29, #224
	str	x0, [sp, #72]
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18c1cc
	adrp	x9, #2715648
	ldr	x8, [sp, #176]
	adrp	x27, #2473984  // str "sharedInstance"
	add	x27, x27, #3616
	ldr	x28, [x8]
	adrp	x8, #2715648
	str	x22, [sp, #40]
	stp	x28, x25, [sp, #16]
	str	x26, [sp, #56]
L18be24:
	mov	x23, #0
	ldr	x9, [x9, #2944]
	str	x9, [sp, #32]
	ldr	x8, [x8, #3512]
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #64]
L18be44:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L18be5c
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L18be5c:
	ldr	x8, [sp, #168]
	ldr	x8, [x8, x23, lsl #3]
	stur	x8, [x29, #-256]
	ldr	x0, [x21, #2592]
	sub	x2, x29, #256
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2560000  // str "sharedManager"
	add	x8, x8, #960
	stp	x27, x8, [sp, #376]
	adrp	x8, #2560000  // str "defaultService"
	add	x8, x8, #992
	str	x8, [sp, #392]
	ldr	x0, [x21, #2592]
	add	x2, sp, #376
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x24, L18c164
	str	x23, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2560000  // str "currentUser"
	add	x9, x8, #1024
	nop
	add	x8, x8, #1056
	stp	x9, x8, [sp, #224]
	adrp	x8, #2469888  // str "user"
	add	x8, x8, #1920
	str	x8, [sp, #240]
	ldr	x0, [x21, #2592]
	add	x2, sp, #224
	mov	x1, x25
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #96
	add	x3, sp, #248
	str	x0, [sp, #80]
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18c0c0
	ldr	x8, [sp, #112]
	ldr	x25, [x8]
L18bf5c:
	mov	x19, #0
	adrp	x8, #2719744
	ldr	x28, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2715648
	ldr	x21, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3512]
	str	x8, [sp, #88]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L18bf84:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L18bf9c
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L18bf9c:
	ldr	x8, [sp, #104]
	ldr	x2, [x8, x19, lsl #3]
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #2465792  // str "userID"
	add	x1, x1, #1760
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L18bfe8
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	b	L18c038
L18bfe8:
	mov	x0, x20
	adrp	x1, #2461696  // str "uid"
	add	x1, x1, #2048
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L18c014
	mov	x0, x26
	bl	imp_objc_retain
	b	L18c02c
L18c014:
	mov	x0, x20
	adrp	x1, #2461696  // str "secUserID"
	add	x1, x1, #1824
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18c02c:
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
L18c038:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L18c068
	mov	x0, x22
	ldr	x1, [sp, #88]
	adrp	x2, #2543616  // str "0"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	tbz	w0, #0, L18c1a8
L18c068:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L18c078:
	add	x19, x19, #1
	cmp	x23, x19
	b.ne	L18bf84
	b	L18c0a0
	b	L18c08c
L18c08c:
	cmp	w1, #1
	b.ne	L18c224
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18c078
L18c0a0:
	add	x2, sp, #96
	add	x3, sp, #248
	ldr	x0, [sp, #80]
	ldr	x26, [sp, #56]
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L18bf5c
L18c0c0:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x24
	adrp	x1, #2555904  // str "currentUserID"
	add	x1, x1, #1088
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L18c0f4
	mov	x0, x19
	bl	imp_objc_retain
	b	L18c10c
L18c0f4:
	mov	x0, x24
	adrp	x1, #2461696  // str "userID"
	add	x1, x1, #1760
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18c10c:
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x21, #2736128
	ldp	x28, x25, [sp, #16]
	adrp	x27, #2469888  // str "sharedInstance"
	add	x27, x27, #3616
	ldr	x23, [sp, #48]
	cbz	x0, L18c154
	mov	x0, x22
	ldr	x1, [sp, #8]
	adrp	x2, #2543616  // str "0"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	tbz	w0, #0, L18c1b8
L18c154:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L18c164:
	add	x23, x23, #1
	ldr	x8, [sp, #64]
	cmp	x23, x8
	b.ne	L18be44
	add	x2, sp, #160
	sub	x3, x29, #224
	ldr	x0, [sp, #72]
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x22, [sp, #40]
	adrp	x23, #2555904  // str "local_account"
	add	x23, x23, #1120
	adrp	x9, #2711552
	adrp	x8, #2711552
	cbnz	x0, L18be24
	b	L18c1d4
L18c1a8:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
L18c1b8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x23, x22
	ldr	x22, [sp, #40]
	b	L18c1d4
L18c1cc:
	adrp	x23, #2555904  // str "local_account"
	add	x23, x23, #1120
L18c1d4:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L18c1dc:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2359296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18c220
	mov	x0, x23
	add	sp, sp, #576
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L18c220:
	bl	imp___stack_chk_fail
L18c224:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18c5e8 CLDStreak -scopedKey:forAccount: @32@0:8@16@24
CLDStreak_scopedKey_forAccount__18c5e8:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L18c638
	mov	x0, x20
	bl	imp_objc_retain
	b	L18c650
L18c638:
	adrp	x8, #2732032
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18c650:
	mov	x21, x0
	adrp	x8, #2736128
	ldr	x0, [x8, #2632]
	adrp	x8, #2715648
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x21, [sp]
	adrp	x2, #2514944  // str "%@.%@"
	add	x2, x2, #1312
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
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 18c6b0 CLDStreak -handleAccountSwitchIfNeeded v16@0:8
CLDStreak_handleAccountSwitchIfNeeded_18c6b0:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #2736128
	ldr	x0, [x8, #2968]
	adrp	x8, #2715648
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	tbz	w0, #0, L18c74c
	adrp	x8, #2732032
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x22, x19
	ldr	x0, [x22, #56]!
	cbz	x0, L18c724
	adrp	x8, #2711552
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L18c7a4
L18c724:
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeStrong
L18c730:
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_release
L18c74c:
	adrp	x8, #2359296
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #868068
	adr	x8, #240
	nop
	str	d0, [sp, #32]
	adrp	x9, #2359296
	add	x9, x9, #2368
	stp	x8, x9, [sp, #40]
	str	x19, [sp, #56]
	adrp	x0, #2359296
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
L18c7a4:
	ldr	x8, [x19, #48]
	add	x8, x8, #1
	str	x8, [x19, #48]
	ldr	x0, [x19, #80]
	adrp	x8, #2711552
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x19, #80]
	adrp	x8, #2715648
	ldr	x24, [x8, #376]  // sel removeAllObjects
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #88]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #64]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x8, [x19, #56]
	adrp	x9, #2732032
	ldr	x1, [x9, #552]  // sel journal:
	stp	x20, x23, [sp, #8]
	str	x8, [sp]
	adrp	x2, #2555904  // str "\u0421\u043c\u0435\u043d\u0430 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 (%@ \u2192 %@): \u043e\u0447\u0435\u0440\u0435\u0434\u044c \u043f\u0440\u0435\u0434\u044b\u0434\u0443\u0449\u0435\u0433\u043e \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430 (%lu \u0448\u0442.)"
	add	x2, x2, #1152
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeStrong
	adrp	x8, #2715648
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L18c730
	adrp	x8, #2723840
	ldr	x1, [x8, #1928]  // sel reloadAllStreaksWithPagination:completion:
	mov	x0, x19
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	b	L18c730

// @function 18c860 CLDStreak -excludedUIDSetForAccount: @24@0:8@16
CLDStreak_excludedUIDSetForAccount__18c860:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x3, x2
	mov	x20, x0
	ldr	x19, [x0, #8]
	adrp	x8, #2732032
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2555904  // str "streak.excluded"
	add	x2, x2, #1184
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2727936
	ldr	x22, [x8, #1944]  // sel arrayForKey:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, #8]
	adrp	x2, #2473984  // str "streak.consent"
	add	x2, x2, #1248
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2736128
	ldr	x0, [x8, #3096]
	adrp	x8, #2715648
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x24, #2736128
	ldr	x0, [x24, #2592]
	adrp	x8, #2711552
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2711552
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x25, #2715648
	cbz	w0, L18c958
	ldr	x1, [x25, #1504]
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
L18c958:
	ldr	x0, [x24, #2592]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L18c988
	ldr	x1, [x25, #1504]
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
L18c988:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue

// @function 18c9b4 CLDStreak -isExcludedUID: B24@0:8@16
CLDStreak_isExcludedUID__18c9b4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L18ca48
	adrp	x8, #2732032
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #592]  // sel excludedUIDSetForAccount:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L18ca4c
L18ca48:
	mov	w20, #0
L18ca4c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 18ca68 CLDStreak -setExcluded:forUID: v28@0:8B16@20
CLDStreak_setExcluded_forUID__18ca68:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x21, x2
	mov	x20, x0
	adrp	x8, #2359296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L18cd84
	adrp	x8, #2732032
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #592]  // sel excludedUIDSetForAccount:
	mov	x0, x20
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2711552
	add	x8, x8, #3936
	adrp	x9, #2715648
	add	x9, x9, #3776
	str	w21, [sp, #68]
	cmp	w21, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	mov	x0, x27
	mov	x24, x19
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x22, [x20, #8]
	adrp	x8, #2715648
	ldr	x23, [x8, #3800]  // sel allObjects
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2555904  // str "streak.excluded"
	add	x2, x2, #1184
	mov	x0, x20
	str	x25, [sp, #40]
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2711552
	ldr	x26, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x22
	mov	x1, x26
	mov	x2, x19
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [x20, #8]
	str	x27, [sp, #32]
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x3, #2473984  // str "streak.consent"
	add	x3, x3, #1248
	mov	x0, x22
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	str	x20, [sp, #48]
	ldr	x0, [x20, #64]
	bl	imp_objc_retain
	adrp	x8, #2711552
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x0, [sp, #72]
	str	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18ccf0
	mov	x26, x0
	ldr	x8, [sp, #96]
	ldr	x21, [x8]
L18cc44:
	mov	x19, #0
	adrp	x8, #2715648
	ldr	x27, [x8, #2408]  // sel uid
	adrp	x8, #2711552
	ldr	x28, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #2732032
	ldr	x22, [x8, #600]  // sel setIsExcluded:
L18cc60:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L18cc78
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L18cc78:
	ldr	x8, [sp, #88]
	ldr	x23, [x8, x19, lsl #3]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w25, L18ccc4
	mov	x0, x23
	mov	x1, x22
	ldr	w2, [sp, #68]
	bl	imp_objc_msgSend
L18ccc4:
	add	x19, x19, #1
	cmp	x19, x26
	b.lo	L18cc60
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #56]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L18cc44
L18ccf0:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	adrp	x8, #2715648
	ldr	x1, [x8, #2632]  // sel nameForUID:
	ldr	x21, [sp, #48]
	mov	x0, x21
	mov	x19, x24
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2555904  // str "\u0443\u0434\u0430\u043b\u0451\u043d \u0438\u0437 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0439"
	add	x8, x8, #1280
	adrp	x9, #2555904  // str "\u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d \u0432 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"
	add	x9, x9, #1248
	ldr	w10, [sp, #68]
	cmp	w10, #0
	csel	x8, x9, x8, ne
	adrp	x9, #2732032
	ldr	x1, [x9, #552]  // sel journal:
	stp	x24, x8, [sp, #8]
	str	x0, [sp]
	adrp	x2, #2555904  // str "\u041f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c %@ (%@): %@"
	add	x2, x2, #1216
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2732032
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L18cd84:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2359296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18cdc4
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
L18cdc4:
	bl	imp___stack_chk_fail

// @function 18cdc8 CLDStreak -selectedUIDSetForAccount: @24@0:8@16
CLDStreak_selectedUIDSetForAccount__18cdc8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x3, x2
	ldr	x19, [x0, #8]
	adrp	x8, #2732032
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2555904  // str "streak.selected"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2736128
	ldr	x0, [x8, #2592]
	adrp	x8, #2711552
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #2736128
	ldr	x0, [x9, #3216]
	tbz	w8, #0, L18ce70
	adrp	x8, #2715648
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L18ce7c
L18ce70:
	adrp	x8, #2715648
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
L18ce7c:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 18cea0 CLDStreak -isExplicitlySelectedUID: B24@0:8@16
CLDStreak_isExplicitlySelectedUID__18cea0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L18cf34
	adrp	x8, #2732032
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #608]  // sel selectedUIDSetForAccount:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L18cf38
L18cf34:
	mov	w20, #0
L18cf38:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 18cf54 CLDStreak -setExplicitlySelected:forUID: v28@0:8B16@20
CLDStreak_setExplicitlySelected_forUID__18cf54:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2359296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x3
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L18d1c4
	adrp	x8, #2732032
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #608]  // sel selectedUIDSetForAccount:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2711552
	add	x8, x8, #3936
	adrp	x9, #2711552
	add	x9, x9, #3776
	str	w20, [sp, #36]
	cmp	w20, #0
	csel	x8, x8, x9, ne
	ldr	x1, [x8]
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x22, [x19, #8]
	adrp	x8, #2711552
	ldr	x1, [x8, #3800]  // sel allObjects
	str	x23, [sp]
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2551808  // str "streak.selected"
	add	x2, x2, #1312
	mov	x0, x19
	str	x21, [sp, #8]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x22
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	str	x19, [sp, #16]
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	adrp	x8, #2707456
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x0, [sp, #40]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18d19c
	mov	x26, x0
	ldr	x8, [sp, #64]
	ldr	x21, [x8]
L18d0e8:
	mov	x19, #0
	adrp	x8, #2711552
	ldr	x27, [x8, #2408]  // sel uid
	adrp	x8, #2707456
	ldr	x28, [x8, #3512]  // sel isEqualToString:
	adrp	x8, #2727936
	ldr	x22, [x8, #616]  // sel setIsExplicitlySelected:
L18d104:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L18d11c
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L18d11c:
	ldr	x8, [sp, #56]
	ldr	x23, [x8, x19, lsl #3]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	mov	x24, x25
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w25, L18d16c
	mov	x0, x23
	mov	x1, x22
	ldr	w2, [sp, #36]
	bl	imp_objc_msgSend
L18d16c:
	add	x19, x19, #1
	cmp	x19, x26
	mov	x25, x24
	b.lo	L18d104
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L18d0e8
L18d19c:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	adrp	x8, #2727936
	ldr	x1, [x8, #536]  // sel markSettingsModifiedForServerSync
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L18d1c4:
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2355200
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18d204
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L18d204:
	bl	imp___stack_chk_fail

// @function 18d208 CLDStreak -shouldSendToUID: B24@0:8@16
CLDStreak_shouldSendToUID__18d208:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2707456
	ldr	x22, [x8, #2944]  // sel length
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18d2c4
	adrp	x8, #2727936
	ldr	x1, [x8, #624]  // sel isExcludedUID:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18d2c4
	adrp	x8, #2727936
	ldr	x23, [x8, #632]  // sel testTargetUID
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18d2e8
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	w23, L18d2f0
L18d2c4:
	mov	w20, #0
L18d2c8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L18d2e8:
	mov	x0, x21
	bl	imp_objc_release
L18d2f0:
	adrp	x8, #2727936
	ldr	x1, [x8, #640]  // sel recipientMode
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L18d324
	adrp	x8, #2727936
	ldr	x1, [x8, #648]  // sel isExplicitlySelectedUID:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	b	L18d2c8
L18d324:
	mov	w20, #1
	b	L18d2c8

// @function 18d32c CLDStreak -ledgerForAccount: @24@0:8@16
CLDStreak_ledgerForAccount__18d32c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x3, x2
	ldr	x19, [x0, #8]
	adrp	x8, #2727936
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2551808  // str "streak.ledger"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #1936]  // sel dictionaryForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2732032
	ldr	x0, [x8, #2584]
	adrp	x8, #2707456
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2355200
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x19, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 18d3e4 CLDStreak -ledgerRecordForCID:windowKey:account: @40@0:8@16@24@32
CLDStreak_ledgerRecordForCID_windowKey_account__18d3e4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x4
	mov	x20, x3
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2707456
	ldr	x23, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L18d514
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L18d514
	adrp	x8, #2727936
	ldr	x1, [x8, #656]  // sel ledgerForAccount:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2711552
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2732032
	ldr	x0, [x8, #2584]
	adrp	x8, #2707456
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L18d51c
	adrp	x2, #2551808  // str "windowKey"
	add	x2, x2, #1376
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L18d51c
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	b	L18d520
L18d514:
	mov	x23, #0
	b	L18d528
L18d51c:
	mov	x23, #0
L18d520:
	mov	x0, x22
	bl	imp_objc_release
L18d528:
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
	b	imp_objc_autoreleaseReturnValue

// @function 18d558 CLDStreak -saveLedgerRecord:forCID:account: v40@0:8@16@24@32
CLDStreak_saveLedgerRecord_forCID_account__18d558:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x22, x4
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x19, L18d66c
	cbz	x0, L18d66c
	adrp	x8, #2727936
	ldr	x1, [x8, #656]  // sel ledgerForAccount:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2711552
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x24
	mov	x2, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	ldr	x23, [x21, #8]
	adrp	x8, #2727936
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2551808  // str "streak.ledger"
	add	x2, x2, #1344
	mov	x0, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x23
	mov	x2, x24
	mov	x3, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x21, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #280]  // sel synchronize
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L18d66c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 18d698 CLDStreak -captureStickerCandidateFromObject: v24@0:8@16
CLDStreak_captureStickerCandidateFromObject__18d698:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #1088
	mov	x25, x0
	adrp	x8, #2355200
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	cbz	x0, L18e3f8
	adrp	x8, #2711552
	ldr	x22, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2551808  // str "emoticonModel"
	add	x2, x2, #1408
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L18d718
	mov	x0, x19
	bl	imp_objc_retain
	b	L18d734
L18d718:
	adrp	x2, #2551808  // str "stickerModel"
	add	x2, x2, #1440
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18d734:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #0
	ccmp	x20, x24, #4, ne
	b.eq	L18d760
	adrp	x8, #2727936
	ldr	x1, [x8, #664]  // sel captureStickerCandidateFromObject:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
L18d760:
	mov	x0, x20
	bl	imp_objc_release
L18d768:
	adrp	x1, #2551808  // str "emoticonID"
	add	x1, x1, #1472
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L18d798
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	b	L18d858
L18d798:
	adrp	x1, #2551808  // str "stickerID"
	add	x1, x1, #1504
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L18d7c8
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	b	L18d850
L18d7c8:
	adrp	x1, #2551808  // str "stickerId"
	add	x1, x1, #1536
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L18d7f8
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	b	L18d848
L18d7f8:
	adrp	x1, #2547712  // str "identifier"
	add	x1, x1, #2112
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L18d824
	mov	x0, x23
	bl	imp_objc_retain
	b	L18d83c
L18d824:
	adrp	x1, #2551808  // str "resourceID"
	add	x1, x1, #1568
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18d83c:
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
L18d848:
	mov	x0, x21
	bl	imp_objc_release
L18d850:
	mov	x0, x20
	bl	imp_objc_release
L18d858:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2707456
	ldr	x28, [x8, #2944]  // sel length
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L18e3f0
	adrp	x1, #2551808  // str "packageID"
	add	x1, x1, #1600
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L18d8a4
	mov	x0, x19
	bl	imp_objc_retain
	b	L18d8bc
L18d8a4:
	adrp	x1, #2551808  // str "packageId"
	add	x1, x1, #1632
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18d8bc:
	str	x0, [sp, #40]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2551808  // str "resourceID"
	add	x1, x1, #1568
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L18d8f4
	mov	x0, x19
	bl	imp_objc_retain
	b	L18d90c
L18d8f4:
	adrp	x1, #2551808  // str "resourceId"
	add	x1, x1, #1664
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18d90c:
	str	x0, [sp, #32]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2547712  // str "displayName"
	add	x1, x1, #2272
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L18d948
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #24]
	b	L18d9bc
L18d948:
	adrp	x1, #2551808  // str "emoticonTitle"
	add	x1, x1, #1696
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L18d978
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #24]
	b	L18d9b4
L18d978:
	adrp	x1, #2473984  // str "title"
	add	x1, x1, #4000
	mov	x0, x24
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808  // str "\u0421\u0442\u0438\u043a\u0435\u0440 TikTok"
	add	x8, x8, #1728
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #24]
	mov	x0, x21
	bl	imp_objc_release
L18d9b4:
	mov	x0, x20
	bl	imp_objc_release
L18d9bc:
	stp	x25, x26, [sp, #48]
	str	x24, [sp, #64]
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	adrp	x8, #2551808  // str "animateURL"
	add	x8, x8, #1760
	stp	q0, q0, [sp, #384]
	adrp	x9, #2551808  // str "animateUrl"
	add	x9, x9, #1792
	adrp	x10, #2551808  // str "animateURLModel"
	add	x10, x10, #1824
	str	x8, [sp, #904]
	str	x9, [sp, #912]
	adrp	x8, #2551808  // str "stickerURL"
	add	x8, x8, #1856
	adrp	x9, #2551808  // str "stickerUrl"
	add	x9, x9, #1888
	str	x10, [sp, #920]
	str	x8, [sp, #928]
	str	x9, [sp, #936]
	adrp	x8, #2732032
	ldr	x0, [x8, #2592]
	adrp	x8, #2707456
	ldr	x19, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #904
	mov	x1, x19
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #384
	sub	x3, x29, #240
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, #0
	cbz	x0, L18db30
	ldr	x8, [sp, #400]
	ldr	x25, [x8]
L18da6c:
	mov	x26, #0
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L18da78:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L18da90
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L18da90:
	ldr	x8, [sp, #392]
	ldr	x2, [x8, x26, lsl #3]
	ldr	x0, [sp, #64]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_18e45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x24, x21
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x24, x21
	cbnz	x0, L18db2c
L18dae8:
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L18da78
	b	L18db0c
	cmp	w1, #1
	b.ne	L18e454
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18dae8
L18db0c:
	add	x2, sp, #384
	sub	x3, x29, #240
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L18da6c
	b	L18db30
L18db2c:
	mov	x24, x21
L18db30:
	str	x24, [sp, #16]
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	adrp	x8, #2551808  // str "staticURL"
	add	x8, x8, #1920
	adrp	x9, #2551808  // str "staticUrl"
	add	x9, x9, #1952
	str	x8, [sp, #736]
	str	x9, [sp, #744]
	adrp	x8, #2551808  // str "staticURLModel"
	add	x8, x8, #1984
	adrp	x9, #2551808  // str "thumbnailURL"
	add	x9, x9, #2016
	str	x8, [sp, #752]
	str	x9, [sp, #760]
	adrp	x8, #2551808  // str "imageURL"
	add	x8, x8, #2048
	str	x8, [sp, #768]
	adrp	x8, #2732032
	ldr	x0, [x8, #2592]
	add	x2, sp, #736
	mov	x1, x19
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #320
	add	x3, sp, #776
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, #0
	cbz	x0, L18dc9c
	ldr	x8, [sp, #336]
	ldr	x23, [x8]
	ldr	x26, [sp, #64]
L18dbd0:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L18dbdc:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L18dbf4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L18dbf4:
	ldr	x8, [sp, #328]
	ldr	x2, [x8, x24, lsl #3]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_18e45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x27, x20
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x27, x20
	cbnz	x0, L18dc94
L18dc4c:
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L18dbdc
	b	L18dc74
	cmp	w1, #1
	b.ne	L18e454
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x26, [sp, #64]
	b	L18dc4c
L18dc74:
	add	x2, sp, #320
	add	x3, sp, #776
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L18dbd0
	b	L18dca0
L18dc94:
	mov	x27, x20
	b	L18dca0
L18dc9c:
	ldr	x26, [sp, #64]
L18dca0:
	str	x27, [sp, #8]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2551808  // str "stickerType"
	add	x1, x1, #2080
	mov	x0, x26
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2707456
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x1, #2551808  // str "width"
	add	x1, x1, #2112
	mov	x0, x26
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2711552
	ldr	x21, [x8, #648]  // sel doubleValue
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	nop
	ldr	d9, #864244
	fcsel	d8, d0, d9, ne
	mov	x0, x20
	bl	imp_objc_release
	adrp	x1, #2551808  // str "height"
	add	x1, x1, #2144
	mov	x0, x26
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	fcsel	d9, d0, d9, ne
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2727936
	ldr	x20, [x8, #672]  // sel localizedCaseInsensitiveContainsString:
	adrp	x2, #2551808  // str "fire"
	add	x2, x2, #736
	ldr	x25, [sp, #24]
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L18dd8c
	mov	w20, #1
	ldp	x23, x22, [sp, #40]
	ldr	x24, [sp, #32]
	b	L18dde8
L18dd8c:
	adrp	x2, #2535424  // str "streak"
	add	x2, x2, #0
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	ldp	x23, x22, [sp, #40]
	ldr	x24, [sp, #32]
	tbnz	w0, #0, L18ddc4
	adrp	x2, #2551808  // str "\u043e\u0433\u043e\u043d"
	add	x2, x2, #2176
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L18ddcc
L18ddc4:
	mov	w20, #1
	b	L18dde8
L18ddcc:
	adrp	x8, #2711552
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #2449408  // str "\ud83d\udd25"
	add	x2, x2, #3584
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x20, x0
L18dde8:
	ldr	x0, [x22, #72]
	adrp	x8, #2711552
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L18de18
	mov	x0, x21
	bl	imp_objc_retain
	b	L18de2c
L18de18:
	adrp	x8, #2736128
	ldr	x0, [x8, #424]
	adrp	x8, #2707456
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
L18de2c:
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2727936
	ldr	x1, [x8, #448]  // sel setStickerID:
	mov	x0, x27
	ldr	x2, [sp, #56]
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L18de70
	adrp	x8, #2727936
	ldr	x1, [x8, #456]  // sel setPackageID:
	mov	x0, x27
	mov	x2, x23
	bl	imp_objc_msgSend
L18de70:
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L18de94
	adrp	x8, #2727936
	ldr	x1, [x8, #464]  // sel setResourceID:
	mov	x0, x27
	mov	x2, x24
	bl	imp_objc_msgSend
L18de94:
	adrp	x8, #2727936
	ldr	x1, [x8, #472]  // sel setDisplayName:
	mov	x0, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	ldr	x21, [sp, #16]
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L18ded0
	adrp	x8, #2727936
	ldr	x1, [x8, #480]  // sel setAnimateURL:
	mov	x0, x27
	mov	x2, x21
	bl	imp_objc_msgSend
L18ded0:
	ldr	x21, [sp, #8]
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L18def8
	adrp	x8, #2727936
	ldr	x1, [x8, #488]  // sel setStaticURL:
	mov	x0, x27
	mov	x2, x21
	bl	imp_objc_msgSend
L18def8:
	adrp	x8, #2727936
	ldr	x1, [x8, #496]  // sel setStickerType:
	mov	x0, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x1, [x8, #504]  // sel setWidth:
	mov	x0, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x1, [x8, #512]  // sel setHeight:
	mov	x0, x27
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x1, [x8, #680]  // sel isFireDefault
	mov	x0, x27
	str	x1, [sp, #96]
	bl	imp_objc_msgSend
	orr	w2, w20, w0
	adrp	x8, #2727936
	ldr	x1, [x8, #520]  // sel setIsFireDefault:
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x1, [x8, #688]  // sel setRawEmoticonModel:
	mov	x0, x27
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x0, [x22, #72]
	adrp	x8, #2711552
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x27, [sp]
	mov	x2, x27
	ldr	x3, [sp, #56]
	bl	imp_objc_msgSend
	adrp	x8, #2732032
	ldr	x0, [x8, #2784]
	adrp	x8, #2707456
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	ldr	x0, [x22, #72]
	adrp	x8, #2715648
	ldr	x1, [x8, #32]  // sel allValues
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #256
	add	x3, sp, #608
	str	x0, [sp, #80]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #224]
	cbz	x0, L18e388
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	str	x8, [sp, #88]
L18dffc:
	mov	x22, #0
	adrp	x8, #2703360
	ldr	x9, [x8, #3496]  // sel stickerID
	adrp	x8, #2723840
	ldr	x8, [x8, #696]  // sel packageID
	stp	x8, x9, [sp, #208]
	adrp	x8, #2723840
	ldr	x9, [x8, #704]  // sel resourceID
	adrp	x8, #2703360
	ldr	x8, [x8, #3568]  // sel displayName
	stp	x8, x9, [sp, #192]
	adrp	x8, #2703360
	ldr	x9, [x8, #3648]  // sel animateURL
	nop
	ldr	x8, [x8, #3640]
	stp	x8, x9, [sp, #176]
	adrp	x8, #2723840
	ldr	x9, [x8, #712]  // sel stickerType
	adrp	x8, #2707456
	ldr	x8, [x8, #928]  // sel numberWithInteger:
	stp	x8, x9, [sp, #160]
	adrp	x8, #2723840
	ldr	x9, [x8, #720]  // sel width
	adrp	x8, #2703360
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	stp	x8, x9, [sp, #144]
	adrp	x8, #2723840
	ldr	x9, [x8, #728]  // sel height
	adrp	x8, #2703360
	ldr	x8, [x8, #2728]  // sel numberWithBool:
	stp	x8, x9, [sp, #128]
	adrp	x8, #2703360
	ldr	x9, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	nop
	ldr	x8, [x8, #3936]
	stp	x8, x9, [sp, #112]
L18e08c:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	L18e0a8
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L18e0a8:
	ldr	x8, [sp, #264]
	ldr	x24, [x8, x22, lsl #3]
	adrp	x8, #2531328  // str "id"
	add	x8, x8, #3264
	str	x8, [sp, #448]
	mov	x0, x24
	ldr	x1, [sp, #216]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	cmp	x0, #0
	adrp	x19, #2445312  // str ""
	add	x19, x19, #2368
	csel	x8, x19, x0, eq
	str	x8, [sp, #528]
	adrp	x8, #2547712  // str "pkg"
	add	x8, x8, #576
	str	x8, [sp, #456]
	mov	x0, x24
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	cmp	x0, #0
	csel	x8, x19, x0, eq
	str	x8, [sp, #536]
	adrp	x8, #2547712  // str "res"
	add	x8, x8, #608
	str	x8, [sp, #464]
	mov	x0, x24
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	cmp	x0, #0
	csel	x8, x19, x0, eq
	str	x8, [sp, #544]
	adrp	x8, #2457600  // str "name"
	add	x8, x8, #1792
	str	x8, [sp, #472]
	mov	x0, x24
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cmp	x0, #0
	adrp	x8, #2449408  // str "\u0421\u0442\u0438\u043a\u0435\u0440"
	add	x8, x8, #288
	csel	x8, x8, x0, eq
	str	x8, [sp, #552]
	adrp	x8, #2519040  // str "anim"
	add	x8, x8, #192
	str	x8, [sp, #480]
	mov	x0, x24
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x8, x19, x0, eq
	str	x8, [sp, #560]
	adrp	x8, #2547712  // str "stat"
	add	x8, x8, #672
	str	x8, [sp, #488]
	mov	x0, x24
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x8, x19, x0, eq
	str	x8, [sp, #568]
	adrp	x8, #2523136  // str "type"
	add	x8, x8, #192
	str	x8, [sp, #496]
	adrp	x27, #2727936
	ldr	x19, [x27, #2576]
	mov	x0, x24
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #576]
	adrp	x8, #2547712  // str "w"
	add	x8, x8, #704
	str	x8, [sp, #504]
	ldr	x26, [x27, #2576]
	mov	x0, x24
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x0, x26
	ldr	x20, [sp, #144]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #584]
	adrp	x8, #2506752  // str "h"
	add	x8, x8, #864
	str	x8, [sp, #512]
	ldr	x21, [x27, #2576]
	mov	x0, x24
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #592]
	adrp	x8, #2547712  // str "fire"
	add	x8, x8, #736
	str	x8, [sp, #520]
	ldr	x27, [x27, #2576]
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #600]
	adrp	x8, #2727936
	ldr	x0, [x8, #2584]
	add	x2, sp, #528
	add	x3, sp, #448
	ldr	x1, [sp, #120]
	mov	w4, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldp	x0, x1, [sp, #104]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x8, [sp, #224]
	cmp	x22, x8
	b.lo	L18e08c
	add	x2, sp, #256
	add	x3, sp, #608
	ldp	x1, x0, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #224]
	cbnz	x0, L18dffc
L18e388:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x8, [sp, #48]
	ldr	x0, [x8, #8]
	adrp	x8, #2703360
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2547712  // str "streak.stickers.captured"
	add	x3, x3, #384
	ldr	x19, [sp, #104]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x26, x24, [sp, #56]
L18e3f0:
	mov	x0, x26
	bl	imp_objc_release
L18e3f8:
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2351104
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18e43c
	add	sp, sp, #1088
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L18e43c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L18e454
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18d768
L18e454:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18ea88 CLDStreak -captureOwnStickerFromObject: v24@0:8@16
CLDStreak_captureOwnStickerFromObject__18ea88:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #592
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x0, L18f1dc
	adrp	x8, #2727936
	ldr	x0, [x8, #2968]
	adrp	x8, #2707456
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	cbz	w0, L18f1dc
	ldr	x0, [x19, #72]
	adrp	x8, #2703360
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	str	x0, [sp, #56]
	adrp	x8, #2723840
	ldr	x1, [x8, #664]  // sel captureStickerCandidateFromObject:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	str	x19, [sp, #72]
	ldr	x0, [x19, #72]
	adrp	x8, #2711552
	ldr	x1, [x8, #32]  // sel allValues
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2703360
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #224
	str	x0, [sp, #136]
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18eca4
	ldr	x8, [sp, #224]
	ldr	x23, [x8]
	adrp	x8, #2723840
	adrp	x9, #2703360
	adrp	x10, #2707456
	adrp	x26, #2547712  // str "emoticonModel"
	add	x26, x26, #1408
L18eb78:
	mov	x28, #0
	ldr	x25, [x8, #736]
	ldr	x24, [x9, #2832]
	ldr	x8, [x10, #1664]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
	stp	x22, x8, [sp, #120]
L18eb94:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L18ebac
	ldr	x0, [sp, #136]
	bl	imp_objc_enumerationMutation
L18ebac:
	ldr	x8, [sp, #216]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x21
	b.eq	L18ecac
	mov	x20, x0
	mov	x0, x26
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbz	w0, #0, L18ec68
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x23
	mov	x23, x25
	mov	x25, x21
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #128]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x26
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, x26
	mov	x26, x27
	mov	x21, x25
	mov	x25, x23
	mov	x23, x22
	ldr	x22, [sp, #120]
	b.ne	L18ec70
	b	L18ecb4
L18ec68:
	mov	x0, x20
	bl	imp_objc_release
L18ec70:
	add	x28, x28, #1
	cmp	x22, x28
	b.ne	L18eb94
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2723840
	adrp	x9, #2703360
	adrp	x10, #2707456
	cbnz	x0, L18eb78
L18eca4:
	ldr	x0, [sp, #136]
	b	L18f1d8
L18ecac:
	mov	x0, x21
	bl	imp_objc_release
L18ecb4:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x19, [sp, #72]
	cbz	x20, L18f1dc
	str	x25, [sp, #32]
	str	x21, [sp, #48]
	adrp	x8, #2723840
	ldr	x1, [x8, #744]  // sel isOwn
	mov	x0, x20
	bl	imp_objc_msgSend
	str	w0, [sp, #44]
	adrp	x8, #2723840
	ldr	x1, [x8, #752]  // sel setIsOwn:
	str	x20, [sp, #104]
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	adrp	x8, #2719744
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2547712  // str "streak.stickers.own"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2351104
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2727936
	ldr	x0, [x8, #2784]
	adrp	x8, #2703360
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #144
	add	x3, sp, #320
	str	x0, [sp, #136]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x26, #2727936
	cbz	x0, L18eecc
	mov	x25, x0
	ldr	x8, [sp, #160]
	ldr	x27, [x8]
L18edac:
	mov	x19, #0
	adrp	x8, #2703360
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x20, [x8, #2936]
	adrp	x8, #2707456
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2703360
	ldr	x8, [x8, #3496]  // sel stickerID
	stp	x8, x9, [sp, #120]
	adrp	x8, #2707456
	ldr	x8, [x8, #904]  // sel isEqual:
	str	x8, [sp, #112]
	adrp	x8, #2703360
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #96]
L18edec:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L18ee04
	ldr	x0, [sp, #136]
	bl	imp_objc_enumerationMutation
L18ee04:
	ldr	x8, [sp, #152]
	ldr	x23, [x8, x19, lsl #3]
	ldr	x0, [x26, #2584]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L18eea0
	mov	x0, x23
	ldr	x1, [sp, #128]
	adrp	x2, #2531328  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x26
	mov	x26, x0
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	ldr	x1, [sp, #112]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	mov	x26, x28
	bl	imp_objc_release
	tbnz	w24, #0, L18eea0
	ldp	x0, x1, [sp, #88]
	mov	x2, x23
	bl	imp_objc_msgSend
L18eea0:
	add	x19, x19, #1
	cmp	x19, x25
	b.lo	L18edec
	add	x2, sp, #144
	add	x3, sp, #320
	ldr	x0, [sp, #136]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L18edac
L18eecc:
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	adrp	x8, #2732032
	ldr	x20, [x8, #432]
	ldr	x25, [sp, #104]
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #760]  // sel archivedDataWithRootObject:requiringSecureCoding:error:
	mov	x0, x20
	mov	x2, x19
	mov	w3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x24, [sp, #72]
L18ef2c:
	adrp	x22, #2531328  // str "id"
	add	x22, x22, #3264
	adrp	x8, #2703360
	ldr	x20, [x8, #3568]  // sel displayName
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2703360
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	adrp	x23, #2445312  // str ""
	add	x23, x23, #2368
	cbz	x0, L18efa8
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2703360
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2547712  // str "\u0421\u0442\u0438\u043a\u0435\u0440 TikTok"
	add	x2, x2, #1728
	bl	imp_objc_msgSend
	tbz	w0, #0, L18efb0
	adrp	x28, #2445312  // str ""
	add	x28, x28, #2368
	b	L18efc8
L18efa8:
	mov	x28, x23
	b	L18efd0
L18efb0:
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
L18efc8:
	mov	x0, x21
	bl	imp_objc_release
L18efd0:
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2723840
	ldr	x1, [x8, #472]  // sel setDisplayName:
	mov	x0, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	str	x22, [sp, #272]
	mov	x20, x25
	adrp	x8, #2703360
	ldr	x25, [x8, #3496]  // sel stickerID
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2453504  // str "name"
	add	x8, x8, #1792
	stp	x0, x28, [sp, #296]
	adrp	x9, #2543616  // str "stat"
	add	x9, x9, #672
	stp	x8, x9, [sp, #280]
	adrp	x8, #2699264
	ldr	x1, [x8, #3640]  // sel staticURL
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	csel	x8, x23, x0, eq
	str	x8, [sp, #312]
	ldr	x0, [x26, #2584]
	adrp	x8, #2699264
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #296
	add	x3, sp, #272
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2703360
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x27, L18f0c4
	adrp	x8, #2703360
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2523136  // str "data"
	add	x3, x3, #3680
	mov	x0, x22
	mov	x2, x27
	bl	imp_objc_msgSend
L18f0c4:
	adrp	x8, #2707456
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	ldr	x20, [sp, #88]
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x19, [sp, #64]
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #25
	ldr	x21, [sp, #48]
	b.lo	L18f120
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	sub	x3, x0, #24
	adrp	x8, #2703360
	ldr	x1, [x8, #368]  // sel removeObjectsInRange:
	mov	x0, x20
	mov	w2, #24
	bl	imp_objc_msgSend
L18f120:
	ldr	x0, [x24, #8]
	adrp	x8, #2699264
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2543616  // str "streak.stickers.own"
	add	x3, x3, #2208
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	w8, [sp, #44]
	cbz	w8, L18f15c
	ldr	x0, [x24, #72]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	cmp	x0, x8
	b.eq	L18f1ac
L18f15c:
	ldr	x0, [sp, #104]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2543616  // str " \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043e \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430"
	add	x8, x8, #2272
	cmp	x27, #0
	csel	x8, x8, x23, eq
	adrp	x9, #2719744
	ldr	x1, [x9, #552]  // sel journal:
	stp	x0, x8, [sp, #8]
	str	x28, [sp]
	adrp	x2, #2543616  // str "\u0421\u0432\u043e\u0439 \u0441\u0442\u0438\u043a\u0435\u0440 \u0437\u0430\u043f\u043e\u043c\u043d\u0435\u043d: %@ (%@)%@"
	add	x2, x2, #2240
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L18f1ac:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
L18f1d8:
	bl	imp_objc_release
L18f1dc:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2347008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18f21c
	add	sp, sp, #592
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L18f21c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L18f240
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x27, #0
	ldr	x24, [sp, #72]
	ldr	x25, [sp, #104]
	b	L18ef2c
L18f240:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18f248 CLDStreak -captureFavoriteItems: v24@0:8@16
CLDStreak_captureFavoriteItems__18f248:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #816
	mov	x23, x0
	adrp	x8, #2347008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x0, [x8, #2592]
	adrp	x8, #2699264
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2699264
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	str	x1, [sp, #296]
	bl	imp_objc_msgSend
	cbz	w0, L18fc38
	adrp	x8, #2699264
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18fc38
	adrp	x8, #2723840
	ldr	x0, [x8, #2968]
	adrp	x8, #2703360
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	tbz	w0, #0, L18f9a0
	ldr	x0, [x23, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2543616  // str "streak.stickers.own"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2347008
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #8]
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2723840
	ldr	x0, [x8, #2784]
	adrp	x8, #2699264
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	adrp	x8, #2723840
	ldr	x0, [x8, #3096]
	adrp	x8, #2703360
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #400]
	str	x20, [sp, #24]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2699264
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	sub	x3, x29, #240
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #64]
	stp	x24, x21, [sp, #248]
	str	x22, [sp, #16]
	cbz	x0, L18f9f4
	str	xzr, [sp, #216]
	ldr	x8, [sp, #384]
	ldr	x25, [x8]
	adrp	x26, #2543616  // str "base.stickerID"
	add	x26, x26, #2304
	nop
	ldr	d8, #858416
	stp	x25, x20, [sp, #48]
L18f3e0:
	mov	x19, #0
	adrp	x8, #2703360
	ldr	x28, [x8, #936]  // sel stringValue
	adrp	x8, #2699264
	ldr	x8, [x8, #2832]  // sel respondsToSelector:
	str	x8, [sp, #272]
	adrp	x8, #2699264
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #288]
	adrp	x8, #2699264
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x8, [x8, #3928]
	stp	x8, x9, [sp, #232]
	adrp	x8, #2699264
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #224]
	adrp	x8, #2703360
	ldr	x9, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2699264
	ldr	x8, [x8, #3184]  // sel new
	str	x8, [sp, #40]
	adrp	x8, #2719744
	ldr	x8, [x8, #448]  // sel setStickerID:
	stp	x8, x9, [sp, #168]
	adrp	x8, #2719744
	ldr	x9, [x8, #488]  // sel setStaticURL:
	nop
	ldr	x8, [x8, #480]
	stp	x8, x9, [sp, #152]
	adrp	x8, #2719744
	ldr	x9, [x8, #472]  // sel setDisplayName:
	nop
	ldr	x8, [x8, #512]
	stp	x8, x9, [sp, #136]
	adrp	x8, #2719744
	ldr	x9, [x8, #504]  // sel setWidth:
	nop
	ldr	x8, [x8, #688]
	stp	x8, x9, [sp, #120]
	adrp	x8, #2719744
	ldr	x9, [x8, #752]  // sel setIsOwn:
	adrp	x8, #2703360
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #192]
	adrp	x8, #2719744
	ldr	x8, [x8, #760]  // sel archivedDataWithRootObject:requiringSecureCoding:error:
	stp	x8, x9, [sp, #104]
	adrp	x8, #2699264
	ldr	x9, [x8, #3568]  // sel displayName
	nop
	ldr	x8, [x8, #2728]
	stp	x8, x9, [sp, #88]
	adrp	x8, #2699264
	ldr	x9, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #264]
	adrp	x8, #2703360
	ldr	x8, [x8, #680]  // sel mutableCopy
	stp	x8, x9, [sp, #72]
	str	x28, [sp, #280]
L18f4d8:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L18f4f0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L18f4f0:
	ldr	x8, [sp, #376]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	mov	x1, x26
	bl	sub_18fc9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #272]
	mov	x2, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L18f538
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L18f564
L18f538:
	adrp	x8, #2723840
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x22, xzr, ne
	bl	imp_objc_retain
L18f564:
	mov	x28, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	cbz	x0, L18f940
	mov	x0, x28
	ldr	x1, [sp, #240]
	adrp	x2, #2531328  // str "0"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18f940
	mov	x0, x24
	ldr	x1, [sp, #232]
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18f940
	mov	x0, x24
	ldr	x1, [sp, #224]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x27
	adrp	x1, #2543616  // str "base.thumbnail.urlList"
	add	x1, x1, #2336
	bl	sub_18fc9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_18fd18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L18f5f8
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x24, #2543616  // str "base.image.urlList"
	add	x24, x24, #2368
	b	L18f630
L18f5f8:
	mov	x0, x27
	adrp	x24, #2543616  // str "base.image.urlList"
	add	x24, x24, #2368
	mov	x1, x24
	bl	sub_18fc9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_18fd18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
L18f630:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	bl	sub_18fc9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_18fd18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	csel	x0, x25, x0, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	adrp	x1, #2543616  // str "base.title"
	add	x1, x1, #2400
	bl	sub_18fc9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x23, #72]
	ldr	x1, [sp, #176]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L18f6d0
	mov	x0, x26
	bl	imp_objc_retain
	b	L18f6e0
L18f6d0:
	adrp	x8, #2727936
	ldr	x0, [x8, #424]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
L18f6e0:
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #168]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #160]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #152]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2723840
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	adrp	x2, #2441216  // str ""
	add	x2, x2, #2368
	cbz	w0, L18f764
	mov	x0, x20
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	cmp	x0, #0
	adrp	x8, #2441216  // str ""
	add	x8, x8, #2368
	csel	x2, x8, x20, eq
L18f764:
	mov	x0, x21
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #136]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #120]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #112]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x23, #72]
	ldr	x1, [sp, #192]
	mov	x2, x21
	mov	x3, x28
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x0, [x8, #432]
	ldr	x1, [sp, #104]
	mov	x2, x27
	mov	w3, #0
	mov	x4, #0
	stp	x20, x24, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
L18f7f0:
	str	x28, [sp, #640]
	adrp	x8, #2527232  // str "id"
	add	x8, x8, #3264
	str	x8, [sp, #608]
	adrp	x8, #2453504  // str "name"
	add	x8, x8, #1792
	str	x8, [sp, #616]
	mov	x0, x21
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x25, #0
	adrp	x8, #2441216  // str ""
	add	x8, x8, #2368
	csel	x8, x8, x25, eq
	str	x0, [sp, #648]
	str	x8, [sp, #656]
	adrp	x8, #2543616  // str "stat"
	add	x8, x8, #672
	str	x8, [sp, #624]
	adrp	x8, #2543616  // str "fav"
	add	x8, x8, #2432
	str	x8, [sp, #632]
	adrp	x8, #2723840
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #88]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #664]
	adrp	x8, #2723840
	ldr	x0, [x8, #2584]
	add	x2, sp, #640
	add	x3, sp, #608
	ldr	x1, [sp, #80]
	mov	w4, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x27, L18f8e0
	mov	x0, x26
	ldr	x1, [sp, #192]
	mov	x2, x27
	adrp	x3, #2523136  // str "data"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
L18f8e0:
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #224]
	mov	x2, x26
	bl	imp_objc_msgSend
	ldr	x8, [sp, #216]
	add	x8, x8, #1
	str	x8, [sp, #216]
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldp	x20, x23, [sp, #56]
	ldp	x24, x21, [sp, #248]
	ldr	x25, [sp, #48]
	adrp	x26, #2543616  // str "base.stickerID"
	add	x26, x26, #2304
L18f940:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #264]
	cmp	x8, x19
	ldr	x28, [sp, #280]
	b.ne	L18f4d8
	b	L18f980
	cmp	w1, #1
	b.ne	L18fc80
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x27, #0
	b	L18f7f0
L18f980:
	add	x2, sp, #368
	sub	x3, x29, #240
	mov	x0, x20
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L18f3e0
	b	L18f9f8
L18f9a0:
	adrp	x8, #2347008
	ldr	x8, [x8, #768]
	str	x8, [sp, #432]
	nop
	ldr	d0, #855184
	adr	x8, #724
	nop
	str	d0, [sp, #440]
	adrp	x9, #2347008
	add	x9, x9, #2944
	stp	x8, x9, [sp, #448]
	str	x23, [sp, #464]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #472]
	adrp	x0, #2347008
	ldr	x0, [x0, #808]
	add	x1, sp, #432
	bl	imp_dispatch_async
	ldr	x0, [sp, #472]
	b	L18fc34
L18f9f4:
	str	xzr, [sp, #216]
L18f9f8:
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	ldr	x0, [sp, #8]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #304
	add	x3, sp, #480
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x23, #2723840
	cbz	x0, L18fb7c
	mov	x22, x0
	ldr	x8, [sp, #320]
	ldr	x20, [x8]
L18fa40:
	mov	x26, #0
	adrp	x8, #2703360
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2699264
	ldr	x25, [x8, #3928]  // sel containsObject:
	adrp	x8, #2703360
	ldr	x9, [x8, #856]  // sel boolValue
	adrp	x8, #2699264
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #280]
L18fa68:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L18fa80
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L18fa80:
	ldr	x8, [sp, #312]
	ldr	x28, [x8, x26, lsl #3]
	ldr	x0, [x23, #2584]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	cbz	w0, L18fb50
	mov	x0, x28
	mov	x1, x24
	adrp	x2, #2527232  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x8, #2441216  // str ""
	add	x8, x8, #2368
	csel	x2, x8, x0, eq
	ldr	x0, [sp, #248]
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L18faf8
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [sp, #256]
	b	L18fb50
L18faf8:
	mov	x0, x28
	mov	x1, x24
	adrp	x2, #2543616  // str "fav"
	add	x2, x2, #2432
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x23
	adrp	x23, #2723840
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x21, [sp, #256]
	tbnz	w27, #0, L18fb50
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #280]
	mov	x2, x28
	bl	imp_objc_msgSend
L18fb50:
	add	x26, x26, #1
	cmp	x26, x22
	b.lo	L18fa68
	add	x2, sp, #304
	add	x3, sp, #480
	mov	x0, x19
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L18fa40
L18fb7c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #184]
	mov	x0, x22
	ldr	x20, [sp, #16]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #81
	b.lo	L18fbc4
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	sub	x3, x0, #80
	adrp	x8, #2703360
	ldr	x1, [x8, #368]  // sel removeObjectsInRange:
	mov	x0, x22
	mov	w2, #80
	bl	imp_objc_msgSend
L18fbc4:
	ldr	x21, [sp, #64]
	ldr	x0, [x21, #8]
	adrp	x8, #2699264
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2543616  // str "streak.stickers.own"
	add	x3, x3, #2208
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #4952064
	ldr	x9, [x8, #1400]
	ldr	x10, [sp, #216]
	cmp	x10, x9
	ldr	x20, [sp, #24]
	ldr	x23, [sp, #248]
	b.eq	L18fc20
	str	x10, [x8, #1400]
	adrp	x8, #2719744
	ldr	x1, [x8, #552]  // sel journal:
	str	x10, [sp]
	adrp	x2, #2543616  // str "\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u044b\u0435 \u0441\u0442\u0438\u043a\u0435\u0440\u044b: %lu \u0432 \u043a\u044d\u0448\u0435"
	add	x2, x2, #2464
	mov	x0, x21
	bl	imp_objc_msgSend
L18fc20:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
L18fc34:
	bl	imp_objc_release
L18fc38:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2347008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18fc7c
	add	sp, sp, #816
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L18fc7c:
	bl	imp___stack_chk_fail
L18fc80:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18fee0 CLDStreak -loadFavoritesWithCompletion: v24@0:8@?16
CLDStreak_loadFavoritesWithCompletion__18fee0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #4956160
	add	x0, x0, #1120
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	adrp	x1, #2543616  // str "favoriteStickerItems"
	add	x1, x1, #2496
	bl	sub_18fc9c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2723840
	ldr	x0, [x8, #2592]
	adrp	x8, #2699264
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2699264
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L18ff70
	adrp	x8, #2719744
	ldr	x1, [x8, #768]  // sel captureFavoriteItems:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L18ff70:
	cbz	x19, L18ff84
	adrp	x0, #2347008
	ldr	x0, [x0, #808]
	mov	x1, x19
	bl	imp_dispatch_async
L18ff84:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 18ffa0 CLDStreak -restoreOwnStickers v16@0:8
CLDStreak_restoreOwnStickers_18ffa0:
	sub	sp, sp, #496
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	adrp	x8, #2347008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	str	x0, [sp, #160]
	ldr	x0, [x0, #8]
	adrp	x8, #2715648
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2543616  // str "streak.stickers.own"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2342912
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2695168
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	add	x3, sp, #240
	mov	x0, x23
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1905ec
	adrp	x8, #2342912
	ldr	x8, [x8, #232]
	ldr	x9, [sp, #192]
	ldr	x26, [x9]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	adrp	x25, #2719744
	nop
	ldr	d8, #855192
	stp	x26, x23, [sp, #112]
L190078:
	mov	x20, #0
	adrp	x8, #2695168
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	adrp	x8, #2699264
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2715648
	ldr	x8, [x8, #736]  // sel rawEmoticonModel
	str	x8, [sp, #152]
	adrp	x8, #2715648
	ldr	x8, [x8, #744]  // sel isOwn
	str	x8, [sp, #128]
	adrp	x8, #2715648
	ldr	x9, [x8, #776]  // sel initForReadingFromData:error:
	nop
	ldr	x8, [x8, #784]
	stp	x8, x9, [sp, #80]
	adrp	x8, #2715648
	ldr	x9, [x8, #792]  // sel decodeObjectForKey:
	nop
	ldr	x8, [x8, #800]
	stp	x8, x9, [sp, #64]
	adrp	x8, #2695168
	ldr	x9, [x8, #3184]  // sel new
	adrp	x8, #2715648
	ldr	x8, [x8, #448]  // sel setStickerID:
	stp	x8, x9, [sp, #48]
	adrp	x8, #2715648
	ldr	x9, [x8, #504]  // sel setWidth:
	nop
	ldr	x8, [x8, #512]
	stp	x8, x9, [sp, #32]
	adrp	x8, #2699264
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	str	x8, [sp, #24]
	adrp	x8, #2715648
	ldr	x9, [x8, #752]  // sel setIsOwn:
	nop
	ldr	x8, [x8, #472]
	stp	x8, x9, [sp, #136]
	adrp	x8, #2695168
	ldr	x9, [x8, #2944]  // sel length
	adrp	x8, #2715648
	ldr	x8, [x8, #488]  // sel setStaticURL:
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #168]
	adrp	x8, #2715648
	ldr	x8, [x8, #688]  // sel setRawEmoticonModel:
	stp	x9, x8, [sp, #96]
L190148:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L190160
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L190160:
	ldr	x8, [sp, #184]
	ldr	x24, [x8, x20, lsl #3]
	ldr	x0, [x25, #2584]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1905a8
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2523136  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2719744
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, L1905a8
	ldr	x8, [sp, #160]
	ldr	x19, [x8, #72]
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2523136  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L19025c
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w22, #0, L19059c
L19025c:
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2519040  // str "data"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2719744
	ldr	x0, [x8, #2888]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w22, L190354
	adrp	x8, #2723840
	ldr	x0, [x8, #440]
	mov	x26, #0
	bl	imp_objc_alloc
	mov	x19, x0
	mov	x26, #0
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2519040  // str "data"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x26, #0
	mov	x0, x19
	ldr	x1, [sp, #88]
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x26, #0
	mov	x0, x19
	ldr	x1, [sp, #80]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x26, #0
	mov	x0, x19
	ldr	x1, [sp, #72]
	ldr	x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	b	L190358
L190354:
	mov	x26, #0
L190358:
	adrp	x22, #2449408  // str "name"
	add	x22, x22, #1792
	cbnz	x25, L19041c
	adrp	x8, #2723840
	ldr	x0, [x8, #424]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	mov	x1, x27
	adrp	x22, #2523136  // str "id"
	add	x22, x22, #3264
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #32]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x8, [sp, #160]
	ldr	x19, [x8, #72]
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	ldr	x1, [sp, #24]
	mov	x2, x25
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	adrp	x22, #2449408  // str "name"
	add	x22, x22, #1792
	bl	imp_objc_release
L19041c:
	mov	x0, x25
	ldr	x1, [sp, #144]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2719744
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1904a4
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #136]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L1904b8
L1904a4:
	mov	x0, x25
	ldr	x1, [sp, #136]
	adrp	x2, #2539520  // str "\u041c\u043e\u0439 \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x2, x2, #2528
	bl	imp_objc_msgSend
L1904b8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x27
	adrp	x22, #2539520  // str "stat"
	add	x22, x22, #672
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2719744
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L190574
	mov	x0, x24
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x23, L19057c
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2539520  // str "stat"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #8]
	mov	x2, x19
	bl	imp_objc_msgSend
L190574:
	mov	x0, x19
	bl	imp_objc_release
L19057c:
	cbz	x26, L190590
	mov	x0, x25
	ldr	x1, [sp, #104]
	mov	x2, x26
	bl	imp_objc_msgSend
L190590:
	mov	x0, x26
	bl	imp_objc_release
	ldp	x26, x23, [sp, #112]
L19059c:
	mov	x0, x25
	bl	imp_objc_release
	adrp	x25, #2719744
L1905a8:
	add	x20, x20, #1
	ldr	x8, [sp, #168]
	cmp	x8, x20
	b.ne	L190148
	b	L1905d0
	cmp	w1, #1
	b.ne	L190634
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L190358
L1905d0:
	add	x2, sp, #176
	add	x3, sp, #240
	mov	x0, x23
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L190078
L1905ec:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2342912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L190630
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	add	sp, sp, #496
	ret
L190630:
	bl	imp___stack_chk_fail
L190634:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19063c CLDStreak -ownStickers @16@0:8
CLDStreak_ownStickers_19063c:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	x19, x0
	adrp	x8, #2342912
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2715648
	ldr	x1, [x8, #808]  // sel restoreOwnStickers
	bl	imp_objc_msgSend
	adrp	x8, #2719744
	ldr	x0, [x8, #2784]
	adrp	x8, #2695168
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	str	x19, [sp, #32]
	ldr	x0, [x19, #8]
	adrp	x8, #2711552
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2539520  // str "streak.stickers.own"
	add	x2, x2, #2208
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2342912
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2695168
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x19, [sp, #48]
	mov	x0, x19
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L190874
	mov	x23, x0
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x21, #2719744
L190730:
	mov	x22, #0
	adrp	x8, #2695168
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x26, [x8, #2936]
	adrp	x8, #2699264
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2715648
	ldr	x28, [x8, #744]  // sel isOwn
	nop
	ldr	x8, [x8, #736]
	str	x8, [sp, #40]
	adrp	x8, #2695168
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #24]
L19076c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	ldr	x9, [sp, #56]
	cmp	x8, x9
	b.eq	L190788
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
L190788:
	ldr	x8, [sp, #72]
	ldr	x24, [x8, x22, lsl #3]
	ldr	x0, [x21, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L190800
	ldr	x8, [sp, #32]
	ldr	x19, [x8, #72]
	mov	x0, x24
	mov	x1, x27
	adrp	x2, #2523136  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L190804
L190800:
	mov	x24, #0
L190804:
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L190840
	mov	x0, x24
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, L190840
	ldp	x0, x1, [sp, #16]
	mov	x2, x24
	bl	imp_objc_msgSend
L190840:
	mov	x0, x24
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x23
	b.lo	L19076c
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L190730
L190874:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2342912
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1908b8
	ldr	x0, [sp, #16]
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L1908b8:
	bl	imp___stack_chk_fail

// @function 1908bc CLDStreak -scanEmoticonManagersForRealStickers v16@0:8
CLDStreak_scanEmoticonManagersForRealStickers_1908bc:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #1072
	mov	x19, x0
	adrp	x8, #2342912
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2715648
	ldr	x1, [x8, #808]  // sel restoreOwnStickers
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	adrp	x8, #2539520  // str "AWEIMEmoticonDataManager"
	add	x8, x8, #2560
	adrp	x9, #2539520  // str "TTKIMEmoticonDataManager"
	add	x9, x9, #2592
	str	x8, [sp, #896]
	str	x9, [sp, #904]
	adrp	x8, #2539520  // str "AWEIMStickerDataManager"
	add	x8, x8, #2624
	adrp	x9, #2539520  // str "AWEStreakManager"
	add	x9, x9, #2656
	str	x8, [sp, #912]
	str	x9, [sp, #920]
	adrp	x8, #2719744
	ldr	x0, [x8, #2592]
	adrp	x8, #2695168
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #896
	str	x1, [sp, #32]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2695168
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	sub	x3, x29, #240
	str	x0, [sp, #8]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L190e88
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	str	x8, [sp, #16]
L190994:
	mov	x20, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #24]
L1909a4:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #16]
	cmp	x8, x9
	b.eq	L1909c0
	ldr	x0, [sp, #8]
	bl	imp_objc_enumerationMutation
L1909c0:
	ldr	x8, [sp, #344]
	str	x20, [sp, #40]
	ldr	x8, [x8, x20, lsl #3]
	str	x8, [sp, #888]
	adrp	x21, #2719744
	ldr	x0, [x21, #2592]
	add	x2, sp, #888
	ldr	x23, [sp, #32]
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2453504  // str "sharedInstance"
	add	x8, x8, #3616
	str	x8, [sp, #864]
	adrp	x8, #2539520  // str "sharedManager"
	add	x8, x8, #960
	str	x8, [sp, #872]
	adrp	x8, #2539520  // str "defaultManager"
	add	x8, x8, #2688
	str	x8, [sp, #880]
	ldr	x0, [x21, #2592]
	add	x2, sp, #864
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	str	x23, [sp, #80]
	cbz	x23, L190e50
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2539520  // str "streakSticker"
	add	x8, x8, #2720
	str	x8, [sp, #664]
	adrp	x8, #2539520  // str "fireSticker"
	add	x8, x8, #2752
	str	x8, [sp, #672]
	adrp	x8, #2539520  // str "defaultStreakEmoticon"
	add	x8, x8, #2784
	str	x8, [sp, #680]
	adrp	x8, #2539520  // str "streakGuideEmoticonModel"
	add	x8, x8, #2816
	str	x8, [sp, #688]
	adrp	x8, #2539520  // str "recentStickers"
	add	x8, x8, #2848
	str	x8, [sp, #696]
	adrp	x8, #2539520  // str "favoriteStickers"
	add	x8, x8, #2880
	str	x8, [sp, #704]
	adrp	x8, #2539520  // str "greetingStickers"
	add	x8, x8, #2912
	str	x8, [sp, #712]
	adrp	x8, #2539520  // str "allEmoticonPackages"
	add	x8, x8, #2944
	str	x8, [sp, #720]
	adrp	x8, #2539520  // str "emoticonPackages"
	add	x8, x8, #2976
	str	x8, [sp, #728]
	adrp	x8, #2719744
	ldr	x0, [x8, #2592]
	add	x2, sp, #664
	ldr	x1, [sp, #32]
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #272
	add	x3, sp, #736
	str	x0, [sp, #56]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L190e48
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	str	x8, [sp, #72]
L190b2c:
	mov	x10, #0
	adrp	x8, #2699264
	ldr	x9, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2695168
	ldr	x8, [x8, #2928]  // sel class
	stp	x8, x9, [sp, #128]
	adrp	x8, #2695168
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	str	x8, [sp, #120]
	adrp	x8, #2715648
	ldr	x8, [x8, #664]  // sel captureStickerCandidateFromObject:
	str	x8, [sp, #48]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #88]
L190b68:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	L190b8c
	ldr	x0, [sp, #56]
	mov	x20, x10
	bl	imp_objc_enumerationMutation
	mov	x10, x20
L190b8c:
	ldr	x8, [sp, #280]
	str	x10, [sp, #96]
	ldr	x2, [x8, x10, lsl #3]
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L190df0
	adrp	x8, #2719744
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	w0, L190de0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #208
	add	x3, sp, #536
	str	x0, [sp, #104]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #64]
	cbz	x0, L190dd0
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	str	x8, [sp, #112]
L190c18:
	mov	x26, #0
	adrp	x8, #2715648
	ldr	x25, [x8, #664]  // sel captureStickerCandidateFromObject:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L190c2c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	ldr	x9, [sp, #112]
	cmp	x8, x9
	b.eq	L190c48
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L190c48:
	ldr	x8, [sp, #216]
	ldr	x20, [x8, x26, lsl #3]
	mov	x0, x19
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #136]
	adrp	x2, #2539520  // str "emoticons"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L190c90
	mov	x0, x24
	bl	imp_objc_retain
	b	L190cac
L190c90:
	mov	x0, x20
	ldr	x1, [sp, #136]
	adrp	x2, #2539520  // str "stickers"
	add	x2, x2, #3040
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L190cac:
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2719744
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	w0, L190d7c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #144
	add	x3, sp, #408
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L190d74
	ldr	x8, [sp, #160]
	ldr	x21, [x8]
L190d14:
	mov	x27, #0
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L190d20:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L190d38
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L190d38:
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x27, lsl #3]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	add	x27, x27, #1
	cmp	x23, x27
	b.ne	L190d20
	add	x2, sp, #144
	add	x3, sp, #408
	mov	x0, x24
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L190d14
L190d74:
	mov	x0, x24
	bl	imp_objc_release
L190d7c:
	mov	x0, x20
	bl	imp_objc_release
L190d84:
	add	x26, x26, #1
	cmp	x26, x28
	b.ne	L190c2c
	b	L190db4
	b	L190da0
	b	L190da0
	b	L190da0
L190da0:
	cmp	w1, #1
	b.ne	L190e18
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L190d84
L190db4:
	add	x2, sp, #208
	add	x3, sp, #536
	ldr	x0, [sp, #104]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L190c18
L190dd0:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x20, [sp, #64]
	b	L190df0
L190de0:
	mov	x0, x19
	ldr	x1, [sp, #48]
	mov	x2, x20
	bl	imp_objc_msgSend
L190df0:
	mov	x0, x20
	bl	imp_objc_release
L190df8:
	ldp	x8, x10, [sp, #88]
	add	x10, x10, #1
	cmp	x10, x8
	b.ne	L190b68
	b	L190e2c
	b	L190e18
	b	L190e18
	b	L190e18
L190e18:
	cmp	w1, #1
	b.ne	L1913ac
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L190df8
L190e2c:
	add	x2, sp, #272
	add	x3, sp, #736
	ldr	x0, [sp, #56]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L190b2c
L190e48:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
L190e50:
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x20, [sp, #40]
	add	x20, x20, #1
	ldr	x8, [sp, #24]
	cmp	x20, x8
	b.ne	L1909a4
	add	x2, sp, #336
	sub	x3, x29, #240
	ldr	x0, [sp, #8]
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L190994
L190e88:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	adrp	x24, #2719744
	ldr	x0, [x24, #2568]
	adrp	x8, #2695168
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2695168
	ldr	x21, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2437120  // str "streak.stickerID"
	add	x2, x2, #3488
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L190ee8
	mov	x0, x23
	bl	imp_objc_retain
	b	L190f08
L190ee8:
	ldr	x0, [x19, #8]
	adrp	x8, #2699264
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2437120  // str "streak.stickerID"
	add	x2, x2, #3488
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L190f08:
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2437120  // str "streak.stickerURL"
	add	x2, x2, #3520
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L190f60
	mov	x0, x21
	bl	imp_objc_retain
	b	L190f80
L190f60:
	ldr	x0, [x19, #8]
	adrp	x8, #2699264
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2437120  // str "streak.stickerURL"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L190f80:
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #2719744
	ldr	x0, [x24, #2632]
	adrp	x8, #2695168
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2695168
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L191360
	adrp	x8, #2695168
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L191360
	adrp	x8, #2695168
	ldr	x22, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2441216  // str "|"
	add	x2, x2, #128
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x24, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	stp	x26, x25, [sp, #8]
	cbz	w0, L19105c
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L19105c
	adrp	x2, #2437120  // str "|"
	add	x2, x2, #128
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L19106c
L19105c:
	adrp	x8, #2338816
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
L19106c:
	mov	x28, x0
	adrp	x21, #2691072
	ldr	x20, [x21, #3520]  // sel count
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L19134c
	mov	x25, #0
	adrp	x8, #2691072
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x8, [x8, #3680]
	stp	x8, x9, [sp, #128]
	adrp	x8, #2691072
	ldr	x9, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	adrp	x8, #2695168
	ldr	x8, [x8, #456]  // sel objectForKeyedSubscript:
	stp	x8, x9, [sp, #112]
	adrp	x8, #2691072
	ldr	x9, [x8, #3184]  // sel new
	adrp	x8, #2711552
	ldr	x8, [x8, #448]  // sel setStickerID:
	stp	x8, x9, [sp, #96]
	adrp	x8, #2711552
	ldr	x9, [x8, #472]  // sel setDisplayName:
	nop
	ldr	x10, [x8, #480]
	adrp	x8, #2691072
	ldr	x8, [x8, #3648]  // sel animateURL
	stp	x8, x9, [sp, #80]
	adrp	x8, #2711552
	ldr	x9, [x8, #488]  // sel setStaticURL:
	nop
	ldr	x8, [x8, #504]
	stp	x8, x9, [sp, #64]
	adrp	x8, #2711552
	ldr	x9, [x8, #512]  // sel setHeight:
	nop
	ldr	x8, [x8, #520]
	stp	x8, x9, [sp, #48]
	adrp	x8, #2695168
	ldr	x8, [x8, #656]  // sel setObject:forKeyedSubscript:
	stp	x10, x8, [sp, #32]
	nop
	ldr	d8, #850924
	ldr	x21, [x21, #3520]
L191124:
	mov	x0, x23
	ldr	x1, [sp, #136]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2715648
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	ldr	x1, [sp, #120]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L191328
	ldr	x0, [x19, #72]
	ldr	x1, [sp, #112]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbnz	x22, L191328
	adrp	x8, #2719744
	ldr	x0, [x8, #424]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x22, x0
	ldr	x1, [sp, #96]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #88]
	adrp	x2, #2535424  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u00ab\u041e\u0433\u043e\u043d\u044c\u00bb (TikTok)"
	add	x2, x2, #3072
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.hs	L191298
	mov	x0, x28
	ldr	x1, [sp, #136]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #24]
	adrp	x8, #2715648
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	ldr	x1, [sp, #120]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x28
	mov	x28, x27
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #32]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x28
	mov	x28, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	b	L1912a8
L191298:
	mov	x0, x22
	ldr	x1, [sp, #32]
	mov	x2, #0
	bl	imp_objc_msgSend
L1912a8:
	mov	x0, x22
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	ldr	x1, [sp, #72]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #64]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #56]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	cmp	x25, #0
	cset	w2, eq
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	ldr	x0, [x19, #72]
	ldr	x1, [sp, #40]
	mov	x2, x22
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L191328:
	mov	x0, x24
	bl	imp_objc_release
	add	x25, x25, #1
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x21
	cmp	x25, x0
	b.lo	L191124
L19134c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldp	x26, x25, [sp, #8]
L191360:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2338816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1913b4
	add	sp, sp, #1072
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L1913ac:
	bl	imp__Unwind_Resume
	brk	#0x1
L1913b4:
	bl	imp___stack_chk_fail

// @function 1913b8 CLDStreak -availableStickers @16@0:8
CLDStreak_availableStickers_1913b8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2711552
	ldr	x1, [x8, #816]  // sel scanEmoticonManagersForRealStickers
	bl	imp_objc_msgSend
	ldr	x0, [x19, #72]
	adrp	x8, #2699264
	ldr	x1, [x8, #32]  // sel allValues
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2695168
	ldr	x1, [x8, #1072]  // sel sortedArrayUsingComparator:
	adrp	x2, #2420736
	add	x2, x2, #2128
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 191554 CLDStreak -resolvedActiveStickerCandidate @16@0:8
CLDStreak_resolvedActiveStickerCandidate_191554:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x21, x0
	adrp	x8, #2338816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2711552
	ldr	x1, [x8, #824]  // sel availableStickers
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1916f4
	adrp	x8, #2691072
	ldr	x1, [x8, #3504]  // sel selectedStickerID
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L191620
	ldr	x0, [x21, #72]
	adrp	x8, #2695168
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L191620
	ldr	x0, [x21, #72]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1916e8
L191620:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2691072
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1916cc
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2711552
L191664:
	mov	x27, #0
	ldr	x23, [x26, #680]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L191674:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L19168c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L19168c:
	ldr	x8, [sp, #8]
	ldr	x24, [x8, x27, lsl #3]
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1916fc
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L191674
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L191664
L1916cc:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
L1916e8:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L191710
L1916f4:
	mov	x22, #0
	b	L191718
L1916fc:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
L191710:
	mov	x0, x20
	bl	imp_objc_release
L191718:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2338816
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19175c
	mov	x0, x22
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L19175c:
	bl	imp___stack_chk_fail

// @function 191760 CLDStreak -isSelectedStickerAvailable B16@0:8
CLDStreak_isSelectedStickerAvailable_191760:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x0, #2535424  // str "AWEIMStickerMessage"
	add	x0, x0, #3104
	bl	imp_NSClassFromString
	cbnz	x0, L191790
	adrp	x0, #2535424  // str "TTKIMStickerMessage"
	add	x0, x0, #3136
	bl	imp_NSClassFromString
	cbz	x0, L1917c4
L191790:
	adrp	x8, #2711552
	ldr	x1, [x8, #832]  // sel resolvedActiveStickerCandidate
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w19, ne
	bl	imp_objc_release
L1917b4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1917c4:
	mov	w19, #0
	b	L1917b4

// @function 1917cc CLDStreak -buildConfiguredMessageWithError: @24@0:8^@16
CLDStreak_buildConfiguredMessageWithError__1917cc:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x2
	mov	x19, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #3472]  // sel contentType
	bl	imp_objc_msgSend
	cbz	x0, L19181c
	adrp	x8, #2711552
	ldr	x1, [x8, #848]  // sel buildTextMessageWithError:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L1918c0
L19181c:
	str	xzr, [sp, #8]
	adrp	x8, #2711552
	ldr	x1, [x8, #840]  // sel buildStickerMessageWithError:
	add	x2, sp, #8
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #8]
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x20, L191860
	mov	x0, x20
	bl	imp_objc_retain
	mov	x22, x0
	b	L1918b0
L191860:
	adrp	x8, #2711552
	ldr	x1, [x8, #848]  // sel buildTextMessageWithError:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1918b0
	adrp	x8, #2535424  // str "\u043d\u0435\u0442 \u0432 \u043a\u044d\u0448\u0435 TikTok"
	add	x8, x8, #3200
	cmp	x21, #0
	csel	x8, x8, x21, eq
	adrp	x9, #2711552
	ldr	x1, [x9, #552]  // sel journal:
	str	x8, [sp]
	adrp	x2, #2535424  // str "\u0441\u0442\u0438\u043a\u0435\u0440 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d (%@) \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e \u0442\u0435\u043a\u0441\u0442"
	add	x2, x2, #3168
	mov	x0, x19
	bl	imp_objc_msgSend
L1918b0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1918c0:
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 1918d8 CLDStreak -buildStickerMessageWithError: @24@0:8^@16
CLDStreak_buildStickerMessageWithError__1918d8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #544
	mov	x20, x2
	mov	x21, x0
	adrp	x8, #2338816
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2711552
	ldr	x1, [x8, #832]  // sel resolvedActiveStickerCandidate
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L191a7c
	adrp	x8, #2691072
	ldr	x1, [x8, #3496]  // sel stickerID
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L191a7c
	adrp	x8, #2711552
	ldr	x22, [x8, #736]  // sel rawEmoticonModel
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	cbz	x0, L191a54
	adrp	x0, #2535424  // str "AWEIMShareMessageCreater"
	add	x0, x0, #3264
	bl	imp_NSClassFromString
	mov	x25, x0
	adrp	x0, #2547712  // str "createSendStickerMessageModel:scene:referenceVideo:attachmentType:"
	add	x0, x0, #3584
	bl	imp_NSSelectorFromString
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L191a00
	adrp	x3, #2482176  // str "chat"
	add	x3, x3, #2912
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	mov	x4, #0
	mov	w5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1a964c
	tbnz	w0, #0, L191a58
	mov	x0, x23
	bl	imp_objc_release
L191a00:
	adrp	x0, #2547712  // str "sendMessageTemplateWithStickerModel:"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L191a54
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1a964c
	tbnz	w0, #0, L191a58
	mov	x0, x23
	bl	imp_objc_release
L191a54:
	mov	x23, #0
L191a58:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbz	x23, L191a94
	mov	x0, x23
	bl	imp_objc_retain
	mov	x26, x0
	b	L1922d0
L191a7c:
	mov	x26, #0
	cbz	x20, L1922d8
	adrp	x8, #2535424  // str "\u0441\u0442\u0438\u043a\u0435\u0440 \u00ab\u041e\u0433\u043e\u043d\u044c\u00bb \u0435\u0449\u0451 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u0432 \u043a\u044d\u0448\u0435 TikTok"
	add	x8, x8, #3232
	str	x8, [x20]
	b	L1922d8
L191a94:
	adrp	x0, #2535424  // str "AWEIMShareMessageCreater"
	add	x0, x0, #3264
	bl	imp_NSClassFromString
	cbz	x0, L191abc
	cbz	x20, L1922a8
	mov	x26, #0
	adrp	x8, #2535424  // str "TikTok \u043d\u0435 \u0441\u043e\u0431\u0440\u0430\u043b \u0441\u0442\u0438\u043a\u0435\u0440-\u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"
	add	x8, x8, #3296
L191ab4:
	str	x8, [x20]
	b	L1922d0
L191abc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	adrp	x8, #2535424  // str "AWEIMStickerMessage"
	add	x8, x8, #3104
	adrp	x9, #2535424  // str "TTKIMStickerMessage"
	add	x9, x9, #3136
	stp	x8, x9, [x29, #-240]
	adrp	x8, #2715648
	ldr	x0, [x8, #2592]
	adrp	x8, #2691072
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	str	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2691072
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	sub	x3, x29, #224
	str	x0, [sp, #112]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19228c
	adrp	x9, #2707456
	adrp	x10, #2711552
	ldr	x8, [sp, #160]
	adrp	x11, #2711552
	adrp	x12, #2711552
	ldr	x8, [x8]
	str	x8, [sp, #104]
	adrp	x13, #2691072
	adrp	x14, #2691072
	adrp	x15, #2711552
	adrp	x16, #2695168
	adrp	x17, #2711552
	adrp	x1, #2711552
	adrp	x26, #2535424  // str "initWithEmoticonModel:"
	add	x26, x26, #3328
	adrp	x2, #2691072
	str	x24, [sp]
L191b6c:
	mov	x25, #0
	ldr	x8, [x9, #1232]
	str	x8, [sp, #24]
	ldr	x9, [x10, #856]
	adrp	x8, #2691072
	ldr	x10, [x8, #3496]  // sel stickerID
	ldr	x8, [x11, #696]
	str	x8, [sp, #64]
	adrp	x8, #2691072
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #120]
	ldr	x9, [x12, #704]
	ldr	x8, [x13, #3648]
	stp	x8, x9, [sp, #48]
	ldr	x9, [x14, #3640]
	ldr	x8, [x15, #712]
	stp	x10, x8, [sp, #32]
	ldr	x8, [x16, #928]
	stp	x9, x8, [sp, #8]
	ldr	x9, [x17, #720]
	ldr	x8, [x1, #728]
	stp	x8, x9, [sp, #88]
	cmp	x0, #1
	csinc	x9, x0, xzr, hi
	ldr	x8, [x2, #2744]
	stp	x9, x8, [sp, #72]
L191bd4:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #104]
	cmp	x8, x9
	b.eq	L191bf0
	ldr	x0, [sp, #112]
	bl	imp_objc_enumerationMutation
L191bf0:
	ldr	x8, [sp, #152]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_NSClassFromString
	cbz	x0, L191f9c
	mov	x28, x0
	mov	x0, x26
	bl	imp_NSSelectorFromString
	mov	x26, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L191ca0
	mov	x24, x0
	mov	x0, x28
	ldr	x1, [sp, #24]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w27, L191ca0
	mov	x0, x28
	bl	imp_objc_alloc
	mov	x24, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cbnz	x26, L191cb0
L191ca0:
	mov	x0, x28
	bl	imp_objc_alloc_init
	mov	x26, x0
	cbz	x0, L191f8c
L191cb0:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L191d48
	adrp	x8, #2535424  // str "emoticonModel"
	add	x9, x8, #1408
	nop
	add	x8, x8, #1440
	stp	x9, x8, [x29, #-256]
	adrp	x8, #2715648
	ldr	x0, [x8, #2592]
	sub	x2, x29, #256
	ldr	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L191d48:
	adrp	x8, #2535424  // str "stickerID"
	add	x9, x8, #1504
	nop
	add	x8, x8, #1536
	stp	x9, x8, [sp, #328]
	adrp	x8, #2535424  // str "stickerIdentifier"
	add	x9, x8, #3360
	nop
	add	x8, x8, #1472
	stp	x9, x8, [sp, #344]
	adrp	x8, #2535424  // str "resourceID"
	add	x8, x8, #1568
	str	x8, [sp, #360]
	adrp	x8, #2715648
	ldr	x0, [x8, #2592]
	add	x2, sp, #328
	ldr	x1, [sp, #136]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w28, #0, L191e08
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbz	x24, L191f8c
L191e08:
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x27, L191eb0
	adrp	x8, #2535424  // str "packageID"
	add	x9, x8, #1600
	nop
	add	x8, x8, #1632
	stp	x9, x8, [sp, #312]
	adrp	x8, #2715648
	ldr	x0, [x8, #2592]
	add	x2, sp, #312
	ldr	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L191eb0:
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x27, L191f58
	adrp	x8, #2535424  // str "resourceID"
	add	x9, x8, #1568
	nop
	add	x8, x8, #1664
	stp	x9, x8, [sp, #296]
	adrp	x8, #2715648
	ldr	x0, [x8, #2592]
	add	x2, sp, #296
	ldr	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L191f58:
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	x0, L191fb0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	b	L191fbc
L191f8c:
	mov	x0, x26
	bl	imp_objc_release
L191f94:
	adrp	x26, #2535424  // str "initWithEmoticonModel:"
	add	x26, x26, #3328
L191f9c:
	add	x25, x25, #1
	ldr	x8, [sp, #72]
	cmp	x8, x25
	b.ne	L191bd4
	b	L192244
L191fb0:
	mov	x0, x19
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
L191fbc:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cbz	x0, L192058
	adrp	x8, #2535424  // str "stickerURL"
	add	x9, x8, #1856
	nop
	add	x8, x8, #1888
	stp	x9, x8, [sp, #256]
	adrp	x8, #2535424  // str "animateURL"
	add	x9, x8, #1760
	nop
	add	x8, x8, #1920
	stp	x9, x8, [sp, #272]
	adrp	x8, #2531328  // str "imageURL"
	add	x8, x8, #2048
	str	x8, [sp, #288]
	adrp	x8, #2711552
	ldr	x0, [x8, #2592]
	add	x2, sp, #256
	ldr	x1, [sp, #136]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x28
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L192058:
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1920f4
	adrp	x8, #2531328  // str "stickerType"
	add	x8, x8, #2080
	str	x8, [sp, #248]
	adrp	x8, #2711552
	ldr	x0, [x8, #2592]
	add	x2, sp, #248
	ldr	x1, [sp, #136]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2711552
	ldr	x27, [x8, #2576]
	mov	x0, x19
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1920f4:
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L1922c0
	mov	x0, x19
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L1922c0
	adrp	x8, #2531328  // str "width"
	add	x9, x8, #2112
	nop
	add	x8, x8, #3392
	stp	x9, x8, [sp, #232]
	adrp	x8, #2711552
	ldr	x0, [x8, #2592]
	add	x2, sp, #232
	ldr	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2711552
	ldr	x27, [x8, #2576]
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2531328  // str "height"
	add	x9, x8, #2144
	nop
	add	x8, x8, #3424
	stp	x9, x8, [sp, #216]
	adrp	x8, #2711552
	ldr	x0, [x8, #2592]
	add	x2, sp, #216
	ldr	x1, [sp, #136]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2711552
	ldr	x27, [x8, #2576]
	mov	x0, x19
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	x2, x24
	mov	x3, x26
	mov	x4, x27
	bl	imp_objc_msgSend
	b	L1922b0
	b	L192230
	b	L192230
L192230:
	cmp	w1, #1
	b.ne	L192350
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L191f94
L192244:
	add	x2, sp, #144
	sub	x3, x29, #224
	ldr	x0, [sp, #112]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2703360
	adrp	x10, #2707456
	adrp	x11, #2707456
	adrp	x12, #2707456
	adrp	x13, #2686976
	adrp	x14, #2686976
	adrp	x15, #2707456
	adrp	x16, #2691072
	adrp	x17, #2707456
	adrp	x1, #2707456
	adrp	x2, #2686976
	cbnz	x0, L191b6c
L19228c:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	cbz	x20, L1922a8
	mov	x26, #0
	adrp	x8, #2531328  // str "\u0432 \u044d\u0442\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0438 TikTok \u043d\u0435\u0442 \u043a\u043b\u0430\u0441\u0441\u0430 \u0441\u0442\u0438\u043a\u0435\u0440-\u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439"
	add	x8, x8, #3456
	b	L191ab4
L1922a8:
	mov	x26, #0
	b	L1922d0
L1922b0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1922c0:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
L1922d0:
	mov	x0, x23
	bl	imp_objc_release
L1922d8:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2334720
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19231c
	mov	x0, x26
	add	sp, sp, #544
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L19231c:
	bl	imp___stack_chk_fail
	b	L192328
	b	L19233c
L192328:
	cmp	w1, #1
	b.ne	L192350
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L191a54
L19233c:
	cmp	w1, #1
	b.ne	L192350
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L191a00
L192350:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 192358 CLDStreak -buildTextMessageWithError: @24@0:8^@16
CLDStreak_buildTextMessageWithError__192358:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	str	x2, [sp, #8]
	adrp	x8, #2334720
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2686976
	ldr	x1, [x8, #3544]  // sel customText
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2686976
	ldr	x22, [x8, #2944]  // sel length
	mov	x1, x22
	bl	imp_objc_msgSend
	cbnz	x0, L1923c8
	mov	x0, x19
	bl	imp_objc_release
	adrp	x19, #2428928  // str "\ud83d\udd25"
	add	x19, x19, #3584
L1923c8:
	adrp	x8, #2711552
	ldr	x0, [x8, #2784]
	adrp	x8, #2686976
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2686976
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2433024  // str "|"
	add	x2, x2, #128
	str	x19, [sp, #16]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2686976
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	stp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L192510
	mov	x25, x0
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
	adrp	x21, #2711552
L192448:
	mov	x23, #0
	adrp	x8, #2686976
	ldr	x26, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	nop
	ldr	x27, [x8, #3688]
	nop
	ldr	x28, [x8, #3936]
L192464:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L19247c
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L19247c:
	ldr	x8, [sp, #56]
	ldr	x20, [x8, x23, lsl #3]
	ldr	x0, [x21, #2736]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1924e0
	ldr	x0, [sp, #40]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
L1924e0:
	mov	x0, x20
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L192464
	add	x2, sp, #48
	add	x3, sp, #112
	ldp	x1, x0, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L192448
L192510:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	adrp	x8, #2686976
	ldr	x20, [x8, #3520]  // sel count
	ldr	x19, [sp, #40]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L19256c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_arc4random_uniform
	mov	w2, w0
	adrp	x8, #2686976
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x19, [sp, #16]
	b	L19257c
L19256c:
	ldr	x19, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
L19257c:
	mov	x0, x22
	bl	sub_19275c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1925a4
	mov	x0, x23
	bl	imp_objc_retain
	mov	x24, x0
	b	L1926d8
L1925a4:
	adrp	x0, #2531328  // str "AWEIMTextMessage"
	add	x0, x0, #3488
	bl	imp_NSClassFromString
	mov	x24, x0
	cbnz	x0, L1925c8
	adrp	x0, #2531328  // str "TTKIMTextMessage"
	add	x0, x0, #3520
	bl	imp_NSClassFromString
	mov	x24, x0
L1925c8:
	adrp	x0, #2531328  // str "AWEIMTextMessageContent"
	add	x0, x0, #3552
	bl	imp_NSClassFromString
	mov	x25, x0
	cbnz	x0, L1925ec
	adrp	x0, #2531328  // str "TTKIMTextMessageContent"
	add	x0, x0, #3584
	bl	imp_NSClassFromString
	mov	x25, x0
L1925ec:
	adrp	x0, #2531328  // str "initWithText:"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	cbz	x24, L1926b8
	cbz	x25, L1926b8
	mov	x26, x0
	adrp	x8, #2703360
	ldr	x20, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x25
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L1926b8
	adrp	x0, #2531328  // str "setContent:"
	add	x0, x0, #3648
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L1926b8
	mov	x0, x25
	bl	imp_objc_alloc
	mov	x27, x0
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_alloc_init
	mov	x24, x0
	cbz	x25, L1926a8
	cbz	x24, L1926a8
	adrp	x0, #2531328  // str "setContent:"
	add	x0, x0, #3648
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	b	L1926d8
L1926a8:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1926b8:
	ldr	x9, [sp, #8]
	cbz	x9, L1926d4
	mov	x24, #0
	adrp	x8, #2531328  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u043e\u043d\u0441\u0442\u0440\u0443\u0438\u0440\u043e\u0432\u0430\u0442\u044c AWEIMTextMessage / AWEIMTextMessageContent."
	add	x8, x8, #3680
	str	x8, [x9]
	b	L1926d8
L1926d4:
	mov	x24, #0
L1926d8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2334720
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L192734
	mov	x0, x24
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L192734:
	bl	imp___stack_chk_fail
	b	L19273c
L19273c:
	cmp	w1, #1
	b.ne	L192754
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x19, [sp, #16]
	b	L1926b8
L192754:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 192954 CLDStreak -setFirst:on:to: B40@0:8@16@24@32
CLDStreak_setFirst_on_to__192954:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x21, x4
	mov	x20, x3
	mov	x0, x2
	adrp	x8, #2334720
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	w24, #0
	cbz	x20, L192a98
	cbz	x21, L192a98
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2686976
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L192a8c
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2695168
L192a00:
	mov	x27, #0
	ldr	x24, [x26, #760]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L192a10:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L192a28
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L192a28:
	ldr	x8, [sp, #8]
	ldr	x3, [x8, x27, lsl #3]
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L192a84
	cmp	w1, #1
	b.ne	L192af0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L192a10
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w24, #0
	cbnz	x0, L192a00
	b	L192a90
L192a84:
	mov	w24, #1
	b	L192a90
L192a8c:
	mov	w24, #0
L192a90:
	mov	x0, x22
	bl	imp_objc_release
L192a98:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2334720
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L192aec
	mov	x0, x24
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L192aec:
	bl	imp___stack_chk_fail
L192af0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 192af8 CLDStreak -paginateInboxConversationsWithCompletion: v24@0:8@?16
CLDStreak_paginateInboxConversationsWithCompletion__192af8:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x0
	adrp	x8, #2334720
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2506752  // str "AWEIMInboxDataManager"
	add	x8, x8, #288
	stur	x8, [x29, #-96]
	adrp	x23, #2711552
	ldr	x0, [x23, #2592]
	adrp	x8, #2686976
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #96
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2445312  // str "sharedInstance"
	add	x8, x8, #3616
	stur	x8, [x29, #-104]
	ldr	x0, [x23, #2592]
	sub	x2, x29, #104
	mov	x1, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x0, #2531328  // str "loadMoreConversationsWithCompletion:"
	add	x0, x0, #3712
	bl	imp_NSSelectorFromString
	cbz	x21, L192d0c
	mov	x22, x0
	adrp	x3, #1753088
	add	x3, x3, #2609
	mov	x0, x21
	mov	x1, x22
	mov	w2, #118
	bl	sub_192d68
	tbz	w0, #0, L192d0c
	add	x24, sp, #136
	stp	xzr, x24, [sp, #136]
	nop
	ldr	d0, #842984
	str	d0, [sp, #152]
	str	wzr, [sp, #160]
	add	x25, sp, #88
	stp	xzr, x25, [sp, #88]
	nop
	ldr	d0, #842504
	adr	x8, #860
	nop
	str	d0, [sp, #104]
	adr	x9, #888
	nop
	stp	x8, x9, [sp, #112]
	str	xzr, [sp, #128]
	add	x0, sp, #80
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2334720
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #842220
	str	d0, [sp, #8]
	adr	x8, #844
	nop
	adrp	x9, #2416640
	add	x9, x9, #2160
	stp	x8, x9, [sp, #16]
	mov	x26, sp
	add	x23, x26, #64
	add	x1, sp, #80
	mov	x0, x23
	bl	imp_objc_copyWeak
	str	x24, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	str	x25, [sp, #56]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #40]
	str	x22, [sp, #72]
	ldr	x8, [sp, #96]
	ldr	x0, [x8, #40]
	str	x26, [x8, #40]
	bl	imp_objc_release
	ldr	x0, [x20, #16]
	ldr	x8, [sp, #96]
	ldr	x1, [x8, #40]
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #80
	bl	imp_objc_destroyWeak
	add	x0, sp, #88
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	add	x0, sp, #136
	mov	w1, #8
	bl	imp__Block_object_dispose
	b	L192d1c
L192d0c:
	cbz	x19, L192d1c
	ldr	x8, [x19, #16]
	mov	x0, x19
	blr	x8
L192d1c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2334720
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L192d64
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	add	sp, sp, #288
	ret
L192d64:
	bl	imp___stack_chk_fail

// @function 19329c CLDStreak -resolvePeerProfileForCID:accountUID:peerUID:nickname:username:avatarURL: v64@0:8@16@24^@32^@40^@48^@56
CLDStreak_resolvePeerProfileForCID_accountUID_peerUID_nickname_username_avatarURL__19329c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1264
	stp	x6, x7, [sp, #64]
	str	x5, [sp, #88]
	str	x4, [sp, #56]
	mov	x19, x3
	mov	x27, x0
	adrp	x8, #2330624
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #2527232  // str "p_peerUIDForConversationID:"
	add	x0, x0, #3808
	mov	x1, x20
	bl	sub_1946c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x20, [sp, #120]
	mov	x0, x20
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2682880
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x26, [sp, #128]
	cbz	x24, L193430
	cbnz	x0, L193430
	adrp	x8, #2686976
	ldr	x20, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2506752  // str "peerUser"
	add	x2, x2, #3936
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L193388
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	b	L1933b0
L193388:
	adrp	x2, #2527232  // str "singleChatPeer"
	add	x2, x2, #3840
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
L1933b0:
	mov	x0, x19
	bl	imp_objc_release
L1933b8:
	adrp	x1, #2428928  // str "uid"
	add	x1, x1, #2048
	mov	x0, x20
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1933e8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	b	L193414
L1933e8:
	adrp	x1, #2433024  // str "userID"
	add	x1, x1, #1760
	mov	x0, x20
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x21
L193414:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x25, x21
L193430:
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbnz	x0, L193580
	adrp	x8, #2686976
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #2428928  // str ":"
	add	x2, x2, #1760
	ldr	x19, [sp, #120]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L193580
	adrp	x8, #2682880
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2428928  // str ":"
	add	x2, x2, #1760
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2682880
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.lo	L193578
	adrp	x8, #2682880
	ldr	x19, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	mov	x1, x19
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x19
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L193508
	adrp	x8, #2682880
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x21
	tbnz	w8, #0, L193554
L193508:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L193538
	adrp	x8, #2682880
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x22
	tbnz	w8, #0, L193554
L193538:
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x8, x0
	mov	x0, x21
	cmp	x8, #4
	b.lo	L193568
L193554:
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x19
L193568:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L193578:
	mov	x0, x20
	bl	imp_objc_release
L193580:
	adrp	x8, #2703360
	ldr	x19, [x8, #864]  // sel contacts
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2424832  // str ""
	add	x8, x8, #2368
	cmp	x25, #0
	csel	x2, x8, x25, eq
	adrp	x8, #2686976
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	str	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	str	x23, [sp, #80]
	str	x24, [sp, #96]
	cbz	x0, L1935f4
	cbnz	x24, L193798
	b	L193830
L1935f4:
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #432]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2682880
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #400
	sub	x3, x29, #224
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L193784
	stp	x27, x25, [sp, #32]
	ldr	x8, [sp, #416]
	ldr	x20, [x8]
	adrp	x9, #2682880
L19364c:
	mov	x24, #0
	adrp	x8, #2682880
	ldr	x26, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	ldr	x8, [x9, #3512]
	str	x8, [sp, #112]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L193670:
	ldr	x8, [sp, #416]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L193688
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L193688:
	ldr	x8, [sp, #408]
	ldr	x25, [x8, x24, lsl #3]
	mov	x0, x22
	ldr	x1, [sp, #136]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2707456
	ldr	x0, [x8, #2584]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L193708
	mov	x0, x19
	ldr	x1, [sp, #136]
	adrp	x2, #2494464  // str "cid"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldp	x1, x2, [sp, #112]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x27
	bl	imp_objc_release
	cbnz	w23, L193748
L193708:
	mov	x0, x19
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x21, x24
	b.ne	L193670
	add	x2, sp, #400
	sub	x3, x29, #224
	mov	x0, x22
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2682880
	cbnz	x0, L19364c
	ldr	x24, [sp, #96]
	ldr	x25, [sp, #40]
	b	L193780
L193748:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	x19, [sp, #104]
	ldr	x24, [sp, #96]
L193780:
	ldr	x27, [sp, #32]
L193784:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L193830
L193798:
	adrp	x8, #2686976
	ldr	x19, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2506752  // str "peerUser"
	add	x2, x2, #3936
	ldr	x0, [sp, #96]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1937c8
	mov	x26, x0
	b	L1937f4
L1937c8:
	adrp	x2, #2527232  // str "singleChatPeer"
	add	x2, x2, #3840
	ldr	x0, [sp, #96]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, L193830
L1937f4:
	str	xzr, [sp, #112]
	b	L193908
	str	x0, [sp, #8]
	cmp	w1, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	sub_2574d0
	mov	x20, #0
	ldr	x26, [sp, #128]
	b	L1933b8
	str	x0, [sp, #8]
	cmp	w1, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	sub_2574b0
L193830:
	ldr	x0, [x27, #104]
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_sync_enter
	ldr	x0, [x27, #112]
	adrp	x8, #2682880
	ldr	x1, [x8, #2800]  // sel objectForKey:
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp_objc_release
	cbz	x21, L1938c8
	adrp	x8, #2686976
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2506752  // str "peerUser"
	add	x2, x2, #3936
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L193898:
	adrp	x1, #2437120  // str "name"
	add	x1, x1, #1792
	mov	x0, x21
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1938d0
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #112]
	b	L1938f4
L1938c8:
	str	xzr, [sp, #112]
	b	L193950
L1938d0:
	adrp	x1, #2527232  // str "displayText"
	add	x1, x1, #3872
	mov	x0, x21
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #112]
	bl	imp_objc_release
L1938f4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x26, L193950
L193908:
	mov	x22, #0
L19390c:
	ldr	x0, [sp, #112]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbnz	x0, L193c5c
	adrp	x1, #2531328  // str "alias"
	add	x1, x1, #160
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L193ba0
	mov	x0, x21
	bl	imp_objc_retain
	ldr	x19, [sp, #112]
	str	x0, [sp, #112]
	b	L193c4c
L193950:
	adrp	x8, #2502656  // str "AWEIMInboxDataManager"
	add	x8, x8, #288
	stur	x8, [x29, #-232]
	adrp	x27, #2707456
	ldr	x0, [x27, #2592]
	adrp	x8, #2682880
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #232
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2441216  // str "sharedInstance"
	add	x8, x8, #3616
	stur	x8, [x29, #-240]
	ldr	x0, [x27, #2592]
	sub	x2, x29, #240
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x21
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2502656  // str "getAllChatModels"
	add	x0, x0, #320
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x3, #1744896
	add	x3, x3, #2508
	mov	x0, x23
	mov	x1, x19
	mov	w2, #64
	bl	sub_192d68
	cbz	w0, L193a2c
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L193a30
L193a2c:
	mov	x19, #0
L193a30:
	ldr	x0, [x27, #2592]
	adrp	x8, #2682880
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2682880
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L193b88
	movi	v0.16b, #0
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2682880
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #336
	add	x3, sp, #976
	str	x0, [sp, #48]
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L193c0c
	stp	x23, x20, [sp, #16]
	str	x25, [sp, #40]
	ldr	x8, [sp, #352]
	ldr	x25, [x8]
	adrp	x27, #2682880
	adrp	x21, #2523136  // str "conversationID"
	add	x21, x21, #2016
	adrp	x22, #2523136  // str "conversationId"
	add	x22, x22, #2048
L193ab4:
	mov	x20, #0
	ldr	x23, [x27, #3512]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L193ac4:
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L193adc
	ldr	x0, [sp, #48]
	bl	imp_objc_enumerationMutation
L193adc:
	ldr	x8, [sp, #344]
	ldr	x26, [x8, x20, lsl #3]
	mov	x0, x26
	mov	x1, x21
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L193b10
	mov	x0, x19
	bl	imp_objc_retain
	mov	x28, x0
	b	L193b30
L193b10:
	mov	x0, x26
	mov	x1, x22
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	bl	imp_objc_release
L193b30:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x23
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	cbnz	w0, L193bd4
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	L193ac4
	add	x2, sp, #336
	add	x3, sp, #976
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L193ab4
	mov	x26, #0
	mov	x22, #0
	b	L1942c4
L193b88:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x22, #0
	b	L1942f0
L193ba0:
	adrp	x1, #2523136  // str "displayName"
	add	x1, x1, #2272
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L193c18
	ldr	x23, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #112]
	b	L193c44
L193bd4:
	adrp	x1, #2523136  // str "displayName"
	add	x1, x1, #2272
	mov	x0, x26
	ldr	x20, [sp, #112]
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L194074
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x20
	mov	x20, x0
	b	L1940dc
L193c0c:
	mov	x26, #0
	mov	x22, #0
	b	L1942d0
L193c18:
	adrp	x1, #2457600  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	str	x23, [sp, #112]
L193c44:
	mov	x0, x23
	bl	imp_objc_release
L193c4c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L193c5c:
	adrp	x1, #2502656  // str "uniqueID"
	add	x1, x1, #4032
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L193c8c
	mov	x0, x21
	bl	imp_objc_retain
	mov	x24, x0
	b	L193ce8
L193c8c:
	adrp	x1, #2531328  // str "shortID"
	add	x1, x1, #192
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L193cbc
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	b	L193ce0
L193cbc:
	adrp	x1, #2498560  // str "customID"
	add	x1, x1, #416
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	bl	imp_objc_release
L193ce0:
	mov	x0, x19
	bl	imp_objc_release
L193ce8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbnz	x0, L193e74
	str	x25, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	adrp	x8, #2490368  // str "avatarThumb"
	add	x8, x8, #1984
	stp	q0, q0, [sp, #144]
	adrp	x9, #2527232  // str "avatarURL"
	add	x9, x9, #3904
	adrp	x10, #2527232  // str "avatarUrl"
	add	x10, x10, #3936
	stp	x8, x9, [sp, #472]
	adrp	x8, #2490368  // str "avatarMedium"
	add	x8, x8, #2016
	adrp	x9, #2490368  // str "avatarLarger"
	add	x9, x9, #2048
	stp	x10, x8, [sp, #488]
	str	x9, [sp, #504]
	adrp	x8, #2707456
	ldr	x0, [x8, #2592]
	adrp	x8, #2682880
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #472
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2682880
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #512
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L193e68
	ldr	x8, [sp, #160]
	ldr	x27, [x8]
	adrp	x8, #2686976
L193d98:
	mov	x20, #0
	ldr	x28, [x8, #1664]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L193da8:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L193dc0
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L193dc0:
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_18e45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x22, x19
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x19
	cbnz	x0, L193e64
L193e18:
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	L193da8
	b	L193e40
	str	x0, [sp, #8]
	cmp	w1, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	sub_2573f0
	b	L193e18
L193e40:
	add	x2, sp, #144
	add	x3, sp, #512
	mov	x0, x21
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2686976
	cbnz	x0, L193d98
	b	L193e68
L193e64:
	mov	x22, x19
L193e68:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x25, [sp, #40]
L193e74:
	adrp	x8, #2707456
	ldr	x0, [x8, #2584]
	adrp	x8, #2682880
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2682880
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	cbz	w0, L193f58
	ldr	x20, [sp, #112]
	mov	x0, x20
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbnz	x0, L193ee0
	adrp	x2, #2437120  // str "name"
	add	x2, x2, #1792
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	str	x19, [sp, #112]
L193ee0:
	mov	x0, x24
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbnz	x0, L193f1c
	adrp	x2, #2478080  // str "username"
	add	x2, x2, #832
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x19
L193f1c:
	mov	x0, x22
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	cbnz	x0, L193f58
	adrp	x2, #2494464  // str "avatar"
	add	x2, x2, #832
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x19
L193f58:
	ldr	x9, [sp, #56]
	cbz	x9, L193f78
	cmp	x25, #0
	ldr	x8, [sp, #120]
	csel	x0, x8, x25, eq
	mov	x19, x9
	bl	imp_objc_retainAutorelease
	str	x0, [x19]
L193f78:
	ldr	x8, [sp, #88]
	cbz	x8, L193fc4
	ldr	x20, [sp, #112]
	mov	x0, x20
	ldr	x19, [sp, #128]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x8, x0
	cbnz	x0, L193fb4
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	ldr	x8, [sp, #120]
	csel	x20, x8, x25, eq
L193fb4:
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	ldr	x8, [sp, #88]
	str	x0, [x8]
L193fc4:
	ldr	x8, [sp, #64]
	cbz	x8, L193fdc
	mov	x0, x24
	mov	x19, x8
	bl	imp_objc_retainAutorelease
	str	x0, [x19]
L193fdc:
	ldr	x8, [sp, #72]
	cbz	x8, L193ff4
	mov	x0, x22
	mov	x19, x8
	bl	imp_objc_retainAutorelease
	str	x0, [x19]
L193ff4:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2326528
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1945dc
	add	sp, sp, #1264
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L194074:
	adrp	x1, #2433024  // str "name"
	add	x1, x1, #1792
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1940a8
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x20
	mov	x20, x0
	b	L1940d4
L1940a8:
	adrp	x1, #2445312  // str "title"
	add	x1, x1, #4000
	mov	x0, x26
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x19
L1940d4:
	mov	x0, x19
	bl	imp_objc_release
L1940dc:
	str	x20, [sp, #112]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	adrp	x8, #2523136  // str "avatarURL"
	add	x8, x8, #3904
	adrp	x9, #2486272  // str "avatarThumb"
	add	x9, x9, #1984
	str	x8, [sp, #824]
	str	x9, [sp, #832]
	adrp	x8, #2523136  // str "avatarUrl"
	add	x8, x8, #3936
	str	x8, [sp, #840]
	adrp	x8, #2703360
	ldr	x0, [x8, #2592]
	add	x2, sp, #824
	ldr	x1, [sp, #24]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #272
	add	x3, sp, #848
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, #0
	cbz	x0, L194248
	ldr	x8, [sp, #288]
	ldr	x27, [x8]
	adrp	x8, #2682880
L19416c:
	mov	x24, #0
	ldr	x21, [x8, #1664]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L19417c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L194194
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L194194:
	ldr	x8, [sp, #280]
	ldr	x2, [x8, x24, lsl #3]
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_18e45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x22, x19
	mov	x0, x19
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x22, x19
	cbnz	x0, L194240
L1941ec:
	add	x24, x24, #1
	cmp	x20, x24
	b.ne	L19417c
	b	L19421c
	mov	x8, x1
	str	x0, [sp, #8]
	cmp	w8, #1
	b.ne	L194698
	ldr	x0, [sp, #8]
	mov	x1, x8
	bl	sub_257470
	b	L1941ec
L19421c:
	add	x2, sp, #272
	add	x3, sp, #848
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	cbnz	x0, L19416c
	b	L194250
L194240:
	mov	x22, x19
	b	L194250
L194248:
	adrp	x8, #2682880
	ldr	x21, [x8, #1664]  // sel valueForKey:
L194250:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x2, #2502656  // str "peerUser"
	add	x2, x2, #3936
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L19428c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	b	L1942b4
L19428c:
	adrp	x2, #2433024  // str "user"
	add	x2, x2, #1920
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x26, x0
	bl	imp_objc_release
L1942b4:
	mov	x0, x19
	bl	imp_objc_release
L1942bc:
	mov	x0, x28
	bl	imp_objc_release
L1942c4:
	ldr	x25, [sp, #40]
	ldp	x23, x20, [sp, #16]
	adrp	x27, #2703360
L1942d0:
	ldr	x19, [sp, #48]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x26, L19390c
L1942f0:
	mov	x0, x25
	ldr	x19, [sp, #128]
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L1944e4
	mov	x24, x25
	adrp	x8, #2523136  // str "AWEIMUserManager"
	add	x8, x8, #3968
	adrp	x9, #2523136  // str "TTKIMUserManager"
	add	x9, x9, #4000
	str	x8, [sp, #808]
	str	x9, [sp, #816]
	ldr	x0, [x27, #2592]
	add	x2, sp, #808
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2437120  // str "sharedInstance"
	add	x8, x8, #3616
	adrp	x9, #2523136  // str "sharedManager"
	add	x9, x9, #960
	str	x8, [sp, #792]
	str	x9, [sp, #800]
	ldr	x0, [x27, #2592]
	add	x2, sp, #792
	mov	x1, x20
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x23
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	adrp	x8, #2523136  // str "userForUID:"
	add	x8, x8, #4032
	adrp	x9, #2523136  // str "getUserWithUID:"
	add	x9, x9, #4064
	str	x8, [sp, #640]
	str	x9, [sp, #648]
	adrp	x8, #2527232  // str "userWithUID:"
	add	x8, x8, #0
	str	x8, [sp, #656]
	ldr	x0, [x27, #2592]
	add	x2, sp, #640
	mov	x1, x20
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2678784
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #664
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1944cc
	ldr	x8, [sp, #224]
	ldr	x20, [x8]
	adrp	x28, #1744896
	add	x28, x28, #2609
L194420:
	mov	x25, #0
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L19442c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L194444
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L194444:
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x19, x0
	mov	x0, x21
	mov	x1, x19
	mov	w2, #64
	mov	x3, x28
	bl	sub_192d68
	cbz	w0, L194488
	mov	x0, x21
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L194574
L194488:
	add	x25, x25, #1
	cmp	x27, x25
	b.ne	L19442c
	b	L1944b0
	str	x0, [sp, #8]
	cmp	w1, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	sub_257430
	b	L194488
L1944b0:
	add	x2, sp, #208
	add	x3, sp, #664
	mov	x0, x23
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L194420
L1944cc:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x25, x24
	ldr	x19, [sp, #128]
L1944e4:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L194628
	adrp	x0, #2527232  // str "AWEIMContactManager"
	add	x0, x0, #32
	bl	imp_NSClassFromString
	mov	x21, x0
	adrp	x0, #2527232  // str "getContactUserWithUid:scene:tag:"
	add	x0, x0, #64
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x0, #2527232  // str "p_getContactUserWithUid:fetchIfNotFind:scene:tag:"
	add	x0, x0, #96
	bl	imp_NSSelectorFromString
	mov	x23, x0
	adrp	x8, #2678784
	ldr	x19, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L194590
	adrp	x3, #2527232  // str "skytok_streak"
	add	x3, x3, #128
	adrp	x4, #2428928  // str "skytok"
	add	x4, x4, #2496
	mov	x0, x21
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L194590
	mov	x26, x0
	b	L19390c
L194574:
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x25, x24
	b	L19390c
L194590:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L194628
	adrp	x4, #2527232  // str "skytok_streak"
	add	x4, x4, #128
	adrp	x5, #2428928  // str "skytok"
	add	x5, x5, #2496
	mov	x0, x21
	mov	x1, x23
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbnz	x0, L19390c
	b	L19462c
L1945dc:
	bl	imp___stack_chk_fail
	b	L19466c
	b	L19468c
	mov	x8, x1
	str	x0, [sp, #8]
	cmp	w8, #1
	b.ne	L194698
	ldr	x0, [sp, #8]
	bl	sub_257450
	mov	x26, #0
	b	L1942bc
	b	L19468c
	b	L19467c
	b	L19468c
	str	x0, [sp, #8]
	cmp	w1, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	sub_257410
L194628:
	mov	x26, #0
L19462c:
	mov	x24, #0
	b	L193e74
	b	L19467c
	str	x0, [sp, #8]
	cmp	w1, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	sub_257490
	mov	x26, #0
	b	L193898
	str	x0, [sp, #8]
	mov	x0, x19
	bl	imp_objc_sync_exit
L194660:
	ldr	x0, [sp, #8]
	bl	imp__Unwind_Resume
	brk	#0x1
L19466c:
	mov	x8, x1
	str	x0, [sp, #8]
	b	L194698
	b	L19467c
L19467c:
	str	x20, [sp, #24]
	str	x25, [sp, #40]
	b	L19468c
	b	L19468c
L19468c:
	mov	x8, x1
	str	x0, [sp, #8]
	mov	x22, #0
L194698:
	cmp	w8, #1
	b.ne	L194660
	ldr	x0, [sp, #8]
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldr	x25, [sp, #40]
	ldr	x20, [sp, #24]
	adrp	x27, #2703360
	b	L1942f0

// @function 194e14 CLDStreak -inspectConversationMessages:currentAccount:activeStartTime:endAtTime:clientMessageID:selfWrote:peerWrote:matchedClientMsg: v80@0:8@16@24d32d40@48^B56^B64^B72
CLDStreak_inspectConversationMessages_currentAccount_activeStartTime_endAtTime_clientMessageID_selfWrote_peerWrote_matchedClientMsg__194e14:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #768
	str	x7, [sp, #72]
	stp	x5, x6, [sp, #24]
	mov	x20, x4
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	mov	x21, x3
	str	x0, [sp, #88]
	adrp	x8, #2326528
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #16]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	str	x19, [sp, #120]
	cbz	x19, L1955e0
	fcmp	d9, #0.0
	b.ls	L1955e0
	str	x27, [sp, #56]
	adrp	x8, #2703360
	ldr	x0, [x8, #2784]
	adrp	x8, #2678784
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	adrp	x8, #2527232  // str "lastMessage"
	add	x8, x8, #224
	adrp	x9, #2527232  // str "lastHintMessage"
	add	x9, x9, #256
	str	x8, [sp, #608]
	str	x9, [sp, #616]
	adrp	x8, #2703360
	ldr	x0, [x8, #2592]
	adrp	x8, #2678784
	ldr	x21, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #608
	mov	x1, x21
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2678784
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	sub	x3, x29, #256
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L194fe8
	ldr	x8, [sp, #272]
	ldr	x26, [x8]
	adrp	x27, #2678784
L194f3c:
	mov	x19, #0
	adrp	x8, #2682880
	ldr	x23, [x8, #1664]  // sel valueForKey:
	ldr	x24, [x27, #3936]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L194f54:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L194f6c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L194f6c:
	ldr	x8, [sp, #264]
	ldr	x2, [x8, x19, lsl #3]
	ldr	x0, [sp, #120]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L194fa0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
L194fa0:
	mov	x0, x25
	bl	imp_objc_release
L194fa8:
	add	x19, x19, #1
	cmp	x28, x19
	b.ne	L194f54
	b	L194fcc
	cmp	w1, #1
	b.ne	L19563c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L194fa8
L194fcc:
	add	x2, sp, #256
	sub	x3, x29, #256
	mov	x0, x22
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L194f3c
L194fe8:
	mov	x0, x22
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #2527232  // str "messages"
	add	x8, x8, #288
	adrp	x9, #2523136  // str "recentMessages"
	add	x9, x9, #320
	stp	x8, x9, [sp, #456]
	adrp	x8, #2523136  // str "cachedMessages"
	add	x8, x8, #352
	str	x8, [sp, #472]
	adrp	x8, #2699264
	ldr	x0, [x8, #2592]
	add	x2, sp, #456
	mov	x1, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #192
	add	x3, sp, #480
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L195140
	ldr	x8, [sp, #208]
	ldr	x28, [x8]
L195060:
	mov	x27, #0
	adrp	x8, #2678784
	ldr	x22, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2674688
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x8, #2678784
	ldr	x25, [x8, #1504]  // sel addObjectsFromArray:
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L19508c:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1950a4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1950a4:
	ldr	x8, [sp, #200]
	ldr	x2, [x8, x27, lsl #3]
	ldr	x0, [sp, #120]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2699264
	ldr	x0, [x8, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1950f8
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
L1950f8:
	mov	x0, x26
	bl	imp_objc_release
L195100:
	add	x27, x27, #1
	cmp	x19, x27
	b.ne	L19508c
	b	L195124
	cmp	w1, #1
	b.ne	L19563c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L195100
L195124:
	add	x2, sp, #192
	add	x3, sp, #480
	mov	x0, x21
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L195060
L195140:
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #128
	add	x3, sp, #328
	str	x0, [sp, #104]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x27, [sp, #56]
	cbz	x0, L1955cc
	mov	x28, x0
	ldr	x8, [sp, #144]
	ldr	x25, [x8]
	str	x25, [sp, #80]
L19518c:
	mov	x24, #0
	adrp	x8, #2674688
	ldr	x26, [x8, #2928]  // sel class
	adrp	x8, #2678784
	ldr	x21, [x8, #616]  // sel containsString:
	adrp	x8, #2695168
	ldr	x8, [x8, #664]  // sel captureStickerCandidateFromObject:
	str	x8, [sp, #96]
	adrp	x8, #2674688
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #112]
	adrp	x8, #2674688
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #64]
	adrp	x8, #2674688
	ldr	x20, [x8, #2824]  // sel integerValue
	adrp	x8, #2678784
	ldr	x8, [x8, #856]  // sel boolValue
	str	x8, [sp, #48]
L1951d8:
	mov	x19, x20
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1951f4
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L1951f4:
	ldr	x8, [sp, #136]
	ldr	x23, [x8, x24, lsl #3]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	adrp	x2, #2486272  // str "Sticker"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L195244
	ldp	x0, x1, [sp, #88]
	mov	x2, x23
	bl	imp_objc_msgSend
L195244:
	mov	x0, x23
	adrp	x1, #2523136  // str "createdAt"
	add	x1, x1, #384
	bl	sub_195644
	mov	v10.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L1952ac
	mov	x0, x23
	adrp	x1, #2523136  // str "serverCreatedAt"
	add	x1, x1, #416
	bl	sub_195644
	mov	v10.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L1952ac
	mov	x0, x23
	adrp	x1, #2433024  // str "createTime"
	add	x1, x1, #3360
	bl	sub_195644
	mov	v10.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L1952ac
	mov	x0, x23
	adrp	x1, #2523136  // str "timestamp"
	add	x1, x1, #448
	bl	sub_195644
	mov	v10.16b, v0.16b
L1952ac:
	fcmp	d10, #0.0
	mov	x20, x19
	b.ls	L195578
	mov	x0, x23
	adrp	x1, #2523136  // str "clientMessageID"
	add	x1, x1, #480
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1952e8
	mov	x0, x22
	bl	imp_objc_retain
	mov	x25, x0
	b	L19533c
L1952e8:
	mov	x0, x23
	adrp	x1, #2514944  // str "identifier"
	add	x1, x1, #2112
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L195314
	mov	x0, x27
	bl	imp_objc_retain
	b	L19532c
L195314:
	mov	x0, x23
	adrp	x1, #2523136  // str "localMessageID"
	add	x1, x1, #512
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19532c:
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	ldr	x27, [sp, #56]
L19533c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cbz	x0, L19537c
	mov	x0, x25
	ldr	x1, [sp, #64]
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x8, [sp, #72]
	cbz	x8, L19537c
	cbz	w0, L19537c
	ldr	x8, [sp, #72]
	mov	w9, #1
	strb	w9, [x8]
L19537c:
	fcmp	d8, #0.0
	cset	w8, gt
	fcmp	d10, d8
	cset	w9, gt
	fcmp	d10, d9
	b.mi	L19556c
	and	w8, w8, w9
	tbnz	w8, #0, L19556c
	mov	x0, x23
	adrp	x1, #2523136  // str "messageState"
	add	x1, x1, #544
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, L1953e8
	mov	x0, x23
	adrp	x1, #2523136  // str "status"
	add	x1, x1, #576
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x20
	cbz	x20, L195410
L1953e8:
	mov	x0, x22
	mov	x20, x19
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	x0, #63, L195560
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L195560
L195410:
	mov	x0, x23
	adrp	x1, #2523136  // str "isSelf"
	add	x1, x1, #608
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L195438
	mov	x20, x27
	b	L195464
L195438:
	mov	x0, x23
	adrp	x1, #2523136  // str "fromSelf"
	add	x1, x1, #640
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	cbz	x20, L195480
	mov	x27, x20
L195464:
	mov	x0, x27
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	tbz	w0, #0, L195544
L195474:
	ldr	x8, [sp, #24]
	cbnz	x8, L19554c
	b	L195554
L195480:
	mov	x0, x23
	adrp	x1, #2523136  // str "sender"
	add	x1, x1, #672
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L1954b0
	mov	x0, x27
	bl	imp_objc_retain
	mov	x23, x0
	b	L1954fc
L1954b0:
	mov	x0, x23
	adrp	x1, #2523136  // str "fromUid"
	add	x1, x1, #704
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	cbz	x0, L1954d8
	bl	imp_objc_retain
	b	L1954f0
L1954d8:
	mov	x0, x23
	adrp	x1, #2523136  // str "senderUID"
	add	x1, x1, #736
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1954f0:
	mov	x23, x0
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L1954fc:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cbz	x0, L19553c
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cbz	x0, L19553c
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #64]
	adrp	x2, #2519040  // str "local_account"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	cbz	w0, L195588
L19553c:
	mov	x0, x23
	bl	imp_objc_release
L195544:
	ldr	x8, [sp, #32]
	cbz	x8, L195554
L19554c:
	mov	w9, #1
	strb	w9, [x8]
L195554:
	ldr	x27, [sp, #56]
	mov	x0, x20
	bl	imp_objc_release
L195560:
	mov	x0, x22
	bl	imp_objc_release
	mov	x20, x19
L19556c:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x25, [sp, #80]
L195578:
	add	x24, x24, #1
	cmp	x24, x28
	b.lo	L1951d8
	b	L1955ac
L195588:
	mov	x0, x23
	ldr	x1, [sp, #64]
	ldr	x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	w27, L195474
	b	L195544
L1955ac:
	add	x2, sp, #128
	add	x3, sp, #328
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L19518c
L1955cc:
	ldr	x19, [sp, #104]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1955e0:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2322432
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L195638
	add	sp, sp, #768
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L195638:
	bl	imp___stack_chk_fail
L19563c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1957e8 CLDStreak -evaluateConversationID:accountUID:allowRefresh: @36@0:8@16@24B32
CLDStreak_evaluateConversationID_accountUID_allowRefresh__1957e8:
	sub	sp, sp, #384
	stp	d15, d14, [sp, #224]
	stp	d13, d12, [sp, #240]
	stp	d11, d10, [sp, #256]
	stp	d9, d8, [sp, #272]
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x20, x3
	mov	x28, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1958d8
	mov	x0, x19
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1958e8
	adrp	x1, #2523136  // str "conversationType"
	add	x1, x1, #768
	mov	x0, x25
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, L1958b0
	adrp	x1, #2494464  // str "type"
	add	x1, x1, #192
	mov	x0, x25
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x23
	cbz	x23, L1958e0
L1958b0:
	adrp	x8, #2674688
	ldr	x1, [x8, #2824]  // sel integerValue
	mov	x0, x22
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1958e0
	mov	x0, x22
	bl	imp_objc_release
	mov	x24, #0
	b	L195d94
L1958d8:
	mov	x24, #0
	b	L195d9c
L1958e0:
	mov	x0, x22
	bl	imp_objc_release
L1958e8:
	mov	x0, x19
	bl	sub_196bd8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x28, #96]
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_sync_enter
	ldr	x0, [x28, #96]
	cbz	x26, L195d34
	adrp	x8, #2678784
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_sync_exit
	mov	x0, x23
	bl	imp_objc_release
	adrp	x1, #2523136  // str "isEmptyModel"
	add	x1, x1, #832
	mov	x0, x26
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2678784
	ldr	x20, [x8, #856]  // sel boolValue
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L195d88
	adrp	x1, #2469888  // str "days"
	add	x1, x1, #800
	mov	x0, x26
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2674688
	ldr	x22, [x8, #2824]  // sel integerValue
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x21, #1
	b.lt	L195d88
	str	x25, [sp, #120]
	str	x20, [sp, #64]
	stp	xzr, xzr, [x29, #-168]
	stur	xzr, [x29, #-176]
	str	xzr, [sp, #184]
	adrp	x8, #2695168
	ldr	x1, [x8, #872]  // sel resolvePeerProfileForCID:accountUID:peerUID:nickname:username:avatarURL:
	sub	x4, x29, #160
	sub	x5, x29, #168
	sub	x6, x29, #176
	add	x7, sp, #184
	mov	x0, x28
	mov	x2, x19
	mov	x3, x27
	bl	imp_objc_msgSend
	ldur	x0, [x29, #-160]
	bl	imp_objc_retain
	str	x0, [sp, #168]
	ldur	x0, [x29, #-168]
	bl	imp_objc_retain
	str	x0, [sp, #160]
	ldur	x0, [x29, #-176]
	bl	imp_objc_retain
	str	x0, [sp, #152]
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	str	x0, [sp, #144]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x0, #2535424  // str "p_statusString"
	add	x0, x0, #192
	bl	imp_NSSelectorFromString
	mov	x25, x0
	adrp	x3, #1736704
	add	x3, x3, #2508
	mov	x0, x24
	mov	x1, x25
	mov	w2, #64
	bl	sub_192d68
	mov	x23, #0
	adrp	x20, #2699264
	cbz	w0, L195ab0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x20, #2632]
	adrp	x8, #2674688
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x25
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x25, xzr, ne
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
L195ab0:
	stp	x27, x26, [sp, #88]
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2678784
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2416640  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #136]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x1, #2523136  // str "isActive"
	add	x1, x1, #864
	mov	x0, x24
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	adrp	x1, #2523136  // str "isGrey"
	add	x1, x1, #896
	mov	x0, x24
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x26, #2699264
	ldr	x0, [x26, #2872]
	adrp	x8, #2678784
	ldr	x23, [x8, #336]  // sel date
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2678784
	ldr	x25, [x8, #640]  // sel timeIntervalSince1970
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	adrp	x1, #2523136  // str "endAtTime"
	add	x1, x1, #928
	mov	x0, x24
	bl	sub_195644
	mov	v9.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L195bc4
	adrp	x1, #2523136  // str "endTime"
	add	x1, x1, #960
	mov	x0, x24
	bl	sub_195644
	mov	v9.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L195bc4
	adrp	x1, #2523136  // str "expireTimeForStreakContinue"
	add	x1, x1, #992
	mov	x0, x24
	bl	sub_195644
	mov	v9.16b, v0.16b
L195bc4:
	adrp	x1, #2523136  // str "remindAtTime"
	add	x1, x1, #1024
	mov	x0, x24
	bl	sub_195644
	mov	v13.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L195c10
	adrp	x1, #2523136  // str "remindTime"
	add	x1, x1, #1056
	mov	x0, x24
	bl	sub_195644
	mov	v13.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L195c10
	adrp	x1, #2523136  // str "expireTimeForStreakRemind"
	add	x1, x1, #1088
	mov	x0, x24
	bl	sub_195644
	mov	v13.16b, v0.16b
L195c10:
	adrp	x1, #2523136  // str "activeStartTime"
	add	x1, x1, #1120
	mov	x0, x24
	bl	sub_195644
	mov	v10.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L195c40
	adrp	x1, #2523136  // str "startTime"
	add	x1, x1, #1152
	mov	x0, x24
	bl	sub_195644
	mov	v10.16b, v0.16b
L195c40:
	adrp	x1, #2523136  // str "activeBeforeTime"
	add	x1, x1, #1184
	mov	x0, x24
	bl	sub_195644
	fcmp	d0, d10
	b.le	L195c90
	mov	v11.16b, v0.16b
	ldr	x0, [x26, #2872]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d11, d12
	fcsel	d10, d10, d11, hi
L195c90:
	adrp	x1, #2523136  // str "selfTimestamp"
	add	x1, x1, #1216
	mov	x0, x24
	bl	sub_195644
	mov	v11.16b, v0.16b
	adrp	x1, #2523136  // str "peerTimestamp"
	add	x1, x1, #1248
	mov	x0, x24
	bl	sub_195644
	mov	v12.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L195cd4
	adrp	x1, #2523136  // str "otherTimestamp"
	add	x1, x1, #1280
	mov	x0, x24
	bl	sub_195644
	mov	v12.16b, v0.16b
L195cd4:
	adrp	x1, #2523136  // str "status"
	add	x1, x1, #576
	mov	x0, x24
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #2523136  // str "expireTimeForStreakContinue"
	add	x1, x1, #992
	mov	x0, x24
	bl	sub_195644
	mov	v14.16b, v0.16b
	adrp	x1, #2523136  // str "expireTimeForStreakRemind"
	add	x1, x1, #1088
	mov	x0, x24
	bl	sub_195644
	mov	v15.16b, v0.16b
	cbz	x20, L195de0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w8, gt
	b	L195de4
L195d34:
	adrp	x8, #2674688
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L195d78
	ldr	x0, [x28, #96]
	adrp	x8, #2674688
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #552]  // sel journal:
	str	x19, [sp]
	adrp	x2, #2523136  // str "%@: TikTok \u043d\u0435 \u043e\u0442\u0434\u0430\u043b \u043c\u043e\u0434\u0435\u043b\u044c \u043e\u0433\u043e\u043d\u044c\u043a\u0430"
	add	x2, x2, #800
	mov	x0, x28
	bl	imp_objc_msgSend
L195d78:
	mov	x0, x23
	bl	imp_objc_sync_exit
	mov	x0, x23
	bl	imp_objc_release
L195d88:
	mov	x24, #0
L195d8c:
	mov	x0, x26
	bl	imp_objc_release
L195d94:
	mov	x0, x25
	bl	imp_objc_release
L195d9c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	ldp	d9, d8, [sp, #272]
	ldp	d11, d10, [sp, #256]
	ldp	d13, d12, [sp, #240]
	ldp	d15, d14, [sp, #224]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L195de0:
	mov	w8, #0
L195de4:
	fcmp	d8, d15
	b.pl	L195e30
	fcmp	d14, d8
	b.hi	L195e30
	fcmp	d15, d14
	b.le	L195e30
	fcmp	d14, #0.0
	b.le	L195e30
	cbz	w8, L195e30
	fcmp	d10, d8
	fmov	d0, xzr
	fccmp	d10, d0, #0, le
	fcsel	d10, d14, d10, ls
	nop
	ldr	d0, #830132
	fadd	d0, d15, d0
	fcmp	d9, d0
	fccmp	d9, d8, #0, le
	fcsel	d9, d15, d9, ls
L195e30:
	fcmp	d10, #0.0
	b.hi	L195e64
	fcmp	d9, #0.0
	b.le	L195e64
	adrp	x8, #1507328
	ldr	d0, [x8, #3168]
	fadd	d0, d9, d0
	fcmp	d13, d0
	fcsel	d1, d13, d0, mi
	fcmp	d13, d9
	fcsel	d1, d0, d1, pl
	fcmp	d13, #0.0
	fcsel	d10, d0, d1, le
L195e64:
	adrp	x8, #2703360
	ldr	x0, [x8, #448]
	adrp	x8, #2674688
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x8, [sp, #168]
	cmp	x8, #0
	csel	x2, x19, x8, eq
	adrp	x8, #2678784
	ldr	x1, [x8, #3536]  // sel setUid:
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #880]  // sel setConversationID:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x23, #2678784
	adrp	x25, #2691072
	ldr	x2, [sp, #160]
	str	x20, [sp, #128]
	str	x22, [sp, #72]
	cbz	x2, L195ed4
	ldr	x1, [x25, #2608]
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x26, [x23, #2408]
	b	L195f08
L195ed4:
	ldr	x26, [x23, #2408]
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x25, #2608]
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L195f08:
	adrp	x8, #2695168
	ldr	x1, [x8, #888]  // sel setUsername:
	mov	x0, x24
	ldr	x22, [sp, #152]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #896]  // sel setAvatarURL:
	mov	x0, x24
	ldr	x20, [sp, #144]
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #904]  // sel setDays:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #912]  // sel setActiveStartTime:
	mov	x0, x24
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #920]  // sel setEndAtTime:
	mov	x0, x24
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #928]  // sel setRemindAtTime:
	mov	x0, x24
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #936]  // sel setSelfTimestamp:
	mov	x0, x24
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #944]  // sel setPeerTimestamp:
	mov	x0, x24
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2695168
	ldr	x1, [x8, #952]  // sel setLastRefreshTime:
	mov	x0, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2695168
	ldr	x1, [x8, #624]  // sel isExcludedUID:
	mov	x0, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2695168
	ldr	x1, [x8, #600]  // sel setIsExcluded:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #648]  // sel isExplicitlySelectedUID:
	mov	x0, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #616]  // sel setIsExplicitlySelected:
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	str	x26, [sp, #80]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2682880
	ldr	x23, [x8, #1896]  // sel nickname
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2691072
	ldr	x25, [x8, #960]  // sel rememberUID:name:days:cid:avatar:username:
	mov	x0, x28
	mov	x1, x25
	mov	x2, x27
	mov	x3, x26
	mov	x4, x21
	mov	x5, x19
	mov	x6, x20
	mov	x7, x22
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x22, #2695168
	ldr	x0, [x22, #2632]
	fcmp	d9, #0.0
	b.ls	L19625c
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fdiv	d0, d9, d0
	frintm	d0, d0
	adrp	x8, #2674688
	ldr	x20, [x8, #352]  // sel stringWithFormat:
	str	x21, [sp, #16]
	str	d0, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2519040  // str "%@:end_%.0f_days_%ld"
	add	x2, x2, #1376
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #968]  // sel setStreakWindowKey:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	fcmp	d8, d9
	ldr	x27, [sp, #88]
	b.ge	L19617c
	adrp	x8, #2674688
	ldr	x26, [x8, #616]  // sel containsString:
	adrp	x2, #2519040  // str "burn"
	add	x2, x2, #1408
	ldr	x0, [sp, #136]
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19617c
	adrp	x2, #2519040  // str "expire"
	add	x2, x2, #1440
	ldr	x0, [sp, #136]
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L196368
L19617c:
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #8
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u0421\u0435\u0440\u0438\u044f \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c (\u0432\u0440\u0435\u043c\u044f \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0438\u044f \u0438\u0441\u0442\u0435\u043a\u043b\u043e, \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u043d\u0435 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u0442\u0441\u044f)"
	add	x2, x2, #1472
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x25
	mov	x2, x26
	mov	x3, x23
	mov	x4, #0
	mov	x5, x19
	ldp	x20, x22, [sp, #144]
	mov	x6, x20
	mov	x7, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_retain
	ldr	x26, [sp, #96]
	b	L196314
L19625c:
	adrp	x8, #2674688
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x19, x21, [sp]
	adrp	x2, #2519040  // str "%@:unknown_%ld"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #968]  // sel setStreakWindowKey:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #11
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0438 \u0432\u0440\u0435\u043c\u044f \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f \u0441\u0435\u0440\u0438\u0438 \u0438\u0437 TikTok \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u0430"
	add	x2, x2, #1344
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retain
	ldp	x20, x22, [sp, #144]
	ldp	x27, x26, [sp, #88]
L196314:
	ldr	x25, [sp, #136]
L196318:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x25, [sp, #120]
	b	L195d8c
L196368:
	str	x20, [sp, #24]
	fcmp	d11, #0.0
	cset	w8, gt
	fcmp	d10, #0.0
	cset	w9, gt
	and	w8, w8, w9
	fcmp	d11, d10
	cset	w10, ge
	and	w8, w10, w8
	strb	w8, [sp, #183]
	fcmp	d12, #0.0
	cset	w8, gt
	and	w8, w8, w9
	fcmp	d12, d10
	cset	w9, ge
	and	w8, w9, w8
	strb	w8, [sp, #182]
	strb	wzr, [sp, #181]
	adrp	x8, #2691072
	ldr	x1, [x8, #992]  // sel streakWindowKey
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #1000]  // sel ledgerRecordForCID:windowKey:account:
	mov	x0, x28
	mov	x2, x19
	mov	x3, x23
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2674688
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2519040  // str "state"
	add	x2, x2, #1504
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2519040  // str "clientMsgID"
	add	x2, x2, #1536
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x4, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #1008]  // sel inspectConversationMessages:currentAccount:activeStartTime:endAtTime:clientMessageID:selfWrote:peerWrote:matchedClientMsg:
	add	x5, sp, #183
	add	x6, sp, #182
	add	x7, sp, #181
	mov	x0, x28
	ldr	x2, [sp, #120]
	mov	x3, x27
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	str	x4, [sp, #56]
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x23, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2519040  // str "inflight"
	add	x2, x2, #1568
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x23, [sp, #32]
	tbnz	w0, #0, L1964b0
	adrp	x2, #2519040  // str "uncertain"
	add	x2, x2, #1600
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L19653c
L1964b0:
	ldrb	w8, [sp, #183]
	ldrb	w9, [sp, #181]
	orr	w8, w9, w8
	cbz	w8, L196530
	adrp	x8, #2674688
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x21, #2519040  // str "sent"
	add	x21, x21, #1632
	adrp	x3, #2519040  // str "state"
	add	x3, x3, #1504
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2691072
	ldr	x1, [x8, #1016]  // sel saveLedgerRecord:forCID:account:
	mov	x0, x28
	mov	x2, x23
	mov	x3, x19
	mov	x4, x27
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	str	x23, [sp, #48]
	ldr	x23, [sp, #32]
	mov	x20, x21
	b	L196540
L196530:
	str	x25, [sp, #48]
	ldr	x25, [sp, #136]
	b	L196554
L19653c:
	str	x25, [sp, #48]
L196540:
	ldrb	w8, [sp, #183]
	ldr	x25, [sp, #136]
	cbz	w8, L196554
	mov	w2, #1
	b	L19656c
L196554:
	adrp	x2, #2519040  // str "sent"
	add	x2, x2, #1632
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
L19656c:
	adrp	x8, #2691072
	ldr	x1, [x8, #1024]  // sel setSelfWroteInCurrentWindow:
	mov	x0, x24
	bl	imp_objc_msgSend
	ldrb	w2, [sp, #182]
	adrp	x8, #2691072
	ldr	x1, [x8, #1032]  // sel setPeerWroteInCurrentWindow:
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x23, [sp, #128]
	cbz	x23, L1965c4
	mov	x0, x23
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1965c4
	mov	x0, x23
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w23, eq
	b	L1965d8
L1965c4:
	fcmp	d10, #0.0
	b.le	L19674c
	fcmp	d8, d10
	b.pl	L19674c
	mov	w23, #1
L1965d8:
	ldr	x26, [sp, #96]
L1965dc:
	adrp	x8, #2691072
	ldr	x1, [x8, #1040]  // sel setIsActiveToday:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	eor	w2, w23, #0x1
	adrp	x8, #2691072
	ldr	x1, [x8, #1048]  // sel setIsGrey:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2691072
	ldr	x1, [x8, #1056]  // sel isExcluded
	mov	x0, x24
	bl	imp_objc_msgSend
	str	x20, [sp, #40]
	cbz	w0, L196684
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #6
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u041f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0439 \u2014 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f"
	add	x2, x2, #1824
L19667c:
	mov	x0, x24
	b	L196720
L196684:
	cbz	w23, L196788
	adrp	x2, #2519040  // str "sent"
	add	x2, x2, #1632
	mov	x0, x20
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	cmp	w0, #0
	mov	w8, #5
	mov	w9, #2
	csel	x2, x9, x8, ne
	adrp	x8, #2519040  // str "\u041e\u0433\u043e\u043d\u0451\u043a \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d \u0437\u0430 \u0442\u0435\u043a\u0443\u0449\u0438\u0439 \u0434\u0435\u043d\u044c \u0441\u0435\u0440\u0438\u0438"
	add	x8, x8, #1888
	adrp	x9, #2519040  // str "\u0410\u0432\u0442\u043e-\u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e, \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u2014 \u0441\u0435\u0440\u0438\u044f \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u043e \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0430"
	add	x9, x9, #1856
	csel	x23, x9, x8, ne
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x25, [sp, #136]
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	mov	x0, x24
	mov	x2, x23
L196720:
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_retain
	ldp	x20, x22, [sp, #144]
L196730:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	b	L196318
L19674c:
	ldr	x8, [sp, #112]
	cbz	x8, L196808
	ldr	x8, [sp, #104]
	cbz	x8, L196808
	ldr	x0, [sp, #112]
	ldr	x23, [sp, #64]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x26, [sp, #96]
	cbz	w0, L196980
	ldr	x0, [sp, #104]
	mov	x1, x23
	bl	imp_objc_msgSend
	eor	w23, w0, #0x1
	b	L1965dc
L196788:
	adrp	x2, #2519040  // str "uncertain"
	add	x2, x2, #1600
	mov	x0, x20
	ldr	x21, [sp, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L196870
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #10
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u041f\u0440\u0435\u0434\u044b\u0434\u0443\u0449\u0430\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c \u0442\u0430\u0439\u043c-\u0430\u0443\u0442\u043e\u043c, \u0441\u0442\u0430\u0442\u0443\u0441 \u0432 \u0434\u0438\u0430\u043b\u043e\u0433\u0435 \u0435\u0449\u0451 \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d \u2014 \u043f\u043e\u0432\u0442\u043e\u0440 \u0437\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d \u0432\u043e \u0438\u0437\u0431\u0435\u0436\u0430\u043d\u0438\u0435 \u0434\u0443\u0431\u043b\u044f"
	add	x2, x2, #1920
	b	L19667c
L196808:
	adrp	x2, #2519040  // str "active"
	add	x2, x2, #1664
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L196850
	adrp	x2, #2519040  // str "lit"
	add	x2, x2, #1696
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L196850
	adrp	x2, #2519040  // str "light"
	add	x2, x2, #1728
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1969c0
L196850:
	adrp	x2, #2519040  // str "grey"
	add	x2, x2, #1760
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L196988
	mov	w23, #0
	b	L1965d8
L196870:
	adrp	x2, #2519040  // str "inflight"
	add	x2, x2, #1568
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L196904
	ldr	x0, [x28, #88]
	adrp	x8, #2670592
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L196904
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #9
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043d\u0430\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u0432 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438"
	add	x2, x2, #1952
	b	L19667c
L196904:
	adrp	x2, #2519040  // str "sent"
	add	x2, x2, #1632
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1969a4
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u0410\u0432\u0442\u043e-\u043e\u0433\u043e\u043d\u0451\u043a \u0443\u0436\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u043b \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0437\u0430 \u0442\u0435\u043a\u0443\u0449\u0438\u0439 \u0434\u0435\u043d\u044c. \u041e\u0433\u043e\u043d\u0451\u043a \u0441\u0435\u0440\u044b\u0439 \u2014 \u043e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u043e\u0442\u0432\u0435\u0442 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430"
	add	x2, x2, #1984
	b	L19667c
L196980:
	mov	w23, #0
	b	L1965dc
L196988:
	adrp	x2, #2519040  // str "wait"
	add	x2, x2, #1792
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	eor	w23, w0, #0x1
	b	L1965d8
L1969a4:
	ldr	x0, [sp, #128]
	cbz	x0, L1969e0
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w8, eq
	b	L1969e4
L1969c0:
	ldrb	w8, [sp, #183]
	cmp	w8, #0
	cset	w8, ne
	ldrb	w9, [sp, #182]
	cmp	w9, #0
	cset	w9, ne
	and	w23, w8, w9
	b	L1965d8
L1969e0:
	mov	w8, #0
L1969e4:
	tbnz	w8, #0, L196a30
	ldrb	w8, [sp, #183]
	cbz	w8, L196a30
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	adrp	x2, #2519040  // str "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0443\u0436\u0435 \u043f\u0438\u0441\u0430\u043b \u00b7 \u041e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u043e\u0442\u0432\u0435\u0442"
	add	x2, x2, #2016
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u0412\u044b \u0443\u0436\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u043b\u0438 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0432 \u0442\u0435\u043a\u0443\u0449\u0435\u043c \u0434\u043d\u0435 \u0441\u0435\u0440\u0438\u0438. \u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 \u043e\u0442\u0432\u0435\u0442\u0430 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430 \u043d\u0435 \u0432\u044b\u0437\u044b\u0432\u0430\u0435\u0442 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u044b\u0445 \u043e\u0442\u043f\u0440\u0430\u0432\u043e\u043a"
	add	x2, x2, #2048
	b	L19667c
L196a30:
	mov	x0, x24
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #1064]  // sel shouldSendToUID:
	mov	x0, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2686976
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x24
	tbz	w25, #0, L196b2c
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fsub	d0, d9, d8
	nop
	ldr	d1, #826892
	fdiv	d0, d0, d1
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	ldrb	w8, [sp, #182]
	ldr	x0, [x22, #2632]
	adrp	x9, #2519040  // str "\u0421\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a \u0443\u0436\u0435 \u043d\u0430\u043f\u0438\u0441\u0430\u043b \u2014 \u0434\u043b\u044f \u043f\u0440\u043e\u0434\u043b\u0435\u043d\u0438\u044f \u0441\u0435\u0440\u0438\u0438 \u0442\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0432\u0430\u0448\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 (\u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c %.1f \u0447)"
	add	x9, x9, #2112
	adrp	x10, #2519040  // str "\u041d\u0438\u043a\u0442\u043e \u0435\u0449\u0451 \u043d\u0435 \u043f\u0438\u0441\u0430\u043b \u0437\u0430 \u0442\u0435\u043a\u0443\u0449\u0438\u0439 \u0434\u0435\u043d\u044c \u0441\u0435\u0440\u0438\u0438 \u2014 \u0442\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0432\u0430\u0448\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 (\u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c %.1f \u0447)"
	add	x10, x10, #2144
	cmp	w8, #0
	csel	x2, x10, x9, eq
	str	d0, [sp]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	L196b88
L196b2c:
	mov	w2, #7
	bl	imp_objc_msgSend
	adrp	x8, #2682880
	ldr	x1, [x8, #1872]  // sel status
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2691072
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2691072
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2519040  // str "\u041f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d \u0434\u043b\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0439 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438"
	add	x2, x2, #2080
	mov	x0, x24
	bl	imp_objc_msgSend
L196b88:
	mov	x0, x24
	bl	imp_objc_retain
	ldp	x20, x22, [sp, #144]
	ldr	x25, [sp, #136]
	b	L196730
	mov	x25, x0
	cmp	w1, #1
	b.ne	L196bcc
	mov	x0, x25
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, #0
	b	L195ab0
	b	L196bc0
L196bc0:
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_sync_exit
L196bcc:
	mov	x0, x25
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 197118 CLDStreak -reloadAllStreaksWithPagination:completion: v28@0:8B16@?20
CLDStreak_reloadAllStreaksWithPagination_completion__197118:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x22, x2
	mov	x21, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2686976
	ldr	x1, [x8, #576]  // sel handleAccountSwitchIfNeeded
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2686976
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2314240
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #824512
	adr	x8, #176
	nop
	adrp	x9, #2314240
	add	x9, x9, #2416
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	stp	x21, x0, [sp, #40]
	str	x19, [sp, #56]
	cbz	w22, L1971d8
	adrp	x8, #2686976
	ldr	x23, [x8, #1088]  // sel paginateInboxConversationsWithCompletion:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x0, x19
	bl	imp_objc_retain
	add	x22, sp, #8
	add	x2, sp, #8
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	b	L1971f4
L1971d8:
	add	x22, sp, #8
	mov	x0, x20
	bl	imp_objc_retain
	mov	x0, x19
	bl	imp_objc_retain
	add	x0, sp, #8
	bl	sub_197234
L1971f4:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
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

// @function 197aa4 CLDStreak -currentEntries @16@0:8
CLDStreak_currentEntries_197aa4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #64]
	adrp	x8, #2666496
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 197ac4 CLDStreak -streakCandidates:sources:tiktokRead: @40@0:8@16^@24^B32
CLDStreak_streakCandidates_sources_tiktokRead__197ac4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #2016
	mov	x20, x4
	str	x3, [sp, #56]
	str	x0, [sp, #136]
	adrp	x8, #2314240
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2691072
	ldr	x0, [x8, #3936]
	adrp	x8, #2678784
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2314240
	ldr	x8, [x8, #768]
	str	x8, [sp, #760]
	nop
	ldr	d0, #822024
	str	d0, [sp, #768]
	adr	x8, #4708
	nop
	adrp	x9, #2396160
	add	x9, x9, #1744
	str	x8, [sp, #776]
	str	x9, [sp, #784]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	x0, [sp, #792]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #688]
	stp	q0, q0, [sp, #720]
	str	x19, [sp, #64]
	str	x20, [sp, #48]
	cbz	x19, L197b88
	mov	w22, #0
	mov	x20, x19
	b	L197b9c
L197b88:
	bl	sub_198ebc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #1
L197b9c:
	adrp	x8, #2686976
	ldr	x1, [x8, #1096]  // sel streakConversationIDsFrom:
	ldr	x0, [sp, #136]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2314240
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L197bec
	mov	x0, x20
	bl	imp_objc_release
L197bec:
	adrp	x8, #2666496
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #688
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, #0
	cbz	x0, L197c80
	ldr	x8, [sp, #704]
	ldr	x20, [x8]
L197c1c:
	mov	x21, #0
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L197c28:
	ldr	x8, [sp, #704]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L197c40
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L197c40:
	ldr	x8, [sp, #696]
	ldr	x1, [x8, x21, lsl #3]
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	blr	x8
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L197c28
	add	x24, x24, x22
	add	x2, sp, #688
	sub	x3, x29, #224
	mov	x0, x19
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L197c1c
L197c80:
	str	x24, [sp, #40]
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_198ebc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	adrp	x8, #2666496
	ldr	x1, [x8, #3520]  // sel count
	ldr	x0, [sp, #88]
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	str	x0, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #624]
	stp	q0, q0, [sp, #656]
	adrp	x8, #2514944  // str "streakServerModels"
	add	x8, x8, #2304
	adrp	x9, #2514944  // str "streakFakeModels"
	add	x9, x9, #2336
	str	x8, [sp, #1728]
	str	x9, [sp, #1736]
	adrp	x8, #2691072
	ldr	x0, [x8, #2592]
	adrp	x8, #2666496
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #1728
	str	x1, [sp, #80]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #624
	add	x3, sp, #1744
	str	x0, [sp, #112]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2670592
	cbz	x0, L197ffc
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	str	x8, [sp, #120]
	adrp	x19, #2506752  // str "conversationID"
	add	x19, x19, #2016
L197d34:
	mov	x22, #0
	ldr	x10, [x9, #1664]
	adrp	x8, #2666496
	ldr	x8, [x8, #2928]  // sel class
	stp	x8, x10, [sp, #160]
	adrp	x8, #2666496
	ldr	x9, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #2670592
	ldr	x10, [x8, #3728]  // sel allKeys
	adrp	x8, #2666496
	ldr	x8, [x8, #3992]  // sel copy
	stp	x8, x9, [sp, #144]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
	adrp	x8, #2674688
	ldr	x8, [x8, #32]  // sel allValues
	stp	x8, x10, [sp, #96]
L197d78:
	ldr	x8, [sp, #640]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]
	cmp	x8, x9
	b.eq	L197d94
	ldr	x0, [sp, #112]
	bl	imp_objc_enumerationMutation
L197d94:
	ldr	x8, [sp, #632]
	ldr	x2, [x8, x22, lsl #3]
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2691072
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	tbz	w0, #0, L197f80
	movi	v0.16b, #0
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #560]
	mov	x0, x25
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	add	x2, sp, #560
	add	x3, sp, #1600
	mov	x0, x28
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L197e94
	ldr	x8, [sp, #576]
	ldr	x20, [x8]
L197e34:
	mov	x21, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L197e40:
	ldr	x8, [sp, #576]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L197e58
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L197e58:
	ldr	x8, [sp, #568]
	ldr	x1, [x8, x21, lsl #3]
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	blr	x8
	add	x21, x21, #1
	cmp	x24, x21
	b.ne	L197e40
	add	x2, sp, #560
	add	x3, sp, #1600
	mov	x0, x28
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L197e34
L197e94:
	mov	x0, x28
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #528]
	stp	q0, q0, [sp, #496]
	mov	x0, x25
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	add	x2, sp, #496
	add	x3, sp, #1472
	mov	x0, x28
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L197f78
	ldr	x8, [sp, #512]
	ldr	x20, [x8]
L197ef8:
	mov	x26, #0
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L197f04:
	ldr	x8, [sp, #512]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L197f1c
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L197f1c:
	ldr	x8, [sp, #504]
	ldr	x0, [x8, x26, lsl #3]
	mov	x1, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	mov	x1, x24
	blr	x8
	mov	x0, x24
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	L197f04
	add	x2, sp, #496
	add	x3, sp, #1472
	mov	x0, x28
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L197ef8
L197f78:
	mov	x0, x28
	bl	imp_objc_release
L197f80:
	mov	x0, x25
	bl	imp_objc_release
L197f88:
	add	x22, x22, #1
	cmp	x22, x27
	b.ne	L197d78
	b	L197fd8
	b	L197fb0
	b	L197fb0
	b	L197fb0
	b	L197fb0
	b	L197fb0
	b	L197fb0
L197fb0:
	mov	x20, x0
	cmp	w1, #1
	b.ne	L198cec
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L197f88
L197fd8:
	add	x2, sp, #624
	add	x3, sp, #1744
	ldr	x0, [sp, #112]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2670592
	cbnz	x0, L197d34
	b	L198004
L197ffc:
	ldr	x8, [x9, #1664]
	str	x8, [sp, #168]
L198004:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	adrp	x2, #2510848  // str "modelMemoryCache"
	add	x2, x2, #2368
	ldr	x0, [sp, #128]
	ldr	x1, [sp, #168]
	str	x23, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L198158
	adrp	x2, #2510848  // str "_lru"
	add	x2, x2, #2400
	mov	x0, x19
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L19815c
	adrp	x8, #2662400
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x1, #2142208
	add	x1, x1, #2557
	bl	imp_class_getInstanceVariable
	cbz	x0, L19815c
	bl	imp_ivar_getOffset
	ldr	x21, [x20, x0]
	cbz	x21, L19815c
	mov	x0, x21
	bl	imp_CFGetTypeID
	mov	x22, x0
	bl	imp_CFDictionaryGetTypeID
	cmp	x22, x0
	b.ne	L19815c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #432]
	adrp	x8, #2666496
	ldr	x1, [x8, #3728]  // sel allKeys
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #432
	add	x3, sp, #1344
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19814c
	ldr	x8, [sp, #448]
	ldr	x22, [x8]
L1980ec:
	mov	x24, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L1980f8:
	ldr	x8, [sp, #448]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L198110
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L198110:
	ldr	x8, [sp, #440]
	ldr	x1, [x8, x24, lsl #3]
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	blr	x8
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L1980f8
	add	x2, sp, #432
	add	x3, sp, #1344
	mov	x0, x21
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1980ec
L19814c:
	mov	x0, x21
	bl	imp_objc_release
	b	L19815c
L198158:
	mov	x20, #0
L19815c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L19816c:
	ldr	x19, [sp, #88]
	mov	x0, x19
	ldr	x20, [sp, #72]
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #112]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	str	x0, [sp, #104]
	adrp	x8, #2482176  // str "AWEIMInboxDataManager"
	add	x8, x8, #288
	str	x8, [sp, #1336]
	adrp	x8, #2686976
	ldr	x0, [x8, #2592]
	add	x2, sp, #1336
	ldr	x1, [sp, #80]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2420736  // str "sharedInstance"
	add	x8, x8, #3616
	str	x8, [sp, #1328]
	adrp	x8, #2686976
	ldr	x0, [x8, #2592]
	add	x2, sp, #1328
	ldr	x1, [sp, #80]
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2482176  // str "getAllChatModels"
	add	x0, x0, #320
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x3, #1724416
	add	x3, x3, #2508
	mov	x0, x21
	mov	x1, x19
	mov	w2, #64
	bl	sub_192d68
	cbz	w0, L19826c
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L198270
L19826c:
	mov	x19, #0
L198270:
	adrp	x8, #2686976
	ldr	x0, [x8, #2592]
	adrp	x8, #2662400
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2662400
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1985ac
	str	x21, [sp, #120]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	str	x19, [sp, #96]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #368
	add	x3, sp, #1200
	str	x0, [sp, #160]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19859c
	ldr	x8, [sp, #384]
	ldr	x22, [x8]
L1982dc:
	mov	x26, #0
	adrp	x8, #2666496
	ldr	x21, [x8, #856]  // sel boolValue
	adrp	x8, #2662400
	ldr	x8, [x8, #2824]  // sel integerValue
	str	x8, [sp, #152]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L1982fc:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L198314
	ldr	x0, [sp, #160]
	bl	imp_objc_enumerationMutation
L198314:
	ldr	x8, [sp, #376]
	ldr	x27, [x8, x26, lsl #3]
	mov	x0, x27
	adrp	x1, #2510848  // str "sessionId"
	add	x1, x1, #2432
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L19834c
	mov	x0, x28
	bl	imp_objc_retain
	mov	x25, x0
	b	L198378
L19834c:
	mov	x0, x27
	adrp	x1, #2510848  // str "ci_sessionId"
	add	x1, x1, #2464
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L198438
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x28
L198378:
	bl	imp_objc_release
L19837c:
	mov	x0, x25
	bl	sub_196bd8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L198418
	mov	x0, x27
	adrp	x1, #2510848  // str "isEmptyModel"
	add	x1, x1, #832
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1983c8
	mov	x0, x28
	bl	imp_objc_release
	b	L198418
L1983c8:
	mov	x0, x27
	adrp	x1, #2457600  // str "days"
	add	x1, x1, #800
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cmp	x24, #1
	b.lt	L198418
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	mov	x1, x25
	blr	x8
L198418:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L198428:
	add	x26, x26, #1
	cmp	x19, x26
	b.ne	L1982fc
	b	L198580
L198438:
	mov	x0, x27
	adrp	x1, #2502656  // str "conversationID"
	add	x1, x1, #2016
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L198468
	mov	x0, x20
	bl	imp_objc_retain
	mov	x25, x0
	b	L19848c
L198468:
	mov	x0, x27
	adrp	x1, #2502656  // str "conversationId"
	add	x1, x1, #2048
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x25, x0
	bl	imp_objc_release
L19848c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cbnz	x25, L19837c
	mov	x0, x27
	ldr	x1, [sp, #168]
	adrp	x2, #2482176  // str "conversation"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
L1984c0:
	mov	x0, x27
	adrp	x1, #2502656  // str "conversationID"
	add	x1, x1, #2016
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L19850c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x25, x20
	b	L19837c
L19850c:
	mov	x0, x27
	adrp	x1, #2502656  // str "conversationId"
	add	x1, x1, #2048
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x25, x24
	cbnz	x24, L19837c
	b	L198428
	mov	x8, x1
	mov	x20, x0
	cmp	w8, #1
	b.ne	L198cac
	mov	x0, x20
	mov	x1, x8
	bl	sub_2574ec
	mov	x27, #0
	ldr	x23, [sp, #144]
	b	L1984c0
L198580:
	add	x2, sp, #368
	add	x3, sp, #1200
	ldr	x0, [sp, #160]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1982dc
L19859c:
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x21, [sp, #120]
	ldr	x19, [sp, #96]
L1985ac:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1985bc:
	adrp	x8, #2510848  // str "AWEIMCoreConversationUtil"
	add	x8, x8, #2496
	str	x8, [sp, #1192]
	adrp	x8, #2686976
	ldr	x0, [x8, #2592]
	add	x2, sp, #1192
	ldr	x20, [sp, #80]
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2510848  // str "conversationCache"
	add	x8, x8, #2528
	str	x8, [sp, #1184]
	adrp	x8, #2686976
	ldr	x0, [x8, #2592]
	add	x2, sp, #1184
	mov	x1, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2510848  // str "allConversations"
	add	x0, x0, #2560
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x3, #1724416
	add	x3, x3, #2508
	mov	x0, x21
	mov	x1, x19
	mov	w2, #64
	bl	sub_192d68
	cbz	w0, L198698
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L19869c
L198698:
	mov	x19, #0
L19869c:
	adrp	x8, #2686976
	ldr	x0, [x8, #2592]
	adrp	x8, #2662400
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2662400
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L198890
	str	x21, [sp, #152]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	str	x19, [sp, #120]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #304
	add	x3, sp, #1056
	str	x0, [sp, #168]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L198880
	ldr	x8, [sp, #320]
	ldr	x28, [x8]
L198708:
	mov	x21, #0
	adrp	x8, #2666496
	ldr	x27, [x8, #856]  // sel boolValue
	adrp	x8, #2662400
	ldr	x8, [x8, #2824]  // sel integerValue
	str	x8, [sp, #160]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L198728:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L198740
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
L198740:
	ldr	x8, [sp, #312]
	ldr	x19, [x8, x21, lsl #3]
	mov	x0, x19
	adrp	x1, #2502656  // str "conversationID"
	add	x1, x1, #2016
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L19877c
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	b	L1987ac
L19877c:
	mov	x0, x19
	adrp	x1, #2502656  // str "conversationId"
	add	x1, x1, #2048
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L198850
L1987ac:
	mov	x0, x19
	bl	sub_196bd8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L198848
	mov	x0, x20
	adrp	x1, #2510848  // str "isEmptyModel"
	add	x1, x1, #832
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1987f8
	mov	x0, x26
	bl	imp_objc_release
	b	L198848
L1987f8:
	mov	x0, x20
	adrp	x1, #2457600  // str "days"
	add	x1, x1, #800
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cmp	x25, #1
	b.lt	L198848
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	mov	x1, x19
	blr	x8
L198848:
	mov	x0, x20
	bl	imp_objc_release
L198850:
	mov	x0, x19
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L198728
	add	x2, sp, #304
	add	x3, sp, #1056
	ldr	x0, [sp, #168]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L198708
L198880:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x21, [sp, #152]
	ldr	x19, [sp, #120]
L198890:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1988a0:
	ldr	x20, [sp, #136]
	ldr	x0, [x20, #104]
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_sync_enter
	ldr	x0, [x20, #104]
	adrp	x8, #2662400
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2662400
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #240
	add	x3, sp, #928
	str	x0, [sp, #168]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x19, [sp, #88]
	cbz	x0, L198a90
	mov	x20, x0
	ldr	x8, [sp, #256]
	ldr	x27, [x8]
	adrp	x22, #2510848  // str "isEmptyModel"
	add	x22, x22, #832
L198944:
	mov	x26, #0
	adrp	x8, #2662400
	ldr	x21, [x8, #3928]  // sel containsObject:
	adrp	x8, #2666496
	ldr	x25, [x8, #856]  // sel boolValue
	adrp	x8, #2662400
	ldr	x8, [x8, #2824]  // sel integerValue
	stp	x8, x21, [sp, #152]
L198964:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L19897c
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
L19897c:
	ldr	x8, [sp, #248]
	ldr	x28, [x8, x26, lsl #3]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L198a64
	mov	x0, x28
	bl	sub_196bd8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L198a58
	mov	x0, x19
	mov	x1, x22
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1989e0
	mov	x0, x24
	bl	imp_objc_release
	b	L198a58
L1989e0:
	mov	x0, x19
	adrp	x1, #2457600  // str "days"
	add	x1, x1, #800
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x25
	mov	x25, x20
	mov	x20, x22
	mov	x22, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x21, x27
	mov	x27, x0
	mov	x0, x22
	mov	x22, x20
	mov	x20, x25
	mov	x25, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cmp	x27, #1
	mov	x27, x21
	ldr	x21, [sp, #160]
	ldr	x23, [sp, #144]
	b.lt	L198a58
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	mov	x1, x28
	blr	x8
L198a58:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #88]
L198a64:
	add	x26, x26, #1
	cmp	x26, x20
	b.lo	L198964
	add	x2, sp, #240
	add	x3, sp, #928
	ldr	x0, [sp, #168]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L198944
L198a90:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x19
	ldr	x21, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x0, [sp, #160]
	ldr	x20, [sp, #48]
	cbz	x20, L198acc
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x20]
L198acc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	adrp	x8, #2682880
	ldr	x1, [x8, #864]  // sel contacts
	ldr	x0, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #176
	add	x3, sp, #800
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L198bb4
	mov	x24, x0
	ldr	x8, [sp, #192]
	ldr	x20, [x8]
	adrp	x27, #2682880
	adrp	x28, #2662400
L198b20:
	mov	x21, #0
	ldr	x19, [x27, #1104]
	ldr	x25, [x28, #2944]
L198b2c:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L198b44
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L198b44:
	ldr	x8, [sp, #184]
	ldr	x2, [x8, x21, lsl #3]
	ldr	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L198b80
	ldr	x8, [sp, #776]
	add	x0, sp, #760
	mov	x1, x26
	blr	x8
L198b80:
	mov	x0, x26
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x24
	b.lo	L198b2c
	add	x2, sp, #176
	add	x3, sp, #800
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L198b20
L198bb4:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #56]
	ldr	x23, [sp, #88]
	cbz	x22, L198c28
	ldr	x8, [sp, #32]
	ldr	x9, [sp, #112]
	sub	x20, x9, x8
	ldr	x8, [sp, #104]
	ldr	x9, [sp, #160]
	sub	x21, x9, x8
	adrp	x8, #2686976
	ldr	x19, [x8, #2632]
	mov	x0, x23
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	adrp	x8, #2666496
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x21, x0, [sp, #16]
	ldr	x8, [sp, #40]
	stp	x8, x20, [sp]
	adrp	x2, #2510848  // str "\u0441\u0435\u0440\u0432\u0438\u0441=%lu \u043a\u0435\u0448=%lu \u0447\u0430\u0442\u044b=%lu \u0432\u0441\u0435\u0433\u043e=%lu"
	add	x2, x2, #2592
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	str	x0, [x22]
L198c28:
	mov	x0, x23
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	add	x0, sp, #760
	bl	imp_objc_release
	ldr	x0, [sp, #792]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2310144
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L198cb4
	mov	x0, x19
	add	sp, sp, #2016
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L198cac:
	ldr	x23, [sp, #144]
	b	L198d80
L198cb4:
	bl	imp___stack_chk_fail
	b	L198d14
	b	L198d50
	b	L198d78
	b	L198d14
	b	L198d14
	b	L198d14
	b	L198d50
	b	L198d78
	b	L198d14
	b	L198d14
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_sync_exit
L198cec:
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1
	b	L198d50
	b	L198d78
	b	L198d50
	b	L198d78
	b	L198d50
	b	L198d78
	b	L198d78
L198d14:
	mov	x20, x0
	cmp	w1, #1
	b.ne	L198cec
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldr	x23, [sp, #144]
	b	L19816c
	b	L198d78
	b	L198d50
	b	L198d50
	b	L198d78
L198d50:
	mov	x20, x0
	cmp	w1, #1
	b.ne	L198cec
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1988a0
L198d78:
	mov	x8, x1
	mov	x20, x0
L198d80:
	cmp	w8, #1
	b.ne	L198cec
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1985bc

// @function 198fbc CLDStreak -streakConversationIDsFrom: @24@0:8@16
CLDStreak_streakConversationIDsFrom__198fbc:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #976
	mov	x0, x2
	adrp	x8, #2310144
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2510848  // str "allStreakUniqueIDsForSingleChatWithLimitCount:"
	add	x0, x0, #2624
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x3, #2138112
	add	x3, x3, #2693
	mov	x0, x20
	mov	x1, x19
	mov	w2, #64
	bl	sub_192d68
	str	x20, [sp, #48]
	cbz	w0, L199218
	mov	x0, x20
	mov	x1, x19
	mov	w2, #5000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2682880
	ldr	x0, [x8, #2784]
	adrp	x8, #2658304
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	adrp	x8, #2682880
	ldr	x0, [x8, #2592]
	adrp	x8, #2658304
	ldr	x22, [x8, #2928]  // sel class
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2658304
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L199210
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	str	x19, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2658304
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	sub	x3, x29, #224
	str	x0, [sp, #104]
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L199204
	ldr	x8, [sp, #320]
	ldr	x20, [x8]
	adrp	x19, #2682880
L1990e0:
	mov	x24, #0
	adrp	x8, #2662400
	ldr	x27, [x8, #936]  // sel stringValue
	adrp	x8, #2658304
	ldr	x28, [x8, #2944]  // sel length
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #96]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L199108:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L199120
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L199120:
	ldr	x8, [sp, #312]
	ldr	x21, [x8, x24, lsl #3]
	adrp	x8, #2682880
	ldr	x0, [x8, #2576]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L199164
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L19916c
L199164:
	mov	x0, x21
	bl	imp_objc_retain
L19916c:
	mov	x21, x0
	ldr	x0, [x19, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1991d4
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, L1991d4
	adrp	x0, #2506752  // str "p_conversationIDForUniqueID:"
	add	x0, x0, #2272
	mov	x1, x21
	bl	sub_1946c8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cmp	x0, #0
	csel	x2, x21, x0, eq
	ldp	x0, x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L1991d4:
	mov	x0, x21
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	L199108
	add	x2, sp, #304
	sub	x3, x29, #224
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1990e0
L199204:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x19, [sp, #72]
L199210:
	mov	x0, x19
	b	L199610
L199218:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	adrp	x8, #2506752  // str "allStreakConversations"
	add	x8, x8, #2656
	adrp	x9, #2506752  // str "streakConversations"
	add	x9, x9, #2688
	str	x8, [sp, #672]
	str	x9, [sp, #680]
	adrp	x8, #2506752  // str "conversationsWithStreak"
	add	x8, x8, #2720
	adrp	x9, #2506752  // str "allStreakModels"
	add	x9, x9, #2752
	str	x8, [sp, #688]
	str	x9, [sp, #696]
	adrp	x8, #2682880
	ldr	x0, [x8, #2592]
	adrp	x8, #2658304
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #672
	str	x1, [sp, #56]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2658304
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	add	x3, sp, #704
	str	x0, [sp, #40]
	str	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1995e8
	adrp	x27, #2658304
	adrp	x9, #2658304
	ldr	x8, [sp, #256]
	adrp	x10, #2658304
	ldr	x8, [x8]
	str	x8, [sp, #32]
L1992b8:
	mov	x19, #0
	ldr	x11, [x27, #2928]
	ldr	x8, [x9, #2936]
	stp	x8, x11, [sp, #96]
	ldr	x8, [x10, #3920]
	str	x8, [sp, #8]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #24]
L1992dc:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]
	cmp	x8, x9
	b.eq	L1992f8
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L1992f8:
	ldr	x8, [sp, #248]
	ldr	x0, [x8, x19, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x20, x19
	mov	x19, x0
	ldr	x0, [sp, #48]
	mov	x1, x19
	mov	w2, #64
	adrp	x3, #1720320
	add	x3, x3, #2508
	bl	sub_192d68
	cbz	w0, L199574
	str	x20, [sp, #16]
	ldr	x0, [sp, #48]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2682880
	ldr	x0, [x8, #2592]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	tbz	w0, #0, L199568
	adrp	x8, #2682880
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #176
	add	x3, sp, #544
	str	x0, [sp, #64]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1995f8
	ldr	x8, [sp, #192]
	ldr	x21, [x8]
L1993bc:
	mov	x23, #0
	adrp	x8, #2658304
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #80]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1993d4:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1993ec
	ldr	x0, [sp, #64]
	bl	imp_objc_enumerationMutation
L1993ec:
	ldr	x8, [sp, #184]
	ldr	x19, [x8, x23, lsl #3]
	adrp	x8, #2682880
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	w0, L199428
	ldp	x1, x0, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L199540
L199428:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2498560  // str "conversationID"
	add	x9, x8, #2016
	adrp	x8, #2478080  // str "uniqueID"
	add	x8, x8, #4032
	stp	x9, x8, [sp, #376]
	adrp	x8, #2498560  // str "conversationId"
	add	x9, x8, #2048
	nop
	add	x8, x8, #2080
	stp	x9, x8, [sp, #392]
	adrp	x8, #2506752  // str "convID"
	add	x8, x8, #2784
	str	x8, [sp, #408]
	adrp	x8, #2682880
	ldr	x0, [x8, #2592]
	add	x2, sp, #376
	ldr	x1, [sp, #56]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #112
	add	x3, sp, #416
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L199538
	ldr	x8, [sp, #128]
	ldr	x28, [x8]
L1994ac:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1994b8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1994d0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1994d0:
	ldr	x8, [sp, #120]
	ldr	x1, [x8, x25, lsl #3]
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbnz	x0, L199524
	mov	x0, x22
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1994b8
	add	x2, sp, #112
	add	x3, sp, #416
	mov	x0, x24
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1994ac
	b	L199538
L199524:
	ldp	x1, x0, [sp, #80]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L199538:
	mov	x0, x24
	bl	imp_objc_release
L199540:
	add	x23, x23, #1
	cmp	x23, x20
	b.ne	L1993d4
	add	x2, sp, #176
	add	x3, sp, #544
	ldp	x0, x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1993bc
	b	L1995f8
L199568:
	mov	x0, x19
	bl	imp_objc_release
L199570:
	ldr	x20, [sp, #16]
L199574:
	add	x20, x20, #1
	ldr	x8, [sp, #24]
	cmp	x20, x8
	mov	x19, x20
	b.ne	L1992dc
	b	L1995c4
	b	L1995b0
	b	L1995b0
	b	L1995b0
	b	L1995b0
	b	L1995b0
	b	L1995b0
	b	L1995b0
	b	L1995b0
	b	L1995b0
L1995b0:
	cmp	w1, #1
	b.ne	L199684
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L199570
L1995c4:
	add	x2, sp, #240
	add	x3, sp, #704
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #72]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2658304
	adrp	x10, #2658304
	cbnz	x0, L1992b8
L1995e8:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L1995f0:
	str	xzr, [sp, #88]
	b	L199614
L1995f8:
	ldr	x19, [sp, #64]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
L199610:
	bl	imp_objc_release
L199614:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2306048
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L199658
	ldr	x0, [sp, #88]
	add	sp, sp, #976
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L199658:
	bl	imp___stack_chk_fail
	b	L199670
	b	L199670
	b	L199670
	b	L199670
	b	L199670
L199670:
	cmp	w1, #1
	b.ne	L199684
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1995f0
L199684:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19968c CLDStreak -runScheduledPassIsManual:dryRun:completion: v32@0:8B16B20@?24
CLDStreak_runScheduledPassIsManual_dryRun_completion__19968c:
	sub	sp, sp, #272
	stp	x28, x27, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x21, x3
	mov	x22, x2
	mov	x20, x0
	adrp	x8, #2306048
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	mov	x0, x4
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2682880
	ldr	x0, [x8, #2968]
	adrp	x8, #2662400
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	tbz	w0, #0, L199788
	adrp	x8, #2678784
	ldr	x1, [x8, #576]  // sel handleAccountSwitchIfNeeded
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w22, #0, L199710
	adrp	x8, #2662400
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L19982c
L199710:
	adrp	x8, #2678784
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1997e4
	tbnz	w21, #0, L1997e4
	mov	w8, #1
	strb	w8, [x20, #33]
	adrp	x8, #2678784
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x2, #2506752  // str "\u041d\u0435\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043a \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0443 \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043b\u043e\u0436\u0435\u043d \u0434\u043e \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0441\u0435\u0442\u0438"
	add	x2, x2, #2848
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x19, L199938
	adrp	x8, #2506752  // str "status"
	add	x8, x8, #576
	adrp	x9, #2506752  // str "offline_deferred"
	add	x9, x9, #2880
	stp	x8, x9, [x29, #-104]
	adrp	x8, #2682880
	ldr	x0, [x8, #2584]
	adrp	x8, #2658304
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #96
	sub	x3, x29, #104
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L199868
L199788:
	adrp	x8, #2306048
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	nop
	ldr	d0, #814760
	adr	x8, #476
	nop
	adrp	x9, #2387968
	add	x9, x9, #2320
	str	d0, [sp, #88]
	stp	x8, x9, [sp, #96]
	str	x20, [sp, #112]
	strb	w22, [sp, #128]
	strb	w21, [sp, #129]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #120]
	adrp	x0, #2306048
	ldr	x0, [x0, #808]
	add	x1, sp, #80
	bl	imp_dispatch_async
	ldr	x0, [sp, #120]
	b	L199934
L1997e4:
	ldrb	w8, [x20, #35]
	cbz	w8, L199888
	cbz	x19, L199938
	adrp	x8, #2506752  // str "status"
	add	x8, x8, #576
	adrp	x9, #2506752  // str "already_running"
	add	x9, x9, #2912
	stp	x8, x9, [x29, #-120]
	adrp	x8, #2682880
	ldr	x0, [x8, #2584]
	adrp	x8, #2658304
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #112
	sub	x3, x29, #120
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L199868
L19982c:
	cbz	x19, L199938
	adrp	x8, #2506752  // str "status"
	add	x8, x8, #576
	adrp	x9, #2506752  // str "disabled"
	add	x9, x9, #2816
	stp	x8, x9, [x29, #-88]
	adrp	x8, #2682880
	ldr	x0, [x8, #2584]
	adrp	x8, #2658304
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #80
	sub	x3, x29, #88
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
L199868:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	mov	x0, x20
	b	L199934
L199888:
	mov	w8, #1
	strb	w8, [x20, #35]
	ldr	x24, [x20, #48]
	adrp	x8, #2678784
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2306048
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #814464
	adr	x8, #208
	nop
	adrp	x9, #2387968
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	str	x24, [sp, #64]
	strb	w22, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	strb	w21, [sp, #73]
	stp	x0, x23, [sp, #48]
	adrp	x8, #2670592
	ldr	x21, [x8, #1928]  // sel reloadAllStreaksWithPagination:completion:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	add	x3, sp, #8
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x22
L199934:
	bl	imp_objc_release
L199938:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2306048
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L199974
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x28, x27, [sp, #192]
	add	sp, sp, #272
	ret
L199974:
	bl	imp___stack_chk_fail

// @function 19a1f4 CLDStreak -enqueueSendTask: v24@0:8@16
CLDStreak_enqueueSendTask__19a1f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2658304
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2465792  // str "cid"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L19a294
	ldr	x0, [x20, #88]
	adrp	x8, #2654208
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L19a294
	ldr	x0, [x20, #88]
	adrp	x8, #2654208
	ldr	x22, [x8, #3936]  // sel addObject:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, #80]
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #1152]  // sel pumpSendQueue
	mov	x0, x20
	bl	imp_objc_msgSend
L19a294:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 19a2b0 CLDStreak -pumpSendQueue v16@0:8
CLDStreak_pumpSendQueue_19a2b0:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	ldrb	w8, [x0, #36]
	cbnz	w8, L19a544
	mov	x20, x0
	ldr	x0, [x0, #80]
	adrp	x8, #2654208
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L19a564
	ldr	x0, [x20, #80]
	adrp	x8, #2654208
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, #80]
	adrp	x8, #2658304
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2658304
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2502656  // str "gen"
	add	x2, x2, #3072
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2662400
	ldr	x1, [x8, #2016]  // sel unsignedIntegerValue
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x2, #2502656  // str "accountUID"
	add	x2, x2, #3040
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2465792  // str "cid"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x2, #2400256  // str "uid"
	add	x2, x2, #2048
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2408448  // str "name"
	add	x2, x2, #1792
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x0, #0
	csel	x0, x23, x0, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2658304
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L19a4f8
	ldr	x8, [x20, #48]
	cmp	x25, x8
	b.ne	L19a4f8
	adrp	x8, #2674688
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbz	w27, #0, L19a4f8
	adrp	x8, #2674688
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	w8, #1
	tbz	w0, #0, L19a590
	strb	w8, [x20, #36]
	adrp	x8, #2301952
	ldr	x8, [x8, #768]
	ldr	x26, [x20, #16]
	str	x8, [sp, #8]
	nop
	ldr	d0, #811448
	adr	x8, #324
	nop
	str	d0, [sp, #16]
	adrp	x9, #2383872
	add	x9, x9, #2464
	stp	x8, x9, [sp, #24]
	str	x20, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #48]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #56]
	str	x25, [sp, #72]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #64]
	add	x1, sp, #8
	mov	x0, x26
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	b	L19a51c
L19a4f8:
	ldr	x0, [x20, #88]
	adrp	x8, #2658304
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #1152]  // sel pumpSendQueue
	mov	x0, x20
	bl	imp_objc_msgSend
L19a51c:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L19a544:
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	ret
L19a564:
	ldr	x0, [x20, #88]
	adrp	x8, #2658304
	ldr	x1, [x8, #376]  // sel removeAllObjects
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	b	imp_objc_msgSend
L19a590:
	strb	w8, [x20, #33]
	ldr	x0, [x20, #80]
	adrp	x8, #2658304
	ldr	x25, [x8, #376]  // sel removeAllObjects
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x0, [x20, #88]
	mov	x1, x25
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x2, #2502656  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u043f\u0440\u0438\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430: \u043f\u0440\u043e\u043f\u0430\u043b\u043e \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043a \u0441\u0435\u0442\u0438"
	add	x2, x2, #3392
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L19a51c

// @function 19aa40 CLDStreak -performAtomicSendForEntry:accountUID:generation:completion: v48@0:8@16@24Q32@?40
CLDStreak_performAtomicSendForEntry_accountUID_generation_completion__19aa40:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #944
	mov	x20, x5
	mov	x24, x4
	mov	x21, x3
	mov	x23, x0
	adrp	x8, #2301952
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #1128]  // sel conversationID
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2666496
	ldr	x1, [x8, #1896]  // sel nickname
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2674688
	ldr	x1, [x8, #992]  // sel streakWindowKey
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2666496
	ldr	x20, [x8, #1880]  // sel days
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.gt	L19ab98
	adrp	x8, #2670592
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	mov	w2, #8
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	adrp	x2, #2502656  // str "\u041e\u0433\u043e\u043d\u044c\u043a\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442 (\u043c\u0435\u043d\u044c\u0448\u0435 3 \u0434\u043d\u0435\u0439)"
	add	x2, x2, #3520
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2502656  // str "TikTok \u0437\u0430\u0436\u0438\u0433\u0430\u0435\u0442 \u043e\u0433\u043e\u043d\u0451\u043a \u0441 \u0442\u0440\u0435\u0442\u044c\u0435\u0433\u043e \u0434\u043d\u044f \u043f\u0435\u0440\u0435\u043f\u0438\u0441\u043a\u0438"
	add	x2, x2, #3552
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	stp	x28, x0, [sp]
	adrp	x2, #2502656  // str "%@: %ld \u0434\u043d. \u2014 \u043e\u0433\u043e\u043d\u044c\u043a\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442, \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e"
	add	x2, x2, #3584
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x26, L19b710
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
	b	L19b710
L19ab98:
	stp	x20, x23, [sp, #256]
	mov	x0, x27
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x20, #4907008
	ldr	x8, [x20, #1408]
	cbnz	x8, L19abe8
	adrp	x8, #2678784
	ldr	x0, [x8, #3096]
	adrp	x8, #2658304
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #1408]
	str	x0, [x20, #1408]
	mov	x0, x8
	bl	imp_objc_release
L19abe8:
	adrp	x21, #2654208
	cbz	x23, L19ac30
	ldr	x0, [x20, #1408]
	adrp	x8, #2658304
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x1, #2494464  // str "conversationID"
	add	x1, x1, #2016
	mov	x0, x23
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L19accc
	mov	x0, x20
	bl	imp_objc_retain
	b	L19ace4
L19ac30:
	ldr	x1, [x21, #2944]
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	x0, L19ac58
	ldr	x0, [x20, #1408]
	adrp	x8, #2654208
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L19aee8
L19ac58:
	ldr	x0, [x20, #1408]
	adrp	x8, #2658304
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	mov	w2, #12
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	adrp	x2, #2502656  // str "\u041e\u0448\u0438\u0431\u043a\u0430 (\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d)"
	add	x2, x2, #3648
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	stp	x28, x27, [sp]
	adrp	x2, #2502656  // str "\u041e\u0448\u0438\u0431\u043a\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 %@: \u043e\u0431\u044a\u0435\u043a\u0442 \u0434\u0438\u0430\u043b\u043e\u0433\u0430 %@ \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u0432 \u043a\u044d\u0448\u0435 TIMO"
	add	x2, x2, #3680
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	cbz	x26, L19b708
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
	b	L19b708
L19accc:
	adrp	x1, #2494464  // str "conversationId"
	add	x1, x1, #2048
	mov	x0, x23
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19ace4:
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x1, [x21, #2944]
	mov	x0, x24
	str	x1, [sp, #272]
	bl	imp_objc_msgSend
	cbz	x0, L19ad2c
	mov	x0, x27
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	cbz	x0, L19ad2c
	adrp	x8, #2654208
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x24
	mov	x2, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L19ae84
L19ad2c:
	adrp	x8, #2674688
	ldr	x1, [x8, #1080]  // sel evaluateConversationID:accountUID:allowRefresh:
	ldr	x21, [sp, #264]
	mov	x0, x21
	mov	x2, x27
	mov	x3, x25
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L19ae30
	str	x23, [sp, #232]
	mov	x0, x20
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	adrp	x8, #2666496
	ldr	x23, [x8, #1872]  // sel status
	cmp	x0, #1
	str	x24, [sp, #224]
	b.lt	L19ad90
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L19afbc
L19ad90:
	adrp	x8, #2674688
	ldr	x1, [x8, #1160]  // sel statusTitle
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x19
	mov	x19, x27
	mov	x27, x26
	mov	x26, x22
	mov	x22, x23
	mov	x23, x25
	mov	x25, x20
	mov	x20, x0
	mov	x0, x25
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	stp	x20, x0, [sp, #8]
	str	x28, [sp]
	adrp	x2, #2502656  // str "\u0411\u0415\u0417\u041e\u041f\u0410\u0421\u041d\u041e\u0421\u0422\u042c: \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 %@ \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430 \u2014 \u0441\u0435\u0440\u0438\u044f \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0430 \u043f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 (%@, \u0434\u043d=%ld)"
	add	x2, x2, #3776
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x20, x25
	mov	x25, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	mov	x22, x26
	mov	x26, x27
	mov	x27, x19
	mov	x19, x24
	ldr	x24, [sp, #224]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x23, [sp, #232]
	b	L19ae5c
L19ae30:
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x8, #2502656  // str "\u043d\u0435\u0442 \u0434\u0430\u043d\u043d\u044b\u0445"
	add	x8, x8, #3808
	stp	x8, xzr, [sp, #8]
	str	x28, [sp]
	adrp	x2, #2502656  // str "\u0411\u0415\u0417\u041e\u041f\u0410\u0421\u041d\u041e\u0421\u0422\u042c: \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 %@ \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430 \u2014 \u0441\u0435\u0440\u0438\u044f \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0430 \u043f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 (%@, \u0434\u043d=%ld)"
	add	x2, x2, #3776
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	w2, #11
L19ae5c:
	adrp	x8, #2670592
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x26, L19b6f8
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
	b	L19b6f8
L19ae84:
	adrp	x8, #2670592
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	mov	w2, #12
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	adrp	x2, #2502656  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430 (\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u0441\u043e\u0432\u043f\u0430\u043b)"
	add	x2, x2, #3712
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	stp	x24, x27, [sp, #8]
	str	x28, [sp]
	adrp	x2, #2502656  // str "\u0411\u0415\u0417\u041e\u041f\u0410\u0421\u041d\u041e\u0421\u0422\u042c: \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 %@ \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430 \u2014 \u043d\u0430\u0439\u0434\u0435\u043d\u043d\u044b\u0439 \u0434\u0438\u0430\u043b\u043e\u0433 %@ \u2260 cid \u0441\u0435\u0440\u0438\u0438 %@"
	add	x2, x2, #3744
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	cbz	x26, L19b700
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
	b	L19b700
L19aee8:
	ldr	x0, [x20, #1408]
	adrp	x8, #2654208
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	sub_19bd38
	adrp	x8, #2674688
	ldr	x1, [x8, #552]  // sel journal:
	str	x28, [sp]
	adrp	x2, #2502656  // str "%@: \u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d TikTok \u2014 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0438 \u043f\u0440\u043e\u0431\u0443\u044e \u0441\u043d\u043e\u0432\u0430"
	add	x2, x2, #3616
	ldr	x21, [sp, #264]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #63744
	movk	w1, #38146, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2301952
	ldr	x8, [x8, #768]
	str	x8, [sp, #472]
	nop
	ldr	d0, #808696
	adr	x8, #3736
	nop
	str	d0, [sp, #480]
	adrp	x9, #2383872
	add	x9, x9, #2512
	stp	x8, x9, [sp, #488]
	str	x21, [sp, #504]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #512]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #520]
	str	x24, [sp, #536]
	mov	x0, x26
	bl	imp_objc_retain
	str	x0, [sp, #528]
	adrp	x1, #2301952
	ldr	x1, [x1, #808]
	add	x2, sp, #472
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #528]
	bl	imp_objc_release
	ldr	x0, [sp, #520]
	bl	imp_objc_release
	ldr	x0, [sp, #512]
	b	L19b704
L19afbc:
	str	x23, [sp, #200]
	bl	sub_19be00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2502656  // str "sendMessage:conversation:"
	add	x0, x0, #3840
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x0, #2502656  // str "p_sendMessage:toConversation:sentMessageDict:"
	add	x0, x0, #3872
	bl	imp_NSSelectorFromString
	stp	x24, x0, [sp, #240]
	adrp	x3, #2134016
	add	x3, x3, #3008
	mov	x0, x23
	mov	x1, x24
	mov	w2, #0
	bl	sub_192d68
	mov	x24, x0
	mov	w0, #0
	tbnz	w24, #0, L19b02c
	adrp	x3, #2129920
	add	x3, x3, #3011
	mov	x0, x23
	ldr	x1, [sp, #248]
	mov	w2, #118
	bl	sub_192d68
L19b02c:
	str	x23, [sp, #216]
	cbz	x23, L19b2ac
	orr	w8, w24, w0
	tbz	w8, #0, L19b2ac
	str	x20, [sp, #192]
	str	xzr, [sp, #464]
	adrp	x8, #2670592
	ldr	x1, [x8, #1184]  // sel buildConfiguredMessageWithError:
	add	x2, sp, #464
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x21
	mov	x21, x0
	ldr	x0, [sp, #464]
	bl	imp_objc_retain
	str	x21, [sp, #208]
	str	x0, [sp, #184]
	cbz	x21, L19b314
	adrp	x8, #2674688
	ldr	x0, [x8, #3024]
	adrp	x8, #2654208
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2498560  // str "clientMessageID"
	add	x8, x8, #480
	adrp	x9, #2490368  // str "identifier"
	add	x9, x9, #2112
	adrp	x10, #2498560  // str "localMessageID"
	add	x10, x10, #512
	stp	x8, x9, [x29, #-256]
	stur	x10, [x29, #-240]
	adrp	x8, #2674688
	ldr	x0, [x8, #2592]
	adrp	x8, #2650112
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #856]  // sel setFirst:on:to:
	ldr	x0, [sp, #264]
	mov	x2, x20
	mov	x3, x21
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2494464  // str "windowKey"
	add	x8, x8, #1376
	adrp	x9, #2498560  // str "state"
	add	x9, x9, #1504
	str	x8, [sp, #688]
	str	x9, [sp, #696]
	adrp	x8, #2498560  // str "inflight"
	add	x8, x8, #1568
	adrp	x9, #2498560  // str "clientMsgID"
	add	x9, x9, #1536
	stp	x23, x22, [sp, #168]
	str	x22, [sp, #728]
	str	x8, [sp, #736]
	str	x23, [sp, #744]
	adrp	x8, #2498560  // str "ts"
	add	x8, x8, #4064
	str	x9, [sp, #704]
	str	x8, [sp, #712]
	adrp	x22, #2674688
	ldr	x21, [x22, #2576]
	adrp	x8, #2674688
	ldr	x0, [x8, #2872]
	adrp	x8, #2654208
	ldr	x1, [x8, #336]  // sel date
	str	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	str	x1, [sp, #136]
	bl	imp_objc_msgSend
	adrp	x8, #2650112
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	str	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #752]
	adrp	x8, #2502656  // str "daysAtSend"
	add	x8, x8, #0
	str	x8, [sp, #720]
	ldr	x22, [x22, #2576]
	mov	x0, x19
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x22
	str	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #760]
	adrp	x8, #2674688
	ldr	x0, [x8, #2584]
	adrp	x8, #2650112
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #728
	add	x3, sp, #688
	str	x1, [sp, #128]
	mov	w4, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldr	x21, [sp, #264]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x1, [x8, #1016]  // sel saveLedgerRecord:forCID:account:
	mov	x0, x21
	str	x1, [sp, #104]
	str	x23, [sp, #152]
	mov	x2, x23
	mov	x3, x27
	mov	x4, x25
	bl	imp_objc_msgSend
	cbz	w24, L19b3c8
	ldp	x2, x0, [sp, #208]
	ldp	x3, x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x22, [sp, #176]
	cbz	x0, L19b778
	bl	imp_objc_release
	b	L19b3e0
L19b2ac:
	adrp	x8, #2666496
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	mov	w2, #12
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	adrp	x2, #2498560  // str "\u041e\u0448\u0438\u0431\u043a\u0430 (API \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d)"
	add	x2, x2, #3904
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x1, [x8, #552]  // sel journal:
	str	x28, [sp]
	adrp	x2, #2498560  // str "\u041e\u0448\u0438\u0431\u043a\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 %@: \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u043b\u0435\u0440 AWEIMSendMessageController \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 \u0438\u0437\u0432\u0435\u0441\u0442\u043d\u044b\u0435 \u0441\u0435\u043b\u0435\u043a\u0442\u043e\u0440\u044b"
	add	x2, x2, #3936
	mov	x0, x21
	bl	imp_objc_msgSend
	ldp	x21, x24, [sp, #216]
	ldr	x23, [sp, #232]
	cbz	x26, L19b6f0
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
	b	L19b6f0
L19b314:
	mov	x20, x0
	adrp	x8, #2666496
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	mov	w2, #12
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	adrp	x2, #2498560  // str "\u041e\u0448\u0438\u0431\u043a\u0430 (\u0441\u0442\u0438\u043a\u0435\u0440/\u0442\u0435\u043a\u0441\u0442 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d)"
	add	x2, x2, #3968
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2498560  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0431\u0440\u0430\u0442\u044c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"
	add	x8, x8, #4000
	cmp	x20, #0
	csel	x2, x8, x20, eq
	adrp	x8, #2670592
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x1, [x8, #1192]  // sel statusDetail
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #552]  // sel journal:
	stp	x28, x0, [sp]
	adrp	x2, #2498560  // str "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u0431\u043e\u0440\u043a\u0438 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0434\u043b\u044f %@: %@"
	add	x2, x2, #4032
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldp	x21, x24, [sp, #216]
	ldr	x20, [sp, #192]
	ldr	x23, [sp, #232]
	cbz	x26, L19b6e0
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
	b	L19b6e0
L19b3c8:
	ldp	x2, x0, [sp, #208]
	ldr	x1, [sp, #248]
	ldr	x3, [sp, #232]
	mov	x4, #0
	ldr	x22, [sp, #176]
	bl	imp_objc_msgSend
L19b3e0:
	adrp	x8, #2494464  // str "windowKey"
	add	x8, x8, #1376
	str	x8, [sp, #608]
	adrp	x8, #2498560  // str "state"
	add	x8, x8, #1504
	str	x8, [sp, #616]
	adrp	x8, #2498560  // str "sent"
	add	x8, x8, #1632
	str	x22, [sp, #648]
	str	x8, [sp, #656]
	ldr	x8, [sp, #168]
	str	x8, [sp, #664]
	adrp	x8, #2498560  // str "clientMsgID"
	add	x8, x8, #1536
	str	x8, [sp, #624]
	adrp	x8, #2498560  // str "ts"
	add	x8, x8, #4064
	str	x8, [sp, #632]
	adrp	x22, #2674688
	ldr	x21, [x22, #2576]
	adrp	x8, #2674688
	ldr	x0, [x8, #2872]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #672]
	adrp	x8, #2502656  // str "daysAtSend"
	add	x8, x8, #0
	str	x8, [sp, #640]
	ldr	x22, [x22, #2576]
	mov	x0, x19
	ldr	x23, [sp, #256]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #680]
	adrp	x8, #2674688
	ldr	x0, [x8, #2584]
	add	x2, sp, #648
	add	x3, sp, #608
	ldr	x1, [sp, #128]
	mov	w4, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x22, [sp, #264]
	mov	x0, x22
	ldr	x1, [sp, #104]
	mov	x2, x24
	mov	x3, x27
	mov	x4, x25
	bl	imp_objc_msgSend
	adrp	x8, #2654208
	ldr	x1, [x8, #2408]  // sel uid
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #1200]  // sel markSentUID:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2666496
	ldr	x1, [x8, #1744]  // sel setStatus:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	bl	sub_197050
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2670592
	ldr	x1, [x8, #976]  // sel setStatusTitle:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2670592
	ldr	x1, [x8, #984]  // sel setStatusDetail:
	adrp	x2, #2502656  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e (\u043e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u043e\u0442\u0432\u0435\u0442 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430 \u0434\u043b\u044f \u0437\u0430\u0436\u0436\u0435\u043d\u0438\u044f \u043e\u0433\u043e\u043d\u044c\u043a\u0430)"
	add	x2, x2, #160
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2650112
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2502656  // str "\u0442\u0435\u043a\u0441\u0442"
	add	x8, x8, #224
	adrp	x9, #2445312  // str "\u0441\u0442\u0438\u043a\u0435\u0440"
	add	x9, x9, #928
	cmp	x0, #0
	csel	x20, x9, x8, eq
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #2670592
	ldr	x1, [x8, #552]  // sel journal:
	stp	x20, x0, [sp, #8]
	str	x28, [sp]
	adrp	x2, #2502656  // str "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0434\u043b\u044f %@ (%@ \u00b7 %ld \u0434\u043d.)"
	add	x2, x2, #192
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, #0
	mov	w1, #24064
	movk	w1, #45776, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2297856
	ldr	x8, [x8, #768]
	ldr	x21, [x22, #16]
	str	x8, [sp, #376]
	nop
	ldr	d0, #806940
	adr	x8, #2264
	nop
	str	d0, [sp, #384]
	adrp	x9, #2379776
	add	x9, x9, #2560
	stp	x8, x9, [sp, #392]
	str	x22, [sp, #408]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #416]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #424]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #432]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #440]
	add	x2, sp, #376
	mov	x0, x20
	mov	x1, x21
	bl	imp_dispatch_after
	cbz	x26, L19b698
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #1
	blr	x8
L19b698:
	ldr	x0, [sp, #440]
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x22, [sp, #176]
	ldp	x21, x24, [sp, #216]
	ldr	x20, [sp, #192]
	ldr	x23, [sp, #232]
L19b6d0:
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
L19b6e0:
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
L19b6f0:
	mov	x0, x21
	bl	imp_objc_release
L19b6f8:
	mov	x0, x20
	bl	imp_objc_release
L19b700:
	mov	x0, x24
L19b704:
	bl	imp_objc_release
L19b708:
	mov	x0, x23
	bl	imp_objc_release
L19b710:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #2297856
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19bc48
	add	sp, sp, #944
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L19b778:
	adrp	x8, #2650112
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L19b794
	mov	x0, #0
	b	L19b7ac
L19b794:
	adrp	x8, #2670592
	ldr	x1, [x8, #832]  // sel resolvedActiveStickerCandidate
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19b7ac:
	adrp	x8, #2670592
	ldr	x20, [x8, #736]  // sel rawEmoticonModel
	str	x0, [sp, #88]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L19b828
	ldr	x0, [sp, #88]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	xzr, [sp, #456]
	add	x3, sp, #456
	mov	x0, x27
	mov	x1, #0
	mov	x2, x20
	bl	sub_1a96d0
	mov	x21, x0
	ldr	x0, [sp, #456]
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L19b82c
	mov	w24, #1
	b	L19ba90
L19b828:
	str	xzr, [sp, #96]
L19b82c:
	adrp	x8, #2650112
	ldr	x1, [x8, #3544]  // sel customText
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x22, x21
	cbnz	x0, L19b86c
	mov	x0, x21
	bl	imp_objc_release
	adrp	x22, #2392064  // str "\ud83d\udd25"
	add	x22, x22, #3584
L19b86c:
	adrp	x8, #2674688
	ldr	x0, [x8, #2784]
	adrp	x8, #2650112
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	add	x20, sp, #544
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	movi	v0.16b, #0
	stp	q0, q0, [x20]
	stp	q0, q0, [x20, #32]
	adrp	x8, #2650112
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2396160  // str "|"
	add	x2, x2, #128
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2650112
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #544
	sub	x3, x29, #232
	str	x0, [sp, #240]
	str	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x22, x21, [sp, #40]
	stp	x25, x28, [sp, #72]
	stp	x27, x26, [sp, #56]
	cbz	x0, L19b9c8
	ldr	x8, [sp, #560]
	ldr	x27, [x8]
	adrp	x24, #2674688
L19b8f8:
	mov	x28, #0
	adrp	x8, #2650112
	ldr	x20, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	nop
	ldr	x26, [x8, #3688]
	nop
	ldr	x23, [x8, #3936]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L19b91c:
	ldr	x8, [sp, #560]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L19b934
	ldr	x0, [sp, #240]
	bl	imp_objc_enumerationMutation
L19b934:
	ldr	x8, [sp, #552]
	ldr	x21, [x8, x28, lsl #3]
	ldr	x0, [x24, #2736]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	cbz	x0, L19b998
	ldr	x0, [sp, #248]
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
L19b998:
	mov	x0, x21
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x25, x28
	b.ne	L19b91c
	add	x2, sp, #544
	sub	x3, x29, #232
	ldr	x0, [sp, #240]
	ldr	x1, [sp, #160]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L19b8f8
L19b9c8:
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	adrp	x8, #2650112
	ldr	x20, [x8, #3520]  // sel count
	ldr	x0, [sp, #248]
	mov	x1, x20
	ldp	x26, x25, [sp, #64]
	ldr	x27, [sp, #56]
	ldr	x28, [sp, #80]
	ldr	x22, [sp, #176]
	bl	imp_objc_msgSend
	ldp	x21, x23, [sp, #40]
	cbz	x0, L19ba2c
	ldr	x0, [sp, #248]
	mov	x1, x20
	bl	imp_objc_msgSend
	bl	imp_arc4random_uniform
	mov	w2, w0
	adrp	x8, #2650112
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x0, [sp, #248]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L19ba34
L19ba2c:
	mov	x0, x21
	bl	imp_objc_retain
L19ba34:
	mov	x20, x0
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x8, [sp, #96]
	str	x8, [sp, #448]
	add	x3, sp, #448
	mov	x0, x27
	mov	x1, x20
	mov	x2, #0
	bl	sub_1a96d0
	mov	x24, x0
	ldr	x0, [sp, #448]
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	str	x21, [sp, #96]
L19ba90:
	adrp	x8, #2650112
	ldr	x23, [x8, #2928]  // sel class
	ldr	x0, [sp, #208]
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #232]
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2502656  // str "\u043e\u0448\u0438\u0431\u043a\u0430"
	add	x8, x8, #96
	ldr	x9, [sp, #96]
	cmp	x9, #0
	csel	x8, x8, x9, eq
	adrp	x9, #2502656  // str "\u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e"
	add	x9, x9, #64
	cmp	w24, #0
	csel	x8, x8, x9, eq
	adrp	x9, #2670592
	ldr	x1, [x9, #552]  // sel journal:
	stp	x0, x8, [sp, #16]
	stp	x28, x20, [sp]
	adrp	x2, #2502656  // str "%@: \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u043b\u0435\u0440 \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b (%@ \u2192 %@); \u0447\u0435\u0440\u0435\u0437 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb: %@"
	add	x2, x2, #32
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x23, [sp, #232]
	cbnz	w24, L19b3e0
L19bb3c:
	mov	x0, #0
	mov	x1, #30720
	movk	x1, #52033, lsl #16
	movk	x1, #2, lsl #32
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2297856
	ldr	x8, [x8, #768]
	ldr	x10, [sp, #264]
	ldr	x21, [x10, #16]
	str	x8, [sp, #280]
	nop
	ldr	d0, #805588
	adr	x8, #1288
	nop
	str	d0, [sp, #288]
	adrp	x9, #2379776
	add	x9, x9, #2656
	stp	x8, x9, [sp, #296]
	str	x10, [sp, #312]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #320]
	mov	x0, x25
	bl	imp_objc_retain
	str	x0, [sp, #328]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #336]
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	str	x0, [sp, #344]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #352]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #360]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #368]
	add	x2, sp, #280
	mov	x0, x20
	mov	x1, x21
	bl	imp_dispatch_after
	cbz	x26, L19bc04
	ldr	x8, [x26, #16]
	mov	x0, x26
	mov	w1, #0
	blr	x8
L19bc04:
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldp	x21, x24, [sp, #216]
	ldr	x20, [sp, #192]
	b	L19b6d0
L19bc48:
	bl	imp___stack_chk_fail
	b	L19bc58
	b	L19bc58
	b	L19bc64
L19bc58:
	stp	x25, x28, [sp, #72]
	stp	x27, x26, [sp, #56]
	b	L19bc64
L19bc64:
	mov	x20, x0
	cmp	w1, #1
	b.ne	L19bd2c
	mov	x0, x20
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L19bcac
	mov	w21, #0
	mov	x24, x23
	b	L19bccc
L19bcac:
	adrp	x8, #2654208
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w21, #1
L19bccc:
	adrp	x8, #2670592
	ldr	x1, [x8, #552]  // sel journal:
	ldr	x8, [sp, #80]
	stp	x8, x24, [sp]
	adrp	x2, #2502656  // str "\u0418\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043f\u0440\u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0435 %@: %@"
	add	x2, x2, #128
	ldr	x0, [sp, #264]
	bl	imp_objc_msgSend
	cbz	w21, L19bcf8
	mov	x0, x24
	bl	imp_objc_release
L19bcf8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	bl	imp_objc_end_catch
	ldp	x26, x25, [sp, #64]
	ldr	x27, [sp, #56]
	ldr	x28, [sp, #80]
	ldr	x22, [sp, #176]
	ldr	x23, [sp, #232]
	b	L19bb3c
	mov	x20, x0
	bl	imp_objc_end_catch
L19bd2c:
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19c580 CLDStreak -plainTextMessage: @24@0:8@16
CLDStreak_plainTextMessage__19c580:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_19275c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L19c5e8
	mov	x0, x20
	bl	imp_objc_retain
	mov	x23, x0
L19c5c0:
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
L19c5e8:
	adrp	x0, #2490368  // str "AWEIMTextMessage"
	add	x0, x0, #3488
	bl	imp_NSClassFromString
	mov	x21, x0
	cbnz	x0, L19c60c
	adrp	x0, #2490368  // str "TTKIMTextMessage"
	add	x0, x0, #3520
	bl	imp_NSClassFromString
	mov	x21, x0
L19c60c:
	adrp	x0, #2490368  // str "AWEIMTextMessageContent"
	add	x0, x0, #3552
	bl	imp_NSClassFromString
	mov	x22, x0
	cbnz	x0, L19c630
	adrp	x0, #2490368  // str "TTKIMTextMessageContent"
	add	x0, x0, #3584
	bl	imp_NSClassFromString
	mov	x22, x0
L19c630:
	adrp	x0, #2490368  // str "initWithText:"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	mov	x23, #0
	cbz	x21, L19c5c0
	cbz	x22, L19c5c0
	mov	x24, x0
	adrp	x8, #2662400
	ldr	x23, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L19c71c
	adrp	x0, #2490368  // str "setContent:"
	add	x0, x0, #3648
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L19c71c
	mov	x0, x22
	bl	imp_objc_alloc
	mov	x23, x0
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_alloc_init
	mov	x21, x0
	mov	x23, #0
	cbz	x22, L19c6f4
	cbz	x21, L19c6f4
	adrp	x0, #2490368  // str "setContent:"
	add	x0, x0, #3648
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
L19c6f4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	b	L19c5c0
	b	L19c70c
L19c70c:
	cmp	w1, #1
	b.ne	L19c724
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L19c71c:
	mov	x23, #0
	b	L19c5c0
L19c724:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19c72c CLDStreak -sendTestText:toEntry:why: B40@0:8@16@24^@32
CLDStreak_sendTestText_toEntry_why__19c72c:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x23, x4
	mov	x20, x3
	mov	x28, x0
	adrp	x8, #2293760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2666496
	ldr	x26, [x8, #1128]  // sel conversationID
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x21, L19c9b8
	bl	sub_19be00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2494464  // str "sendMessage:conversation:"
	add	x0, x0, #3840
	bl	imp_NSSelectorFromString
	mov	x27, x0
	adrp	x0, #2494464  // str "p_sendMessage:toConversation:sentMessageDict:"
	add	x0, x0, #3872
	bl	imp_NSSelectorFromString
	mov	x25, x0
	adrp	x3, #2125824
	add	x3, x3, #3008
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0
	bl	sub_192d68
	mov	x24, x0
	mov	w0, #0
	tbnz	w24, #0, L19c824
	adrp	x3, #2125824
	add	x3, x3, #3011
	mov	x0, x22
	mov	x1, x25
	mov	w2, #118
	bl	sub_192d68
L19c824:
	cbz	x22, L19c9d0
	orr	w8, w24, w0
	tbz	w8, #0, L19c9d0
	str	x21, [sp, #64]
	adrp	x8, #2666496
	ldr	x1, [x8, #1232]  // sel plainTextMessage:
	mov	x0, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x28
	mov	x28, x0
	cbz	x0, L19c9e8
	stp	x23, x19, [sp, #40]
	str	x20, [sp, #56]
	adrp	x8, #2494464  // str "clientMessageID"
	add	x8, x8, #480
	adrp	x9, #2486272  // str "identifier"
	add	x9, x9, #2112
	adrp	x10, #2494464  // str "localMessageID"
	add	x10, x10, #512
	stp	x8, x9, [sp, #80]
	str	x10, [sp, #96]
	adrp	x8, #2670592
	ldr	x0, [x8, #2592]
	adrp	x8, #2646016
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2670592
	ldr	x0, [x8, #3024]
	adrp	x8, #2650112
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2666496
	ldr	x1, [x8, #856]  // sel setFirst:on:to:
	str	x21, [sp, #32]
	mov	x0, x21
	mov	x2, x19
	mov	x3, x28
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w24, L19ca04
	mov	x0, x22
	mov	x1, x27
	mov	x2, x28
	ldp	x20, x21, [sp, #56]
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbnz	x19, L19ca20
	mov	x0, x20
	mov	x1, x26
	ldp	x23, x19, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	xzr, [sp, #72]
	add	x3, sp, #72
	mov	x1, x19
	mov	x2, #0
	bl	sub_1a96d0
	mov	x27, x0
	ldr	x0, [sp, #72]
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	w27, L19ca8c
	adrp	x8, #2666496
	ldr	x1, [x8, #552]  // sel journal:
	adrp	x2, #2498560  // str "\u0422\u0435\u0441\u0442: \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u043b\u0435\u0440 \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u0447\u0435\u0440\u0435\u0437 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb"
	add	x2, x2, #480
	ldr	x0, [sp, #32]
	bl	imp_objc_msgSend
	mov	w24, #1
	b	L19cb2c
L19c9b8:
	mov	w24, #0
	cbz	x23, L19ca38
	adrp	x8, #2498560  // str "\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"
	add	x8, x8, #384
	str	x8, [x23]
	b	L19ca38
L19c9d0:
	mov	w24, #0
	cbz	x23, L19ca30
	adrp	x8, #2498560  // str "API \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"
	add	x8, x8, #416
	str	x8, [x23]
	b	L19ca30
L19c9e8:
	mov	w24, #0
	cbz	x23, L19c9fc
	adrp	x8, #2498560  // str "\u043d\u0435 \u0441\u043e\u0431\u0440\u0430\u043b\u043e\u0441\u044c \u0442\u0435\u043a\u0441\u0442\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"
	add	x8, x8, #448
	str	x8, [x23]
L19c9fc:
	ldr	x21, [sp, #64]
	b	L19ca28
L19ca04:
	mov	x0, x22
	mov	x1, x25
	mov	x2, x28
	ldp	x20, x21, [sp, #56]
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
L19ca20:
	mov	w24, #1
	ldr	x19, [sp, #48]
L19ca28:
	mov	x0, x28
	bl	imp_objc_release
L19ca30:
	mov	x0, x22
	bl	imp_objc_release
L19ca38:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2293760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19cb38
	mov	x0, x24
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	add	sp, sp, #208
	ret
L19ca8c:
	cbz	x23, L19cb28
	adrp	x8, #2670592
	ldr	x24, [x8, #2632]
	adrp	x8, #2646016
	ldr	x27, [x8, #2928]  // sel class
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2498560  // str "\u043e\u0448\u0438\u0431\u043a\u0430"
	add	x8, x8, #96
	cmp	x26, #0
	csel	x8, x8, x26, eq
	adrp	x9, #2650112
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x0, x8, [sp, #8]
	str	x25, [sp]
	adrp	x2, #2498560  // str "TikTok \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 (%@ \u2192 %@); \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb: %@"
	add	x2, x2, #512
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	str	x0, [x23]
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L19cb28:
	mov	w24, #0
L19cb2c:
	mov	x0, x26
	bl	imp_objc_release
	b	L19ca28
L19cb38:
	bl	imp___stack_chk_fail
	b	L19cb40
L19cb40:
	mov	x24, x0
	cmp	w1, #1
	b.ne	L19cbec
	mov	x0, x24
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x8, [sp, #40]
	cbz	x8, L19cbcc
	adrp	x8, #2650112
	ldr	x1, [x8, #576]  // sel reason
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L19cb9c
	mov	x0, x25
	bl	imp_objc_retainAutorelease
	ldr	x8, [sp, #40]
	str	x0, [x8]
	b	L19cbc4
L19cb9c:
	adrp	x8, #2650112
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	ldr	x8, [sp, #40]
	str	x0, [x8]
	bl	imp_objc_release
L19cbc4:
	mov	x0, x25
	bl	imp_objc_release
L19cbcc:
	mov	x0, x24
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	w24, #0
	ldp	x19, x20, [sp, #48]
	b	L19c9fc
	mov	x24, x0
	bl	imp_objc_end_catch
L19cbec:
	mov	x0, x24
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19cbf8 CLDStreak -sendBuilt:toEntry:why: B40@0:8@16@24^@32
CLDStreak_sendBuilt_toEntry_why__19cbf8:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x22, x4
	mov	x20, x3
	mov	x25, x0
	adrp	x8, #2293760
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2666496
	ldr	x24, [x8, #1128]  // sel conversationID
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L19ccb0
	adrp	x1, #2486272  // str "conversationID"
	add	x1, x1, #2016
	mov	x0, x21
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L19ccc8
	mov	x0, x26
	bl	imp_objc_retain
	b	L19cce0
L19ccb0:
	mov	w25, #0
	cbz	x22, L19cf10
	adrp	x8, #2498560  // str "\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"
	add	x8, x8, #384
	str	x8, [x22]
	b	L19cf10
L19ccc8:
	adrp	x1, #2486272  // str "conversationId"
	add	x1, x1, #2048
	mov	x0, x21
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19cce0:
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #2646016
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L19cd3c
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	tbz	w26, #0, L19cec8
L19cd3c:
	bl	sub_19be00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2494464  // str "sendMessage:conversation:"
	add	x0, x0, #3840
	bl	imp_NSSelectorFromString
	mov	x26, x0
	adrp	x0, #2494464  // str "p_sendMessage:toConversation:sentMessageDict:"
	add	x0, x0, #3872
	bl	imp_NSSelectorFromString
	mov	x27, x0
	adrp	x3, #2125824
	add	x3, x3, #3008
	mov	x0, x24
	mov	x1, x26
	mov	w2, #0
	bl	sub_192d68
	mov	x28, x0
	mov	w0, #0
	tbnz	w28, #0, L19cda8
	adrp	x3, #2125824
	add	x3, x3, #3011
	mov	x0, x24
	mov	x1, x27
	mov	w2, #118
	bl	sub_192d68
L19cda8:
	cbz	x24, L19ceb0
	cbz	x19, L19ceb0
	orr	w8, w28, w0
	cbz	w8, L19ceb0
	stp	x27, x23, [sp]
	adrp	x8, #2494464  // str "clientMessageID"
	add	x8, x8, #480
	adrp	x9, #2486272  // str "identifier"
	add	x9, x9, #2112
	adrp	x10, #2494464  // str "localMessageID"
	add	x10, x10, #512
	stp	x8, x9, [sp, #16]
	str	x10, [sp, #32]
	adrp	x8, #2670592
	ldr	x0, [x8, #2592]
	adrp	x8, #2646016
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2670592
	ldr	x0, [x8, #3024]
	adrp	x8, #2650112
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x9, x25
	mov	x25, x19
	mov	x19, x0
	adrp	x8, #2666496
	ldr	x1, [x8, #856]  // sel setFirst:on:to:
	mov	x0, x9
	mov	x2, x23
	mov	x3, x25
	mov	x4, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	w28, L19cee0
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	mov	x3, x21
	mov	x19, x25
	ldr	x23, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w25, ne
	bl	imp_objc_release
	b	L19cf00
L19ceb0:
	mov	w25, #0
	cbz	x22, L19cf00
	adrp	x8, #2498560  // str "API \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"
	add	x8, x8, #416
	str	x8, [x22]
	b	L19cf00
L19cec8:
	mov	w25, #0
	cbz	x22, L19cf08
	adrp	x8, #2498560  // str "\u0434\u0438\u0430\u043b\u043e\u0433 \u043d\u0435 \u0441\u043e\u0432\u043f\u0430\u043b"
	add	x8, x8, #544
	str	x8, [x22]
	b	L19cf08
L19cee0:
	mov	x0, x24
	ldp	x1, x23, [sp]
	mov	x2, x25
	mov	x3, x21
	mov	x4, #0
	mov	x19, x25
	bl	imp_objc_msgSend
	mov	w25, #1
L19cf00:
	mov	x0, x24
	bl	imp_objc_release
L19cf08:
	mov	x0, x23
	bl	imp_objc_release
L19cf10:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #2293760
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19cf64
	mov	x0, x25
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
L19cf64:
	bl	imp___stack_chk_fail
	mov	x25, x0
	cmp	w1, #1
	b.ne	L19d008
	mov	x0, x25
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x22, L19cfe8
	adrp	x8, #2650112
	ldr	x1, [x8, #576]  // sel reason
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L19cfbc
	mov	x0, x26
	bl	imp_objc_retainAutorelease
	str	x0, [x22]
	b	L19cfe0
L19cfbc:
	adrp	x8, #2650112
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	str	x0, [x22]
	bl	imp_objc_release
L19cfe0:
	mov	x0, x26
	bl	imp_objc_release
L19cfe8:
	mov	x0, x25
	bl	imp_objc_release
	bl	imp_objc_end_catch
	mov	w25, #0
	ldr	x23, [sp, #8]
	b	L19cf00
	mov	x25, x0
	bl	imp_objc_end_catch
L19d008:
	mov	x0, x25
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19d014 CLDStreak -levelUpPass: v24@0:8@16
CLDStreak_levelUpPass__19d014:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #400
	str	x0, [sp, #72]
	adrp	x8, #2289664
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2666496
	ldr	x0, [x8, #2864]
	adrp	x8, #2641920
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2494464  // str "yyyy-MM-dd"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	adrp	x8, #2666496
	ldr	x0, [x8, #2872]
	adrp	x8, #2646016
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #344]  // sel stringFromDate:
	str	x21, [sp, #8]
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2666496
	ldr	x0, [x8, #2784]
	adrp	x8, #2641920
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2641920
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	add	x3, sp, #256
	str	x0, [sp, #120]
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L19d3b4
	mov	x25, x0
	ldr	x8, [sp, #208]
	ldr	x20, [x8]
L19d138:
	mov	x26, #0
	adrp	x8, #2654208
	ldr	x27, [x8, #1880]  // sel days
	adrp	x8, #2662400
	ldr	x28, [x8, #1128]  // sel conversationID
	adrp	x8, #2641920
	ldr	x19, [x8, #2944]  // sel length
	adrp	x8, #2646016
	ldr	x9, [x8, #2408]  // sel uid
	adrp	x8, #2654208
	ldr	x8, [x8, #1872]  // sel status
	stp	x9, x8, [sp, #104]
	adrp	x8, #2654208
	ldr	x9, [x8, #1904]  // sel isConsented:
	adrp	x8, #2662400
	ldr	x8, [x8, #1064]  // sel shouldSendToUID:
	stp	x8, x9, [sp, #88]
	adrp	x8, #2641920
	ldr	x9, [x8, #3912]  // sel stringByAppendingString:
	adrp	x8, #2646016
	ldr	x8, [x8, #1040]  // sel stringForKey:
	stp	x8, x9, [sp, #56]
	adrp	x8, #2641920
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #48]
	adrp	x8, #2641920
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #32]
L19d1a8:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L19d1c0
	ldr	x0, [sp, #120]
	bl	imp_objc_enumerationMutation
L19d1c0:
	ldr	x8, [sp, #200]
	ldr	x22, [x8, x26, lsl #3]
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L19d388
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L19d380
	mov	x0, x22
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x21, L19d388
	mov	x0, x22
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.eq	L19d388
	mov	x0, x22
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.eq	L19d388
	mov	x0, x22
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	cmp	x0, #11
	b.eq	L19d388
	mov	x0, x22
	ldr	x21, [sp, #104]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x24, [sp, #72]
	mov	x0, x24
	ldr	x1, [sp, #96]
	mov	x2, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L19d380
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	ldr	x1, [sp, #88]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L19d388
	ldr	x8, [sp, #72]
	ldr	x21, [x8, #8]
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #16]
	adrp	x0, #2494464  // str "streak.lvl."
	add	x0, x0, #608
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	ldr	x1, [sp, #56]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #48]
	ldr	x2, [sp, #80]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	tbnz	w23, #0, L19d388
	ldp	x1, x0, [sp, #32]
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L19d388
L19d380:
	mov	x0, x23
	bl	imp_objc_release
L19d388:
	add	x26, x26, #1
	cmp	x26, x25
	b.lo	L19d1a8
	add	x2, sp, #192
	add	x3, sp, #256
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L19d138
L19d3b4:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	adrp	x8, #2641920
	ldr	x19, [x8, #3520]  // sel count
	ldr	x21, [sp, #40]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L19d524
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2662400
	ldr	x1, [x8, #552]  // sel journal:
	str	x0, [sp]
	adrp	x2, #2494464  // str "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u043a\u0430\u0447\u043a\u0430: %lu \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a(\u043e\u0432) \u0441\u0435\u0433\u043e\u0434\u043d\u044f"
	add	x2, x2, #640
	ldr	x20, [sp, #72]
	mov	x0, x20
	bl	imp_objc_msgSend
	add	x0, sp, #184
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x20, #0
	adrp	x8, #2641920
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	add	x8, sp, #128
	add	x23, x8, #48
	fmov	d8, #9.00000000
	fmov	d9, #6.00000000
	nop
	ldr	d10, #800072
	adrp	x26, #2289664
	ldr	x26, [x26, #768]
	nop
	ldr	d11, #799232
	adr	x27, #352
	nop
	adrp	x28, #2359296
	add	x28, x28, #512
	adrp	x24, #2289664
	ldr	x24, [x24, #808]
L19d45c:
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.hs	L19d51c
	mov	x0, x21
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ucvtf	d0, x20
	fmul	d0, d0, d8
	fadd	d0, d0, d9
	fmul	d0, d0, d10
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x25, x0
	str	x26, [sp, #128]
	str	d11, [sp, #136]
	stp	x27, x28, [sp, #144]
	add	x1, sp, #184
	mov	x0, x23
	bl	imp_objc_copyWeak
	str	x21, [sp, #160]
	ldr	x0, [sp, #80]
	bl	imp_objc_retain
	str	x0, [sp, #168]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #128
	mov	x0, x25
	mov	x1, x24
	bl	imp_dispatch_after
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x20, x20, #1
	ldr	x21, [sp, #40]
	b	L19d45c
L19d51c:
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
L19d524:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2289664
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19d584
	add	sp, sp, #400
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L19d584:
	bl	imp___stack_chk_fail
	b	L19d58c
L19d58c:
	mov	x19, x0
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19e50c CLDStreak -sendTestMessageFrom: v24@0:8@16
CLDStreak_sendTestMessageFrom__19e50c:
	sub	sp, sp, #176
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x0
	adrp	x8, #2285568
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4890624
	ldrb	w8, [x8, #1416]
	cmp	w8, #1
	b.ne	L19e664
	adrp	x8, #2662400
	ldr	x21, [x8, #2728]
	adrp	x0, #2490368  // str "\u0422\u0435\u0441\u0442 \u0443\u0436\u0435 \u0438\u0434\u0451\u0442"
	add	x0, x0, #1184
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2490368  // str "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0435\u0449\u0451 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u2014 \u0436\u0443\u0440\u043d\u0430\u043b \u043e\u0433\u043e\u043d\u044c\u043a\u0430 \u043f\u043e\u043a\u0430\u0436\u0435\u0442, \u043a\u043e\u043c\u0443 \u0443\u0448\u043b\u043e."
	add	x0, x0, #1216
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2392064  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #80]
	adrp	x26, #2662400
	ldr	x0, [x26, #2592]
	adrp	x8, #2637824
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2392064  // str "checkmark"
	add	x8, x8, #256
	str	x8, [sp, #72]
	ldr	x0, [x26, #2592]
	add	x2, sp, #72
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #2367488
	add	x8, x8, #2704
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
	b	L19e6dc
L19e664:
	add	x0, sp, #64
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2285568
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	nop
	ldr	d0, #794560
	str	d0, [sp, #24]
	adr	x8, #184
	nop
	adrp	x9, #2367488
	add	x9, x9, #2896
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x21, x8, #40
	add	x1, sp, #64
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x20, [sp, #48]
	adrp	x8, #2650112
	ldr	x1, [x8, #1928]  // sel reloadAllStreaksWithPagination:completion:
	add	x3, sp, #16
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #64
	bl	imp_objc_destroyWeak
L19e6dc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2285568
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L19e718
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	add	sp, sp, #176
	ret
L19e718:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	add	x0, sp, #64
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 19f99c CLDStreak -anyTime B16@0:8
CLDStreak_anyTime_19f99c:
	ldr	x0, [x0, #8]
	adrp	x8, #2633728
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2486272  // str "streak.anyTime"
	add	x2, x2, #1760
	b	imp_objc_msgSend

// @function 19f9b4 CLDStreak -setAnyTime: v20@0:8B16
CLDStreak_setAnyTime__19f9b4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x2
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2633728
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2486272  // str "streak.anyTime"
	add	x3, x3, #1760
	bl	imp_objc_msgSend
	adrp	x8, #2654208
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w20, L19fa14
	adrp	x8, #2654208
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2486272  // str "\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u00ab\u041b\u044e\u0431\u043e\u0435 \u0432\u0440\u0435\u043c\u044f\u00bb"
	add	x2, x2, #1792
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L19fa14:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 19fa20 CLDStreak -todayScheduledDate @16@0:8
CLDStreak_todayScheduledDate_19fa20:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #2658304
	ldr	x0, [x8, #3400]
	adrp	x8, #2281472
	ldr	x8, [x8, #200]
	ldr	x2, [x8]
	adrp	x8, #2654208
	ldr	x1, [x8, #1264]  // sel calendarWithIdentifier:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2662400
	ldr	x0, [x8, #224]
	adrp	x8, #2654208
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #1272]  // sel setTimeZone:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2658304
	ldr	x0, [x8, #2872]
	adrp	x8, #2637824
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2656]  // sel components:fromDate:
	mov	x0, x19
	mov	w2, #28
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2641920
	ldr	x22, [x8, #2544]  // sel anyTime
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L19fb08
	mov	x2, #0
	b	L19fb1c
L19fb08:
	adrp	x8, #2641920
	ldr	x1, [x8, #2600]  // sel scheduledHour
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
L19fb1c:
	adrp	x8, #2641920
	ldr	x1, [x8, #2608]  // sel setHour:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L19fb44
	mov	x2, #0
	b	L19fb58
L19fb44:
	adrp	x8, #2641920
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x2, x0
L19fb58:
	adrp	x8, #2641920
	ldr	x1, [x8, #2624]  // sel setMinute:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2654208
	ldr	x1, [x8, #1280]  // sel setSecond:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2641920
	ldr	x1, [x8, #2632]  // sel dateFromComponents:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 19fbc0 CLDStreak -nextScheduledFireDate @16@0:8
CLDStreak_nextScheduledFireDate_19fbc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x0
	adrp	x8, #2658304
	ldr	x0, [x8, #3400]
	adrp	x8, #2281472
	ldr	x8, [x8, #200]
	ldr	x2, [x8]
	adrp	x8, #2654208
	ldr	x1, [x8, #1264]  // sel calendarWithIdentifier:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2662400
	ldr	x0, [x8, #224]
	adrp	x8, #2654208
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #1272]  // sel setTimeZone:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2658304
	ldr	x0, [x8, #2872]
	adrp	x8, #2637824
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #1288]  // sel todayScheduledDate
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L19fca4
	adrp	x8, #2654208
	ldr	x1, [x8, #1296]  // sel timeIntervalSinceDate:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	L19fca4
	mov	x0, x21
	bl	imp_objc_retain
	b	L19fccc
L19fca4:
	adrp	x8, #2654208
	ldr	x1, [x8, #1304]  // sel dateByAddingUnit:value:toDate:options:
	mov	x0, x19
	mov	w2, #16
	mov	w3, #1
	mov	x4, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L19fccc:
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

// @function 19fcfc CLDStreak -formattedNextScheduledRun @16@0:8
CLDStreak_formattedNextScheduledRun_19fcfc:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #1392]  // sel isEnabled
	bl	imp_objc_msgSend
	cbz	w0, L19fd48
	adrp	x8, #2641920
	ldr	x1, [x8, #2544]  // sel anyTime
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L19fd54
	adrp	x20, #2400256  // str "\u041b\u044e\u0431\u043e\u0435 \u0432\u0440\u0435\u043c\u044f \u2014 \u0441\u0440\u0430\u0437\u0443, \u043a\u0430\u043a \u0441\u0435\u0440\u0438\u044f \u0436\u0434\u0451\u0442 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"
	add	x20, x20, #3040
	b	L19fe7c
L19fd48:
	adrp	x20, #2408448  // str "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x20, x20, #2976
	b	L19fe7c
L19fd54:
	adrp	x8, #2654208
	ldr	x1, [x8, #1312]  // sel nextScheduledFireDate
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L19fe6c
	adrp	x8, #2658304
	ldr	x0, [x8, #3400]
	adrp	x8, #2281472
	ldr	x8, [x8, #200]
	ldr	x2, [x8]
	adrp	x8, #2654208
	ldr	x1, [x8, #1264]  // sel calendarWithIdentifier:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2662400
	ldr	x0, [x8, #224]
	adrp	x8, #2654208
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2654208
	ldr	x1, [x8, #1272]  // sel setTimeZone:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2654208
	ldr	x1, [x8, #1320]  // sel isDateInToday:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2658304
	ldr	x22, [x8, #2632]
	adrp	x8, #2486272  // str "\u0417\u0430\u0432\u0442\u0440\u0430"
	add	x8, x8, #1888
	adrp	x9, #2486272  // str "\u0421\u0435\u0433\u043e\u0434\u043d\u044f"
	add	x9, x9, #1856
	cmp	w0, #0
	csel	x24, x9, x8, ne
	adrp	x8, #2641920
	ldr	x1, [x8, #2600]  // sel scheduledHour
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2637824
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x23, x0, [sp, #8]
	str	x24, [sp]
	adrp	x2, #2486272  // str "%@ \u0432 %02ld:%02ld"
	add	x2, x2, #1824
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L19fe74
L19fe6c:
	adrp	x20, #2383872  // str "\u2014"
	add	x20, x20, #3296
L19fe74:
	mov	x0, x19
	bl	imp_objc_release
L19fe7c:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 19fe98 CLDStreak -formattedTimeZoneInfo @16@0:8
CLDStreak_formattedTimeZoneInfo_19fe98:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2662400
	ldr	x0, [x8, #224]
	adrp	x8, #2654208
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #2824]  // sel secondsFromGMT
	bl	imp_objc_msgSend
	mov	x8, #31749
	movk	x8, #27379, lsl #16
	movk	x8, #23010, lsl #32
	movk	x8, #18641, lsl #48
	smulh	x8, x0, x8
	asr	x9, x8, #10
	add	x8, x9, x8, lsr #63
	mov	x9, #-8608480567731124088
	movk	x9, #34953
	smulh	x10, x0, x9
	add	x10, x10, x0
	asr	x11, x10, #5
	add	x10, x11, x10, lsr #63
	smulh	x9, x10, x9
	add	x9, x9, x10
	asr	x11, x9, #5
	add	x9, x11, x9, lsr #63
	mov	w11, #60
	msub	x9, x9, x11, x10
	cmp	x9, #0
	cneg	x9, x9, mi
	adrp	x22, #2658304
	ldr	x0, [x22, #2632]
	adrp	x10, #2637824
	ldr	x20, [x10, #352]  // sel stringWithFormat:
	cmp	x9, #0
	b.le	L19ff58
	stp	x8, x9, [sp]
	adrp	x2, #2486272  // str "UTC%+ld:%02ld"
	add	x2, x2, #1920
	b	L19ff64
L19ff58:
	str	x8, [sp]
	adrp	x2, #2486272  // str "UTC%+ld"
	add	x2, x2, #1952
L19ff64:
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x22, [x22, #2632]
	adrp	x8, #2637824
	ldr	x1, [x8, #192]  // sel name
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x21, [sp]
	adrp	x2, #2486272  // str "%@ (%@)"
	add	x2, x2, #1984
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 19fff0 CLDStreak -rearmScheduleTimer v16@0:8
CLDStreak_rearmScheduleTimer_19fff0:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	ldr	x0, [x0, #24]
	cbz	x0, L1a0024
	bl	imp_dispatch_source_cancel
	ldr	x0, [x19, #24]
	str	xzr, [x19, #24]
	bl	imp_objc_release
L1a0024:
	adrp	x8, #2633728
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1a0154
	adrp	x8, #2650112
	ldr	x1, [x8, #1312]  // sel nextScheduledFireDate
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #3640]  // sel timeIntervalSinceNow
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	fmov	d1, #30.00000000
	fminnm	d8, d0, d1
	adrp	x0, #2277376
	ldr	x0, [x0, #816]
	adrp	x3, #2277376
	ldr	x3, [x3, #808]
	mov	x1, #0
	mov	x2, #0
	bl	imp_dispatch_source_create
	ldr	x8, [x19, #24]
	str	x0, [x19, #24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x21, [x19, #24]
	nop
	ldr	d0, #788692
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x21
	mov	x2, #44032
	movk	x2, #64547, lsl #16
	movk	x2, #6, lsl #32
	mov	w3, #51712
	movk	w3, #15258, lsl #16
	bl	imp_dispatch_source_set_timer
	add	x0, sp, #40
	mov	x1, x19
	bl	imp_objc_initWeak
	ldr	x21, [x19, #24]
	adrp	x8, #2277376
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #787784
	str	d0, [sp, #8]
	adr	x8, #108
	nop
	adrp	x9, #2277376
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #32
	add	x1, sp, #40
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x1, sp
	mov	x0, x21
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x19, #24]
	bl	imp_dispatch_resume
	mov	x0, x22
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
L1a0154:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #112
	ret

// @function 1a01f8 CLDStreak -evaluateScheduleTriggerWithReason: v24@0:8@16
CLDStreak_evaluateScheduleTriggerWithReason__1a01f8:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1a0368
	adrp	x8, #2650112
	ldr	x1, [x8, #576]  // sel handleAccountSwitchIfNeeded
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2654208
	ldr	x0, [x8, #2872]
	adrp	x8, #2633728
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1288]  // sel todayScheduledDate
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1a0358
	adrp	x8, #2650112
	ldr	x1, [x8, #1296]  // sel timeIntervalSinceDate:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.mi	L1a0358
	adrp	x8, #2650112
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1a0334
	adrp	x8, #2633728
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2629632
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2482176  // str "\u0442\u0430\u0439\u043c\u0435\u0440 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"
	add	x2, x2, #2080
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4882432
	cbz	w0, L1a0300
	ldr	d0, [x8, #1432]
	fsub	d0, d8, d0
	mov	x9, #4633641066610819072
	fmov	d1, x9
	fcmp	d0, d1
	b.mi	L1a0358
L1a0300:
	str	d8, [x8, #1432]
	adrp	x8, #2650112
	ldr	x1, [x8, #1168]  // sel dryRunTestMode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #1112]  // sel runScheduledPassIsManual:dryRun:completion:
	mov	x0, x20
	mov	w2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L1a0358
L1a0334:
	mov	w8, #1
	strb	w8, [x20, #33]
	adrp	x8, #2650112
	ldr	x1, [x8, #552]  // sel journal:
	str	x19, [sp]
	adrp	x2, #2482176  // str "\u0420\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435 (%@): \u043e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043a \u0441\u0435\u0442\u0438"
	add	x2, x2, #2112
	mov	x0, x20
	bl	imp_objc_msgSend
L1a0358:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1a0368:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 1a0384 CLDStreak -setupLifecycleAndNetworkMonitors v16@0:8
CLDStreak_setupLifecycleAndNetworkMonitors_1a0384:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	ldrb	w8, [x0, #34]
	cbnz	w8, L1a0604
	mov	x19, x0
	mov	w8, #1
	strb	w8, [x0, #34]
	adrp	x8, #4882432
	ldr	x8, [x8, #1440]
	cmn	x8, #1
	b.ne	L1a0628
L1a03cc:
	sub	x0, x29, #104
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x26, #2654208
	ldr	x0, [x26, #2616]
	adrp	x8, #2629632
	ldr	x20, [x8, #2888]  // sel defaultCenter
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2654208
	ldr	x0, [x8, #2984]
	adrp	x8, #2633728
	ldr	x21, [x8, #848]  // sel mainQueue
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2277376
	ldr	x8, [x8, #384]
	ldr	x25, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x27, #2277376
	ldr	x27, [x27, #768]
	str	x27, [sp, #80]
	nop
	ldr	d8, #786948
	str	d8, [sp, #88]
	adr	x8, #1212
	nop
	adrp	x28, #2342912
	add	x28, x28, #2912
	stp	x8, x28, [sp, #96]
	add	x8, sp, #80
	add	x19, x8, #32
	sub	x1, x29, #104
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x8, #2629632
	ldr	x22, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	add	x5, sp, #80
	mov	x0, x23
	mov	x1, x22
	mov	x2, x25
	mov	x3, #0
	mov	x4, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x26, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2654208
	ldr	x0, [x8, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2277376
	ldr	x8, [x8, #192]
	ldr	x26, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x27, [sp, #40]
	str	d8, [sp, #48]
	adr	x8, #1152
	nop
	stp	x8, x28, [sp, #56]
	add	x8, sp, #40
	add	x23, x8, #32
	sub	x1, x29, #104
	mov	x0, x23
	bl	imp_objc_copyWeak
	add	x5, sp, #40
	mov	x0, x24
	mov	x1, x22
	mov	x2, x26
	mov	x3, #0
	mov	x4, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2654208
	ldr	x0, [x8, #2616]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2654208
	ldr	x0, [x8, #2984]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2277376
	ldr	x8, [x8, #272]
	ldr	x25, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x27, [sp]
	str	d8, [sp, #8]
	adr	x8, #1128
	nop
	stp	x8, x28, [sp, #16]
	mov	x8, sp
	add	x21, x8, #32
	sub	x1, x29, #104
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x5, sp
	mov	x0, x20
	mov	x1, x22
	mov	x2, x25
	mov	x3, #0
	mov	x4, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_destroyWeak
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
L1a0604:
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	ret
L1a0628:
	adrp	x0, #4882432
	add	x0, x0, #1440
	adrp	x1, #2359296
	add	x1, x1, #2944
	bl	imp_dispatch_once
	b	L1a03cc
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L1a065c
	b	L1a0658
	b	L1a0668
L1a0658:
	mov	x20, x0
L1a065c:
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	L1a066c
L1a0668:
	mov	x20, x0
L1a066c:
	mov	x0, x19
	bl	imp_objc_destroyWeak
	b	L1a067c
	mov	x20, x0
L1a067c:
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1a0ae0 CLDStreak -activeExecutionMode q16@0:8
CLDStreak_activeExecutionMode_1a0ae0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2633728
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2473984  // str "streak.server.endpoint"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2629632
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1a0b50
	adrp	x8, #2650112
	ldr	x1, [x8, #1336]  // sel serverSyncState
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1a0b50
	mov	w23, #2
	b	L1a0c9c
L1a0b50:
	adrp	x8, #2654208
	ldr	x0, [x8, #2624]
	adrp	x8, #2629632
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2633728
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2633728
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2482176  // str "UIBackgroundModes"
	add	x2, x2, #2368
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2482176  // str "BGTaskSchedulerPermittedIdentifiers"
	add	x2, x2, #2400
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x26, #2654208
	ldr	x0, [x26, #2592]
	adrp	x8, #2629632
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2629632
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1a0c80
	adrp	x8, #2629632
	ldr	x25, [x8, #3928]  // sel containsObject:
	adrp	x2, #2482176  // str "fetch"
	add	x2, x2, #2432
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a0c44
	adrp	x2, #2482176  // str "processing"
	add	x2, x2, #2464
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	w0, L1a0c80
L1a0c44:
	ldr	x0, [x26, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1a0c80
	adrp	x8, #2629632
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	x0, L1a0c80
	mov	w23, #1
	b	L1a0c84
L1a0c80:
	mov	x23, #0
L1a0c84:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1a0c9c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 1a0cc0 CLDStreak -serverSyncState q16@0:8
CLDStreak_serverSyncState_1a0cc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2633728
	ldr	x21, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2473984  // str "streak.server.endpoint"
	add	x2, x2, #480
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2629632
	ldr	x22, [x8, #2944]  // sel length
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1a0d64
	ldr	x0, [x20, #8]
	adrp	x2, #2473984  // str "streak.server.pendingHash"
	add	x2, x2, #544
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1a0d6c
	adrp	x8, #2650112
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L1a0d74
	mov	w20, #2
	b	L1a0d90
L1a0d64:
	mov	x20, #0
	b	L1a0d90
L1a0d6c:
	mov	x0, x21
	bl	imp_objc_release
L1a0d74:
	ldr	x0, [x20, #8]
	adrp	x8, #2629632
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2473984  // str "streak.server.syncState"
	add	x2, x2, #512
	bl	imp_objc_msgSend
	mov	x20, x0
L1a0d90:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1a0dac CLDStreak -serverTechnicalStatusExplanation @16@0:8
CLDStreak_serverTechnicalStatusExplanation_1a0dac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2633728
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2473984  // str "streak.server.endpoint"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2629632
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1a0e38
	adrp	x8, #2650112
	ldr	x1, [x8, #1336]  // sel serverSyncState
	mov	x0, x20
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x8, #3
	b.hi	L1a0e44
	adrp	x20, #2482176  // str "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438, \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0438 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0438\u0440\u043e\u0432\u0430\u043d\u044b \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."
	add	x20, x20, #2528
	adrp	x9, #1462272
	add	x9, x9, #3202
	adr	x10, #16
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
	adrp	x20, #2482176  // str "\u0412\u043d\u0438\u043c\u0430\u043d\u0438\u0435: \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u0441\u0434\u0435\u043b\u0430\u043d\u044b \u0431\u0435\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0438 \u0435\u0449\u0451 \u041d\u0415 \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u044b \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c. \u0421\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f \u0432\u044b\u043f\u043e\u043b\u043d\u0438\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u043f\u0440\u0438 \u043f\u043e\u044f\u0432\u043b\u0435\u043d\u0438\u0438 \u0441\u0435\u0442\u0438."
	add	x20, x20, #2560
	b	L1a0e64
L1a0e38:
	adrp	x20, #2482176  // str "\u0412 \u0442\u0435\u043a\u0443\u0449\u0435\u043c \u043f\u0440\u043e\u0435\u043a\u0442\u0435 SkyTok \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442 \u0432\u043d\u0435\u0448\u043d\u0438\u0439 backend-\u0441\u0435\u0440\u0432\u0435\u0440. \u041a\u0440\u043e\u043c\u0435 \u0442\u043e\u0433\u043e, \u043b\u0438\u0447\u043d\u044b\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f TikTok (TIMO / Frontier) \u0442\u0440\u0435\u0431\u0443\u044e\u0442 \u0431\u0438\u043d\u0430\u0440\u043d\u043e\u0439 Protobuf-\u0441\u0435\u0440\u0438\u0430\u043b\u0438\u0437\u0430\u0446\u0438\u0438 \u0438 \u043a\u0440\u0438\u043f"
	add	x20, x20, #2496
	b	L1a0e64
L1a0e44:
	adrp	x20, #2482176  // str "\u0421\u0435\u0440\u0432\u0435\u0440\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u043e\u0442\u043a\u043b\u044e\u0447\u0451\u043d."
	add	x20, x20, #2656
	b	L1a0e64
	adrp	x20, #2482176  // str "\u0421\u0435\u0441\u0441\u0438\u044f \u0430\u0432\u0442\u043e\u0440\u0438\u0437\u0430\u0446\u0438\u0438 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u0438\u0441\u0442\u0435\u043a\u043b\u0430 \u2014 \u0442\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u0430\u044f \u0430\u0432\u0442\u043e\u0440\u0438\u0437\u0430\u0446\u0438\u044f."
	add	x20, x20, #2592
	b	L1a0e64
	adrp	x20, #2482176  // str "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2014 \u0434\u0435\u0439\u0441\u0442\u0432\u0443\u0435\u0442 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f."
	add	x20, x20, #2624
L1a0e64:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1a0e7c CLDStreak -configureServerEndpoint:authToken: v32@0:8@16@24
CLDStreak_configureServerEndpoint_authToken__1a0e7c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x1, [x8, #528]  // sel currentAccountUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #8]
	adrp	x8, #2633728
	ldr	x20, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2473984  // str "streak.server.endpoint"
	add	x2, x2, #480
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	adrp	x8, #2629632
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2473984  // str "streak.server.syncState"
	add	x3, x3, #512
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2629632
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1a0fd8
	adrp	x22, #2654208
	ldr	x0, [x22, #2904]
	bl	imp_objc_alloc
	adrp	x8, #2637824
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #2387968  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x0, L1a0f3c
	mov	x0, x23
	bl	imp_objc_retain
	b	L1a0f54
L1a0f3c:
	ldr	x0, [x22, #2904]
	adrp	x8, #2633728
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a0f54:
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2654208
	ldr	x0, [x8, #2632]
	adrp	x8, #2633728
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp]
	adrp	x2, #2490368  // str "streak.auth.token.%@"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, #0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1a0fb8
	adrp	x8, #2629632
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x22
	mov	x2, #0
	mov	x3, x23
	bl	imp_objc_msgSend
	b	L1a0fc8
L1a0fb8:
	mov	x0, x22
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
L1a0fc8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1a0fd8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 1a0ffc CLDStreak -markSettingsModifiedForServerSync v16@0:8
CLDStreak_markSettingsModifiedForServerSync_1a0ffc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #8]
	adrp	x8, #2629632
	ldr	x1, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2469888  // str "streak.server.endpoint"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1a10e8
	adrp	x8, #2650112
	ldr	x0, [x8, #3024]
	adrp	x8, #2629632
	ldr	x1, [x8, #1000]  // sel UUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2629632
	ldr	x1, [x8, #1008]  // sel UUIDString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2469888  // str "streak.server.pendingHash"
	add	x3, x3, #544
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2469888  // str "streak.server.syncState"
	add	x3, x3, #512
	mov	w2, #2
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1a10e0
	adrp	x8, #2646016
	ldr	x1, [x8, #1328]  // sel syncSettingsWithServerIfPossible
	mov	x0, x19
	bl	imp_objc_msgSend
L1a10e0:
	mov	x0, x21
	bl	imp_objc_release
L1a10e8:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1a10fc CLDStreak -syncSettingsWithServerIfPossible v16@0:8
CLDStreak_syncSettingsWithServerIfPossible_1a10fc:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x22, x0
	adrp	x8, #2273280
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x0, [x0, #8]
	adrp	x8, #2629632
	ldr	x23, [x8, #1040]  // sel stringForKey:
	adrp	x2, #2469888  // str "streak.server.endpoint"
	add	x2, x2, #480
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x22, #8]
	adrp	x2, #2469888  // str "streak.server.pendingHash"
	add	x2, x2, #544
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x24, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a1838
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a1838
	adrp	x8, #2646016
	ldr	x1, [x8, #1120]  // sel isNetworkReachable
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1a1838
	adrp	x8, #2646016
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x21, #2650112
	adrp	x27, #2629632
	cbz	x0, L1a1218
	adrp	x25, #2650112
	ldr	x0, [x25, #2904]
	bl	imp_objc_alloc
	adrp	x8, #2633728
	ldr	x1, [x8, #272]  // sel initWithSuiteName:
	adrp	x2, #2383872  // str "com.claudetok.ios.settings"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x26, x0
	cbz	x0, L1a1220
	mov	x0, x26
	bl	imp_objc_retain
	b	L1a1238
L1a1218:
	mov	x23, #0
	b	L1a1294
L1a1220:
	ldr	x0, [x25, #2904]
	adrp	x8, #2629632
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a1238:
	mov	x25, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x21, #2632]
	ldr	x1, [x27, #352]
	str	x28, [sp]
	adrp	x2, #2486272  // str "streak.auth.token.%@"
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1a1294:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L1a17e4
	adrp	x8, #2650112
	ldr	x0, [x8, #2792]
	adrp	x8, #2625536
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1a1804
	adrp	x8, #2650112
	ldr	x0, [x8, #2952]
	adrp	x8, #2633728
	ldr	x1, [x8, #336]  // sel requestWithURL:cachePolicy:timeoutInterval:
	fmov	d0, #10.00000000
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2629632
	ldr	x1, [x8, #768]  // sel setHTTPMethod:
	adrp	x2, #2371584  // str "POST"
	add	x2, x2, #2144
	mov	x25, x0
	bl	imp_objc_msgSend
	adrp	x8, #2629632
	str	x23, [sp, #80]
	ldr	x23, [x8, #784]
	adrp	x2, #2371584  // str "application/json"
	add	x2, x2, #2176
	adrp	x3, #2371584  // str "Content-Type"
	add	x3, x3, #2208
	mov	x0, x25
	str	x25, [sp, #64]
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2632]
	ldr	x1, [x27, #352]
	ldr	x8, [sp, #80]
	str	x8, [sp]
	adrp	x2, #2478080  // str "Bearer %@"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x24, [sp, #72]
	mov	x24, x0
	adrp	x3, #2449408  // str "Authorization"
	add	x3, x3, #1088
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2473984  // str "accountUID"
	add	x8, x8, #3040
	stur	x28, [x29, #-192]
	adrp	x9, #2478080  // str "enabled"
	add	x9, x9, #2720
	stp	x8, x9, [sp, #144]
	adrp	x21, #2650112
	ldr	x23, [x21, #2576]
	adrp	x8, #2629632
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	stur	x0, [x29, #-184]
	adrp	x8, #2478080  // str "hour"
	add	x8, x8, #2752
	str	x8, [sp, #160]
	ldr	x23, [x21, #2576]
	adrp	x8, #2633728
	ldr	x1, [x8, #2600]  // sel scheduledHour
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2629632
	str	x28, [sp, #88]
	ldr	x28, [x8, #928]
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	stur	x0, [x29, #-176]
	adrp	x8, #2478080  // str "minute"
	add	x8, x8, #2784
	str	x8, [sp, #168]
	ldr	x23, [x21, #2576]
	adrp	x8, #2633728
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	adrp	x8, #2478080  // str "timeZone"
	add	x8, x8, #2816
	stur	x0, [x29, #-168]
	str	x8, [sp, #176]
	adrp	x8, #2654208
	ldr	x0, [x8, #224]
	adrp	x8, #2646016
	ldr	x1, [x8, #544]  // sel localTimeZone
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x8, #2629632
	ldr	x1, [x8, #192]  // sel name
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	stur	x0, [x29, #-160]
	adrp	x8, #2478080  // str "recipientMode"
	add	x8, x8, #2848
	str	x8, [sp, #184]
	ldr	x23, [x21, #2576]
	adrp	x8, #2646016
	ldr	x1, [x8, #640]  // sel recipientMode
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	stur	x0, [x29, #-152]
	adrp	x8, #2478080  // str "excludedUIDs"
	add	x8, x8, #2880
	str	x8, [sp, #192]
	adrp	x8, #2646016
	ldr	x1, [x8, #592]  // sel excludedUIDSetForAccount:
	mov	x0, x22
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	adrp	x8, #2629632
	ldr	x23, [x8, #3800]  // sel allObjects
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-144]
	adrp	x8, #2478080  // str "selectedUIDs"
	add	x8, x8, #2912
	str	x8, [sp, #200]
	adrp	x8, #2646016
	ldr	x1, [x8, #608]  // sel selectedUIDSetForAccount:
	mov	x0, x22
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-136]
	adrp	x8, #2478080  // str "contentType"
	add	x8, x8, #2944
	str	x8, [sp, #208]
	ldr	x24, [x21, #2576]
	adrp	x8, #2625536
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-128]
	adrp	x8, #2469888  // str "stickerID"
	add	x8, x8, #1504
	str	x8, [sp, #216]
	adrp	x8, #2625536
	ldr	x1, [x8, #3504]  // sel selectedStickerID
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2367488  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	stur	x8, [x29, #-120]
	adrp	x8, #2478080  // str "customText"
	add	x8, x8, #2976
	str	x8, [sp, #224]
	adrp	x8, #2625536
	ldr	x1, [x8, #3544]  // sel customText
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2367488  // str "\ud83d\udd25"
	add	x8, x8, #3584
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2478080  // str "syncHash"
	add	x9, x9, #3008
	str	x9, [sp, #232]
	stp	x8, x20, [x29, #-112]
	adrp	x8, #2650112
	ldr	x0, [x8, #2584]
	adrp	x8, #2625536
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #192
	add	x3, sp, #144
	mov	w4, #12
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	ldr	x24, [sp, #72]
	bl	imp_objc_release
	mov	x0, x23
	ldr	x23, [sp, #80]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	adrp	x8, #2650112
	ldr	x0, [x8, #2960]
	adrp	x8, #2629632
	ldr	x1, [x8, #792]  // sel dataWithJSONObject:options:error:
	mov	x2, x28
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2629632
	ldr	x1, [x8, #800]  // sel setHTTPBody:
	ldr	x25, [sp, #64]
	mov	x0, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2650112
	ldr	x0, [x8, #2800]
	adrp	x8, #2625536
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2273280
	ldr	x8, [x8, #768]
	str	x8, [sp, #96]
	nop
	ldr	d0, #782056
	adr	x8, #296
	nop
	str	d0, [sp, #104]
	adrp	x9, #2347008
	add	x9, x9, #2680
	stp	x8, x9, [sp, #112]
	str	x22, [sp, #128]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #136]
	adrp	x8, #2629632
	ldr	x1, [x8, #816]  // sel dataTaskWithRequest:completionHandler:
	add	x3, sp, #96
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x28
	ldr	x28, [sp, #88]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	L1a1820
L1a17e4:
	ldr	x0, [x22, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2469888  // str "streak.server.syncState"
	add	x3, x3, #512
	mov	w2, #3
	bl	imp_objc_msgSend
	b	L1a1828
L1a1804:
	ldr	x0, [x22, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2469888  // str "streak.server.syncState"
	add	x3, x3, #512
	mov	w2, #4
	bl	imp_objc_msgSend
L1a1820:
	mov	x0, x24
	bl	imp_objc_release
L1a1828:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1a1838:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2273280
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a1880
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	ret
L1a1880:
	bl	imp___stack_chk_fail

// @function 1a1ac4 CLDStreak -runSelfTestVerificationScenarios @16@0:8
CLDStreak_runSelfTestVerificationScenarios_1a1ac4:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x0, [x8, #2784]
	adrp	x8, #2625536
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2273280
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #781116
	str	d0, [sp, #16]
	adr	x8, #480
	nop
	adrp	x9, #2355200
	add	x9, x9, #3024
	stp	x8, x9, [sp, #24]
	bl	imp_objc_retain
	mov	x20, x0
	str	x0, [sp, #40]
	adrp	x1, #2478080  // str "1. \u041e\u0431\u0430 \u0435\u0449\u0451 \u043d\u0435 \u043f\u0438\u0441\u0430\u043b\u0438 \u0437\u0430 \u0442\u0435\u043a\u0443\u0449\u0438\u0439 \u0434\u0435\u043d\u044c \u0441\u0435\u0440\u0438\u0438"
	add	x1, x1, #3168
	adrp	x3, #2478080  // str "activeStartTime <= now < endAtTime, selfTimestamp < activeStartTime, peerTimestamp < activeStartTime \u2192 \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435\u00bb, \u0441\u0442\u0430\u0432\u0438\u0442\u0441\u044f \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u044c \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438"
	add	x3, x3, #3200
	add	x0, sp, #8
	mov	w2, #1
	bl	sub_1a1cec
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "2. \u041d\u0430\u043f\u0438\u0441\u0430\u043b \u0442\u043e\u043b\u044c\u043a\u043e \u044f (\u043e\u0433\u043e\u043d\u0451\u043a \u043e\u0441\u0442\u0430\u0451\u0442\u0441\u044f \u0441\u0435\u0440\u044b\u043c)"
	add	x1, x1, #3232
	adrp	x3, #2478080  // str "selfTimestamp >= activeStartTime (\u0438\u043b\u0438 \u043d\u0430\u0439\u0434\u0435\u043d\u043e \u0438\u0441\u0445\u043e\u0434\u044f\u0449\u0435\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0432 \u0434\u0438\u0430\u043b\u043e\u0433\u0435), peerTimestamp < activeStartTime \u2192 \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0443\u0436\u0435 \u043f\u0438\u0441\u0430\u043b \u00b7 \u041e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u043e\u0442\u0432\u0435\u0442\u00bb, \u043f\u043e"
	add	x3, x3, #3264
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "3. \u041d\u0430\u043f\u0438\u0441\u0430\u043b \u0442\u043e\u043b\u044c\u043a\u043e \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a"
	add	x1, x1, #3296
	adrp	x3, #2478080  // str "peerTimestamp >= activeStartTime, selfTimestamp < activeStartTime \u2192 \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 (\u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a \u0443\u0436\u0435 \u043d\u0430\u043f\u0438\u0441\u0430\u043b)\u00bb, \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442\u0441\u044f \u0440\u043e\u0432\u043d\u043e \u043e\u0434\u043d\u043e \u043e\u0442\u0432\u0435\u0442\u043d\u043e\u0435 \u0441\u043e\u043e\u0431"
	add	x3, x3, #3328
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "4. \u041e\u0433\u043e\u043d\u0451\u043a \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0435\u043d \u0437\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f"
	add	x1, x1, #3360
	adrp	x3, #2478080  // str "isActive == YES && isGrey == NO (\u0438\u043b\u0438 \u043e\u0431\u0435 \u0441\u0442\u043e\u0440\u043e\u043d\u044b \u043d\u0430\u043f\u0438\u0441\u0430\u043b\u0438 / now < activeStartTime) \u2192 \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u041e\u0433\u043e\u043d\u0451\u043a \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0435\u043d\u00bb, \u043f\u0440\u043e\u043f\u0443\u0441\u043a."
	add	x3, x3, #3392
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "5. \u041f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c \u043d\u0430\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u0432 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f\u0445"
	add	x1, x1, #3424
	adrp	x3, #2478080  // str "isExcludedUID == YES \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u0441 \u0432\u044b\u0441\u0448\u0438\u043c \u043f\u0440\u0438\u043e\u0440\u0438\u0442\u0435\u0442\u043e\u043c \u043f\u0440\u0438 \u0444\u0438\u043b\u044c\u0442\u0440\u0430\u0446\u0438\u0438 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u043e \u043f\u0435\u0440\u0435\u0434 \u0441\u0430\u043c\u043e\u0439 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 \u2192 \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u0418\u0441\u043a\u043b\u044e\u0447\u0451\u043d\u00bb, \u043f\u0440\u043e\u043f\u0443\u0441\u043a."
	add	x3, x3, #3456
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "6. \u0421\u0435\u0440\u0438\u044f \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c (days == 0 \u0438\u043b\u0438 now >= endAtTime)"
	add	x1, x1, #3488
	adrp	x3, #2478080  // str "\u0421\u0442\u0430\u0442\u0443\u0441 \u00ab\u0421\u0435\u0440\u0438\u044f \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c\u00bb, \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043d\u0435 \u0432\u044b\u043f\u043e\u043b\u043d\u044f\u0435\u0442\u0441\u044f, \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442\u0441\u044f."
	add	x3, x3, #3520
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "7. \u041e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043a \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0443 \u0432 \u043c\u043e\u043c\u0435\u043d\u0442 \u0437\u0430\u043f\u0443\u0441\u043a\u0430"
	add	x1, x1, #3552
	adrp	x3, #2478080  // str "SCNetworkReachability \u0444\u0438\u043a\u0441\u0438\u0440\u0443\u0435\u0442 \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0438\u0435 \u0441\u0435\u0442\u0438, \u0432\u044b\u0441\u0442\u0430\u0432\u043b\u044f\u0435\u0442 \u0444\u043b\u0430\u0433 \u043e\u0436\u0438\u0434\u0430\u043d\u0438\u044f \u0438 \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443 \u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0443 \u043f\u043e\u0441\u043b\u0435 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f."
	add	x3, x3, #3584
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "8. \u0418\u0441\u0442\u0435\u043a\u043b\u0430 \u0430\u0432\u0442\u043e\u0440\u0438\u0437\u0430\u0446\u0438\u044f / \u0441\u043c\u0435\u043d\u0430 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430"
	add	x1, x1, #3616
	adrp	x3, #2478080  // str "\u041f\u0440\u0438 \u0441\u043c\u0435\u043d\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 _queueGeneration \u0438\u043d\u043a\u0440\u0435\u043c\u0435\u043d\u0442\u0438\u0440\u0443\u0435\u0442\u0441\u044f, \u043e\u0447\u0435\u0440\u0435\u0434\u044c \u0441\u0442\u0430\u0440\u043e\u0433\u043e \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u043c\u0433\u043d\u043e\u0432\u0435\u043d\u043d\u043e \u043e\u0447\u0438\u0449\u0430\u0435\u0442\u0441\u044f; \u043f\u0440\u0438 HTTP 401/403 \u0441\u0435\u0440\u0432\u0435\u0440\u043d\u044b\u0439 \u0441\u0442\u0430\u0442\u0443\u0441 \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u0438\u0442 \u0432 AuthExpired."
	add	x3, x3, #3648
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "9. \u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u043f\u043e\u0441\u043b\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430 \u0432\u0440\u0435\u043c\u0435\u043d\u0438"
	add	x1, x1, #3680
	adrp	x3, #2478080  // str "\u041f\u0435\u0440\u0441\u0438\u0441\u0442\u0435\u043d\u0442\u043d\u044b\u0439 ledger (accountUID + conversationID + streakWindowKey) \u043f\u0440\u0435\u0434\u043e\u0442\u0432\u0440\u0430\u0449\u0430\u0435\u0442 \u0434\u0443\u0431\u043b\u0438 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430, \u0430 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u043d\u044b\u0439 \u0437\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f \u0437\u0430\u043f\u0443\u0441\u043a \u0434\u043e\u0441\u044b\u043b\u0430\u0435\u0442\u0441\u044f \u043f\u0440\u0438 \u043e\u0442\u043a\u0440\u044b"
	add	x3, x3, #3712
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "10. \u0417\u0430\u0449\u0438\u0442\u0430 \u043e\u0442 \u0433\u043e\u043d\u043e\u043a \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0432 \u0442\u043e\u0442 \u0436\u0435 \u0434\u0435\u043d\u044c \u0441\u0435\u0440\u0438\u0438"
	add	x1, x1, #3744
	adrp	x3, #2478080  // str "\u0410\u0442\u043e\u043c\u0430\u0440\u043d\u0430\u044f \u0437\u0430\u043f\u0438\u0441\u044c \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u044f InFlight \u0441 clientMessageID \u0434\u043e \u0432\u044b\u0437\u043e\u0432\u0430 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u043b\u0435\u0440\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u0438\u0441\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0434\u0443\u0431\u043b\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f."
	add	x3, x3, #3776
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	ldr	x8, [sp, #24]
	adrp	x1, #2478080  // str "11. \u0422\u0430\u0439\u043c-\u0430\u0443\u0442 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 \u0441 \u043d\u0435\u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0451\u043d\u043d\u044b\u043c \u0440\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442\u043e\u043c"
	add	x1, x1, #3808
	adrp	x3, #2478080  // str "\u041f\u0435\u0440\u0435\u0445\u043e\u0434 \u0432 \u0441\u0442\u0430\u0442\u0443\u0441 UncertainTimeout: \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u0438\u0441\u0442\u043e\u0440\u0438\u044f \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439 \u0434\u0438\u0430\u043b\u043e\u0433\u0430; \u043f\u0440\u0438 \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0438\u0438 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0438\u044f \u0441\u043b\u0435\u043f\u043e\u0439 \u043f\u043e\u0432\u0442\u043e\u0440 \u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0435\u0442\u0441\u044f \u0432\u043e \u0438\u0437\u0431\u0435\u0436\u0430\u043d\u0438\u0435 \u0434\u0443\u0431\u043b\u044f."
	add	x3, x3, #3840
	add	x0, sp, #8
	mov	w2, #1
	blr	x8
	adrp	x8, #2625536
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #552]  // sel journal:
	str	x0, [sp]
	adrp	x2, #2478080  // str "\u0412\u044b\u043f\u043e\u043b\u043d\u0435\u043d\u0430 \u0441\u0430\u043c\u043e\u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 11 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0435\u0432 \u0431\u0435\u0437 \u0440\u0430\u0441\u0441\u044b\u043b\u043a\u0438 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u0430\u043c: %lu/11 \u0443\u0441\u043f\u0435\u0448\u043d\u043e"
	add	x2, x2, #3872
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	add	x0, sp, #8
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1a1e08 CLDStreak -startAutoRenew v16@0:8
CLDStreak_startAutoRenew_1a1e08:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #1344]  // sel setupLifecycleAndNetworkMonitors
	bl	imp_objc_msgSend
	adrp	x8, #2629632
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4882432
	strb	w0, [x8, #1112]
	cbz	w0, L1a1e70
	adrp	x8, #2646016
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #568]  // sel evaluateScheduleTriggerWithReason:
	adrp	x2, #2478080  // str "\u0437\u0430\u043f\u0443\u0441\u043a \u043c\u043e\u0434\u0443\u043b\u044f \u0410\u0432\u0442\u043e \u043e\u0433\u043e\u043d\u0451\u043a"
	add	x2, x2, #3904
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L1a1e70:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1a1e7c CLDStreak -runAutoRenewNow v16@0:8
CLDStreak_runAutoRenewNow_1a1e7c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #1168]  // sel dryRunTestMode
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2646016
	ldr	x1, [x8, #1112]  // sel runScheduledPassIsManual:dryRun:completion:
	mov	x0, x19
	mov	w2, #1
	mov	x4, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1a1ebc CLDStreak -settingsChanged v16@0:8
CLDStreak_settingsChanged_1a1ebc:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2650112
	ldr	x0, [x8, #2968]
	adrp	x8, #2629632
	ldr	x1, [x8, #824]  // sel isMainThread
	bl	imp_objc_msgSend
	tbz	w0, #0, L1a1f28
	adrp	x8, #2629632
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	tbz	w0, #0, L1a1f6c
	adrp	x8, #2646016
	ldr	x1, [x8, #1344]  // sel setupLifecycleAndNetworkMonitors
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #560]  // sel rearmScheduleTimer
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L1a1ff0
L1a1f28:
	adrp	x8, #2273280
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #780040
	adr	x8, #208
	nop
	str	d0, [sp, #16]
	adrp	x9, #2273280
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x0, #2273280
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	b	L1a1ff8
L1a1f6c:
	ldr	x8, [x19, #48]
	add	x8, x8, #1
	str	x8, [x19, #48]
	ldr	x0, [x19, #80]
	adrp	x8, #2625536
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1a1fd8
	ldr	x0, [x19, #80]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2646016
	ldr	x1, [x8, #552]  // sel journal:
	str	x0, [sp]
	adrp	x2, #2478080  // str "\u0424\u0443\u043d\u043a\u0446\u0438\u044f \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u2014 \u043e\u0442\u043c\u0435\u043d\u0430 \u043e\u0447\u0435\u0440\u0435\u0434\u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 (%lu \u0448\u0442.)"
	add	x2, x2, #3936
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x19, #80]
	adrp	x8, #2629632
	ldr	x21, [x8, #376]  // sel removeAllObjects
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x19, #88]
	mov	x1, x21
	bl	imp_objc_msgSend
L1a1fd8:
	ldr	x0, [x19, #24]
	cbz	x0, L1a1ff0
	bl	imp_dispatch_source_cancel
	ldr	x0, [x19, #24]
	str	xzr, [x19, #24]
	bl	imp_objc_release
L1a1ff0:
	adrp	x8, #4882432
	strb	w20, [x8, #1112]
L1a1ff8:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1a201c CLDStreak -handleInboxDidFetchChatList v16@0:8
CLDStreak_handleInboxDidFetchChatList_1a201c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #1392]  // sel isEnabled
	bl	imp_objc_msgSend
	cbz	w0, L1a2080
	adrp	x8, #2269184
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #779760
	adr	x8, #60
	nop
	str	d0, [sp, #16]
	adrp	x9, #2269184
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x0, #2269184
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
L1a2080:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1a20a8 CLDStreak -noticeSeenForPeer:info:source: v40@0:8@16@24@32
CLDStreak_noticeSeenForPeer_info_source__1a20a8:
	sub	sp, sp, #448
	stp	x28, x27, [sp, #352]
	stp	x26, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	stp	x29, x30, [sp, #432]
	add	x29, sp, #432
	mov	x21, x4
	mov	x20, x3
	str	x0, [sp, #40]
	adrp	x8, #2269184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x1, #2367488  // str "uid"
	add	x1, x1, #2048
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1a2134
	mov	x0, x21
	bl	imp_objc_retain
	b	L1a214c
L1a2134:
	adrp	x1, #2371584  // str "userID"
	add	x1, x1, #1760
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a214c:
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #2469888  // str "alias"
	add	x1, x1, #160
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1a2188
	mov	x0, x21
	bl	imp_objc_retain
	mov	x26, x0
	b	L1a21f4
L1a2188:
	adrp	x1, #2461696  // str "displayName"
	add	x1, x1, #2272
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1a21b8
	mov	x0, x22
	bl	imp_objc_retain
	mov	x26, x0
	b	L1a21ec
L1a21b8:
	adrp	x1, #2396160  // str "nickname"
	add	x1, x1, #3136
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	csel	x0, x25, x0, eq
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
L1a21ec:
	mov	x0, x22
	bl	imp_objc_release
L1a21f4:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #2441216  // str "uniqueID"
	add	x1, x1, #4032
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1a2228
	mov	x0, x21
	bl	imp_objc_retain
	b	L1a2240
L1a2228:
	adrp	x1, #2469888  // str "shortID"
	add	x1, x1, #192
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a2240:
	stp	x0, x26, [sp, #16]
	str	x25, [sp, #32]
	stp	x23, x20, [sp, #48]
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	adrp	x8, #2428928  // str "avatarThumb"
	add	x8, x8, #1984
	stp	q0, q0, [sp, #112]
	adrp	x9, #2465792  // str "avatarURL"
	add	x9, x9, #3904
	adrp	x10, #2428928  // str "avatarMedium"
	add	x10, x10, #2016
	stp	x8, x9, [sp, #184]
	str	x10, [sp, #200]
	adrp	x8, #2646016
	ldr	x0, [x8, #2592]
	adrp	x8, #2621440
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #184
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #208
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, #0
	cbz	x0, L1a23b4
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x8, #2625536
	adrp	x9, #2621440
L1a22dc:
	mov	x20, #0
	ldr	x22, [x8, #1664]
	ldr	x27, [x9, #2944]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L1a22f0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1a2308
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1a2308:
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_18e45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x24, x26
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x26
	cbnz	x0, L1a23ac
L1a2360:
	add	x20, x20, #1
	cmp	x21, x20
	b.ne	L1a22f0
	b	L1a2384
	cmp	w1, #1
	b.ne	L1a2558
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1a2360
L1a2384:
	add	x2, sp, #112
	add	x3, sp, #208
	mov	x0, x28
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2625536
	adrp	x9, #2621440
	cbnz	x0, L1a22dc
	b	L1a23bc
L1a23ac:
	mov	x24, x26
	b	L1a23bc
L1a23b4:
	adrp	x8, #2621440
	ldr	x27, [x8, #2944]  // sel length
L1a23bc:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x1, #2416640  // str "days"
	add	x1, x1, #800
	ldr	x20, [sp, #56]
	mov	x0, x20
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #2461696  // str "conversationID"
	add	x1, x1, #2016
	mov	x0, x20
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x25, [sp, #32]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x22, #1
	b.lt	L1a246c
	cbz	x0, L1a246c
	adrp	x8, #2641920
	ldr	x1, [x8, #960]  // sel rememberUID:name:days:cid:avatar:username:
	ldr	x23, [sp, #40]
	mov	x0, x23
	mov	x2, x25
	ldp	x27, x26, [sp, #16]
	mov	x3, x26
	mov	x4, x22
	mov	x5, x21
	mov	x6, x24
	mov	x7, x27
	bl	imp_objc_msgSend
	ldr	x22, [sp, #48]
	b	L1a2474
L1a246c:
	ldp	x23, x22, [sp, #40]
	ldp	x27, x26, [sp, #16]
L1a2474:
	adrp	x8, #2625536
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L1a24dc
	adrp	x8, #2269184
	ldr	x8, [x8, #768]
	str	x8, [sp, #64]
	nop
	ldr	d0, #778664
	adr	x8, #196
	nop
	str	d0, [sp, #72]
	adrp	x9, #2269184
	add	x9, x9, #2944
	stp	x8, x9, [sp, #80]
	str	x23, [sp, #96]
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x0, #2269184
	ldr	x0, [x0, #808]
	add	x1, sp, #64
	bl	imp_dispatch_async
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L1a24dc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2269184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a2554
	ldp	x29, x30, [sp, #432]
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x26, x25, [sp, #368]
	ldp	x28, x27, [sp, #352]
	add	sp, sp, #448
	ret
L1a2554:
	bl	imp___stack_chk_fail
L1a2558:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1a25cc CLDStreak -probe: v24@0:8@16
CLDStreak_probe__1a25cc:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1a261c
	adrp	x8, #2641920
	ldr	x1, [x8, #552]  // sel journal:
	str	x19, [sp]
	adrp	x2, #2473984  // str "probe: %@"
	add	x2, x2, #4032
	mov	x0, x20
	bl	imp_objc_msgSend
L1a261c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 1a2630 CLDStreak -contacts @16@0:8
CLDStreak_contacts_1a2630:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x20, [x0, #8]
	adrp	x8, #2641920
	ldr	x1, [x8, #528]  // sel currentAccountUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2383872  // str "streak.contacts"
	add	x2, x2, #1312
	mov	x0, x19
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2637824
	ldr	x21, [x8, #1936]  // sel dictionaryForKey:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1a26e0
	mov	x0, x20
	b	L1a271c
L1a26e0:
	ldr	x0, [x19, #8]
	adrp	x2, #2383872  // str "streak.contacts"
	add	x2, x2, #1312
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1a2748
	mov	x0, x19
L1a271c:
	bl	imp_objc_retain
	mov	x20, x0
	mov	x19, x0
L1a2728:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
L1a2748:
	adrp	x8, #2646016
	ldr	x0, [x8, #2568]
	adrp	x8, #2621440
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2383872  // str "streak.contacts"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2646016
	ldr	x0, [x8, #2584]
	adrp	x8, #2621440
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2269184
	ldr	x8, [x8, #784]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x21, x8, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L1a2728

// @function 1a27e0 CLDStreak -noteConversationID:model: v32@0:8@16@24
CLDStreak_noteConversationID_model__1a27e0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2646016
	ldr	x0, [x8, #2632]
	adrp	x8, #2621440
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1a28e8
	adrp	x8, #2621440
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.lo	L1a28e8
	ldr	x0, [x21, #104]
	bl	imp_objc_retain
	mov	x22, x0
	bl	imp_objc_sync_enter
	cbz	x20, L1a2880
	ldr	x0, [x21, #112]
	adrp	x8, #2621440
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L1a2880:
	ldr	x0, [x21, #104]
	adrp	x8, #2621440
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1a28d8
	ldr	x0, [x21, #104]
	adrp	x8, #2621440
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #3000
	b.lo	L1a28c4
	ldr	x0, [x21, #104]
	adrp	x8, #2625536
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x2, #0
	bl	imp_objc_msgSend
L1a28c4:
	ldr	x0, [x21, #104]
	adrp	x8, #2621440
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
L1a28d8:
	mov	x0, x22
	bl	imp_objc_sync_exit
	mov	x0, x22
	bl	imp_objc_release
L1a28e8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_sync_exit
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1a291c CLDStreak -rememberUID:name:days:cid:avatar:username: v64@0:8@16@24q32@40@48@56
CLDStreak_rememberUID_name_days_cid_avatar_username__1a291c:
	sub	sp, sp, #272
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x21, x7
	mov	x22, x6
	mov	x23, x5
	mov	x26, x4
	mov	x20, x3
	mov	x24, x0
	adrp	x8, #2269184
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x8, #2621440
	ldr	x27, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1a2d94
	adrp	x8, #2641920
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x3, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #584]  // sel scopedKey:forAccount:
	adrp	x2, #2383872  // str "streak.contacts"
	add	x2, x2, #1312
	mov	x0, x24
	str	x3, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [x24, #8]
	adrp	x8, #2637824
	ldr	x1, [x8, #1936]  // sel dictionaryForKey:
	str	x2, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x22, x0
	str	x20, [sp, #16]
	cbz	x0, L1a2a40
	mov	x0, x22
	bl	imp_objc_retain
	b	L1a2a5c
L1a2a40:
	adrp	x8, #2646016
	ldr	x0, [x8, #2912]
	adrp	x8, #2625536
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a2a5c:
	mov	x28, x0
	mov	x20, x26
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2625536
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2646016
	ldr	x0, [x8, #2584]
	adrp	x8, #2621440
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1a2ae4
	mov	x0, x28
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	L1a2ae8
L1a2ae4:
	mov	x26, #0
L1a2ae8:
	str	x20, [sp, #8]
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1a2b14
	mov	x0, x25
	bl	imp_objc_retain
	mov	x20, x0
	b	L1a2b54
L1a2b14:
	adrp	x2, #2433024  // str "cid"
	add	x2, x2, #3840
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2363392  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
L1a2b54:
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x23, [sp, #40]
	cbz	x0, L1a2b78
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	b	L1a2bb8
L1a2b78:
	adrp	x2, #2433024  // str "avatar"
	add	x2, x2, #832
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2363392  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
L1a2bb8:
	ldr	x23, [sp, #56]
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x25, [sp, #48]
	str	x26, [sp]
	cbz	x0, L1a2be4
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	b	L1a2c24
L1a2be4:
	adrp	x2, #2416640  // str "username"
	add	x2, x2, #832
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2363392  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x0, x8, x0, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
L1a2c24:
	adrp	x8, #2375680  // str "name"
	add	x8, x8, #1792
	ldp	x2, x25, [sp, #8]
	cmp	x25, #0
	csel	x9, x19, x25, eq
	str	x9, [sp, #112]
	adrp	x9, #2416640  // str "days"
	add	x9, x9, #800
	stp	x8, x9, [sp, #64]
	adrp	x8, #2646016
	ldr	x0, [x8, #2576]
	adrp	x8, #2625536
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2433024  // str "cid"
	add	x8, x8, #3840
	stp	x0, x20, [sp, #120]
	mov	x26, x20
	adrp	x9, #2433024  // str "avatar"
	add	x9, x9, #832
	stp	x8, x9, [sp, #80]
	adrp	x8, #2416640  // str "username"
	add	x8, x8, #832
	stp	x21, x22, [sp, #136]
	adrp	x9, #2375680  // str "seen"
	add	x9, x9, #1824
	stp	x8, x9, [sp, #96]
	adrp	x8, #2646016
	ldr	x0, [x8, #2872]
	adrp	x8, #2625536
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #152]
	adrp	x8, #2646016
	ldr	x0, [x8, #2584]
	adrp	x8, #2621440
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #112
	add	x3, sp, #64
	mov	w4, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x28
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x24, #8]
	adrp	x8, #2621440
	ldr	x20, [x8, #2848]  // sel setObject:forKey:
	mov	x1, x20
	mov	x2, x28
	ldr	x23, [sp, #24]
	mov	x3, x23
	bl	imp_objc_msgSend
	ldr	x0, [x24, #8]
	adrp	x3, #2383872  // str "streak.contacts"
	add	x3, x3, #1312
	mov	x1, x20
	mov	x20, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x23, x25, [sp, #40]
L1a2d94:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2269184
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a2df4
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	add	sp, sp, #272
	ret
L1a2df4:
	bl	imp___stack_chk_fail

// @function 1a2df8 CLDStreak -knownUIDs @16@0:8
CLDStreak_knownUIDs_1a2df8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2641920
	ldr	x1, [x8, #864]  // sel contacts
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #1352]  // sel keysSortedByValueUsingComparator:
	adrp	x2, #2351104
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_autoreleaseReturnValue

// @function 1a2f0c CLDStreak -nameForUID: @24@0:8@16
CLDStreak_nameForUID__1a2f0c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x1, [x8, #864]  // sel contacts
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2625536
	ldr	x21, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2646016
	ldr	x0, [x8, #2584]
	adrp	x8, #2621440
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1a2fc0
	adrp	x2, #2375680  // str "name"
	add	x2, x2, #1792
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L1a2fc4
L1a2fc0:
	mov	x21, #0
L1a2fc4:
	adrp	x8, #2621440
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, x19, x21, eq
	bl	imp_objc_retainAutoreleaseReturnValue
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
	ret

// @function 1a3010 CLDStreak -cidForUID: @24@0:8@16
CLDStreak_cidForUID__1a3010:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #2637824
	ldr	x21, [x8, #864]  // sel contacts
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2621440
	ldr	x20, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2641920
	ldr	x0, [x8, #2584]
	adrp	x8, #2617344
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2617344
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1a30dc
	adrp	x2, #2428928  // str "cid"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1a30e0
L1a30dc:
	mov	x20, #0
L1a30e0:
	adrp	x8, #2641920
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1a3120
	adrp	x8, #2617344
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x20, eq
	b	L1a3124
L1a3120:
	mov	x0, #0
L1a3124:
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1a3150 CLDStreak -diagnosticReport @16@0:8
CLDStreak_diagnosticReport_1a3150:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1792
	mov	x26, x0
	adrp	x8, #2265088
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2641920
	ldr	x0, [x8, #2880]
	adrp	x8, #2621440
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x0, [x8, #2624]
	adrp	x8, #2617344
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2621440
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2363392  // str "CFBundleShortVersionString"
	add	x2, x2, #1120
	str	x21, [sp, #152]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #528]  // sel currentAccountUID
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2621440
	ldr	x1, [x8, #1392]  // sel isEnabled
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2637824
	ldr	x1, [x8, #640]  // sel recipientMode
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #3472]  // sel contentType
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #2600]  // sel scheduledHour
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #2616]  // sel scheduledMinute
	str	x26, [sp, #184]
	mov	x0, x26
	bl	imp_objc_msgSend
	adrp	x8, #2621440
	ldr	x26, [x8, #424]  // sel appendFormat:
	stp	x25, x0, [sp, #40]
	stp	x23, x24, [sp, #24]
	adrp	x2, #2469888  // str "== \u043e\u0433\u043e\u043d\u0451\u043a: \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430 ==\nTikTok %@ \u00b7 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 %@ \u00b7 \u0432\u043a\u043b=%d \u00b7 \u0440\u0435\u0436\u0438\u043c=%ld \u00b7 \u043a\u043e\u043d\u0442\u0435\u043d\u0442=%ld \u00b7 \u0432\u0440\u0435\u043c\u044f %02ld:%02ld\n"
	add	x2, x2, #4064
	stp	x21, x22, [sp, #8]
	str	x20, [sp]
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2265088
	ldr	x8, [x8, #768]
	str	x8, [sp, #840]
	nop
	ldr	d0, #775016
	str	d0, [sp, #848]
	adr	x8, #6112
	nop
	adrp	x9, #2347008
	add	x9, x9, #3136
	str	x8, [sp, #856]
	str	x9, [sp, #864]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #424]
	str	x0, [sp, #872]
	adrp	x8, #2473984  // str "+getStreakModelWithConversationID:scene:"
	add	x8, x8, #160
	adrp	x9, #2473984  // str "+getServerStreakModelWithConversationID:scene:"
	add	x9, x9, #192
	stp	x8, x9, [x29, #-112]
	adrp	x22, #2641920
	ldr	x0, [x22, #2592]
	adrp	x8, #2617344
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #112
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #2473984  // str "AWEStreakService"
	add	x1, x1, #128
	add	x0, sp, #840
	mov	x2, x19
	bl	sub_1a4ac0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #2473984  // str "+sharedInstance"
	add	x21, x21, #224
	adrp	x8, #2473984  // str "-getAllChatModels"
	add	x8, x8, #256
	stp	x21, x8, [x29, #-136]
	adrp	x8, #2473984  // str "-hasFetchedChatList"
	add	x8, x8, #288
	stur	x8, [x29, #-120]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #136
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #856]
	adrp	x19, #2437120  // str "AWEIMInboxDataManager"
	add	x19, x19, #288
	add	x0, sp, #840
	mov	x1, x19
	mov	x2, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2473984  // str "+conversationCache"
	add	x8, x8, #320
	stur	x8, [x29, #-144]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #144
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #856]
	adrp	x1, #2465792  // str "AWEIMCoreConversationUtil"
	add	x1, x1, #2496
	add	x0, sp, #840
	mov	x2, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2473984  // str "-sendMessage:conversation:"
	add	x8, x8, #384
	stp	x21, x8, [x29, #-160]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #160
	mov	x1, x23
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #856]
	adrp	x1, #2473984  // str "AWEIMSendMessageController"
	add	x1, x1, #352
	add	x0, sp, #840
	mov	x2, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2473984  // str "-initWithText:"
	add	x8, x8, #416
	stur	x8, [x29, #-168]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #168
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #856]
	adrp	x1, #2461696  // str "AWEIMTextMessageContent"
	add	x1, x1, #3552
	add	x0, sp, #840
	mov	x2, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2473984  // str "-setContent:"
	add	x8, x8, #448
	stur	x8, [x29, #-176]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #176
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #856]
	adrp	x1, #2461696  // str "AWEIMTextMessage"
	add	x1, x1, #3488
	add	x0, sp, #840
	mov	x2, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
	stur	x19, [x29, #-184]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #184
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2375680  // str "sharedInstance"
	add	x8, x8, #3616
	stur	x8, [x29, #-192]
	ldr	x0, [x22, #2592]
	sub	x2, x29, #192
	str	x23, [sp, #368]
	mov	x1, x23
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	sub_18c22c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2437120  // str "getAllChatModels"
	add	x0, x0, #320
	str	x26, [sp, #432]
	str	x21, [sp, #160]
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1a35c8
	adrp	x8, #2621440
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2437120  // str "getAllChatModels"
	add	x2, x2, #320
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L1a35ec
L1a35c8:
	adrp	x0, #2437120  // str "getAllChatModels"
	add	x0, x0, #320
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L1a35ec:
	adrp	x8, #2617344
	ldr	x25, [x8, #2928]  // sel class
	adrp	x19, #2367488  // str "nil"
	add	x19, x19, #1920
	cbz	x21, L1a3624
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w22, #1
	b	L1a3628
L1a3624:
	mov	w22, #0
L1a3628:
	adrp	x1, #2473984  // str "hasFetchedChatList"
	add	x1, x1, #512
	mov	x0, x21
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2641920
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2617344
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x23, #2617344
	cbz	w0, L1a3684
	ldr	x1, [x23, #3520]
	mov	x0, x24
	bl	imp_objc_msgSend
	b	L1a3688
L1a3684:
	mov	x0, #0
L1a3688:
	stp	x21, x0, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2473984  // str "inbox=%@ hasFetched=%@ \u0447\u0430\u0442\u043e\u0432=%lu\n"
	add	x2, x2, #480
	ldr	x0, [sp, #424]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1a36b8
	mov	x0, x19
	bl	imp_objc_release
L1a36b8:
	adrp	x8, #2641920
	ldr	x0, [x8, #2592]
	str	x25, [sp, #336]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	str	x24, [sp, #168]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x27, [x23, #3520]
	adrp	x20, #2617344
	cbz	w0, L1a3f98
	ldr	x0, [sp, #168]
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1a3f98
	adrp	x8, #2617344
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2641920
	ldr	x0, [x8, #2784]
	adrp	x8, #2617344
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x19, [sp, #144]
	mov	x0, x19
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cbz	x0, L1a382c
	mov	x19, x0
	adrp	x24, #2641920
	adrp	x28, #2641920
L1a3758:
	ldr	x0, [x24, #3864]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.eq	L1a382c
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #80
	b.hs	L1a382c
	str	wzr, [sp, #836]
	add	x1, sp, #836
	mov	x0, x19
	bl	imp_class_copyPropertyList
	mov	x20, x0
	ldr	w8, [sp, #836]
	cbz	w8, L1a3814
	mov	x25, #0
	adrp	x8, #2621440
	ldr	x26, [x8, #568]  // sel stringWithUTF8String:
	adrp	x8, #2617344
	ldr	x22, [x8, #3936]  // sel addObject:
L1a37b0:
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #80
	b.hs	L1a3814
	ldr	x23, [x28, #2632]
	ldr	x0, [x20, x25, lsl #3]
	bl	imp_property_getName
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x25, x25, #1
	ldr	w8, [sp, #836]
	cmp	x25, x8
	b.lo	L1a37b0
L1a3814:
	mov	x0, x20
	bl	imp_free
	mov	x0, x19
	bl	imp_class_getSuperclass
	mov	x19, x0
	cbnz	x0, L1a3758
L1a382c:
	ldr	x0, [sp, #144]
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2420736  // str ","
	add	x2, x2, #352
	str	x21, [sp, #136]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stp	x19, x0, [sp]
	adrp	x2, #2473984  // str "\u043c\u043e\u0434\u0435\u043b\u044c \u0447\u0430\u0442\u0430 %@: %@\n"
	add	x2, x2, #544
	ldp	x0, x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #800]
	stp	q0, q0, [sp, #768]
	ldr	x0, [sp, #168]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2617344
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #768
	add	x3, sp, #1552
	str	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, #0
	cbz	x0, L1a3f68
	str	xzr, [sp, #440]
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	str	x8, [sp, #304]
	str	x23, [sp, #240]
L1a38e4:
	mov	x26, #0
	adrp	x8, #2621440
	ldr	x9, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2617344
	ldr	x10, [x8, #2824]  // sel integerValue
	nop
	ldr	x8, [x8, #2832]
	stp	x8, x10, [sp, #320]
	adrp	x8, #2621440
	ldr	x8, [x8, #1904]  // sel description
	stp	x8, x9, [sp, #200]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #312]
	adrp	x8, #2625536
	ldr	x8, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	str	x8, [sp, #192]
L1a3928:
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	ldr	x9, [sp, #304]
	cmp	x8, x9
	b.eq	L1a3944
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1a3944:
	ldr	x8, [sp, #776]
	ldr	x20, [x8, x26, lsl #3]
	mov	x0, x20
	adrp	x1, #2465792  // str "sessionId"
	add	x1, x1, #2432
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbnz	x0, L1a3a08
	mov	x0, x20
	adrp	x1, #2465792  // str "ci_sessionId"
	add	x1, x1, #2464
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1a399c
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x19
	b	L1a3a08
L1a399c:
	mov	x0, x20
	adrp	x1, #2457600  // str "conversationID"
	add	x1, x1, #2016
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1a39cc
	mov	x0, x25
L1a39c0:
	bl	imp_objc_release
	mov	x25, x21
	b	L1a3a08
L1a39cc:
	mov	x0, x20
	adrp	x1, #2457600  // str "conversationId"
	add	x1, x1, #2048
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x19
	cbz	x19, L1a3e90
L1a3a08:
	mov	x0, x25
	bl	sub_196bd8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	bl	imp_objc_release
	mov	x20, x25
L1a3a28:
	mov	x0, x28
	adrp	x1, #2412544  // str "days"
	add	x1, x1, #800
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x24, #0
	cset	w8, gt
	cinc	x22, x22, gt
	ldr	x10, [sp, #440]
	cmp	x10, #8
	cset	w9, lo
	cmp	x10, #39
	adrp	x19, #2359296  // str "-"
	add	x19, x19, #4000
	b.hi	L1a3e6c
	orr	w8, w9, w8
	cbz	w8, L1a3e6c
	str	x22, [sp, #296]
	str	x20, [sp, #280]
	cbz	x28, L1a3abc
	mov	x0, x28
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	w8, #1
	str	w8, [sp, #292]
	stp	x0, x0, [sp, #248]
	b	L1a3acc
L1a3abc:
	str	wzr, [sp, #292]
	adrp	x8, #2367488  // str "nil"
	add	x8, x8, #1920
	str	x8, [sp, #256]
L1a3acc:
	mov	x0, x28
	adrp	x1, #2465792  // str "isEmptyModel"
	add	x1, x1, #832
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]
	mov	x0, x28
	adrp	x1, #2465792  // str "status"
	add	x1, x1, #576
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]
	mov	x0, x28
	adrp	x1, #2473984  // str "streakLevel"
	add	x1, x1, #608
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]
	mov	x0, x28
	adrp	x1, #2465792  // str "expireTimeForStreakContinue"
	add	x1, x1, #992
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	mov	x0, x28
	adrp	x1, #2465792  // str "expireTimeForStreakRemind"
	add	x1, x1, #1088
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]
	mov	x0, x28
	adrp	x1, #2465792  // str "activeStartTime"
	add	x1, x1, #1120
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]
	mov	x0, x28
	adrp	x1, #2465792  // str "activeBeforeTime"
	add	x1, x1, #1184
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]
	mov	x0, x28
	adrp	x1, #2465792  // str "remindAtTime"
	add	x1, x1, #1024
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]
	mov	x0, x28
	adrp	x1, #2465792  // str "endAtTime"
	add	x1, x1, #928
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	mov	x0, x28
	adrp	x1, #2465792  // str "selfTimestamp"
	add	x1, x1, #1216
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]
	mov	x0, x28
	adrp	x1, #2465792  // str "otherTimestamp"
	add	x1, x1, #1280
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]
	mov	x0, x28
	adrp	x1, #2473984  // str "lynxStreakStatus"
	add	x1, x1, #640
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x0, #0
	mov	x21, x19
	csel	x20, x19, x0, eq
	adrp	x19, #2473984  // str "userIDs"
	add	x19, x19, #672
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #320]
	bl	imp_objc_msgSend
	cbz	w0, L1a3cac
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	ldr	x1, [sp, #192]
	adrp	x2, #2363392  // str "\n"
	add	x2, x2, #1024
	adrp	x3, #2359296  // str ""
	add	x3, x3, #2368
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w19, #1
	str	x0, [sp, #216]
	b	L1a3cb0
L1a3cac:
	mov	w19, #0
L1a3cb0:
	adrp	x23, #2473984  // str "isFakeModel"
	add	x23, x23, #704
	mov	x0, x23
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #320]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1a3d60
	mov	x0, x28
	mov	x1, x23
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x21, x0, [sp, #120]
	ldr	x8, [sp, #344]
	stp	x8, x20, [sp, #104]
	ldr	x9, [sp, #352]
	ldr	x8, [sp, #360]
	stp	x8, x9, [sp, #88]
	ldr	x9, [sp, #376]
	ldr	x8, [sp, #384]
	stp	x8, x9, [sp, #72]
	ldr	x9, [sp, #392]
	ldr	x8, [sp, #400]
	stp	x8, x9, [sp, #56]
	ldr	x9, [sp, #408]
	ldp	x8, x0, [sp, #416]
	stp	x8, x9, [sp, #40]
	ldp	x21, x20, [sp, #264]
	stp	x24, x21, [sp, #24]
	ldr	x8, [sp, #256]
	stp	x8, x20, [sp, #8]
	ldr	x8, [sp, #280]
	str	x8, [sp]
	ldr	x1, [sp, #432]
	adrp	x2, #2473984  // str "\u0447\u0430\u0442 cid=%@ \u043c\u043e\u0434\u0435\u043b\u044c=%@ empty=%@ days=%ld status=%@ level=%@ continue=%@ remind=%@ start=%@ before=%@ remindAt=%@ end=%@ self=%@ peer=%@ lynx=%@ users=%@ fake=%@\n"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x23, [sp, #240]
	bl	imp_objc_release
	b	L1a3dd0
L1a3d60:
	adrp	x8, #2359296  // str "-"
	add	x8, x8, #4000
	stp	x21, x8, [sp, #120]
	ldr	x8, [sp, #344]
	stp	x8, x20, [sp, #104]
	ldr	x9, [sp, #352]
	ldr	x8, [sp, #360]
	stp	x8, x9, [sp, #88]
	ldr	x9, [sp, #376]
	ldr	x8, [sp, #384]
	stp	x8, x9, [sp, #72]
	ldr	x9, [sp, #392]
	ldr	x8, [sp, #400]
	stp	x8, x9, [sp, #56]
	ldr	x9, [sp, #408]
	ldp	x8, x0, [sp, #416]
	stp	x8, x9, [sp, #40]
	ldp	x21, x20, [sp, #264]
	stp	x24, x21, [sp, #24]
	ldr	x8, [sp, #256]
	stp	x8, x20, [sp, #8]
	ldr	x8, [sp, #280]
	str	x8, [sp]
	ldr	x1, [sp, #432]
	adrp	x2, #2473984  // str "\u0447\u0430\u0442 cid=%@ \u043c\u043e\u0434\u0435\u043b\u044c=%@ empty=%@ days=%ld status=%@ level=%@ continue=%@ remind=%@ start=%@ before=%@ remindAt=%@ end=%@ self=%@ peer=%@ lynx=%@ users=%@ fake=%@\n"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	ldr	x23, [sp, #240]
L1a3dd0:
	ldr	x8, [sp, #440]
	add	x8, x8, #1
	str	x8, [sp, #440]
	cbz	w19, L1a3df8
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
L1a3df8:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w8, [sp, #292]
	cbz	w8, L1a3e68
	ldr	x0, [sp, #248]
	bl	imp_objc_release
L1a3e68:
	ldr	x22, [sp, #296]
L1a3e6c:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x26, x26, #1
	ldr	x8, [sp, #312]
	cmp	x8, x26
	b.ne	L1a3928
	b	L1a3f4c
L1a3e90:
	mov	x0, x20
	ldr	x1, [sp, #208]
	adrp	x2, #2437120  // str "conversation"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L1a3eb0:
	mov	x0, x20
	adrp	x1, #2457600  // str "conversationID"
	add	x1, x1, #2016
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1a3ee0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L1a39c0
L1a3ee0:
	mov	x0, x20
	adrp	x1, #2457600  // str "conversationId"
	add	x1, x1, #2048
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x25, L1a3a08
	mov	x28, #0
	adrp	x20, #2363392  // str "?"
	add	x20, x20, #1152
	b	L1a3a28
	mov	x21, x0
	cmp	w1, #1
	b.ne	L1a4a94
	mov	x0, x21
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	ldr	x23, [sp, #240]
	b	L1a3eb0
L1a3f4c:
	add	x2, sp, #768
	add	x3, sp, #1552
	mov	x0, x23
	ldr	x1, [sp, #176]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1a38e4
L1a3f68:
	mov	x0, x23
	bl	imp_objc_release
	str	x22, [sp]
	adrp	x2, #2473984  // str "\u0447\u0430\u0442\u043e\u0432 \u0441 \u0441\u0435\u0440\u0438\u0435\u0439 (days>0): %lu\n"
	add	x2, x2, #736
	ldp	x0, x1, [sp, #424]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	adrp	x20, #2617344
L1a3f98:
	adrp	x8, #2637824
	ldr	x1, [x8, #864]  // sel contacts
	ldr	x0, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x0, [sp]
	adrp	x2, #2473984  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u044b\u0445 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432: %lu\n"
	add	x2, x2, #768
	ldp	x0, x1, [sp, #424]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #704]
	mov	x0, x19
	bl	imp_objc_retain
	ldr	x1, [x20, #2776]
	add	x2, sp, #704
	add	x3, sp, #1424
	str	x0, [sp, #344]
	str	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a42c0
	mov	x19, #0
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	str	x8, [sp, #384]
L1a4014:
	mov	x20, #0
	adrp	x8, #2633728
	ldr	x8, [x8, #1104]  // sel cidForUID:
	str	x8, [sp, #376]
	adrp	x8, #2617344
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #2613248
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #416]
	mov	w8, #20
	subs	x8, x8, x19
	csel	x8, xzr, x8, lo
	str	x8, [sp, #392]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #352]
L1a4054:
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	ldr	x9, [sp, #384]
	cmp	x8, x9
	b.eq	L1a4070
	ldr	x0, [sp, #344]
	bl	imp_objc_enumerationMutation
L1a4070:
	ldr	x8, [sp, #392]
	cmp	x20, x8
	b.eq	L1a42c0
	ldr	x8, [sp, #712]
	ldr	x21, [x8, x20, lsl #3]
	add	x19, x19, #1
	stp	x20, x19, [sp, #400]
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #376]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2637824
	ldr	x0, [x8, #2880]
	cmp	x22, #0
	adrp	x8, #2359296  // str "?"
	add	x8, x8, #1152
	csel	x8, x8, x22, eq
	stp	x21, x8, [sp]
	ldr	x1, [sp, #360]
	adrp	x2, #2469888  // str "  %@ cid=%@"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x23, #0
L1a40e4:
	mov	x0, x22
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	cbz	x0, L1a41c8
	mov	x0, x22
	mov	x1, x23
	bl	sub_1a4d50
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1a4138
	mov	x0, x25
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w19, #1
	mov	x20, x0
	b	L1a4144
L1a4138:
	mov	w19, #0
	adrp	x20, #2363392  // str "nil"
	add	x20, x20, #1920
L1a4144:
	mov	x0, x25
	adrp	x1, #2408448  // str "days"
	add	x1, x1, #800
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	adrp	x1, #2461696  // str "status"
	add	x1, x1, #576
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stp	x26, x0, [sp, #16]
	stp	x23, x20, [sp]
	mov	x0, x21
	ldr	x1, [sp, #432]
	adrp	x2, #2469888  // str " | s%lld:%@ d=%@ st=%@"
	add	x2, x2, #832
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbz	w19, L1a41b4
	mov	x0, x24
	bl	imp_objc_release
L1a41b4:
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, #4
	b.ne	L1a40e4
L1a41c8:
	mov	x0, x22
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	cbz	x0, L1a4244
	mov	x0, x22
	bl	sub_194a20
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L1a4244
	mov	x0, x23
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp]
	mov	x0, x21
	ldr	x19, [sp, #432]
	mov	x1, x19
	adrp	x2, #2469888  // str " | \u0434\u0438\u0430\u043b\u043e\u0433=%@"
	add	x2, x2, #864
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L1a4268
L1a4244:
	adrp	x8, #2363392  // str "nil"
	add	x8, x8, #1920
	str	x8, [sp]
	mov	x0, x21
	ldr	x19, [sp, #432]
	mov	x1, x19
	adrp	x2, #2469888  // str " | \u0434\u0438\u0430\u043b\u043e\u0433=%@"
	add	x2, x2, #864
	bl	imp_objc_msgSend
L1a4268:
	str	x21, [sp]
	ldr	x0, [sp, #424]
	mov	x1, x19
	adrp	x2, #2363392  // str "%@\n"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x20, x19, [sp, #400]
	add	x20, x20, #1
	ldr	x8, [sp, #352]
	cmp	x20, x8
	b.ne	L1a4054
	add	x2, sp, #704
	add	x3, sp, #1424
	ldr	x0, [sp, #344]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1a4014
L1a42c0:
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #672]
	stp	q0, q0, [sp, #640]
	adrp	x8, #2457600  // str "AWEStreakManager"
	add	x8, x8, #2656
	str	x8, [sp, #1280]
	adrp	x8, #2469888  // str "AWEStreakService"
	add	x8, x8, #128
	str	x8, [sp, #1288]
	adrp	x8, #2637824
	ldr	x0, [x8, #2592]
	add	x2, sp, #1280
	ldr	x1, [sp, #368]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #640
	add	x3, sp, #1296
	str	x0, [sp, #360]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #400]
	cbz	x0, L1a4560
	ldr	x8, [sp, #656]
	ldr	x8, [x8]
	str	x8, [sp, #392]
L1a4338:
	mov	x19, #0
	adrp	x8, #2613248
	ldr	x9, [x8, #3920]  // sel array
	nop
	ldr	x8, [x8, #3904]
	stp	x8, x9, [sp, #376]
L1a4350:
	ldr	x8, [sp, #656]
	ldr	x8, [x8]
	ldr	x9, [sp, #392]
	cmp	x8, x9
	b.eq	L1a436c
	ldr	x0, [sp, #360]
	bl	imp_objc_enumerationMutation
L1a436c:
	ldr	x8, [sp, #648]
	ldr	x21, [x8, x19, lsl #3]
	mov	x0, x21
	bl	imp_NSClassFromString
	cbz	x0, L1a452c
	mov	x20, x0
	stp	x21, x19, [sp, #408]
	adrp	x8, #2637824
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #576]
	stp	q0, q0, [sp, #608]
	str	x20, [sp, #1136]
	mov	x0, x20
	bl	imp_object_getClass
	str	x0, [sp, #1144]
	adrp	x8, #2637824
	ldr	x0, [x8, #2592]
	add	x2, sp, #1136
	ldr	x1, [sp, #368]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #576
	add	x3, sp, #1152
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a44d8
	mov	x24, x0
	ldr	x8, [sp, #592]
	ldr	x26, [x8]
L1a4408:
	mov	x19, #0
L1a440c:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1a4424
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1a4424:
	ldr	x8, [sp, #584]
	ldr	x0, [x8, x19, lsl #3]
	str	wzr, [sp, #836]
	add	x1, sp, #836
	bl	imp_class_copyMethodList
	mov	x20, x0
	ldr	w8, [sp, #836]
	cbz	w8, L1a44a4
	mov	x22, #0
	adrp	x8, #2613248
	ldr	x21, [x8, #3936]  // sel addObject:
L1a4450:
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #60
	b.hs	L1a44a4
	ldr	x0, [x20, x22, lsl #3]
	bl	imp_method_getName
	bl	imp_NSStringFromSelector
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	w8, [sp, #836]
	cmp	x22, x8
	b.lo	L1a4450
L1a44a4:
	mov	x0, x20
	bl	imp_free
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L1a440c
	add	x2, sp, #576
	add	x3, sp, #1152
	mov	x0, x23
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1a4408
L1a44d8:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #376]
	adrp	x2, #2469888  // str "; "
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [sp, #408]
	stp	x8, x0, [sp]
	ldp	x0, x1, [sp, #424]
	adrp	x2, #2469888  // str "\u043c\u0435\u0442\u043e\u0434\u044b %@: %@\n"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x19, [sp, #416]
L1a452c:
	add	x19, x19, #1
	ldr	x8, [sp, #400]
	cmp	x19, x8
	b.lo	L1a4350
	add	x2, sp, #640
	add	x3, sp, #1296
	ldr	x0, [sp, #360]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #400]
	cbnz	x0, L1a4338
	b	L1a456c
L1a4560:
	adrp	x8, #2613248
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #384]
L1a456c:
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x19, [sp, #184]
	ldr	x0, [x19, #104]
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_sync_enter
	ldr	x0, [x19, #104]
	ldr	x1, [sp, #384]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_sync_exit
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x0, [sp]
	adrp	x2, #2469888  // str "\u0447\u0430\u0442\u043e\u0432, \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043d\u044b\u0445 TikTok (sessionId): %lu\n"
	add	x2, x2, #960
	ldp	x0, x1, [sp, #424]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #544]
	stp	q0, q0, [sp, #512]
	mov	x0, x21
	bl	imp_objc_retain
	add	x2, sp, #512
	add	x3, sp, #1008
	str	x0, [sp, #384]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a47c0
	str	xzr, [sp, #376]
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	str	x8, [sp, #400]
L1a4628:
	mov	x25, #0
	ldr	x8, [sp, #376]
	mov	w9, #25
	subs	x8, x9, x8
	csel	x8, xzr, x8, lo
	str	x8, [sp, #408]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #392]
L1a464c:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	ldr	x9, [sp, #400]
	cmp	x8, x9
	b.eq	L1a4668
	ldr	x0, [sp, #384]
	bl	imp_objc_enumerationMutation
L1a4668:
	ldr	x8, [sp, #408]
	cmp	x8, x25
	b.eq	L1a47c0
	ldr	x8, [sp, #520]
	ldr	x20, [x8, x25, lsl #3]
	mov	x0, x20
	bl	sub_196bd8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L1a46bc
	mov	x0, x28
	ldr	x1, [sp, #336]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w19, #1
	str	x0, [sp, #416]
	b	L1a46c8
L1a46bc:
	mov	w19, #0
	adrp	x26, #2363392  // str "nil"
	add	x26, x26, #1920
L1a46c8:
	mov	x0, x28
	adrp	x1, #2408448  // str "days"
	add	x1, x1, #800
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	adrp	x1, #2461696  // str "status"
	add	x1, x1, #576
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	adrp	x1, #2461696  // str "isEmptyModel"
	add	x1, x1, #832
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	adrp	x1, #2461696  // str "expireTimeForStreakContinue"
	add	x1, x1, #992
	bl	sub_18e918
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stp	x23, x0, [sp, #32]
	stp	x21, x22, [sp, #16]
	stp	x20, x26, [sp]
	ldp	x0, x1, [sp, #424]
	adrp	x2, #2469888  // str "  %@ \u043c\u043e\u0434\u0435\u043b\u044c=%@ days=%@ status=%@ empty=%@ continue=%@\n"
	add	x2, x2, #992
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w19, L1a4780
	ldr	x0, [sp, #416]
	bl	imp_objc_release
L1a4780:
	mov	x0, x28
	bl	imp_objc_release
	add	x25, x25, #1
	ldr	x8, [sp, #392]
	cmp	x8, x25
	b.ne	L1a464c
	add	x2, sp, #512
	add	x3, sp, #1008
	ldr	x0, [sp, #384]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x8, [sp, #376]
	add	x8, x8, x25
	str	x8, [sp, #376]
	cbnz	x0, L1a4628
L1a47c0:
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x19, [sp, #184]
	ldr	x0, [x19, #64]
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x0, [sp]
	adrp	x2, #2469888  // str "\u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u043c\u043e\u0434\u0430: %lu\n"
	add	x2, x2, #1024
	ldp	x0, x1, [sp, #424]
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	add	x2, sp, #448
	add	x3, sp, #880
	str	x0, [sp, #392]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #416]
	cbz	x0, L1a4948
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	str	x8, [sp, #400]
	adrp	x20, #2355200  // str ""
	add	x20, x20, #2368
L1a4834:
	mov	x19, #0
	adrp	x8, #2617344
	ldr	x8, [x8, #2408]  // sel uid
	str	x8, [sp, #408]
	adrp	x8, #2625536
	ldr	x24, [x8, #1880]  // sel days
	adrp	x8, #2633728
	ldr	x25, [x8, #1160]  // sel statusTitle
	nop
	ldr	x26, [x8, #1192]
L1a485c:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	ldr	x9, [sp, #400]
	cmp	x8, x9
	b.eq	L1a4878
	ldr	x0, [sp, #392]
	bl	imp_objc_enumerationMutation
L1a4878:
	ldr	x8, [sp, #456]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	ldr	x1, [sp, #408]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x22, x20, x0, eq
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cmp	x0, #0
	csel	x8, x20, x0, eq
	stp	x22, x8, [sp, #16]
	stp	x28, x21, [sp]
	ldp	x0, x1, [sp, #424]
	adrp	x2, #2469888  // str "  %@ days=%ld %@ \u2014 %@\n"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #416]
	cmp	x19, x8
	b.lo	L1a485c
	add	x2, sp, #448
	add	x3, sp, #880
	ldr	x0, [sp, #392]
	ldr	x1, [sp, #440]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #416]
	cbnz	x0, L1a4834
L1a4948:
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	adrp	x8, #2617344
	ldr	x22, [x8, #1424]  // sel appendString:
	adrp	x2, #2469888  // str "== \u0436\u0443\u0440\u043d\u0430\u043b ==\n"
	add	x2, x2, #1088
	ldr	x19, [sp, #424]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2625536
	ldr	x1, [x8, #1144]  // sel journalLines
	ldr	x0, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2359296  // str "\n"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x8, #2355200  // str ""
	add	x8, x8, #2368
	csel	x2, x8, x0, eq
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	ldr	x0, [sp, #384]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	add	x0, sp, #840
	bl	imp_objc_release
	ldr	x0, [sp, #872]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2260992
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a4a60
	mov	x0, x19
	add	sp, sp, #1792
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1a4a60:
	bl	imp___stack_chk_fail
	mov	x21, x0
	cmp	w1, #1
	b.ne	L1a4a94
	mov	x0, x21
	bl	sub_25750c
	mov	x24, #0
	ldr	x26, [sp, #432]
	ldr	x21, [sp, #160]
	b	L1a35ec
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_sync_exit
L1a4a94:
	mov	x0, x21
	bl	imp__Unwind_Resume
	brk	#0x1
	mov	x21, x0
	cmp	w1, #1
	b.ne	L1a4a94
	mov	x0, x21
	bl	sub_25752c
	ldr	x26, [sp, #432]
	ldr	x21, [sp, #160]
	b	L1a35c8

// @function 1a4f24 CLDStreak -isConsented: B24@0:8@16
CLDStreak_isConsented__1a4f24:
	adrp	x8, #2633728
	ldr	x1, [x8, #1064]  // sel shouldSendToUID:
	b	imp_objc_msgSend

// @function 1a4f30 CLDStreak -setConsented:forUID: v28@0:8B16@20
CLDStreak_setConsented_forUID__1a4f30:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x0
	eor	w21, w2, #0x1
	adrp	x8, #2633728
	ldr	x22, [x8, #1360]  // sel setExcluded:forUID:
	mov	x0, x3
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	adrp	x8, #2633728
	ldr	x1, [x8, #1368]  // sel setExplicitlySelected:forUID:
	mov	x0, x20
	mov	x2, x19
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1a4fa8 CLDStreak -liveUIDs @16@0:8
CLDStreak_liveUIDs_1a4fa8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #464
	mov	x19, x0
	adrp	x8, #2260992
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2637824
	ldr	x0, [x8, #3936]
	adrp	x8, #2625536
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x19, [sp, #32]
	ldr	x0, [x19, #64]
	adrp	x8, #2609152
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #224
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a5154
	mov	x23, x0
	ldr	x8, [sp, #144]
	ldr	x20, [x8]
L1a5050:
	mov	x28, #0
	adrp	x8, #2613248
	ldr	x24, [x8, #2408]  // sel uid
	adrp	x8, #2609152
	ldr	x25, [x8, #2944]  // sel length
	adrp	x8, #2621440
	ldr	x26, [x8, #1880]  // sel days
	nop
	ldr	x8, [x8, #1872]
	str	x8, [sp, #56]
	adrp	x8, #2609152
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #40]
L1a5084:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1a509c
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1a509c:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L1a5120
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.lt	L1a5120
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #8
	b.eq	L1a5128
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x1, x0, [sp, #40]
	mov	x2, x21
	bl	imp_objc_msgSend
L1a5120:
	mov	x0, x21
	bl	imp_objc_release
L1a5128:
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L1a5084
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x27
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1a5050
L1a5154:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x27
	bl	imp_objc_msgSend
	cbnz	x0, L1a5334
	str	x27, [sp]
	adrp	x8, #2629632
	ldr	x1, [x8, #864]  // sel contacts
	ldr	x19, [sp, #32]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2621440
	ldr	x1, [x8, #1912]  // sel knownUIDs
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #64
	add	x3, sp, #192
	str	x0, [sp, #40]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a5320
	mov	x21, x0
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x24, #2633728
L1a51e8:
	mov	x23, #0
	adrp	x8, #2613248
	ldr	x27, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2609152
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x19, [x8, #2936]
	nop
	ldr	x9, [x8, #2824]
	nop
	ldr	x8, [x8, #3936]
	stp	x8, x9, [sp, #16]
	str	x22, [sp, #32]
L1a521c:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	ldr	x9, [sp, #56]
	cmp	x8, x9
	b.eq	L1a5238
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L1a5238:
	ldr	x8, [sp, #72]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x20
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x24, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L1a52ec
	mov	x0, x25
	mov	x1, x27
	adrp	x2, #2404352  // str "days"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x26, x19
	mov	x19, x27
	mov	x27, x21
	mov	x21, x20
	mov	x20, x0
	mov	x0, x22
	ldr	x22, [sp, #32]
	bl	imp_objc_release
	cmp	x20, #1
	mov	x20, x21
	mov	x21, x27
	mov	x27, x19
	mov	x19, x26
	b.lt	L1a52ec
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #16]
	mov	x2, x28
	bl	imp_objc_msgSend
L1a52ec:
	mov	x0, x25
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x21
	b.lo	L1a521c
	add	x2, sp, #64
	add	x3, sp, #192
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1a51e8
L1a5320:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x27, [sp]
L1a5334:
	adrp	x8, #2609152
	ldr	x1, [x8, #3920]  // sel array
	ldr	x20, [sp, #48]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2256896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a53a0
	mov	x0, x19
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L1a53a0:
	bl	imp___stack_chk_fail

// @function 1a53a4 CLDStreak -consentCount Q16@0:8
CLDStreak_consentCount_1a53a4:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x0
	adrp	x8, #2256896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2621440
	ldr	x1, [x8, #1096]  // sel liveUIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2609152
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a5498
	mov	x23, x0
	mov	x22, #0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2629632
L1a5430:
	mov	x27, #0
	ldr	x24, [x26, #1064]
L1a5438:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1a5450
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1a5450:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x27, lsl #3]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x22, x22, x0
	add	x27, x27, #1
	cmp	x27, x23
	b.lo	L1a5438
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1a5430
	b	L1a549c
L1a5498:
	mov	x22, #0
L1a549c:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2256896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a54e0
	mov	x0, x22
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L1a54e0:
	bl	imp___stack_chk_fail

// @function 1a54e4 CLDStreak -markSentUID: v24@0:8@16
CLDStreak_markSentUID__1a54e4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1a55f0
	ldr	x0, [x20, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #1936]  // sel dictionaryForKey:
	adrp	x2, #2371584  // str "streak.lastSent"
	add	x2, x2, #1376
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x0, L1a555c
	mov	x0, x23
	bl	imp_objc_retain
	b	L1a5578
L1a555c:
	adrp	x8, #2633728
	ldr	x0, [x8, #2912]
	adrp	x8, #2613248
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a5578:
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2633728
	ldr	x0, [x8, #2872]
	adrp	x8, #2613248
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, #8]
	adrp	x8, #2609152
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2371584  // str "streak.lastSent"
	add	x3, x3, #1376
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1a55f0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1a5608 CLDStreak -senderAPIPresent B16@0:8
CLDStreak_senderAPIPresent_1a5608:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_19be00
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1a5658
	adrp	x0, #2457600  // str "sendMessage:conversation:"
	add	x0, x0, #3840
	bl	imp_NSSelectorFromString
	mov	x2, x0
	adrp	x8, #2609152
	ldr	x20, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1a5660
	mov	w20, #1
	b	L1a5680
L1a5658:
	mov	w20, #0
	b	L1a5680
L1a5660:
	adrp	x0, #2457600  // str "p_sendMessage:toConversation:sentMessageDict:"
	add	x0, x0, #3872
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
L1a5680:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1a5698 CLDStreak -journal: v24@0:8@16
CLDStreak_journal__1a5698:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #2256896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	add	x8, x29, #16
	str	x8, [sp, #16]
	adrp	x8, #2633728
	ldr	x20, [x8, #2632]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_alloc
	ldr	x3, [sp, #16]
	adrp	x8, #2613248
	ldr	x1, [x8, #304]  // sel initWithFormat:arguments:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2633728
	ldr	x0, [x8, #2560]
	adrp	x8, #2609152
	ldr	x1, [x8, #2712]  // sel log:
	str	x20, [sp]
	adrp	x2, #2465792  // str "streak: %@"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	ldr	x0, [x19, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2371584  // str "streak.journal"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2613248
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x0, L1a576c
	mov	x0, x23
	bl	imp_objc_retain
	b	L1a5788
L1a576c:
	adrp	x8, #2633728
	ldr	x0, [x8, #2784]
	adrp	x8, #2609152
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1a5788:
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2465792  // str "t"
	add	x8, x8, #1152
	str	x8, [sp, #24]
	adrp	x8, #2633728
	ldr	x0, [x8, #2872]
	adrp	x8, #2613248
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2465792  // str "msg"
	add	x8, x8, #1184
	stp	x8, x0, [sp, #32]
	str	x20, [sp, #48]
	adrp	x8, #2633728
	ldr	x0, [x8, #2584]
	adrp	x8, #2609152
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #40
	add	x3, sp, #24
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #121
	b.lo	L1a5868
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x3, x0, #120
	adrp	x8, #2613248
	ldr	x1, [x8, #368]  // sel removeObjectsInRange:
	mov	x0, x21
	mov	x2, #0
	bl	imp_objc_msgSend
L1a5868:
	ldr	x0, [x19, #8]
	adrp	x8, #2609152
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2371584  // str "streak.journal"
	add	x3, x3, #1120
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #2256896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a58c4
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
L1a58c4:
	bl	imp___stack_chk_fail

// @function 1a58c8 CLDStreak -journalLines @16@0:8
CLDStreak_journalLines_1a58c8:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x19, x0
	adrp	x8, #2256896
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2633728
	ldr	x0, [x8, #2864]
	adrp	x8, #2609152
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x8, #2613248
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2465792  // str "dd.MM HH:mm:ss"
	add	x2, x2, #1216
	str	x0, [sp, #32]
	bl	imp_objc_msgSend
	adrp	x8, #2633728
	ldr	x0, [x8, #2784]
	adrp	x8, #2609152
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	ldr	x0, [x19, #8]
	adrp	x8, #2625536
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2371584  // str "streak.journal"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2625536
	ldr	x1, [x8, #544]  // sel reverseObjectEnumerator
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2609152
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	str	x20, [sp, #72]
	mov	x0, x20
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1a5b6c
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x24, [x8]
	adrp	x20, #2633728
L1a59d0:
	mov	x25, #0
	adrp	x8, #2609152
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #2613248
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	nop
	ldr	x8, [x8, #344]
	str	x8, [sp, #40]
	adrp	x8, #2613248
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #2609152
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #56]
L1a5a0c:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1a5a24
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L1a5a24:
	ldr	x8, [sp, #88]
	ldr	x19, [x8, x25, lsl #3]
	ldr	x0, [x20, #2584]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L1a5b40
	mov	x0, x19
	mov	x1, x22
	adrp	x2, #2465792  // str "t"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2633728
	ldr	x0, [x8, #2872]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L1a5aac
	ldp	x0, x1, [sp, #32]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L1a5ab4
L1a5aac:
	adrp	x20, #2465792  // str "--"
	add	x20, x20, #1248
L1a5ab4:
	adrp	x8, #2633728
	ldr	x21, [x8, #2632]
	mov	x0, x19
	mov	x1, x22
	adrp	x2, #2465792  // str "msg"
	add	x2, x2, #1184
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	adrp	x8, #2351104  // str ""
	add	x8, x8, #2368
	csel	x8, x8, x0, eq
	stp	x20, x8, [sp]
	mov	x0, x21
	ldr	x1, [sp, #64]
	adrp	x2, #2465792  // str "%@  %@"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x0, x1, [sp, #48]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x20, #2633728
L1a5b40:
	add	x25, x25, #1
	cmp	x25, x23
	b.lo	L1a5a0c
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L1a59d0
L1a5b6c:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2256896
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1a5bb8
	ldr	x0, [sp, #48]
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	b	imp_objc_autoreleaseReturnValue
L1a5bb8:
	bl	imp___stack_chk_fail

// @function 1a5bbc CLDStreak -clearJournal v16@0:8
CLDStreak_clearJournal_1a5bbc:
	ldr	x0, [x0, #8]
	adrp	x8, #2613248
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	adrp	x2, #2371584  // str "streak.journal"
	add	x2, x2, #1120
	b	imp_objc_msgSend

// @function 1a5bd4 CLDStreak -settingsViewController @16@0:8
CLDStreak_settingsViewController_1a5bd4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2637824
	ldr	x0, [x8, #456]
	bl	imp_objc_alloc_init
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1a5bf0 CLDStreak -presentSettingsFromViewController: v24@0:8@16
CLDStreak_presentSettingsFromViewController__1a5bf0:
	cbz	x2, L1a5c98
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	adrp	x8, #2637824
	ldr	x20, [x8, #456]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_alloc_init
	mov	x20, x0
	adrp	x8, #2633728
	ldr	x0, [x8, #3008]
	bl	imp_objc_alloc
	adrp	x8, #2625536
	ldr	x1, [x8, #4072]  // sel initWithRootViewController:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2609152
	ldr	x1, [x8, #3760]  // sel setModalPresentationStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2609152
	ldr	x1, [x8, #3824]  // sel presentViewController:animated:completion:
	mov	x0, x19
	mov	x2, x22
	mov	w3, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1a5c98:
	ret

// @function 1a5c9c CLDStreak +presentSettings v16@0:8
CLDStreak_class_presentSettings_1a5c9c:
	adrp	x0, #2256896
	ldr	x0, [x0, #808]
	adrp	x1, #2338816
	add	x1, x1, #3184
	b	imp_dispatch_async

// @function 1a6010 CLDStreak -.cxx_destruct v16@0:8
CLDStreak__cxx_destruct_1a6010:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #112
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #104
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #96
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #88
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #80
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #72
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #64
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #56
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
