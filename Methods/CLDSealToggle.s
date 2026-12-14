// @function 4b65c CLDSealToggle -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDSealToggle_initWithFrame__4b65c:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x8, #4055040
	ldr	x8, [x8, #1280]
	stp	x0, x8, [sp, #16]
	adrp	x8, #4026368
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	add	x0, sp, #16
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L4ba94
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2084]
	mov	x9, #-1
	str	x9, [x19, x8]
	adrp	x23, #4050944
	ldr	x0, [x23, #3376]
	adrp	x8, #4026368
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4055040
	ldrsw	x21, [x8, #2088]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #4030464
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x19, x21]
	adrp	x8, #4030464
	ldr	x21, [x8]  // sel addSublayer:
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4050944
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x26, x0
	adrp	x8, #4050944
	ldr	x25, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #4030464
	ldr	x22, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #12.00000000
	mov	x1, x22
	mov	w2, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	str	x1, [sp, #8]
	adrp	x2, #3780608  // str "checkmark"
	add	x2, x2, #256
	mov	x0, x25
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4026368
	ldr	x25, [x8, #3088]  // sel initWithImage:
	mov	x0, x26
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldrsw	x24, [x8, #2092]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #4026368
	ldr	x26, [x8, #3016]  // sel setContentMode:
	mov	x1, x26
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #4030464
	ldr	x28, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x24]
	adrp	x8, #4026368
	ldr	x27, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x23, #3376]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4055040
	ldrsw	x23, [x8, #2096]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #4026368
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3792896  // str "cld.switchTrack"
	add	x2, x2, #1504
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x2, [x19, x23]
	adrp	x8, #4034560
	ldr	x1, [x8, #216]  // sel insertSublayer:atIndex:
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #4050944
	ldr	x0, [x8, #2744]
	adrp	x8, #4026368
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldrsw	x23, [x8, #2100]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	mov	x1, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3674112
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	ldr	x0, [x19, x23]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x2, [x19, x23]
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x0, [x8, #2832]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #4055040
	ldrsw	x24, [x8, #2104]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x24]
	adrp	x8, #4026368
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	adrp	x8, #2183168
	ldr	d0, [x8, #1792]
	fmov	d1, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #4026368
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	adrp	x8, #2183168
	ldr	d0, [x8, #1568]
	fmov	d1, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, x24]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4050944
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #4050944
	ldr	x21, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	fmov	d0, #11.00000000
	mov	x1, x22
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #8]
	adrp	x2, #3780608  // str "checkmark"
	add	x2, x2, #256
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldrsw	x20, [x8, #2108]
	ldr	x8, [x19, x20]
	str	x0, [x19, x20]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	mov	x1, x26
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	ldr	x2, [x19, x20]
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldr	x3, [x8, #1120]  // sel tapped
	adrp	x8, #4030464
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
L4ba94:
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	ret

// @function 4bab8 CLDSealToggle -intrinsicContentSize {CGSize=dd}16@0:8
CLDSealToggle_intrinsicContentSize_4bab8:
	fmov	d0, #30.00000000
	mov	v1.16b, v0.16b
	ret

// @function 4bac4 CLDSealToggle -trackRect {CGRect={CGPoint=dd}{CGSize=dd}}16@0:8
CLDSealToggle_trackRect_4bac4:
	stp	d15, d14, [sp, #-112]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #4050944
	ldr	x0, [x8, #2640]
	adrp	x8, #4026368
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x20, #1
	b.eq	L4bb8c
	cbnz	x20, L4bb98
	adrp	x8, #4026368
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	bl	imp_CGRectGetMaxX
	mov	x8, #-4590856870150799360
	fmov	d1, x8
	fadd	d10, d0, d1
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidY
	fmov	d1, #-16.00000000
	fadd	d1, d0, d1
	mov	x8, #4629700416936869888
	fmov	d8, x8
	mov	x8, #4632515166703976448
	fmov	d9, x8
	b	L4bbf4
L4bb8c:
	fmov	d8, #28.00000000
	mov	x8, #4631670741773844480
	b	L4bba0
L4bb98:
	fmov	d8, #24.00000000
	mov	x8, #4631107791820423168
L4bba0:
	fmov	d9, x8
	adrp	x8, #4026368
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v3.16b
	bl	imp_CGRectGetMaxX
	fsub	d0, d0, d9
	fmov	d1, #4.00000000
	fadd	d10, d0, d1
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectGetMidY
	fmov	d1, #-0.50000000
	fmul	d1, d8, d1
	fadd	d1, d0, d1
L4bbf4:
	mov	v0.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #112
	ret

// @function 4bc20 CLDSealToggle -knobRectOn: {CGRect={CGPoint=dd}{CGSize=dd}}20@0:8B16
CLDSealToggle_knobRectOn__4bc20:
	stp	d15, d14, [sp, #-112]!
	stp	d13, d12, [sp, #16]
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4050944
	ldr	x0, [x8, #2640]
	adrp	x8, #4026368
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4034560
	ldr	x1, [x8, #1128]  // sel trackRect
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v9.16b, v3.16b
	cmp	x21, #1
	b.eq	L4bcf8
	cbnz	x21, L4bd48
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2112]
	ldrb	w8, [x20, x8]
	cmp	w19, #0
	fmov	d13, #16.00000000
	fmov	d0, #24.00000000
	fcsel	d0, d0, d13, ne
	cmp	w8, #0
	fmov	d1, #28.00000000
	fcsel	d8, d0, d1, eq
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	cbz	w19, L4bd8c
	bl	imp_CGRectGetMaxX
	fmov	d1, #-16.00000000
	fadd	d0, d0, d1
	b	L4bd94
L4bcf8:
	fmov	d0, #-4.00000000
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2112]
	ldrb	w8, [x20, x8]
	fadd	d13, d9, d0
	cmp	w8, #0
	fmov	d0, #9.00000000
	fmov	d1, #4.00000000
	fcsel	d0, d1, d0, eq
	fadd	d8, d13, d0
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	cbz	w19, L4bdbc
	bl	imp_CGRectGetMaxX
	fmov	d1, #-2.00000000
	fadd	d0, d0, d1
	fsub	d14, d0, d8
	b	L4bdc8
L4bd48:
	cmp	w19, #0
	fmov	d0, #9.00000000
	fmov	d1, #12.00000000
	fcsel	d8, d1, d0, ne
	fsub	d0, d9, d8
	fmov	d1, #0.50000000
	fmul	d13, d0, d1
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	cbz	w19, L4bde8
	bl	imp_CGRectGetMaxX
	fsub	d0, d0, d13
	fsub	d0, d0, d8
	fmov	d1, #-2.00000000
	b	L4bdf4
L4bd8c:
	bl	imp_CGRectGetMinX
	fadd	d0, d0, d13
L4bd94:
	fmov	d1, #0.50000000
	fmul	d13, d8, d1
	fsub	d14, d0, d13
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	fsub	d1, d0, d13
	b	L4be18
L4bdbc:
	bl	imp_CGRectGetMinX
	fmov	d1, #2.00000000
	fadd	d14, d0, d1
L4bdc8:
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMinY
	fmov	d1, #2.00000000
	fadd	d1, d0, d1
	b	L4be1c
L4bde8:
	bl	imp_CGRectGetMinX
	fadd	d0, d13, d0
	fmov	d1, #2.00000000
L4bdf4:
	fadd	d14, d0, d1
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	fmov	d1, #-0.50000000
	fmul	d1, d8, d1
	fadd	d1, d0, d1
L4be18:
	mov	v13.16b, v8.16b
L4be1c:
	mov	v0.16b, v14.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	ldp	d13, d12, [sp, #16]
	ldp	d15, d14, [sp], #112
	ret

// @function 4be48 CLDSealToggle -layoutSubviews v16@0:8
CLDSealToggle_layoutSubviews_4be48:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4055040
	ldr	x8, [x8, #1280]
	stp	x0, x8, [sp]
	adrp	x8, #4030464
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4026368
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldrsw	x23, [x8, #2088]
	ldr	x0, [x19, x23]
	adrp	x8, #4026368
	ldr	x21, [x8, #3120]  // sel setFrame:
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldr	x22, [x8, #3488]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d4, #3.00000000
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	adrp	x8, #4034560
	ldr	x1, [x8, #688]  // sel sparkPathInRect:lobes:amplitude:
	adrp	x8, #2183168
	ldr	d4, [x8, #1712]
	mov	x0, x22
	mov	w2, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x23]
	adrp	x8, #4030464
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2092]
	ldr	x0, [x19, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #4034560
	ldr	x1, [x8, #1136]  // sel paint
	mov	x0, x19
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 4bf6c CLDSealToggle -paint v16@0:8
CLDSealToggle_paint_4bf6c:
	sub	sp, sp, #208
	stp	d13, d12, [sp, #64]
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x19, x0
	adrp	x8, #3674112
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #4050944
	ldr	x0, [x8, #2640]
	adrp	x8, #4026368
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2088]
	ldr	x0, [x19, x8]
	adrp	x8, #4026368
	ldr	x23, [x8, #3160]  // sel setHidden:
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4055040
	ldrsw	x8, [x8, #2092]
	ldr	x0, [x19, x8]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldrsw	x20, [x8, #2096]
	ldr	x0, [x19, x20]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldrsw	x21, [x8, #2100]
	ldr	x0, [x19, x21]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	cmp	x24, #0
	cset	w2, ne
	adrp	x8, #4050944
	ldrsw	x26, [x8, #2108]
	ldr	x0, [x19, x26]
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #4050944
	ldrsw	x8, [x8, #2084]
	str	x24, [x19, x8]
	adrp	x8, #4030464
	ldr	x1, [x8, #1128]  // sel trackRect
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x25, #4046848
	ldr	x0, [x25, #2856]
	adrp	x8, #4026368
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x25, #2856]
	adrp	x8, #4026368
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x28, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x19, x20]
	adrp	x8, #4022272
	ldr	x27, [x8, #3120]  // sel setFrame:
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x0, [x8, #3200]
	fmov	d13, #0.50000000
	fmul	d4, d11, d13
	adrp	x8, #4030464
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	adrp	x8, #4026368
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4026368
	cmp	x24, #1
	str	x27, [sp, #32]
	b.eq	L4c1cc
	cbnz	x24, L4c22c
	adrp	x8, #4030464
	ldr	x1, [x8, #1144]  // sel m3Track
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldr	x1, [x8, #1152]  // sel m3Knob
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	adrp	x8, #4022272
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4050944
	ldrsw	x8, [x8, #2104]
	add	x27, x19, x8
	ldr	x0, [x27]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L4c774
L4c1cc:
	stp	x28, x26, [sp, #8]
	ldr	x24, [x8, #2792]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x9, #4026368
	str	x22, [sp, #24]
	cbz	w0, L4c278
	adrp	x8, #4022272
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2179072
	ldr	d0, [x8, #1864]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	w22, #0
	mov	w28, #1
	b	L4c2a0
L4c22c:
	str	x28, [sp, #8]
	adrp	x8, #4022272
	ldr	x1, [x8, #3064]  // sel textPrimary
	str	x22, [sp, #24]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #4026368
	ldr	x24, [x8, #2792]  // sel isOn
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x26, [sp, #16]
	tbz	w0, #0, L4c5b8
	mov	w22, #0
	mov	x27, x25
	b	L4c5dc
L4c278:
	adrp	x8, #4046848
	ldr	x0, [x8, #2696]
	ldr	x1, [x9, #24]
	adrp	x8, #2179072
	ldr	d1, [x8, #3152]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	w28, #0
	mov	w22, #1
L4c2a0:
	mov	x0, x27
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #4022272
	ldr	x25, [x8, #3136]  // sel CGColor
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	adrp	x8, #4030464
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	cbz	w22, L4c2dc
	mov	x0, x27
	bl	imp_objc_release
L4c2dc:
	cbz	w28, L4c2f0
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L4c2f0:
	adrp	x22, #4046848
	ldr	x27, [x22, #2696]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	w0, #0
	adrp	x8, #2179072
	ldr	d0, [x8, #3144]
	fmov	d1, #0.25000000
	fcsel	d1, d1, d0, ne
	adrp	x8, #4026368
	ldr	x26, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d8, #1.00000000
	mov	x0, x27
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	adrp	x8, #4030464
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, x20]
	adrp	x8, #4026368
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2696]
	adrp	x8, #4050944
	ldrsw	x8, [x8, #2112]
	ldrb	w8, [x19, x8]
	cmp	w8, #0
	cset	w8, eq
	adrp	x9, #2183168
	add	x9, x9, #128
	ldr	d1, [x9, w8, uxtw #3]
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, x21]
	adrp	x8, #4022272
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x22, #2696]
	adrp	x8, #4022272
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x0, [x19, x21]
	adrp	x8, #4022272
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #2183168
	ldr	s0, [x8, #208]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #4.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #2.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4050944
	ldrsw	x8, [x8, #2104]
	add	x27, x19, x8
	ldr	x0, [x27]
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x22, #2696]
	adrp	x8, #2179072
	ldr	d1, [x8, #1672]
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #40]
	ldr	x0, [x22, #2696]
	fmov	d1, xzr
	mov	x1, x26
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp, #48]
	adrp	x8, #4046848
	ldr	x0, [x8, #2592]
	adrp	x8, #4022272
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #40
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x27]
	adrp	x8, #4022272
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldp	x26, x22, [sp, #16]
	ldr	x28, [sp, #8]
	b	L4c774
L4c5b8:
	adrp	x8, #4046848
	ldr	x0, [x8, #2696]
	adrp	x8, #4022272
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w22, #1
L4c5dc:
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	adrp	x8, #4022272
	ldr	x26, [x8, #3136]  // sel CGColor
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	adrp	x8, #4030464
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	cbz	w22, L4c614
	mov	x0, x27
	bl	imp_objc_release
L4c614:
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	tbz	w0, #0, L4c638
	mov	x28, x8
	mov	w22, #0
	mov	x27, x25
	b	L4c660
L4c638:
	mov	x28, x8
	ldr	x1, [x8, #4024]
	adrp	x8, #2179072
	ldr	d0, [x8, #1616]
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w22, #1
L4c660:
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x20]
	adrp	x8, #4030464
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	cbz	w22, L4c690
	mov	x0, x27
	bl	imp_objc_release
L4c690:
	ldr	x0, [x19, x20]
	adrp	x8, #4026368
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	adrp	x8, #2179072
	ldr	d0, [x8, #2000]
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x26, [sp, #16]
	tbz	w0, #0, L4c6d4
	adrp	x8, #4022272
	ldr	x1, [x8, #3112]  // sel bg
	ldr	x22, [sp, #24]
	mov	x0, x22
	bl	imp_objc_msgSend
	b	L4c6ec
L4c6d4:
	ldr	x1, [x28, #4024]
	adrp	x8, #2179072
	ldr	d0, [x8, #1608]
	mov	x0, x25
	bl	imp_objc_msgSend
	ldr	x22, [sp, #24]
L4c6ec:
	ldr	x28, [sp, #8]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
	adrp	x8, #4022272
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	adrp	x8, #4022272
	ldr	x24, [x8, #2984]  // sel layer
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	fmov	s0, wzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4050944
	ldrsw	x8, [x8, #2104]
	add	x27, x19, x8
	ldr	x0, [x27]
	mov	x1, x23
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L4c774:
	adrp	x8, #4046848
	ldr	x0, [x8, #2856]
	adrp	x8, #4026368
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #4026368
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4030464
	ldr	x1, [x8, #1160]  // sel knobRectOn:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	ldr	x0, [x19, x21]
	adrp	x8, #4030464
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	ldr	x0, [x19, x21]
	adrp	x8, #4026368
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	fmul	d8, d11, d13
	ldr	x0, [x19, x21]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4022272
	ldr	x23, [x8, #2992]  // sel setCornerRadius:
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x28
	bl	imp_objc_msgSend
	fmov	d4, xzr
	fmov	d5, xzr
	bl	imp_CGRectInset
	ldr	x0, [x27]
	ldr	x20, [sp, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x0, [x27]
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	mov	x1, x28
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3670016
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L4c8ec
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	ldp	d13, d12, [sp, #64]
	add	sp, sp, #208
	ret
L4c8ec:
	bl	imp___stack_chk_fail

// @function 4c8f0 CLDSealToggle -m3Track v16@0:8
CLDSealToggle_m3Track_4c8f0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #4046848
	ldr	x0, [x8, #2640]
	adrp	x8, #4022272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x21, [x8, #2792]  // sel isOn
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x22, #4022272
	adrp	x8, #4022272
	cbz	w0, L4c970
	mov	x27, x8
	ldr	x1, [x8, #3096]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w26, #0
	mov	w28, #1
	b	L4c9ac
L4c970:
	mov	x27, x8
	adrp	x8, #4022272
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [x22, #4024]
	adrp	x8, #2179072
	ldr	d0, [x8, #1712]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	w28, #0
	mov	w26, #1
L4c9ac:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #4022272
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4050944
	ldrsw	x25, [x8, #2096]
	ldr	x0, [x19, x25]
	adrp	x8, #4030464
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	cbz	w26, L4c9f8
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L4c9f8:
	cbz	w28, L4ca04
	mov	x0, x23
	bl	imp_objc_release
L4ca04:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L4ca30
	ldr	x1, [x27, #3096]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w26, #0
	mov	w24, #1
	b	L4ca6c
L4ca30:
	adrp	x8, #4022272
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2179072
	ldr	d0, [x8, #1608]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w24, #0
	mov	w26, #1
L4ca6c:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x19, x25]
	adrp	x8, #4030464
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	cbz	w26, L4caa8
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L4caa8:
	cbz	w24, L4cab4
	mov	x0, x21
	bl	imp_objc_release
L4cab4:
	ldr	x0, [x19, x25]
	adrp	x8, #4026368
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 4cae8 CLDSealToggle -m3Knob v16@0:8
CLDSealToggle_m3Knob_4cae8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4046848
	ldr	x0, [x8, #2640]
	adrp	x8, #4022272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x21, [x8, #2792]  // sel isOn
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L4cb6c
	adrp	x8, #4046848
	ldr	x0, [x8, #2696]
	adrp	x8, #4026368
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2183168
	ldr	d1, [x8, #72]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w26, #0
	mov	w25, #1
	b	L4cba8
L4cb6c:
	adrp	x8, #4022272
	ldr	x1, [x8, #3240]  // sel textMuted
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2179072
	ldr	d0, [x8, #1864]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w25, #0
	mov	w26, #1
L4cba8:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #4050944
	ldrsw	x24, [x8, #2100]
	ldr	x0, [x19, x24]
	adrp	x8, #4022272
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	bl	imp_objc_msgSend
	cbz	w26, L4cbe0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L4cbe0:
	cbz	w25, L4cbec
	mov	x0, x22
	bl	imp_objc_release
L4cbec:
	adrp	x8, #4022272
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4050944
	ldrsw	x23, [x8, #2108]
	ldr	x0, [x19, x23]
	adrp	x8, #4022272
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	ucvtf	d0, w0
	ldr	x0, [x19, x23]
	adrp	x8, #4026368
	ldr	x1, [x8, #32]  // sel setAlpha:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x24]
	adrp	x8, #4022272
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #4022272
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 4cc88 CLDSealToggle -setOn: v20@0:8B16
CLDSealToggle_setOn__4cc88:
	adrp	x8, #4030464
	ldr	x1, [x8, #1176]  // sel setOn:animated:
	mov	w3, #0
	b	imp_objc_msgSend

// @function 4cc98 CLDSealToggle -setOn:animated: v24@0:8B16B20
CLDSealToggle_setOn_animated__4cc98:
	sub	sp, sp, #176
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x21, x3
	mov	x19, x0
	adrp	x8, #4050944
	ldrsw	x8, [x8, #2116]
	strb	w2, [x0, x8]
	adrp	x8, #4046848
	ldr	x0, [x8, #2640]
	adrp	x8, #4022272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w21, #0, L4cdc0
	adrp	x21, #4046848
	ldr	x0, [x21, #2856]
	adrp	x8, #4026368
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	cmp	x20, #1
	cset	w8, eq
	adrp	x9, #2179072
	add	x9, x9, #3584
	ldr	d0, [x9, w8, uxtw #3]
	adrp	x8, #4030464
	ldr	x1, [x8, #1184]  // sel setAnimationDuration:
	bl	imp_objc_msgSend
	adrp	x8, #4030464
	ldr	x1, [x8, #1192]  // sel paintTrackOnly
	mov	x0, x19
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #4026368
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	cbz	x20, L4cde0
	ldr	x0, [x8, #2744]
	adrp	x8, #3670016
	ldr	x8, [x8, #768]
	cmp	x20, #1
	b.ne	L4ce48
	str	x8, [sp, #48]
	adrp	x8, #2179072
	ldr	d0, [x8, #1600]
	adr	x8, #320
	nop
	adrp	x9, #3670016
	add	x9, x9, #2368
	str	d0, [sp, #56]
	stp	x8, x9, [sp, #64]
	str	x19, [sp, #80]
	adrp	x8, #4022272
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2183168
	ldr	d2, [x8, #80]
	adrp	x8, #2179072
	ldr	d3, [x8, #1624]
	fmov	d0, #0.50000000
	fmov	d1, xzr
	add	x3, sp, #48
	b	L4ce38
L4cdc0:
	adrp	x8, #4030464
	ldr	x1, [x8, #1136]  // sel paint
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	add	sp, sp, #176
	b	imp_objc_msgSend
L4cde0:
	ldr	x0, [x8, #2744]
	adrp	x8, #3670016
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-72]
	adrp	x8, #2179072
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	adrp	x9, #3670016
	add	x9, x9, #2368
	stur	d0, [x29, #-64]
	stp	x8, x9, [x29, #-56]
	stur	x19, [x29, #-40]
	adrp	x8, #4022272
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2179072
	ldr	d0, [x8, #1632]
	adrp	x8, #2183168
	ldr	d2, [x8, #88]
	fmov	d3, #0.50000000
	fmov	d1, xzr
	sub	x3, x29, #72
L4ce38:
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L4ce98
L4ce48:
	str	x8, [sp, #8]
	adrp	x8, #2179072
	ldr	d0, [x8, #1600]
	adr	x8, #120
	nop
	adrp	x9, #3670016
	add	x9, x9, #2368
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #4026368
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #2179072
	ldr	d0, [x8, #3144]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	w2, #4
	movk	w2, #2, lsl #16
	mov	x4, #0
	bl	imp_objc_msgSend
L4ce98:
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	add	sp, sp, #176
	ret

// @function 4cedc CLDSealToggle -paintTrackOnly v16@0:8
CLDSealToggle_paintTrackOnly_4cedc:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	adrp	x8, #4046848
	ldr	x0, [x8, #2640]
	adrp	x8, #4022272
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4026368
	ldr	x21, [x8, #4032]  // sel design
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L4cf94
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L4cfa8
	adrp	x8, #4026368
	ldr	x1, [x8, #2792]  // sel isOn
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L4cfe8
	adrp	x8, #4022272
	ldr	x1, [x8, #3096]  // sel accentBright
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2179072
	ldr	d0, [x8, #1864]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w24, #0
	mov	w23, #1
	b	L4d014
L4cf94:
	adrp	x8, #4030464
	ldr	x1, [x8, #1144]  // sel m3Track
	mov	x0, x20
	bl	imp_objc_msgSend
	b	L4d13c
L4cfa8:
	adrp	x8, #4022272
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4026368
	ldr	x22, [x8, #2792]  // sel isOn
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L4d05c
	mov	w26, #0
	mov	x24, x21
	b	L4d080
L4cfe8:
	adrp	x8, #4046848
	ldr	x0, [x8, #2696]
	adrp	x8, #4026368
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2179072
	ldr	d1, [x8, #3152]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	w23, #0
	mov	w24, #1
L4d014:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	adrp	x8, #4018176
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2096]
	ldr	x0, [x20, x8]
	adrp	x8, #4026368
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	cbz	w24, L4d054
	mov	x0, x22
	bl	imp_objc_release
L4d054:
	cbnz	w23, L4d12c
	b	L4d13c
L4d05c:
	adrp	x8, #4042752
	ldr	x0, [x8, #2696]
	adrp	x8, #4018176
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	w26, #1
L4d080:
	mov	x0, x24
	bl	imp_objc_retainAutorelease
	adrp	x8, #4018176
	ldr	x23, [x8, #3136]  // sel CGColor
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4046848
	ldrsw	x25, [x8, #2096]
	ldr	x0, [x20, x25]
	adrp	x8, #4026368
	ldr	x1, [x8, #824]  // sel setFillColor:
	bl	imp_objc_msgSend
	cbz	w26, L4d0c0
	mov	x0, x24
	bl	imp_objc_release
L4d0c0:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L4d0dc
	mov	w24, #0
	mov	x22, x21
	b	L4d104
L4d0dc:
	adrp	x8, #4018176
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2174976
	ldr	d0, [x8, #1616]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w24, #1
L4d104:
	mov	x0, x22
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x20, x25]
	adrp	x8, #4026368
	ldr	x1, [x8, #856]  // sel setStrokeColor:
	bl	imp_objc_msgSend
	cbz	w24, L4d134
L4d12c:
	mov	x0, x22
	bl	imp_objc_release
L4d134:
	mov	x0, x21
	bl	imp_objc_release
L4d13c:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 4d158 CLDSealToggle -paintKnobOnly v16@0:8
CLDSealToggle_paintKnobOnly_4d158:
	stp	d13, d12, [sp, #-112]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #4042752
	ldr	x0, [x8, #2640]
	adrp	x8, #4018176
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4022272
	ldr	x22, [x8, #2792]  // sel isOn
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4026368
	ldr	x1, [x8, #1160]  // sel knobRectOn:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #4046848
	ldrsw	x24, [x8, #2100]
	ldr	x0, [x19, x24]
	adrp	x8, #4026368
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	bl	imp_objc_msgSend
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	ldr	x0, [x19, x24]
	adrp	x8, #4022272
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d8, d11, d0
	ldr	x0, [x19, x24]
	adrp	x8, #4018176
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4018176
	ldr	x21, [x8, #2992]  // sel setCornerRadius:
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4022272
	ldr	x23, [x8, #4032]  // sel design
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L4d2cc
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L4d2e0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L4d33c
	adrp	x8, #4018176
	ldr	x1, [x8, #3112]  // sel bg
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L4d31c
L4d2cc:
	adrp	x8, #4026368
	ldr	x1, [x8, #1152]  // sel m3Knob
	mov	x0, x19
	bl	imp_objc_msgSend
	b	L4d39c
L4d2e0:
	adrp	x8, #4042752
	ldr	x0, [x8, #2696]
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2112]
	ldrb	w8, [x19, x8]
	cmp	w8, #0
	cset	w8, eq
	adrp	x9, #2179072
	add	x9, x9, #128
	ldr	d1, [x9, w8, uxtw #3]
	adrp	x8, #4022272
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
L4d31c:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x24]
	adrp	x8, #4018176
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	b	L4d394
L4d33c:
	adrp	x8, #4018176
	ldr	x1, [x8, #3064]  // sel textPrimary
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4018176
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #2174976
	ldr	d0, [x8, #1608]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, x24]
	adrp	x8, #4018176
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L4d394:
	mov	x0, x22
	bl	imp_objc_release
L4d39c:
	ldr	x0, [x19, x24]
	adrp	x8, #4018176
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldrsw	x22, [x8, #2104]
	ldr	x0, [x19, x22]
	adrp	x8, #4018176
	ldr	x1, [x8, #3120]  // sel setFrame:
	bl	imp_objc_msgSend
	ldr	x0, [x19, x22]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #112
	b	imp_objc_release

// @function 4d3f8 CLDSealToggle -setPressedLook: v20@0:8B16
CLDSealToggle_setPressedLook__4d3f8:
	sub	sp, sp, #192
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2112]
	ldrb	w9, [x0, x8]
	cmp	w9, w2
	b.eq	L4d590
	mov	x20, x2
	mov	x19, x0
	strb	w2, [x0, x8]
	adrp	x8, #4042752
	ldr	x0, [x8, #2640]
	adrp	x8, #4018176
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #4042752
	cbz	x21, L4d4d8
	ldr	x0, [x8, #2744]
	adrp	x8, #3665920
	ldr	x8, [x8, #768]
	cmp	x21, #1
	b.ne	L4d540
	str	x8, [sp, #56]
	adrp	x8, #2174976
	ldr	d0, [x8, #1600]
	str	d0, [sp, #64]
	adr	x8, #292
	nop
	adrp	x9, #3665920
	add	x9, x9, #3824
	stp	x8, x9, [sp, #72]
	str	x19, [sp, #88]
	strb	w20, [sp, #96]
	adrp	x8, #4018176
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2174976
	ldr	d0, [x8, #1632]
	nop
	ldr	d2, [x8, #2008]
	nop
	ldr	d3, [x8, #1576]
	fmov	d1, xzr
	add	x3, sp, #56
	b	L4d530
L4d4d8:
	ldr	x0, [x8, #2744]
	adrp	x8, #3665920
	ldr	x8, [x8, #768]
	stur	x8, [x29, #-72]
	adrp	x8, #2174976
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	adrp	x9, #3665920
	add	x9, x9, #2368
	stur	d0, [x29, #-64]
	stp	x8, x9, [x29, #-56]
	stur	x19, [x29, #-40]
	adrp	x8, #4018176
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2174976
	ldr	d2, [x8, #2008]
	nop
	ldr	d3, [x8, #1576]
	fmov	d0, #0.25000000
	fmov	d1, xzr
	sub	x3, x29, #72
L4d530:
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L4d590
L4d540:
	str	x8, [sp, #8]
	adrp	x8, #2174976
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #264
	nop
	adrp	x9, #3665920
	add	x9, x9, #3824
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	strb	w20, [sp, #48]
	adrp	x8, #4022272
	ldr	x1, [x8, #1240]  // sel animateWithDuration:delay:options:animations:completion:
	adrp	x8, #2174976
	ldr	d0, [x8, #2976]
	fmov	d1, xzr
	add	x3, sp, #8
	mov	w2, #4
	mov	x4, #0
	bl	imp_objc_msgSend
L4d590:
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	add	sp, sp, #192
	ret

// @function 4d6ec CLDSealToggle -beginTrackingWithTouch:withEvent: B32@0:8@16@24
CLDSealToggle_beginTrackingWithTouch_withEvent__4d6ec:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x0
	adrp	x8, #4026368
	ldr	x21, [x8, #1208]  // sel setPressedLook:
	mov	x0, x3
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #4046848
	ldr	x8, [x8, #1280]
	stp	x20, x8, [sp]
	adrp	x8, #4026368
	ldr	x1, [x8, #1216]  // sel beginTrackingWithTouch:withEvent:
	mov	x0, sp
	mov	x2, x19
	mov	x3, x22
	bl	imp_objc_msgSendSuper2
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 4d788 CLDSealToggle -endTrackingWithTouch:withEvent: v32@0:8@16@24
CLDSealToggle_endTrackingWithTouch_withEvent__4d788:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4046848
	ldr	x8, [x8, #1280]
	stp	x0, x8, [sp]
	adrp	x8, #4026368
	ldr	x1, [x8, #1224]  // sel endTrackingWithTouch:withEvent:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4026368
	ldr	x1, [x8, #1208]  // sel setPressedLook:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 4d7dc CLDSealToggle -cancelTrackingWithEvent: v24@0:8@16
CLDSealToggle_cancelTrackingWithEvent__4d7dc:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4046848
	ldr	x8, [x8, #1280]
	stp	x0, x8, [sp]
	adrp	x8, #4026368
	ldr	x1, [x8, #1232]  // sel cancelTrackingWithEvent:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	adrp	x8, #4026368
	ldr	x1, [x8, #1208]  // sel setPressedLook:
	mov	x0, x19
	mov	w2, #0
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 4d830 CLDSealToggle -tapped v16@0:8
CLDSealToggle_tapped_4d830:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4022272
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #4026368
	ldr	x1, [x8, #1176]  // sel setOn:animated:
	mov	x0, x19
	mov	w3, #1
	bl	imp_objc_msgSend
	adrp	x8, #4022272
	ldr	x1, [x8, #1768]  // sel sendActionsForControlEvents:
	mov	x0, x19
	mov	w2, #4096
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 4d890 CLDSealToggle -.cxx_destruct v16@0:8
CLDSealToggle__cxx_destruct_4d890:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2108]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2104]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2100]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2096]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2092]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #4046848
	ldrsw	x8, [x8, #2088]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
