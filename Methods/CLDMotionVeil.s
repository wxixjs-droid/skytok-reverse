// @function 1dbad8 CLDMotionVeil +layerClass #16@0:8
CLDMotionVeil_class_layerClass_1dbad8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #2154496  // str "CABackdropLayer"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	cbnz	x0, L1dbb04
	adrp	x8, #2412544
	ldr	x0, [x8, #3496]
	adrp	x8, #2387968
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
L1dbb04:
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue

// @function 1dbb0c CLDMotionVeil -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDMotionVeil_initWithFrame__1dbb0c:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #2035712
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #2416640
	ldr	x8, [x8, #1608]
	stp	x0, x8, [sp]
	adrp	x8, #2387968
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L1dbd54
	adrp	x8, #2392064
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x0, #2154496  // str "CAFilter"
	add	x0, x0, #1248
	bl	imp_NSClassFromString
	mov	x20, x0
	adrp	x0, #2154496  // str "filterWithType:"
	add	x0, x0, #1280
	bl	imp_NSSelectorFromString
	cbz	x20, L1dbd54
	mov	x21, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1dbd54
	adrp	x2, #2154496  // str "gaussianBlur"
	add	x2, x2, #1312
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2396160
	ldr	x21, [x8, #760]  // sel setValue:forKey:
	adrp	x2, #2260992  // str "blur"
	add	x2, x2, #480
	adrp	x3, #2142208  // str "name"
	add	x3, x3, #1792
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x25, #2412544
	ldr	x0, [x25, #2576]
	adrp	x8, #2387968
	ldr	x1, [x8, #2736]  // sel numberWithInt:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2154496  // str "inputRadius"
	add	x3, x3, #1344
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2576]
	adrp	x8, #2387968
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x3, #2154496  // str "inputNormalizeEdges"
	add	x3, x3, #1376
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	cbz	x20, L1dbce4
	str	x20, [sp, #16]
	adrp	x8, #2412544
	ldr	x0, [x8, #2592]
	adrp	x8, #2387968
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2387968
	ldr	x22, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2396160
	ldr	x1, [x8, #968]  // sel setFilters:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L1dbcec
L1dbce4:
	adrp	x8, #2387968
	ldr	x22, [x8, #2984]  // sel layer
L1dbcec:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x25, #2576]
	adrp	x8, #2387968
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x3, #2154496  // str "scale"
	add	x3, x3, #1408
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1dbd54:
	ldr	x8, [sp, #24]
	adrp	x9, #2035712
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1dbd8c
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L1dbd8c:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L1dbda4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1dbd54
L1dbda4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1dbdac CLDMotionVeil -live B16@0:8
CLDMotionVeil_live_1dbdac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #2387968
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2154496  // str "CABackdropLayer"
	add	x0, x0, #1216
	bl	imp_NSClassFromString
	mov	x2, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1dbe58
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2408448
	ldr	x1, [x8, #4056]  // sel filters
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2387968
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L1dbe5c
L1dbe58:
	mov	w20, #0
L1dbe5c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1dbe78 CLDMotionVeil -placeOver:radius:vertical: v36@0:8@16d24B32
CLDMotionVeil_placeOver_radius_vertical__1dbe78:
	sub	sp, sp, #272
	stp	d15, d14, [sp, #144]
	stp	d13, d12, [sp, #160]
	stp	d11, d10, [sp, #176]
	stp	d9, d8, [sp, #192]
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	stp	x29, x30, [sp, #256]
	add	x29, sp, #256
	mov	x21, x3
	mov	v8.16b, v0.16b
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2392064
	ldr	x1, [x8, #160]  // sel frame
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	adrp	x23, #2412544
	ldr	x0, [x23, #2856]
	adrp	x8, #2392064
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	adrp	x8, #2392064
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2035712
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #96]
	ldr	q0, [x8, #32]
	str	q0, [sp, #128]
	adrp	x8, #2387968
	ldr	x22, [x8, #3712]  // sel setTransform:
	add	x2, sp, #96
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d14, #0.25000000
	fmul	d0, d11, d14
	cmp	w21, #0
	fcsel	d2, d11, d0, ne
	fmul	d0, d12, d14
	fcsel	d3, d0, d12, ne
	adrp	x8, #2396160
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidX
	mov	v13.16b, v0.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	adrp	x8, #2392064
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x20
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	cbz	w21, L1dbfb0
	fmov	d0, #1.00000000
	fmov	d1, #4.00000000
	b	L1dbfb8
L1dbfb0:
	fmov	d0, #4.00000000
	fmov	d1, #1.00000000
L1dbfb8:
	add	x8, sp, #48
	bl	imp_CGAffineTransformMakeScale
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	mov	x2, sp
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2387968
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2412544
	ldr	x0, [x8, #2576]
	fmul	d0, d8, d14
	adrp	x8, #2383872
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2404352
	ldr	x1, [x8, #4064]  // sel setValue:forKeyPath:
	adrp	x3, #2256896  // str "filters.blur.inputRadius"
	add	x3, x3, #512
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L1dc04c:
	nop
	ldr	d0, #542216
	fcmp	d8, d0
	cset	w2, mi
	adrp	x8, #2383872
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2856]
	adrp	x8, #2387968
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #256]
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	d9, d8, [sp, #192]
	ldp	d11, d10, [sp, #176]
	ldp	d13, d12, [sp, #160]
	ldp	d15, d14, [sp, #144]
	add	sp, sp, #272
	ret
	cmp	w1, #1
	b.ne	L1dc0c0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1dc04c
L1dc0c0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1dc0c8 CLDMotionVeil -source @16@0:8
CLDMotionVeil_source_1dc0c8:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2416640
	ldrsw	x8, [x8, #340]
	add	x0, x0, x8
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function 1dc0e8 CLDMotionVeil -setSource: v24@0:8@16
CLDMotionVeil_setSource__1dc0e8:
	mov	x1, x2
	adrp	x8, #2416640
	ldrsw	x8, [x8, #340]
	add	x0, x0, x8
	b	imp_objc_storeWeak

// @function 1dc0fc CLDMotionVeil -last {CGPoint=dd}16@0:8
CLDMotionVeil_last_1dc0fc:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #344]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret

// @function 1dc110 CLDMotionVeil -setLast: v32@0:8{CGPoint=dd}16
CLDMotionVeil_setLast__1dc110:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #344]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret

// @function 1dc154 CLDMotionVeil -setBlurX: v24@0:8d16
CLDMotionVeil_setBlurX__1dc154:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #352]
	str	d0, [x0, x8]
	ret

// @function 1dc174 CLDMotionVeil -setBlurY: v24@0:8d16
CLDMotionVeil_setBlurY__1dc174:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #356]
	str	d0, [x0, x8]
	ret

// @function 1dc194 CLDMotionVeil -setShown: v24@0:8d16
CLDMotionVeil_setShown__1dc194:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #360]
	str	d0, [x0, x8]
	ret

// @function 1dc1d4 CLDMotionVeil -setIdleSince: v24@0:8d16
CLDMotionVeil_setIdleSince__1dc1d4:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #368]
	str	d0, [x0, x8]
	ret

// @function 1dc1e4 CLDMotionVeil -.cxx_destruct v16@0:8
CLDMotionVeil__cxx_destruct_1dc1e4:
	adrp	x8, #2416640
	ldrsw	x8, [x8, #340]
	add	x0, x0, x8
	b	imp_objc_destroyWeak
