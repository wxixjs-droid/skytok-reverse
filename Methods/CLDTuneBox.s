// @function 69fac CLDTuneBox -initWithChoice:sliders: @32@0:8@16@24
CLDTuneBox_initWithChoice_sliders__69fac:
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
	mov	x19, x3
	mov	x20, x2
	mov	x21, x0
	adrp	x8, #3551232
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #3928064
	ldr	x8, [x8, #1400]
	stp	x21, x8, [sp, #272]
	adrp	x8, #3899392
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3547136
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #272
	bl	imp_objc_msgSendSuper2
	mov	x21, x0
	cbz	x0, L6a558
	adrp	x8, #3923968
	ldr	x0, [x8, #2640]
	adrp	x8, #3899392
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2504]
	add	x0, x21, x8
	mov	x1, x20
	bl	imp_objc_storeStrong
	adrp	x24, #3899392
	cbz	x22, L6a08c
	ldr	x1, [x24, #3032]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L6a08c:
	str	x22, [sp, #8]
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2508]
	add	x0, x21, x8
	mov	x1, x19
	bl	imp_objc_storeStrong
	adrp	x20, #3923968
	ldr	x0, [x20, #2784]
	adrp	x8, #3899392
	ldr	x19, [x8, #3920]  // sel array
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3928064
	ldrsw	x9, [x8, #2512]
	ldr	x8, [x21, x9]
	str	x9, [sp, #48]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #2784]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3928064
	ldrsw	x9, [x8, #2516]
	ldr	x8, [x21, x9]
	str	x9, [sp, #40]
	str	x0, [x21, x9]
	mov	x0, x8
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	str	x23, [sp]
	mov	x0, x23
	bl	imp_objc_retain
	adrp	x8, #3899392
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #256
	stp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #184]
	cbz	x0, L6a4dc
	adrp	x8, #3547136
	ldr	x8, [x8, #520]
	ldr	x9, [sp, #224]
	ldr	x9, [x9]
	str	x9, [sp, #32]
	ldr	d8, [x8]
	fmov	d9, #14.00000000
	fmov	s10, #1.00000000
L6a16c:
	mov	x23, #0
	adrp	x8, #3899392
	ldr	x9, [x8, #3184]  // sel new
	nop
	ldr	x8, [x8, #3232]
	stp	x8, x9, [sp, #168]
	adrp	x8, #3899392
	ldr	x9, [x8, #3056]  // sel setFont:
	nop
	ldr	x8, [x8, #3240]
	stp	x8, x9, [sp, #152]
	adrp	x8, #3899392
	ldr	x9, [x8, #3072]  // sel setTextColor:
	ldr	x10, [x24, #3032]
	nop
	ldr	x8, [x8, #3936]
	stp	x8, x10, [sp, #192]
	adrp	x8, #3899392
	ldr	x26, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3907584
	ldr	x28, [x8, #2872]  // sel floatValue
	nop
	ldr	x8, [x8, #2144]
	stp	x8, x9, [sp, #136]
	adrp	x8, #3907584
	ldr	x9, [x8, #2152]  // sel setMaximumValue:
	adrp	x8, #3899392
	ldr	x8, [x8, #2800]  // sel objectForKey:
	stp	x8, x9, [sp, #120]
	adrp	x8, #3899392
	ldr	x9, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #3907584
	ldr	x8, [x8, #2160]  // sel setValue:
	stp	x8, x9, [sp, #104]
	adrp	x8, #3899392
	ldr	x9, [x8, #3096]  // sel accentBright
	adrp	x8, #3907584
	ldr	x8, [x8, #2168]  // sel setMinimumTrackTintColor:
	stp	x8, x9, [sp, #88]
	adrp	x8, #3907584
	ldr	x9, [x8, #2880]  // sel moved:
	adrp	x8, #3903488
	ldr	x8, [x8, #80]  // sel addTarget:action:forControlEvents:
	stp	x8, x9, [sp, #72]
	adrp	x8, #3907584
	ldr	x8, [x8, #2888]  // sel done:
	str	x8, [sp, #64]
L6a228:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	ldr	x9, [sp, #32]
	cmp	x8, x9
	b.eq	L6a244
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L6a244:
	ldr	x8, [sp, #216]
	ldr	x22, [x8, x23, lsl #3]
	adrp	x8, #3923968
	ldr	x0, [x8, #2656]
	ldr	x24, [sp, #176]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x27
	ldr	x1, [sp, #168]
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #160]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x25, x27
	mov	x0, x27
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #144]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #200]
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp, #48]
	ldr	x0, [x21, x8]
	ldr	x1, [sp, #192]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3923968
	ldr	x0, [x8, #3592]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	mov	x1, x26
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x26
	mov	w2, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3923968
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x22
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x27
	ldr	x1, [sp, #120]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #112]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	v0.16b, v10.16b
	cbz	w0, L6a400
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
L6a400:
	mov	x0, x20
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x27, x25
	mov	x0, x25
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	ldr	x1, [sp, #88]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	ldp	x24, x3, [sp, #72]
	mov	x1, x24
	mov	x2, x21
	mov	w4, #4096
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	ldr	x3, [sp, #64]
	mov	w4, #192
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #200]
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x8, [sp, #40]
	ldr	x0, [x21, x8]
	ldr	x1, [sp, #192]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x23, x23, #1
	ldr	x8, [sp, #184]
	cmp	x23, x8
	b.lo	L6a228
	add	x2, sp, #208
	sub	x3, x29, #256
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x24, #3899392
	str	x0, [sp, #184]
	cbnz	x0, L6a16c
L6a4dc:
	ldr	x20, [sp, #24]
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3907584
	ldr	x1, [x8, #2312]  // sel label
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x22, [sp, #8]
	cmp	x22, #0
	mov	w8, #48
	csel	x19, xzr, x8, eq
	adrp	x8, #3899392
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	w8, #58
	madd	x8, x0, x8, x19
	ucvtf	d3, x8
	adrp	x8, #3907584
	ldr	x1, [x8, #1168]  // sel setBounds:
	mov	x8, #4644337115725824000
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retain
	mov	x0, x27
	bl	imp_objc_release
	ldr	x23, [sp]
L6a558:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3547136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L6a5b4
	mov	x0, x21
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
L6a5b4:
	bl	imp___stack_chk_fail

// @function 6a5b8 CLDTuneBox -label v16@0:8
CLDTuneBox_label_6a5b8:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x8, #3928064
	ldrsw	x25, [x8, #2516]
	ldr	x0, [x0, x25]
	adrp	x22, #3899392
	ldr	x1, [x22, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L6a7b4
	mov	x20, #0
	adrp	x8, #3928064
	ldrsw	x9, [x8, #2508]
	adrp	x8, #3899392
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #3907584
	ldr	x8, [x8, #2208]  // sel value
	stp	x8, x9, [sp, #64]
	adrp	x8, #3903488
	ldr	x9, [x8, #352]  // sel stringWithFormat:
	adrp	x8, #3899392
	ldr	x8, [x8, #3192]  // sel setText:
	stp	x8, x9, [sp, #48]
	ldr	x9, [x22, #3520]
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2512]
	stp	x8, x9, [sp, #32]
	str	x25, [sp, #24]
L6a640:
	adrp	x23, #3923968
	ldr	x8, [x23, #2632]
	str	x8, [sp, #80]
	ldr	x24, [sp, #72]
	ldr	x0, [x19, x24]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x23, [x23, #2632]
	ldr	x0, [x19, x24]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x21
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, x25]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	fcvt	d0, s0
	str	d0, [sp]
	mov	x0, x23
	ldr	x27, [sp, #56]
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x28, x0, [sp]
	ldr	x0, [sp, #80]
	mov	x1, x27
	adrp	x2, #3665920  // str "%@: %@"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x0, [x19, x8]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #48]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	ldr	x25, [sp, #24]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	add	x20, x20, #1
	ldr	x0, [x19, x25]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.lo	L6a640
L6a7b4:
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret

// @function 6a7d4 CLDTuneBox -moved: v24@0:8@16
CLDTuneBox_moved__6a7d4:
	adrp	x8, #3907584
	ldr	x1, [x8, #2312]  // sel label
	b	imp_objc_msgSend

// @function 6a7e0 CLDTuneBox -done: v24@0:8@16
CLDTuneBox_done__6a7e0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2516]
	ldr	x0, [x21, x8]
	adrp	x8, #3903488
	ldr	x1, [x8, #3840]  // sel indexOfObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.eq	L6a920
	mov	x22, x0
	adrp	x8, #3923968
	ldr	x0, [x8, #2568]
	adrp	x8, #3899392
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3923968
	ldr	x23, [x8, #2576]
	adrp	x8, #3907584
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	w8, #1120403456
	fmov	s1, w8
	fmul	s0, s0, s1
	frinta	s0, s0
	fcvt	d0, s0
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fdiv	d0, d0, d1
	adrp	x8, #3899392
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2508]
	ldr	x0, [x21, x8]
	adrp	x8, #3899392
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3899392
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x20
	mov	x2, x23
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L6a920:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 6a938 CLDTuneBox -layoutSubviews v16@0:8
CLDTuneBox_layoutSubviews_6a938:
	sub	sp, sp, #176
	stp	d15, d14, [sp, #16]
	stp	d13, d12, [sp, #32]
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	adrp	x8, #3928064
	ldr	x8, [x8, #1400]
	stp	x0, x8, [sp]
	adrp	x8, #3903488
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #3899392
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2504]
	ldr	x0, [x19, x8]
	adrp	x22, #3899392
	cbz	x0, L6a9d8
	ldr	x1, [x22, #3120]
	mov	x8, #4630544841867001856
	fmov	d3, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x8, #4631952216750555136
	fmov	d9, x8
	b	L6a9dc
L6a9d8:
	fmov	d9, xzr
L6a9dc:
	adrp	x8, #3928064
	ldrsw	x25, [x8, #2516]
	ldr	x0, [x19, x25]
	adrp	x23, #3899392
	ldr	x1, [x23, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L6aacc
	mov	x20, #0
	fmov	d0, #-4.00000000
	fadd	d10, d8, d0
	adrp	x8, #3928064
	ldrsw	x26, [x8, #2512]
	adrp	x8, #3899392
	ldr	x21, [x8, #3632]  // sel objectAtIndexedSubscript:
	ldr	x22, [x22, #3120]
	ldr	x23, [x23, #3520]
	fmov	d11, #2.00000000
	fmov	d12, #18.00000000
	fmov	d15, #20.00000000
	fmov	d13, #30.00000000
	mov	x27, #4633359591634108416
L6aa30:
	ldr	x0, [x19, x26]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	mov	v0.16b, v11.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	fadd	d14, d9, d15
	ldr	x0, [x19, x25]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, xzr
	mov	x1, x22
	mov	v1.16b, v14.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, x27
	fadd	d9, d9, d0
	add	x20, x20, #1
	ldr	x0, [x19, x25]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x20, x0
	b.lo	L6aa30
L6aacc:
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	ldp	d13, d12, [sp, #32]
	ldp	d15, d14, [sp, #16]
	add	sp, sp, #176
	ret

// @function 6aafc CLDTuneBox -.cxx_destruct v16@0:8
CLDTuneBox__cxx_destruct_6aafc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2508]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2516]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2512]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3928064
	ldrsw	x8, [x8, #2504]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
