// @function 209cf8 CLDOfflineFooter -initWithWidth: @24@0:8d16
CLDOfflineFooter_initWithWidth__209cf8:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	v8.16b, v0.16b
	adrp	x8, #1847296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #2228224
	ldr	x8, [x8, #1648]
	stp	x0, x8, [sp]
	adrp	x8, #2199552
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	fmov	d3, #10.00000000
	mov	x0, sp
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v2.16b, v8.16b
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L209e90
	adrp	x25, #2224128
	ldr	x0, [x25, #2576]
	adrp	x8, #2199552
	ldr	x23, [x8, #2736]  // sel numberWithInt:
	mov	x1, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	ldr	x0, [x25, #2576]
	mov	x1, x23
	mov	w2, #1000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #24]
	ldr	x0, [x25, #2576]
	mov	x1, x23
	mov	w2, #2500
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #32]
	ldr	x0, [x25, #2576]
	mov	x1, x23
	mov	w2, #5000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #40]
	ldr	x0, [x25, #2576]
	mov	x1, x23
	mov	w2, #34464
	movk	w2, #1, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #48]
	adrp	x8, #2224128
	ldr	x0, [x8, #2592]
	adrp	x8, #2199552
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2232320
	ldrsw	x9, [x8, #716]
	ldr	x8, [x19, x9]
	str	x0, [x19, x9]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2232320
	ldrsw	x8, [x8, #720]
	str	d8, [x19, x8]
	adrp	x8, #2211840
	ldr	x1, [x8, #4080]  // sel build
	mov	x0, x19
	bl	imp_objc_msgSend
L209e90:
	ldr	x8, [sp, #56]
	adrp	x9, #1847296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L209ecc
	mov	x0, x19
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #160
	ret
L209ecc:
	bl	imp___stack_chk_fail

// @function 209ed0 CLDOfflineFooter -setWidth: v24@0:8d16
CLDOfflineFooter_setWidth__209ed0:
	adrp	x8, #2232320
	ldrsw	x8, [x8, #720]
	ldr	d1, [x0, x8]
	fabd	d1, d0, d1
	fmov	d2, #0.50000000
	fcmp	d1, d2
	b.pl	L209ef0
	ret
L209ef0:
	str	d0, [x0, x8]
	adrp	x8, #2211840
	ldr	x1, [x8, #4080]  // sel build
	b	imp_objc_msgSend

// @function 209f00 CLDOfflineFooter -build v16@0:8
CLDOfflineFooter_build_209f00:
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
	sub	sp, sp, #512
	mov	x28, x0
	adrp	x8, #1847296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	adrp	x8, #2203648
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2199552
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #304
	add	x3, sp, #368
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L209ff4
	mov	x22, x0
	ldr	x8, [sp, #320]
	ldr	x19, [x8]
	adrp	x24, #2203648
L209f98:
	mov	x25, #0
	ldr	x23, [x24, #1248]
L209fa0:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L209fb8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L209fb8:
	ldr	x8, [sp, #312]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	L209fa0
	add	x2, sp, #304
	add	x3, sp, #368
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L209f98
L209ff4:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2232320
	ldrsw	x8, [x8, #720]
	ldr	d10, [x28, x8]
	adrp	x8, #2220032
	ldr	x0, [x8, #2656]
	adrp	x8, #2195456
	ldr	x19, [x8, #3184]  // sel new
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x27, x0
	adrp	x0, #2076672  // str "SKYTOK \u00b7 \u0411\u041e\u041b\u042c\u0428\u0415 \u0412\u0418\u0414\u0415\u041e \u041e\u0424\u041b\u0410\u0419\u041d"
	add	x0, x0, #1408
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x27
	str	x1, [sp, #264]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #3112]
	adrp	x8, #1843200
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2199552
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x27
	str	x1, [sp, #256]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #2220032
	ldr	x0, [x24, #2696]
	adrp	x8, #2215936
	ldr	x1, [x8, #1848]  // sel secondaryLabelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	nop
	ldr	d0, #353712
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x27
	str	x1, [sp, #248]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	fadd	d13, d10, d0
	adrp	x8, #2195456
	ldr	x22, [x8, #3120]  // sel setFrame:
	fmov	d0, #20.00000000
	fmov	d12, #22.00000000
	fmov	d3, #16.00000000
	mov	x0, x27
	mov	x1, x22
	mov	v1.16b, v12.16b
	mov	v2.16b, v13.16b
	bl	imp_objc_msgSend
	adrp	x8, #2195456
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x28
	str	x1, [sp, #280]
	mov	x2, x27
	bl	imp_objc_msgSend
	adrp	x8, #2220032
	ldr	x0, [x8, #2744]
	str	x19, [sp, #288]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x19, x0
	ldr	x0, [x24, #2696]
	adrp	x8, #2199552
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #354832
	fmov	d0, #1.00000000
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	str	x1, [sp, #72]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2195456
	ldr	x20, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #14.00000000
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #1843200
	ldr	x8, [x8, #840]
	ldr	x21, [x8]
	str	x19, [sp, #272]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #2568]
	adrp	x8, #2195456
	ldr	x1, [x8, #2720]  // sel shared
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #1937408  // str "offline.count"
	add	x2, x2, #2496
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #4032]  // sel longLongValue
	str	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cmp	x23, #999
	csel	x8, x23, xzr, gt
	str	x8, [sp, #216]
	mov	x8, #-4593671619917905920
	fmov	d0, x8
	fadd	d11, d10, d0
	adrp	x8, #2228224
	ldrsw	x19, [x8, #716]
	ldr	x0, [x28, x19]
	adrp	x20, #2195456
	ldr	x21, [x20, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, x0
	str	x19, [sp, #240]
	ldr	x0, [x28, x19]
	adrp	x19, #2203648
	fmov	d14, #0.50000000
	cbz	x8, L20a828
	str	x22, [sp, #296]
	stp	d13, d10, [sp, #24]
	str	x27, [sp, #40]
	mov	x24, #0
	adrp	x8, #2195456
	ldr	x9, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2199552
	ldr	x8, [x8, #48]  // sel buttonWithType:
	stp	x8, x9, [sp, #192]
	adrp	x8, #2195456
	ldr	x9, [x8, #4000]  // sel setTag:
	adrp	x8, #2220032
	ldr	x8, [x8, #944]  // sel tapRow:
	stp	x8, x9, [sp, #168]
	adrp	x8, #2199552
	adrp	x9, #2199552
	adrp	x10, #2211840
	mov	x11, #-4589730970243956736
	ldr	x8, [x8, #80]
	str	x8, [sp, #160]
	fmov	d0, x11
	ldr	x8, [x9, #352]
	str	x8, [sp, #64]
	fadd	d0, d11, d0
	str	d0, [sp, #152]
	fmov	d13, #16.00000000
	mov	x8, #4632515166703976448
	ldr	x11, [x19, #408]
	fmov	d14, x8
	adrp	x8, #2195456
	ldr	x9, [x10, #856]
	stp	x9, x11, [sp, #136]
	adrp	x9, #2195456
	adrp	x10, #2195456
	ldr	x12, [x8, #3080]
	nop
	adrp	x11, #2195456
	ldr	x9, [x9, #3088]
	stp	x9, x12, [sp, #120]
	mov	x9, #-4592264245034352640
	fmov	d0, x9
	ldr	x9, [x10, #3096]
	fadd	d15, d11, d0
	fmov	d9, #22.00000000
	ldr	x8, [x8, #3104]
	stp	x8, x9, [sp, #104]
	adrp	x8, #2195456
	ldr	x9, [x11, #3016]
	fmov	d0, #-16.00000000
	fadd	d0, d11, d0
	str	d0, [sp, #56]
	ldr	x8, [x8, #3160]
	stp	x8, x9, [sp, #88]
	ldr	x21, [x20, #3520]
	nop
	ldr	d0, #352996
	str	d0, [sp, #48]
	nop
	ldr	d8, #353616
	str	x28, [sp, #208]
	str	x21, [sp, #184]
	ldr	x26, [sp, #296]
L20a3e8:
	ldr	x1, [sp, #200]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #2848]
	ldr	x1, [sp, #192]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ucvtf	d0, x24
	mov	x8, #4632515166703976448
	fmov	d3, x8
	fmul	d10, d0, d3
	fmov	d0, xzr
	ldr	x1, [sp, #296]
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #176]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	ldp	x1, x3, [sp, #160]
	mov	x2, x28
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2220032
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x23, x0
	cbz	x27, L20a4d4
	scvtf	d0, x27
	fmov	d1, #10.00000000
	fmul	d0, d0, d1
	fmov	d1, #3.00000000
	fdiv	d12, d0, d1
	adrp	x8, #2220032
	ldr	x21, [x8, #2632]
	fcmp	d12, d8
	b.ge	L20a4f0
	adrp	x0, #2076672  // str "%.0f \u041c\u0411"
	add	x0, x0, #3488
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	b	L20a50c
L20a4d4:
	adrp	x0, #1966080  // str "\u041a\u0430\u043a \u0432 TikTok"
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L20a584
L20a4f0:
	adrp	x0, #2076672  // str "%.1f \u0413\u0411"
	add	x0, x0, #3456
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	fdiv	d12, d12, d8
L20a50c:
	str	d12, [sp]
	mov	x0, x21
	ldr	x19, [sp, #64]
	mov	x1, x19
	mov	x2, x28
	bl	imp_objc_msgSend
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x21, [x8, #2632]
	adrp	x0, #2076672  // str "%lld \u0432\u0438\u0434\u0435\u043e \u00b7 ~%@"
	add	x0, x0, #3520
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stp	x27, x20, [sp]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L20a584:
	mov	x0, x23
	ldr	x1, [sp, #264]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #3112]
	ldr	x1, [sp, #144]
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	ldr	x1, [sp, #256]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x19, #2220032
	ldr	x0, [x19, #2696]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	ldr	x1, [sp, #248]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	fmov	d1, xzr
	mov	x0, x23
	mov	x1, x26
	mov	v0.16b, v13.16b
	ldr	d2, [sp, #152]
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	ldr	x22, [sp, #280]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2220032
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x20, x0
	adrp	x8, #2220032
	ldr	x0, [x8, #2664]
	ldr	x1, [sp, #128]
	adrp	x2, #1949696  // str "checkmark"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	ldr	x1, [sp, #120]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #2640]
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	ldr	x1, [sp, #104]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	ldr	x1, [sp, #96]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x26
	mov	v0.16b, v15.16b
	fmov	d1, #15.00000000
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x8, [sp, #216]
	cmp	x27, x8
	cset	w2, ne
	mov	x0, x21
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x28, [sp, #272]
	cbz	x24, L20a7b8
	adrp	x8, #2220032
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x20, x0
	ldr	x0, [x19, #2696]
	ldr	x1, [sp, #80]
	fmov	d0, #1.00000000
	ldr	d1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	ldr	x1, [sp, #72]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	ldr	x22, [sp, #280]
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x26
	mov	v0.16b, v13.16b
	mov	v1.16b, v10.16b
	ldr	d2, [sp, #56]
	fmov	d3, #0.50000000
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L20a7b8:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x24, x24, #1
	ldr	x28, [sp, #208]
	ldr	x19, [sp, #240]
	ldr	x0, [x28, x19]
	ldr	x21, [sp, #184]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, x0
	ldr	x0, [x28, x19]
	cmp	x24, x8
	b.lo	L20a3e8
	ldr	x27, [sp, #40]
	ldp	d13, d10, [sp, #24]
	fmov	d12, #22.00000000
	adrp	x24, #2220032
	fmov	d14, #0.50000000
	adrp	x19, #2203648
	ldr	x22, [sp, #296]
L20a828:
	mov	x1, x21
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	mov	x8, #4632515166703976448
	fmov	d9, x8
	fmul	d3, d0, d9
	mov	x8, #4631670741773844480
	fmov	d8, x8
	fmov	d0, #16.00000000
	ldr	x20, [sp, #272]
	mov	x0, x20
	mov	x1, x22
	mov	v1.16b, v8.16b
	mov	v2.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x23, [sp, #280]
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x8, [sp, #240]
	ldr	x0, [x28, x8]
	mov	x1, x21
	bl	imp_objc_msgSend
	ucvtf	d0, x0
	fmul	d0, d0, d9
	fmov	d1, #10.00000000
	fadd	d0, d0, d1
	fadd	d8, d0, d8
	adrp	x8, #2220032
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x0, #2076672  // str "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u0432\u0438\u0434\u0435\u043e \u0440\u0435\u0430\u043b\u044c\u043d\u043e \u0441\u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f \u2014 \u0440\u0435\u0448\u0430\u0435\u0442 TikTok \u0438 \u0441\u0435\u0442\u044c."
	add	x0, x0, #1440
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #264]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #3112]
	ldr	x1, [x19, #408]
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #256]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2696]
	adrp	x8, #2220032
	ldr	x1, [x8, #952]  // sel tertiaryLabelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	ldr	x1, [sp, #248]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2195456
	ldr	x1, [x8, #3312]  // sel setNumberOfLines:
	mov	x0, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	x1, [x8, #1824]  // sel sizeThatFits:
	mov	x8, #4635329916471083008
	fmov	d1, x8
	mov	x0, x20
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	v3.16b, v1.16b
	fmov	d0, #20.00000000
	mov	x0, x20
	mov	x1, x22
	mov	v1.16b, v8.16b
	mov	v2.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2199552
	ldr	x21, [x8, #160]  // sel frame
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fadd	d0, d3, d12
	fadd	d8, d8, d0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	fabd	d9, d3, d8
	mov	x0, x28
	mov	x1, x22
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	fcmp	d9, d14
	b.le	L20aad4
	adrp	x8, #2199552
	ldr	x23, [x8, #1408]  // sel superview
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2195456
	ldr	x22, [x8, #2928]  // sel class
	adrp	x26, #2224128
	adrp	x19, #2195456
	cbz	x0, L20aa70
	ldr	x24, [x19, #2936]
L20aa28:
	ldr	x0, [x26, #40]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L20aa70
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x25
	cbnz	x25, L20aa28
L20aa70:
	ldr	x0, [x26, #40]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x19, #2936]
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L20aacc
	adrp	x8, #2220032
	ldr	x1, [x8, #960]  // sel tableFooterView
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, x28
	b.ne	L20aacc
	adrp	x8, #2220032
	ldr	x1, [x8, #968]  // sel setTableFooterView:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
L20aacc:
	mov	x0, x21
	bl	imp_objc_release
L20aad4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #272]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #1843200
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L20ab34
	add	sp, sp, #512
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
L20ab34:
	bl	imp___stack_chk_fail

// @function 20ab38 CLDOfflineFooter -tapRow: v24@0:8@16
CLDOfflineFooter_tapRow__20ab38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2228224
	ldrsw	x8, [x8, #716]
	ldr	x20, [x0, x8]
	adrp	x8, #2199552
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2207744
	ldr	x1, [x8, #4032]  // sel longLongValue
	bl	imp_objc_msgSend
	bl	sub_206f7c
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2220032
	ldr	x0, [x8, #2720]
	adrp	x8, #2195456
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2195456
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2207744
	ldr	x1, [x8, #4080]  // sel build
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 20abf0 CLDOfflineFooter -setW: v24@0:8d16
CLDOfflineFooter_setW__20abf0:
	adrp	x8, #2228224
	ldrsw	x8, [x8, #720]
	str	d0, [x0, x8]
	ret

// @function 20ac00 CLDOfflineFooter -.cxx_destruct v16@0:8
CLDOfflineFooter__cxx_destruct_20ac00:
	adrp	x8, #2228224
	ldrsw	x8, [x8, #716]
	add	x0, x0, x8
	mov	x1, #0
	b	imp_objc_storeStrong
