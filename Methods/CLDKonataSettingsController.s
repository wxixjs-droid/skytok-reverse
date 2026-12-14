// @function 1d2060 CLDKonataSettingsController -showChance: v24@0:8q16
CLDKonataSettingsController_showChance__1d2060:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	cmp	x2, #100
	b.lt	L1d20ac
	adrp	x0, #2293760  // str "\u0444\u0440\u0430\u0437\u0430 \u043f\u0440\u0438 \u043a\u0430\u0436\u0434\u043e\u043c \u043d\u0430\u0436\u0430\u0442\u0438\u0438"
	add	x0, x0, #1248
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w23, #0
	mov	w24, #0
	mov	w22, #1
	b	L1d2130
L1d20ac:
	mov	x20, x2
	cmp	x2, #0
	b.le	L1d210c
	adrp	x8, #2449408
	ldr	x22, [x8, #2632]
	adrp	x0, #2293760  // str "\u0444\u0440\u0430\u0437\u0430 \u0432 %ld %% \u043d\u0430\u0436\u0430\u0442\u0438\u0439"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x20, [sp]
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #0
	mov	w23, #0
	mov	w24, #1
	b	L1d2130
L1d210c:
	adrp	x0, #2293760  // str "\u0431\u0435\u0437 \u0444\u0440\u0430\u0437"
	add	x0, x0, #1280
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w22, #0
	mov	w24, #0
	mov	w23, #1
L1d2130:
	adrp	x8, #2457600
	ldrsw	x8, [x8, #316]
	ldr	x0, [x19, x8]
	adrp	x8, #2424832
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w24, L1d2184
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	w23, L1d2188
L1d2164:
	cbz	w22, L1d2194
L1d2168:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
L1d2184:
	cbz	w23, L1d2164
L1d2188:
	mov	x0, x20
	bl	imp_objc_release
	cbnz	w22, L1d2168
L1d2194:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 1d21ac CLDKonataSettingsController -chanceMoved: v24@0:8@16
CLDKonataSettingsController_chanceMoved__1d21ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x2
	bl	imp_objc_msgSend
	fmov	s1, #5.00000000
	fdiv	s0, s0, s1
	fcvt	d0, s0
	fcvtas	x8, d0
	add	x2, x8, x8, lsl #2
	adrp	x8, #2445312
	ldr	x1, [x8, #3584]  // sel showChance:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 1d21f8 CLDKonataSettingsController -chanceDone: v24@0:8@16
CLDKonataSettingsController_chanceDone__1d21f8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x20, [x8, #2208]  // sel value
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	s1, #5.00000000
	fdiv	s0, s0, s1
	fcvt	d0, s0
	fcvtas	x8, d0
	add	x20, x8, x8, lsl #2
	scvtf	s0, x20
	adrp	x8, #2433024
	ldr	x1, [x8, #2160]  // sel setValue:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x0, [x8, #2568]
	adrp	x8, #2424832
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2449408
	ldr	x0, [x8, #2576]
	adrp	x8, #2428928
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2293760  // str "konata.phraseChance"
	add	x3, x3, #1344
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2445312
	ldr	x1, [x8, #3584]  // sel showChance:
	mov	x0, x19
	mov	x2, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1d22f0 CLDKonataSettingsController -effectPill: v24@0:8@16
CLDKonataSettingsController_effectPill__1d22f0:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	sub	x0, x29, #56
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2428928
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1d23dc
	adrp	x0, #2293760  // str "effect."
	add	x0, x0, #1376
	bl	sub_1ce6d4
	adrp	x8, #2449408
	ldr	x0, [x8, #2568]
	adrp	x8, #2424832
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2166784  // str ""
	add	x2, x2, #2368
	adrp	x3, #2293760  // str "konata.effect"
	add	x3, x3, #1408
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4677632
	ldr	x0, [x8, #2568]
	str	xzr, [x8, #2568]
	bl	imp_objc_release
	adrp	x8, #4677632
	strb	wzr, [x8, #2576]
	adrp	x0, #2293760  // str "\u0412\u0435\u0440\u043d\u0443\u043b \u0441\u0435\u0440\u0434\u0435\u0447\u043a\u0438"
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2445312
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1d2470
L1d23dc:
	adrp	x22, #2072576
	ldr	x22, [x22, #768]
	str	x22, [sp, #48]
	nop
	ldr	d8, #582228
	str	d8, [sp, #56]
	adr	x8, #504
	nop
	adrp	x9, #2076672
	add	x9, x9, #288
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x21, x8, #32
	sub	x1, x29, #56
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #536
	nop
	adrp	x9, #2142208
	add	x9, x9, #1488
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	sub	x1, x29, #56
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x2, sp, #48
	add	x3, sp, #8
	mov	x0, x20
	mov	w1, #0
	bl	sub_1d24c8
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
L1d2470:
	sub	x0, x29, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L1d24b4
	mov	x19, x0
L1d24b4:
	sub	x0, x29, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d298c CLDKonataSettingsController -presetRow @16@0:8
CLDKonataSettingsController_presetRow_1d298c:
	sub	sp, sp, #272
	stp	x28, x27, [sp, #176]
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x19, x0
	adrp	x8, #2072576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2449408
	ldr	x0, [x8, #2824]
	adrp	x8, #2424832
	ldr	x21, [x8, #3184]  // sel new
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3320]  // sel setShowsHorizontalScrollIndicator:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2433024
	ldr	x1, [x8, #1512]  // sel setAlwaysBounceHorizontal:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x28, [x8, #3368]  // sel heightAnchor
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4636455816377925632
	fmov	d0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x0, [x8, #3040]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2457600
	ldrsw	x22, [x8, #320]
	ldr	x8, [x19, x22]
	str	x0, [x19, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	adrp	x8, #2428928
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	adrp	x8, #2428928
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #10.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	adrp	x8, #2424832
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x22]
	adrp	x8, #2424832
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2449408
	ldr	x8, [x8, #2712]
	str	x8, [sp, #80]
	ldr	x0, [x19, x22]
	adrp	x8, #2424832
	ldr	x21, [x8, #3328]  // sel topAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #104]
	adrp	x8, #2433024
	ldr	x26, [x8, #1952]  // sel contentLayoutGuide
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #96]
	adrp	x8, #2424832
	ldr	x24, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #120]
	ldr	x0, [x19, x22]
	adrp	x8, #2424832
	ldr	x21, [x8, #3352]  // sel bottomAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	str	x0, [sp, #128]
	ldr	x0, [x19, x22]
	adrp	x8, #2424832
	ldr	x21, [x8, #3344]  // sel leadingAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	str	x0, [sp, #136]
	ldr	x0, [x19, x22]
	adrp	x8, #2424832
	ldr	x21, [x8, #3360]  // sel trailingAnchor
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #8]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #144]
	ldr	x0, [x19, x22]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2433024
	ldr	x1, [x8, #1960]  // sel frameLayoutGuide
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #152]
	adrp	x8, #2449408
	ldr	x0, [x8, #2592]
	adrp	x8, #2424832
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #120
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #80]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	adrp	x8, #2445312
	ldr	x1, [x8, #3600]  // sel reloadPresets
	mov	x0, x19
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-96]
	adrp	x9, #2072576
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d2e60
	mov	x0, x20
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	add	sp, sp, #272
	b	imp_objc_autoreleaseReturnValue
L1d2e60:
	bl	imp___stack_chk_fail

// @function 1d2e64 CLDKonataSettingsController -presetTile:image:symbol:active:tag: @52@0:8@16@24@32B40q44
CLDKonataSettingsController_presetTile_image_symbol_active_tag__1d2e64:
	sub	sp, sp, #464
	stp	d9, d8, [sp, #352]
	stp	x28, x27, [sp, #368]
	stp	x26, x25, [sp, #384]
	stp	x24, x23, [sp, #400]
	stp	x22, x21, [sp, #416]
	stp	x20, x19, [sp, #432]
	stp	x29, x30, [sp, #448]
	add	x29, sp, #448
	mov	x19, x6
	mov	x26, x5
	mov	x20, x4
	mov	x0, x3
	mov	x21, x2
	adrp	x8, #2072576
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	stur	x0, [x29, #-216]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #224]
	adrp	x8, #2449408
	ldr	x22, [x8, #2640]
	adrp	x8, #2424832
	ldr	x23, [x8, #2720]  // sel shared
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #184]
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2449408
	ldr	x0, [x8, #2848]
	adrp	x8, #2428928
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x27, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x25
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x1, [x8, #3400]  // sel widthAnchor
	mov	x0, x25
	str	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	mov	x8, #4635048441494372352
	fmov	d0, x8
	str	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #1184]  // sel setActive:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2449408
	ldr	x0, [x8, #2744]
	adrp	x8, #2424832
	ldr	x21, [x8, #3184]  // sel new
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x1, [x8, #2960]  // sel surface2
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x19, [x8, #2984]  // sel layer
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2068480
	ldr	x8, [x8, #840]
	ldr	x22, [x8]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	str	w26, [sp, #192]
	cmp	w26, #0
	fmov	d0, xzr
	fmov	d1, #2.00000000
	fcsel	d8, d1, d0, ne
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x28, [x8, #3096]  // sel accentBright
	mov	x26, x20
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x24
	ldur	x24, [x29, #-216]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x19, [x8, #3032]  // sel addSubview:
	mov	x0, x25
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2445312
	ldr	x0, [x8, #2648]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2420736
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	stur	x25, [x29, #-208]
	cbz	x24, L1d31b4
	adrp	x8, #2420736
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	fmov	d8, #7.00000000
	b	L1d31f8
L1d31b4:
	adrp	x8, #2445312
	ldr	x0, [x8, #2664]
	adrp	x8, #2420736
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	ldr	x2, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	fmov	d8, #22.00000000
L1d31f8:
	adrp	x8, #2420736
	ldr	x22, [x8, #3064]  // sel textPrimary
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2445312
	ldr	x0, [x8, #2656]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2420736
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x25
	ldr	x21, [sp, #184]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2068480
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2420736
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #12.00000000
	str	x26, [sp, #216]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x20
	mov	x20, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	w8, [sp, #192]
	cmp	w8, #0
	csel	x1, x28, x22, ne
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2428928
	ldr	x1, [x8, #1528]  // sel setLineBreakMode:
	mov	x0, x25
	mov	w2, #4
	bl	imp_objc_msgSend
	ldur	x22, [x29, #-208]
	mov	x0, x22
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2445312
	ldr	x8, [x8, #2712]
	str	x8, [sp, #144]
	adrp	x8, #2420736
	ldr	x20, [x8, #3328]  // sel topAnchor
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #192]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #184]
	adrp	x8, #2420736
	ldr	x27, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]
	stur	x0, [x29, #-200]
	adrp	x8, #2420736
	ldr	x19, [x8, #3384]  // sel centerXAnchor
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #168]
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #160]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	stur	x0, [x29, #-192]
	mov	x0, x23
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	mov	x8, #4634485491540951040
	fmov	d9, x8
	ldr	x19, [sp, #208]
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	stur	x0, [x29, #-184]
	adrp	x8, #2420736
	ldr	x1, [x8, #3368]  // sel heightAnchor
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	mov	x1, x19
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	stur	x0, [x29, #-176]
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #120]
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]
	adrp	x8, #2420736
	ldr	x28, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	mov	x0, x19
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	stur	x0, [x29, #-168]
	adrp	x8, #2420736
	ldr	x26, [x8, #3352]  // sel bottomAnchor
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #88]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #80]
	fneg	d9, d8
	mov	x0, x19
	mov	x1, x28
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	stur	x0, [x29, #-160]
	adrp	x8, #2420736
	ldr	x21, [x8, #3344]  // sel leadingAnchor
	mov	x0, x24
	str	x24, [sp, #96]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #64]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]
	mov	x0, x19
	mov	x1, x28
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	stur	x0, [x29, #-152]
	adrp	x8, #2420736
	ldr	x19, [x8, #3360]  // sel trailingAnchor
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #40]
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	mov	x0, x22
	mov	x1, x28
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	stur	x0, [x29, #-144]
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #8]
	fmov	d0, #6.00000000
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-136]
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldur	x20, [x29, #-208]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x26, x27
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-128]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-120]
	adrp	x8, #2445312
	ldr	x0, [x8, #2592]
	adrp	x8, #2420736
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #200
	mov	w3, #11
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #144]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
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
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldur	x0, [x29, #-216]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2068480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d38c4
	ldur	x0, [x29, #-208]
	ldp	x29, x30, [sp, #448]
	ldp	x20, x19, [sp, #432]
	ldp	x22, x21, [sp, #416]
	ldp	x24, x23, [sp, #400]
	ldp	x26, x25, [sp, #384]
	ldp	x28, x27, [sp, #368]
	ldp	d9, d8, [sp, #352]
	add	sp, sp, #464
	b	imp_objc_autoreleaseReturnValue
L1d38c4:
	bl	imp___stack_chk_fail

// @function 1d38c8 CLDKonataSettingsController -reloadPresets v16@0:8
CLDKonataSettingsController_reloadPresets_1d38c8:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x19, x0
	adrp	x8, #2068480
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2453504
	ldrsw	x26, [x8, #320]
	ldr	x0, [x0, x26]
	adrp	x8, #2428928
	ldr	x1, [x8, #2024]  // sel arrangedSubviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1d39f0
	mov	x22, x0
	ldr	x8, [sp, #64]
	ldr	x27, [x8]
L1d3974:
	mov	x28, #0
	adrp	x8, #2433024
	ldr	x23, [x8, #512]  // sel removeArrangedSubview:
	adrp	x8, #2424832
	ldr	x24, [x8, #1248]  // sel removeFromSuperview
L1d3988:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1d39a0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1d39a0:
	ldr	x8, [sp, #56]
	ldr	x25, [x8, x28, lsl #3]
	ldr	x0, [x19, x26]
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x22
	b.lo	L1d3988
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1d3974
L1d39f0:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2260992  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #256
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2441216
	ldr	x1, [x8, #3608]  // sel presetTile:image:symbol:active:tag:
	adrp	x4, #2236416  // str "plus"
	add	x4, x4, #2912
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	mov	w5, #0
	mov	x6, #-1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x3, [x8, #3616]  // sel presetTapped:
	adrp	x8, #2424832
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x21
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	adrp	x8, #2428928
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x2, x21
	bl	imp_objc_msgSend
	bl	sub_1d3b1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2068480
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #576592
	adr	x8, #708
	nop
	adrp	x9, #2154496
	add	x9, x9, #2592
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2428928
	ldr	x1, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	add	x2, sp, #8
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2068480
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d3b18
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
L1d3b18:
	bl	imp___stack_chk_fail

// @function 1d42f0 CLDKonataSettingsController -presetTapped: v24@0:8@16
CLDKonataSettingsController_presetTapped__1d42f0:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2441216
	ldr	x0, [x8, #2720]
	adrp	x8, #2416640
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2420736
	ldr	x22, [x8, #256]  // sel tag
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	x0, #63, L1d4498
	bl	sub_1d3b1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.ge	L1d46b0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2441216
	ldr	x0, [x8, #2568]
	adrp	x8, #2416640
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2420736
	ldr	x23, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2228224  // str "image"
	add	x2, x2, #4000
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2441216
	ldr	x0, [x8, #2632]
	adrp	x8, #2416640
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2416640
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x20, [sp, #16]
	tbz	w0, #0, L1d44ac
	adrp	x2, #2228224  // str "image"
	add	x2, x2, #4000
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2416640
	ldr	x26, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2158592  // str "konata.image"
	add	x3, x3, #2816
	mov	x0, x28
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L1d44d0
L1d4498:
	adrp	x8, #2437120
	ldr	x1, [x8, #3632]  // sel savePreset
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1d46b8
L1d44ac:
	adrp	x8, #2416640
	ldr	x26, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2158592  // str ""
	add	x2, x2, #2368
	adrp	x3, #2158592  // str "konata.image"
	add	x3, x3, #2816
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
L1d44d0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x2, #2285568  // str "sound"
	add	x2, x2, #1568
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2441216
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L1d4584
	adrp	x2, #2285568  // str "sound"
	add	x2, x2, #1568
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x3, #2158592  // str "konata.sound"
	add	x3, x3, #2784
	mov	x0, x28
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	L1d45a0
L1d4584:
	adrp	x2, #2158592  // str ""
	add	x2, x2, #2368
	adrp	x3, #2158592  // str "konata.sound"
	add	x3, x3, #2784
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
L1d45a0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2445312
	ldr	x0, [x8, #576]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3504]  // sel reloadImages
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x20, [x8, #2632]
	adrp	x0, #2285568  // str "\u0412\u043a\u043b\u044e\u0447\u0438\u043b \u043f\u0440\u0435\u0441\u0435\u0442 \u00ab%@\u00bb"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #2170880  // str "name"
	add	x2, x2, #1792
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	adrp	x8, #2158592  // str ""
	add	x8, x8, #2368
	csel	x8, x8, x0, eq
	adrp	x9, #2420736
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3592]  // sel showStatus:
	ldr	x25, [sp, #16]
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2437120
	ldr	x1, [x8, #3640]  // sel refreshPreview
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldr	x1, [x8, #3600]  // sel reloadPresets
	mov	x0, x25
	bl	imp_objc_msgSend
	bl	sub_1c452c
	mov	x0, x22
	bl	imp_objc_release
L1d46b0:
	mov	x0, x21
	bl	imp_objc_release
L1d46b8:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	b	imp_objc_release

// @function 1d46dc CLDKonataSettingsController -savePreset v16@0:8
CLDKonataSettingsController_savePreset_1d46dc:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	bl	sub_1d3b1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #12
	b.lo	L1d4790
	adrp	x8, #2441216
	ldr	x21, [x8, #2632]
	adrp	x0, #2285568  // str "\u041f\u0440\u0435\u0441\u0435\u0442\u043e\u0432 \u0443\u0436\u0435 %lu: \u0443\u0434\u0430\u043b\u0438 \u043b\u0438\u0448\u043d\u0438\u0439 (\u0437\u0430\u0436\u043c\u0438 \u0435\u0433\u043e)"
	add	x0, x0, #1632
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #12
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
L1d4788:
	bl	imp_objc_release
	b	L1d48f0
L1d4790:
	adrp	x0, #2158592  // str "konata.image"
	add	x0, x0, #2816
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbnz	x22, L1d47d0
	adrp	x0, #2158592  // str "konata.sound"
	add	x0, x0, #2784
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L1d4910
L1d47d0:
	add	x0, sp, #56
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2441216
	ldr	x22, [x8, #2632]
	adrp	x0, #2285568  // str "\u041f\u0440\u0435\u0441\u0435\u0442 %lu"
	add	x0, x0, #1696
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	add	x8, x0, #1
	adrp	x9, #2420736
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2441216
	ldr	x21, [x8, #2728]
	adrp	x0, #2285568  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u043f\u0440\u0435\u0441\u0435\u0442\u0430"
	add	x0, x0, #1728
	bl	sub_38ac0
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2064384
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #572892
	str	d0, [sp, #16]
	adr	x8, #256
	nop
	adrp	x9, #2068480
	add	x9, x9, #608
	stp	x8, x9, [sp, #24]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x24, x8, #40
	add	x1, sp, #56
	mov	x0, x24
	bl	imp_objc_copyWeak
	adrp	x8, #2416640
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	add	x6, sp, #8
	mov	x0, x21
	mov	x2, x20
	mov	x3, x22
	mov	x4, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
L1d48f0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
L1d4910:
	adrp	x0, #2285568  // str "\u0421\u0435\u0439\u0447\u0430\u0441 \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0435 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0438 \u0437\u0432\u0443\u043a: \u043f\u043e\u0441\u0442\u0430\u0432\u044c \u0441\u0432\u043e\u0438, \u043f\u043e\u0442\u043e\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u0438"
	add	x0, x0, #1664
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2437120
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	b	L1d4788
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	b	L1d4958
	mov	x19, x0
L1d4958:
	add	x0, sp, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d4fc4 CLDKonataSettingsController -presetHeld: v24@0:8@16
CLDKonataSettingsController_presetHeld__1d4fc4:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2420736
	ldr	x1, [x8, #1400]  // sel state
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1d5244
	adrp	x8, #2412544
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	bl	sub_1d3b1c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	tbnz	x22, #63, L1d523c
	adrp	x8, #2412544
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ge	L1d523c
	adrp	x8, #2412544
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2437120
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2416640
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	x0, sp, #72
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2437120
	ldr	x8, [x8, #2728]
	str	x8, [sp, #16]
	adrp	x8, #2437120
	ldr	x26, [x8, #2632]
	adrp	x0, #2281472  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043f\u0440\u0435\u0441\u0435\u0442 \u00ab%@\u00bb?"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2166784  // str "name"
	add	x2, x2, #1792
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2154496  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #2416640
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x0, #2166784  // str "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x0, #2166784  // str "\u041e\u0442\u043c\u0435\u043d\u0430"
	add	x0, x0, #672
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2060288
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #570548
	str	d0, [sp, #32]
	adr	x8, #256
	nop
	adrp	x9, #2064384
	add	x9, x9, #1152
	stp	x8, x9, [sp, #40]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #56]
	add	x8, sp, #24
	add	x28, x8, #40
	add	x1, sp, #72
	mov	x0, x28
	bl	imp_objc_copyWeak
	adrp	x8, #2416640
	ldr	x1, [x8, #2904]  // sel showConfirmFrom:title:message:confirmTitle:cancelTitle:onConfirm:
	add	x7, sp, #24
	ldr	x0, [sp, #16]
	mov	x2, x20
	mov	x3, x26
	mov	x4, #0
	mov	x5, x27
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_release
L1d523c:
	mov	x0, x21
	bl	imp_objc_release
L1d5244:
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
	mov	x19, x0
	mov	x0, x28
	bl	imp_objc_destroyWeak
	b	L1d5280
	mov	x19, x0
L1d5280:
	add	x0, sp, #72
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d56cc CLDKonataSettingsController -waveColorRow @16@0:8
CLDKonataSettingsController_waveColorRow_1d56cc:
	sub	sp, sp, #432
	stp	d11, d10, [sp, #304]
	stp	d9, d8, [sp, #320]
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	str	x0, [sp, #208]
	adrp	x8, #2060288
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #2437120
	ldr	x0, [x8, #2784]
	adrp	x8, #2412544
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	adrp	x8, #2154496  // str ""
	add	x8, x8, #2368
	adrp	x9, #2285568  // str "#FFFFFF"
	add	x9, x9, #416
	adrp	x10, #2207744  // str "#FF6FB5"
	add	x10, x10, #3104
	stp	x8, x9, [x29, #-200]
	adrp	x8, #2207744  // str "#FF453A"
	add	x8, x8, #2880
	adrp	x9, #2207744  // str "#FF9F0A"
	add	x9, x9, #2912
	stp	x10, x8, [x29, #-184]
	adrp	x8, #2207744  // str "#FFD60A"
	add	x8, x8, #2944
	adrp	x10, #2207744  // str "#30D158"
	add	x10, x10, #2976
	stp	x9, x8, [x29, #-168]
	adrp	x8, #2207744  // str "#64D2FF"
	add	x8, x8, #3008
	adrp	x9, #2207744  // str "#BF5AF2"
	add	x9, x9, #3072
	stp	x10, x8, [x29, #-152]
	stur	x9, [x29, #-136]
	adrp	x8, #2437120
	ldr	x0, [x8, #2592]
	adrp	x8, #2412544
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #200
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, #2412544
	ldr	x1, [x20, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1d5c94
	mov	x24, #0
	adrp	x8, #2416640
	ldr	x9, [x8, #48]  // sel buttonWithType:
	adrp	x8, #2412544
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	stp	x8, x9, [sp, #176]
	adrp	x8, #2412544
	ldr	x27, [x8, #2944]  // sel length
	adrp	x8, #2416640
	ldr	x9, [x8, #544]  // sel substringFromIndex:
	adrp	x8, #2420736
	ldr	x8, [x8, #576]  // sel scannerWithString:
	stp	x8, x9, [sp, #72]
	adrp	x8, #2420736
	ldr	x9, [x8, #584]  // sel scanHexInt:
	adrp	x8, #2412544
	ldr	x21, [x8, #2984]  // sel layer
	nop
	ldr	x10, [x8, #4088]
	adrp	x8, #2416640
	ldr	x8, [x8, #2680]  // sel colorFromHex:
	stp	x8, x9, [sp, #56]
	adrp	x8, #2412544
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	stp	x8, x10, [sp, #160]
	adrp	x8, #2412544
	ldr	x8, [x8, #2720]  // sel shared
	str	x8, [sp, #88]
	adrp	x8, #2412544
	ldr	x9, [x8, #3096]  // sel accentBright
	adrp	x8, #2416640
	ldr	x8, [x8, #8]  // sel configurationWithPointSize:weight:
	stp	x8, x9, [sp, #40]
	adrp	x8, #2416640
	ldr	x9, [x8, #16]  // sel systemImageNamed:withConfiguration:
	nop
	ldr	x8, [x8, #1688]
	stp	x8, x9, [sp, #24]
	adrp	x8, #2412544
	ldr	x9, [x8, #3112]  // sel bg
	nop
	ldr	x8, [x8, #3104]
	stp	x8, x9, [sp, #8]
	adrp	x8, #2412544
	ldr	x9, [x8, #2992]  // sel setCornerRadius:
	nop
	ldr	x8, [x8, #4000]
	stp	x8, x9, [sp, #144]
	adrp	x8, #2412544
	adrp	x9, #2412544
	ldr	x11, [x8, #3624]
	nop
	adrp	x10, #2416640
	ldr	x9, [x9, #3400]
	stp	x9, x11, [sp, #128]
	adrp	x9, #2412544
	adrp	x11, #2433024
	ldr	x22, [x8, #3376]
	adrp	x8, #2416640
	adrp	x12, #2412544
	fmov	d8, #12.00000000
	fmov	d9, #15.00000000
	fmov	d10, #30.00000000
	ldr	x23, [x10, #1184]
	ldr	x9, [x9, #3368]
	str	x9, [sp, #192]
	ldr	x9, [x11, #3648]
	ldr	x8, [x8, #80]
	stp	x8, x9, [sp, #112]
	ldr	x9, [x12, #3936]
	ldr	x8, [x20, #3520]
	stp	x8, x9, [sp, #96]
L1d58dc:
	adrp	x8, #2437120
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #184]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	ldr	x1, [sp, #176]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	wzr, [x29, #-200]
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1d5984
	adrp	x8, #2437120
	ldr	x25, [x8, #3448]
	mov	x0, x20
	ldr	x1, [sp, #80]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	ldr	x1, [sp, #72]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	sub	x2, x29, #200
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1d5984:
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #168]
	adrp	x2, #2179072  // str "cld.swatch"
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x8, x0
	adrp	x9, #2437120
	ldr	x0, [x9, #2640]
	cbz	x8, L1d59fc
	ldur	w2, [x29, #-200]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	ldr	x1, [sp, #160]
	mov	x2, x25
	bl	imp_objc_msgSend
	b	L1d5a3c
L1d59fc:
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	ldr	x1, [sp, #160]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
L1d5a3c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, L1d5b18
	adrp	x8, #2437120
	ldr	x25, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	ldr	x1, [sp, #40]
	mov	v0.16b, v8.16b
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x25
	ldr	x1, [sp, #32]
	adrp	x2, #2183168  // str "paintpalette.fill"
	add	x2, x2, #3648
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	ldr	x1, [sp, #24]
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2437120
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	ldr	x1, [sp, #8]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1d5b18:
	mov	x0, x26
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #152]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #144]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1d5b78
	mov	x0, x26
	ldr	x1, [sp, #136]
	mov	x2, x20
	bl	imp_objc_msgSend
	b	L1d5ba8
L1d5b78:
	adrp	x0, #2281472  // str "\u0426\u0432\u0435\u0442 \u0430\u043a\u0446\u0435\u043d\u0442\u0430"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x26
	ldr	x1, [sp, #136]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L1d5ba8:
	mov	x0, x26
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	ldp	x1, x3, [sp, #112]
	ldr	x2, [sp, #208]
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x0, [sp, #200]
	ldr	x1, [sp, #104]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	add	x24, x24, #1
	mov	x0, x19
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	L1d58dc
	ldr	x25, [sp, #192]
	b	L1d5cac
L1d5c94:
	adrp	x8, #2412544
	ldr	x25, [x8, #3368]  // sel heightAnchor
	nop
	ldr	x22, [x8, #3376]
	adrp	x8, #2416640
	ldr	x23, [x8, #1184]  // sel setActive:
L1d5cac:
	adrp	x8, #2445312
	ldrsw	x8, [x8, #324]
	ldp	x0, x24, [sp, #200]
	ldr	x21, [x24, x8]
	str	x0, [x24, x8]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x1, [x8, #3656]  // sel markWaveColor
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	adrp	x8, #2416640
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2420736
	ldr	x1, [x8, #2184]  // sel setDistribution:
	mov	x0, x21
	mov	w2, #3
	bl	imp_objc_msgSend
	adrp	x8, #2416640
	ldr	x1, [x8, #1160]  // sel setAlignment:
	mov	x0, x21
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x8, #4630544841867001856
	fmov	d0, x8
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2060288
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d5ddc
	mov	x0, x21
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	ldp	d9, d8, [sp, #320]
	ldp	d11, d10, [sp, #304]
	add	sp, sp, #432
	b	imp_objc_autoreleaseReturnValue
L1d5ddc:
	bl	imp___stack_chk_fail

// @function 1d5de0 CLDKonataSettingsController -markWaveColor v16@0:8
CLDKonataSettingsController_markWaveColor_1d5de0:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #432
	mov	x19, x0
	adrp	x8, #2060288
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	sub_1d6190
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #2154496  // str ""
	add	x21, x21, #2368
	cmp	x0, #0
	csel	x0, x21, x0, eq
	bl	imp_objc_retain
	str	x0, [sp, #88]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2285568  // str "#FFFFFF"
	add	x8, x8, #416
	adrp	x9, #2207744  // str "#FF6FB5"
	add	x9, x9, #3104
	stp	x21, x8, [x29, #-200]
	adrp	x8, #2207744  // str "#FF453A"
	add	x8, x8, #2880
	adrp	x10, #2207744  // str "#FF9F0A"
	add	x10, x10, #2912
	stp	x9, x8, [x29, #-184]
	adrp	x8, #2207744  // str "#FFD60A"
	add	x8, x8, #2944
	adrp	x9, #2207744  // str "#30D158"
	add	x9, x9, #2976
	stp	x10, x8, [x29, #-168]
	adrp	x8, #2207744  // str "#64D2FF"
	add	x8, x8, #3008
	adrp	x10, #2207744  // str "#BF5AF2"
	add	x10, x10, #3072
	stp	x9, x8, [x29, #-152]
	stur	x10, [x29, #-136]
	adrp	x8, #2437120
	ldr	x0, [x8, #2592]
	adrp	x8, #2412544
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #200
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	adrp	x8, #2445312
	ldrsw	x8, [x8, #324]
	ldr	x0, [x19, x8]
	bl	imp_objc_retain
	adrp	x8, #2412544
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #216
	str	x0, [sp, #32]
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #136]
	cbz	x0, L1d6134
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	fmov	d10, #1.00000000
	fmov	d11, #3.00000000
	nop
	ldr	d8, #567044
L1d5f28:
	mov	x21, #0
	adrp	x8, #2416640
	ldr	x9, [x8, #256]  // sel tag
	adrp	x8, #2412544
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	stp	x8, x9, [sp, #120]
	adrp	x8, #2412544
	ldr	x9, [x8, #3512]  // sel isEqualToString:
	nop
	ldr	x19, [x8, #2984]
	nop
	ldr	x8, [x8, #3128]
	stp	x8, x9, [sp, #104]
	adrp	x8, #2412544
	ldr	x8, [x8, #2720]  // sel shared
	str	x8, [sp, #96]
	adrp	x8, #2412544
	ldr	x9, [x8, #3240]  // sel textMuted
	nop
	ldr	x8, [x8, #4024]
	stp	x8, x9, [sp, #16]
	adrp	x8, #2412544
	ldr	x23, [x8, #3136]  // sel CGColor
	nop
	ldr	x8, [x8, #3064]
	str	x8, [sp, #8]
	adrp	x8, #2412544
	ldr	x28, [x8, #3144]  // sel setBorderColor:
L1d5f98:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #72]
	cmp	x8, x9
	b.eq	L1d5fb4
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L1d5fb4:
	ldr	x8, [sp, #152]
	ldr	x20, [x8, x21, lsl #3]
	mov	x0, x20
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #112]
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	cmp	w22, #0
	fcsel	d9, d11, d10, ne
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #104]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	w22, L1d6068
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	w26, #0
	mov	w24, #1
	stp	x0, x27, [sp, #56]
	b	L1d6094
L1d6068:
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #16]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	w24, #0
	mov	w26, #1
	stp	x0, x27, [sp, #40]
L1d6094:
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	cbz	w26, L1d60f0
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
L1d60f0:
	cbz	w24, L1d6104
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
L1d6104:
	add	x21, x21, #1
	ldr	x8, [sp, #136]
	cmp	x21, x8
	b.lo	L1d5f98
	add	x2, sp, #144
	add	x3, sp, #216
	ldr	x0, [sp, #32]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #136]
	cbnz	x0, L1d5f28
L1d6134:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2056192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d618c
	add	sp, sp, #432
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1d618c:
	bl	imp___stack_chk_fail

// @function 1d6270 CLDKonataSettingsController -waveColorTapped: v24@0:8@16
CLDKonataSettingsController_waveColorTapped__1d6270:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #2056192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, #2433024
	ldr	x21, [x8, #2720]
	adrp	x8, #2408448
	ldr	x23, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #2568]
	adrp	x8, #2408448
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2150400  // str ""
	add	x8, x8, #2368
	adrp	x9, #2281472  // str "#FFFFFF"
	add	x9, x9, #416
	adrp	x10, #2203648  // str "#FF6FB5"
	add	x10, x10, #3104
	stp	x8, x9, [sp]
	adrp	x8, #2203648  // str "#FF453A"
	add	x8, x8, #2880
	adrp	x9, #2203648  // str "#FF9F0A"
	add	x9, x9, #2912
	stp	x10, x8, [sp, #16]
	adrp	x8, #2203648  // str "#FFD60A"
	add	x8, x8, #2944
	adrp	x10, #2203648  // str "#30D158"
	add	x10, x10, #2976
	stp	x9, x8, [sp, #32]
	adrp	x8, #2203648  // str "#64D2FF"
	add	x8, x8, #3008
	adrp	x9, #2203648  // str "#BF5AF2"
	add	x9, x9, #3072
	stp	x10, x8, [sp, #48]
	str	x9, [sp, #64]
	adrp	x8, #2433024
	ldr	x0, [x8, #2592]
	adrp	x8, #2408448
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2277376  // str "konata.waveColor"
	add	x3, x3, #1920
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x1, [x8, #3656]  // sel markWaveColor
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2441216
	ldrsw	x8, [x8, #328]
	ldr	x0, [x19, x8]
	adrp	x8, #2416640
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-56]
	adrp	x9, #2056192
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d644c
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret
L1d644c:
	bl	imp___stack_chk_fail

// @function 1d6450 CLDKonataSettingsController -caption: @24@0:8@16
CLDKonataSettingsController_caption__1d6450:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x2
	adrp	x8, #2433024
	ldr	x19, [x8, #2640]
	adrp	x8, #2408448
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2433024
	ldr	x0, [x8, #2656]
	adrp	x8, #2408448
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2056192
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2408448
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1d6574 CLDKonataSettingsController -viewDidLoad v16@0:8
CLDKonataSettingsController_viewDidLoad_1d6574:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #1232
	mov	x20, x0
	adrp	x8, #2056192
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #2437120
	ldr	x8, [x8, #1600]
	stp	x0, x8, [sp, #488]
	str	x0, [sp, #360]
	adrp	x8, #2408448
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	add	x0, sp, #488
	bl	imp_objc_msgSendSuper2
	adrp	x8, #2433024
	ldr	x0, [x8, #2640]
	adrp	x8, #2408448
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #208]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2408448
	ldr	x1, [x8, #3112]  // sel bg
	str	x1, [sp, #352]
	mov	x28, x0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x20
	str	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #160]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #2656]
	adrp	x8, #2408448
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x0, #2277376  // str "\u0415\u0449\u0451 \u043e \u043a\u043e\u043d\u0430\u0442\u0430\u0445"
	add	x0, x0, #1952
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2056192
	ldr	x8, [x8, #496]
	ldr	d9, [x8]
	adrp	x8, #2408448
	ldr	x1, [x8, #3048]  // sel displayFontOfSize:weight:
	fmov	d0, #22.00000000
	mov	x0, x28
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x21
	str	x1, [sp, #336]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x20, [x8, #3064]  // sel textPrimary
	mov	x0, x28
	mov	x1, x20
	str	x20, [sp, #344]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3072]  // sel setTextColor:
	str	x21, [sp, #328]
	mov	x0, x21
	str	x1, [sp, #288]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2437120
	ldr	x0, [x8, #464]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2166784  // str "1"
	add	x8, x8, #1856
	adrp	x9, #2158592  // str "2"
	add	x9, x9, #2816
	stp	x8, x9, [x29, #-208]
	adrp	x8, #2277376  // str "3"
	add	x8, x8, #1984
	adrp	x9, #2277376  // str "4"
	add	x9, x9, #2016
	stp	x8, x9, [x29, #-192]
	adrp	x8, #2166784  // str "5"
	add	x8, x8, #1888
	adrp	x9, #2277376  // str "6"
	add	x9, x9, #2048
	stp	x8, x9, [x29, #-176]
	adrp	x8, #2277376  // str "7"
	add	x8, x8, #2080
	adrp	x9, #2277376  // str "8"
	add	x9, x9, #2112
	stp	x8, x9, [x29, #-160]
	adrp	x8, #2277376  // str "9"
	add	x8, x8, #2144
	adrp	x9, #2166784  // str "10"
	add	x9, x9, #1920
	stp	x8, x9, [x29, #-144]
	adrp	x8, #2433024
	ldr	x0, [x8, #2592]
	adrp	x8, #2408448
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp, #384]
	sub	x2, x29, #208
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #1472]  // sel initWithItems:
	str	x1, [sp, #304]
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	bl	sub_1c5378
	sub	x2, x0, #1
	adrp	x8, #2428928
	ldr	x1, [x8, #1480]  // sel setSelectedSegmentIndex:
	str	x1, [sp, #376]
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2408448
	ldr	x1, [x8, #3096]  // sel accentBright
	str	x1, [sp, #432]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3664]  // sel setSelectedSegmentTintColor:
	str	x1, [sp, #368]
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2056192
	ldr	x8, [x8, #216]
	ldr	x22, [x8]
	stur	x22, [x29, #-240]
	str	x22, [sp, #312]
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-224]
	adrp	x8, #2056192
	ldr	x8, [x8, #208]
	ldr	x24, [x8]
	stur	x24, [x29, #-232]
	str	x24, [sp, #296]
	adrp	x8, #2056192
	ldr	x8, [x8, #536]
	ldr	d8, [x8]
	adrp	x8, #2408448
	ldr	x21, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d10, #14.00000000
	mov	x0, x28
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-216]
	adrp	x8, #2433024
	ldr	x0, [x8, #2584]
	adrp	x8, #2408448
	ldr	x27, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #224
	sub	x3, x29, #240
	mov	x1, x27
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2428928
	ldr	x20, [x8, #3672]  // sel setTitleTextAttributes:forState:
	mov	x0, x25
	mov	x1, x20
	str	x20, [sp, #272]
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	x22, [sp, #1072]
	mov	x0, x28
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-256]
	str	x24, [sp, #1080]
	mov	x0, x28
	mov	x24, x28
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-248]
	adrp	x8, #2433024
	ldr	x0, [x8, #2584]
	sub	x2, x29, #256
	add	x3, sp, #1072
	mov	x1, x27
	mov	x22, x27
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x25
	mov	x1, x20
	mov	x2, x26
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x3, [x8, #3680]  // sel countChanged:
	adrp	x8, #2412544
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	str	x1, [sp, #400]
	mov	x0, x25
	ldr	x2, [sp, #360]
	mov	w4, #4096
	bl	imp_objc_msgSend
	adrp	x8, #2408448
	ldr	x1, [x8, #3368]  // sel heightAnchor
	str	x1, [sp, #424]
	str	x25, [sp, #320]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #3376]  // sel constraintEqualToConstant:
	str	x1, [sp, #416]
	mov	x8, #4630826316843712512
	fmov	d11, x8
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #1184]  // sel setActive:
	str	x1, [sp, #408]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2437120
	ldr	x0, [x8, #464]
	bl	imp_objc_alloc
	mov	x26, x0
	adrp	x0, #2277376  // str "\u0412\u0441\u0451"
	add	x0, x0, #2176
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #1040]
	adrp	x0, #2277376  // str "\u041d\u0430\u0436\u0430\u0442\u0438\u0435"
	add	x0, x0, #2208
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #1048]
	adrp	x0, #2277376  // str "\u041f\u0435\u0440\u0435\u043d\u043e\u0441"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #1056]
	adrp	x0, #2277376  // str "\u041d\u0435\u0442"
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #1064]
	adrp	x8, #2433024
	ldr	x0, [x8, #2592]
	add	x2, sp, #1040
	ldr	x1, [sp, #384]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	ldr	x1, [sp, #304]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_1c4dcc
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #368]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x25, [sp, #312]
	str	x25, [sp, #1008]
	mov	x0, x24
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #1024]
	ldr	x27, [sp, #296]
	str	x27, [sp, #1016]
	mov	x0, x24
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #1032]
	adrp	x28, #2433024
	ldr	x0, [x28, #2584]
	add	x2, sp, #1024
	add	x3, sp, #1008
	mov	x1, x22
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	ldr	x28, [sp, #272]
	mov	x1, x28
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	x25, [sp, #976]
	mov	x23, x24
	mov	x0, x24
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #992]
	str	x27, [sp, #984]
	mov	x0, x24
	str	x21, [sp, #344]
	mov	x1, x21
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #1000]
	adrp	x8, #2433024
	ldr	x0, [x8, #2584]
	add	x2, sp, #992
	add	x3, sp, #976
	mov	x1, x22
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x21
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x3, [x8, #3688]  // sel touchChanged:
	mov	x0, x26
	ldr	x1, [sp, #400]
	ldr	x2, [sp, #360]
	mov	w4, #4096
	bl	imp_objc_msgSend
	str	x26, [sp, #312]
	mov	x0, x26
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #416]
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #408]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #3592]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x8, #2416640
	ldr	x28, [x8, #2144]  // sel setMinimumValue:
	fmov	s0, wzr
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #2416640
	ldr	x25, [x8, #2152]  // sel setMaximumValue:
	fmov	s0, #1.00000000
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	sub_1c47fc
	adrp	x8, #2416640
	ldr	x24, [x8, #2160]  // sel setValue:
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	str	x23, [sp, #280]
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x26, [x8, #2168]  // sel setMinimumTrackTintColor:
	mov	x0, x27
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #2664]
	mov	x21, x8
	adrp	x8, #2408448
	ldr	x19, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #2277376  // str "speaker.fill"
	add	x2, x2, #2304
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3696]  // sel setMinimumValueImage:
	str	x1, [sp, #296]
	mov	x0, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x21, #2664]
	adrp	x2, #2277376  // str "speaker.wave.3.fill"
	add	x2, x2, #2336
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2428928
	ldr	x1, [x8, #3704]  // sel setMaximumValueImage:
	str	x1, [sp, #272]
	mov	x0, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x21, [x8, #3240]  // sel textMuted
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2408448
	ldr	x20, [x8, #3104]  // sel setTintColor:
	mov	x0, x27
	mov	x1, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x3, [x8, #3712]  // sel volumeDone:
	str	x27, [sp, #264]
	mov	x0, x27
	ldr	x22, [sp, #400]
	mov	x1, x22
	ldr	x23, [sp, #360]
	mov	x2, x23
	mov	w4, #192
	bl	imp_objc_msgSend
	adrp	x8, #2433024
	ldr	x0, [x8, #3592]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	mov	x27, x0
	nop
	ldr	s0, #563468
	str	x28, [sp, #200]
	mov	x1, x28
	bl	imp_objc_msgSend
	adrp	x8, #1241088
	ldr	s0, [x8, #3520]
	mov	x0, x27
	str	x25, [sp, #192]
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	sub_1c542c
	fcvt	s0, d0
	mov	x0, x27
	str	x24, [sp, #184]
	mov	x1, x24
	mov	x24, x23
	bl	imp_objc_msgSend
	ldr	x28, [sp, #280]
	mov	x0, x28
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	str	x26, [sp, #176]
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #2433024
	ldr	x0, [x25, #2664]
	adrp	x2, #2277376  // str "minus.magnifyingglass"
	add	x2, x2, #2368
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x27
	ldr	x1, [sp, #296]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x25, #2664]
	adrp	x2, #2277376  // str "plus.magnifyingglass"
	add	x2, x2, #2400
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #272]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	str	x21, [sp, #296]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	str	x20, [sp, #168]
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2424832
	ldr	x3, [x8, #3720]  // sel sizeDone:
	str	x27, [sp, #272]
	mov	x0, x27
	mov	x1, x22
	mov	x2, x24
	mov	w4, #192
	bl	imp_objc_msgSend
	adrp	x0, #2273280  // str "\u0424\u0430\u0439\u043b"
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #944]
	adrp	x0, #2273280  // str "\u0418\u0437 \u0432\u0438\u0434\u0435\u043e"
	add	x0, x0, #2464
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #952]
	adrp	x0, #2273280  // str "\u041f\u043e\u0441\u043b\u0443\u0448\u0430\u0442\u044c"
	add	x0, x0, #800
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #960]
	adrp	x0, #2273280  // str "\u0421\u0431\u0440\u043e\u0441"
	add	x0, x0, #2496
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #968]
	adrp	x21, #2428928
	ldr	x0, [x21, #2592]
	add	x2, sp, #944
	ldr	x26, [sp, #384]
	mov	x1, x26
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2424832
	ldr	x3, [x8, #3728]  // sel soundPill:
	nop
	ldr	x19, [x8, #3736]
	mov	x0, x24
	mov	x1, x19
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]
	mov	x0, x27
	mov	x27, x28
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x22, #2187264  // str "\u0421\u0432\u043e\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"
	add	x22, x22, #3520
	mov	x0, x22
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #928]
	adrp	x0, #2195456  // str "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u0430\u044f"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #936]
	ldr	x0, [x21, #2592]
	add	x2, sp, #928
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2424832
	ldr	x3, [x8, #3744]  // sel imagePill:
	mov	x0, x24
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2273280  // str "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0444\u0440\u0430\u0437\u044b"
	add	x0, x0, #2528
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #912]
	adrp	x0, #2273280  // str "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0435"
	add	x0, x0, #2560
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #920]
	ldr	x0, [x21, #2592]
	add	x2, sp, #912
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2424832
	ldr	x3, [x8, #3752]  // sel phrasePill:
	mov	x0, x24
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #896]
	adrp	x0, #2273280  // str "\u0421\u0435\u0440\u0434\u0435\u0447\u043a\u0438"
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #904]
	ldr	x0, [x21, #2592]
	add	x2, sp, #896
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2424832
	ldr	x3, [x8, #3760]  // sel effectPill:
	mov	x0, x24
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #880]
	adrp	x0, #2203648  // str "\u0423\u0431\u0440\u0430\u0442\u044c"
	add	x0, x0, #320
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #888]
	ldr	x0, [x21, #2592]
	add	x2, sp, #880
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2424832
	ldr	x3, [x8, #3768]  // sel tapImagePill:
	mov	x0, x24
	mov	x1, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #464]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x0, #2273280  // str "\u041e\u0434\u0438\u043d \u0437\u0432\u0443\u043a"
	add	x0, x0, #2624
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #864]
	adrp	x0, #2273280  // str "\u0420\u0430\u0437\u043d\u0430\u044f \u0432\u044b\u0441\u043e\u0442\u0430"
	add	x0, x0, #2656
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #872]
	ldr	x0, [x21, #2592]
	add	x2, sp, #864
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	ldr	x28, [sp, #304]
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x0, [x8, #2568]
	ldr	x22, [sp, #208]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2273280  // str "konata.soundVary"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	bic	x8, x20, x20, asr #63
	cmp	x8, #1
	csinc	x2, x8, xzr, lt
	mov	x0, x21
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #368]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2424832
	ldr	x3, [x8, #3776]  // sel varyChanged:
	mov	x0, x21
	ldr	x1, [sp, #400]
	mov	x2, x24
	mov	w4, #4096
	bl	imp_objc_msgSend
	str	x21, [sp, #248]
	mov	x0, x21
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4630263366890291200
	fmov	d0, x8
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #408]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2433024
	ldr	x0, [x8, #464]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x0, #2273280  // str "\u0412\u043e\u043b\u043d\u0430 \u0435\u0441\u0442\u044c"
	add	x0, x0, #2720
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #848]
	adrp	x0, #2273280  // str "\u0411\u0435\u0437 \u0432\u043e\u043b\u043d\u044b"
	add	x0, x0, #2752
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #856]
	adrp	x8, #2428928
	ldr	x0, [x8, #2592]
	add	x2, sp, #848
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x0, [x8, #2568]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2273280  // str "konata.wave"
	add	x2, x2, #544
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #96]
	cbz	x20, L1d7608
	adrp	x8, #2408448
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1d760c
L1d7608:
	mov	w0, #1
L1d760c:
	eor	w2, w0, #0x1
	mov	x0, x21
	ldr	x1, [sp, #376]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x23, [sp, #432]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #368]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2424832
	ldr	x3, [x8, #3784]  // sel waveChanged:
	mov	x0, x21
	ldr	x25, [sp, #400]
	mov	x1, x25
	mov	x2, x24
	mov	w4, #4096
	bl	imp_objc_msgSend
	str	x21, [sp, #368]
	mov	x0, x21
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4630263366890291200
	fmov	d0, x8
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #408]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2428928
	ldr	x0, [x8, #3592]
	ldr	x26, [sp, #392]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	fmov	s0, wzr
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	w8, #1120403456
	fmov	s0, w8
	mov	x0, x20
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	bl	sub_1ca804
	scvtf	s0, x0
	mov	x0, x20
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #176]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x22, [sp, #296]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	ldr	x1, [sp, #168]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2424832
	ldr	x3, [x8, #3792]  // sel chanceMoved:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x24
	mov	w4, #4096
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x3, [x8, #3800]  // sel chanceDone:
	str	x20, [sp, #304]
	mov	x0, x20
	mov	x1, x25
	mov	x2, x24
	mov	w4, #192
	bl	imp_objc_msgSend
	adrp	x28, #2428928
	ldr	x0, [x28, #2656]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldrsw	x25, [x8, #316]
	ldr	x8, [x24, x25]
	str	x0, [x24, x25]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2052096
	ldr	x8, [x8, #520]
	ldr	d9, [x8]
	fmov	d0, #14.00000000
	mov	x0, x27
	ldr	x20, [sp, #344]
	mov	x1, x20
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x24, x25]
	ldr	x21, [sp, #336]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x24, x25]
	ldr	x23, [sp, #288]
	mov	x1, x23
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	str	x25, [sp, #200]
	ldr	x0, [x24, x25]
	adrp	x8, #2404352
	ldr	x19, [x8, #3040]  // sel setTextAlignment:
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	sub_1ca804
	mov	x2, x0
	adrp	x8, #2424832
	ldr	x1, [x8, #3584]  // sel showChance:
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x0, [x28, #2656]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldrsw	x25, [x8, #332]
	ldr	x8, [x24, x25]
	str	x0, [x24, x25]
	mov	x0, x8
	bl	imp_objc_release
	fmov	d0, #13.00000000
	mov	x0, x27
	mov	x1, x20
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x24, x25]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x24, x25]
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, x25]
	adrp	x8, #2404352
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2433024
	ldr	x0, [x8, #672]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldrsw	x23, [x8, #328]
	ldr	x8, [x24, x23]
	str	x0, [x24, x23]
	mov	x0, x8
	bl	imp_objc_release
	bl	sub_1c5378
	mov	x2, x0
	ldr	x0, [x24, x23]
	adrp	x8, #2424832
	ldr	x1, [x8, #3808]  // sel setCount:
	bl	imp_objc_msgSend
	bl	sub_1c7524
	ldr	x0, [x24, x23]
	adrp	x8, #2424832
	ldr	x1, [x8, #3568]  // sel setOffset:
	bl	imp_objc_msgSend
	ldr	x0, [x24, x23]
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	nop
	ldr	d0, #562984
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #408]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #480
	mov	x1, x24
	bl	imp_objc_initWeak
	adrp	x8, #2052096
	ldr	x8, [x8, #768]
	str	x8, [sp, #440]
	nop
	ldr	d0, #560192
	str	d0, [sp, #448]
	adr	x8, #4052
	nop
	adrp	x9, #2138112
	add	x9, x9, #2624
	stp	x8, x9, [sp, #456]
	add	x8, sp, #440
	add	x0, x8, #32
	add	x1, sp, #480
	str	x0, [sp, #208]
	bl	imp_objc_copyWeak
	ldr	x0, [x24, x23]
	adrp	x8, #2424832
	ldr	x1, [x8, #3824]  // sel setOnOffset:
	add	x2, sp, #440
	bl	imp_objc_msgSend
	adrp	x8, #2428928
	ldr	x0, [x8, #2656]
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2437120
	ldrsw	x21, [x8, #336]
	ldr	x8, [x24, x21]
	str	x0, [x24, x21]
	mov	x0, x8
	bl	imp_objc_release
	fmov	d0, #14.00000000
	mov	x0, x27
	ldr	x1, [sp, #344]
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x24, x21]
	ldr	x1, [sp, #336]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x24, x21]
	ldr	x1, [sp, #288]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, x21]
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	sub_1c7524
	adrp	x8, #2424832
	ldr	x1, [x8, #3816]  // sel showLevel:
	mov	x0, x24
	bl	imp_objc_msgSend
	str	x21, [sp, #376]
	adrp	x8, #2428928
	ldr	x0, [x8, #2848]
	adrp	x8, #2408448
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2150400  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #352]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #16.00000000
	mov	x0, x27
	ldr	x1, [sp, #344]
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #336]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	ldr	x1, [sp, #432]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #160]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2404352
	ldr	x19, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #16.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2052096
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #424]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, #4632515166703976448
	fmov	d0, x8
	ldr	x1, [sp, #416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #408]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2412544
	ldr	x3, [x8, #448]  // sel close
	mov	x0, x21
	ldr	x1, [sp, #400]
	mov	x2, x24
	mov	w4, #64
	bl	imp_objc_msgSend
	str	x21, [sp, #424]
	adrp	x8, #2428928
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	str	x0, [sp, #432]
	ldr	x8, [sp, #328]
	str	x8, [sp, #568]
	adrp	x0, #2273280  // str "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u043a\u043e\u043d\u0430\u0442"
	add	x0, x0, #2784
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2424832
	ldr	x20, [x8, #3336]  // sel caption:
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #416]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	str	x0, [sp, #576]
	ldr	x8, [sp, #320]
	str	x8, [sp, #584]
	adrp	x0, #2273280  // str "\u0412\u0437\u0430\u0438\u043c\u043e\u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0435: \u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u2014 \u0437\u0432\u0443\u043a, \u043f\u0435\u0440\u0435\u043d\u043e\u0441 \u2014 \u043f\u043e\u0434\u043d\u044f\u0442\u044c \u0438 \u0431\u0440\u043e\u0441\u0438\u0442\u044c, \u00ab\u041d\u0435\u0442\u00bb \u2014 \u043a\u0430\u0441\u0430\u043d\u0438\u044f \u043f\u0440\u043e\u0445\u043e\u0434\u044f\u0442 \u043d\u0430\u0441\u043a\u0432\u043e\u0437\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #400]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]
	str	x0, [sp, #592]
	ldr	x8, [sp, #312]
	str	x8, [sp, #600]
	adrp	x0, #2273280  // str "\u0413\u0434\u0435 \u043e\u043d\u0438 \u0445\u043e\u0434\u044f\u0442: \u043f\u043e\u0442\u044f\u043d\u0438 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443 \u0432\u0432\u0435\u0440\u0445 \u0438\u043b\u0438 \u0432\u043d\u0438\u0437, \u0434\u0432\u043e\u0439\u043d\u043e\u0435 \u043a\u0430\u0441\u0430\u043d\u0438\u0435 \u0432\u0435\u0440\u043d\u0451\u0442 \u043a\u0430\u043a \u0431\u044b\u043b\u043e"
	add	x0, x0, #2848
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #344]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]
	str	x0, [sp, #608]
	ldr	x8, [x24, x23]
	str	x8, [sp, #616]
	ldr	x8, [sp, #376]
	ldr	x8, [x24, x8]
	str	x8, [sp, #624]
	adrp	x0, #2273280  // str "\u0412\u043e\u043b\u043d\u0430 \u043f\u043e\u0434 \u043a\u043e\u043d\u0430\u0442\u0430\u043c\u0438"
	add	x0, x0, #2880
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #296]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	str	x0, [sp, #632]
	ldr	x8, [sp, #368]
	str	x8, [sp, #640]
	adrp	x0, #2273280  // str "\u0426\u0432\u0435\u0442 \u0432\u043e\u043b\u043d\u044b"
	add	x0, x0, #2912
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	str	x0, [sp, #648]
	adrp	x8, #2424832
	ldr	x1, [x8, #3832]  // sel waveColorRow
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	str	x0, [sp, #176]
	str	x0, [sp, #656]
	adrp	x0, #2191360  // str "\u0420\u0430\u0437\u043c\u0435\u0440"
	add	x0, x0, #1312
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	str	x0, [sp, #664]
	ldr	x8, [sp, #272]
	str	x8, [sp, #672]
	adrp	x0, #2273280  // str "\u0413\u0440\u043e\u043c\u043a\u043e\u0441\u0442\u044c \u0437\u0432\u0443\u043a\u0430"
	add	x0, x0, #2944
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	str	x0, [sp, #680]
	ldr	x8, [sp, #264]
	str	x8, [sp, #688]
	adrp	x0, #2273280  // str "\u0417\u0432\u0443\u043a \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438: \u0444\u0430\u0439\u043b \u0438\u043b\u0438 \u0437\u0432\u0443\u043a \u0438\u0437 \u0432\u0438\u0434\u0435\u043e \u0432 \u00ab\u0424\u043e\u0442\u043e\u00bb; \u0434\u043b\u0438\u043d\u043d\u0435\u0435 4 \u0441 \u2014 \u043e\u0431\u0440\u0435\u0436\u0435\u0448\u044c"
	add	x0, x0, #2976
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	str	x0, [sp, #696]
	ldr	x8, [sp, #256]
	str	x8, [sp, #704]
	adrp	x0, #2273280  // str "\u0412\u0430\u0440\u0438\u0430\u0446\u0438\u0438 \u0437\u0432\u0443\u043a\u0430: \u043a\u0430\u0436\u0434\u043e\u0435 \u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u0437\u0432\u0443\u0447\u0438\u0442 \u0447\u0443\u0442\u044c \u043f\u043e-\u0434\u0440\u0443\u0433\u043e\u043c\u0443"
	add	x0, x0, #3008
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	str	x0, [sp, #712]
	ldr	x8, [sp, #248]
	str	x8, [sp, #720]
	adrp	x0, #2273280  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 (\u043b\u0443\u0447\u0448\u0435 PNG \u0431\u0435\u0437 \u0444\u043e\u043d\u0430)"
	add	x0, x0, #3040
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	str	x0, [sp, #728]
	ldr	x8, [sp, #240]
	str	x8, [sp, #736]
	ldr	x8, [x24, x25]
	str	x8, [sp, #744]
	adrp	x0, #2273280  // str "\u041f\u0440\u0435\u0441\u0435\u0442\u044b: \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0438 \u0437\u0432\u0443\u043a \u0432\u043c\u0435\u0441\u0442\u0435. \u041d\u0430\u0436\u043c\u0438, \u0447\u0442\u043e\u0431\u044b \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c, \u0437\u0430\u0436\u043c\u0438, \u0447\u0442\u043e\u0431\u044b \u0443\u0434\u0430\u043b\u0438\u0442\u044c"
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	str	x0, [sp, #752]
	adrp	x8, #2424832
	ldr	x1, [x8, #3840]  // sel presetRow
	mov	x0, x24
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	str	x0, [sp, #56]
	str	x0, [sp, #760]
	adrp	x0, #2269184  // str "\u042d\u0444\u0444\u0435\u043a\u0442 \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438: \u0441\u0432\u043e\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 (PNG \u0431\u0435\u0437 \u0444\u043e\u043d\u0430) \u0432\u043c\u0435\u0441\u0442\u043e \u0441\u0435\u0440\u0434\u0435\u0447\u0435\u043a"
	add	x0, x0, #3104
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	str	x0, [sp, #768]
	ldr	x8, [sp, #232]
	str	x8, [sp, #776]
	adrp	x0, #2269184  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438: \u043d\u0430 \u043c\u0438\u0433 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u043d\u0430 \u044d\u0442\u0443 \u0438 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0435\u0442\u0441\u044f"
	add	x0, x0, #3136
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	mov	x0, x24
	mov	x1, x20
	str	x2, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	str	x0, [sp, #784]
	ldr	x8, [sp, #224]
	str	x8, [sp, #792]
	adrp	x0, #2269184  // str "\u041a\u0430\u043a \u0447\u0430\u0441\u0442\u043e \u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0444\u0440\u0430\u0437\u0443"
	add	x0, x0, #3168
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #800]
	ldr	x8, [sp, #304]
	str	x8, [sp, #808]
	ldr	x8, [sp, #200]
	ldr	x8, [x24, x8]
	str	x8, [sp, #816]
	adrp	x8, #2424832
	ldr	x21, [x8, #2632]
	adrp	x0, #2269184  // str "\u0424\u0440\u0430\u0437\u044b \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438 \u2014 \u0447\u0435\u0440\u0435\u0437 \u0437\u0430\u043f\u044f\u0442\u0443\u044e, \u0434\u043e %lu \u0448\u0442\u0443\u043a, \u043a\u0430\u0436\u0434\u0430\u044f \u0434\u043e %lu \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432. \u0421\u0435\u0439\u0447\u0430\u0441: %@"
	add	x0, x0, #3200
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_1cb890
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2158592  // str ", "
	add	x2, x2, #288
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	mov	w8, #16
	mov	w9, #12
	stp	x8, x0, [sp, #8]
	str	x9, [sp]
	mov	x0, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #824]
	ldr	x8, [sp, #216]
	str	x8, [sp, #832]
	ldr	x8, [sp, #424]
	str	x8, [sp, #840]
	adrp	x8, #2424832
	ldr	x0, [x8, #2592]
	add	x2, sp, #568
	ldr	x1, [sp, #384]
	mov	w3, #35
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	ldr	x0, [sp, #432]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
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
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #352]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	adrp	x8, #2404352
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x0, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2404352
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #12.00000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2404352
	ldr	x19, [x8, #1168]  // sel setCustomSpacing:afterView:
	fmov	d0, #20.00000000
	mov	x0, x20
	mov	x1, x19
	ldr	x2, [sp, #328]
	bl	imp_objc_msgSend
	fmov	d0, #22.00000000
	mov	x0, x20
	mov	x1, x19
	ldr	x2, [sp, #320]
	bl	imp_objc_msgSend
	fmov	d0, #22.00000000
	mov	x0, x20
	mov	x1, x19
	ldr	x2, [sp, #312]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #376]
	ldr	x2, [x24, x8]
	fmov	d0, #22.00000000
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2400256
	ldr	x19, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x20
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	str	x20, [sp, #432]
	adrp	x8, #2424832
	ldr	x0, [x8, #2824]
	ldr	x1, [sp, #392]
	bl	imp_objc_msgSend
	ldr	x25, [sp, #152]
	mov	x21, x0
	mov	x1, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2408448
	ldr	x1, [x8, #1904]  // sel setAlwaysBounceVertical:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2400256
	ldr	x19, [x8, #3032]  // sel addSubview:
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x19
	ldr	x2, [sp, #432]
	bl	imp_objc_msgSend
	adrp	x8, #2424832
	ldr	x8, [x8, #2712]
	str	x8, [sp, #352]
	adrp	x8, #2400256
	ldr	x23, [x8, #3328]  // sel topAnchor
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2400256
	ldr	x22, [x8, #3392]  // sel constraintEqualToAnchor:
	ldr	x0, [sp, #416]
	mov	x1, x22
	str	x2, [sp, #336]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]
	str	x0, [sp, #504]
	adrp	x8, #2400256
	ldr	x19, [x8, #3352]  // sel bottomAnchor
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [sp, #408]
	mov	x1, x22
	str	x2, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	str	x0, [sp, #512]
	adrp	x8, #2400256
	ldr	x27, [x8, #3344]  // sel leadingAnchor
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [sp, #400]
	mov	x1, x22
	str	x2, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	str	x0, [sp, #520]
	adrp	x8, #2400256
	ldr	x26, [x8, #3360]  // sel trailingAnchor
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [sp, #392]
	mov	x1, x22
	str	x2, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	str	x0, [sp, #528]
	ldr	x0, [sp, #432]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]
	adrp	x8, #2408448
	ldr	x22, [x8, #1952]  // sel contentLayoutGuide
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2400256
	ldr	x23, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #28.00000000
	ldr	x0, [sp, #376]
	mov	x1, x23
	str	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	str	x0, [sp, #536]
	ldr	x0, [sp, #432]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	fmov	d0, #-24.00000000
	ldr	x0, [sp, #360]
	mov	x1, x23
	str	x2, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	str	x0, [sp, #544]
	ldr	x0, [sp, #432]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2408448
	ldr	x22, [x8, #1960]  // sel frameLayoutGuide
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, #20.00000000
	mov	x0, x25
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #552]
	ldr	x0, [sp, #432]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #-20.00000000
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #560]
	adrp	x8, #2424832
	ldr	x0, [x8, #2592]
	add	x2, sp, #504
	ldr	x1, [sp, #384]
	mov	w3, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #352]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #360]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #376]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #392]
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #400]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #408]
	bl	imp_objc_release
	ldr	x0, [sp, #296]
	bl	imp_objc_release
	ldr	x0, [sp, #336]
	bl	imp_objc_release
	ldr	x0, [sp, #344]
	bl	imp_objc_release
	ldr	x0, [sp, #416]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #432]
	bl	imp_objc_release
	ldr	x0, [sp, #424]
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_destroyWeak
	add	x0, sp, #480
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #304]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #368]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	ldr	x0, [sp, #312]
	bl	imp_objc_release
	ldr	x0, [sp, #320]
	bl	imp_objc_release
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2048000
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1d89a8
	add	sp, sp, #1232
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1d89a8:
	bl	imp___stack_chk_fail
	b	L1d89bc
	b	L1d89bc
	b	L1d89bc
	b	L1d89bc
L1d89bc:
	mov	x19, x0
	ldr	x0, [sp, #208]
	bl	imp_objc_destroyWeak
	add	x0, sp, #480
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d8aa8 CLDKonataSettingsController -showLevel: v24@0:8d16
CLDKonataSettingsController_showLevel__1d8aa8:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	v8.16b, v0.16b
	mov	x19, x0
	fabs	d0, d0
	fcvtas	x25, d0
	cmp	x25, #1
	b.gt	L1d8b0c
	adrp	x0, #2269184  // str "\u043f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e: \u0447\u0443\u0442\u044c \u0432\u044b\u0448\u0435 \u0442\u0430\u0431\u0431\u0430\u0440\u0430"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w25, #0
	mov	w23, #0
	mov	w24, #0
	mov	w26, #1
	b	L1d8b9c
L1d8b0c:
	adrp	x8, #2424832
	ldr	x22, [x8, #2632]
	adrp	x0, #2269184  // str "%@ \u043d\u0430 %ld pt"
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fcmp	d8, #0.0
	b.pl	L1d8b50
	adrp	x0, #2269184  // str "\u0432\u044b\u0448\u0435"
	add	x0, x0, #3296
	bl	sub_38ac0
	mov	x21, x0
	mov	w24, #0
	mov	w23, #1
	b	L1d8b68
L1d8b50:
	adrp	x0, #2269184  // str "\u043d\u0438\u0436\u0435"
	add	x0, x0, #3328
	bl	sub_38ac0
	mov	x21, x0
	mov	w23, #0
	mov	w24, #1
L1d8b68:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2404352
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x0, x25, [sp]
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w26, #0
	mov	w25, #1
L1d8b9c:
	adrp	x8, #2433024
	ldrsw	x8, [x8, #336]
	ldr	x0, [x19, x8]
	adrp	x8, #2400256
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	cbnz	w25, L1d8bf0
	cbnz	w24, L1d8bfc
L1d8bc0:
	cbnz	w23, L1d8c08
L1d8bc4:
	cbnz	w25, L1d8c14
L1d8bc8:
	cbz	w26, L1d8c20
L1d8bcc:
	mov	x0, x22
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	b	imp_objc_release
L1d8bf0:
	mov	x0, x22
	bl	imp_objc_release
	cbz	w24, L1d8bc0
L1d8bfc:
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L1d8bc4
L1d8c08:
	mov	x0, x21
	bl	imp_objc_release
	cbz	w25, L1d8bc8
L1d8c14:
	mov	x0, x20
	bl	imp_objc_release
	cbnz	w26, L1d8bcc
L1d8c20:
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #112
	ret

// @function 1d8c40 CLDKonataSettingsController -pills:action: @32@0:8@16:24
CLDKonataSettingsController_pills_action__1d8c40:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x3
	mov	x21, x2
	mov	x20, x0
	adrp	x8, #2424832
	ldr	x22, [x8, #2640]
	adrp	x8, #2400256
	ldr	x23, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2424832
	ldr	x0, [x8, #2784]
	adrp	x8, #2400256
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2048000
	ldr	x8, [x8, #760]
	str	x8, [sp]
	nop
	ldr	d0, #555564
	str	d0, [sp, #8]
	adr	x8, #228
	nop
	adrp	x9, #2134016
	add	x9, x9, #2672
	stp	x8, x9, [sp, #16]
	stp	x22, x20, [sp, #32]
	stp	x0, x19, [sp, #48]
	adrp	x8, #2408448
	ldr	x23, [x8, #2120]  // sel enumerateObjectsUsingBlock:
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	mov	x2, sp
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2424832
	ldr	x0, [x8, #3040]
	bl	imp_objc_alloc
	adrp	x8, #2404352
	ldr	x1, [x8, #1136]  // sel initWithArrangedSubviews:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #1144]  // sel setAxis:
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2404352
	ldr	x1, [x8, #1152]  // sel setSpacing:
	fmov	d0, #8.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2408448
	ldr	x1, [x8, #2184]  // sel setDistribution:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function 1d9098 CLDKonataSettingsController -showStatus: v24@0:8@16
CLDKonataSettingsController_showStatus__1d9098:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2138112  // str "konata.sound"
	add	x0, x0, #2784
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	adrp	x8, #2179072  // str "\u0441\u0432\u043e\u0439"
	add	x8, x8, #1408
	adrp	x9, #2265088  // str "\u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0439"
	add	x9, x9, #3360
	cmp	x21, #0
	csel	x0, x9, x8, eq
	bl	sub_38ac0
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2138112  // str "konata.image"
	add	x0, x0, #2816
	bl	sub_1c42fc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	adrp	x8, #2183168  // str "\u0441\u0432\u043e\u044f"
	add	x8, x8, #2336
	adrp	x9, #2265088  // str "\u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u0430\u044f"
	add	x9, x9, #3392
	cmp	x22, #0
	csel	x0, x9, x8, eq
	bl	sub_38ac0
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2420736
	ldr	x24, [x8, #2632]
	adrp	x0, #2265088  // str "\u0421\u0435\u0439\u0447\u0430\u0441: \u0437\u0432\u0443\u043a %@, \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 %@%@"
	add	x0, x0, #3424
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1d91a4
	adrp	x8, #2396160
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2142208  // str "\n"
	add	x0, x0, #1024
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w26, #1
	b	L1d91b0
L1d91a4:
	mov	w26, #0
	adrp	x25, #2138112  // str ""
	add	x25, x25, #2368
L1d91b0:
	adrp	x8, #2400256
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x22, x25, [sp, #8]
	str	x21, [sp]
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2428928
	ldrsw	x8, [x8, #332]
	ldr	x0, [x20, x8]
	adrp	x8, #2396160
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	cbz	w26, L1d9208
	mov	x0, x25
	bl	imp_objc_release
L1d9208:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	b	imp_objc_release

// @function 1d9240 CLDKonataSettingsController -sizeDone: v24@0:8@16
CLDKonataSettingsController_sizeDone__1d9240:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	adrp	x8, #2420736
	ldr	x20, [x8, #2568]
	adrp	x8, #2396160
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2420736
	ldr	x21, [x8, #2576]
	adrp	x8, #2404352
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	fmov	s0, #20.00000000
	fmul	s0, s8, s0
	frinta	s0, s0
	fcvt	d0, s0
	fmov	d1, #20.00000000
	fdiv	d0, d0, d1
	adrp	x8, #2396160
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2138112  // str "konata.size"
	add	x3, x3, #2176
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 1d9320 CLDKonataSettingsController -volumeDone: v24@0:8@16
CLDKonataSettingsController_volumeDone__1d9320:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	adrp	x8, #2420736
	ldr	x20, [x8, #2568]
	adrp	x8, #2396160
	ldr	x21, [x8, #2720]  // sel shared
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2420736
	ldr	x21, [x8, #2576]
	adrp	x8, #2404352
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2408448
	ldr	x1, [x8, #992]  // sel numberWithFloat:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2138112  // str "konata.volume"
	add	x3, x3, #2080
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	sub_1c452c

// @function 1d93f0 CLDKonataSettingsController -soundPill: v24@0:8@16
CLDKonataSettingsController_soundPill__1d93f0:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	sub	x0, x29, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2400256
	ldr	x21, [x8, #256]  // sel tag
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1d94a4
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1d951c
	adrp	x8, #2043904
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #553444
	str	d0, [sp, #16]
	adr	x8, #472
	nop
	adrp	x9, #2048000
	add	x9, x9, #288
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	sub	x1, x29, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x2, sp, #8
	mov	x0, x20
	mov	w1, #1
	mov	x3, #0
	bl	sub_1d24c8
	b	L1d94f0
L1d94a4:
	adrp	x8, #2043904
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	nop
	ldr	d0, #553356
	str	d0, [sp, #56]
	adr	x8, #304
	nop
	adrp	x9, #2048000
	add	x9, x9, #288
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x21, x8, #32
	sub	x1, x29, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #48
	mov	x0, x20
	bl	sub_1ce98c
L1d94f0:
	mov	x0, x21
	bl	imp_objc_destroyWeak
L1d94f8:
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret
L1d951c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L1d9538
	bl	sub_1c452c
	b	L1d94f8
L1d9538:
	adrp	x0, #2265088  // str "sound."
	add	x0, x0, #928
	bl	sub_1ce6d4
	adrp	x8, #2420736
	ldr	x0, [x8, #2568]
	adrp	x8, #2396160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2138112  // str ""
	add	x2, x2, #2368
	adrp	x3, #2138112  // str "konata.sound"
	add	x3, x3, #2784
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #2265088  // str "\u0412\u0435\u0440\u043d\u0443\u043b \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0439 \u0437\u0432\u0443\u043a"
	add	x0, x0, #3456
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1d94f8
	b	L1d95c4
L1d95c4:
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L1d95d8
	mov	x19, x0
L1d95d8:
	sub	x0, x29, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d968c CLDKonataSettingsController -imagePill: v24@0:8@16
CLDKonataSettingsController_imagePill__1d968c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2400256
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1d971c
	bl	sub_1d0a00
	adrp	x0, #2265088  // str "\u0412\u0435\u0440\u043d\u0443\u043b \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u0443\u044e \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"
	add	x0, x0, #3488
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x1, [x8, #3640]  // sel refreshPreview
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L1d9778
L1d971c:
	adrp	x8, #2043904
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #552724
	str	d0, [sp, #8]
	adr	x8, #144
	nop
	adrp	x9, #2048000
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x21, x8, #32
	add	x1, sp, #40
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x2, sp
	mov	x0, x20
	mov	w1, #0
	mov	x3, #0
	bl	sub_1d24c8
	mov	x0, x21
	bl	imp_objc_destroyWeak
L1d9778:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L1d97b0
	mov	x19, x0
L1d97b0:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d983c CLDKonataSettingsController -phrasePill: v24@0:8@16
CLDKonataSettingsController_phrasePill__1d983c:
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2400256
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1d98fc
	adrp	x8, #2420736
	ldr	x0, [x8, #2568]
	adrp	x8, #2396160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2043904
	ldr	x8, [x8, #776]
	ldr	x2, [x8]
	adrp	x8, #2396160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2265088  // str "konata.phrases"
	add	x3, x3, #3520
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x0, #2265088  // str "\u0412\u0435\u0440\u043d\u0443\u043b \u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0435 \u0444\u0440\u0430\u0437\u044b"
	add	x0, x0, #3552
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1d9a04
L1d98fc:
	add	x0, sp, #40
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2420736
	ldr	x22, [x8, #2728]
	adrp	x0, #2265088  // str "\u0424\u0440\u0430\u0437\u044b \u043a\u043e\u043d\u0430\u0442"
	add	x0, x0, #3584
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2265088  // str "\u043c\u0443\u0440, \u043d\u044f~, \u043f\u0440\u0438\u0432\u0435\u0442!"
	add	x0, x0, #3616
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1cb890
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2154496  // str ", "
	add	x2, x2, #288
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2043904
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #552128
	str	d0, [sp, #8]
	adr	x8, #200
	nop
	adrp	x9, #2048000
	add	x9, x9, #288
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x25, x8, #32
	add	x1, sp, #40
	mov	x0, x25
	bl	imp_objc_copyWeak
	adrp	x8, #2396160
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	mov	x6, sp
	mov	x0, x22
	mov	x2, x20
	mov	x3, x21
	mov	x4, x23
	mov	x5, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_destroyWeak
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
L1d9a04:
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
	mov	x0, x25
	bl	imp_objc_destroyWeak
	b	L1d9a3c
	mov	x19, x0
L1d9a3c:
	add	x0, sp, #40
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1d9e78 CLDKonataSettingsController -tapImagePill: v24@0:8@16
CLDKonataSettingsController_tapImagePill__1d9e78:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	sub	x0, x29, #56
	mov	x1, x20
	bl	imp_objc_initWeak
	adrp	x8, #2400256
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1d9f64
	adrp	x0, #2265088  // str "tap."
	add	x0, x0, #3712
	bl	sub_1ce6d4
	adrp	x8, #2420736
	ldr	x0, [x8, #2568]
	adrp	x8, #2396160
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #2138112  // str ""
	add	x2, x2, #2368
	adrp	x3, #2265088  // str "konata.tapImage"
	add	x3, x3, #3744
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4648960
	ldr	x0, [x8, #2584]
	str	xzr, [x8, #2584]
	bl	imp_objc_release
	adrp	x8, #4648960
	strb	wzr, [x8, #2592]
	adrp	x0, #2265088  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438 \u0443\u0431\u0440\u0430\u043d\u0430"
	add	x0, x0, #3776
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2416640
	ldr	x1, [x8, #3592]  // sel showStatus:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1d9ff8
L1d9f64:
	adrp	x22, #2043904
	ldr	x22, [x22, #768]
	str	x22, [sp, #48]
	nop
	ldr	d8, #550604
	str	d8, [sp, #56]
	adr	x8, #212
	nop
	adrp	x9, #2048000
	add	x9, x9, #288
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x21, x8, #32
	sub	x1, x29, #56
	mov	x0, x21
	bl	imp_objc_copyWeak
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #244
	nop
	adrp	x9, #2113536
	add	x9, x9, #1488
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	sub	x1, x29, #56
	mov	x0, x22
	bl	imp_objc_copyWeak
	add	x2, sp, #48
	add	x3, sp, #8
	mov	x0, x20
	mov	w1, #0
	bl	sub_1d24c8
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
L1d9ff8:
	sub	x0, x29, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L1da03c
	mov	x19, x0
L1da03c:
	sub	x0, x29, #56
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1da3f0 CLDKonataSettingsController -varyChanged: v24@0:8@16
CLDKonataSettingsController_varyChanged__1da3f0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	adrp	x8, #2416640
	ldr	x20, [x8, #2720]
	adrp	x8, #2392064
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x0, [x8, #2568]
	adrp	x8, #2392064
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #1528]  // sel selectedSegmentIndex
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2392064
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #2260992  // str "konata.soundVary"
	add	x3, x3, #2688
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1da4b0 CLDKonataSettingsController -waveChanged: v24@0:8@16
CLDKonataSettingsController_waveChanged__1da4b0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	adrp	x8, #2416640
	ldr	x20, [x8, #2720]
	adrp	x8, #2392064
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x0, [x8, #2568]
	adrp	x8, #2392064
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2416640
	ldr	x21, [x8, #2576]
	adrp	x8, #2412544
	ldr	x1, [x8, #1528]  // sel selectedSegmentIndex
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x19, #0
	cset	w2, eq
	adrp	x8, #2392064
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2260992  // str "konata.wave"
	add	x3, x3, #544
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1da5a4 CLDKonataSettingsController -refreshPreview v16@0:8
CLDKonataSettingsController_refreshPreview_1da5a4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2424832
	ldrsw	x22, [x8, #328]
	ldr	x0, [x0, x22]
	adrp	x8, #2392064
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, x22]
	adrp	x8, #2412544
	ldr	x21, [x8, #3808]  // sel setCount:
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	adrp	x8, #2396160
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x21
	mov	x2, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1da618 CLDKonataSettingsController -touchChanged: v24@0:8@16
CLDKonataSettingsController_touchChanged__1da618:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	adrp	x8, #2416640
	ldr	x20, [x8, #2720]
	adrp	x8, #2392064
	ldr	x21, [x8, #3184]  // sel new
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x0, [x8, #2568]
	adrp	x8, #2392064
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2416640
	ldr	x21, [x8, #2576]
	adrp	x8, #2412544
	ldr	x1, [x8, #1528]  // sel selectedSegmentIndex
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2396160
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2134016  // str "konata.touch"
	add	x3, x3, #2752
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1da708 CLDKonataSettingsController -countChanged: v24@0:8@16
CLDKonataSettingsController_countChanged__1da708:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2412544
	ldr	x1, [x8, #1528]  // sel selectedSegmentIndex
	mov	x0, x2
	bl	imp_objc_msgSend
	add	x20, x0, #1
	adrp	x8, #2424832
	ldrsw	x8, [x8, #328]
	ldr	x0, [x19, x8]
	adrp	x8, #2412544
	ldr	x1, [x8, #3808]  // sel setCount:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2416640
	ldr	x0, [x8, #2720]
	adrp	x8, #2392064
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2416640
	ldr	x0, [x8, #2568]
	adrp	x8, #2392064
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2416640
	ldr	x0, [x8, #2576]
	adrp	x8, #2396160
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2134016  // str "konata.count"
	add	x3, x3, #2112
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1da7ec CLDKonataSettingsController -close v16@0:8
CLDKonataSettingsController_close_1da7ec:
	adrp	x8, #2396160
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #1
	mov	x3, #0
	b	imp_objc_msgSend

// @function 1da800 CLDKonataSettingsController -.cxx_destruct v16@0:8
CLDKonataSettingsController__cxx_destruct_1da800:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2424832
	ldrsw	x8, [x8, #316]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2424832
	ldrsw	x8, [x8, #320]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2424832
	ldrsw	x8, [x8, #324]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2424832
	ldrsw	x8, [x8, #332]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2424832
	ldrsw	x8, [x8, #336]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #2424832
	ldrsw	x8, [x8, #328]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
