// @function 10ea60 CLDBarEdge -initWithFrame: @48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16
CLDBarEdge_initWithFrame__10ea60:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3256320
	ldr	x8, [x8, #1448]
	stp	x0, x8, [sp]
	adrp	x8, #3227648
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, sp
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L10ec04
	adrp	x8, #3231744
	ldr	x20, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x19
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x26, #3252224
	ldr	x0, [x26, #2744]
	adrp	x8, #3227648
	ldr	x21, [x8, #3184]  // sel new
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	ldrsw	x25, [x8, #2988]
	ldr	x8, [x19, x25]
	str	x0, [x19, x25]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x25]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	adrp	x8, #3227648
	ldr	x22, [x8, #4016]  // sel setClipsToBounds:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3252224
	ldr	x0, [x8, #3376]
	adrp	x8, #3227648
	ldr	x23, [x8, #2984]  // sel layer
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3256320
	ldrsw	x24, [x8, #2992]
	ldr	x8, [x19, x24]
	str	x0, [x19, x24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2875392
	ldr	x8, [x8, #912]
	ldr	x2, [x8]
	ldr	x0, [x19, x24]
	adrp	x8, #3239936
	ldr	x1, [x8, #3000]  // sel setFillRule:
	bl	imp_objc_msgSend
	ldr	x24, [x19, x24]
	ldr	x0, [x19, x25]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x2, [x19, x25]
	adrp	x8, #3227648
	ldr	x23, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	ldrsw	x21, [x8, #2996]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x25]
	ldr	x2, [x19, x21]
	mov	x1, x23
	bl	imp_objc_msgSend
L10ec04:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret

// @function 10ec24 CLDBarEdge -updateForBar:page: v32@0:8@16@24
CLDBarEdge_updateForBar_page__10ec24:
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
	sub	sp, sp, #528
	mov	x19, x3
	mov	x26, x0
	adrp	x8, #2875392
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3227648
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x26
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x24, #3252224
	ldr	x0, [x24, #2856]
	adrp	x8, #3231744
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x24, #2856]
	adrp	x8, #3231744
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	ldrsw	x8, [x8, #3000]
	add	x8, x26, x8
	ldp	d0, d1, [x8]
	stp	d11, d8, [sp, #72]
	fcmp	d0, d8
	fccmp	d1, d11, #0, eq
	adrp	x22, #3256320
	b.eq	L10ee78
	ldp	d11, d8, [sp, #72]
	stp	d8, d11, [x8]
	fmov	d0, #0.50000000
	fmul	d12, d11, d0
	fcmp	d8, d11
	fcsel	d0, d8, d11, mi
	fmov	d1, #5.00000000
	fdiv	d0, d0, d1
	fmov	d1, #11.00000000
	fmin	d13, d0, d1
	ldrsw	x8, [x22, #2988]
	ldr	x0, [x26, x8]
	adrp	x8, #3227648
	ldr	x19, [x8, #3120]  // sel setFrame:
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	mov	x27, x24
	ldrsw	x24, [x8, #2992]
	ldr	x0, [x26, x24]
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x8, #3256320
	ldrsw	x8, [x8, #2996]
	ldr	x0, [x26, x8]
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x20, #3252224
	ldr	x0, [x20, #3200]
	adrp	x8, #3235840
	ldr	x19, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	mov	v4.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x22
	mov	x22, x0
	mov	x25, x21
	mov	x21, x23
	ldr	x23, [x20, #3200]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	mov	v4.16b, v13.16b
	mov	v5.16b, v13.16b
	bl	imp_CGRectInset
	fsub	d4, d12, d13
	fmov	d5, xzr
	fmaxnm	d4, d4, d5
	mov	x0, x23
	mov	x23, x21
	mov	x21, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3235840
	ldr	x1, [x8, #928]  // sel appendPath:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	mov	x22, x28
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #4048]  // sel CGPath
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x0, [x26, x24]
	mov	x24, x27
	adrp	x8, #3231744
	ldr	x1, [x8, #4056]  // sel setPath:
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L10ee78:
	adrp	x8, #3256320
	ldrsw	x28, [x8, #3004]
	ldrb	w8, [x26, x28]
	adrp	x19, #3256320
	adrp	x20, #3256320
	cbz	w8, L10eed0
	ldrsw	x25, [x19, #3008]
	ldrb	w8, [x26, x25]
	cbz	w8, L10f208
	ldrsw	x8, [x20, #3012]
	add	x8, x26, x8
	ldr	d0, [x8]
	ldr	d1, [sp, #80]
	fabd	d1, d0, d1
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	L10eed0
	ldr	d1, [x8, #8]
	ldr	d2, [sp, #72]
	fabd	d1, d1, d2
	fcmp	d1, d0
	b.le	L10f208
L10eed0:
	str	x26, [sp, #56]
	fmov	d11, #20.00000000
	ldr	d0, [sp, #80]
	fcmp	d0, d11
	ldr	d0, [sp, #72]
	fccmp	d0, d11, #4, gt
	b.le	L10f164
	adrp	x0, #3043328  // str "CAMeshTransform"
	add	x0, x0, #3136
	bl	imp_NSClassFromString
	mov	x25, x0
	adrp	x0, #3043328  // str "meshTransformWithVertexCount:vertices:faceCount:faces:depthNormalization:"
	add	x0, x0, #3168
	bl	imp_NSSelectorFromString
	cbz	x25, L10f164
	mov	x26, x0
	adrp	x8, #3227648
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, #0
	ldr	d0, [sp, #72]
	fcmp	d0, d11
	b.mi	L10f168
	ldr	d0, [sp, #80]
	fcmp	d0, d11
	b.mi	L10f168
	cbz	w0, L10f168
	ldp	d1, d0, [sp, #72]
	fcmp	d0, d1
	fcsel	d8, d0, d1, mi
	mov	w0, #855
	mov	w1, #40
	bl	imp_calloc
	mov	x27, x0
	mov	w0, #792
	mov	w1, #32
	bl	imp_calloc
	mov	x24, x0
	cbz	x27, L10f584
	cbz	x24, L10f584
	stp	d10, d9, [sp, #8]
	stp	x21, x23, [sp, #24]
	mov	x8, x27
	mov	x27, #0
	fmov	d0, #5.00000000
	fdiv	d0, d8, d0
	fmov	d1, #11.00000000
	fmin	d0, d0, d1
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	str	d0, [sp, #64]
	str	x8, [sp, #40]
	add	x22, x8, #16
	adrp	x8, #1384448
	ldr	d0, [x8, #2032]
	str	d0, [sp, #88]
	mov	x21, #4631389266797133824
	ldp	d12, d8, [sp, #72]
	fmov	d9, #1.00000000
	ldr	d11, [sp, #64]
L10efc8:
	scvtf	d0, w27
	ldr	d1, [sp, #88]
	fmul	d0, d0, d1
	fmov	d1, #18.00000000
	fdiv	d0, d0, d1
	bl	imp_cos
	mov	x20, #0
	fmov	d15, #0.50000000
	fmul	d0, d0, d15
	fsub	d10, d15, d0
	fmul	d14, d12, d10
	mov	x23, x22
	fmov	d15, xzr
L10effc:
	scvtf	d0, w20
	ldr	d1, [sp, #88]
	fmul	d0, d0, d1
	fmov	d1, x21
	fdiv	d0, d0, d1
	bl	imp_cos
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fsub	d13, d1, d0
	fmul	d0, d8, d13
	mov	v1.16b, v14.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v12.16b
	mov	v4.16b, v11.16b
	fmov	d5, #0.75000000
	bl	sub_1262f8
	stp	d13, d10, [x23]
	str	xzr, [x23, #16]
	fdiv	d0, d0, d8
	fadd	d0, d0, d13
	fmaxnm	d0, d0, d15
	fmin	d0, d0, d9
	fdiv	d1, d1, d12
	fadd	d1, d10, d1
	fmaxnm	d1, d1, d15
	fmin	d1, d1, d9
	stp	d0, d1, [x23, #-16]
	add	x20, x20, #1
	add	x23, x23, #40
	cmp	x20, #45
	b.ne	L10effc
	add	x27, x27, #1
	add	x22, x22, #1800
	cmp	x27, #19
	b.ne	L10efc8
	mov	x8, #0
	mov	x9, #0
	mov	x10, #0
	adrp	x11, #1757184
	ldr	d0, [x11, #1608]
	ldp	x23, x3, [sp, #32]
	adrp	x22, #3252224
L10f0a4:
	mov	x11, #0
	mov	x12, x9
L10f0ac:
	add	x13, x24, x12
	add	w14, w8, w11
	str	w14, [x13]
	dup	v1.2s, w14
	add	v1.2s, v1.2s, v0.2s
	stur	d1, [x13, #4]
	add	w14, w14, #45
	str	w14, [x13, #12]
	add	x11, x11, #1
	stp	xzr, xzr, [x13, #16]
	add	x12, x12, #32
	cmp	x11, #44
	b.ne	L10f0ac
	add	x10, x10, #1
	add	x9, x9, #1408
	add	x8, x8, #45
	cmp	x10, #18
	b.ne	L10f0a4
	adrp	x6, #3010560  // str "none"
	add	x6, x6, #1120
	mov	x0, x25
	mov	x1, x26
	mov	w2, #855
	mov	w4, #792
	mov	x5, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x21, [sp, #24]
	ldp	d10, d9, [sp, #8]
L10f128:
	adrp	x20, #3252224
	fmov	d11, #20.00000000
	ldr	x0, [sp, #40]
	bl	imp_free
	mov	x0, x24
	bl	imp_free
	cbz	x27, L10f598
	adrp	x8, #3248128
	ldr	x0, [x8, #2560]
	adrp	x8, #3223552
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3039232  // str "lg bar: edge on a mesh (lens glass)"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
	b	L10f598
L10f164:
	mov	x27, #0
L10f168:
	ldr	d0, [sp, #80]
	fcmp	d0, d11
	ldr	x26, [sp, #56]
	b.gt	L10f17c
	cbz	x27, L10f184
L10f17c:
	mov	w8, #1
	strb	w8, [x26, x28]
L10f184:
	cmp	x27, #0
	cset	w8, ne
	ldr	w25, [x19, #3008]
	strb	w8, [x26, w25, sxtw]
	cbz	x27, L10f1e8
	mov	x28, x20
	sxtw	x20, w25
	adrp	x8, #3252224
	ldrsw	x8, [x8, #2996]
	ldr	x0, [x26, x8]
	adrp	x8, #3223552
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3039232  // str "meshTransform"
	add	x3, x3, #2176
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L10f1e4:
	mov	x20, x28
L10f1e8:
	ldrsw	x8, [x20, #3012]
	add	x8, x26, x8
	ldr	d0, [sp, #80]
	str	d0, [x8]
	ldr	d0, [sp, #72]
	str	d0, [x8, #8]
	mov	x0, x27
	bl	imp_objc_release
L10f208:
	bl	sub_3a974
	tbz	w0, #0, L10f218
	mov	w2, #1
	b	L10f230
L10f218:
	adrp	x8, #3248128
	ldr	x0, [x8, #2640]
	adrp	x8, #3231744
	ldr	x1, [x8, #976]  // sel hasNativeGlass
	bl	imp_objc_msgSend
	mov	x2, x0
L10f230:
	ldrsw	x19, [x22, #2988]
	ldr	x0, [x26, x19]
	adrp	x8, #3223552
	ldr	x27, [x8, #3160]  // sel setHidden:
	mov	x1, x27
	bl	imp_objc_msgSend
	ldr	x0, [x26, x19]
	adrp	x8, #3227648
	ldr	x1, [x8, #1464]  // sel isHidden
	bl	imp_objc_msgSend
	cbz	w0, L10f298
	adrp	x8, #3252224
	ldrsw	x19, [x8, #3016]
	ldr	x0, [x26, x19]
	adrp	x8, #3227648
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x26, x19]
	str	xzr, [x26, x19]
	bl	imp_objc_release
	adrp	x8, #3252224
	ldrsw	x8, [x8, #3020]
	add	x0, x26, x8
	mov	x1, #0
	bl	imp_objc_storeWeak
	b	L10f2f8
L10f298:
	adrp	x20, #3252224
	cbz	x21, L10f2e4
	adrp	x8, #3227648
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L10f2e4
	mov	x19, x0
	adrp	x8, #3227648
	ldr	x1, [x8, #1552]  // sel isDescendantOfView:
	mov	x0, x26
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w22, #0, L10f360
L10f2e4:
	ldrsw	x8, [x20, #3016]
	ldr	x0, [x26, x8]
	mov	x1, x27
	mov	w2, #1
L10f2f4:
	bl	imp_objc_msgSend
L10f2f8:
	ldr	x0, [x24, #2856]
	adrp	x8, #3227648
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2871296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L10f858
	add	sp, sp, #528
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
L10f360:
	adrp	x8, #3252224
	ldrsw	x8, [x8, #3020]
	add	x28, x26, x8
	mov	x0, x28
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	bl	imp_objc_release
	ldrsw	x22, [x20, #3016]
	cmp	x19, x21
	b.eq	L10f650
	str	x25, [sp, #56]
	ldr	x0, [x26, x22]
	adrp	x8, #3227648
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x26, x22]
	str	xzr, [x26, x22]
	bl	imp_objc_release
	adrp	x0, #3039232  // str "_UIPortalView"
	add	x0, x0, #2208
	bl	imp_NSClassFromString
	mov	x24, x0
	adrp	x0, #3039232  // str "initWithSourceView:"
	add	x0, x0, #2240
	bl	imp_NSSelectorFromString
	cbz	x24, L10f63c
	mov	x25, x0
	adrp	x8, #3239936
	ldr	x1, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L10f63c
	mov	x0, x24
	stp	x21, x23, [sp, #24]
	str	x27, [sp, #40]
	str	x28, [sp, #16]
	bl	imp_objc_alloc
	mov	x19, x0
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x26, x22]
	str	x0, [x26, x22]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	adrp	x8, #3039232  // str "hidesSourceView"
	add	x8, x8, #2272
	adrp	x9, #3039232  // str "matchesPosition"
	add	x9, x9, #2304
	stp	x8, x9, [sp, #352]
	adrp	x8, #3039232  // str "matchesTransform"
	add	x8, x8, #2336
	adrp	x9, #3039232  // str "matchesAlpha"
	add	x9, x9, #2368
	stp	x8, x9, [sp, #368]
	adrp	x8, #3248128
	ldr	x0, [x8, #2592]
	adrp	x8, #3223552
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #352
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3223552
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #288
	add	x3, sp, #384
	str	x0, [sp, #88]
	str	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x26
	cbz	x0, L10f5a0
	ldr	x8, [sp, #304]
	ldr	x26, [x8]
L10f4b0:
	mov	x21, #0
	adrp	x8, #3223552
	ldr	x27, [x8, #2728]  // sel numberWithBool:
	adrp	x8, #3231744
	ldr	x28, [x8, #760]  // sel setValue:forKey:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L10f4cc:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L10f4e4
	ldr	x0, [sp, #88]
	bl	imp_objc_enumerationMutation
L10f4e4:
	ldr	x8, [sp, #296]
	ldr	x24, [x8, x21, lsl #3]
	mov	x23, x22
	ldr	x19, [x25, x22]
	adrp	x8, #3248128
	ldr	x0, [x8, #2576]
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x28
	mov	x2, x22
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L10f530:
	add	x21, x21, #1
	cmp	x20, x21
	mov	x22, x23
	b.ne	L10f4cc
	b	L10f564
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L10f91c
	mov	x0, x2
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L10f530
L10f564:
	add	x2, sp, #288
	add	x3, sp, #384
	ldr	x0, [sp, #88]
	ldr	x1, [sp, #64]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L10f4b0
	b	L10f5a8
L10f584:
	mov	x0, x27
	bl	imp_free
	mov	x0, x24
	bl	imp_free
	mov	x27, #0
L10f598:
	adrp	x24, #3248128
	b	L10f168
L10f5a0:
	adrp	x8, #3223552
	ldr	x27, [x8, #2728]  // sel numberWithBool:
L10f5a8:
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x26, x25
	ldr	x24, [x25, x22]
	adrp	x8, #3248128
	ldr	x0, [x8, #2576]
	mov	x1, x27
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3231744
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #3039232  // str "allowsHitTesting"
	add	x3, x3, #2400
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L10f5fc:
	ldp	x21, x23, [sp, #24]
	ldr	x27, [sp, #40]
L10f604:
	ldr	x28, [sp, #16]
	ldr	x0, [x26, x22]
	adrp	x8, #3227648
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x26, x22]
	cbz	x2, L10f63c
	adrp	x8, #3252224
	ldrsw	x8, [x8, #2996]
	ldr	x0, [x26, x8]
	adrp	x8, #3223552
	ldr	x1, [x8, #3032]  // sel addSubview:
	bl	imp_objc_msgSend
L10f63c:
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_storeWeak
	adrp	x24, #3248128
	ldr	x25, [sp, #56]
L10f650:
	ldr	x8, [x26, x22]
	cbz	x8, L10f2f8
	ldrb	w8, [x26, w25, sxtw]
	cmp	w8, #0
	adrp	x8, #1384448
	ldr	d0, [x8, #760]
	fmov	d1, #1.00000000
	fcsel	d0, d0, d1, eq
	str	d0, [sp, #88]
	mov	x0, x21
	ldr	x19, [sp, #48]
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #3227648
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x21
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	v15.16b, v1.16b
	mov	v13.16b, v2.16b
	str	d3, [sp, #64]
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	ldp	d11, d8, [sp, #72]
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v11.16b, v0.16b
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v13.16b
	ldr	d8, [sp, #64]
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMidX
	fsub	d0, d0, d12
	stp	d0, d12, [sp, #72]
	mov	v0.16b, v14.16b
	mov	v1.16b, v15.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v8.16b
	mov	v8.16b, v11.16b
	bl	imp_CGRectGetMidY
	fsub	d12, d0, d11
	ldr	x0, [x26, x22]
	mov	x1, x19
	bl	imp_objc_msgSend
	fmov	d4, xzr
	fmov	d5, xzr
	mov	v6.16b, v9.16b
	mov	v7.16b, v10.16b
	bl	imp_CGRectEqualToRect
	tbnz	w0, #0, L10f77c
	ldr	x0, [x26, x22]
	adrp	x8, #3231744
	ldr	x1, [x8, #1168]  // sel setBounds:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
L10f77c:
	ldr	d11, [sp, #88]
	ldr	d1, [sp, #72]
	fmul	d9, d11, d1
	fmul	d10, d11, d12
	ldr	x0, [x26, x22]
	cbz	x0, L10f7a8
	adrp	x8, #3223552
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #240
	bl	imp_objc_msgSend
	b	L10f7b4
L10f7a8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	str	q0, [sp, #240]
L10f7b4:
	ldr	d0, [sp, #80]
	fadd	d9, d0, d9
	fadd	d8, d8, d10
	add	x8, sp, #192
	mov	v0.16b, v11.16b
	mov	v1.16b, v11.16b
	bl	imp_CGAffineTransformMakeScale
	add	x0, sp, #240
	add	x1, sp, #192
	bl	imp_CGAffineTransformEqualToTransform
	tbnz	w0, #0, L10f814
	add	x8, sp, #144
	mov	v0.16b, v11.16b
	mov	v1.16b, v11.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x26, x22]
	ldp	q0, q1, [sp, #144]
	stp	q0, q1, [sp, #96]
	ldr	q0, [sp, #176]
	str	q0, [sp, #128]
	adrp	x8, #3223552
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #96
	bl	imp_objc_msgSend
L10f814:
	ldr	x0, [x26, x22]
	adrp	x8, #3231744
	ldr	x1, [x8, #56]  // sel center
	bl	imp_objc_msgSend
	fcmp	d0, d9
	fccmp	d1, d8, #0, eq
	b.eq	L10f848
	ldr	x0, [x26, x22]
	adrp	x8, #3227648
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
L10f848:
	ldr	x0, [x26, x22]
	mov	x1, x27
	mov	w2, #0
	b	L10f2f4
L10f858:
	bl	imp___stack_chk_fail
	mov	x23, x22
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L10f91c
	mov	x0, x2
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldp	x21, x8, [sp, #24]
	mov	x26, x25
	ldr	x27, [sp, #40]
	mov	x22, x23
	mov	x23, x8
	b	L10f604
	b	L10f898
L10f898:
	mov	x23, x22
	mov	x25, x26
	b	L10f914
	mov	x2, x0
	cmp	w1, #1
	b.ne	L10f948
	mov	x0, x2
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x27, #0
	ldp	x21, x23, [sp, #24]
	ldp	d10, d9, [sp, #8]
	adrp	x22, #3252224
	b	L10f128
	b	L10f914
	mov	x2, x0
	cmp	w1, #1
	b.ne	L10f948
	mov	x8, x23
	mov	x23, x21
	mov	x21, x8
	mov	x0, x2
	bl	imp_objc_begin_catch
	ldr	x26, [sp, #56]
	strb	wzr, [x26, x20]
	bl	imp_objc_end_catch
	mov	x8, x21
	mov	x21, x23
	mov	x23, x8
	b	L10f1e4
	mov	x23, x22
L10f914:
	mov	x8, x1
	mov	x2, x0
L10f91c:
	cmp	w8, #1
	b.ne	L10f948
	mov	x0, x2
	bl	imp_objc_begin_catch
	mov	x26, x25
	mov	x22, x23
	ldr	x0, [x25, x23]
	str	xzr, [x25, x23]
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L10f5fc
L10f948:
	mov	x0, x2
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 10f954 CLDBarEdge -.cxx_destruct v16@0:8
CLDBarEdge__cxx_destruct_10f954:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3252224
	ldrsw	x8, [x8, #2992]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3252224
	ldrsw	x8, [x8, #3020]
	add	x0, x19, x8
	bl	imp_objc_destroyWeak
	adrp	x8, #3252224
	ldrsw	x8, [x8, #3016]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3252224
	ldrsw	x8, [x8, #2996]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3252224
	ldrsw	x8, [x8, #2988]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
