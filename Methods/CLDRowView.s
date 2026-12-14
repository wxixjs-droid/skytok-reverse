// @function 4dad8 CLDRowView -initWithSymbol:title:subtitle:trailing: @48@0:8@16@24@32q40
CLDRowView_initWithSymbol_title_subtitle_trailing__4dad8:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x22, x5
	mov	x20, x4
	mov	x21, x3
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #4046848
	ldr	x8, [x8, #1288]
	stp	x23, x8, [sp, #48]
	adrp	x8, #4018176
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3665920
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	add	x0, sp, #48
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, L4dd44
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2124]
	str	x22, [x20, x8]
	adrp	x8, #4018176
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x9, [x8, #2128]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4042752
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc_init
	adrp	x8, #4046848
	ldrsw	x21, [x8, #2132]
	ldr	x8, [x20, x21]
	str	x0, [x20, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x21]
	adrp	x8, #4022272
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x20, x21]
	adrp	x8, #4022272
	ldr	x27, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x20, x21]
	adrp	x8, #4018176
	ldr	x21, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x0, [x8, #3536]
	bl	imp_objc_alloc
	adrp	x8, #4026368
	ldr	x1, [x8, #1256]  // sel initWithSymbol:soft:
	mov	x2, x19
	mov	w3, #0
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x23, [x8, #2136]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x20, x23]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldr	x0, [x8, #3376]
	adrp	x8, #4018176
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4046848
	ldrsw	x26, [x8, #2140]
	ldr	x8, [x20, x26]
	str	x0, [x20, x26]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x26]
	adrp	x8, #4018176
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x2, [x20, x26]
	adrp	x8, #4026368
	ldr	x1, [x8, #216]  // sel insertSublayer:atIndex:
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4018176
	ldr	x26, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	str	x22, [sp, #40]
	str	x19, [sp, #24]
	cbz	x0, L4dd4c
	ldr	x23, [x8, #2664]
	adrp	x8, #4042752
	ldr	x0, [x8, #2840]
	adrp	x8, #4022272
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #19.00000000
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	mov	x0, x23
	mov	x2, x19
	mov	x3, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	bl	imp_objc_release
	b	L4dd50
L4dd44:
	mov	x27, x24
	b	L4e0ec
L4dd4c:
	mov	x22, #0
L4dd50:
	adrp	x8, #4042752
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	adrp	x8, #4018176
	ldr	x1, [x8, #3088]  // sel initWithImage:
	str	x1, [sp, #8]
	str	x22, [sp, #32]
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x23, [x8, #2144]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x23]
	adrp	x8, #4018176
	ldr	x1, [x8, #3016]  // sel setContentMode:
	str	x1, [sp, #16]
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [x20, x23]
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x20, x23]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x23, #4042752
	ldr	x0, [x23, #2640]
	adrp	x8, #4026368
	ldr	x27, [x8, #1264]  // sel styled:
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x23, #2640]
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	nop
	ldr	x0, [x23, #2656]
	adrp	x8, #4018176
	ldr	x24, [x8, #3184]  // sel new
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x22, [x8, #2148]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	adrp	x8, #4018176
	ldr	x25, [x8, #3192]  // sel setText:
	mov	x1, x25
	mov	x28, x19
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x23, [x8, #2152]
	ldr	x8, [x20, x23]
	str	x0, [x20, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x23]
	mov	x1, x25
	mov	x2, x27
	bl	imp_objc_msgSend
	ldr	x2, [x20, x22]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, L4dec8
	ldr	x2, [x20, x23]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
L4dec8:
	adrp	x25, #4022272
	ldr	x22, [sp, #40]
	cmp	x22, #3
	b.ne	L4df30
	adrp	x8, #4042752
	ldr	x0, [x8, #3544]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x22, [x8, #2156]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	adrp	x8, #4026368
	ldr	x3, [x8, #1272]  // sel toggleChanged
	ldr	x1, [x25, #80]
	mov	x2, x20
	mov	w4, #4096
	bl	imp_objc_msgSend
	ldr	x2, [x20, x22]
	ldr	x22, [sp, #40]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
L4df30:
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x19, [sp, #24]
	cbz	x0, L4df54
	adrp	x8, #4026368
	ldr	x1, [x8, #1280]  // sel cldEnsureInfo
	mov	x0, x20
	bl	imp_objc_msgSend
L4df54:
	cmp	x22, #2
	b.ne	L4dfb0
	adrp	x8, #4042752
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x22, [x8, #2160]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	adrp	x8, #4018176
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x2, [x20, x22]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x23, #4042752
	b	L4dfc0
L4dfb0:
	sub	x8, x22, #1
	cmp	x8, #1
	adrp	x23, #4042752
	b.hi	L4e048
L4dfc0:
	adrp	x8, #4042752
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x22, x0
	adrp	x8, #4042752
	ldr	x0, [x8, #2664]
	adrp	x8, #4018176
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #3784704  // str "chevron.right"
	add	x2, x2, #1536
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	ldr	x1, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldrsw	x22, [x8, #2164]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x20, x22]
	ldr	x1, [sp, #16]
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x2, [x20, x22]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
L4e048:
	ldr	x0, [x23, #2744]
	bl	imp_objc_alloc_init
	adrp	x8, #4042752
	ldrsw	x22, [x8, #2168]
	ldr	x8, [x20, x22]
	str	x0, [x20, x22]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x2, [x20, x22]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x3, [x8, #1288]  // sel touchDown
	ldr	x21, [x25, #80]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x20
	mov	w4, #1
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x3, [x8, #1296]  // sel touchUp
	mov	x0, x20
	mov	x1, x21
	mov	x2, x20
	mov	w4, #448
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x3, [x8, #1304]  // sel fire
	mov	x0, x20
	mov	x1, x21
	mov	x2, x20
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x1, [x8, #832]  // sel applyTheme
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x25, x28
L4e0ec:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret

// @function 4e128 CLDRowView -cldEnsureInfo v16@0:8
CLDRowView_cldEnsureInfo_4e128:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #4042752
	ldrsw	x23, [x8, #2172]
	ldr	x8, [x0, x23]
	cbz	x8, L4e160
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L4e160:
	mov	x19, x0
	adrp	x8, #4038656
	ldr	x0, [x8, #2848]
	adrp	x8, #4018176
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x20, [x19, x23]
	adrp	x8, #4038656
	ldr	x21, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #4018176
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #14.00000000
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3780608  // str "info.circle"
	add	x2, x2, #1568
	mov	x0, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4042752
	ldrsw	x20, [x8, #2176]
	ldr	x0, [x19, x20]
	adrp	x8, #4014080
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L4e24c
	ldr	x2, [x19, x20]
	ldr	x0, [x19, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	bl	imp_objc_msgSend
	b	L4e28c
L4e24c:
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2152]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L4e28c:
	ldr	x0, [x19, x23]
	adrp	x8, #4022272
	ldr	x3, [x8, #1312]  // sel infoTapped
	adrp	x8, #4018176
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	ldr	x2, [x19, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x1, [x8, #832]  // sel applyTheme
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend

// @function 4e2f0 CLDRowView -setDetail: v24@0:8@16
CLDRowView_setDetail__4e2f0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x2
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldrsw	x23, [x8, #2176]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #4014080
	ldr	x20, [x8, #2944]  // sel length
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L4e394
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L4e394
	adrp	x8, #4022272
	ldr	x1, [x8, #1280]  // sel cldEnsureInfo
	mov	x0, x19
	bl	imp_objc_msgSend
L4e394:
	adrp	x8, #4042752
	ldrsw	x21, [x8, #2172]
	ldr	x8, [x19, x21]
	cbz	x8, L4e3d8
	ldr	x0, [x19, x23]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L4e3d8
	ldr	x2, [x19, x23]
	ldr	x0, [x19, x21]
	adrp	x8, #4014080
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend
L4e3d8:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 4e3ec CLDRowView -setOnInfo: v24@0:8@?16
CLDRowView_setOnInfo__4e3ec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x2
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldrsw	x20, [x8, #2180]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x8, [x19, x20]
	cbz	x8, L4e508
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x22, [x8, #3600]  // sel text
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4014080
	ldr	x21, [x8, #2944]  // sel length
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L4e4ac
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2152]
	ldr	x0, [x19, x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L4e4c0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	L4e4ec
L4e4ac:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L4e4c0:
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2176]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x21, L4e508
L4e4ec:
	adrp	x8, #4022272
	ldr	x1, [x8, #1280]  // sel cldEnsureInfo
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
L4e508:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 4e518 CLDRowView -setValue: v24@0:8@16
CLDRowView_setValue__4e518:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4014080
	ldr	x21, [x8, #3992]  // sel copy
	mov	x0, x2
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldrsw	x9, [x8, #2184]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2160]
	ldr	x0, [x20, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 4e598 CLDRowView -setPreview: v24@0:8@16
CLDRowView_setPreview__4e598:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2188]
	add	x22, x19, x8
	ldr	x0, [x22]
	adrp	x8, #4018176
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeStrong
	adrp	x8, #4018176
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	cbz	x20, L4e610
	adrp	x8, #4014080
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L4e610:
	adrp	x8, #4022272
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 4e634 CLDRowView -infoTapped v16@0:8
CLDRowView_infoTapped_4e634:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #4038656
	ldr	x0, [x8, #2720]
	adrp	x8, #4014080
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4022272
	ldr	x20, [x8, #1320]  // sel onInfo
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L4e6c4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x8, [x0, #16]
	blr	x8
	b	L4e794
L4e6c4:
	adrp	x8, #4038656
	ldr	x21, [x8, #3552]
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x22, [x8, #3600]  // sel text
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4042752
	ldrsw	x23, [x8, #2176]
	ldr	x0, [x19, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L4e740
	ldr	x5, [x19, x23]
	adrp	x8, #3661824
	ldr	x8, [x8, #776]
	ldr	x6, [x8]
	adrp	x8, #4022272
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x21
	mov	x2, #0
	mov	x3, #0
	mov	x4, x20
	bl	imp_objc_msgSend
	b	L4e794
L4e740:
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2152]
	ldr	x0, [x19, x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3661824
	ldr	x8, [x8, #776]
	ldr	x6, [x8]
	adrp	x8, #4022272
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x21
	mov	x2, #0
	mov	x3, #0
	mov	x4, x20
	mov	x5, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L4e794:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 4e7ac CLDRowView -folded B16@0:8
CLDRowView_folded_4e7ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2172]
	ldr	x8, [x0, x8]
	cbz	x8, L4e7f0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2156]
	ldr	x0, [x0, x8]
	cbz	x0, L4e7f0
	adrp	x8, #4018176
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	tbz	w0, #0, L4e7f8
	mov	w19, #1
	b	L4e834
L4e7f0:
	mov	w19, #0
	b	L4e834
L4e7f8:
	adrp	x8, #4038656
	ldr	x0, [x8, #2640]
	adrp	x8, #4014080
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w19, eq
	mov	x0, x20
	bl	imp_objc_release
L4e834:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 4e844 CLDRowView -setTileFill: v24@0:8@16
CLDRowView_setTileFill__4e844:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2192]
	add	x0, x0, x8
	mov	x1, x2
	bl	imp_objc_storeStrong
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 4e898 CLDRowView -setDisclosure: v20@0:8B16
CLDRowView_setDisclosure__4e898:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2196]
	strb	w2, [x0, x8]
	adrp	x8, #4042752
	ldrsw	x24, [x8, #2200]
	cbz	w2, L4e9f4
	ldr	x8, [x19, x24]
	cbnz	x8, L4e9f4
	adrp	x8, #4038656
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x21, x0
	adrp	x8, #4038656
	ldr	x22, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #4018176
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #13.00000000
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3780608  // str "chevron.down"
	add	x2, x2, #1600
	mov	x0, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #4014080
	ldr	x1, [x8, #3016]  // sel setContentMode:
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x8, #4038656
	ldr	x0, [x8, #2640]
	adrp	x8, #4014080
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x24]
	adrp	x8, #4014080
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x2, [x19, x24]
	adrp	x8, #4014080
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	bl	imp_objc_msgSend
L4e9f4:
	eor	w2, w20, #0x1
	ldr	x0, [x19, x24]
	adrp	x8, #4014080
	ldr	x1, [x8, #3160]  // sel setHidden:
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend

// @function 4ea28 CLDRowView -setExpanded: v20@0:8B16
CLDRowView_setExpanded__4ea28:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2204]
	strb	w2, [x0, x8]
	cbz	w2, L4ea64
	adrp	x8, #2170880
	ldr	d0, [x8, #2032]
	add	x20, sp, #48
	add	x8, sp, #48
	bl	imp_CGAffineTransformMakeRotation
	b	L4ea80
L4ea64:
	add	x20, sp, #48
	adrp	x8, #3661824
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	str	q0, [sp, #80]
L4ea80:
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2200]
	ldr	x0, [x19, x8]
	ldp	q1, q0, [x20, #16]
	ldr	q2, [x20]
	stp	q2, q1, [sp]
	str	q0, [sp, #32]
	adrp	x8, #4014080
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 4eabc CLDRowView -setSubtitleOverride: v24@0:8@16
CLDRowView_setSubtitleOverride__4eabc:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	adrp	x8, #4042752
	ldrsw	x9, [x8, #2208]
	ldr	x8, [x20, x9]
	str	x0, [x20, x9]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #4042752
	ldrsw	x23, [x8, #2152]
	ldr	x0, [x20, x23]
	cbz	x0, L4ebfc
	adrp	x8, #4018176
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L4eb40
	mov	x0, x21
	bl	imp_objc_release
	b	L4eb74
L4eb40:
	adrp	x8, #4014080
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L4eb74
	ldr	x2, [x20, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	bl	imp_objc_msgSend
L4eb74:
	adrp	x8, #4038656
	ldr	x21, [x20, x23]
	adrp	x9, #3661824
	ldr	x9, [x9, #768]
	ldr	x22, [x8, #2744]
	str	x9, [sp]
	adrp	x8, #2170880
	ldr	d0, [x8, #1600]
	adr	x8, #136
	nop
	str	d0, [sp, #8]
	adrp	x9, #3661824
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	str	x20, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #4022272
	ldr	x1, [x8, #1336]  // sel transitionWithView:duration:options:animations:completion:
	adrp	x8, #2170880
	ldr	d0, [x8, #1792]
	mov	x4, sp
	mov	x0, x22
	mov	x2, x21
	mov	w3, #5242880
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L4ebfc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 4ec3c CLDRowView -setBelow: v24@0:8@16
CLDRowView_setBelow__4ec3c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x19, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2212]
	add	x22, x19, x8
	ldr	x0, [x22]
	adrp	x8, #4018176
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_storeStrong
	cbz	x20, L4eca0
	adrp	x8, #4014080
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L4eca0:
	adrp	x8, #4022272
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 4ecc4 CLDRowView -preferredHeight d16@0:8
CLDRowView_preferredHeight_4ecc4:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	adrp	x8, #3661824
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x26, #4038656
	ldr	x0, [x26, #2640]
	adrp	x8, #4014080
	ldr	x22, [x8, #2720]  // sel shared
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4042752
	ldrsw	x25, [x8, #2212]
	ldr	x0, [x20, x25]
	adrp	x8, #4014080
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d0, #1.00000000
	fcmp	d3, d0
	b.le	L4ed58
	ldr	x0, [x20, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	b	L4ed60
L4ed58:
	mov	x8, #4630826316843712512
	fmov	d8, x8
L4ed60:
	ldr	x8, [x20, x25]
	cbz	x8, L4edd0
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x20, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4014080
	ldr	x24, [x8, #2944]  // sel length
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L4edac
	mov	x0, x23
	bl	imp_objc_release
	b	L4edd0
L4edac:
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2128]
	ldr	x0, [x20, x8]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L4f080
L4edd0:
	ldr	x0, [x26, #2640]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L4ee30
	adrp	x8, #4022272
	ldr	x1, [x8, #1344]  // sel rowHeight
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x8, [x20, x25]
	fmov	d1, #14.00000000
	fadd	d1, d8, d1
	cmp	x8, #0
	fmov	d2, xzr
	fcsel	d1, d2, d1, eq
	b	L4ee48
L4ee30:
	ldr	x8, [x20, x25]
	cbz	x8, L4ee90
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fadd	d0, d8, d0
	fmov	d1, #14.00000000
L4ee48:
	fadd	d8, d0, d1
L4ee4c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3661824
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L4f0a0
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #128
	ret
L4ee90:
	adrp	x8, #4042752
	ldrsw	x24, [x8, #2152]
	ldr	x0, [x20, x24]
	adrp	x8, #4018176
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L4f08c
	adrp	x8, #4022272
	ldr	x1, [x8, #1352]  // sel folded
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w23, #0, L4f094
	adrp	x8, #4038656
	ldr	x0, [x8, #3368]
	adrp	x8, #4018176
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d0, d2, d0
	mov	x8, #-4590293920197378048
	fmov	d1, x8
	fadd	d0, d0, d1
	fmov	d1, #-16.00000000
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2164]
	ldr	x8, [x20, x8]
	fadd	d0, d0, d1
	cmp	x8, #0
	fmov	d1, #24.00000000
	fmov	d2, xzr
	fcsel	d1, d2, d1, eq
	fsub	d0, d0, d1
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2160]
	ldr	x8, [x20, x8]
	cmp	x8, #0
	adrp	x8, #2174976
	ldr	d1, [x8, #96]
	fcsel	d1, d2, d1, eq
	adrp	x8, #4042752
	ldrsw	x8, [x8, #2172]
	ldr	x8, [x20, x8]
	fsub	d0, d0, d1
	cmp	x8, #0
	mov	x8, #4630544841867001856
	fmov	d1, x8
	fcsel	d1, d2, d1, eq
	fsub	d8, d0, d1
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, x24]
	adrp	x8, #4014080
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x8, #4633641066610819072
	fmov	d0, x8
	fmaxnm	d8, d8, d0
	adrp	x8, #3661824
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #3661824
	ldr	x8, [x8, #528]
	ldr	d1, [x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #14.00000000
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #16]
	adrp	x8, #4038656
	ldr	x0, [x8, #2584]
	adrp	x8, #4014080
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #1360]  // sel boundingRectWithSize:options:attributes:context:
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	x0, x20
	mov	v0.16b, v8.16b
	mov	w2, #1
	mov	x3, x22
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #22.00000000
	fcmp	d8, d0
	mov	x8, #4634766966517661696
	fmov	d0, x8
	mov	x8, #4635892866424504320
	fmov	d1, x8
	fcsel	d8, d1, d0, gt
	b	L4ee4c
L4f080:
	fmov	d0, #24.00000000
	fadd	d8, d8, d0
	b	L4ee4c
L4f08c:
	mov	x0, x22
	bl	imp_objc_release
L4f094:
	mov	x8, #4633078116657397760
	fmov	d8, x8
	b	L4ee4c
L4f0a0:
	bl	imp___stack_chk_fail

// @function 4f0b4 CLDRowView -isOn B16@0:8
CLDRowView_isOn_4f0b4:
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2156]
	ldr	x0, [x0, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #2792]  // sel isOn
	b	imp_objc_msgSend

// @function 4f0cc CLDRowView -titleText @16@0:8
CLDRowView_titleText_4f0cc:
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x0, x8]
	adrp	x8, #4009984
	ldr	x1, [x8, #3600]  // sel text
	b	imp_objc_msgSend

// @function 4f0e4 CLDRowView -subtitleText @16@0:8
CLDRowView_subtitleText_4f0e4:
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2152]
	ldr	x0, [x0, x8]
	adrp	x8, #4009984
	ldr	x1, [x8, #3600]  // sel text
	b	imp_objc_msgSend

// @function 4f0fc CLDRowView -setOn: v20@0:8B16
CLDRowView_setOn__4f0fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2156]
	ldr	x0, [x0, x8]
	adrp	x8, #4018176
	ldr	x1, [x8, #1176]  // sel setOn:animated:
	mov	w3, #0
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 4f140 CLDRowView -setShowSeparator: v20@0:8B16
CLDRowView_setShowSeparator__4f140:
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2216]
	strb	w2, [x0, x8]
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2168]
	ldr	x0, [x0, x8]
	eor	w2, w2, #0x1
	adrp	x8, #4009984
	ldr	x1, [x8, #3160]  // sel setHidden:
	b	imp_objc_msgSend

// @function 4f168 CLDRowView -toggleChanged v16@0:8
CLDRowView_toggleChanged_4f168:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #4034560
	ldr	x0, [x8, #2720]
	adrp	x8, #4009984
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4009984
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2172]
	ldr	x8, [x19, x8]
	cbz	x8, L4f238
	adrp	x8, #4018176
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldr	x0, [x8, #2744]
	adrp	x8, #3657728
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2166784
	ldr	d0, [x8, #1600]
	adr	x8, #212
	nop
	adrp	x9, #3657728
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #4009984
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2166784
	ldr	d0, [x8, #3448]
	nop
	ldr	d2, [x8, #3016]
	nop
	ldr	d3, [x8, #1576]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	w2, #4
	mov	x4, #0
	bl	imp_objc_msgSend
L4f238:
	adrp	x8, #4018176
	ldr	x20, [x8, #1368]  // sel onToggle
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L4f2a8
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2156]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	mov	x1, x0
	ldr	x8, [x20, #16]
	mov	x0, x20
	blr	x8
	mov	x0, x20
	bl	imp_objc_release
L4f2a8:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 4f2cc CLDRowView -fire v16@0:8
CLDRowView_fire_4f2cc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4034560
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #4014080
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4038656
	ldrsw	x22, [x8, #2156]
	ldr	x8, [x19, x22]
	adrp	x9, #4018176
	ldr	x20, [x9, #1376]  // sel onTap
	cbz	x8, L4f34c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L4f3b0
L4f34c:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L4f3a0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x8, [x0, #16]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L4f3a0:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L4f3b0:
	ldr	x20, [x19, x22]
	adrp	x8, #4014080
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x20
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #4018176
	ldr	x1, [x8, #1176]  // sel setOn:animated:
	mov	x0, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #1272]  // sel toggleChanged
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 4f3f8 CLDRowView -holdTile: v20@0:8B16
CLDRowView_holdTile__4f3f8:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x2
	mov	x19, x0
	adrp	x8, #4038656
	ldrsw	x23, [x8, #2140]
	ldr	x0, [x0, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbnz	w0, #0, L4f454
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2220]
	ldrb	w9, [x19, x8]
	cmp	w9, w20
	b.ne	L4f478
L4f454:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	ret
L4f478:
	strb	w20, [x19, x8]
	adrp	x8, #4009984
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w20, #0, L4f49c
	fmov	d4, #16.00000000
	mov	v5.16b, v4.16b
	b	L4f4b4
L4f49c:
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2224]
	ldr	d4, [x19, x8]
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2228]
	ldr	d5, [x19, x8]
L4f4b4:
	bl	sub_4f80c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2192]
	ldr	x21, [x19, x8]
	tbz	w20, #0, L4f564
	adrp	x8, #4034560
	ldr	x0, [x8, #2640]
	adrp	x8, #4009984
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x22
	mov	x22, x0
	adrp	x8, #4009984
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2166784
	ldr	d0, [x8, #1712]
	mov	x0, x21
	mov	x1, x24
	bl	sub_4fa4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x22, x25
	bl	imp_objc_release
	b	L4f570
L4f564:
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp]
L4f570:
	adrp	x8, #4034560
	ldr	x0, [x8, #3560]
	adrp	x8, #4014080
	ldr	x25, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3776512  // str "path"
	add	x2, x2, #1632
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x23]
	adrp	x8, #4018176
	ldr	x26, [x8, #1384]  // sel presentationLayer
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4014080
	ldr	x27, [x8, #2000]  // sel path
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	cbnz	x0, L4f5e4
	ldr	x0, [x19, x23]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
L4f5e4:
	adrp	x8, #4018176
	ldr	x27, [x8, #728]  // sel setFromValue:
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4018176
	ldr	x1, [x8, #736]  // sel setToValue:
	mov	x0, x21
	str	x1, [sp, #8]
	mov	x2, x22
	bl	imp_objc_msgSend
	cmp	w20, #0
	fmov	d0, #24.00000000
	fmov	d1, #14.00000000
	fcsel	d0, d1, d0, ne
	adrp	x8, #4018176
	ldr	x1, [x8, #1392]  // sel setDamping:
	adrp	x8, #2170880
	ldr	d1, [x8, #104]
	nop
	ldr	d2, [x8, #112]
	fcsel	d8, d2, d1, ne
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #1400]  // sel setStiffness:
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #1408]  // sel setMass:
	fmov	d0, #1.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x1, [x8, #1416]  // sel settlingDuration
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #4018176
	ldr	x28, [x8, #8]  // sel setDuration:
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #4014080
	ldr	x1, [x8, #4056]  // sel setPath:
	mov	x2, x22
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #4018176
	ldr	x24, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3776512  // str "cld.corners"
	add	x3, x3, #1664
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldr	x0, [x8, #3480]
	adrp	x2, #3776512  // str "fillColor"
	add	x2, x2, #1696
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x19, x23]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4018176
	ldr	x22, [x8, #1424]  // sel fillColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	cbnz	x0, L4f730
	ldr	x0, [x19, x23]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
L4f730:
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4009984
	ldr	x26, [x8, #3136]  // sel CGColor
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	cmp	w20, #0
	adrp	x8, #2166784
	ldr	d0, [x8, #3144]
	nop
	ldr	d1, [x8, #2976]
	fcsel	d0, d1, d0, ne
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	adrp	x8, #4018176
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x3, #3776512  // str "cld.fill"
	add	x3, x3, #1728
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #128
	b	imp_objc_release

// @function 4fb54 CLDRowView -touchDown v16@0:8
CLDRowView_touchDown_4fb54:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #4034560
	ldr	x0, [x8, #2640]
	adrp	x8, #4009984
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2140]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbz	w0, #0, L4fc40
	adrp	x8, #4034560
	cmp	x20, #2
	cset	w9, eq
	adrp	x10, #2170880
	add	x10, x10, #144
	ldr	d0, [x10, w9, uxtw #3]
	ldr	x0, [x8, #2744]
	adrp	x8, #3657728
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2166784
	ldr	d1, [x8, #1600]
	str	d1, [sp, #16]
	adr	x8, #112
	nop
	adrp	x9, #3723264
	add	x9, x9, #1104
	stp	x8, x9, [sp, #24]
	strb	wzr, [sp, #56]
	stp	x19, x20, [sp, #40]
	adrp	x8, #4014080
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	fmov	d1, xzr
	add	x3, sp, #8
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
L4fc40:
	adrp	x8, #4018176
	ldr	x1, [x8, #1432]  // sel holdTile:
	mov	x0, x19
	mov	w2, #1
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	b	imp_objc_msgSend

// @function 4fcfc CLDRowView -touchUp v16@0:8
CLDRowView_touchUp_4fcfc:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x8, #4034560
	ldr	x0, [x8, #2640]
	adrp	x8, #4009984
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4014080
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2140]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbz	w0, #0, L4fddc
	adrp	x8, #4034560
	ldr	x0, [x8, #2744]
	cmp	x20, #1
	b.ne	L4fe00
	adrp	x8, #3657728
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #2166784
	ldr	d0, [x8, #1600]
	adr	x8, #232
	nop
	adrp	x9, #3657728
	add	x9, x9, #2368
	str	d0, [sp, #48]
	stp	x8, x9, [sp, #56]
	str	x19, [sp, #72]
	adrp	x8, #4009984
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2166784
	ldr	d0, [x8, #1656]
	nop
	ldr	d2, [x8, #1624]
	fmov	d3, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #40
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L4fe60
L4fddc:
	adrp	x8, #4018176
	ldr	x1, [x8, #1432]  // sel holdTile:
	mov	x0, x19
	mov	w2, #0
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	b	imp_objc_msgSend
L4fe00:
	cmp	x20, #2
	adrp	x8, #2170880
	add	x8, x8, #176
	cset	w9, eq
	ldr	d0, [x8, w9, uxtw #3]
	adrp	x8, #3657728
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #2166784
	ldr	d1, [x8, #1600]
	adr	x8, #188
	nop
	adrp	x9, #3657728
	add	x9, x9, #2368
	str	d1, [sp, #8]
	stp	x8, x9, [sp, #16]
	str	x19, [sp, #32]
	adrp	x8, #4014080
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	fmov	d1, xzr
	mov	x3, sp
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
L4fe60:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret

// @function 4ff54 CLDRowView -applyTheme v16@0:8
CLDRowView_applyTheme_4ff54:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x19, x0
	adrp	x22, #4034560
	ldr	x0, [x22, #2640]
	adrp	x8, #4009984
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4038656
	ldrsw	x8, [x8, #2136]
	ldr	x0, [x19, x8]
	adrp	x8, #4018176
	ldr	x1, [x8, #832]  // sel applyTheme
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2640]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4014080
	ldr	x23, [x8, #4032]  // sel design
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4009984
	ldr	x1, [x8, #3208]  // sel surface
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4005888
	ldr	x26, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2162688
	ldr	d0, [x8, #2304]
	mov	x0, x21
	mov	x1, x22
	bl	sub_4fa4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2144]
	ldr	x0, [x19, x8]
	adrp	x8, #4005888
	ldr	x1, [x8, #3104]  // sel setTintColor:
	str	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	str	x25, [sp, #64]
	b.ne	L500d4
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4005888
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2162688
	ldr	d0, [x8, #2968]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w27, #0
	mov	w24, #1
	b	L5011c
L500d4:
	adrp	x8, #4030464
	ldr	x21, [x8, #2696]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w8, eq
	adrp	x9, #2166784
	add	x9, x9, #192
	ldr	d1, [x9, w8, uxtw #3]
	adrp	x8, #4009984
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d0, #1.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	w24, #0
	mov	w27, #1
L5011c:
	mov	x22, x26
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4034560
	ldrsw	x26, [x8, #2132]
	ldr	x0, [x19, x26]
	adrp	x8, #4005888
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	w27, L50154
	mov	x0, x25
	bl	imp_objc_release
L50154:
	cbz	w24, L50168
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L50168:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #0
	fmov	d0, #12.00000000
	fmov	d1, xzr
	fcsel	d8, d1, d0, eq
	ldr	x0, [x19, x26]
	adrp	x8, #4005888
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4005888
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	ldr	x0, [x19, x26]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4005888
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #4005888
	ldr	x26, [x8, #3232]  // sel bodyFontOfSize:weight:
	fmov	d0, #15.00000000
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldrsw	x28, [x8, #2148]
	ldr	x0, [x19, x28]
	adrp	x8, #4005888
	ldr	x27, [x8, #3056]  // sel setFont:
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	str	x22, [sp, #56]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, x28]
	adrp	x8, #4005888
	ldr	x21, [x8, #3072]  // sel setTextColor:
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3653632
	ldr	x8, [x8, #528]
	ldr	d8, [x8]
	fmov	d0, #12.50000000
	mov	x0, x20
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldrsw	x22, [x8, #2152]
	ldr	x0, [x19, x22]
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4005888
	ldr	x25, [x8, #3240]  // sel textMuted
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x22, [sp, #8]
	ldr	x0, [x19, x22]
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	fmov	d0, #14.00000000
	mov	x0, x20
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldrsw	x22, [x8, #2160]
	ldr	x0, [x19, x22]
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, x22]
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2156]
	str	x8, [sp, #40]
	ldr	x0, [x19, x8]
	adrp	x8, #4014080
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x0, x20
	str	x25, [sp, #16]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2164]
	ldr	x0, [x19, x8]
	ldr	x22, [sp, #72]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4005888
	ldr	x21, [x8, #3096]  // sel accentBright
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2172]
	str	x8, [sp, #24]
	ldr	x0, [x19, x8]
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L50458
	adrp	x8, #4009984
	ldr	x1, [x8, #2392]  // sel hairline
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	w22, #0
	mov	w25, #1
	b	L50484
L50458:
	adrp	x8, #4030464
	ldr	x0, [x8, #2696]
	adrp	x8, #4009984
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2162688
	ldr	d1, [x8, #2968]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	w25, #0
	mov	w22, #1
L50484:
	mov	x0, x24
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2168]
	ldr	x0, [x19, x8]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	w25, L504b0
	mov	x0, x24
	bl	imp_objc_release
L504b0:
	cbz	w22, L504bc
	mov	x0, x24
	bl	imp_objc_release
L504bc:
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	ldr	x25, [sp, #64]
	b.ne	L504f4
	adrp	x8, #3653632
	ldr	x8, [x8, #520]
	ldr	d1, [x8]
	fmov	d0, #15.00000000
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	b	L50504
L504f4:
	ldr	x0, [x19, x28]
	adrp	x8, #4009984
	ldr	x1, [x8, #1608]  // sel font
	bl	imp_objc_msgSend
L50504:
	ldr	x24, [sp, #72]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x28]
	mov	x1, x27
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	ldr	x8, [sp, #56]
	csel	x1, x8, x21, eq
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x23, [sp, #24]
	ldr	x0, [x19, x23]
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x25, L506e0
	fmov	d0, #16.00000000
	mov	x0, x20
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, x28]
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #14.00000000
	mov	x0, x20
	mov	x1, x26
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x22, [sp, #8]
	ldr	x0, [x19, x22]
	mov	x1, x27
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, x22]
	adrp	x8, #4005888
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x21, [x19, x23]
	adrp	x8, #4030464
	ldr	x22, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #4009984
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #20.00000000
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x23
	mov	x23, x0
	adrp	x8, #4009984
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3772416  // str "info.circle.fill"
	add	x2, x2, #1760
	mov	x0, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4009984
	ldr	x1, [x8, #1688]  // sel setImage:forState:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4005888
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2162688
	ldr	d0, [x8, #1672]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x25]
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L506e0:
	ldp	x8, x21, [sp, #40]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #192
	b	imp_objc_release

// @function 50724 CLDRowView -layoutSubviews v16@0:8
CLDRowView_layoutSubviews_50724:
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
	sub	sp, sp, #384
	mov	x20, x0
	adrp	x8, #4034560
	ldr	x8, [x8, #1288]
	stp	x0, x8, [x29, #-168]
	adrp	x8, #4009984
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	sub	x0, x29, #168
	bl	imp_objc_msgSendSuper2
	adrp	x26, #4030464
	ldr	x0, [x26, #2640]
	adrp	x8, #4005888
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4005888
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	adrp	x8, #4014080
	ldr	x1, [x8, #1440]  // sel chipSize
	str	x19, [sp, #56]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	adrp	x8, #4034560
	ldrsw	x28, [x8, #2192]
	ldr	x8, [x20, x28]
	adrp	x27, #4009984
	cbz	x8, L50820
	ldr	x0, [x26, #2640]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x27, #4032]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w19, eq
	mov	x0, x22
	bl	imp_objc_release
	b	L50824
L50820:
	mov	w19, #0
L50824:
	eor	w24, w19, #0x1
	adrp	x8, #4034560
	ldrsw	x19, [x8, #2140]
	ldr	x0, [x20, x19]
	adrp	x8, #4005888
	ldr	x22, [x8, #3160]  // sel setHidden:
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w24, #0, L50a10
	adrp	x24, #4030464
	ldr	x0, [x24, #2856]
	adrp	x8, #4009984
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2856]
	adrp	x8, #4009984
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #4005888
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	adrp	x8, #4009984
	ldr	x24, [x8, #4080]  // sel animationForKey:
	adrp	x2, #3772416  // str "cld.corners"
	add	x2, x2, #1664
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cbnz	x25, L5093c
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2220]
	ldrb	w8, [x20, x8]
	cbz	w8, L508e8
	fmov	d4, #16.00000000
	mov	v5.16b, v4.16b
	b	L50900
L508e8:
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2224]
	ldr	d4, [x20, x8]
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2228]
	ldr	d5, [x20, x8]
L50900:
	bl	sub_4f80c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	adrp	x8, #4009984
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x19]
	adrp	x8, #4009984
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L5093c:
	ldr	x0, [x20, x19]
	adrp	x2, #3772416  // str "cld.fill"
	add	x2, x2, #1728
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	cbnz	x24, L509fc
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2220]
	ldrb	w8, [x20, x8]
	ldr	x24, [x20, x28]
	cbz	w8, L509bc
	adrp	x8, #4005888
	ldr	x1, [x8, #3064]  // sel textPrimary
	ldr	x0, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2162688
	ldr	d0, [x8, #1712]
	mov	x0, x24
	mov	x1, x25
	bl	sub_4fa4c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w28, #1
	b	L509c0
L509bc:
	mov	w28, #0
L509c0:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	adrp	x8, #4005888
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x19]
	adrp	x8, #4014080
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	cbz	w28, L509fc
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L509fc:
	adrp	x8, #4030464
	ldr	x0, [x8, #2856]
	adrp	x8, #4009984
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
L50a10:
	ldr	x0, [x26, #2640]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x27, #4032]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L50a90
	adrp	x8, #4034560
	ldrsw	x19, [x8, #2212]
	ldr	x8, [x20, x19]
	adrp	x26, #4034560
	cbz	x8, L50aa4
	ldrsw	x8, [x26, #2148]
	ldr	x0, [x20, x8]
	adrp	x8, #4005888
	ldr	x1, [x8, #3600]  // sel text
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4005888
	ldr	x24, [x8, #2944]  // sel length
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	x0, L50aac
	mov	w25, #0
	b	L50ac8
L50a90:
	adrp	x8, #4014080
	ldr	x1, [x8, #1448]  // sel layoutM3
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L51248
L50aa4:
	mov	w25, #0
	b	L50ad0
L50aac:
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2128]
	ldr	x0, [x20, x8]
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w25, eq
L50ac8:
	mov	x0, x23
	bl	imp_objc_release
L50ad0:
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2144]
	ldr	x0, [x20, x8]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldrsw	x24, [x8, #2136]
	ldr	x0, [x20, x24]
	adrp	x27, #4034560
	mov	x1, x22
	cbz	w25, L50b44
	mov	w2, #1
	bl	imp_objc_msgSend
	ldrsw	x8, [x27, #2168]
	ldr	x0, [x20, x8]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	fmov	d0, #-30.00000000
	fadd	d2, d8, d0
	fmov	d0, #-24.00000000
	fadd	d3, d10, d0
	ldr	x0, [x20, x19]
	adrp	x8, #4005888
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, #15.00000000
	fmov	d1, #12.00000000
	b	L51244
L50b44:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldrsw	x25, [x8, #2152]
	ldr	x0, [x20, x25]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldrsw	x23, [x8, #2132]
	ldr	x0, [x20, x23]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2216]
	ldrb	w8, [x20, x8]
	cmp	w8, #0
	cset	w2, eq
	ldrsw	x27, [x27, #2168]
	ldr	x0, [x20, x27]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldrsw	x26, [x26, #2148]
	ldr	x0, [x20, x26]
	adrp	x8, #4005888
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	fmov	d12, #15.00000000
	fmov	d11, #1.00000000
	cbz	x0, L50be8
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d3, d11
	b.le	L50bf4
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L50bfc
L50be8:
	adrp	x8, #4005888
	ldr	x22, [x8, #3120]  // sel setFrame:
	b	L50c50
L50bf4:
	mov	x8, #4630826316843712512
	fmov	d3, x8
L50bfc:
	fsub	d0, d10, d3
	fmov	d1, #-8.00000000
	fadd	d1, d0, d1
	fmov	d0, #-30.00000000
	fadd	d2, d8, d0
	ldr	x0, [x20, x19]
	adrp	x8, #4005888
	ldr	x22, [x8, #3120]  // sel setFrame:
	fmov	d0, #15.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x20, x19]
	cbz	x0, L50c50
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d3, d11
	b.le	L50c58
	ldr	x0, [x20, x19]
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L50c60
L50c50:
	mov	v14.16b, v10.16b
	b	L50c78
L50c58:
	mov	x8, #4630826316843712512
	fmov	d3, x8
L50c60:
	fsub	d0, d10, d3
	fmov	d1, #-14.00000000
	fadd	d0, d0, d1
	mov	x8, #4631389266797133824
	fmov	d1, x8
	fmaxnm	d14, d0, d1
L50c78:
	ldr	x0, [x20, x23]
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x1, x22
	mov	v2.16b, v8.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d0, d9, d12
	fmov	d1, #14.00000000
	fadd	d10, d0, d1
	fsub	d13, d8, d10
	adrp	x8, #4030464
	ldr	x0, [x8, #3368]
	adrp	x8, #4009984
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4009984
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	fdiv	d3, d11, d0
	fmov	d1, xzr
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v2.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	fsub	d0, d14, d9
	fmov	d13, #0.50000000
	fmul	d1, d0, d13
	ldr	x0, [x20, x24]
	mov	x1, x22
	mov	v0.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	fmov	d9, #-15.00000000
	fadd	d12, d8, d9
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2156]
	ldr	x0, [x20, x8]
	cbz	x0, L50d64
	mov	x8, #-4593390144941195264
	fmov	d1, x8
	fadd	d0, d12, d1
	fadd	d1, d14, d1
	fmul	d1, d1, d13
	mov	x8, #4629981891913580544
	fmov	d2, x8
	mov	x1, x22
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x8, #-4591701295080931328
	fmov	d0, x8
	fadd	d12, d12, d0
L50d64:
	adrp	x8, #4034560
	ldrsw	x19, [x8, #2200]
	ldr	x0, [x20, x19]
	cbz	x0, L50dc8
	adrp	x8, #4009984
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	tbnz	w0, #0, L50dc8
	ldr	x0, [x20, x19]
	adrp	x8, #4014080
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d2, #24.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	fmov	d0, #-12.00000000
	fadd	d0, d12, d0
	fmul	d1, d14, d13
	ldr	x0, [x20, x19]
	adrp	x8, #4009984
	ldr	x1, [x8, #200]  // sel setCenter:
	bl	imp_objc_msgSend
	fmov	d0, #-30.00000000
	fadd	d12, d12, d0
L50dc8:
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2164]
	ldr	x0, [x20, x8]
	cbz	x0, L50e00
	fmov	d0, #-9.00000000
	fadd	d0, d12, d0
	fadd	d1, d14, d9
	fmul	d1, d1, d13
	fmov	d2, #9.00000000
	fmov	d3, #15.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d0, #-22.00000000
	fadd	d12, d12, d0
L50e00:
	adrp	x8, #4034560
	ldrsw	x19, [x8, #2188]
	ldr	x0, [x20, x19]
	cbz	x0, L50e58
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d2, d11
	mov	x8, #4631389266797133824
	fmov	d0, x8
	fcsel	d9, d0, d2, mi
	fmov	d0, #26.00000000
	fcsel	d3, d0, d3, mi
	fsub	d0, d12, d9
	fsub	d1, d14, d3
	fmul	d1, d1, d13
	ldr	x0, [x20, x19]
	mov	x1, x22
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fadd	d0, d9, d0
	fsub	d12, d12, d0
L50e58:
	adrp	x8, #4034560
	ldrsw	x8, [x8, #2160]
	ldr	x0, [x20, x8]
	fmov	d15, #-6.00000000
	fmov	d9, #-20.00000000
	cbz	x0, L50eac
	fmul	d0, d8, d13
	mov	x8, #-4592545720011063296
	fmov	d1, x8
	fadd	d1, d12, d1
	fcmp	d0, d1
	fcsel	d8, d0, d1, mi
	fadd	d0, d14, d9
	fmul	d1, d0, d13
	fsub	d0, d12, d8
	fadd	d2, d0, d15
	fmov	d3, #20.00000000
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	v12.16b, v8.16b
L50eac:
	fsub	d0, d12, d10
	fadd	d8, d0, d15
	adrp	x8, #4014080
	ldr	x1, [x8, #1352]  // sel folded
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	ldr	x0, [x20, x25]
	adrp	x8, #4009984
	ldr	x21, [x8, #1408]  // sel superview
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	eor	w28, w23, #0x1
	bl	imp_objc_release
	cbz	x24, L51078
	cbz	w28, L51078
	fmul	d12, d14, d13
	fmov	d0, #-19.00000000
	fadd	d9, d12, d0
	ldr	x0, [x20, x26]
	fmov	d3, #19.00000000
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x25]
	adrp	x8, #3653632
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q1, q0, [sp, #16]
	stp	q0, q1, [x29, #-224]
	ldr	q0, [x8, #32]
	str	q0, [sp]
	stur	q0, [x29, #-192]
	adrp	x8, #4005888
	ldr	x23, [x8, #3712]  // sel setTransform:
	sub	x2, x29, #224
	mov	x1, x23
	bl	imp_objc_msgSend
	fadd	d1, d12, d11
	ldr	x0, [x20, x25]
	fmov	d3, #16.00000000
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x25]
	adrp	x8, #4009984
	ldr	x24, [x8, #32]  // sel setAlpha:
	mov	x1, x24
	mov	v0.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldrsw	x27, [x8, #2172]
	ldr	x0, [x20, x27]
	cbz	x0, L50fec
	ldr	x0, [x20, x26]
	adrp	x8, #4009984
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	fmov	d1, #19.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	cbz	x0, L50fec
	fmov	d1, #-26.00000000
	fadd	d1, d8, d1
	frintp	d0, d0
	fcmp	d1, d0
	fcsel	d2, d1, d0, mi
	ldr	x0, [x20, x26]
	fmov	d3, #19.00000000
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
L50fec:
	fmov	d0, #1.00000000
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	ldr	q1, [sp, #32]
	ldr	q0, [sp, #16]
	stp	q1, q0, [sp, #256]
	ldr	q0, [sp]
	str	q0, [sp, #288]
	add	x2, sp, #256
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x8, [x20, x27]
	cbz	x8, L51248
	ldr	x0, [x20, x26]
	adrp	x8, #4005888
	ldr	x23, [x8, #160]  // sel frame
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #4.00000000
	fadd	d8, d0, d1
	ldr	x0, [x20, x26]
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidY
	fmov	d1, #-12.00000000
	fadd	d1, d0, d1
	ldr	x0, [x20, x27]
	fmov	d2, #24.00000000
	mov	x1, x22
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	b	L511d4
L51078:
	adrp	x8, #4030464
	ldrsw	x27, [x8, #2172]
	ldr	x8, [x20, x27]
	mov	v2.16b, v8.16b
	cbz	x8, L510b8
	fmov	d0, #-26.00000000
	fadd	d12, d8, d0
	ldr	x0, [x20, x26]
	adrp	x8, #4005888
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	fmov	d1, #20.00000000
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	fcmp	d12, d0
	fcsel	d2, d12, d0, mi
L510b8:
	fadd	d0, d14, d9
	fmul	d1, d0, d13
	ldr	x0, [x20, x26]
	fmov	d3, #20.00000000
	mov	x1, x22
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	adrp	x19, #3649536
	ldr	x19, [x19, #144]
	cbz	x23, L51194
	ldr	x0, [x20, x25]
	ldp	q0, q1, [x19]
	stp	q0, q1, [sp, #208]
	ldr	q0, [x19, #32]
	str	q0, [sp, #240]
	adrp	x8, #4001792
	ldr	x23, [x8, #3712]  // sel setTransform:
	add	x2, sp, #208
	mov	x1, x23
	bl	imp_objc_msgSend
	fmul	d0, d14, d13
	fadd	d1, d0, d11
	ldr	x0, [x20, x25]
	fmov	d3, #16.00000000
	mov	x1, x22
	mov	v0.16b, v10.16b
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, x25]
	adrp	x8, #4005888
	ldr	x24, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2158592
	ldr	d0, [x8, #1608]
	add	x8, sp, #160
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x20, x25]
	ldp	q0, q1, [sp, #160]
	stp	q0, q1, [sp, #112]
	ldr	q0, [sp, #192]
	str	q0, [sp, #144]
	add	x2, sp, #112
	mov	x1, x23
	bl	imp_objc_msgSend
	b	L511a4
L51194:
	adrp	x8, #4005888
	ldr	x24, [x8, #32]  // sel setAlpha:
	adrp	x8, #4001792
	ldr	x23, [x8, #3712]  // sel setTransform:
L511a4:
	ldr	x0, [x20, x27]
	fmov	d0, #1.00000000
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x20, x27]
	ldp	q0, q1, [x19]
	stp	q0, q1, [sp, #64]
	ldr	q0, [x19, #32]
	str	q0, [sp, #96]
	add	x2, sp, #64
	mov	x1, x23
	bl	imp_objc_msgSend
L511d4:
	ldr	x8, [x20, x27]
	cmp	x8, #0
	cset	w9, eq
	orr	w9, w9, w28
	tbz	w9, #0, L5120c
	cbz	x8, L51248
	ldr	x0, [x20, x25]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L51248
L5120c:
	ldr	x0, [x20, x26]
	adrp	x8, #4005888
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #4.00000000
	fadd	d0, d0, d1
	fmov	d1, #-24.00000000
	fadd	d1, d14, d1
	fmul	d1, d1, d13
	ldr	x0, [x20, x27]
	fmov	d2, #24.00000000
	mov	x1, x22
	mov	v3.16b, v2.16b
L51244:
	bl	imp_objc_msgSend
L51248:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	add	sp, sp, #384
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

// @function 51280 CLDRowView -layoutM3 v16@0:8
CLDRowView_layoutM3_51280:
	sub	sp, sp, #288
	stp	d15, d14, [sp, #128]
	stp	d13, d12, [sp, #144]
	stp	d11, d10, [sp, #160]
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x19, x0
	adrp	x8, #4001792
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	adrp	x8, #4030464
	ldrsw	x28, [x8, #2212]
	ldr	x8, [x19, x28]
	adrp	x27, #4030464
	adrp	x25, #4001792
	adrp	x26, #4001792
	adrp	x23, #4030464
	adrp	x24, #4001792
	cbz	x8, L5135c
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x19, x8]
	ldr	x1, [x24, #3600]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x22, [x26, #2944]
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L51338
	mov	x0, x21
	bl	imp_objc_release
	b	L5135c
L51338:
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2128]
	ldr	x0, [x19, x8]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L51ab0
L5135c:
	ldr	x8, [x19, x28]
	cmp	x8, #0
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fcsel	d12, d9, d0, eq
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2232]
	ldrb	w8, [x19, x8]
	ldrsw	x22, [x27, #2144]
	str	x28, [sp]
	cbz	w8, L513b0
	ldr	x0, [x19, x22]
	adrp	x8, #4001792
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w28, ne
	bl	imp_objc_release
	b	L513b4
L513b0:
	mov	w28, #0
L513b4:
	eor	w2, w28, #0x1
	ldr	x0, [x19, x22]
	ldr	x21, [x25, #3160]
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w28, #0, L513d4
	mov	w2, #1
	b	L513f0
L513d4:
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2128]
	ldr	x0, [x19, x8]
	ldr	x1, [x26, #2944]
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w2, eq
L513f0:
	ldrsw	x27, [x23, #2136]
	ldr	x0, [x19, x27]
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d13, #0.50000000
	cbz	w28, L51430
	fmov	d0, #-24.00000000
	fadd	d0, d12, d0
	fmul	d1, d0, d13
	ldr	x0, [x19, x22]
	adrp	x8, #4001792
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, #16.00000000
	fmov	d2, #24.00000000
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
L51430:
	ldr	x0, [x19, x27]
	adrp	x8, #4005888
	ldr	x23, [x8, #1464]  // sel isHidden
	mov	x1, x23
	bl	imp_objc_msgSend
	str	x20, [sp, #8]
	tbnz	w0, #0, L51594
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x19, x8]
	ldr	x1, [x24, #3600]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L5147c
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2128]
	ldr	x0, [x19, x8]
L5147c:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x1, [x26, #2944]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x20, #0
	cbz	x0, L514e4
	mov	x24, #0
	adrp	x8, #4009984
	ldr	x25, [x8, #600]  // sel characterAtIndex:
	ldr	x26, [x26, #2944]
L514b0:
	lsl	x8, x20, #5
	sub	x20, x8, x20
	mov	x0, x22
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	add	x20, x20, x0
	add	x24, x24, #1
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x24, x0
	b.lo	L514b0
L514e4:
	mov	x8, #-3689348814741910324
	movk	x8, #52429
	umulh	x8, x20, x8
	lsr	x9, x8, #2
	lsl	x9, x9, #2
	add	x8, x9, x8, lsr #2
	sub	x8, x20, x8
	add	x24, x8, #1
	ldr	x0, [x19, x27]
	adrp	x8, #4009984
	ldr	x1, [x8, #1456]  // sel shapeKind
	bl	imp_objc_msgSend
	cmp	x0, x24
	b.eq	L51530
	ldr	x0, [x19, x27]
	adrp	x8, #4009984
	ldr	x1, [x8, #1464]  // sel setShapeKind:
	mov	x2, x24
	bl	imp_objc_msgSend
L51530:
	ldr	x0, [x19, x27]
	adrp	x8, #4009984
	ldr	x1, [x8, #1472]  // sel soft
	bl	imp_objc_msgSend
	ldr	x20, [sp, #8]
	tbnz	w0, #0, L5155c
	ldr	x0, [x19, x27]
	adrp	x8, #4009984
	ldr	x1, [x8, #1480]  // sel setSoft:
	mov	w2, #1
	bl	imp_objc_msgSend
L5155c:
	ldr	x0, [x19, x27]
	adrp	x8, #4009984
	ldr	x1, [x8, #1488]  // sel glyph
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L51594:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x20, [x8, #2132]
	ldr	x0, [x19, x20]
	adrp	x8, #4001792
	ldr	x22, [x8, #3120]  // sel setFrame:
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2140]
	ldr	x0, [x19, x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	ldr	x0, [x19, x20]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2168]
	ldr	x0, [x19, x8]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x27]
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L5162c
	fmov	d0, #-26.00000000
	fadd	d0, d12, d0
	fmul	d1, d0, d13
	ldr	x0, [x19, x27]
	fmov	d0, #17.00000000
	fmov	d2, #26.00000000
	mov	x1, x22
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
L5162c:
	tbz	w28, #0, L5163c
	mov	x8, #4633078116657397760
	fmov	d9, x8
	b	L5165c
L5163c:
	ldr	x0, [x19, x27]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	mov	x8, #4633078116657397760
	fmov	d0, x8
	fmov	d1, #16.00000000
	fcsel	d9, d1, d0, ne
L5165c:
	fmov	d0, #-16.00000000
	fadd	d14, d8, d0
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2156]
	ldr	x0, [x19, x8]
	cbz	x0, L516b4
	mov	x8, #-4590856870150799360
	fmov	d0, x8
	fadd	d0, d14, d0
	mov	x8, #-4593671619917905920
	fmov	d1, x8
	fadd	d1, d12, d1
	fmul	d1, d1, d13
	mov	x8, #4632515166703976448
	fmov	d2, x8
	mov	x8, #4629700416936869888
	fmov	d3, x8
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x8, #-4590012445220667392
	fmov	d0, x8
	fadd	d14, d14, d0
L516b4:
	adrp	x8, #4030464
	ldrsw	x20, [x8, #2200]
	ldr	x0, [x19, x20]
	cbz	x0, L51714
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L51714
	ldr	x0, [x19, x20]
	adrp	x8, #4009984
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d2, #24.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	fmov	d0, #-12.00000000
	fadd	d0, d14, d0
	fmul	d1, d12, d13
	ldr	x0, [x19, x20]
	adrp	x8, #4005888
	ldr	x1, [x8, #200]  // sel setCenter:
	bl	imp_objc_msgSend
	fmov	d0, #-30.00000000
	fadd	d14, d14, d0
L51714:
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2164]
	ldr	x0, [x19, x8]
	cbz	x0, L51750
	fmov	d0, #-9.00000000
	fadd	d0, d14, d0
	fmov	d1, #-15.00000000
	fadd	d1, d12, d1
	fmul	d1, d1, d13
	fmov	d2, #9.00000000
	fmov	d3, #15.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d0, #-22.00000000
	fadd	d14, d14, d0
L51750:
	adrp	x8, #4030464
	ldrsw	x20, [x8, #2172]
	ldr	x0, [x19, x20]
	adrp	x26, #3649536
	ldr	x26, [x26, #144]
	adrp	x25, #4001792
	adrp	x24, #4005888
	cbz	x0, L517d4
	ldp	q0, q1, [x26]
	stp	q0, q1, [sp, #64]
	ldr	q0, [x26, #32]
	str	q0, [sp, #96]
	ldr	x1, [x25, #3712]
	add	x2, sp, #64
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	ldr	x1, [x24, #32]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x8, #-4593108669964484608
	fmov	d1, x8
	fadd	d0, d14, d1
	fadd	d1, d12, d1
	fmul	d1, d1, d13
	ldr	x0, [x19, x20]
	mov	x8, #4630263366890291200
	fmov	d2, x8
	mov	x1, x22
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x8, #-4592827194987773952
	fmov	d0, x8
	fadd	d14, d14, d0
L517d4:
	fmov	d15, #1.00000000
	adrp	x8, #4030464
	ldrsw	x20, [x8, #2188]
	ldr	x0, [x19, x20]
	cbz	x0, L51830
	fmov	d11, #26.00000000
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	fcmp	d2, d15
	mov	x8, #4631389266797133824
	fmov	d0, x8
	fcsel	d10, d0, d2, mi
	fcsel	d3, d11, d3, mi
	fsub	d0, d14, d10
	fsub	d1, d12, d3
	fmul	d1, d1, d13
	ldr	x0, [x19, x20]
	mov	x1, x22
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	fmov	d0, #8.00000000
	fadd	d0, d10, d0
	fsub	d14, d14, d0
L51830:
	adrp	x8, #4030464
	ldrsw	x20, [x8, #2160]
	ldr	x0, [x19, x20]
	adrp	x27, #4005888
	cbz	x0, L518a8
	fmul	d0, d8, d13
	ldr	x1, [x27, #1824]
	fmov	d10, #20.00000000
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	frintp	d0, d0
	fsub	d1, d14, d9
	fmul	d1, d1, d13
	mov	x8, #4630826316843712512
	fmov	d2, x8
	fmaxnm	d1, d1, d2
	fcmp	d0, d1
	fcsel	d11, d0, d1, mi
	fsub	d0, d14, d11
	fmov	d1, #-20.00000000
	fadd	d1, d12, d1
	fmul	d1, d1, d13
	ldr	x0, [x19, x20]
	mov	x1, x22
	mov	v2.16b, v11.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	fmov	d0, #10.00000000
	fadd	d0, d11, d0
	fsub	d14, d14, d0
L518a8:
	fmov	d10, #20.00000000
	fsub	d11, d14, d9
	adrp	x8, #4030464
	ldrsw	x28, [x8, #2152]
	ldr	x0, [x19, x28]
	adrp	x8, #4005888
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L518f0
	adrp	x8, #4009984
	ldr	x1, [x8, #1352]  // sel folded
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w20, w0, #0x1
	b	L518f4
L518f0:
	mov	w20, #0
L518f4:
	fmaxnm	d10, d11, d10
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	ldp	q0, q1, [x26]
	stp	q0, q1, [sp, #16]
	ldr	q0, [x26, #32]
	str	q0, [sp, #48]
	ldr	x1, [x25, #3712]
	add	x2, sp, #16
	bl	imp_objc_msgSend
	eor	w23, w20, #0x1
	ldr	x0, [x19, x28]
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w23, #0, L519c4
	ldr	x0, [x19, x28]
	ldr	x1, [x27, #1824]
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	frintp	d0, d1
	mov	x8, #4630544841867001856
	fmov	d1, x8
	fminnm	d11, d0, d1
	fmov	d14, #22.00000000
	fadd	d0, d11, d14
	fsub	d0, d12, d0
	fmul	d12, d0, d13
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2148]
	ldr	x0, [x19, x8]
	fmov	d3, #20.00000000
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	fadd	d1, d12, d14
	ldr	x0, [x19, x28]
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	ldr	x1, [x24, #32]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	b	L51a24
L519c4:
	adrp	x8, #4030464
	ldrsw	x20, [x8, #2148]
	ldr	x0, [x19, x20]
	adrp	x8, #4001792
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	ldr	x1, [x27, #1824]
	mov	x8, #9218868437227405311
	fmov	d1, x8
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	frintp	d0, d1
	mov	x8, #4631107791820423168
	fmov	d1, x8
	fminnm	d3, d0, d1
	fsub	d0, d12, d3
	fmul	d1, d0, d13
	ldr	x0, [x19, x20]
	mov	x1, x22
	mov	v0.16b, v9.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
L51a24:
	ldr	x20, [sp]
	ldr	x0, [x19, x20]
	cbz	x0, L51a80
	ldr	x24, [sp, #8]
	mov	x1, x24
	bl	imp_objc_msgSend
	fcmp	d3, d15
	b.le	L51a54
	ldr	x0, [x19, x20]
	mov	x1, x24
	bl	imp_objc_msgSend
	b	L51a5c
L51a54:
	mov	x8, #4630826316843712512
	fmov	d3, x8
L51a5c:
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d2, d8, d0
	ldr	x0, [x19, x20]
	mov	x8, #4633078116657397760
	fmov	d1, x8
	fmov	d0, #16.00000000
	mov	x1, x22
	bl	imp_objc_msgSend
L51a80:
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	ldp	d13, d12, [sp, #144]
	ldp	d15, d14, [sp, #128]
	add	sp, sp, #288
	ret
L51ab0:
	ldrsw	x8, [x27, #2144]
	ldr	x0, [x19, x8]
	ldr	x20, [x25, #3160]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldrsw	x8, [x23, #2136]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2168]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2132]
	ldr	x0, [x19, x8]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d2, d8, d0
	fmov	d0, #-24.00000000
	fadd	d3, d9, d0
	ldr	x0, [x19, x28]
	adrp	x8, #4001792
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, #16.00000000
	fmov	d1, #12.00000000
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	ldp	d11, d10, [sp, #160]
	ldp	d13, d12, [sp, #144]
	ldp	d15, d14, [sp, #128]
	add	sp, sp, #288
	b	imp_objc_msgSend

// @function 51c2c CLDRowView -setTileTop: v24@0:8d16
CLDRowView_setTileTop__51c2c:
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2224]
	str	d0, [x0, x8]
	ret

// @function 51c4c CLDRowView -setTileBottom: v24@0:8d16
CLDRowView_setTileBottom__51c4c:
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2228]
	str	d0, [x0, x8]
	ret

// @function 51cac CLDRowView -.cxx_destruct v16@0:8
CLDRowView__cxx_destruct_51cac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2212]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2192]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2188]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2180]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2128]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2208]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2176]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2240]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2236]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2184]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2172]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2132]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2168]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2200]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2164]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2156]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2160]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2152]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2148]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2140]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2144]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4030464
	ldrsw	x8, [x8, #2136]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
