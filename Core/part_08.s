// @function 803a8   
sub_803a8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	adrp	x8, #3457024
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1966080
	ldr	d0, [x8, #1600]
	adr	x8, #88
	nop
	adrp	x9, #3522560
	add	x9, x9, #3504
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x20, x8, #32
	add	x1, x0, #32
	mov	x0, x20
	bl	imp_objc_copyWeak
	str	x19, [sp, #40]
	adrp	x0, #3457024
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 80428   
sub_80428:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3817472
	ldr	x1, [x8, #3976]  // sel chooseAccentRow:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 809d4   
sub_809d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3817472
	ldr	x1, [x8, #4000]  // sel pickAppIcon
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 80a08   
sub_80a08:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3833856
	ldr	x0, [x8, #3200]
	adrp	x8, #3817472
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	mov	x8, #4632515166703976448
	fmov	d2, x8
	fmov	d4, #12.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3817472
	ldr	x1, [x8, #1616]  // sel addClip
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	cbz	x0, L80a94
	adrp	x8, #3813376
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	x8, #4632515166703976448
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L80a94:
	adrp	x8, #3833856
	ldr	x0, [x8, #2640]
	adrp	x8, #3809280
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3809280
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3813376
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x8, #4632515166703976448
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_UIRectFill

// @function 80b08   
sub_80b08:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3817472
	ldr	x1, [x8, #4016]  // sel appIconIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3809280
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3833856
	ldr	x0, [x8, #2992]
	adrp	x8, #3813376
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3809280
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x24, xzr, x23, eq
	adrp	x8, #3457024
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1966080
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #164
	nop
	adrp	x9, #3522560
	add	x9, x9, #3888
	stp	x8, x9, [sp, #24]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x23, x8, #40
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_copyWeak
	str	x19, [sp, #56]
	adrp	x8, #3817472
	ldr	x1, [x8, #4048]  // sel setAlternateIconName:completionHandler:
	add	x3, sp, #8
	mov	x0, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 80c6c   
sub_80c6c:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1966080
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #148
	nop
	adrp	x9, #3522560
	add	x9, x9, #3840
	stp	x8, x9, [sp, #16]
	str	x0, [sp, #32]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x8, sp
	add	x21, x8, #48
	add	x22, x19, #40
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_copyWeak
	ldr	x8, [x19, #48]
	str	x8, [sp, #56]
	adrp	x0, #3457024
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 80d3c   
sub_80d3c:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	ldr	x8, [x0, #32]
	cbz	x8, L80d9c
	adrp	x9, #3833856
	ldr	x0, [x9, #2560]
	adrp	x9, #3809280
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #3584000  // str "app icon: %@"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	ret
L80d9c:
	mov	x19, x0
	adrp	x8, #3833856
	ldr	x0, [x8, #2568]
	adrp	x8, #3809280
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3809280
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3584000  // str "app.icon"
	add	x3, x3, #1472
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x23, x19, #48
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldr	x2, [x19, #40]
	adrp	x8, #3817472
	ldr	x1, [x8, #4040]  // sel appIconCredit:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L80f00
	adrp	x8, #3833856
	ldr	x22, [x8, #3552]
	nop
	ldr	x24, [x8, #2664]
	ldr	x2, [x19, #40]
	adrp	x8, #3809280
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3584000  // str "cld_icon_"
	add	x0, x0, #1408
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3813376
	ldr	x1, [x8, #1096]  // sel imageNamed:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #3817472
	ldr	x1, [x8, #4024]  // sel appIconNames
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x2, [x19, #56]
	adrp	x8, #3809280
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3457024
	ldr	x8, [x8, #776]
	ldr	x6, [x8]
	adrp	x8, #3817472
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x22
	mov	x2, x24
	mov	x3, #0
	mov	x4, x19
	mov	x5, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L80f00:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function 817e4   
sub_817e4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3829760
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3809280
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	x8, #4633078116657397760
	fmov	d0, x8
	mov	x8, #4630826316843712512
	fmov	d1, x8
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	adrp	x8, #1961984
	ldr	d0, [x8, #1776]
	adr	x8, #251128
	nop
	adrp	x9, #3457024
	add	x9, x9, #80
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #3809280
	ldr	x21, [x8, #744]  // sel imageWithActions:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #8
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3817472
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 818e0   
sub_818e0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x8, [x0, #48]
	cmp	x8, x1
	b.ne	L81930
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3813376
	ldr	x1, [x8, #4080]  // sel useBundledFont:as:
	adrp	x2, #3579904  // str "cld_minecraft"
	add	x2, x2, #1536
	adrp	x3, #3575808  // str "Minecraft.ttf"
	add	x3, x3, #160
	bl	imp_objc_msgSend
	b	L819e0
L81930:
	mov	x20, x1
	adrp	x23, #3829760
	ldr	x0, [x23, #2568]
	adrp	x8, #3805184
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3805184
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3547136  // str "font.family"
	add	x3, x3, #3104
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3805184
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3547136  // str "feature.globalFont"
	add	x3, x3, #3040
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3813376
	ldr	x1, [x8, #4088]  // sel askFontRestartWhenFree:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
L819e0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 81d20   
sub_81d20:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	mov	x19, x0
	adrp	x23, #3829760
	ldr	x0, [x23, #2568]
	adrp	x8, #3805184
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3805184
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	adrp	x3, #3547136  // str "avatar.shape"
	add	x3, x3, #3200
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3805184
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3547136  // str "feature.avatarShape"
	add	x3, x3, #3168
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #3452928
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1961984
	ldr	d0, [x8, #1600]
	adr	x8, #96
	nop
	adrp	x9, #3452928
	add	x9, x9, #2176
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x21, x8, #32
	add	x1, x19, #32
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x1, #3452928
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_dispatch_after
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret

// @function 81e44   
sub_81e44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3813376
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 8203c   
sub_8203c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3825664
	ldr	x0, [x8, #2568]
	adrp	x8, #3801088
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x20, #32]
	adrp	x8, #3801088
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 823e8   
sub_823e8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3825664
	ldr	x0, [x8, #2568]
	adrp	x8, #3801088
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x20, #32]
	adrp	x8, #3801088
	ldr	x1, [x8, #2856]  // sel setInteger:forKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x20, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3809280
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 82f80   
sub_82f80:
	sub	sp, sp, #336
	stp	d11, d10, [sp, #208]
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	v8.16b, v0.16b
	adrp	x8, #3448832
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	adrp	x8, #3825664
	ldr	x0, [x8, #2744]
	adrp	x8, #3801088
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #3805184
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3801088
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x28
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #3825664
	ldr	x0, [x8, #2832]
	adrp	x8, #3796992
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, #3821568
	ldr	x0, [x23, #2640]
	adrp	x8, #3801088
	ldr	x26, [x8, #2680]  // sel colorFromHex:
	mov	x1, x26
	mov	w2, #31301
	movk	w2, #176, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x22, [x8, #3136]  // sel CGColor
	mov	x1, x22
	bl	imp_objc_msgSend
	stur	x0, [x29, #-144]
	ldr	x0, [x23, #2640]
	mov	x1, x26
	mov	w2, #23086
	movk	w2, #138, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	stur	x0, [x29, #-136]
	adrp	x8, #3821568
	ldr	x0, [x8, #2592]
	adrp	x8, #3796992
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #144
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3796992
	ldr	x1, [x8, #4064]  // sel setColors:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3796992
	ldr	x1, [x8, #4072]  // sel setStartPoint:
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3796992
	ldr	x1, [x8, #4080]  // sel setEndPoint:
	fmov	d9, #1.00000000
	fmov	d0, xzr
	mov	x0, x19
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3796992
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #5.00000000
	mov	x0, x19
	str	x1, [sp, #8]
	bl	imp_objc_msgSend
	adrp	x8, #3796992
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	mov	x0, x19
	str	x1, [sp, #48]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2640]
	str	x26, [sp, #16]
	mov	x1, x26
	mov	w2, #15132
	movk	w2, #94, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	str	x22, [sp, #64]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3796992
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x0, x19
	str	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3796992
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #3563520  // str "wood"
	add	x2, x2, #2848
	mov	x0, x19
	str	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x22, x28
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3801088
	ldr	x28, [x8]  // sel addSublayer:
	mov	x1, x28
	str	x19, [sp, #24]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3805184
	ldr	x20, [x8, #528]  // sel colorFromHex:alpha:
	adrp	x8, #3796992
	ldr	x24, [x8, #2976]  // sel setBackgroundColor:
	mov	w23, #1
	adrp	x9, #3821568
	adrp	x8, #1953792
	ldr	d9, [x8, #1656]
L83214:
	ldr	x0, [x9, #3496]
	mov	x1, x21
	mov	x27, x9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3821568
	ldr	x0, [x8, #2640]
	mov	x1, x20
	mov	w2, #18212
	movk	w2, #110, lsl #16
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ands	w19, w23, #0x1
	adrp	x8, #3563520  // str "grain1"
	add	x8, x8, #2912
	adrp	x9, #3563520  // str "grain0"
	add	x9, x9, #2880
	csel	x2, x9, x8, ne
	mov	x0, x25
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x28
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x9, x27
	mov	w23, #0
	cbnz	w19, L83214
	adrp	x8, #3796992
	ldr	x8, [x8, #2976]  // sel setBackgroundColor:
	str	x8, [sp, #32]
	mov	w26, #1
	fmov	d9, #1.00000000
	fmov	d10, #3.00000000
	str	x22, [sp, #56]
	ldp	x20, x23, [sp, #8]
	ldr	x22, [sp, #64]
L83304:
	ldr	x0, [x9, #3496]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x19, #3821568
	ldr	x0, [x19, #2640]
	mov	x1, x23
	mov	w2, #55516
	movk	w2, #216, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x19, #2640]
	mov	x1, x23
	mov	w2, #27504
	movk	w2, #107, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x25, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #48]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	mov	x1, x20
	mov	v0.16b, v10.16b
	bl	imp_objc_msgSend
	ands	w19, w26, #0x1
	adrp	x8, #3563520  // str "nail1"
	add	x8, x8, #2976
	adrp	x9, #3563520  // str "nail0"
	add	x9, x9, #2944
	csel	x2, x9, x8, ne
	mov	x0, x24
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x28
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x9, x27
	mov	w26, #0
	cbnz	w19, L83304
	add	x8, sp, #128
	mov	v0.16b, v8.16b
	bl	imp_CGAffineTransformMakeRotation
	ldp	q0, q1, [sp, #128]
	stp	q0, q1, [sp, #80]
	ldr	q0, [sp, #160]
	str	q0, [sp, #112]
	adrp	x8, #3796992
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #80
	ldr	x19, [sp, #56]
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3821568
	ldr	x0, [x8, #2696]
	adrp	x8, #3796992
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3801088
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3801088
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1953792
	ldr	s0, [x8, #2420]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3801088
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #3.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3801088
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #2.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3444736
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L835ac
	mov	x0, x19
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	ldp	d11, d10, [sp, #208]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L835ac:
	bl	imp___stack_chk_fail

// @function 8393c   
sub_8393c:
	ret

// @function 83e88   
sub_83e88:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3809280
	ldr	x1, [x8, #40]  // sel below
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L83f88
	adrp	x1, #3858432
	add	x1, x1, #3880
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3801088
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	w23, L83f90
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L83fc0
	adrp	x8, #3796992
	ldr	x22, [x8, #2928]  // sel class
	nop
	ldr	x23, [x8, #2936]
	adrp	x8, #3801088
	ldr	x24, [x8, #1592]  // sel nextResponder
	adrp	x26, #3821568
	mov	x21, x20
L83f3c:
	ldr	x0, [x26, #3768]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L83fc4
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x25
	cbnz	x25, L83f3c
	b	L83fc4
L83f88:
	mov	x0, x21
	bl	imp_objc_release
L83f90:
	adrp	x21, #3858432
	add	x21, x21, #3880
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_storeWeak
	ldr	x0, [x20, #32]
	ldr	x8, [x0, #16]
	blr	x8
	mov	x0, x21
	mov	x1, #0
	bl	imp_objc_storeWeak
	b	L83fe0
L83fc0:
	mov	x21, x20
L83fc4:
	adrp	x8, #3809280
	ldr	x1, [x8, #48]  // sel foldChoiceOf:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L83fe0:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 84b08   
sub_84b08:
	stp	d13, d12, [sp, #-144]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	fmov	d0, #-4.00000000
	fadd	d8, d3, d0
	fmov	d0, #0.50000000
	fmul	d9, d2, d0
	ldr	x8, [x0, #48]
	cmp	x8, #2
	b.eq	L84c4c
	cmp	x8, #1
	b.ne	L84de8
	ldr	x0, [x19, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	fmov	d0, #0.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x21, [x8, #2256]  // sel setFill
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #3817472
	ldr	x0, [x24, #3200]
	fmov	d0, #-7.00000000
	fadd	d12, d9, d0
	fmov	d0, #-3.00000000
	fadd	d0, d12, d0
	adrp	x8, #3801088
	ldr	x20, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d9, #2.00000000
	fmov	d10, #14.00000000
	fmov	d11, #3.00000000
	mov	x1, x20
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v8.16b
	mov	v4.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3796992
	ldr	x23, [x8, #2264]  // sel fill
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x24, #3200]
	fadd	d0, d12, d11
	adrp	x8, #1949696
	ldr	d1, [x8, #1632]
	fmul	d1, d8, d1
	fadd	d1, d1, d9
	adrp	x8, #1953792
	ldr	d2, [x8, #568]
	fmul	d3, d8, d2
	mov	x1, x20
	mov	v2.16b, v10.16b
	mov	v4.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
	b	L84e38
L84c4c:
	mov	v11.16b, v3.16b
	adrp	x27, #3817472
	ldr	x0, [x27, #3200]
	adrp	x8, #3796992
	ldr	x22, [x8, #2232]  // sel bezierPath
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, #-13.00000000
	fadd	d13, d9, d0
	adrp	x8, #3796992
	ldr	x23, [x8, #2240]  // sel moveToPoint:
	fmov	d10, #4.00000000
	mov	x1, x23
	mov	v0.16b, v13.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #3796992
	ldr	x21, [x8, #2280]  // sel addLineToPoint:
	fmov	d12, #2.00000000
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #-2.00000000
	fadd	d11, d11, d0
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	mov	v0.16b, v13.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3801088
	ldr	x24, [x8, #88]  // sel closePath
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1949696
	ldr	d0, [x8, #1624]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3796992
	ldr	x25, [x8, #2256]  // sel setFill
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3796992
	ldr	x26, [x8, #2264]  // sel fill
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	x0, [x27, #3200]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	mov	v0.16b, v9.16b
	mov	v1.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #13.00000000
	fadd	d12, d9, d0
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v12.16b
	mov	v1.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v12.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x21
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L84e3c
L84de8:
	ldr	x0, [x19, #40]
	adrp	x8, #3796992
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	adrp	x8, #3817472
	ldr	x0, [x8, #3200]
	fmov	d0, #-7.00000000
	fadd	d0, d9, d0
	adrp	x8, #3801088
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d1, #2.00000000
	fmov	d2, #14.00000000
	fmov	d4, #3.00000000
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x1, [x8, #2264]  // sel fill
L84e38:
	bl	imp_objc_msgSend
L84e3c:
	mov	x0, x20
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	b	imp_objc_release

// @function 84e68   
sub_84e68:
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
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	v11.16b, v1.16b
	mov	v12.16b, v0.16b
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	fmov	d0, #0.25000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x26, #3817472
	ldr	x20, [x26, #3200]
	fmov	d4, #6.00000000
	fmov	d10, #0.50000000
	mov	v0.16b, v12.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	mov	v5.16b, v10.16b
	bl	imp_CGRectInset
	adrp	x8, #3801088
	ldr	x21, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d11, #5.00000000
	mov	x0, x20
	mov	x1, x21
	mov	v4.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3796992
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #3796992
	ldr	x1, [x8, #2296]  // sel stroke
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	fmov	d0, #-8.00000000
	fadd	d8, d8, d0
	fmov	d0, #-18.00000000
	str	d9, [sp]
	fadd	d13, d9, d0
	ldr	x0, [x19, #40]
	adrp	x8, #3796992
	ldr	x22, [x8, #2256]  // sel setFill
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x26, #3200]
	fmov	d12, #9.00000000
	fmov	d4, #2.50000000
	mov	x1, x21
	mov	v0.16b, v12.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3796992
	ldr	x23, [x8, #2264]  // sel fill
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x8, [x19, #56]
	cmp	x8, #0
	fmov	d0, #4.00000000
	fcsel	d0, d11, d0, eq
	ldr	x0, [x19, #32]
	fdiv	d9, d13, d0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x27, #0
	mov	x28, #0
	ldr	x8, [x19, #56]
	cmp	x8, #0
	cset	w9, eq
	adrp	x10, #1953792
	ldr	d0, [x10, #360]
	fadd	d13, d8, d0
	adrp	x10, #3792896
	ldr	x24, [x10, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #-0.50000000
	fadd	d14, d8, d0
	adrp	x10, #1949696
	ldr	d11, [x10, #384]
	adrp	x10, #1945600
	ldr	d8, [x10, #3944]
	mov	w20, #4
L85028:
	scvtf	d0, x27
	fadd	d0, d0, d10
	fmul	d0, d9, d0
	fadd	d15, d0, d12
	cmp	x27, #2
	b.ne	L850a0
	tbz	w9, #0, L850a0
	ldr	x0, [x19, #48]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x26, #3200]
	fmov	d0, #-2.50000000
	fadd	d0, d15, d0
	mov	x1, x21
	mov	v1.16b, v14.16b
	fmov	d2, #5.00000000
	fmov	d3, #6.00000000
	fmov	d4, #1.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L850e4
L850a0:
	cmp	x28, #3
	b.gt	L85100
	add	x28, x28, #1
	ldr	x0, [x26, #3200]
	fadd	d0, d15, d11
	mov	x1, x24
	mov	v1.16b, v13.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L850e4:
	add	x27, x27, #1
	ldr	x8, [x19, #56]
	cmp	x8, #0
	cset	w9, eq
	cinc	x10, x20, eq
	cmp	x27, x10
	b.lo	L85028
L85100:
	cmp	x8, #2
	b.lt	L85160
	fmov	d0, #-15.00000000
	ldr	d1, [sp]
	fadd	d0, d1, d0
	fmov	d1, #10.00000000
	fcsel	d8, d1, d0, eq
	ldr	x0, [x19, #48]
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x0, [x26, #3200]
	fmov	d1, #6.00000000
	fmov	d2, #5.00000000
	mov	x1, x24
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L85160:
	ldr	x0, [sp, #8]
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
	b	imp_objc_release

// @function 85194   
sub_85194:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v2.16b
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #1088]  // sel accentPillBg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3792896
	ldr	x21, [x8, #2256]  // sel setFill
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x24, #3813376
	ldr	x0, [x24, #3200]
	fmov	d0, #-8.00000000
	fadd	d2, d8, d0
	adrp	x8, #3796992
	ldr	x19, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d0, #4.00000000
	fmov	d9, #6.00000000
	fmov	d3, #14.00000000
	fmov	d4, #7.00000000
	mov	x1, x19
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3792896
	ldr	x22, [x8, #2264]  // sel fill
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, #40]
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	x0, [x24, #3200]
	adrp	x8, #3792896
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d1, #8.00000000
	fmov	d2, #10.00000000
	mov	v0.16b, v9.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #1176]  // sel accentPillFg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #3200]
	fmov	d0, #-28.00000000
	fadd	d2, d8, d0
	fmov	d0, #19.00000000
	fmov	d1, #11.50000000
	fmov	d3, #3.00000000
	fmov	d4, #1.50000000
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release

// @function 85308   
sub_85308:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	fmov	d0, #-22.00000000
	fadd	d0, d2, d0
	fmov	d1, #0.50000000
	fmul	d8, d0, d1
	ldr	x0, [x0, #32]
	adrp	x8, #3788800
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1945600
	ldr	d0, [x8, #1632]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3813376
	ldr	x0, [x8, #3488]
	ldr	x2, [x19, #40]
	adrp	x8, #3796992
	ldr	x1, [x8, #696]  // sel avatarPathForShape:inRect:
	fmov	d1, #2.00000000
	fmov	d2, #22.00000000
	mov	v0.16b, v8.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	adrp	x8, #3792896
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #1.50000000
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3792896
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_release

// @function 853ec   
sub_853ec:
	stp	d13, d12, [sp, #-80]!
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v2.16b
	mov	x19, x0
	fmov	d0, #-16.00000000
	fadd	d0, d2, d0
	fmov	d12, #0.50000000
	fmul	d9, d0, d12
	ldr	x0, [x0, #32]
	adrp	x8, #3788800
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1945600
	ldr	d0, [x8, #1656]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3813376
	ldr	x0, [x8, #3200]
	adrp	x8, #3792896
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d10, #16.00000000
	fmov	d11, #9.00000000
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	cbz	x0, L854d0
	ldr	x8, [x19, #48]
	cmp	x8, #101
	b.lt	L854e8
	adrp	x8, #3792896
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	b	L8554c
L854d0:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #80
	ret
L854e8:
	adrp	x8, #3792896
	ldr	x20, [x8, #696]  // sel size
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d9, #24.00000000
	fmul	d10, d1, d9
	ldr	x0, [x19, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fmaxnm	d0, d0, d1
	fdiv	d3, d10, d0
	ldr	x0, [x19, #40]
	fmov	d0, #-24.00000000
	fadd	d0, d8, d0
	fmul	d0, d0, d12
	fmov	d1, #-0.75000000
	fmul	d1, d3, d1
	fmov	d2, #13.00000000
	fadd	d1, d1, d2
	fmov	d2, xzr
	fmaxnm	d1, d1, d2
	adrp	x8, #3792896
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	v2.16b, v9.16b
L8554c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #80
	b	imp_objc_msgSend

// @function 85564   
sub_85564:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3813376
	ldr	x0, [x8, #2632]
	adrp	x8, #3788800
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L855e8
	adrp	x8, #3792896
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #3555328  // str "#"
	add	x2, x2, #384
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L855f0
	adrp	x8, #3792896
	ldr	x1, [x8, #544]  // sel substringFromIndex:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L855f8
L855e8:
	mov	x21, #0
	b	L8568c
L855f0:
	mov	x0, x19
	bl	imp_objc_retain
L855f8:
	mov	x20, x0
	str	wzr, [sp, #12]
	adrp	x8, #3788800
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	L85680
	adrp	x8, #3813376
	ldr	x0, [x8, #3448]
	adrp	x8, #3796992
	ldr	x1, [x8, #576]  // sel scannerWithString:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3796992
	ldr	x1, [x8, #584]  // sel scanHexInt:
	add	x2, sp, #12
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L85680
	adrp	x8, #3813376
	ldr	x0, [x8, #2640]
	ldr	w2, [sp, #12]
	adrp	x8, #3792896
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L85684
L85680:
	mov	x21, #0
L85684:
	mov	x0, x20
	bl	imp_objc_release
L8568c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_autoreleaseReturnValue

// @function 856ac   
sub_856ac:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	x19, x0
	adrp	x8, #3436544
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	adrp	x8, #3436544
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #3813376
	ldr	x0, [x8, #3112]
	adrp	x8, #3436544
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #3792896
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #15.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #24]
	adrp	x8, #3436544
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	ldr	x8, [x19, #32]
	str	x8, [sp, #32]
	adrp	x8, #3813376
	ldr	x0, [x8, #2584]
	adrp	x8, #3788800
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3792896
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	adrp	x20, #3559424  // str "Aa"
	add	x20, x20, #1536
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	fsub	d0, d9, d0
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	fsub	d1, d8, d1
	fmul	d1, d1, d2
	adrp	x8, #3792896
	ldr	x1, [x8, #3696]  // sel drawAtPoint:withAttributes:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3436544
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L857e4
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	d9, d8, [sp, #48]
	add	sp, sp, #96
	ret
L857e4:
	bl	imp___stack_chk_fail

// @function 857e8   
sub_857e8:
	stp	d11, d10, [sp, #-112]!
	stp	d9, d8, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x0
	fmov	d0, #-20.00000000
	fadd	d0, d2, d0
	fmov	d8, #0.50000000
	fmul	d9, d0, d8
	ldr	x0, [x0, #32]
	adrp	x8, #3788800
	ldr	x20, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1945600
	ldr	d0, [x8, #1632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x26, #3813376
	ldr	x0, [x26, #3200]
	adrp	x8, #3792896
	ldr	x19, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d11, #3.00000000
	fmov	d10, #20.00000000
	mov	x1, x19
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x21, #40]
	adrp	x8, #3792896
	ldr	x25, [x8, #2272]  // sel setStroke
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	x22, [x26, #3200]
	fmov	d4, #1.00000000
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x22
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3792896
	ldr	x23, [x8, #2288]  // sel setLineWidth:
	fmov	d0, #2.50000000
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x8, #3792896
	ldr	x24, [x8, #2296]  // sel stroke
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x21, #48]
	adrp	x8, #3788800
	ldr	x1, [x8, #3240]  // sel textMuted
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #1945600
	ldr	d0, [x8, #1576]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [x26, #3200]
	fmov	d4, #-0.50000000
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v10.16b
	mov	v5.16b, v4.16b
	bl	imp_CGRectInset
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #112
	b	imp_objc_release

// @function 859e8   
sub_859e8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	ldr	x22, [x0, #32]
	adrp	x8, #3792896
	ldr	x23, [x8, #2464]  // sel bid
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x25, [x8, #3840]  // sel indexOfObject:
	mov	x0, x22
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [x21, #32]
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x22, x20
	mov	x8, #-1
	cneg	x8, x8, hs
	csel	x0, xzr, x8, eq
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 85ac8   
sub_85ac8:
	sub	sp, sp, #144
	stp	d11, d10, [sp, #16]
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	v8.16b, v3.16b
	mov	v9.16b, v2.16b
	mov	x21, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3788800
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #4
	mov	w8, #4
	csel	x19, x0, x8, lo
	cbz	x19, L85c3c
	mov	x20, #0
	ucvtf	d0, x19
	fmov	d1, #-10.00000000
	fmul	d0, d0, d1
	fadd	d0, d9, d0
	sub	x8, x19, #1
	ucvtf	d2, x8
	fmov	d3, #-1.50000000
	fmul	d2, d2, d3
	fadd	d10, d0, d2
	adrp	x8, #3788800
	ldr	x8, [x8, #3632]  // sel objectAtIndexedSubscript:
	str	x8, [sp, #8]
	adrp	x8, #3792896
	ldr	x22, [x8, #2672]  // sel c1
	nop
	ldr	x23, [x8, #2680]
	nop
	ldr	x24, [x8, #2256]
	fadd	d0, d8, d1
	fmov	d1, #0.50000000
	fmul	d8, d0, d1
	nop
	ldr	x25, [x8, #3680]
	nop
	ldr	x26, [x8, #2264]
	fmov	d11, #11.50000000
	fmov	d9, #10.00000000
L85b8c:
	adrp	x8, #3813376
	ldr	x27, [x8, #2640]
	ldr	x0, [x21, #32]
	ldr	x1, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3813376
	ldr	x0, [x8, #3200]
	ucvtf	d0, x20
	fmul	d0, d0, d11
	fadd	d0, d10, d0
	mov	x1, x25
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x19, x20
	b.ne	L85b8c
L85c3c:
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	add	sp, sp, #144
	ret

// @function 85f5c   
sub_85f5c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x1
	mov	x19, x0
	cbz	w1, L85fa0
	ldr	x0, [x19, #32]
	adrp	x8, #3788800
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3530752  // str "fun.proMotion"
	add	x2, x2, #1248
	bl	imp_objc_msgSend
	cbz	w0, L85fa0
	bl	sub_1bfb18
	tbz	w0, #0, L85fec
L85fa0:
	adrp	x8, #3813376
	ldr	x0, [x8, #2568]
	adrp	x8, #3788800
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x19, #32]
	adrp	x8, #3788800
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	b	imp_objc_release
L85fec:
	adrp	x8, #3436544
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1945600
	ldr	d0, [x8, #1600]
	adr	x8, #88
	nop
	adrp	x9, #3432448
	add	x9, x9, #2176
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	add	x1, x19, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	adrp	x0, #3432448
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 86058   
sub_86058:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #3432448
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3809280
	ldr	x21, [x8, #2728]
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3559424  // str "\u0412\u0430\u0448\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 120 \u0413\u0446"
	add	x0, x0, #2176
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3559424  // str "ProMotion \u0435\u0441\u0442\u044c \u0442\u043e\u043b\u044c\u043a\u043e \u0443 iPhone 13 Pro \u0438 \u043d\u043e\u0432\u0435\u0435 Pro-\u043c\u043e\u0434\u0435\u043b\u0435\u0439, iPhone 17 \u0438 iPad Pro / Air \u0441 ProMotion. \u041d\u0430 \u044d\u0442\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435 \u043c\u0430\u043a\u0441\u0438\u043c\u0443\u043c 60 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443."
	add	x0, x0, #2208
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3538944  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]
	adrp	x26, #3809280
	ldr	x0, [x26, #2592]
	adrp	x8, #3784704
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3555328  // str "speedometer"
	add	x8, x8, #1696
	str	x8, [sp, #8]
	ldr	x0, [x26, #2592]
	add	x2, sp, #8
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3502080
	add	x8, x8, #336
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
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3432448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L861f8
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
L861f8:
	bl	imp___stack_chk_fail

// @function 861fc   
sub_861fc:
	ret

// @function 86200   
sub_86200:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3792896
	ldr	x1, [x8, #3608]  // sel showDetailOf:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 8758c   
sub_8758c:
	sub	sp, sp, #432
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x19, x0
	adrp	x8, #3428352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x0, [x0, #32]
	adrp	x8, #3780608
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L87a1c
	ldr	x0, [x19, #40]
	adrp	x8, #3788800
	ldr	x1, [x8, #2896]  // sel page
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3522560  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x2, x8, x0, eq
	adrp	x8, #3780608
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3555328  // str "more:"
	add	x0, x0, #2240
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.lo	L8765c
	adrp	x8, #3842048
	ldr	x0, [x8, #3888]
	adrp	x8, #3780608
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L876ec
L8765c:
	ldr	x0, [x19, #40]
	adrp	x8, #3788800
	ldr	x1, [x8, #3008]  // sel stack
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldp	x0, x22, [x19, #32]
	adrp	x8, #3780608
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #3720]  // sel cardWithRows:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3784704
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	b	L87a14
L876ec:
	ldr	x22, [x19, #32]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x3, x0, #4
	adrp	x8, #3784704
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x22
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3805184
	ldr	x0, [x8, #3688]
	bl	imp_objc_alloc
	mov	x23, x0
	adrp	x8, #3805184
	ldr	x24, [x8, #2632]
	adrp	x0, #3555328  // str "\u0415\u0449\u0451 %lu"
	add	x0, x0, #2272
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3784704
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #3784]  // sel initWithSymbol:title:subtitle:trailing:
	adrp	x2, #3547136  // str "chevron.down"
	add	x2, x2, #1600
	mov	x0, x23
	mov	x3, x24
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3792896
	ldr	x1, [x8, #120]  // sel setKeepsIcon:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	add	x0, sp, #184
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #3428352
	ldr	x8, [x8, #768]
	str	x8, [sp, #120]
	adrp	x8, #1937408
	ldr	d0, [x8, #1600]
	str	d0, [sp, #128]
	adr	x8, #672
	nop
	adrp	x9, #3497984
	add	x9, x9, #464
	stp	x8, x9, [sp, #136]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #152]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #160]
	str	x19, [sp, #40]
	add	x19, sp, #120
	add	x0, x19, #48
	add	x1, sp, #184
	str	x0, [sp, #32]
	bl	imp_objc_copyWeak
	add	x0, x19, #56
	ldr	x8, [sp, #40]
	add	x1, x8, #48
	str	x0, [sp, #24]
	bl	imp_objc_copyWeak
	adrp	x8, #3788800
	ldr	x1, [x8, #3792]  // sel setOnTap:
	add	x2, sp, #120
	mov	x0, x21
	bl	imp_objc_msgSend
	str	x21, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #3780608
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #192
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #8]
	cbz	x0, L8792c
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
	adrp	x23, #3780608
	adrp	x21, #3784704
L878b0:
	mov	x19, #0
	ldr	x26, [x23, #3160]
	ldr	x27, [x21, #32]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L878c4:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L878dc
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L878dc:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x19, lsl #3]
	mov	x0, x28
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	fmov	d0, xzr
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	add	x19, x19, #1
	cmp	x20, x19
	b.ne	L878c4
	add	x2, sp, #48
	add	x3, sp, #192
	mov	x0, x24
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L878b0
L8792c:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x19, [sp, #40]
	ldr	x0, [x19, #32]
	adrp	x8, #3784704
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	ldr	x20, [sp, #16]
	mov	x25, x0
	adrp	x8, #3780608
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	adrp	x8, #3788800
	ldr	x1, [x8, #3008]  // sel stack
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x19, #40]
	adrp	x8, #3788800
	ldr	x1, [x8, #3720]  // sel cardWithRows:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #2112]  // sel addArrangedSubview:
	mov	x0, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3784704
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x20, [sp, #8]
L87a14:
	mov	x0, x20
	bl	imp_objc_release
L87a1c:
	ldur	x8, [x29, #-96]
	adrp	x9, #3428352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L87a54
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	add	sp, sp, #432
	ret
L87a54:
	bl	imp___stack_chk_fail
	b	L87a68
	b	L87a68
	b	L87a68
	b	L87a68
L87a68:
	mov	x19, x0
	ldr	x0, [sp, #24]
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_destroyWeak
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 87a90   
sub_87a90:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	adrp	x20, #3842048
	ldr	x0, [x20, #3888]
	cbnz	x0, L87ae8
	adrp	x8, #3805184
	ldr	x0, [x8, #3096]
	adrp	x8, #3784704
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #3888]
	str	x0, [x20, #3888]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #3888]
L87ae8:
	ldr	x2, [x19, #32]
	adrp	x8, #3780608
	ldr	x1, [x8, #3936]  // sel addObject:
	bl	imp_objc_msgSend
	adrp	x8, #3805184
	ldr	x0, [x8, #2720]
	adrp	x8, #3780608
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3780608
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	adrp	x8, #3784704
	ldr	x20, [x8, #1448]  // sel lastObject
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3788800
	ldr	x21, [x8, #2776]  // sel setTileBottom:
	adrp	x8, #3780608
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L87bc8
	adrp	x8, #3805184
	ldr	x0, [x8, #2640]
	adrp	x8, #3780608
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3784704
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbnz	x24, L87bd0
	ldr	x0, [x19, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #16.00000000
	mov	x1, x21
	bl	imp_objc_msgSend
L87bc8:
	mov	x0, x22
	bl	imp_objc_release
L87bd0:
	adrp	x8, #3805184
	ldr	x22, [x8, #2744]
	adrp	x8, #3428352
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1937408
	ldr	d0, [x8, #1600]
	adr	x8, #204
	nop
	adrp	x9, #3493888
	add	x9, x9, #3696
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x21, sp, #8
	add	x20, x21, #40
	add	x1, x19, #48
	mov	x0, x20
	bl	imp_objc_copyWeak
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x21, x21, #48
	add	x1, x19, #56
	mov	x0, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3780608
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #1937408
	ldr	d0, [x8, #1880]
	nop
	ldr	d2, [x8, #1672]
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #8
	mov	x0, x22
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 87cb8   
sub_87cb8:
	sub	sp, sp, #320
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #3428352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x20, [x8, #3160]  // sel setHidden:
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3780608
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #64
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L87dd8
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x27, #3784704
	fmov	d8, #1.00000000
L87d64:
	mov	x28, #0
	ldr	x24, [x27, #32]
L87d6c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L87d84
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L87d84:
	ldr	x8, [sp, #8]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x23
	b.lo	L87d6c
	mov	x2, sp
	add	x3, sp, #64
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L87d64
L87dd8:
	mov	x0, x21
	bl	imp_objc_release
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3788800
	ldr	x1, [x8, #3008]  // sel stack
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3784704
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3428352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L87e5c
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	add	sp, sp, #320
	ret
L87e5c:
	bl	imp___stack_chk_fail

// @function 87e60   
sub_87e60:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	add	x1, x19, #48
	add	x0, x20, #48
	bl	imp_objc_copyWeak
	add	x1, x19, #56
	add	x0, x20, #56
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 87ea4   
sub_87ea4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x20, x0, #48
	add	x0, x0, #56
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 87ee0   
sub_87ee0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3792896
	ldr	x1, [x8, #144]  // sel openSub:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 887b8   
sub_887b8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3776512
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L888cc
	ldr	x0, [x19, #40]
	adrp	x8, #3776512
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L888e0
	ldp	x2, x0, [x19, #40]
	adrp	x8, #3788800
	ldr	x1, [x8, #128]  // sel groupLabel:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #48]
	adrp	x8, #3784704
	ldr	x21, [x8, #3008]  // sel stack
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3784704
	ldr	x20, [x8, #2112]  // sel addArrangedSubview:
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3801088
	ldr	x0, [x8, #2640]
	adrp	x8, #3776512
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3780608
	ldr	x1, [x8, #4032]  // sel design
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbnz	x24, L888c0
	ldr	x0, [x19, #48]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3780608
	ldr	x1, [x8, #1168]  // sel setCustomSpacing:afterView:
	fmov	d0, #8.00000000
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L888c0:
	mov	x0, x22
	bl	imp_objc_release
	b	L888f0
L888cc:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L888e0:
	adrp	x8, #3784704
	ldr	x21, [x8, #3008]  // sel stack
	nop
	ldr	x20, [x8, #2112]
L888f0:
	ldr	x0, [x19, #48]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x22, [x19, #48]
	ldr	x0, [x19, #32]
	adrp	x8, #3776512
	ldr	x1, [x8, #3992]  // sel copy
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #3784704
	ldr	x1, [x8, #3720]  // sel cardWithRows:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3780608
	ldr	x1, [x8, #376]  // sel removeAllObjects
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_msgSend

// @function 88a1c   
sub_88a1c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x0, x1
	adrp	x8, #3780608
	ldr	x1, [x8, #256]  // sel tag
	bl	imp_objc_msgSend
	mov	w8, #7707
	cmp	x0, x8
	cset	w0, ne
	ldp	x29, x30, [sp], #16
	ret

// @function 8af04   
sub_8af04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3780608
	ldr	x1, [x8, #264]  // sel openFunctionPage:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 8af40   
sub_8af40:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3792896
	ldr	x0, [x8, #2568]
	adrp	x8, #3768320
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x20, #32]
	adrp	x8, #3768320
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 8afa0   
sub_8afa0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x0, x19, #56
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	ldp	x3, x4, [x19, #32]
	adrp	x8, #3780608
	ldr	x1, [x8, #296]  // sel toggleDisclosure:key:rows:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 8b9e0   
sub_8b9e0:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x0
	adrp	x8, #3411968
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	ldr	x0, [x0, #32]
	adrp	x8, #3768320
	ldr	x19, [x8, #1232]  // sel layoutIfNeeded
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x0, [x20, #40]
	mov	x1, x19
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	ldr	x0, [x20, #40]
	adrp	x8, #3768320
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3764224
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L8badc
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L8ba84:
	mov	x24, #0
L8ba88:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L8baa0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L8baa0:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x19
	bl	imp_objc_msgSend
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L8ba88
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L8ba84
L8badc:
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #3411968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L8bb18
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #288
	ret
L8bb18:
	bl	imp___stack_chk_fail

// @function 8bb1c   
sub_8bb1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldrb	w2, [x0, #48]
	ldr	x0, [x0, #32]
	adrp	x8, #3776512
	ldr	x1, [x8, #280]  // sel setExpanded:
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	adrp	x8, #3764224
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3768320
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 8bb78   
sub_8bb78:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3768320
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	adrp	x8, #3764224
	ldr	x1, [x8, #4016]  // sel setClipsToBounds:
	mov	w2, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 8c45c   
sub_8c45c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #3784704
	ldr	x0, [x8, #2720]
	adrp	x8, #3760128
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3760128
	ldr	x1, [x8, #3664]  // sel selectionChanged
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	cbz	x0, L8c4d0
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3772416
	ldr	x1, [x8, #48]  // sel foldChoiceOf:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L8c4d0:
	ldr	x0, [x19, #32]
	cbz	x0, L8c4e4
	ldr	x1, [x19, #56]
	ldr	x8, [x0, #16]
	blr	x8
L8c4e4:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 8cf58   
sub_8cf58:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [x0, #40]
	adrp	x22, #3760128
	cbz	w1, L8cf9c
	ldr	x1, [x22, #3096]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w24, #0
	mov	w23, #1
	b	L8cfb4
L8cf9c:
	adrp	x8, #3760128
	ldr	x1, [x8, #2960]  // sel surface2
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w23, #0
	mov	w24, #1
L8cfb4:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [x19, #32]
	adrp	x8, #3760128
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	bl	imp_objc_msgSend
	cbz	w24, L8cfdc
	mov	x0, x21
	bl	imp_objc_release
L8cfdc:
	cbz	w23, L8cfe8
	mov	x0, x21
	bl	imp_objc_release
L8cfe8:
	ldr	x0, [x19, #40]
	adrp	x23, #3764224
	cbz	w20, L8d00c
	ldr	x1, [x23, #1176]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w25, #0
	mov	w24, #1
	b	L8d024
L8d00c:
	adrp	x8, #3756032
	ldr	x1, [x8, #3064]  // sel textPrimary
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	w24, #0
	mov	w25, #1
L8d024:
	mov	x0, x21
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	ldr	x0, [x19, #48]
	adrp	x8, #3756032
	ldr	x1, [x8, #3072]  // sel setTextColor:
	bl	imp_objc_msgSend
	cbz	w25, L8d04c
	mov	x0, x21
	bl	imp_objc_release
L8d04c:
	cbz	w24, L8d058
	mov	x0, x21
	bl	imp_objc_release
L8d058:
	adrp	x8, #3530752  // str "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x8, x8, #2976
	adrp	x9, #3530752  // str "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e"
	add	x9, x9, #2944
	cmp	w20, #0
	csel	x0, x9, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #48]
	adrp	x8, #3756032
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	ldr	x1, [x23, #1176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #56]
	adrp	x8, #3760128
	ldr	x1, [x8, #2688]  // sel setOnTintColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	tbz	w20, #0, L8d11c
	ldr	x0, [x19, #40]
	ldr	x1, [x22, #3096]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #56]
	adrp	x8, #3768320
	ldr	x1, [x8, #384]  // sel setThumbTintColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release
L8d11c:
	ldr	x0, [x19, #56]
	adrp	x8, #3768320
	ldr	x1, [x8, #384]  // sel setThumbTintColor:
	mov	x2, #0
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_msgSend

// @function 8d144   
sub_8d144:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function 8d17c   
sub_8d17c:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3780608
	ldr	x0, [x8, #2568]
	adrp	x8, #3756032
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x3, [x20, #32]
	adrp	x8, #3756032
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3780608
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #3760128
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3760128
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3780608
	adrp	x9, #3403776
	ldr	x9, [x9, #768]
	ldr	x21, [x8, #2744]
	str	x9, [sp]
	adrp	x8, #1912832
	ldr	d0, [x8, #1600]
	adr	x8, #96
	nop
	str	d0, [sp, #8]
	adrp	x9, #3473408
	add	x9, x9, #848
	stp	x8, x9, [sp, #16]
	ldr	x0, [x20, #40]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w19, [sp, #40]
	adrp	x8, #3760128
	ldr	x1, [x8, #1216]  // sel animateWithDuration:animations:
	adrp	x8, #1912832
	ldr	d0, [x8, #1880]
	mov	x2, sp
	mov	x0, x21
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 8d284   
sub_8d284:
	ldr	x8, [x0, #32]
	ldrb	w1, [x0, #40]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 8d298   
sub_8d298:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3760128
	ldr	x1, [x8, #2792]  // sel isOn
	bl	imp_objc_msgSend
	mov	x1, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 8d2e0   
sub_8d2e0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3760128
	ldr	x21, [x8, #2792]  // sel isOn
	mov	x1, x21
	bl	imp_objc_msgSend
	eor	w2, w0, #0x1
	adrp	x8, #3764224
	ldr	x1, [x8, #1176]  // sel setOn:animated:
	mov	x0, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	ldr	x19, [x19, #32]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x1, x0
	ldr	x8, [x19, #16]
	mov	x0, x19
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 8eda0   
sub_8eda0:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	add	x20, x0, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3756032
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L8ee24
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	ldr	d0, [x19, #48]
	mov	w1, #1
	bl	sub_145f74
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	b	imp_objc_release
L8ee24:
	mov	x0, #0
	mov	w1, #25856
	movk	w1, #7629, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #3399680
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1908736
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #116
	nop
	adrp	x9, #3469312
	add	x9, x9, #944
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #40
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_copyWeak
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x8, [x19, #48]
	str	x8, [sp, #56]
	adrp	x1, #3399680
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 8eec4   
sub_8eec4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L8ef20
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	ldr	d0, [x19, #48]
	mov	w1, #1
	bl	sub_145f74
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L8ef20:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 8f104   
sub_8f104:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	adrp	x8, #3772416
	ldr	x0, [x8, #2568]
	adrp	x8, #3747840
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3772416
	ldr	x0, [x8, #2576]
	adrp	x8, #3747840
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3747840
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3522560  // str "privacy.lockBio"
	add	x3, x3, #3328
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 8f2b4   
sub_8f2b4:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x24, x7
	mov	x23, x6
	mov	x22, x5
	mov	x21, x4
	mov	x20, x3
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x0, #3809280
	add	x0, x0, #3880
	bl	imp_objc_loadWeakRetained
	mov	x25, x0
	cbz	x0, L8f39c
	adrp	x8, #3772416
	ldr	x0, [x8, #3768]
	adrp	x8, #3747840
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3747840
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L8f39c
	adrp	x0, #3809280
	add	x0, x0, #3880
	mov	x1, #0
	bl	imp_objc_storeWeak
	adrp	x8, #3760128
	ldr	x1, [x8, #504]  // sel inlineChoiceFor:options:swatches:images:selected:onPick:
	mov	x0, x19
	mov	x2, x25
	mov	x3, x20
	mov	x4, x21
	mov	x5, x22
	mov	x6, x23
	mov	x7, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	b	L8f3a0
L8f39c:
	mov	w23, #0
L8f3a0:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
