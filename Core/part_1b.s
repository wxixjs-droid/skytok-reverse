// @function 1b042c   
sub_1b042c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldrb	w8, [x0, #40]
	cmp	w8, #0
	nop
	ldr	d0, #721424
	fmov	d1, #1.00000000
	fcsel	d8, d1, d0, eq
	ldr	x0, [x0, #32]
	adrp	x8, #2584576
	ldr	x1, [x8, #1856]  // sel card
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #32]  // sel setAlpha:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_release

// @function 1b0590   
sub_1b0590:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L1b05a8
	ldp	x29, x30, [sp], #16
	ret
L1b05a8:
	adrp	x0, #2052096
	add	x0, x0, #937
	bl	imp_objc_getClass
	adrp	x8, #2564096
	ldr	x1, [x8, #3168]  // sel viewDidLoad
	adr	x2, #144
	nop
	adrp	x3, #4816896
	add	x3, x3, #1768
	bl	imp_MSHookMessageEx
	adrp	x0, #2052096
	add	x0, x0, #966
	bl	imp_objc_getClass
	adrp	x8, #2584576
	ldr	x1, [x8, #1864]  // sel collectionView:layout:insetForSectionAtIndex:
	adr	x2, #116
	nop
	adrp	x3, #4816896
	add	x3, x3, #1776
	bl	imp_MSHookMessageEx
	adrp	x0, #2052096
	add	x0, x0, #980
	bl	imp_objc_getClass
	adrp	x8, #2568192
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #348
	nop
	adrp	x3, #4816896
	add	x3, x3, #1784
	bl	imp_MSHookMessageEx
	adrp	x0, #1630208
	add	x0, x0, #1115
	bl	imp_objc_getClass
	adrp	x8, #2568192
	ldr	x1, [x8, #1312]  // sel sendEvent:
	adr	x2, #4060
	nop
	adrp	x3, #4816896
	add	x3, x3, #1792
	ldp	x29, x30, [sp], #16
	b	imp_MSHookMessageEx

// @function 1b064c   
sub_1b064c:
	adrp	x8, #4816896
	ldr	x2, [x8, #1768]
	br	x2

// @function 1b0658   
sub_1b0658:
	stp	d11, d10, [sp, #-96]!
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4816896
	ldr	x8, [x8, #1776]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blr	x8
	mov	v11.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v10.16b, v3.16b
	adrp	x1, #4816896
	add	x1, x1, #1808
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1b072c
	adrp	x8, #2564096
	ldr	x1, [x8, #2824]  // sel integerValue
	mov	x0, x21
	bl	imp_objc_msgSend
	cmp	x0, x20
	b.ne	L1b072c
	adrp	x1, #4816896
	add	x1, x1, #1809
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x8, #4633922541587529728
	fmov	d0, x8
	fadd	d0, d11, d0
	cmp	x20, #0
	fcsel	d11, d0, d11, eq
L1b072c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v11.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #96
	ret

// @function 1b0768   
sub_1b0768:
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
	sub	sp, sp, #784
	mov	x21, x0
	adrp	x8, #2211840
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #4816896
	ldr	x8, [x8, #1784]
	blr	x8
	adrp	x8, #2584576
	ldr	x1, [x8, #1880]  // sel collectionView
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2588672
	ldr	x0, [x8, #2688]
	adrp	x8, #2564096
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b14c0
	adrp	x8, #2568192
	ldr	x19, [x8, #152]  // sel viewWithTag:
	mov	x0, x24
	mov	x1, x19
	mov	w2, #49623
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x19
	mov	w2, #49624
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x19, x0
	cbnz	x0, L1b08a0
	adrp	x8, #2592768
	ldr	x0, [x8, #480]
	adrp	x8, #2564096
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #4000]  // sel setTag:
	mov	w2, #49624
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
L1b08a0:
	adrp	x0, #2424832  // str "TTKSettingsCollectionViewCell"
	add	x0, x0, #3712
	bl	imp_NSClassFromString
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	adrp	x8, #2568192
	ldr	x1, [x8, #1872]  // sel visibleCells
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #320
	add	x3, sp, #640
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x21, [sp, #72]
	str	x20, [sp, #8]
	str	x19, [sp, #88]
	str	x24, [sp, #24]
	mov	x21, #0
	cbz	x0, L1b09e8
	ldr	x8, [sp, #336]
	ldr	x20, [x8]
	adrp	x27, #2568192
L1b0918:
	mov	x28, #0
	adrp	x8, #2568192
	ldr	x19, [x8, #1464]  // sel isHidden
	ldr	x24, [x27, #160]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b0930:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1b0948
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1b0948:
	ldr	x8, [sp, #328]
	ldr	x25, [x8, x28, lsl #3]
	cbz	x22, L1b0968
	mov	x0, x25
	ldr	x1, [sp, #80]
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L1b09c0
L1b0968:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b09c0
	cbz	x21, L1b09a8
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fcmp	d8, d0
	b.pl	L1b09c0
L1b09a8:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x25
L1b09c0:
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1b0930
	add	x2, sp, #320
	add	x3, sp, #640
	mov	x0, x23
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b0918
L1b09e8:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x1, #4816896
	add	x1, x1, #1809
	ldr	x0, [sp, #24]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	ldr	x24, [sp, #88]
	cbnz	x19, L1b10d8
	cbz	x21, L1b10d8
	adrp	x8, #2584576
	ldr	x1, [x8, #168]  // sel indexPathForCell:
	ldr	x19, [sp, #24]
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #4816896
	add	x1, x1, #1808
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x20, [sp, #16]
	cbz	x20, L1b0bc0
	cbz	x23, L1b0bc0
	adrp	x8, #2568192
	ldr	x1, [x8, #2608]  // sel section
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2564096
	ldr	x19, [x8, #2824]  // sel integerValue
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.le	L1b0bc0
	mov	x25, x23
	adrp	x8, #2584576
	ldr	x1, [x8]  // sel collectionViewLayout
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2592768
	ldr	x23, [x8, #392]
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x3, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #208]  // sel indexPathForItem:inSection:
	mov	x0, x23
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #232]  // sel layoutAttributesForItemAtIndexPath:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, L1b0bb4
	adrp	x8, #2584576
	ldr	x1, [x8, #1888]  // sel copyLookFrom:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2568192
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	adrp	x8, #2564096
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	fmov	d0, #-10.00000000
	fadd	d0, d8, d0
	mov	x8, #-4590856870150799360
	fmov	d1, x8
	fadd	d1, d0, d1
	adrp	x8, #2564096
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4632515166703976448
	fmov	d3, x8
	fmov	d0, xzr
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2568192
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	ldr	x0, [sp, #24]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x23, x25
	b	L1b149c
L1b0bb4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x23, x25
L1b0bc0:
	cbz	x20, L1b0bd8
	adrp	x8, #2564096
	ldr	x1, [x8, #3584]  // sel item
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1b0e1c
L1b0bd8:
	str	x23, [sp, #56]
	adrp	x8, #2568192
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x21
	mov	x26, x1
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	mov	v8.16b, v0.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	adrp	x8, #2568192
	ldr	x1, [x8, #1304]  // sel subviews
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #208
	add	x3, sp, #512
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	fmov	d0, #-10.00000000
	fadd	d0, d8, d0
	mov	x8, #-4590856870150799360
	fmov	d1, x8
	fadd	d8, d0, d1
	cbz	x0, L1b0db4
	ldr	x8, [sp, #224]
	ldr	x20, [x8]
	fmov	d0, #2.00000000
	fadd	d13, d8, d0
	nop
	ldr	d14, #719584
	adrp	x27, #2588672
	fmov	d15, #-2.00000000
L1b0c6c:
	mov	x28, #0
	adrp	x8, #2568192
	ldr	x19, [x8, #1464]  // sel isHidden
	nop
	ldr	x22, [x8, #1472]
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L1b0c88:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1b0ca0
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1b0ca0:
	ldr	x8, [sp, #216]
	ldr	x25, [x8, x28, lsl #3]
	ldr	x8, [sp, #88]
	cmp	x25, x8
	ccmp	x25, x21, #4, ne
	b.eq	L1b0d7c
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b0d7c
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, d14
	b.mi	L1b0d7c
	ldr	x0, [x27, #2648]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b0d7c
	adrp	x8, #2588672
	ldr	x0, [x8, #3072]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L1b0d7c
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	bl	imp_CGRectGetMaxY
	fcmp	d0, d13
	b.le	L1b0d7c
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMinY
	mov	v9.16b, v0.16b
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fadd	d0, d0, d15
	fcmp	d9, d0
	b.mi	L1b0f98
L1b0d7c:
	add	x28, x28, #1
	cmp	x24, x28
	b.ne	L1b0c88
	add	x2, sp, #208
	add	x3, sp, #512
	mov	x0, x23
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b0c6c
	mov	x0, x23
	bl	imp_objc_release
	ldr	x24, [sp, #88]
	b	L1b0dbc
L1b0db4:
	mov	x0, x23
	bl	imp_objc_release
L1b0dbc:
	ldr	x23, [sp, #56]
L1b0dc0:
	adrp	x8, #2584576
	ldr	x1, [x8, #1888]  // sel copyLookFrom:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4632515166703976448
	fmov	d3, x8
	fmov	d0, xzr
	mov	x0, x24
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #2568192
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	ldr	x0, [sp, #24]
	mov	x2, x24
	bl	imp_objc_msgSend
	b	L1b149c
L1b0e1c:
	adrp	x8, #2568192
	ldr	x19, [x8, #2608]  // sel section
	cbz	x23, L1b0e50
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #2824]  // sel integerValue
	mov	x0, x23
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.ge	L1b0bd8
L1b0e50:
	adrp	x8, #2588672
	ldr	x22, [x8, #2576]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #928]  // sel numberWithInteger:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #4816896
	add	x1, x1, #1808
	ldr	x0, [sp, #24]
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2584576
	ldr	x1, [x8]  // sel collectionViewLayout
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #1896]  // sel invalidateLayout
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2588672
	ldr	x22, [x8, #2560]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2424832  // str "settings row: room above section %ld"
	add	x2, x2, #3744
	mov	x0, x22
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #3176]  // sel view
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x0, sp, #312
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2211840
	ldr	x8, [x8, #768]
	str	x8, [sp, #272]
	nop
	ldr	d0, #718588
	str	d0, [sp, #280]
	adr	x8, #3444
	nop
	adrp	x9, #2211840
	add	x9, x9, #2176
	stp	x8, x9, [sp, #288]
	add	x8, sp, #272
	add	x19, x8, #32
	add	x1, sp, #312
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #2211840
	ldr	x0, [x0, #808]
	add	x1, sp, #272
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	add	x0, sp, #312
	bl	imp_objc_destroyWeak
	b	L1b149c
L1b0f98:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x23, [sp, #56]
	cbz	x23, L1b1510
	adrp	x8, #2588672
	ldr	x0, [x8, #2576]
	adrp	x8, #2564096
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #4816896
	add	x1, x1, #1809
	ldr	x0, [sp, #24]
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2584576
	ldr	x1, [x8]  // sel collectionViewLayout
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2580480
	ldr	x1, [x8, #1896]  // sel invalidateLayout
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2584576
	ldr	x0, [x8, #2560]
	adrp	x8, #2560000
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2420736  // str "settings row: the list keeps no room, the row goes on top"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	adrp	x8, #2560000
	ldr	x1, [x8, #3176]  // sel view
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x0, sp, #312
	mov	x1, x19
	bl	imp_objc_initWeak
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2207744
	ldr	x8, [x8, #768]
	str	x8, [sp, #168]
	nop
	ldr	d0, #718280
	str	d0, [sp, #176]
	adr	x8, #3224
	nop
	adrp	x9, #2207744
	add	x9, x9, #2176
	stp	x8, x9, [sp, #184]
	add	x8, sp, #168
	add	x19, x8, #32
	add	x1, sp, #312
	mov	x0, x19
	bl	imp_objc_copyWeak
	adrp	x0, #2207744
	ldr	x0, [x0, #808]
	add	x1, sp, #168
	bl	imp_dispatch_async
	mov	x0, x19
	bl	imp_objc_destroyWeak
	add	x0, sp, #312
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
L1b10d8:
	adrp	x8, #2568192
	ldr	x1, [x8, #3048]  // sel contentInset
	ldr	x22, [sp, #24]
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x1, #4812800
	add	x1, x1, #1810
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #4812800
	add	x1, x1, #1811
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2564096
	fmov	d14, #0.50000000
	cbz	x20, L1b116c
	cbz	x23, L1b116c
	ldr	x19, [x8, #648]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	fabd	d0, d0, d8
	fcmp	d0, d14
	b.pl	L1b116c
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
L1b116c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2564096
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #96
	add	x3, sp, #384
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #16]
	cbz	x0, L1b1310
	ldr	x8, [sp, #112]
	ldr	x20, [x8]
	fmov	d13, xzr
	nop
	ldr	d12, #718208
	fmov	d15, #2.00000000
L1b11c8:
	mov	x19, #0
	adrp	x8, #2564096
	ldr	x28, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #1472]
	str	x8, [sp, #72]
	adrp	x8, #2560000
	ldr	x8, [x8, #3008]  // sel bounds
	str	x8, [sp, #56]
	adrp	x8, #2564096
	ldr	x9, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	nop
	ldr	x8, [x8, #160]
	stp	x8, x9, [sp, #32]
L1b1208:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1b1220
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1b1220:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x19, lsl #3]
	ldr	x8, [sp, #88]
	cmp	x25, x8
	b.eq	L1b12e4
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b12e4
	mov	x0, x25
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	fcmp	d0, d12
	b.mi	L1b12e4
	mov	x0, x25
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	fcmp	d3, d15
	b.mi	L1b12e4
	adrp	x8, #2584576
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b12e4
	mov	x0, x25
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #40]
	adrp	x2, #2420736  // str "ScrollIndicator"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w22, #0, L1b12e4
	mov	x0, x25
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMinY
	fcmp	d13, d0
	fcsel	d13, d13, d0, mi
L1b12e4:
	add	x19, x19, #1
	cmp	x26, x19
	b.ne	L1b1208
	add	x2, sp, #96
	add	x3, sp, #384
	mov	x0, x24
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b11c8
	b	L1b1314
L1b1310:
	fmov	d13, xzr
L1b1314:
	mov	x0, x24
	bl	imp_objc_release
	mov	x8, #4632515166703976448
	fmov	d0, x8
	fadd	d0, d8, d0
	fmov	d1, #20.00000000
	fadd	d0, d0, d1
	fsub	d12, d0, d13
	ldr	x24, [sp, #88]
	ldr	x8, [sp, #16]
	cbz	x8, L1b135c
	adrp	x8, #2564096
	ldr	x1, [x8, #648]  // sel doubleValue
	ldr	x0, [sp, #16]
	bl	imp_objc_msgSend
	fabd	d0, d0, d12
	fcmp	d0, d14
	b.le	L1b1430
L1b135c:
	adrp	x8, #2568192
	ldr	x1, [x8, #1520]  // sel setContentInset:
	ldr	x0, [sp, #24]
	mov	v0.16b, v12.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	adrp	x20, #2584576
	ldr	x0, [x20, #2576]
	adrp	x8, #2560000
	ldr	x19, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x19
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #4812800
	add	x1, x1, #1810
	ldr	x0, [sp, #24]
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x20, #2576]
	mov	x1, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x1, #4812800
	add	x1, x1, #1811
	ldr	x0, [sp, #24]
	mov	x2, x19
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	cbnz	x8, L1b1430
	adrp	x8, #2564096
	ldr	x1, [x8, #3360]  // sel adjustedContentInset
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	fneg	d1, d0
	adrp	x8, #2564096
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	fmov	d0, xzr
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
L1b1430:
	cbz	x21, L1b1448
	adrp	x8, #2580480
	ldr	x1, [x8, #1888]  // sel copyLookFrom:
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
L1b1448:
	adrp	x8, #2560000
	ldr	x1, [x8, #3008]  // sel bounds
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
	mov	x8, #-4590856870150799360
	fmov	d0, x8
	fadd	d0, d13, d0
	fmov	d1, #-10.00000000
	fadd	d1, d0, d1
	adrp	x8, #2560000
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x8, #4632515166703976448
	fmov	d3, x8
	fmov	d0, xzr
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #1848]  // sel bringSubviewToFront:
	ldr	x0, [sp, #24]
	mov	x2, x24
	bl	imp_objc_msgSend
L1b149c:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x24, [sp, #24]
L1b14c0:
	mov	x0, x24
	bl	imp_objc_release
L1b14c8:
	ldur	x8, [x29, #-160]
	adrp	x9, #2207744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b1518
	add	sp, sp, #784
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
L1b1510:
	ldr	x24, [sp, #88]
	b	L1b0dc0
L1b1518:
	bl	imp___stack_chk_fail
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
	b	L1b1588
L1b1588:
	mov	x19, x0
	cmp	w1, #1
	b.ne	L1b1604
	mov	x0, x19
	bl	imp_objc_begin_catch
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2584576
	ldr	x20, [x8, #2560]
	adrp	x8, #2564096
	ldr	x1, [x8, #576]  // sel reason
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2560000
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2420736  // str "settings row failed: %@"
	add	x2, x2, #3840
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	bl	imp_objc_end_catch
	b	L1b14c8
	mov	x19, x0
	bl	imp_objc_end_catch
L1b1604:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b1610   
sub_1b1610:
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
	sub	sp, sp, #496
	mov	x27, x1
	mov	x19, x0
	adrp	x8, #2207744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	mov	x0, x2
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #1328]  // sel type
	mov	x0, x28
	bl	imp_objc_msgSend
	cbnz	x0, L1b1714
	bl	sub_d3380
	adrp	x8, #4812800
	ldr	x8, [x8, #1848]
	cmn	x8, #1
	b.ne	L1b1c78
L1b1698:
	adrp	x8, #2560000
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4812800
	ldrb	w8, [x8, #1812]
	tbnz	w8, #0, L1b16fc
	adrp	x8, #2564096
	ldr	x19, [x8, #616]  // sel containsString:
	adrp	x2, #2310144  // str "Keyboard"
	add	x2, x2, #128
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b16fc
	adrp	x2, #2310144  // str "TextEffects"
	add	x2, x2, #160
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L1b1788
L1b16fc:
	adrp	x8, #4812800
	strb	wzr, [x8, #1813]
	nop
	str	xzr, [x8, #1816]
L1b170c:
	mov	x0, x23
	bl	imp_objc_release
L1b1714:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1b1724:
	adrp	x8, #4812800
	ldr	x8, [x8, #1792]
	mov	x0, x22
	mov	x1, x27
	mov	x2, x28
	blr	x8
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2207744
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b1c90
	add	sp, sp, #496
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	ldp	d11, d10, [sp, #16]
	ldp	d13, d12, [sp], #144
	ret
L1b1788:
	adrp	x8, #2580480
	ldr	x1, [x8, #1904]  // sel touchesForWindow:
	mov	x0, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2560000
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1b1bd4
	adrp	x8, #4812800
	ldrb	w8, [x8, #1813]
	adrp	x20, #2560000
	str	x22, [sp, #88]
	str	x24, [sp, #32]
	tbnz	w8, #0, L1b18c4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x20, [x20, #2776]
	add	x2, sp, #160
	add	x3, sp, #352
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x23
	cbz	x0, L1b1880
	ldr	x8, [sp, #176]
	ldr	x23, [x8]
	adrp	x8, #2564096
L1b1814:
	mov	x25, #0
	mov	x21, x8
	ldr	x22, [x8, #1352]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b1828:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1b1840
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1b1840:
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1b1898
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1b1828
	add	x2, sp, #160
	add	x3, sp, #352
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x8, x21
	cbnz	x0, L1b1814
L1b1880:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #88]
	mov	x23, x24
	ldr	x24, [sp, #32]
	b	L1b18b8
L1b1898:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x22, [sp, #88]
	bl	sub_246678
	mov	x23, x24
	ldr	x24, [sp, #32]
	adrp	x20, #2560000
	cbz	w0, L1b18c4
L1b18b8:
	adrp	x8, #4812800
	str	xzr, [x8, #1816]
	b	L1b1bd4
L1b18c4:
	adrp	x8, #4812800
	ldr	x8, [x8, #1800]
	cbnz	x8, L1b1900
	adrp	x8, #2588672
	ldr	x0, [x8, #64]
	adrp	x8, #2576384
	ldr	x1, [x8, #1128]  // sel weakToStrongObjectsMapTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4812800
	ldr	x8, [x9, #1800]
	str	x0, [x9, #1800]
	mov	x0, x8
	bl	imp_objc_release
L1b1900:
	adrp	x8, #2568192
	ldr	x1, [x8, #184]  // sel timestamp
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x24
	bl	imp_objc_retain
	ldr	x1, [x20, #2776]
	add	x2, sp, #96
	add	x3, sp, #224
	str	x0, [sp, #72]
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x23, x28, [sp, #8]
	str	x27, [sp, #24]
	mov	x21, #0
	cbz	x0, L1b1b8c
	ldr	x8, [sp, #112]
	ldr	x24, [x8]
	nop
	ldr	d11, #716192
	fmov	d12, #18.00000000
L1b1968:
	mov	x27, #0
	adrp	x8, #2564096
	ldr	x26, [x8, #1352]  // sel phase
	nop
	ldr	x9, [x8, #376]
	adrp	x8, #2560000
	ldr	x28, [x8, #2800]  // sel objectForKey:
	adrp	x8, #2564096
	ldr	x23, [x8, #1368]  // sel locationInView:
	adrp	x8, #2572288
	ldr	x8, [x8, #3800]  // sel valueWithCGPoint:
	stp	x8, x9, [sp, #56]
	adrp	x8, #2560000
	ldr	x8, [x8, #2848]  // sel setObject:forKey:
	str	x8, [sp, #48]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
	adrp	x8, #2576384
	ldr	x8, [x8, #2744]  // sel CGPointValue
	str	x8, [sp, #80]
L1b19b8:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1b19d0
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L1b19d0:
	ldr	x8, [sp, #104]
	ldr	x20, [x8, x27, lsl #3]
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cbnz	x0, L1b1ad0
	adrp	x9, #4812800
	ldrb	w8, [x9, #1813]
	tbz	w8, #0, L1b1a14
	adrp	x8, #4812800
	ldr	d0, [x8, #1832]
	fsub	d0, d8, d0
	fcmp	d0, d11
	b.le	L1b1a44
	adrp	x8, #4812800
	strb	wzr, [x8, #1824]
	b	L1b1a44
L1b1a14:
	mov	w10, #1
	strb	w10, [x9, #1813]
	adrp	x8, #4812800
	strb	w10, [x8, #1824]
	nop
	str	d8, [x8, #1832]
	nop
	str	xzr, [x8, #1840]
	nop
	ldr	x0, [x8, #1800]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
L1b1a44:
	adrp	x8, #4812800
	ldr	x0, [x8, #1800]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbnz	x22, L1b1ad0
	adrp	x8, #4812800
	ldr	x25, [x8, #1800]
	adrp	x8, #2584576
	ldr	x22, [x8, #3360]
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #48]
	mov	x2, x22
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x9, #4812800
	ldr	x8, [x9, #1840]
	add	x8, x8, #1
	str	x8, [x9, #1840]
L1b1ad0:
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.eq	L1b1af8
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #4
	cinc	x21, x21, ne
L1b1af8:
	adrp	x8, #4812800
	ldr	x0, [x8, #1800]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1b1b5c
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #88]
	bl	imp_objc_msgSend
	fsub	d0, d0, d9
	fsub	d1, d1, d10
	bl	imp_hypot
	fcmp	d0, d12
	b.le	L1b1b5c
	adrp	x8, #4812800
	strb	wzr, [x8, #1824]
L1b1b5c:
	mov	x0, x25
	bl	imp_objc_release
	add	x27, x27, #1
	cmp	x19, x27
	b.ne	L1b19b8
	add	x2, sp, #96
	add	x3, sp, #224
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b1968
L1b1b8c:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	adrp	x9, #4812800
	ldrb	w8, [x9, #1813]
	cmp	w8, #1
	ldp	x28, x27, [sp, #16]
	ldr	x22, [sp, #88]
	ldr	x23, [sp, #8]
	ldr	x24, [sp, #32]
	b.ne	L1b1bd4
	adrp	x8, #4812800
	ldr	x8, [x8, #1840]
	cmp	x8, #3
	b.lt	L1b1bcc
	adrp	x8, #4812800
	strb	wzr, [x8, #1824]
L1b1bcc:
	cmp	x21, #0
	b.le	L1b1be0
L1b1bd4:
	mov	x0, x24
	bl	imp_objc_release
	b	L1b170c
L1b1be0:
	strb	wzr, [x9, #1813]
	adrp	x8, #4812800
	ldr	x0, [x8, #1800]
	adrp	x8, #2564096
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	adrp	x8, #4812800
	ldrb	w8, [x8, #1824]
	cmp	w8, #1
	b.ne	L1b18b8
	adrp	x8, #4812800
	ldr	x8, [x8, #1840]
	cmp	x8, #2
	b.ne	L1b18b8
	adrp	x8, #4812800
	ldr	d0, [x8, #1832]
	fsub	d0, d8, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.pl	L1b18b8
	adrp	x8, #4812800
	ldr	d0, [x8, #1816]
	fcmp	d0, #0.0
	b.le	L1b1c70
	fsub	d0, d8, d0
	nop
	ldr	d1, #715280
	fcmp	d0, d1
	b.pl	L1b1c70
	str	xzr, [x8, #1816]
	adrp	x0, #2207744
	ldr	x0, [x0, #808]
	adrp	x1, #2293760
	add	x1, x1, #992
	bl	imp_dispatch_async
	b	L1b1bd4
L1b1c70:
	str	d8, [x8, #1816]
	b	L1b1bd4
L1b1c78:
	adrp	x0, #4812800
	add	x0, x0, #1848
	adrp	x1, #2293760
	add	x1, x1, #1024
	bl	imp_dispatch_once
	b	L1b1698
L1b1c90:
	bl	imp___stack_chk_fail
	b	L1b1ca4
	b	L1b1cac
	b	L1b1ca4
	str	x22, [sp, #88]
L1b1ca4:
	stp	x28, x27, [sp, #16]
	b	L1b1cac
L1b1cac:
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldp	x28, x27, [sp, #16]
	ldr	x22, [sp, #88]
	b	L1b1724

// @function 1b1cc0   
sub_1b1cc0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1b1d18   
sub_1b1d18:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2568192
	ldr	x1, [x8, #848]  // sel setNeedsLayout
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1b1d4c   
sub_1b1d4c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2584576
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2564096
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #2564096
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	bl	sub_1af098
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b1dac   
sub_1b1dac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2584576
	ldr	x0, [x8, #2616]
	adrp	x8, #2560000
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2207744
	ldr	x8, [x8, #616]
	ldr	x2, [x8]
	adrp	x8, #2560000
	ldr	x20, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2293760
	add	x5, x5, #1056
	mov	x1, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x8, #2207744
	ldr	x8, [x8, #576]
	ldr	x2, [x8]
	adrp	x5, #2293760
	add	x5, x5, #1088
	mov	x0, x19
	mov	x1, x20
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1b1e4c   
sub_1b1e4c:
	adrp	x8, #4812800
	mov	w9, #1
	strb	w9, [x8, #1812]
	ret

// @function 1b1e5c   
sub_1b1e5c:
	adrp	x8, #4812800
	strb	wzr, [x8, #1812]
	ret

// @function 1b1f70   
sub_1b1f70:
	ldr	x0, [x0, #32]
	mov	x1, #0
	b	sub_1b1f7c

// @function 1b1f7c   
sub_1b1f7c:
	sub	sp, sp, #304
	stp	d9, d8, [sp, #192]
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #2207744
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x19, #2584576
	ldr	x0, [x19, #3416]
	adrp	x8, #2580480
	ldr	x1, [x8, #2072]  // sel photoURLsForAweme:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2207744
	ldr	x8, [x8, #768]
	str	x8, [sp, #104]
	nop
	ldr	d8, #714312
	str	d8, [sp, #112]
	adr	x8, #6792
	nop
	adrp	x9, #2203648
	add	x9, x9, #2368
	stp	x8, x9, [sp, #120]
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #136]
	ldr	x0, [x19, #3416]
	adrp	x8, #2560000
	ldr	x1, [x8, #984]  // sel topViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1b207c
	str	x23, [sp, #32]
	adrp	x8, #2555904
	ldr	x24, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	stp	x20, x28, [sp, #16]
	cbz	x0, L1b2084
	adrp	x0, #2359296  // str "\u0424\u043e\u0442\u043e"
	add	x0, x0, #1792
	bl	sub_38ac0
	mov	x25, x0
	mov	w23, #0
	mov	w22, #1
	b	L1b209c
L1b207c:
	add	x25, sp, #104
	b	L1b22f0
L1b2084:
	adrp	x0, #2330624  // str "\u0412\u0438\u0434\u0435\u043e"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x25, x0
	mov	w22, #0
	mov	w23, #1
L1b209c:
	mov	x0, x25
	bl	imp_objc_retainAutoreleasedReturnValue
	stur	x0, [x29, #-128]
	adrp	x0, #2359296  // str "\u0410\u0443\u0434\u0438\u043e"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-120]
	adrp	x8, #2580480
	ldr	x0, [x8, #2592]
	adrp	x8, #2555904
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2560000
	ldr	x27, [x8, #680]  // sel mutableCopy
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cbz	w23, L1b2120
	mov	x0, x25
	bl	imp_objc_release
L1b2120:
	ldr	x28, [sp, #24]
	cbz	w22, L1b2130
	mov	x0, x25
	bl	imp_objc_release
L1b2130:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2342912  // str "photo.on.rectangle"
	add	x8, x8, #1184
	adrp	x9, #2330624  // str "film"
	add	x9, x9, #3424
	cmp	x0, #0
	csel	x8, x9, x8, eq
	adrp	x9, #2301952  // str "music.note"
	add	x9, x9, #576
	stp	x8, x9, [sp, #144]
	adrp	x8, #2580480
	ldr	x0, [x8, #2592]
	add	x2, sp, #144
	mov	x1, x26
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #32]
	cbz	x28, L1b21ec
	adrp	x0, #2326528  // str "\u041a\u0430\u043a \u0432 TikTok"
	add	x0, x0, #608
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2555904
	ldr	x25, [x8, #3936]  // sel addObject:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x2, #2318336  // str "arrow.down.circle"
	add	x2, x2, #1792
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
L1b21ec:
	adrp	x8, #2580480
	ldr	x20, [x8, #2728]
	adrp	x0, #2416640  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x0, #2416640  // str "\u0431\u0435\u0437 \u0432\u043e\u0434\u044f\u043d\u043e\u0433\u043e \u0437\u043d\u0430\u043a\u0430 TikTok"
	add	x0, x0, #3968
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2203648
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	str	d8, [sp, #48]
	adr	x8, #7456
	nop
	adrp	x9, #2289664
	add	x9, x9, #1200
	stp	x8, x9, [sp, #56]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #72]
	add	x0, sp, #104
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #80]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #88]
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #96]
	adrp	x8, #2560000
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	add	x8, sp, #40
	str	x8, [sp]
	mov	x0, x20
	ldr	x20, [sp, #16]
	mov	x2, x20
	mov	x3, x26
	mov	x4, x27
	mov	x5, x19
	mov	x6, x24
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1b22f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2203648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b235c
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	ldp	d9, d8, [sp, #192]
	add	sp, sp, #304
	ret
L1b235c:
	bl	imp___stack_chk_fail

// @function 1b23f4   
sub_1b23f4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	sub_3df60
	tbz	w0, #0, L1b2424
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L1b2424:
	adrp	x0, #2043904
	add	x0, x0, #1171
	bl	imp_objc_getClass
	adrp	x8, #2576384
	ldr	x19, [x8, #1928]  // sel shareWithCompletion:
	adr	x2, #1104
	nop
	adrp	x3, #4808704
	add	x3, x3, #1856
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1195
	bl	imp_objc_getClass
	adr	x2, #1192
	nop
	adrp	x3, #4808704
	add	x3, x3, #1864
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1229
	bl	imp_objc_getClass
	adr	x2, #1280
	nop
	adrp	x3, #4808704
	add	x3, x3, #1872
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1256
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #1936]  // sel applyActionRowItems:
	adr	x2, #1356
	nop
	adrp	x3, #4808704
	add	x3, x3, #1880
	bl	imp_MSHookMessageEx
	adrp	x8, #2560000
	ldr	x19, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #1848
	nop
	adrp	x3, #4808704
	add	x3, x3, #1888
	mov	x0, x20
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2560000
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #1876
	nop
	adrp	x3, #4808704
	add	x3, x3, #1896
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #1622016
	add	x0, x0, #3913
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #1944]  // sel isGeoBlock
	adr	x2, #1928
	nop
	adrp	x3, #4808704
	add	x3, x3, #1904
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #1952]  // sel isProhibited
	adr	x2, #2040
	nop
	adrp	x3, #4808704
	add	x3, x3, #1912
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #1960]  // sel isContentClassified
	adr	x2, #2148
	nop
	adrp	x3, #4808704
	add	x3, x3, #1920
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x21, [x8, #1968]  // sel preventDownloadType
	adr	x2, #2256
	nop
	adrp	x3, #4808704
	add	x3, x3, #1928
	mov	x0, x20
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #1976]  // sel disableDownload
	adr	x2, #2360
	nop
	adrp	x3, #4808704
	add	x3, x3, #1936
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x22, [x8, #1984]  // sel preventDownload
	adr	x2, #2468
	nop
	adrp	x3, #4808704
	add	x3, x3, #1944
	mov	x0, x20
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1285
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x23, [x8, #1992]  // sel allowDownload
	adr	x2, #2556
	nop
	adrp	x3, #4808704
	add	x3, x3, #1952
	mov	x1, x23
	bl	imp_MSHookMessageEx
	adr	x2, #2672
	nop
	adrp	x3, #4808704
	add	x3, x3, #1960
	mov	x0, x20
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x0, #2023424
	add	x0, x0, #3618
	bl	imp_objc_getClass
	adr	x2, #2772
	nop
	adrp	x3, #4808704
	add	x3, x3, #1968
	mov	x1, x22
	bl	imp_MSHookMessageEx
	adrp	x0, #2027520
	add	x0, x0, #2829
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2000]  // sel allowShare
	adr	x2, #2864
	nop
	adrp	x3, #4808704
	add	x3, x3, #1976
	bl	imp_MSHookMessageEx
	adr	x2, #2984
	nop
	adrp	x3, #4808704
	add	x3, x3, #1984
	mov	x0, x20
	mov	x1, x23
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1310
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2008]  // sel needClientWaterMark
	adr	x2, #3072
	nop
	adrp	x3, #4808704
	add	x3, x3, #1992
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #2016]  // sel isForbidDownload
	adr	x2, #3184
	nop
	adrp	x3, #4808704
	add	x3, x3, #2000
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1345
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2024]  // sel serverWaterMarkURL
	adr	x2, #3276
	nop
	adrp	x3, #4808704
	add	x3, x3, #2008
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #2032]  // sel downloadURL
	adr	x2, #3476
	nop
	adrp	x3, #4808704
	add	x3, x3, #2016
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1374
	bl	imp_objc_getClass
	adrp	x8, #2576384
	ldr	x1, [x8, #120]  // sel show
	adr	x2, #3660
	nop
	adrp	x3, #4808704
	add	x3, x3, #2024
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1402
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x1, [x8, #2040]  // sel trackerDownloadStartWithConfig:item:
	adr	x2, #3840
	nop
	adrp	x3, #4808704
	add	x3, x3, #2032
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #2048]  // sel trackerDownloadFinishSuccessWithConfig:item:status:
	adr	x2, #4012
	nop
	adrp	x3, #4808704
	add	x3, x3, #2040
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #2056]  // sel trackerDownloadFinishFailedWithConfig:item:status:errorDesc:error:
	adr	x2, #4140
	nop
	adrp	x3, #4808704
	add	x3, x3, #2048
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2576384
	ldr	x1, [x8, #2064]  // sel trackerDownloadCancelWithConfig:downloadPhotoCount:isDownloading:
	adr	x2, #4296
	nop
	adrp	x3, #4808704
	add	x3, x3, #2056
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1421
	bl	imp_objc_getClass
	adr	x2, #4420
	nop
	adrp	x3, #4808704
	add	x3, x3, #2064
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1481
	bl	imp_objc_getClass
	adr	x2, #4476
	nop
	adrp	x3, #4808704
	add	x3, x3, #2072
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1520
	bl	imp_objc_getClass
	adr	x2, #4532
	nop
	adrp	x3, #4808704
	add	x3, x3, #2080
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2043904
	add	x0, x0, #1565
	bl	imp_objc_getClass
	adrp	x8, #2560000
	ldr	x1, [x8, #1272]  // sel didMoveToWindow
	adr	x2, #4580
	nop
	adrp	x3, #4808704
	add	x3, x3, #2088
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_MSHookMessageEx

// @function 1b2888   
sub_1b2888:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	mov	x1, x19
	bl	sub_1b4074
	tbnz	w0, #0, L1b28d4
L1b28bc:
	adrp	x8, #4808704
	ldr	x8, [x8, #1856]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
L1b28d4:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1b28fc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b28bc
L1b28fc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b2904   
sub_1b2904:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	mov	x1, x19
	bl	sub_1b4074
	tbnz	w0, #0, L1b2950
L1b2938:
	adrp	x8, #4808704
	ldr	x8, [x8, #1864]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
L1b2950:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1b2978
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b2938
L1b2978:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b2980   
sub_1b2980:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	mov	x1, x19
	bl	sub_1b4074
	tbnz	w0, #0, L1b29cc
L1b29b4:
	adrp	x8, #4808704
	ldr	x8, [x8, #1872]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
L1b29cc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1b29f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b29b4
L1b29f4:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b29fc   
sub_1b29fc:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	cbz	w0, L1b2ba0
	adrp	x8, #2580480
	ldr	x0, [x8, #2592]
	adrp	x8, #2555904
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1b2ba0
	adrp	x8, #2555904
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.lo	L1b2ba8
	adrp	x8, #2576384
	ldr	x1, [x8, #2104]  // sel indexOfObjectPassingTest:
	adrp	x2, #2289664
	add	x2, x2, #1280
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x22, x0
	cbz	x0, L1b2ba8
	mov	x8, #9223372036854775807
	cmp	x22, x8
	b.eq	L1b2ba8
	adrp	x8, #2560000
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2560000
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x0, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #72]  // sel insertObject:atIndex:
	mov	x0, x23
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #4808704
	ldr	w9, [x8, #2112]
	add	w10, w9, #1
	str	w10, [x8, #2112]
	cmp	w9, #1
	b.gt	L1b2b88
	adrp	x8, #2580480
	ldr	x0, [x8, #2560]
	adrp	x8, #2555904
	ldr	x1, [x8, #2712]  // sel log:
	str	x22, [sp]
	adrp	x2, #2420736  // str "share panel: download moved to the front (was %lu)"
	add	x2, x2, #96
	mov	x21, x23
	bl	imp_objc_msgSend
L1b2b88:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x21, x23
	b	L1b2bac
L1b2ba0:
	mov	x0, x22
	bl	imp_objc_release
L1b2ba8:
	mov	x23, x21
L1b2bac:
	adrp	x8, #4808704
	ldr	x8, [x8, #1880]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x8
	mov	x0, x23
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release
	b	L1b2be8
	b	L1b2be8
L1b2be8:
	cmp	w1, #1
	b.ne	L1b2bfc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b2ba8
L1b2bfc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b2c04   
sub_1b2c04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4808704
	ldr	x8, [x8, #1888]
	blr	x8
	mov	x0, x19
	bl	sub_1b4cc8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b2c44   
sub_1b2c44:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4808704
	ldr	x8, [x8, #1896]
	blr	x8
	adrp	x8, #2600960
	ldr	x1, [x8, #3808]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1b2c8c
	mov	x0, x19
	bl	sub_1b4cc8
L1b2c8c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b2ca8   
sub_1b2ca8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b2d00
	mov	w19, #0
	b	L1b2d18
L1b2d00:
	adrp	x8, #4808704
	ldr	x8, [x8, #1904]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b2d18:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b2d34   
sub_1b2d34:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b2d8c
	mov	w19, #0
	b	L1b2da4
L1b2d8c:
	adrp	x8, #4808704
	ldr	x8, [x8, #1912]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b2da4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b2dc0   
sub_1b2dc0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b2e18
	mov	w19, #0
	b	L1b2e30
L1b2e18:
	adrp	x8, #4808704
	ldr	x8, [x8, #1920]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b2e30:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b2e4c   
sub_1b2e4c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b2ea4
	mov	x19, #0
	b	L1b2ebc
L1b2ea4:
	adrp	x8, #4808704
	ldr	x8, [x8, #1928]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b2ebc:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b2ed8   
sub_1b2ed8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b2f30
	mov	w19, #0
	b	L1b2f48
L1b2f30:
	adrp	x8, #4808704
	ldr	x8, [x8, #1936]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b2f48:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b2f64   
sub_1b2f64:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2580480
	ldr	x0, [x8, #2568]
	adrp	x8, #2555904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b2fbc
	mov	w19, #0
	b	L1b2fd4
L1b2fbc:
	adrp	x8, #4808704
	ldr	x8, [x8, #1944]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b2fd4:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b2ff0   
sub_1b2ff0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b3048
	mov	w19, #1
	b	L1b3060
L1b3048:
	adrp	x8, #4804608
	ldr	x8, [x8, #1952]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b3060:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b307c   
sub_1b307c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b30d4
	mov	x19, #0
	b	L1b30ec
L1b30d4:
	adrp	x8, #4804608
	ldr	x8, [x8, #1960]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b30ec:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b3108   
sub_1b3108:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b3160
	mov	w19, #0
	b	L1b3178
L1b3160:
	adrp	x8, #4804608
	ldr	x8, [x8, #1968]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b3178:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b3194   
sub_1b3194:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b31ec
	mov	w19, #1
	b	L1b3204
L1b31ec:
	adrp	x8, #4804608
	ldr	x8, [x8, #1976]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b3204:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b3220   
sub_1b3220:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b3278
	mov	w19, #1
	b	L1b3290
L1b3278:
	adrp	x8, #4804608
	ldr	x8, [x8, #1984]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b3290:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b32ac   
sub_1b32ac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b3304
	mov	w19, #0
	b	L1b331c
L1b3304:
	adrp	x8, #4804608
	ldr	x8, [x8, #1992]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b331c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b3338   
sub_1b3338:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b3390
	mov	w19, #0
	b	L1b33a8
L1b3390:
	adrp	x8, #4804608
	ldr	x8, [x8, #2000]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x19, x0
L1b33a8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b33c4   
sub_1b33c4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2008]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	cbz	w0, L1b345c
	mov	x0, x20
	bl	sub_1b6aac
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1b3464
	mov	x0, x20
	bl	sub_1b6b18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, L1b3470
	b	L1b3464
L1b345c:
	mov	x0, x21
	bl	imp_objc_release
L1b3464:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
L1b3470:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L1b34a0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b3464
L1b34a0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b34a8   
sub_1b34a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2016]
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	cbz	w0, L1b3540
	mov	x0, x20
	bl	sub_1b6aac
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1b3548
	mov	x0, x20
	bl	sub_1b6b18
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, L1b3554
	b	L1b3548
L1b3540:
	mov	x0, x21
	bl	imp_objc_release
L1b3548:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
L1b3554:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L1b3584
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b3548
L1b3584:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b358c   
sub_1b358c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2555904
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2416640  // str "config"
	add	x2, x2, #800
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L1b35c8:
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	cbz	w0, L1b361c
	mov	x0, x21
	bl	sub_1b6aac
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w23, #0, L1b3624
	b	L1b3638
L1b361c:
	mov	x0, x22
	bl	imp_objc_release
L1b3624:
	adrp	x8, #4804608
	ldr	x8, [x8, #2024]
	mov	x0, x20
	mov	x1, x19
	blr	x8
L1b3638:
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1b3668
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #0
	b	L1b35c8
L1b3668:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b3670   
sub_1b3670:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2032]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
	adrp	x8, #2576384
	ldr	x0, [x8, #2568]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2293760  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	cbz	w0, L1b371c
	mov	x0, x19
	bl	sub_1b6aac
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L1b3724
	adrp	x0, #2199552
	ldr	x0, [x0, #808]
	adrp	x1, #2285568
	add	x1, x1, #1312
	bl	imp_dispatch_async
	b	L1b3724
L1b371c:
	mov	x0, x20
	bl	imp_objc_release
L1b3724:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1b3738   
sub_1b3738:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	adrp	x8, #4804608
	ldr	x24, [x8, #2040]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	x3, x20
	mov	x4, x19
	blr	x24
	mov	x0, x23
	bl	sub_1b6aac
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w19, L1b37c4
	adrp	x0, #2199552
	ldr	x0, [x0, #808]
	adrp	x1, #2285568
	add	x1, x1, #1392
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_dispatch_async
L1b37c4:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1b37d8   
sub_1b37d8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x6
	mov	x20, x5
	mov	x21, x4
	mov	x22, x3
	mov	x23, x1
	mov	x24, x0
	adrp	x8, #4804608
	ldr	x26, [x8, #2048]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x25, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	mov	x3, x22
	mov	x4, x21
	mov	x5, x20
	mov	x6, x19
	blr	x26
	mov	x0, x25
	bl	sub_1b6aac
	mov	x19, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w19, L1b387c
	adrp	x0, #2199552
	ldr	x0, [x0, #808]
	adrp	x1, #2285568
	add	x1, x1, #1424
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_dispatch_async
L1b387c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 1b3894   
sub_1b3894:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	adrp	x8, #4804608
	ldr	x24, [x8, #2056]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	x3, x20
	mov	x4, x19
	blr	x24
	mov	x0, x23
	bl	sub_1b6aac
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w19, L1b3920
	adrp	x0, #2199552
	ldr	x0, [x0, #808]
	adrp	x1, #2285568
	add	x1, x1, #1456
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_dispatch_async
L1b3920:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 1b3934   
sub_1b3934:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2064]
	blr	x8
	adrp	x8, #2551808
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_1b6f14
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b3990   
sub_1b3990:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2072]
	blr	x8
	adrp	x8, #2551808
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_1b6f14
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b39ec   
sub_1b39ec:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2080]
	blr	x8
	adrp	x8, #2551808
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	sub_1b6f14
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b3a48   
sub_1b3a48:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4804608
	ldr	x8, [x8, #2088]
	blr	x8
	mov	x0, x19
	bl	sub_1b6f14
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1b3a88   
sub_1b3a88:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #288]
	stp	x26, x25, [sp, #304]
	stp	x24, x23, [sp, #320]
	stp	x22, x21, [sp, #336]
	stp	x20, x19, [sp, #352]
	stp	x29, x30, [sp, #368]
	add	x29, sp, #368
	mov	x22, x0
	adrp	x8, #2199552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x19, #2576384
	ldr	x0, [x19, #3416]
	adrp	x8, #2555904
	ldr	x1, [x8, #984]  // sel topViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, #32]
	adrp	x8, #2551808
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x20, #0
	ccmp	x0, #1, #0, ne
	b.hi	L1b3b2c
	ldr	x0, [x19, #3416]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x22, #32]
	adrp	x8, #2572288
	ldr	x1, [x8, #2080]  // sel downloadPhotos:
	bl	imp_objc_msgSend
	b	L1b3d50
L1b3b2c:
	str	x21, [sp, #16]
	str	x20, [sp, #32]
	adrp	x8, #2576384
	ldr	x0, [x8, #2784]
	adrp	x8, #2551808
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	str	x22, [sp, #24]
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2551808
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b3c34
	mov	x25, x0
	ldr	x8, [sp, #96]
	ldr	x19, [x8]
	adrp	x22, #2293760  // str ""
	add	x22, x22, #2368
L1b3ba4:
	mov	x20, #0
	adrp	x8, #2555904
	ldr	x26, [x8, #1448]  // sel lastObject
	adrp	x8, #2551808
	ldr	x27, [x8, #3936]  // sel addObject:
L1b3bb8:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1b3bd0
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1b3bd0:
	ldr	x8, [sp, #88]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cmp	x0, #0
	csel	x2, x22, x0, eq
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	L1b3bb8
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1b3ba4
L1b3c34:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2576384
	ldr	x24, [x8, #2728]
	adrp	x0, #2412544  // str "\u041a\u0430\u043a\u0438\u0435 \u0444\u043e\u0442\u043e \u0441\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3872
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2576384
	ldr	x26, [x8, #2632]
	adrp	x0, #2412544  // str "\u0432 \u043f\u043e\u0441\u0442\u0435 %lu \u0444\u043e\u0442\u043e \u00b7 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043d\u0443\u0436\u043d\u044b\u0435"
	add	x0, x0, #3904
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldp	x1, x19, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_msgSend
	adrp	x8, #2555904
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	mov	x0, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #2412544  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2199552
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #706924
	adr	x8, #196
	nop
	str	d0, [sp, #48]
	adrp	x9, #2285568
	add	x9, x9, #1152
	stp	x8, x9, [sp, #56]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #2572288
	ldr	x1, [x8, #2096]  // sel showPhotoPickerFrom:title:subtitle:thumbURLs:doneTitle:onDone:
	add	x7, sp, #40
	mov	x0, x24
	ldr	x20, [sp, #32]
	mov	x2, x20
	mov	x3, x23
	mov	x4, x22
	mov	x5, x21
	mov	x6, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L1b3d50:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2199552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b3d98
	ldp	x29, x30, [sp, #368]
	ldp	x20, x19, [sp, #352]
	ldp	x22, x21, [sp, #336]
	ldp	x24, x23, [sp, #320]
	ldp	x26, x25, [sp, #304]
	ldp	x28, x27, [sp, #288]
	add	sp, sp, #384
	ret
L1b3d98:
	bl	imp___stack_chk_fail

// @function 1b3d9c   
sub_1b3d9c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	mov	x19, x0
	adrp	x8, #2576384
	ldr	x21, [x8, #2784]
	adrp	x8, #2551808
	ldr	x22, [x8, #3920]  // sel array
	mov	x0, x1
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2199552
	ldr	x8, [x8, #760]
	str	x8, [sp]
	nop
	ldr	d0, #706800
	adr	x8, #200
	nop
	str	d0, [sp, #8]
	adrp	x9, #2285568
	add	x9, x9, #1120
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #40]
	adrp	x8, #2572288
	ldr	x1, [x8, #2088]  // sel enumerateIndexesUsingBlock:
	mov	x2, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2551808
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1b3ea0
	adrp	x8, #2576384
	ldr	x0, [x8, #3416]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2572288
	ldr	x1, [x8, #2080]  // sel downloadPhotos:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1b3ea0:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_release

// @function 1b3ecc   
sub_1b3ecc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2551808
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x19
	b.ls	L1b3f44
	ldp	x0, x21, [x20, #32]
	adrp	x8, #2551808
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1b3f44:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1b3f54   
sub_1b3f54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	cmp	x1, #2
	b.eq	L1b3f94
	cmp	x1, #1
	b.eq	L1b3fb8
	cbnz	x1, L1b3fac
	ldr	x0, [x19, #32]
	adrp	x8, #2551808
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L1b3fe8
	ldr	x0, [x19, #40]
	b	L1b3f9c
L1b3f94:
	ldr	x0, [x19, #56]
	cbz	x0, L1b3fac
L1b3f9c:
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x1
L1b3fac:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1b3fb8:
	adrp	x8, #2576384
	ldr	x0, [x8, #3416]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #48]
	adrp	x8, #2564096
	ldr	x1, [x8, #576]  // sel downloadAudioFromAweme:
	b	L1b4014
L1b3fe8:
	adrp	x8, #2576384
	ldr	x0, [x8, #3416]
	adrp	x8, #2551808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #48]
	adrp	x8, #2560000
	ldr	x1, [x8, #568]  // sel downloadVideoFromAweme:
L1b4014:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1b4028   
sub_1b4028:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #7
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function 1b4074   
sub_1b4074:
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]
	stp	x28, x27, [sp, #144]
	stp	x26, x25, [sp, #160]
	stp	x24, x23, [sp, #176]
	stp	x22, x21, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x22, #2592768
	ldr	x1, [x22, #3800]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1b40f0
	ldr	x1, [x22, #3800]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	w22, #0
	b	L1b4364
L1b40f0:
	adrp	x8, #2572288
	ldr	x0, [x8, #2568]
	adrp	x8, #2547712
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2289664  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1b4364
	mov	x0, x19
	bl	sub_1b43e8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2572288
	ldr	x22, [x8, #2560]
	adrp	x8, #2547712
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x21, L1b42d8
	adrp	x8, #2572288
	ldr	x0, [x8, #3416]
	adrp	x8, #2568192
	ldr	x1, [x8, #2072]  // sel photoURLsForAweme:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2547712
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x0, [sp]
	adrp	x2, #2408448  // str "download: %@ \u2192 our sheet (%lu photos)"
	add	x2, x2, #4032
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	sub	x0, x29, #104
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2547712
	ldr	x1, [x8, #3992]  // sel copy
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x25, #2195456
	ldr	x25, [x25, #768]
	str	x25, [sp, #72]
	nop
	ldr	d8, #705600
	str	d8, [sp, #80]
	adr	x8, #788
	nop
	adrp	x9, #2199552
	add	x9, x9, #1152
	stp	x8, x9, [sp, #88]
	add	x8, sp, #72
	add	x22, x8, #40
	sub	x1, x29, #104
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #104]
	adrp	x1, #2408448  // str "shareView"
	add	x1, x1, #4064
	mov	x0, x19
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
L1b425c:
	adrp	x0, #2035712
	add	x0, x0, #1717
	bl	imp_sel_registerName
	mov	x26, x0
	str	x25, [sp, #24]
	str	d8, [sp, #32]
	adr	x8, #1788
	nop
	adrp	x9, #2269184
	add	x9, x9, #272
	stp	x8, x9, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x27, x0
	str	x0, [sp, #56]
	add	x0, sp, #72
	bl	imp_objc_retain
	mov	x25, x0
	str	x0, [sp, #64]
	adrp	x8, #2547712
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L1b4304
	add	x3, sp, #24
	mov	x0, x24
	mov	x1, x26
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1b4310
L1b42d8:
	adrp	x8, #2547712
	ldr	x1, [x8, #2712]  // sel log:
	str	x23, [sp]
	adrp	x2, #2408448  // str "download: no aweme in %@ context, TikTok handles it"
	add	x2, x2, #4000
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	w22, #0
	b	L1b435c
L1b4304:
	mov	x0, x27
	mov	x1, x25
	bl	sub_1b1f7c
L1b4310:
	add	x0, sp, #24
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x23
	bl	imp_objc_release
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
	mov	w22, #1
L1b435c:
	mov	x0, x21
	bl	imp_objc_release
L1b4364:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #240
	ret
	b	L1b43c8
	mov	x24, x0
	cmp	w1, #1
	b.ne	L1b43cc
	mov	x0, x24
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x24, #0
	b	L1b425c
	mov	x24, x0
	b	L1b43d4
L1b43c8:
	mov	x24, x0
L1b43cc:
	mov	x0, x22
	bl	imp_objc_destroyWeak
L1b43d4:
	sub	x0, x29, #104
	bl	imp_objc_destroyWeak
	mov	x0, x24
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b43e8   
sub_1b43e8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #1613824
	add	x0, x0, #3913
	bl	imp_objc_getClass
	cbz	x0, L1b44cc
	mov	x20, x0
	adrp	x1, #2412544  // str "context"
	add	x1, x1, #0
	mov	x0, x19
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #2412544  // str "target"
	add	x1, x1, #32
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2547712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b44d0
	mov	x0, x21
	bl	imp_objc_release
L1b4470:
	adrp	x1, #2412544  // str "downloadOptions"
	add	x1, x1, #64
	mov	x0, x19
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x1, #2306048  // str "awemeModel"
	add	x1, x1, #2944
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2547712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b44d0
	mov	x0, x21
	bl	imp_objc_release
L1b44cc:
	mov	x21, #0
L1b44d0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L1b4514
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b44cc
	cmp	w1, #1
	b.ne	L1b4514
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b4470
L1b4514:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b451c   
sub_1b451c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1b459c
	adrp	x8, #2592768
	ldr	x21, [x8, #3800]
	adrp	x8, #2572288
	ldr	x0, [x8, #2576]
	adrp	x8, #2547712
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2568192
	ldr	x1, [x8, #1928]  // sel shareWithCompletion:
	ldr	x2, [x20, #32]
	mov	x0, x19
	bl	imp_objc_msgSend
L1b459c:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1b45b0   
sub_1b45b0:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #2195456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L1b4820
	adrp	x8, #2547712
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1b4820
	adrp	x8, #2572288
	ldr	x0, [x8, #2584]
	adrp	x8, #2547712
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1b4658
	adrp	x8, #2547712
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1b48bc
L1b4658:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, L1b4688
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	L1b4694
L1b4688:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
L1b4694:
	mov	x23, x0
	cbz	x0, L1b46fc
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1b4820
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	sub	x1, x29, #128
	mov	x0, x23
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #128
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L1b46d8:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L1b482c
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L1b4828
	add	x8, x8, #1
	b	L1b46d8
L1b46fc:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L1b4820
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2547712
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2293760  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #2572288
	ldr	x0, [x8, #2592]
	adrp	x8, #2547712
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2547712
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b4818
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #2551808
L1b479c:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1b47ac:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1b47c4
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1b47c4:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, L1b4844
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L1b47ac
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2551808
	cbnz	x0, L1b479c
L1b4818:
	mov	x0, x22
	bl	imp_objc_release
L1b4820:
	mov	x21, #0
	b	L1b48c4
L1b4828:
	cbz	x12, L1b4834
L1b482c:
	cmp	w11, #35
	b.ne	L1b4878
L1b4834:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L1b48b8
L1b4844:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L1b4910
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L1b4910
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L1b4914
L1b4878:
	sxtb	w8, w11
	sub	w8, w8, #66
	cmp	w8, #49
	mov	w9, #1
	lsl	x8, x9, x8
	mov	x9, #562958543486978
	movk	x9, #33923
	movk	x9, #33942, lsl #32
	and	x8, x8, x9
	ccmp	x8, #0, #4, ls
	b.eq	L1b4820
	adrp	x8, #2551808
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L1b48b8:
	mov	x29, x29
L1b48bc:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L1b48c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2195456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b4920
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L1b4910:
	mov	x21, #0
L1b4914:
	mov	x0, x22
	bl	imp_objc_release
	b	L1b48c4
L1b4920:
	bl	imp___stack_chk_fail
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
	b	L1b494c
L1b494c:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L1b4968
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b4820
L1b4968:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b4970   
sub_1b4970:
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	b	sub_1b1f7c

// @function 1b497c   
sub_1b497c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #448
	mov	x0, x1
	adrp	x8, #2195456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2572288
	ldr	x20, [x8, #2784]
	adrp	x8, #2547712
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2412544  // str "channel"
	add	x8, x8, #128
	adrp	x9, #2412544  // str "shareChannel"
	add	x9, x9, #160
	stp	x8, x9, [x29, #-256]
	adrp	x8, #2371584  // str "item"
	add	x8, x8, #3616
	adrp	x9, #2306048  // str "model"
	add	x9, x9, #2880
	stp	x8, x9, [x29, #-240]
	adrp	x8, #2572288
	ldr	x0, [x8, #2592]
	adrp	x8, #2547712
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	sub	x3, x29, #224
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b4b58
	ldr	x8, [sp, #96]
	ldr	x27, [x8]
L1b4a90:
	mov	x28, #0
	adrp	x8, #2547712
	ldr	x24, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1b4aa4:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1b4abc
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1b4abc:
	ldr	x8, [sp, #88]
	ldr	x1, [x8, x28, lsl #3]
	mov	x0, x19
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, L1b4b10
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L1b4b10:
	mov	x0, x25
	bl	imp_objc_release
L1b4b18:
	add	x28, x28, #1
	cmp	x20, x28
	b.ne	L1b4aa4
	b	L1b4b3c
	cmp	w1, #1
	b.ne	L1b4cc0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b4b18
L1b4b3c:
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x23
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b4a90
L1b4b58:
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #16
	add	x3, sp, #144
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b4c5c
	ldr	x8, [sp, #32]
	ldr	x20, [x8]
	adrp	x8, #2551808
	adrp	x22, #2412544  // str "Download"
	add	x22, x22, #192
	adrp	x23, #2412544  // str "SaveVideo"
	add	x23, x23, #224
	adrp	x24, #2412544  // str "SaveLocal"
	add	x24, x24, #256
L1b4bb4:
	mov	x28, #0
	ldr	x25, [x8, #616]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L1b4bc4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1b4bdc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1b4bdc:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x28, lsl #3]
	mov	x0, x26
	mov	x1, x25
	mov	x2, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b4c54
	mov	x0, x26
	mov	x1, x25
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b4c54
	mov	x0, x26
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b4c54
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L1b4bc4
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w25, #0
	adrp	x8, #2551808
	cbnz	x0, L1b4bb4
	b	L1b4c60
L1b4c54:
	mov	w25, #1
	b	L1b4c60
L1b4c5c:
	mov	w25, #0
L1b4c60:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2195456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b4cbc
	mov	x0, x25
	add	sp, sp, #448
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1b4cbc:
	bl	imp___stack_chk_fail
L1b4cc0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b4cc8   
sub_1b4cc8:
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
	sub	sp, sp, #1520
	adrp	x8, #2195456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2572288
	ldr	x0, [x8, #2568]
	adrp	x8, #2547712
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2289664  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b4f94
	adrp	x8, #2547712
	ldr	x20, [x8, #3176]  // sel view
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	x22, L1b5928
	str	x25, [sp, #72]
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2035712
	add	x0, x0, #1958
	bl	imp_objc_getClass
	mov	x22, x0
	adrp	x20, #2572288
	ldr	x0, [x20, #2784]
	adrp	x8, #2547712
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	ldr	x0, [x20, #2784]
	adrp	x8, #2551808
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x19, [sp, #64]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w20, #0
	adrp	x8, #2547712
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #88]
	adrp	x8, #2547712
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #104]
L1b4e2c:
	mov	x0, x19
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cbz	x0, L1b4f9c
	str	w20, [sp, #96]
	adrp	x8, #2572288
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	str	q0, [sp, #1376]
	str	q0, [sp, #1392]
	str	q0, [sp, #1408]
	str	q0, [sp, #1424]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #1376
	add	x3, sp, #960
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b4f6c
	mov	x27, x0
	ldr	x8, [sp, #1392]
	ldr	x20, [x8]
L1b4ea0:
	mov	x19, #0
	adrp	x8, #2547712
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #120]
	adrp	x8, #2551808
	ldr	x23, [x8, #1304]  // sel subviews
	nop
	ldr	x24, [x8, #1504]
L1b4ec8:
	ldr	x8, [sp, #1392]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1b4ee0
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1b4ee0:
	ldr	x8, [sp, #1384]
	ldr	x21, [x8, x19, lsl #3]
	cbz	x22, L1b4f10
	mov	x0, x21
	mov	x1, x28
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L1b4f10
	ldp	x0, x1, [sp, #112]
	mov	x2, x21
	bl	imp_objc_msgSend
	b	L1b4f40
L1b4f10:
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1b4f40:
	add	x19, x19, #1
	cmp	x19, x27
	b.lo	L1b4ec8
	add	x2, sp, #1376
	add	x3, sp, #960
	mov	x0, x26
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x27, x0
	cbnz	x0, L1b4ea0
L1b4f6c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	w20, [sp, #96]
	add	w20, w20, #1
	mov	x19, x25
	cmp	w20, #12
	b.ne	L1b4e2c
	b	L1b4fa0
L1b4f94:
	mov	x0, x19
	b	L1b5924
L1b4f9c:
	mov	x25, x19
L1b4fa0:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #64]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_retain
	movi	v0.16b, #0
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #544]
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #512
	add	x3, sp, #960
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b5558
	adrp	x9, #2547712
	ldr	x8, [sp, #528]
	adrp	x19, #2412544  // str "items"
	add	x19, x19, #352
	adrp	x20, #2568192
	ldr	x21, [x8]
	adrp	x22, #2408448  // str "delegate"
	add	x22, x22, #384
	str	x24, [sp, #64]
	str	x21, [sp, #40]
L1b5018:
	mov	x23, #0
	ldr	x28, [x9, #2928]
	adrp	x8, #2543616
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #2547712
	ldr	x8, [x8, #1304]  // sel subviews
	str	x8, [sp, #80]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #48]
L1b5040:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1b5058
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1b5058:
	ldr	x8, [sp, #520]
	ldr	x25, [x8, x23, lsl #3]
	mov	x0, x25
	mov	x1, x19
	str	x23, [sp, #56]
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
L1b507c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	ldr	x0, [x20, #2592]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	str	x19, [sp, #120]
	csel	x0, x19, x8, ne
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #448
	add	x3, sp, #1376
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b5374
	ldr	x8, [sp, #464]
	ldr	x19, [x8]
	stp	x19, x25, [sp, #8]
L1b50e8:
	mov	x21, #0
	adrp	x8, #2547712
	ldr	x23, [x8, #616]  // sel containsString:
	adrp	x8, #2543616
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	str	x8, [sp, #96]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x23, [sp, #24]
L1b510c:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1b5124
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1b5124:
	ldr	x8, [sp, #456]
	ldr	x25, [x8, x21, lsl #3]
	mov	x0, x25
	mov	x1, x22
	str	x21, [sp, #88]
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1b5180
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L1b5188
	cmp	w1, #1
	b.ne	L1b68dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, #0
L1b5180:
	adrp	x19, #2285568  // str ""
	add	x19, x19, #2368
L1b5188:
	mov	x0, x19
	mov	x1, x23
	adrp	x2, #2408448  // str "Download"
	add	x2, x2, #192
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b58a4
	mov	x0, x19
	mov	x1, x23
	adrp	x2, #2408448  // str "SaveVideo"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b58a4
	mov	x0, x19
	mov	x1, x23
	adrp	x2, #2408448  // str "SaveAlbum"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b58a4
	mov	x0, x19
	mov	x1, x23
	adrp	x2, #2408448  // str "SaveLocal"
	add	x2, x2, #256
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b58a4
	str	x19, [sp, #112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	adrp	x8, #2310144  // str "title"
	add	x8, x8, #4000
	str	x8, [sp, #1224]
	adrp	x8, #2297856  // str "name"
	add	x8, x8, #1792
	str	x8, [sp, #1232]
	adrp	x8, #2289664  // str "text"
	add	x8, x8, #1984
	str	x8, [sp, #1240]
	ldr	x0, [x20, #2592]
	add	x2, sp, #1224
	ldr	x1, [sp, #96]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x2, sp, #384
	add	x3, sp, #1248
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b5318
	ldr	x8, [sp, #400]
	ldr	x21, [x8]
L1b525c:
	mov	x22, #0
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L1b5268:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1b5280
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1b5280:
	ldr	x8, [sp, #392]
	ldr	x1, [x8, x22, lsl #3]
	mov	x0, x25
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
L1b529c:
	adrp	x8, #2568192
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1b52cc
	mov	x0, x19
	bl	sub_1b68e4
	tbnz	w0, #0, L1b5890
L1b52cc:
	mov	x0, x19
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	L1b5268
	b	L1b52fc
	cmp	w1, #1
	b.ne	L1b68dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x19, #0
	b	L1b529c
L1b52fc:
	add	x2, sp, #384
	add	x3, sp, #1248
	mov	x0, x20
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b525c
L1b5318:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x21, [sp, #88]
	add	x21, x21, #1
	ldp	x25, x8, [sp, #16]
	cmp	x21, x8
	adrp	x20, #2568192
	adrp	x22, #2408448  // str "delegate"
	add	x22, x22, #384
	ldr	x19, [sp, #8]
	ldr	x23, [sp, #32]
	b.ne	L1b510c
	add	x2, sp, #448
	add	x3, sp, #1376
	mov	x0, x24
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b50e8
L1b5374:
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	mov	x0, x25
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #320
	add	x3, sp, #1088
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b54d8
	ldr	x8, [sp, #336]
	ldr	x25, [x8]
L1b53c0:
	mov	x22, #0
	adrp	x8, #2543616
	ldr	x19, [x8, #3600]  // sel text
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L1b53d4:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1b53ec
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1b53ec:
	ldr	x8, [sp, #328]
	ldr	x20, [x8, x22, lsl #3]
	mov	x0, x20
	adrp	x1, #2371584  // str "titleLabel"
	add	x1, x1, #416
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
L1b5410:
	adrp	x8, #2568192
	ldr	x0, [x8, #2656]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1b548c
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1b68e4
	tbz	w0, #0, L1b5484
	adrp	x0, #2031616
	add	x0, x0, #2000
	bl	imp_objc_getClass
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w20, #0, L1b548c
	b	L1b58ac
L1b5484:
	mov	x0, x23
	bl	imp_objc_release
L1b548c:
	mov	x0, x26
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	L1b53d4
	b	L1b54bc
	cmp	w1, #1
	b.ne	L1b68dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, #0
	b	L1b5410
L1b54bc:
	add	x2, sp, #320
	add	x3, sp, #1088
	mov	x0, x24
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b53c0
L1b54d8:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldp	x8, x23, [sp, #48]
	add	x23, x23, #1
	cmp	x23, x8
	ldr	x24, [sp, #64]
	adrp	x19, #2408448  // str "items"
	add	x19, x19, #352
	adrp	x20, #2568192
	ldr	x21, [sp, #40]
	adrp	x22, #2408448  // str "delegate"
	add	x22, x22, #384
	b.ne	L1b5040
	b	L1b5538
	cmp	w1, #1
	b.ne	L1b68dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x19, #0
	adrp	x22, #2408448  // str "delegate"
	add	x22, x22, #384
	b	L1b507c
L1b5538:
	add	x2, sp, #512
	add	x3, sp, #960
	mov	x0, x24
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2543616
	cbnz	x0, L1b5018
L1b5558:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x20, x0
	add	x2, sp, #256
	add	x3, sp, #832
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b5978
	mov	x19, x0
	str	x24, [sp, #64]
	mov	x22, #0
	ldr	x8, [sp, #272]
	ldr	x27, [x8]
L1b55ac:
	mov	x28, #0
	adrp	x8, #2547712
	ldr	x24, [x8, #1280]  // sel window
	nop
	ldr	x25, [x8, #1464]
	adrp	x8, #2543616
	ldr	x9, [x8, #3008]  // sel bounds
	adrp	x8, #2547712
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x9, [sp, #112]
L1b55d4:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1b55ec
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1b55ec:
	ldr	x8, [sp, #264]
	ldr	x23, [x8, x28, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1b5698
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w26, #0, L1b56a0
	cbz	x22, L1b567c
	mov	x0, x23
	ldr	x21, [sp, #120]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x26, [sp, #112]
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x26
	mov	x2, #0
	bl	imp_objc_msgSend
	fcmp	d8, d1
	b.le	L1b56a0
L1b567c:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x21
	b	L1b56a0
L1b5698:
	mov	x0, x21
	bl	imp_objc_release
L1b56a0:
	add	x28, x28, #1
	cmp	x28, x19
	b.lo	L1b55d4
	add	x2, sp, #256
	add	x3, sp, #832
	mov	x0, x20
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L1b55ac
	mov	x0, x20
	bl	imp_objc_release
	ldp	x24, x25, [sp, #64]
	cbz	x22, L1b5920
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #2547712
	ldr	x21, [x8, #1304]  // sel subviews
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #192
	add	x3, sp, #704
	str	x0, [sp, #88]
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b5980
	mov	x25, x0
	stp	x21, x22, [sp, #48]
	mov	x19, #0
	ldr	x8, [sp, #208]
	ldr	x26, [x8]
	ldr	x22, [sp, #88]
L1b5738:
	mov	x28, #0
	adrp	x8, #2543616
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #2547712
	ldr	x23, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #160]
	str	x8, [sp, #80]
	str	x21, [sp, #96]
L1b5764:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1b577c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1b577c:
	ldr	x8, [sp, #200]
	ldr	x24, [x8, x28, lsl #3]
	adrp	x8, #2568192
	ldr	x0, [x8, #3072]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1b5824
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b5824
	cbz	x19, L1b5804
	mov	x22, x19
	mov	x0, x24
	mov	x21, x27
	ldr	x27, [sp, #80]
	mov	x1, x27
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x27
	mov	x27, x21
	ldr	x21, [sp, #96]
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fcmp	d8, d0
	ldr	x22, [sp, #88]
	b.gt	L1b5808
	b	L1b5824
L1b5804:
	ldr	x22, [sp, #88]
L1b5808:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
	ldr	x21, [sp, #96]
L1b5824:
	add	x28, x28, #1
	cmp	x28, x25
	b.lo	L1b5764
	add	x2, sp, #192
	add	x3, sp, #704
	mov	x0, x22
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L1b5738
	mov	x0, x22
	bl	imp_objc_release
	ldp	x24, x25, [sp, #64]
	ldr	x22, [sp, #56]
	cbz	x19, L1b68b4
	mov	x23, x19
	adrp	x8, #2588672
	ldr	x1, [x8, #3808]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1b598c
	mov	x28, x0
	ldr	x26, [sp, #80]
	b	L1b6250
L1b5890:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #112]
L1b58a4:
	mov	x0, x19
	bl	imp_objc_release
L1b58ac:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x24, [sp, #64]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x19, #2588672
	ldr	x1, [x19, #3808]
	ldr	x25, [sp, #72]
	mov	x0, x25
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x1, [x19, #3808]
	mov	x0, x25
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L1b5918:
	mov	x0, x20
	bl	imp_objc_release
L1b5920:
	mov	x0, x24
L1b5924:
	bl	imp_objc_release
L1b5928:
	mov	x0, x25
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2191360
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b68bc
	add	sp, sp, #1520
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
L1b5978:
	ldr	x25, [sp, #72]
	b	L1b5918
L1b5980:
	ldr	x25, [sp, #72]
	ldr	x0, [sp, #88]
	b	L1b68b0
L1b598c:
	mov	x0, x20
	bl	imp_objc_retain
	movi	v0.16b, #0
	str	q0, [sp, #1248]
	str	q0, [sp, #1264]
	str	q0, [sp, #1280]
	str	q0, [sp, #1296]
	bl	imp_objc_retain
	mov	x26, x0
	add	x2, sp, #1248
	add	x3, sp, #960
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #88]
	cbz	x0, L1b5c1c
	ldr	x8, [sp, #1264]
	adrp	x28, #2408448  // str "items"
	add	x28, x28, #352
	ldr	x9, [x8]
	adrp	x19, #2408448  // str "delegate"
	add	x19, x19, #384
	stp	x9, x26, [sp, #24]
L1b59e8:
	mov	x24, #0
	adrp	x8, #2543616
	ldr	x21, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #16]
	str	x21, [sp, #96]
L1b5a0c:
	ldr	x8, [sp, #1264]
	ldr	x8, [x8]
	cmp	x8, x9
	b.eq	L1b5a24
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1b5a24:
	ldr	x8, [sp, #1256]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x28
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L1b5a40:
	movi	v0.16b, #0
	str	q0, [sp, #1136]
	str	q0, [sp, #1120]
	str	q0, [sp, #1104]
	str	q0, [sp, #1088]
	adrp	x8, #2568192
	ldr	x0, [x8, #2592]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2191360
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	str	x20, [sp, #40]
	csel	x0, x20, x8, ne
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #1088
	add	x3, sp, #1376
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b5b74
	ldr	x8, [sp, #1104]
	ldr	x26, [x8]
L1b5ab4:
	mov	x28, #0
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L1b5ac0:
	ldr	x8, [sp, #1104]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1b5ad8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1b5ad8:
	ldr	x8, [sp, #1096]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x19
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L1b5b14
	mov	x0, x23
	bl	sub_1b43e8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1b5b18
	b	L1b5bf4
L1b5b14:
	mov	x20, #0
L1b5b18:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x21, x28
	b.ne	L1b5ac0
	b	L1b5b58
	cmp	w1, #1
	b.ne	L1b68dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, #0
	mov	x20, #0
	ldr	x22, [sp, #56]
	b	L1b5b18
L1b5b58:
	add	x2, sp, #1088
	add	x3, sp, #1376
	mov	x0, x25
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b5ab4
L1b5b74:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	add	x24, x24, #1
	ldp	x8, x9, [sp, #16]
	cmp	x24, x8
	ldr	x25, [sp, #72]
	ldp	x23, x21, [sp, #88]
	ldr	x26, [sp, #32]
	adrp	x28, #2408448  // str "items"
	add	x28, x28, #352
	b.ne	L1b5a0c
	b	L1b5bc8
	cmp	w1, #1
	b.ne	L1b68dc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	ldr	x22, [sp, #56]
	b	L1b5a40
L1b5bc8:
	add	x2, sp, #1248
	add	x3, sp, #960
	mov	x0, x26
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x9, [sp, #24]
	mov	x20, #0
	ldr	x24, [sp, #64]
	cbnz	x0, L1b59e8
	b	L1b5c20
L1b5bf4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x24, x25, [sp, #64]
	ldp	x23, x21, [sp, #88]
	ldr	x26, [sp, #32]
	b	L1b5c20
L1b5c1c:
	mov	x20, #0
L1b5c20:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	adrp	x9, #2568192
	adrp	x8, #2543616
	cbz	x20, L1b5d38
	adrp	x8, #2572288
	ldr	x0, [x8, #488]
	adrp	x8, #2543616
	ldr	x1, [x8, #3184]  // sel new
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x19, x0
	str	x0, [sp, #40]
	adrp	x8, #2564096
	ldr	x1, [x8, #2112]  // sel setAweme:
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x1, [x8, #2120]  // sel setPanel:
	mov	x0, x19
	mov	x2, x25
	bl	imp_objc_msgSend
	adrp	x8, #2551808
	ldr	x3, [x8, #1120]  // sel tapped
	adrp	x8, #2547712
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x19
	mov	x2, x19
	mov	w4, #64
	bl	imp_objc_msgSend
	mov	x24, #0
	adrp	x1, #2355200  // str "imageView"
	add	x1, x1, #544
	mov	x0, x23
	str	x21, [sp, #96]
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x1, #2371584  // str "titleLabel"
	add	x1, x1, #416
	mov	x0, x23
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
L1b5ce0:
	adrp	x19, #2568192
	ldr	x0, [x19, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	str	x24, [sp, #24]
	cbz	w0, L1b5d5c
	mov	x0, x24
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v11.16b, v3.16b
	b	L1b5d70
L1b5d38:
	ldr	x0, [x9, #2560]
	ldr	x1, [x8, #2712]
	adrp	x2, #2408448  // str "story download: no post behind the share panel"
	add	x2, x2, #288
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x28, #0
	b	L1b68a4
L1b5d5c:
	fmov	d8, #6.00000000
	mov	x8, #4632515166703976448
	fmov	d9, x8
	mov	v10.16b, v8.16b
	mov	v11.16b, v9.16b
L1b5d70:
	ldr	x0, [x19, #2744]
	bl	imp_objc_alloc
	adrp	x8, #2543616
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x21, x0
	fmov	d13, #0.50000000
	fmul	d12, d9, d13
	adrp	x8, #2543616
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x26, #2568192
	ldr	x0, [x26, #2696]
	adrp	x8, #2547712
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d1, #700004
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2547712
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	str	x21, [sp, #56]
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2568192
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #2568192
	ldr	x21, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	nop
	ldr	d0, #700196
	fmul	d0, d9, d0
	adrp	x8, #2547712
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	mov	w2, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #2355200  // str "arrow.down.to.line"
	add	x2, x2, #1088
	mov	x0, x21
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x23, #2568192
	ldr	x0, [x23, #2656]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x25, [sp, #32]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2547712
	adrp	x28, #2543616
	cbz	w0, L1b5f24
	ldr	x21, [x8, #1648]
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1b5f5c
	mov	x0, x25
	mov	x1, x21
	b	L1b5f68
L1b5f24:
	ldr	x0, [x26, #2696]
	adrp	x8, #2560000
	ldr	x1, [x8, #856]  // sel labelColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x28, #3104]
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x26, [sp, #80]
	ldr	x25, [sp, #16]
	b	L1b5f98
L1b5f5c:
	ldr	x0, [x26, #2696]
	adrp	x8, #2560000
	ldr	x1, [x8, #856]  // sel labelColor
L1b5f68:
	bl	imp_objc_msgSend
	ldr	x26, [sp, #80]
	ldr	x25, [sp, #16]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [x28, #3104]
	mov	x0, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L1b5f98:
	mov	x0, x19
	bl	imp_objc_release
	fmul	d1, d11, d13
	adrp	x8, #2547712
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x24
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #2543616
	ldr	x21, [x8, #3032]  // sel addSubview:
	ldr	x19, [sp, #56]
	mov	x0, x19
	mov	x1, x21
	str	x24, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x28, [sp, #40]
	mov	x0, x28
	str	x21, [sp, #16]
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2656]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #2400256  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2539520
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2656]
	ldr	x21, [sp, #96]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x24, [sp, #32]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x8, #2543616
	cbz	w0, L1b60e4
	ldr	x1, [x8, #1608]
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2543616
	ldr	x1, [x8, #1648]  // sel textColor
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x21, [sp, #96]
	bl	imp_objc_release
L1b60e4:
	adrp	x8, #2564096
	ldr	x0, [x8, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1b6134
	mov	x0, x24
	ldr	x21, [sp, #120]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #112]
	ldr	x23, [sp, #88]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	b	L1b6164
L1b6134:
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxY
	fmov	d1, #4.00000000
	fadd	d8, d0, d1
	ldr	x23, [sp, #88]
	mov	x0, x23
	ldr	x21, [sp, #120]
	mov	x1, x21
	bl	imp_objc_msgSend
L1b6164:
	ldr	x25, [sp, #72]
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	adrp	x8, #2543616
	ldr	x1, [x8, #1608]  // sel font
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #480]  // sel lineHeight
	bl	imp_objc_msgSend
	fmov	d1, #2.00000000
	fadd	d10, d0, d1
	mov	x0, x21
	bl	imp_objc_release
	fmov	d0, #17.00000000
	fmaxnm	d3, d10, d0
	adrp	x8, #2539520
	ldr	x1, [x8, #3120]  // sel setFrame:
	fmov	d0, xzr
	mov	x0, x19
	mov	v1.16b, v8.16b
	mov	v2.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #16]
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2584576
	ldr	x1, [x8, #3808]
	mov	x0, x25
	mov	x2, x28
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2564096
	ldr	x0, [x8, #2560]
	adrp	x8, #2539520
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2404352  // str "story download: tile added"
	add	x2, x2, #320
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x24, [sp, #64]
	ldr	x21, [sp, #96]
L1b6250:
	cmp	x28, x23
	b.eq	L1b68a4
	str	x28, [sp, #40]
	str	x23, [sp, #88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	mov	x0, x22
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #128
	add	x3, sp, #576
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b63a0
	mov	x20, x0
	ldr	x8, [sp, #144]
	ldr	x21, [x8]
	fmov	d9, #4.00000000
	fmov	d10, #12.00000000
	mov	v13.16b, v9.16b
	ldr	x25, [sp, #88]
L1b62b8:
	mov	x24, #0
	adrp	x8, #2539520
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x27, [x8, #2936]
	adrp	x8, #2543616
	ldr	x26, [x8, #160]  // sel frame
L1b62d4:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1b62ec
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1b62ec:
	ldr	x8, [sp, #136]
	ldr	x23, [x8, x24, lsl #3]
	adrp	x8, #2564096
	ldr	x0, [x8, #3072]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x23, x25
	ccmp	w0, #0, #4, ne
	b.eq	L1b6370
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fadd	d8, d0, d9
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	fabd	d0, d8, d0
	fcmp	d0, d10
	b.pl	L1b6370
	ldr	x0, [sp, #88]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fsub	d13, d8, d0
L1b6370:
	add	x24, x24, #1
	cmp	x24, x20
	b.lo	L1b62d4
	add	x2, sp, #128
	add	x3, sp, #576
	mov	x0, x19
	ldr	x1, [sp, #104]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L1b62b8
	b	L1b63a8
L1b63a0:
	mov	x28, x21
	fmov	d13, #4.00000000
L1b63a8:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x23, [sp, #88]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x25, #2564096
	ldr	x0, [x25, #2688]
	mov	x21, x28
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	adrp	x24, #2560000
	cbz	w0, L1b64d4
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [x24, #216]
	bl	imp_objc_msgSend
	subs	x20, x0, #1
	b.lt	L1b64dc
	adrp	x8, #2560000
	ldr	x1, [x8, #224]  // sel numberOfItemsInSection:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	subs	x21, x0, #1
	b.lt	L1b64e4
	adrp	x8, #2560000
	ldr	x1, [x8]  // sel collectionViewLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2568192
	ldr	x0, [x8, #392]
	adrp	x8, #2560000
	ldr	x1, [x8, #208]  // sel indexPathForItem:inSection:
	mov	x2, x21
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2560000
	ldr	x1, [x8, #232]  // sel layoutAttributesForItemAtIndexPath:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbz	x20, L1b64e8
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	b	L1b64e8
L1b64d4:
	ldr	x28, [sp, #40]
	b	L1b6504
L1b64dc:
	mov	x20, #0
	b	L1b64f0
L1b64e4:
	mov	x20, #0
L1b64e8:
	ldr	x23, [sp, #88]
	mov	x21, x28
L1b64f0:
	ldr	x28, [sp, #40]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1b6504:
	adrp	x8, #2543616
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x22
	b.eq	L1b6540
	adrp	x8, #2539520
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x22
	mov	x2, x28
	bl	imp_objc_msgSend
L1b6540:
	ldr	x0, [x25, #2688]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L1b664c
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [x24, #216]
	bl	imp_objc_msgSend
	cmp	x0, #1
	ldr	x25, [sp, #72]
	b.lt	L1b6728
	mov	x27, x26
	adrp	x8, #2560000
	ldr	x1, [x8, #224]  // sel numberOfItemsInSection:
	mov	x0, x19
	mov	x2, #0
	bl	imp_objc_msgSend
	cmp	x0, #1
	ldr	x24, [sp, #64]
	ldr	x26, [sp, #120]
	b.lt	L1b6738
	adrp	x8, #2560000
	ldr	x1, [x8]  // sel collectionViewLayout
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2568192
	ldr	x0, [x8, #392]
	adrp	x8, #2560000
	ldr	x1, [x8, #208]  // sel indexPathForItem:inSection:
	mov	x2, #0
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2560000
	ldr	x1, [x8, #232]  // sel layoutAttributesForItemAtIndexPath:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L1b6644
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v8.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
L1b6644:
	ldr	x23, [sp, #88]
	b	L1b673c
L1b664c:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMaxX
	fadd	d9, d13, d0
	mov	x0, x23
	ldr	x19, [sp, #120]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v2.16b
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	adrp	x8, #2539520
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x28
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x0, [x8, #2824]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	ldp	x24, x25, [sp, #64]
	cbz	w0, L1b68a4
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fadd	d8, d13, d0
	adrp	x8, #2543616
	ldr	x20, [x8, #168]  // sel contentSize
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.pl	L1b689c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #2543616
	ldr	x1, [x8, #176]  // sel setContentSize:
	mov	x0, x19
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	b	L1b689c
L1b6728:
	mov	x20, #0
	ldr	x24, [sp, #64]
	ldr	x26, [sp, #120]
	b	L1b673c
L1b6738:
	mov	x20, #0
L1b673c:
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v12.16b, v2.16b
	fadd	d13, d13, d2
	adrp	x23, #2584576
	ldr	x1, [x23, #3816]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v14.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fabd	d0, d14, d13
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.le	L1b6850
	adrp	x8, #2547712
	ldr	x1, [x8, #3048]  // sel contentInset
	mov	x0, x19
	bl	imp_objc_msgSend
	fsub	d4, d13, d14
	fadd	d14, d4, d1
	adrp	x8, #2547712
	ldr	x1, [x8, #1520]  // sel setContentInset:
	mov	x0, x19
	mov	v1.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #2543616
	ldr	x21, [x8, #232]  // sel contentOffset
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fsub	d1, d13, d14
	fmov	d2, #1.00000000
	fadd	d1, d1, d2
	fcmp	d0, d1
	b.hi	L1b680c
	fneg	d14, d14
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2543616
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	mov	x0, x19
	mov	v0.16b, v14.16b
	bl	imp_objc_msgSend
L1b680c:
	ldr	x21, [x23, #3816]
	adrp	x8, #2564096
	ldr	x0, [x8, #2576]
	adrp	x8, #2539520
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
L1b6850:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMinX
	fsub	d9, d0, d13
	ldr	x23, [sp, #88]
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2539520
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x28
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	mov	v2.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1b689c:
	mov	x0, x19
	bl	imp_objc_release
L1b68a4:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
L1b68b0:
	bl	imp_objc_release
L1b68b4:
	mov	x20, x22
	b	L1b5918
L1b68bc:
	bl	imp___stack_chk_fail
	cmp	w1, #1
	b.ne	L1b68dc
	bl	sub_25754c
	str	xzr, [sp, #32]
	ldp	x23, x21, [sp, #88]
	ldr	x22, [sp, #56]
	b	L1b5ce0
L1b68dc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b68e4   
sub_1b68e4:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #2187264
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, #2543616
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	adrp	x8, #2404352  // str "\u0441\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x8, x8, #448
	stp	q0, q0, [sp, #32]
	adrp	x9, #2404352  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0432\u0438\u0434\u0435\u043e"
	add	x9, x9, #480
	adrp	x10, #2404352  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x10, x10, #512
	stp	x8, x9, [sp, #64]
	adrp	x8, #2404352  // str "download"
	add	x8, x8, #544
	adrp	x9, #2404352  // str "save video"
	add	x9, x9, #576
	stp	x10, x8, [sp, #80]
	adrp	x8, #2404352  // str "\u0437\u0430\u0432\u0430\u043d\u0442\u0430\u0436\u0438\u0442\u0438"
	add	x8, x8, #608
	adrp	x10, #2404352  // str "\u0437\u0431\u0435\u0440\u0435\u0433\u0442\u0438 \u0432\u0456\u0434\u0435\u043e"
	add	x10, x10, #640
	stp	x9, x8, [sp, #96]
	adrp	x8, #2404352  // str "\u0441\u043f\u0430\u043c\u043f\u0430\u0432\u0430\u0446\u044c"
	add	x8, x8, #672
	adrp	x9, #2404352  // str "\u0437\u0430\u0445\u0430\u0432\u0430\u0446\u044c \u0432\u0456\u0434\u044d\u0430"
	add	x9, x9, #704
	stp	x10, x8, [sp, #112]
	str	x9, [sp, #128]
	adrp	x8, #2564096
	ldr	x0, [x8, #2592]
	adrp	x8, #2539520
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2539520
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #136
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b6a50
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #2543616
L1b69e8:
	mov	x25, #0
	ldr	x22, [x24, #520]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b69f8:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1b6a10
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1b6a10:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x25, lsl #3]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b6a58
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1b69f8
	mov	x2, sp
	add	x3, sp, #136
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b69e8
L1b6a50:
	mov	w21, #0
	b	L1b6a5c
L1b6a58:
	mov	w21, #1
L1b6a5c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2187264
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b6aa8
	mov	x0, x21
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L1b6aa8:
	bl	imp___stack_chk_fail

// @function 1b6aac   
sub_1b6aac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #4792320
	ldr	x2, [x20, #2120]
	cbnz	x2, L1b6ae4
	adrp	x0, #2404352  // str "AWEMediaDownloadConfigCommentImage"
	add	x0, x0, #736
	bl	imp_NSClassFromString
	mov	x2, x0
	str	x0, [x20, #2120]
	cbz	x0, L1b6b10
L1b6ae4:
	adrp	x8, #2539520
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
L1b6af8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1b6b10:
	mov	w20, #0
	b	L1b6af8

// @function 1b6b18   
sub_1b6b18:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2404352  // str "p_clientOrNoWatermarkDownloadURL"
	add	x0, x0, #768
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1b6be4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2564096
	ldr	x0, [x8, #2792]
	adrp	x8, #2539520
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2539520
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b6bdc
	adrp	x8, #2564096
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1b6bec
	adrp	x8, #2539520
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L1b6bf0
L1b6bdc:
	mov	x0, x20
	b	L1b6bf0
L1b6be4:
	mov	x21, #0
	b	L1b6c00
L1b6bec:
	mov	x0, #0
L1b6bf0:
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
L1b6c00:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1b6c1c   
sub_1b6c1c:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	adrp	x22, #4792320
	ldr	x0, [x22, #2104]
	adrp	x8, #2543616
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	adrp	x8, #2564096
	ldr	x0, [x8, #3872]
	adrp	x8, #2551808
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x19, #4792320
	ldr	x8, [x19, #2096]
	str	x0, [x19, #2096]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x19, #2096]
	adrp	x0, #2404352  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e \u0444\u043e\u0442\u043e"
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2404352  // str "\u0438\u0437 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u044f"
	add	x0, x0, #864
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #2168]  // sel setTitle:subtitle:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x8, sp, #48
	stp	xzr, x8, [sp, #48]
	nop
	ldr	d0, #695308
	str	d0, [sp, #64]
	mov	x9, #-7378697629483820647
	movk	x9, #39322
	movk	x9, #16297, lsl #48
	str	x9, [sp, #72]
	adrp	x9, #2564096
	ldr	x0, [x9, #2976]
	adrp	x9, #2187264
	ldr	x9, [x9, #768]
	str	x9, [sp, #8]
	nop
	ldr	d0, #694580
	adr	x9, #140
	nop
	adrp	x10, #2273280
	add	x10, x10, #1344
	str	d0, [sp, #16]
	stp	x9, x10, [sp, #24]
	str	x8, [sp, #40]
	adrp	x8, #2543616
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	nop
	ldr	d0, #694848
	add	x3, sp, #8
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #2104]
	str	x0, [x22, #2104]
	mov	x0, x8
	bl	imp_objc_release
	add	x0, sp, #48
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret
	mov	x19, x0
	add	x0, sp, #48
	mov	w1, #8
	bl	imp__Block_object_dispose
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b6d9c   
sub_1b6d9c:
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	ldr	d0, [x8, #24]
	nop
	ldr	d1, #694492
	fsub	d1, d1, d0
	nop
	ldr	d2, #694520
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	str	d0, [x8, #24]
	adrp	x8, #4792320
	ldr	x8, [x8, #2096]
	ldr	x9, [x0, #32]
	ldr	x9, [x9, #8]
	ldr	d0, [x9, #24]
	adrp	x9, #2551808
	ldr	x1, [x9, #2816]  // sel setProgress:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 1b6dec   
sub_1b6dec:
	adrp	x8, #4792320
	ldr	x8, [x8, #2096]
	cbz	x8, L1b6e00
	mov	w0, #1
	b	sub_1b6e04
L1b6e00:
	ret

// @function 1b6e04   
sub_1b6e04:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	adrp	x19, #4792320
	ldr	x0, [x19, #2104]
	adrp	x8, #2543616
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2104]
	str	xzr, [x19, #2104]
	bl	imp_objc_release
	adrp	x22, #4792320
	ldr	x19, [x22, #2096]
	cbz	w20, L1b6e98
	adrp	x0, #2351104  // str "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"
	add	x0, x0, #3520
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2314240  // str "\u0431\u0435\u0437 \u0432\u043e\u0434\u044f\u043d\u043e\u0433\u043e \u0437\u043d\u0430\u043a\u0430"
	add	x0, x0, #3488
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	L1b6ec4
L1b6e98:
	adrp	x0, #2404352  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0444\u043e\u0442\u043e"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2551808
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L1b6ec4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x22, #2096]
	str	xzr, [x22, #2096]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1b6ee4   
sub_1b6ee4:
	adrp	x8, #4792320
	ldr	x8, [x8, #2096]
	cbz	x8, L1b6ef8
	mov	w0, #0
	b	sub_1b6e04
L1b6ef8:
	ret

// @function 1b6efc   
sub_1b6efc:
	adrp	x8, #4792320
	ldr	x8, [x8, #2096]
	cbz	x8, L1b6f10
	mov	w0, #0
	b	sub_1b6e04
L1b6f10:
	ret

// @function 1b6f14   
sub_1b6f14:
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2187264
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2564096
	ldr	x0, [x8, #2568]
	adrp	x8, #2539520
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2281472  // str "feature.downloads"
	add	x2, x2, #416
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b73b8
	adrp	x8, #2543616
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1b73b8
	mov	x21, x0
	adrp	x8, #2584576
	ldr	x1, [x8, #3824]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbnz	x22, L1b73c0
	adrp	x8, #2564096
	ldr	x0, [x8, #2848]
	adrp	x8, #2543616
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2564096
	ldr	x0, [x8, #3752]
	adrp	x8, #2543616
	ldr	x1, [x8, #3408]  // sel filledButtonConfiguration
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2396160  // str "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"
	add	x0, x0, #3936
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #2416]  // sel setTitle:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2560000
	ldr	x0, [x8, #2664]
	adrp	x8, #2535424
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #2400256  // str "arrow.down.circle.fill"
	add	x2, x2, #928
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2535424
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2543616
	ldr	x1, [x8, #3440]  // sel setImagePadding:
	fmov	d0, #6.00000000
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2543616
	ldr	x1, [x8, #3448]  // sel setCornerStyle:
	mov	x0, x21
	mov	w2, #4
	bl	imp_objc_msgSend
	adrp	x23, #2560000
	ldr	x0, [x23, #2696]
	adrp	x8, #2539520
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #694992
	nop
	ldr	d1, #693616
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #3416]  // sel setBaseBackgroundColor:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	adrp	x8, #2539520
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #3424]  // sel setBaseForegroundColor:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2543616
	ldr	x1, [x8, #3472]  // sel setConfiguration:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	add	x0, sp, #64
	mov	x1, x19
	bl	imp_objc_initWeak
	adrp	x8, #2560000
	ldr	x22, [x8, #3144]
	adrp	x8, #2183168
	ldr	x10, [x8, #768]
	nop
	ldr	d0, #693452
	str	d0, [sp, #32]
	adr	x8, #684
	nop
	adrp	x9, #2248704
	add	x9, x9, #3264
	stp	x8, x9, [sp, #40]
	add	x8, sp, #24
	add	x0, x8, #32
	add	x1, sp, #64
	stp	x0, x10, [sp, #16]
	bl	imp_objc_copyWeak
	adrp	x8, #2539520
	ldr	x1, [x8, #1776]  // sel actionWithHandler:
	add	x2, sp, #24
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #1784]  // sel addAction:forControlEvents:
	mov	x0, x20
	mov	x2, x22
	mov	w3, #64
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2535424
	ldr	x1, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x0, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2535424
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2560000
	ldr	x8, [x8, #2712]
	str	x8, [sp, #8]
	adrp	x8, #2535424
	ldr	x22, [x8, #3384]  // sel centerXAnchor
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2535424
	ldr	x1, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #72]
	adrp	x8, #2535424
	ldr	x22, [x8, #3328]  // sel topAnchor
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2535424
	ldr	x1, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #6.00000000
	mov	x0, x27
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
	adrp	x8, #2560000
	ldr	x0, [x8, #2592]
	adrp	x8, #2535424
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2535424
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #8]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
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
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2580480
	ldr	x1, [x8, #3824]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x8, #2560000
	ldr	x22, [x8, #2560]
	mov	x0, x19
	bl	sub_1b846c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2535424
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2400256  // str "sticker panel: \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb added to %@"
	add	x2, x2, #960
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_destroyWeak
	add	x0, sp, #64
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
L1b73b8:
	mov	x0, x20
	bl	imp_objc_release
L1b73c0:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	adrp	x9, #2183168
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b7400
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	add	sp, sp, #192
	ret
L1b7400:
	bl	imp___stack_chk_fail
	b	L1b7408
L1b7408:
	mov	x19, x0
	ldr	x0, [sp, #16]
	bl	imp_objc_destroyWeak
	add	x0, sp, #64
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b7428   
sub_1b7428:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #976
	mov	x19, x0
	adrp	x8, #2183168
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	cbz	x0, L1b835c
	str	x0, [sp, #80]
	bl	imp_objc_retain
	adrp	x8, #2535424
	ldr	x1, [x8, #2984]  // sel layer
	stp	x20, x0, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #14
	bl	sub_1b853c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x19
	bl	imp_objc_release
L1b74bc:
	adrp	x8, #2551808
	ldr	x1, [x8, #1008]  // sel isFileURL
	mov	x0, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7510
	adrp	x8, #2551808
	ldr	x1, [x8, #1000]  // sel scheme
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2338816  // str "http"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	tbz	w20, #0, L1b7540
L1b7510:
	cbz	x26, L1b7548
	mov	x23, #0
	str	xzr, [sp, #144]
	str	xzr, [sp, #192]
	mov	w8, #1
L1b7524:
	str	w8, [sp, #224]
	mov	x27, #0
	cmp	x23, #0
	cset	w20, ne
	adrp	x8, #2535424
	ldr	x24, [x8, #3520]  // sel count
	b	L1b7f94
L1b7540:
	mov	x0, x26
	bl	imp_objc_release
L1b7548:
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #2560000
	ldr	x0, [x8, #2784]
	adrp	x8, #2539520
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x2, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	xzr, [sp, #120]
	stp	xzr, xzr, [sp, #152]
	mov	w20, #0
	adrp	x8, #2535424
	ldr	x8, [x8, #3520]  // sel count
	str	x8, [sp, #240]
	adrp	x8, #2535424
	ldr	x8, [x8, #3920]  // sel array
	str	x8, [sp, #104]
	adrp	x8, #2535424
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #192]
	fmov	d10, xzr
	nop
	ldr	d9, #692624
	mov	x22, #4654751689864118272
L1b75b8:
	mov	x0, x21
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cbz	x0, L1b7964
	adrp	x8, #2560000
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x8, sp, #352
	movi	v0.16b, #0
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #416
	add	x3, sp, #760
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	w20, [sp, #116]
	mov	x21, x19
	cbz	x0, L1b7944
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	str	x8, [sp, #216]
	stp	x25, x21, [sp, #128]
L1b7630:
	mov	x28, #0
	adrp	x8, #2539520
	ldr	x9, [x8, #1464]  // sel isHidden
	nop
	ldr	x10, [x8, #1472]
	nop
	ldr	x11, [x8, #1304]
	nop
	ldr	x8, [x8, #1504]
	stp	x8, x11, [sp, #176]
	adrp	x8, #2535424
	ldr	x8, [x8, #3008]  // sel bounds
	stp	x8, x10, [sp, #200]
	adrp	x8, #2535424
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	str	x8, [sp, #168]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	stp	x8, x9, [sp, #224]
	adrp	x8, #2535424
	ldr	x8, [x8, #2928]  // sel class
	str	x8, [sp, #144]
L1b7688:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	ldr	x9, [sp, #216]
	cmp	x8, x9
	b.eq	L1b76a4
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1b76a4:
	ldr	x8, [sp, #424]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x19
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7918
	mov	x0, x19
	ldr	x1, [sp, #208]
	bl	imp_objc_msgSend
	fcmp	d0, d9
	b.mi	L1b7918
	mov	x0, x19
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	ldr	x1, [sp, #176]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	fmul	d8, d8, d3
	fmov	d0, x22
	fcmp	d8, d0
	fccmp	d8, d10, #0, pl
	b.ls	L1b7918
	add	x8, sp, #352
	movi	v0.16b, #0
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [sp, #352]
	adrp	x8, #2347008  // str "animateImage"
	add	x8, x8, #3936
	str	x8, [sp, #608]
	adrp	x8, #2347008  // str "animatedImage"
	add	x8, x8, #3968
	str	x8, [sp, #616]
	adrp	x8, #2347008  // str "image"
	add	x8, x8, #4000
	str	x8, [sp, #624]
	adrp	x8, #2560000
	ldr	x0, [x8, #2592]
	add	x2, sp, #608
	ldr	x1, [sp, #168]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x2, sp, #352
	add	x3, sp, #632
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b7908
	ldr	x8, [sp, #368]
	ldr	x25, [x8]
L1b77a8:
	mov	x21, #0
	adrp	x8, #2535424
	ldr	x26, [x8, #2832]  // sel respondsToSelector:
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L1b77bc:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1b77d4
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1b77d4:
	ldr	x8, [sp, #360]
	ldr	x0, [x8, x21, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x20, x0
	mov	x0, x19
	mov	x1, x26
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1b7860
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	xzr, [sp, #344]
	add	x1, sp, #344
	bl	sub_1fb0ac
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #344]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.hs	L1b7898
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1b7860:
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L1b77bc
	add	x2, sp, #352
	add	x3, sp, #632
	mov	x0, x23
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b77a8
	mov	v8.16b, v10.16b
	ldp	x25, x21, [sp, #128]
	mov	x22, #4654751689864118272
	b	L1b790c
L1b7898:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_retain
	mov	x27, x0
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	ldp	x25, x21, [sp, #128]
	mov	x22, #4654751689864118272
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	str	x0, [sp, #120]
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	stp	x26, x27, [sp, #152]
	b	L1b790c
L1b7908:
	mov	v8.16b, v10.16b
L1b790c:
	mov	x0, x23
	bl	imp_objc_release
	mov	v10.16b, v8.16b
L1b7918:
	add	x28, x28, #1
	ldr	x8, [sp, #224]
	cmp	x28, x8
	b.ne	L1b7688
	add	x2, sp, #416
	add	x3, sp, #760
	mov	x0, x25
	ldr	x1, [sp, #192]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b7630
L1b7944:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	w20, [sp, #116]
	add	w20, w20, #1
	cmp	w20, #14
	b.ne	L1b75b8
L1b7964:
	ldr	x0, [sp, #160]
	bl	imp_objc_retainAutorelease
	mov	x19, x0
	ldr	x0, [sp, #152]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	str	x20, [sp, #200]
	mov	x0, x20
	bl	imp_objc_release
	ldr	x20, [sp, #72]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #144]
	ldr	x0, [sp, #120]
	bl	imp_objc_retain
	str	x0, [sp, #192]
L1b79bc:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2560000
	ldr	x0, [x8, #3936]
	adrp	x8, #2547712
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2560000
	ldr	x0, [x8, #3640]
	adrp	x8, #2555904
	ldr	x1, [x8, #2128]  // sel hashTableWithOptions:
	mov	w2, #258
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2535424
	adrp	x9, #2535424
	ldr	x20, [x9, #3520]  // sel count
	nop
	adrp	x10, #2535424
	adrp	x11, #2535424
	ldr	x21, [x11, #2928]  // sel class
	adrp	x11, #2539520
	ldr	x22, [x8, #2936]
	ldr	x8, [x9, #2768]
	stp	x22, x8, [sp, #232]
	ldr	x8, [x10, #2776]
	str	x8, [sp, #208]
	ldr	x23, [x11, #1592]
	adrp	x26, #2560000
	str	x0, [sp, #184]
	str	x23, [sp, #224]
L1b7a5c:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	cbnz	x0, L1b7c38
	ldr	x0, [x26, #3104]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1b7c10
	add	x8, sp, #352
	movi	v0.16b, #0
	stp	q0, q0, [x8, #224]
	stp	q0, q0, [x8, #192]
	adrp	x8, #2396160  // str "sticker"
	add	x9, x8, #1408
	adrp	x8, #2379776  // str "stickerModel"
	add	x8, x8, #1440
	stp	x9, x8, [x29, #-200]
	adrp	x8, #2400256  // str "stickerItem"
	add	x9, x8, #1248
	adrp	x8, #2342912  // str "emoji"
	add	x8, x8, #768
	stp	x9, x8, [x29, #-184]
	adrp	x8, #2400256  // str "emojiModel"
	add	x9, x8, #1280
	adrp	x8, #2293760  // str "model"
	add	x8, x8, #2880
	stp	x9, x8, [x29, #-168]
	adrp	x8, #2359296  // str "item"
	add	x9, x8, #3616
	nop
	add	x8, x8, #3584
	stp	x9, x8, [x29, #-152]
	adrp	x8, #2560000
	ldr	x0, [x8, #2592]
	sub	x2, x29, #200
	ldr	x1, [sp, #240]
	mov	w3, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #544
	add	x3, sp, #760
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x21
	mov	x21, x20
	cbz	x0, L1b7bd4
	ldr	x8, [sp, #560]
	ldr	x28, [x8]
L1b7b38:
	mov	x22, #0
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1b7b44:
	ldr	x8, [sp, #560]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1b7b5c
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1b7b5c:
	ldr	x8, [sp, #552]
	ldr	x1, [x8, x22, lsl #3]
	mov	x0, x24
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1b7b90
	mov	x0, x26
	mov	w1, #0
	mov	x2, x19
	ldr	x3, [sp, #216]
	bl	sub_1b8ed0
L1b7b90:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x27, L1b7bd4
	add	x22, x22, #1
	cmp	x20, x22
	b.ne	L1b7b44
	add	x2, sp, #544
	add	x3, sp, #760
	mov	x0, x25
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b7b38
L1b7bd4:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x19
	mov	x20, x21
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x23
	ldp	x23, x22, [sp, #224]
	adrp	x26, #2560000
	cbnz	x0, L1b7c10
	mov	x0, x24
	mov	w1, #0
	mov	x2, x19
	ldr	x3, [sp, #216]
	bl	sub_1b8ed0
L1b7c10:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x25
	cbnz	x25, L1b7a5c
L1b7c38:
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	add	x8, sp, #352
	stp	q0, q0, [x8, #160]
	stp	q0, q0, [x8, #128]
	mov	x0, x19
	bl	imp_objc_retain
	add	x2, sp, #480
	add	x3, sp, #632
	str	x0, [sp, #240]
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x20, [sp, #176]
	cbz	x0, L1b7e30
	stp	xzr, xzr, [sp, #224]
	ldr	x8, [sp, #496]
	ldr	x21, [x8]
	adrp	x23, #2347008  // str "avatar"
	add	x23, x23, #832
L1b7c8c:
	mov	x20, #0
	adrp	x8, #2539520
	ldr	x24, [x8, #608]  // sel lowercaseString
	nop
	ldr	x28, [x8, #616]
	adrp	x8, #2535424
	ldr	x27, [x8, #2944]  // sel length
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L1b7cb0:
	ldr	x8, [sp, #496]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1b7cc8
	ldr	x0, [sp, #240]
	bl	imp_objc_enumerationMutation
L1b7cc8:
	ldr	x8, [sp, #488]
	ldr	x22, [x8, x20, lsl #3]
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x28
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7df0
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2326528  // str "profile"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7df0
	ldr	x8, [sp, #224]
	cbnz	x8, L1b7d6c
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2351104  // str ".mp4"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7d60
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2371584  // str "video"
	add	x2, x2, #1248
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7d60
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2400256  // str "mime_type=video"
	add	x2, x2, #1312
	bl	imp_objc_msgSend
	cbz	w0, L1b7e08
L1b7d60:
	mov	x0, x22
	bl	imp_objc_retain
	str	x0, [sp, #224]
L1b7d6c:
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2396160  // str "sticker"
	add	x2, x2, #1408
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7db4
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2342912  // str "emoji"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7db4
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2400256  // str "tos-"
	add	x2, x2, #1344
	bl	imp_objc_msgSend
	cbz	w0, L1b7df0
L1b7db4:
	mov	x0, x22
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x26, x0
	ldr	x0, [sp, #232]
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.ls	L1b7df0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	str	x22, [sp, #232]
L1b7df0:
	mov	x0, x25
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x19, x20
	b.ne	L1b7cb0
	b	L1b7e10
L1b7e08:
	str	xzr, [sp, #224]
	b	L1b7d6c
L1b7e10:
	add	x2, sp, #480
	add	x3, sp, #632
	ldr	x0, [sp, #240]
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b7c8c
	b	L1b7e34
L1b7e30:
	stp	xzr, xzr, [sp, #224]
L1b7e34:
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldp	x9, x8, [sp, #224]
	cmp	x9, #0
	csel	x0, x8, x9, eq
	cbz	x0, L1b7e94
	adrp	x8, #2560000
	ldr	x22, [x8, #2792]
	adrp	x8, #2535424
	ldr	x24, [x8, #3944]  // sel URLWithString:
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	ldr	x24, [sp, #176]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	b	L1b7e9c
L1b7e94:
	mov	x22, #0
	ldr	x24, [sp, #176]
L1b7e9c:
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	mov	x27, x0
	mov	x26, #0
	mov	w8, #0
	ldr	x23, [sp, #200]
	cmp	x23, #0
	cset	w20, ne
	cbz	x23, L1b7f84
	cbz	x27, L1b7f8c
	adrp	x8, #2547712
	ldr	x1, [x8, #4064]  // sel absoluteString
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2539520
	ldr	x20, [x8, #616]  // sel containsString:
	adrp	x2, #2351104  // str ".mp4"
	add	x2, x2, #224
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7f6c
	adrp	x2, #2371584  // str "video"
	add	x2, x2, #1248
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b7f6c
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, #0
L1b7f6c:
	mov	x0, x19
	bl	imp_objc_release
	str	wzr, [sp, #224]
	mov	x26, #0
	mov	w20, #1
	b	L1b7f90
L1b7f84:
	str	w8, [sp, #224]
	b	L1b7f94
L1b7f8c:
	str	w8, [sp, #224]
L1b7f90:
	ldr	x23, [sp, #200]
L1b7f94:
	ldr	x19, [sp, #96]
	mov	x0, x19
	bl	sub_1b8784
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]
	adrp	x8, #2560000
	ldr	x8, [x8, #2560]
	str	x8, [sp, #184]
	mov	x0, x19
	bl	sub_1b846c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]
	adrp	x8, #2539520
	ldr	x22, [x8, #416]  // sel lastPathComponent
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x19, #2277376  // str "-"
	add	x19, x19, #4000
	cmp	x0, #0
	csel	x8, x19, x0, eq
	str	x8, [sp, #176]
	str	x23, [sp, #200]
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x8, [sp, #192]
	cmp	x8, #0
	csel	x8, x19, x8, eq
	stp	x8, x0, [sp, #160]
	adrp	x8, #2543616
	ldr	x1, [x8, #2352]  // sel host
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x0, #0
	csel	x8, x19, x0, eq
	str	x8, [sp, #152]
	adrp	x25, #2273280  // str ""
	add	x25, x25, #2368
	str	x27, [sp, #232]
	str	w20, [sp, #216]
	cbz	x27, L1b80a4
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cmp	x0, #0
	csel	x2, x25, x0, eq
	adrp	x8, #2531328
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2396160  // str "/\u2026"
	add	x0, x0, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w27, #1
	b	L1b80a4
L1b80a4:
	ldr	x20, [sp, #240]
	cbz	x20, L1b80d8
	mov	x24, x26
	adrp	x8, #2531328
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x20
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w19, #1
	b	L1b80e8
L1b80d8:
	mov	x24, x26
	mov	w19, #0
	adrp	x22, #2273280  // str "-"
	add	x22, x22, #4000
L1b80e8:
	adrp	x8, #2531328
	ldr	x26, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	adrp	x8, #2531328
	ldr	x1, [x8, #2712]  // sel log:
	str	d3, [sp, #64]
	str	d8, [sp, #56]
	stp	x25, x22, [sp, #40]
	ldr	x9, [sp, #152]
	adrp	x2, #2396160  // str "sticker panel: %@, player %@, %lu frames (%@), file %@%@, picture %@ %.0fx%.0f"
	add	x2, x2, #992
	ldr	x8, [sp, #160]
	stp	x8, x9, [sp, #24]
	ldr	x9, [sp, #168]
	ldp	x8, x0, [sp, #176]
	stp	x8, x9, [sp, #8]
	ldr	x20, [sp, #208]
	str	x20, [sp]
	bl	imp_objc_msgSend
	cbz	w19, L1b8158
	mov	x0, x22
	bl	imp_objc_release
L1b8158:
	cbz	w27, L1b816c
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1b816c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	add	x0, sp, #336
	ldr	x1, [sp, #96]
	bl	imp_objc_initWeak
	adrp	x23, #2179072
	ldr	x23, [x23, #768]
	str	x23, [sp, #296]
	nop
	ldr	d8, #689312
	str	d8, [sp, #304]
	adr	x8, #2276
	nop
	adrp	x9, #2179072
	add	x9, x9, #2176
	stp	x8, x9, [sp, #312]
	add	x8, sp, #296
	add	x20, x8, #32
	add	x1, sp, #336
	mov	x0, x20
	bl	imp_objc_copyWeak
	ldr	w19, [sp, #224]
	ldr	w8, [sp, #216]
	orr	w8, w8, w19
	ldr	x25, [sp, #232]
	tbnz	w8, #0, L1b8200
	cbnz	x25, L1b8200
	add	x21, sp, #296
	ldr	x8, [sp, #312]
	add	x0, sp, #296
	blr	x8
	ldr	x19, [sp, #144]
	b	L1b8308
L1b8200:
	adrp	x8, #2555904
	ldr	x0, [x8, #3872]
	adrp	x8, #2543616
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #2396160  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x0, x0, #1088
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #2168]  // sel setTitle:subtitle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2543616
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #689396
	mov	x0, x21
	bl	imp_objc_msgSend
	str	x23, [sp, #248]
	str	d8, [sp, #256]
	adr	x8, #2924
	nop
	adrp	x9, #2244608
	add	x9, x9, #1248
	stp	x8, x9, [sp, #264]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x22, x0
	str	x0, [sp, #280]
	add	x0, sp, #296
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #288]
	ldr	x0, [sp, #200]
	cbz	x0, L1b82d0
	cbnz	x25, L1b82d0
	add	x3, sp, #248
	ldr	x19, [sp, #144]
	mov	x1, x19
	mov	w2, #1
	bl	sub_1fd8f8
	b	L1b82e8
L1b82d0:
	cmp	w19, #0
	csel	x0, x24, x25, ne
	add	x2, sp, #248
	mov	w1, #1
	bl	sub_1fb710
	ldr	x19, [sp, #144]
L1b82e8:
	add	x0, sp, #248
	bl	imp_objc_release
	ldr	x0, [sp, #288]
	bl	imp_objc_release
	ldr	x0, [sp, #280]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L1b8308:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #336
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldp	x0, x20, [sp, #80]
L1b835c:
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-136]
	adrp	x9, #2179072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b83a8
	add	sp, sp, #976
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
L1b83a8:
	bl	imp___stack_chk_fail
	b	L1b83bc
	b	L1b83bc
	b	L1b8444
	b	L1b8418
L1b83bc:
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #336
	bl	imp_objc_destroyWeak
L1b83d0:
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1
	mov	x19, x0
	cmp	w1, #1
	b.ne	L1b83d0
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, #0
	b	L1b74bc
	b	L1b8418
	b	L1b8418
	b	L1b8444
	b	L1b8418
	b	L1b8444
	b	L1b8418
	b	L1b8444
L1b8418:
	mov	x19, x0
	cmp	w1, #1
	b.ne	L1b83d0
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x26, #0
	mov	w8, #0
	ldr	x23, [sp, #200]
	b	L1b7524
	b	L1b8444
L1b8444:
	mov	x19, x0
	cmp	w1, #1
	b.ne	L1b83d0
	mov	x0, x19
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	stp	xzr, xzr, [sp, #192]
	str	xzr, [sp, #144]
	ldr	x20, [sp, #72]
	b	L1b79bc

// @function 1b846c   
sub_1b846c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2535424
	ldr	x22, [x8, #1592]  // sel nextResponder
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2555904
	ldr	x0, [x8, #3104]
	adrp	x8, #2531328
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2531328
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b84e8
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1b84f0
L1b84e8:
	mov	x0, x19
	bl	imp_objc_retain
L1b84f0:
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1b853c   
sub_1b853c:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #2179072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2560000
	ldr	x0, [x8, #48]
	adrp	x8, #2531328
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2531328
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L1b8658
	adrp	x8, #2547712
	ldr	x1, [x8, #1016]  // sel player
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #1024]  // sel currentItem
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2547712
	ldr	x1, [x8, #1032]  // sel asset
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2555904
	ldr	x0, [x8, #3984]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L1b8650
	adrp	x8, #2543616
	ldr	x1, [x8, #4056]  // sel URL
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	b	L1b8738
L1b8650:
	mov	x0, x23
	bl	imp_objc_release
L1b8658:
	subs	w20, w20, #1
	b.lt	L1b872c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2535424
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2531328
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b8724
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L1b86b0:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b86bc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1b86d4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1b86d4:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_1b853c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L1b8734
	mov	x0, x24
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L1b86bc
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1b86b0
L1b8724:
	mov	x0, x21
	bl	imp_objc_release
L1b872c:
	mov	x24, #0
	b	L1b873c
L1b8734:
	mov	x0, x21
L1b8738:
	bl	imp_objc_release
L1b873c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2179072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b8780
	mov	x0, x24
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L1b8780:
	bl	imp___stack_chk_fail

// @function 1b8784   
sub_1b8784:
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
	adrp	x8, #2179072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x2, x0
	adrp	x8, #2555904
	ldr	x0, [x8, #2784]
	adrp	x8, #2535424
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	str	x2, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w20, #0
	adrp	x8, #2531328
	ldr	x9, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3920]
	stp	x8, x9, [sp, #16]
	adrp	x8, #2531328
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	stp	x8, xzr, [sp, #40]
	fmov	d11, xzr
	nop
	ldr	d10, #687916
L1b8818:
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	cbz	x0, L1b8a34
	str	w20, [sp, #36]
	adrp	x8, #2555904
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	add	x2, sp, #96
	add	x3, sp, #160
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b8a08
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	x21, [x8]
L1b8884:
	mov	x20, #0
	adrp	x8, #2535424
	ldr	x27, [x8, #1464]  // sel isHidden
	nop
	ldr	x28, [x8, #1472]
	adrp	x8, #2531328
	ldr	x19, [x8, #3008]  // sel bounds
	nop
	ldr	x9, [x8, #2928]
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #80]
	adrp	x8, #2531328
	ldr	x8, [x8, #3592]  // sel image
	str	x8, [sp, #56]
	adrp	x8, #2535424
	ldr	x8, [x8, #1304]  // sel subviews
	str	x8, [sp, #72]
	adrp	x8, #2535424
	ldr	x23, [x8, #1504]  // sel addObjectsFromArray:
L1b88d4:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1b88ec
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1b88ec:
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x20, lsl #3]
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b89dc
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	fcmp	d0, d10
	b.mi	L1b89dc
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v3.16b
	adrp	x8, #2555904
	ldr	x0, [x8, #2648]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	cbz	w0, L1b8988
	fmul	d8, d8, d9
	mov	x0, x24
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	fcmp	d8, d11
	ccmp	x22, #0, #4, gt
	b.ne	L1b8990
L1b8988:
	mov	v8.16b, v11.16b
	b	L1b89a8
L1b8990:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x22, x0
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	str	x22, [sp, #48]
L1b89a8:
	mov	x0, x24
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #64]
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	v11.16b, v8.16b
L1b89dc:
	add	x20, x20, #1
	cmp	x20, x26
	b.lo	L1b88d4
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1b8884
L1b8a08:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	w20, [sp, #36]
	add	w20, w20, #1
	ldr	x0, [sp, #64]
	mov	x19, x0
	cmp	w20, #14
	b.ne	L1b8818
	b	L1b8a38
L1b8a34:
	mov	x0, x19
L1b8a38:
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2179072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b8a88
	ldr	x0, [sp, #48]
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
L1b8a88:
	bl	imp___stack_chk_fail

// @function 1b8a8c   
sub_1b8a8c:
	sub	sp, sp, #208
	stp	d9, d8, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1b8ba8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_1b8784
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2531328
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2555904
	ldr	x0, [x8, #3872]
	adrp	x8, #2543616
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2396160  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x0, x0, #1088
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #2168]  // sel setTitle:subtitle:
	mov	x0, x23
	mov	x2, x24
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2543616
	ldr	x1, [x8, #2816]  // sel setProgress:
	nop
	ldr	d0, #687108
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x22, L1b8bc8
	adrp	x0, #2396160  // str "animatedImageData"
	add	x0, x0, #1792
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x8, #2531328
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L1b8c38
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L1b8c3c
L1b8ba8:
	adrp	x8, #2555904
	ldr	x0, [x8, #2560]
	adrp	x8, #2531328
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2396160  // str "sticker panel: closed before the picture was saved"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	b	L1b8dbc
L1b8bc8:
	adrp	x8, #2555904
	ldr	x24, [x8, #2560]
	mov	x0, x20
	bl	sub_1b846c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2531328
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2396160  // str "sticker panel: no picture found in %@"
	add	x2, x2, #1728
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x0, #2396160  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"
	add	x0, x0, #1760
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	b	L1b8d94
L1b8c38:
	mov	x24, #0
L1b8c3c:
	adrp	x8, #2555904
	ldr	x0, [x8, #2888]
	adrp	x8, #2531328
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2531328
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2531328
	ldr	x25, [x8, #2944]  // sel length
	cbz	w0, L1b8c80
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cbnz	x0, L1b8ca0
L1b8c80:
	mov	x0, x22
	bl	imp_UIImagePNGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x26
L1b8ca0:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L1b8d60
	adrp	x26, #2179072
	ldr	x26, [x26, #768]
	str	x26, [sp, #64]
	nop
	ldr	d8, #686464
	str	d8, [sp, #72]
	adr	x8, #2700
	nop
	adrp	x9, #2179072
	add	x9, x9, #2944
	stp	x8, x9, [sp, #80]
	mov	x0, x24
	bl	imp_objc_retain
	str	x0, [sp, #96]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x8, #2555904
	ldr	x25, [x8, #3968]
	str	x26, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #3344
	nop
	adrp	x9, #2252800
	add	x9, x9, #80
	stp	x8, x9, [sp, #32]
	add	x8, sp, #64
	str	x8, [sp, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x8, #2543616
	ldr	x1, [x8, #2808]  // sel requestAuthorizationForAccessLevel:handler:
	add	x3, sp, #16
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	b	L1b8d90
L1b8d60:
	adrp	x0, #2396160  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x0, x0, #1824
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
L1b8d90:
	bl	imp_objc_release
L1b8d94:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1b8dbc:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #208
	ret

// @function 1b8de4   
sub_1b8de4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	cbz	w1, L1b8e64
	ldr	x19, [x19, #32]
	adrp	x0, #2396160  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2396160  // str "\u0432 \u0433\u0430\u043b\u0435\u0440\u0435\u0435"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
L1b8e64:
	adrp	x8, #2555904
	ldr	x0, [x8, #2560]
	adrp	x8, #2531328
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2396160  // str "sticker panel: the animated sticker did not save, saving its picture"
	add	x2, x2, #1184
	bl	imp_objc_msgSend
	ldr	x20, [x19, #32]
	adrp	x0, #2396160  // str "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u044e \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443 \u0441\u0442\u0438\u043a\u0435\u0440\u0430"
	add	x0, x0, #1216
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x1

// @function 1b8ed0   
sub_1b8ed0:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #656
	mov	x21, x3
	mov	x20, x2
	mov	x25, x1
	adrp	x8, #2179072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	x19, L1b9204
	cmp	w25, #3
	b.gt	L1b9204
	adrp	x8, #2531328
	ldr	x22, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #40
	b.hi	L1b9204
	adrp	x8, #2531328
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b9204
	adrp	x8, #2531328
	ldr	x24, [x8, #3936]  // sel addObject:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2555904
	ldr	x0, [x8, #2792]
	adrp	x8, #2531328
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2531328
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1b8fe0
	adrp	x8, #2543616
	ldr	x1, [x8, #4064]  // sel absoluteString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x27
L1b8fe0:
	adrp	x28, #2555904
	ldr	x0, [x28, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1b9034
	adrp	x8, #2531328
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2330624  // str "http"
	add	x2, x2, #640
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1b9204
	mov	x0, x20
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L1b9204
L1b9034:
	adrp	x8, #2551808
	ldr	x0, [x8, #2592]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1b90dc
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1b91fc
	mov	x23, #0
	adrp	x8, #2527232
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	add	w25, w25, #1
	mov	w27, #8
L1b9084:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	mov	x2, x20
	mov	x3, x21
	bl	sub_1b8ed0
	mov	x0, x26
	bl	imp_objc_release
	add	x23, x23, #1
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #8
	csel	x8, x0, x27, lo
	cmp	x23, x8
	b.lo	L1b9084
	b	L1b91fc
L1b90dc:
	adrp	x8, #2551808
	ldr	x0, [x8, #2584]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1b9254
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	add	x3, sp, #248
	str	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b91fc
	mov	x9, #0
	ldr	x8, [sp, #128]
	ldr	x27, [x8]
	add	w23, w25, #1
	adrp	x8, #2531328
	mov	w10, #17
L1b9150:
	mov	x28, #0
	ldr	x24, [x8, #456]
	str	x9, [sp, #96]
	subs	x8, x10, x9
	csel	x22, xzr, x8, lo
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b916c:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1b9184
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1b9184:
	cmp	x22, x28
	b.eq	L1b91fc
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	mov	x2, x20
	mov	x3, x21
	bl	sub_1b8ed0
	mov	x0, x25
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L1b916c
	add	x2, sp, #112
	add	x3, sp, #248
	mov	x0, x19
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x9, [sp, #96]
	add	x9, x9, x28
	adrp	x8, #2531328
	mov	w10, #17
	cbnz	x0, L1b9150
L1b91fc:
	mov	x0, x19
	bl	imp_objc_release
L1b9204:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-104]
	adrp	x9, #2174976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1b9750
	add	sp, sp, #656
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1b9254:
	mov	x0, x19
	bl	imp_object_getClassName
	cbz	x0, L1b9204
	mov	x24, x0
	adrp	x1, #2015232
	add	x1, x1, #2351
	mov	w2, #3
	bl	imp_strncmp
	cbz	w0, L1b9344
	adrp	x1, #2015232
	add	x1, x1, #2339
	mov	x0, x24
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2355
	mov	x0, x24
	mov	w2, #4
	bl	imp_strncmp
	cbz	w0, L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2342
	mov	x0, x24
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2360
	mov	x0, x24
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	ldrb	w8, [x24]
	cmp	w8, #95
	b.eq	L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2363
	mov	x0, x24
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2366
	mov	x0, x24
	mov	w2, #3
	bl	imp_strncmp
	cbz	w0, L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2370
	mov	x0, x24
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	adrp	x1, #2015232
	add	x1, x1, #2373
	mov	x0, x24
	mov	w2, #6
	bl	imp_strncmp
	cbz	w0, L1b9204
L1b9344:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1b9204
	mov	x26, x0
	add	w8, w25, #1
	str	w8, [sp, #12]
	adrp	x25, #2015232
	add	x25, x25, #2345
	stp	x23, x22, [sp, #32]
L1b936c:
	adrp	x8, #2551808
	ldr	x0, [x8, #3864]
	mov	x1, x23
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.eq	L1b9204
	mov	x0, x26
	bl	imp_class_getName
	mov	x24, x0
	adrp	x1, #2015232
	add	x1, x1, #2339
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	mov	x0, x24
	adrp	x1, #2015232
	add	x1, x1, #2342
	mov	w2, #2
	bl	imp_strncmp
	cbz	w0, L1b9204
	str	wzr, [sp, #108]
	add	x1, sp, #108
	str	x26, [sp, #24]
	mov	x0, x26
	bl	imp_class_copyPropertyList
	mov	x26, x0
	ldr	w8, [sp, #108]
	cbz	w8, L1b9734
	mov	x27, #0
	adrp	x8, #2531328
	ldr	x9, [x8, #568]  // sel stringWithUTF8String:
	nop
	ldr	x8, [x8, #608]
	stp	x8, x9, [sp, #64]
	adrp	x8, #2527232
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x26, x8, [sp, #48]
	adrp	x8, #2527232
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #88]
	adrp	x8, #2547712
	ldr	x8, [x8, #2136]  // sel initWithBytes:length:encoding:
	str	x8, [sp]
	adrp	x8, #2527232
	ldr	x8, [x8, #2944]  // sel length
	str	x8, [sp, #16]
L1b9424:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #40
	b.hi	L1b9734
	ldr	x0, [x26, x27, lsl #3]
	bl	imp_property_getAttributes
	cbz	x0, L1b9724
	mov	x24, x0
	mov	x1, x25
	mov	w2, #2
	bl	imp_strncmp
	cbnz	w0, L1b9724
	str	x24, [sp, #80]
	ldr	x24, [x28, #2632]
	ldr	x0, [x26, x27, lsl #3]
	bl	imp_property_getName
	mov	x2, x0
	mov	x0, x24
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #208]
	add	x8, sp, #376
	adrp	x9, #2392064  // str "delegate"
	add	x10, x9, #384
	nop
	add	x9, x9, #1376
	stp	x10, x9, [x8]
	adrp	x9, #2285568  // str "view"
	add	x10, x9, #3456
	adrp	x9, #2392064  // str "controller"
	add	x9, x9, #1408
	stp	x10, x9, [x8, #16]
	adrp	x9, #2392064  // str "superclass"
	add	x10, x9, #1440
	adrp	x9, #2338816  // str "list"
	add	x9, x9, #32
	stp	x10, x9, [x8, #32]
	adrp	x9, #2392064  // str "array"
	add	x10, x9, #1472
	nop
	add	x9, x9, #1504
	stp	x10, x9, [x8, #48]
	adrp	x9, #2392064  // str "items"
	add	x10, x9, #352
	nop
	add	x9, x9, #1536
	stp	x10, x9, [x8, #64]
	adrp	x9, #2392064  // str "recommend"
	add	x10, x9, #1568
	nop
	add	x9, x9, #1600
	stp	x10, x9, [x8, #80]
	adrp	x9, #2392064  // str "history"
	add	x10, x9, #1632
	nop
	add	x9, x9, #1664
	stp	x10, x9, [x8, #96]
	adrp	x9, #2306048  // str "manager"
	add	x10, x9, #1216
	adrp	x9, #2392064  // str "service"
	add	x9, x9, #1696
	stp	x10, x9, [x8, #112]
	adrp	x8, #2551808
	ldr	x0, [x8, #2592]
	add	x2, sp, #376
	ldr	x1, [sp, #56]
	mov	w3, #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	add	x2, sp, #176
	sub	x3, x29, #232
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1b95fc
	ldr	x8, [sp, #192]
	ldr	x23, [x8]
L1b958c:
	mov	x22, #0
	adrp	x8, #2531328
	ldr	x28, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1b95a0:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1b95b8
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1b95b8:
	ldr	x8, [sp, #184]
	ldr	x2, [x8, x22, lsl #3]
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b966c
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	L1b95a0
	add	x2, sp, #176
	sub	x3, x29, #232
	mov	x0, x24
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x22, [sp, #40]
	cbnz	x0, L1b958c
L1b95fc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	adrp	x1, #2015232
	add	x1, x1, #2348
	bl	imp_strstr
	mov	x24, x0
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	mov	x25, x0
	cbz	x24, L1b968c
	add	x24, x24, #2
	mov	x0, x24
	mov	w1, #44
	bl	imp_strchr
	mov	x26, x0
	adrp	x28, #2551808
	ldr	x0, [x28, #2632]
	cbz	x26, L1b9694
	bl	imp_objc_alloc
	sub	x3, x26, x24
	ldr	x1, [sp]
	mov	x2, x24
	mov	w4, #4
	bl	imp_objc_msgSend
	b	L1b96a8
L1b966c:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldp	x23, x22, [sp, #32]
	adrp	x28, #2551808
	ldr	x26, [sp, #48]
	b	L1b9714
L1b968c:
	adrp	x28, #2551808
	b	L1b96b8
L1b9694:
	ldr	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1b96a8:
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x24
L1b96b8:
	mov	x0, x25
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	cbz	x0, L1b96e4
	mov	x0, x19
	mov	x1, x25
	bl	sub_1b45b0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L1b96e8
L1b96e4:
	mov	x24, #0
L1b96e8:
	ldr	x23, [sp, #32]
	ldr	x26, [sp, #48]
	mov	x0, x24
	ldr	w1, [sp, #12]
	mov	x2, x20
	mov	x3, x21
	bl	sub_1b8ed0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L1b9714:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	adrp	x25, #2015232
	add	x25, x25, #2345
L1b9724:
	add	x27, x27, #1
	ldr	w8, [sp, #108]
	cmp	x27, x8
	b.lo	L1b9424
L1b9734:
	mov	x0, x26
	bl	imp_free
	ldr	x0, [sp, #24]
	bl	imp_class_getSuperclass
	mov	x26, x0
	cbnz	x0, L1b936c
	b	L1b9204
L1b9750:
	bl	imp___stack_chk_fail

// @function 1b9754   
sub_1b9754:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #2551808
	ldr	x0, [x8, #3968]
	adrp	x8, #2539520
	ldr	x1, [x8, #2824]  // sel sharedPhotoLibrary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #2174976
	ldr	x21, [x21, #768]
	str	x21, [sp, #40]
	nop
	ldr	d8, #683680
	adr	x8, #148
	nop
	str	d8, [sp, #48]
	adrp	x9, #2174976
	add	x9, x9, #2368
	stp	x8, x9, [sp, #56]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x21, [sp]
	adr	x8, #196
	nop
	str	d8, [sp, #8]
	adrp	x9, #2260992
	add	x9, x9, #1488
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x8, #2539520
	ldr	x1, [x8, #2848]  // sel performChanges:completionHandler:
	add	x2, sp, #40
	mov	x3, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #144
	ret

// @function 1b9838   
sub_1b9838:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2551808
	ldr	x0, [x8, #3992]
	adrp	x8, #2543616
	ldr	x1, [x8, #936]  // sel creationRequestForAsset
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x3, [x19, #32]
	adrp	x8, #2543616
	ldr	x1, [x8, #944]  // sel addResourceWithType:data:options:
	mov	w2, #1
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1b9890   
sub_1b9890:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2174976
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #683384
	str	d0, [sp, #16]
	adr	x8, #108
	nop
	adrp	x9, #2240512
	add	x9, x9, #1152
	stp	x8, x9, [sp, #24]
	strb	w19, [sp, #56]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	stp	x0, x21, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2174976
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 1b993c   
sub_1b993c:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldrb	w8, [x0, #48]
	cbz	w8, L1b99c8
	ldr	x19, [x19, #32]
	adrp	x0, #2392064  // str "\u0421\u0442\u0438\u043a\u0435\u0440 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"
	add	x0, x0, #1120
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2392064  // str "\u0432 \u0433\u0430\u043b\u0435\u0440\u0435\u0435"
	add	x0, x0, #1152
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
L1b99c8:
	adrp	x8, #2551808
	ldr	x0, [x8, #2560]
	ldr	x8, [x19, #40]
	adrp	x9, #2527232
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2392064  // str "sticker save failed: %@"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2539520
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	adrp	x2, #2392064  // str "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0441\u0442\u0438\u043a\u0435\u0440"
	add	x2, x2, #1824
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_msgSend

// @function 1b9a14   
sub_1b9a14:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	sub	x8, x1, #3
	cmp	x8, #1
	b.hi	L1b9a40
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	br	x1
L1b9a40:
	adrp	x8, #2174976
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #682992
	adr	x8, #72
	nop
	str	d0, [sp, #16]
	adrp	x9, #2174976
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x0, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #2174976
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 1b9a9c   
sub_1b9a9c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	adrp	x0, #2392064  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0433\u0430\u043b\u0435\u0440\u0435\u0435"
	add	x0, x0, #1888
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1b9ae8   
sub_1b9ae8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2551808
	ldr	x0, [x8, #2568]
	adrp	x8, #2527232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2285568  // str "feed.noRepeats"
	add	x2, x2, #4064
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L1b9c7c
	mov	x0, x19
	bl	sub_1b9c94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1b9c74
	adrp	x23, #4780032
	ldr	x0, [x23, #2128]
	cbnz	x0, L1b9ba8
	adrp	x8, #2551808
	ldr	x0, [x8, #2784]
	adrp	x8, #2527232
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #2128]
	str	x0, [x23, #2128]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #2128]
L1b9ba8:
	adrp	x8, #2531328
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2128]
	adrp	x8, #2527232
	ldr	x22, [x8, #3936]  // sel addObject:
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2128]
	adrp	x8, #2527232
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cmp	x0, #5
	b.lo	L1b9c00
	ldr	x0, [x23, #2128]
	adrp	x8, #2531328
	ldr	x1, [x8, #1032]  // sel removeObjectAtIndex:
	mov	x2, #0
	bl	imp_objc_msgSend
L1b9c00:
	bl	sub_1b9dc4
	adrp	x23, #4780032
	ldr	x0, [x23, #2136]
	adrp	x8, #2527232
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1b9c74
	ldr	x0, [x23, #2136]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [x23, #2136]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	w8, #5001
	cmp	x0, x8
	b.lo	L1b9c74
	ldr	x22, [x23, #2136]
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x8, #-5000
	add	x3, x0, x8
	adrp	x8, #2531328
	ldr	x1, [x8, #368]  // sel removeObjectsInRange:
	mov	x0, x22
	mov	x2, #0
	bl	imp_objc_msgSend
L1b9c74:
	mov	x0, x20
	bl	imp_objc_release
L1b9c7c:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1b9c94   
sub_1b9c94:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2531328
	ldr	x21, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2363392  // str "awemeId"
	add	x2, x2, #1728
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, L1b9cf4
L1b9cd4:
	adrp	x2, #2392064  // str "awemeID"
	add	x2, x2, #1920
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L1b9cf4:
	adrp	x8, #2551808
	ldr	x0, [x8, #2632]
	adrp	x8, #2527232
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1b9d2c
	mov	x0, x20
	bl	imp_objc_retain
	b	L1b9d60
L1b9d2c:
	adrp	x8, #2531328
	ldr	x21, [x8, #936]  // sel stringValue
	adrp	x8, #2527232
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L1b9d68
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1b9d60:
	mov	x21, x0
	b	L1b9d6c
L1b9d68:
	mov	x21, #0
L1b9d6c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L1b9dbc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x20, #0
	b	L1b9cf4
	cmp	w1, #1
	b.ne	L1b9dbc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1b9cd4
L1b9dbc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1b9dc4   
sub_1b9dc4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x21, #4780032
	ldr	x8, [x21, #2136]
	cbz	x8, L1b9df0
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1b9df0:
	adrp	x8, #2551808
	ldr	x0, [x8, #2904]
	adrp	x8, #2531328
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #1944]  // sel arrayForKey:
	adrp	x2, #2392064  // str "cld.feed.seen"
	add	x2, x2, #1952
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2551808
	ldr	x19, [x8, #3936]
	nop
	ldr	x0, [x8, #2592]
	adrp	x8, #2527232
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2174976
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x2, x20, x8, ne
	adrp	x8, #2539520
	ldr	x1, [x8, #4040]  // sel orderedSetWithArray:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #2136]
	str	x0, [x21, #2136]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1b9eb8   
sub_1b9eb8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbz	w0, #0, L1b9ee0
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1b9ee0:
	adrp	x0, #2015232
	add	x0, x0, #2553
	bl	imp_objc_getClass
	adrp	x8, #2547712
	ldr	x19, [x8, #2144]  // sel setAwemeList:
	adr	x2, #364
	nop
	adrp	x3, #4780032
	add	x3, x3, #2144
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2015232
	add	x0, x0, #2575
	bl	imp_objc_getClass
	adr	x2, #416
	nop
	adrp	x3, #4780032
	add	x3, x3, #2152
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2015232
	add	x0, x0, #2600
	bl	imp_objc_getClass
	adr	x2, #500
	nop
	adrp	x3, #4780032
	add	x3, x3, #2160
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #1593344
	add	x0, x0, #3913
	bl	imp_objc_getClass
	adrp	x8, #2547712
	ldr	x1, [x8, #2152]  // sel initWithDictionary:error:
	adr	x2, #576
	nop
	adrp	x3, #4780032
	add	x3, x3, #2168
	bl	imp_MSHookMessageEx
	adrp	x0, #2015232
	add	x0, x0, #2626
	bl	imp_objc_getClass
	adrp	x8, #2547712
	ldr	x1, [x8, #2160]  // sel setNoticeList:
	adr	x2, #2192
	nop
	adrp	x3, #4780032
	add	x3, x3, #2176
	bl	imp_MSHookMessageEx
	adrp	x0, #1994752
	add	x0, x0, #3547
	bl	imp_objc_getClass
	adrp	x8, #2543616
	ldr	x1, [x8, #3592]  // sel containerWillDisplay
	adr	x2, #2688
	nop
	adrp	x3, #4780032
	add	x3, x3, #2184
	bl	imp_MSHookMessageEx
	adrp	x8, #2551808
	ldr	x0, [x8, #2616]
	adrp	x8, #2527232
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2174976
	ldr	x8, [x8, #392]
	ldr	x20, [x8]
	adrp	x8, #2551808
	ldr	x0, [x8, #2984]
	adrp	x8, #2527232
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2256896
	add	x5, x5, #1536
	mov	x0, x19
	mov	x2, x20
	mov	x3, #0
	mov	x4, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1ba060   
sub_1ba060:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4775936
	ldr	x22, [x8, #2144]
	mov	x0, x2
	bl	sub_1bab58
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blr	x22
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1ba0b8   
sub_1ba0b8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4775936
	ldr	x23, [x8, #2152]
	mov	x0, x2
	bl	sub_1bab58
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_1bc45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x23
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1ba130   
sub_1ba130:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #4775936
	ldr	x23, [x8, #2160]
	mov	x0, x2
	bl	sub_1bab58
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	sub_1bc45c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	blr	x23
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1ba1a8   
sub_1ba1a8:
	sub	sp, sp, #432
	stp	x28, x27, [sp, #336]
	stp	x26, x25, [sp, #352]
	stp	x24, x23, [sp, #368]
	stp	x22, x21, [sp, #384]
	stp	x20, x19, [sp, #400]
	stp	x29, x30, [sp, #416]
	add	x29, sp, #416
	mov	x19, x3
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #2170880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #4775936
	ldr	x22, [x8, #2168]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x1, x20
	mov	x2, x23
	mov	x3, x19
	blr	x22
	mov	x11, x0
	cbz	x0, L1ba7ac
	stp	x23, x11, [sp, #40]
	str	x21, [sp, #32]
	adrp	x8, #2547712
	ldr	x0, [x8, #2568]
	adrp	x8, #2523136
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2523136
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2265088  // str "feature.hideAds"
	add	x2, x2, #480
	str	x0, [sp, #24]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1ba70c
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	adrp	x8, #2547712
	ldr	x0, [x8, #2584]
	adrp	x8, #2523136
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	ldr	x0, [sp, #72]
	str	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L1ba704
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	adrp	x8, #2387968  // str "short_drama_info"
	add	x8, x8, #3232
	adrp	x9, #2387968  // str "shortDramaInfo"
	add	x9, x9, #3264
	stp	x8, x9, [sp, #144]
	adrp	x8, #2387968  // str "playlet_info"
	add	x8, x8, #3296
	adrp	x9, #2387968  // str "drama_info"
	add	x9, x9, #3328
	stp	x8, x9, [sp, #160]
	adrp	x8, #2387968  // str "pine_drama_info"
	add	x8, x8, #3360
	adrp	x9, #2387968  // str "minis_info"
	add	x9, x9, #3392
	stp	x8, x9, [sp, #176]
	adrp	x8, #2547712
	ldr	x0, [x8, #2592]
	adrp	x8, #2523136
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #144
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #192
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2527232
	cbz	x0, L1ba444
	ldr	x8, [sp, #96]
	ldr	x25, [x8]
	adrp	x8, #2527232
	adrp	x10, #2523136
L1ba340:
	mov	x21, #0
	ldr	x26, [x9, #456]
	ldr	x28, [x8, #3832]
	ldr	x23, [x10, #3520]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L1ba358:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1ba370
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1ba370:
	ldr	x8, [sp, #88]
	ldr	x2, [x8, x21, lsl #3]
	ldr	x0, [sp, #72]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L1ba404
	adrp	x8, #2547712
	ldr	x0, [x8, #3320]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x20, x0
	b.eq	L1ba3fc
	mov	x19, x0
	adrp	x8, #2547712
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1ba480
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x24, L1ba404
	b	L1ba488
L1ba3fc:
	mov	x0, x20
	bl	imp_objc_release
L1ba404:
	mov	x0, x20
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L1ba358
	add	x2, sp, #80
	add	x3, sp, #192
	mov	x0, x27
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2527232
	adrp	x8, #2527232
	adrp	x10, #2523136
	cbnz	x0, L1ba340
	b	L1ba448
L1ba444:
	ldr	x26, [x9, #456]
L1ba448:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #2387968  // str "anchors"
	add	x2, x2, #3424
	ldr	x0, [sp, #72]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1bbd3c
	cbz	w0, L1ba598
	mov	x0, x20
	b	L1ba494
L1ba480:
	mov	x0, x19
	bl	imp_objc_release
L1ba488:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x27
L1ba494:
	bl	imp_objc_release
L1ba498:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L1ba4a8:
	adrp	x8, #4775936
	ldr	w9, [x8, #2212]
	add	w10, w9, #1
	str	w10, [x8, #2212]
	cmp	w9, #4
	b.gt	L1ba75c
	adrp	x8, #2547712
	ldr	x27, [x8, #2560]
	adrp	x2, #2334720  // str "author"
	add	x2, x2, #448
	ldr	x0, [sp, #72]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2547712
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L1ba550
	adrp	x2, #2334720  // str "author"
	add	x2, x2, #448
	ldr	x0, [sp, #72]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2342912  // str "unique_id"
	add	x2, x2, #4064
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w21, #1
	b	L1ba55c
L1ba550:
	mov	w21, #0
	adrp	x19, #2269184  // str "?"
	add	x19, x19, #1152
L1ba55c:
	adrp	x8, #2523136
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #2387968  // str "dropped TikTok series/drama promo at parse (author %@)"
	add	x2, x2, #3168
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	w21, L1ba58c
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L1ba58c:
	mov	x0, x23
	bl	imp_objc_release
	b	L1ba75c
L1ba598:
	adrp	x2, #2387968  // str "anchor_info"
	add	x2, x2, #3456
	ldr	x0, [sp, #72]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_1bbd3c
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w19, #0, L1ba498
	adrp	x2, #2334720  // str "author"
	add	x2, x2, #448
	ldr	x0, [sp, #72]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2547712
	ldr	x0, [x8, #2584]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L1ba63c
	adrp	x2, #2342912  // str "unique_id"
	add	x2, x2, #4064
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1ba640
L1ba63c:
	mov	x23, #0
L1ba640:
	adrp	x8, #2547712
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L1ba6f4
	adrp	x8, #4775936
	ldr	x8, [x8, #2200]
	cmn	x8, #1
	b.ne	L1ba774
L1ba674:
	adrp	x8, #4775936
	ldr	x0, [x8, #2192]
	adrp	x8, #2527232
	ldr	x20, [x8, #608]  // sel lowercaseString
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x19
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	tbnz	w20, #0, L1ba4a8
	b	L1ba714
L1ba6f4:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L1ba704:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L1ba70c:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L1ba714:
	ldr	x0, [sp, #48]
	bl	sub_1bb694
	ldp	x21, x23, [sp, #32]
	ldr	x11, [sp, #48]
	cbz	w0, L1ba7ac
	adrp	x8, #4775936
	ldr	w9, [x8, #2216]
	add	w10, w9, #1
	str	w10, [x8, #2216]
	cmp	w9, #4
	b.gt	L1ba76c
	adrp	x8, #2547712
	ldr	x0, [x8, #2560]
	adrp	x8, #2523136
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2387968  // str "dropped a feed item at parse (ad/LIVE/AI)"
	add	x2, x2, #3200
	bl	imp_objc_msgSend
L1ba75c:
	mov	x19, #0
	ldp	x21, x23, [sp, #32]
	ldr	x11, [sp, #48]
	b	L1ba7c0
L1ba76c:
	mov	x19, #0
	b	L1ba7c0
L1ba774:
	adrp	x0, #4775936
	add	x0, x0, #2200
	adrp	x1, #2256896
	add	x1, x1, #1568
	bl	imp_dispatch_once
	b	L1ba674
	b	L1ba794
	b	L1ba794
L1ba794:
	cmp	w1, #1
	b.ne	L1ba818
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldp	x21, x23, [sp, #32]
	ldr	x11, [sp, #48]
L1ba7ac:
	mov	x0, x11
	mov	x19, x11
	bl	imp_objc_retain
	mov	x11, x19
	mov	x19, x0
L1ba7c0:
	mov	x0, x11
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2170880
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1ba814
	mov	x0, x19
	ldp	x29, x30, [sp, #416]
	ldp	x20, x19, [sp, #400]
	ldp	x22, x21, [sp, #384]
	ldp	x24, x23, [sp, #368]
	ldp	x26, x25, [sp, #352]
	ldp	x28, x27, [sp, #336]
	add	sp, sp, #432
	ret
L1ba814:
	bl	imp___stack_chk_fail
L1ba818:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1ba820   
sub_1ba820:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x1
	mov	x20, x0
	mov	x0, x2
	bl	imp_objc_retain
	adrp	x8, #4775936
	ldr	x28, [x8, #2176]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2547712
	ldr	x0, [x8, #2568]
	adrp	x8, #2523136
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2523136
	ldr	x26, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2306048  // str "notices.hideLikes"
	add	x2, x2, #1696
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x2, #2306048  // str "notices.hideComments"
	add	x2, x2, #1792
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x24, x0
	adrp	x2, #2306048  // str "notices.hideFollows"
	add	x2, x2, #1920
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x2, #2306048  // str "notices.hideMentions"
	add	x2, x2, #2016
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x26, x0
	tbnz	w23, #0, L1ba8f4
	tbnz	w24, #0, L1ba8f4
	tbnz	w25, #0, L1ba8f4
	cbz	w26, L1ba9c8
L1ba8f4:
	adrp	x8, #2547712
	ldr	x0, [x8, #2592]
	adrp	x8, #2523136
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	w0, L1ba9c8
	adrp	x8, #2523136
	ldr	x27, [x8, #3520]  // sel count
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1ba9c8
	adrp	x8, #2170880
	ldr	x8, [x8, #760]
	str	x8, [sp, #8]
	nop
	ldr	d0, #679336
	str	d0, [sp, #16]
	adr	x8, #9196
	nop
	adrp	x9, #2256896
	add	x9, x9, #1600
	stp	x8, x9, [sp, #24]
	strb	w23, [sp, #40]
	strb	w24, [sp, #41]
	strb	w25, [sp, #42]
	strb	w26, [sp, #43]
	adrp	x8, #2543616
	ldr	x1, [x8, #2200]  // sel indexesOfObjectsPassingTest:
	add	x2, sp, #8
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	x0, L1baa20
	adrp	x8, #2527232
	ldr	x1, [x8, #680]  // sel mutableCopy
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2543616
	ldr	x1, [x8, #2208]  // sel removeObjectsAtIndexes:
	mov	x2, x24
	bl	imp_objc_msgSend
	b	L1baa2c
L1ba9c8:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
L1ba9d4:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_autorelease
	mov	x0, x20
	mov	x1, x19
	mov	x2, x23
	blr	x28
	mov	x0, x21
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	b	imp_objc_release
L1baa20:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
L1baa2c:
	mov	x0, x24
	bl	imp_objc_release
	b	L1ba9d4

// @function 1baa38   
sub_1baa38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4775936
	ldr	x8, [x8, #2184]
	blr	x8
	adrp	x8, #2527232
	ldr	x20, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2347008  // str "viewModel"
	add	x2, x2, #3584
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #2281472  // str "model"
	add	x2, x2, #2880
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_1b9ae8
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1baac4   
sub_1baac4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x20, #4775936
	ldr	x8, [x20, #2136]
	cbz	x8, L1bab4c
	adrp	x8, #2547712
	ldr	x0, [x8, #2904]
	adrp	x8, #2527232
	ldr	x1, [x8, #496]  // sel standardUserDefaults
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, #2136]
	adrp	x8, #2523136
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2387968  // str "cld.feed.seen"
	add	x3, x3, #1952
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1bab4c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1bab58   
sub_1bab58:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1472
	adrp	x8, #2170880
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	str	x0, [sp, #112]
	adrp	x25, #2547712
	ldr	x0, [x25, #2568]
	adrp	x8, #2523136
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	ldr	x0, [x25, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2523136
	ldr	x19, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2265088  // str "feature.hashtagFilter"
	add	x2, x2, #2560
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x26, #2547712
	adrp	x24, #2523136
	adrp	x23, #2523136
	cbz	w22, L1bac7c
	ldr	x0, [x25, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2265088  // str "feed.hashtags"
	add	x2, x2, #2592
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x26, #2592]
	ldr	x1, [x24, #2928]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x23, #2936]
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1bac84
	adrp	x8, #2523136
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x20, eq
	b	L1bac88
L1bac7c:
	str	xzr, [sp, #56]
	b	L1bac98
L1bac84:
	mov	x0, #0
L1bac88:
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_release
L1bac98:
	adrp	x2, #2265088  // str "feature.hideAds"
	add	x2, x2, #480
	ldr	x0, [sp, #16]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x20, [sp, #112]
	tbnz	w0, #0, L1bacec
	adrp	x2, #2265088  // str "feature.hideLive"
	add	x2, x2, #512
	ldr	x0, [sp, #16]
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bacec
	adrp	x2, #2265088  // str "feature.hideAI"
	add	x2, x2, #544
	ldr	x0, [sp, #16]
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp, #56]
	cbnz	x8, L1bacec
	tbz	w0, #0, L1bb5f4
L1bacec:
	adrp	x8, #2547712
	ldr	x0, [x8, #2592]
	ldr	x1, [x24, #2928]
	str	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x23, #2936]
	mov	x0, x20
	str	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbz	w0, L1bb5f4
	adrp	x8, #2523136
	ldr	x21, [x8, #3520]  // sel count
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L1bb5f4
	adrp	x0, #1589248
	add	x0, x0, #3913
	bl	imp_objc_getClass
	str	x0, [sp, #104]
	adrp	x8, #2547712
	ldr	x19, [x8, #2784]
	mov	x0, x20
	str	x21, [sp, #8]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #288]  // sel arrayWithCapacity:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #256
	add	x3, sp, #648
	str	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bb604
	stp	x19, xzr, [sp, #64]
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	str	x8, [sp, #96]
L1badc0:
	mov	x10, #0
	adrp	x8, #2527232
	ldr	x9, [x8, #1528]  // sel set
	adrp	x8, #2523136
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	stp	x9, x8, [sp, #24]
	adrp	x8, #2523136
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #88]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #120]
L1badf0:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #96]
	cmp	x8, x9
	b.eq	L1bae14
	ldr	x0, [sp, #64]
	mov	x19, x10
	bl	imp_objc_enumerationMutation
	mov	x10, x19
L1bae14:
	ldr	x8, [sp, #264]
	str	x10, [sp, #128]
	ldr	x19, [x8, x10, lsl #3]
	mov	x0, x19
	ldr	x1, [sp, #248]
	ldr	x2, [sp, #104]
	bl	imp_objc_msgSend
	cbz	w0, L1bb564
	mov	x0, x19
	bl	sub_1bb694
	tbnz	w0, #0, L1bb554
	ldr	x8, [sp, #56]
	cbz	x8, L1bb564
	str	x19, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #208]
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #2547712
	ldr	x0, [x8, #3096]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #576]
	stp	q0, q0, [sp, #608]
	adrp	x8, #2387968  // str "textExtras"
	add	x9, x8, #2912
	nop
	add	x8, x8, #2944
	stp	x9, x8, [x29, #-240]
	adrp	x20, #2547712
	ldr	x0, [x20, #2592]
	sub	x2, x29, #240
	ldr	x1, [sp, #32]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #576
	sub	x3, x29, #224
	str	x0, [sp, #184]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bb134
	ldr	x8, [sp, #592]
	ldr	x22, [x8]
	str	x22, [sp, #160]
L1baee8:
	mov	x23, #0
	adrp	x8, #2523136
	ldr	x26, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #2527232
	ldr	x8, [x8, #1664]  // sel valueForKey:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	stp	x24, x8, [sp, #168]
L1baf08:
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1baf20
	ldr	x0, [sp, #184]
	bl	imp_objc_enumerationMutation
L1baf20:
	ldr	x8, [sp, #584]
	ldr	x19, [x8, x23, lsl #3]
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x0, [sp, #208]
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1baf64
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #176]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L1baf68
L1baf64:
	mov	x19, #0
L1baf68:
	ldr	x0, [x20, #2592]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bb104
	movi	v0.16b, #0
	stp	q0, q0, [sp, #544]
	stp	q0, q0, [sp, #512]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	add	x2, sp, #512
	add	x3, sp, #1184
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x19, x23, [sp, #192]
	cbz	x0, L1bb0f4
	ldr	x8, [sp, #528]
	ldr	x22, [x8]
L1bafc4:
	mov	x24, #0
	adrp	x8, #2527232
	ldr	x27, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2523136
	ldr	x19, [x8, #2944]  // sel length
	adrp	x8, #2527232
	ldr	x8, [x8, #608]  // sel lowercaseString
	str	x8, [sp, #224]
	adrp	x8, #2523136
	ldr	x25, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1baff4:
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1bb00c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1bb00c:
	ldr	x8, [sp, #520]
	ldr	x23, [x8, x24, lsl #3]
	adrp	x0, #2383872  // str "hashtagName"
	add	x0, x0, #2976
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1bb058
	mov	x0, x23
	mov	x1, x27
	adrp	x2, #2383872  // str "hashtagName"
	add	x2, x2, #2976
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1bb05c
L1bb058:
	mov	x23, #0
L1bb05c:
	adrp	x8, #2543616
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	cbz	w0, L1bb0c0
	mov	x0, x23
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L1bb0c0
	mov	x0, x23
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #232]
	mov	x1, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1bb0c0:
	mov	x0, x23
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x28, x24
	adrp	x20, #2543616
	b.ne	L1baff4
	add	x2, sp, #512
	add	x3, sp, #1184
	mov	x0, x21
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bafc4
L1bb0f4:
	mov	x0, x21
	bl	imp_objc_release
	ldp	x22, x24, [sp, #160]
	ldp	x19, x23, [sp, #192]
L1bb104:
	mov	x0, x19
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x24
	b.ne	L1baf08
	add	x2, sp, #576
	sub	x3, x29, #224
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1baee8
L1bb134:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
	adrp	x8, #2383872  // str "descriptionString"
	add	x8, x8, #3008
	str	x8, [sp, #1032]
	adrp	x8, #2285568  // str "desc"
	add	x8, x8, #4032
	str	x8, [sp, #1040]
	adrp	x8, #2383872  // str "itemTitle"
	add	x8, x8, #3040
	str	x8, [sp, #1048]
	ldr	x0, [x20, #2592]
	add	x2, sp, #1032
	ldr	x1, [sp, #32]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #448
	add	x3, sp, #1056
	str	x0, [sp, #192]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bb428
	ldr	x8, [sp, #464]
	ldr	x20, [x8]
	str	x20, [sp, #136]
L1bb1b0:
	mov	x22, #0
	adrp	x8, #2519040
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #2523136
	ldr	x9, [x8, #1664]  // sel valueForKey:
	nop
	ldr	x8, [x8, #608]
	stp	x8, x9, [sp, #176]
	adrp	x8, #2519040
	ldr	x9, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
	nop
	ldr	x8, [x8, #3896]
	stp	x8, x9, [sp, #160]
	stp	x24, x23, [sp, #144]
L1bb1f0:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1bb208
	ldr	x0, [sp, #192]
	bl	imp_objc_enumerationMutation
L1bb208:
	ldr	x8, [sp, #456]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x0, [sp, #208]
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1bb24c
	ldr	x0, [sp, #208]
	ldr	x1, [sp, #184]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	b	L1bb250
L1bb24c:
	mov	x26, #0
L1bb250:
	adrp	x8, #2543616
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bb3f8
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	mov	x0, x26
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2543616
	ldr	x0, [x8, #2736]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	ldr	x1, [sp, #160]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	add	x2, sp, #384
	add	x3, sp, #904
	mov	x0, x25
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x26, [sp, #200]
	str	x22, [sp, #224]
	cbz	x0, L1bb3e0
	ldr	x8, [sp, #400]
	ldr	x22, [x8]
L1bb30c:
	mov	x24, #0
	adrp	x8, #2523136
	ldr	x27, [x8, #520]  // sel hasPrefix:
	adrp	x8, #2519040
	ldr	x28, [x8, #2944]  // sel length
	adrp	x8, #2523136
	ldr	x19, [x8, #544]  // sel substringFromIndex:
	adrp	x8, #2519040
	ldr	x21, [x8, #3936]  // sel addObject:
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1bb338:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1bb350
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1bb350:
	ldr	x8, [sp, #392]
	ldr	x23, [x8, x24, lsl #3]
	mov	x0, x23
	mov	x1, x27
	adrp	x2, #2285568  // str "#"
	add	x2, x2, #384
	bl	imp_objc_msgSend
	cbz	w0, L1bb3b8
	mov	x0, x23
	mov	x1, x28
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.lo	L1bb3b8
	mov	x0, x23
	mov	x1, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #232]
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1bb3b8:
	add	x24, x24, #1
	cmp	x26, x24
	b.ne	L1bb338
	add	x2, sp, #384
	add	x3, sp, #904
	mov	x0, x25
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bb30c
L1bb3e0:
	mov	x0, x25
	bl	imp_objc_release
	ldp	x20, x24, [sp, #136]
	ldr	x22, [sp, #224]
	ldr	x23, [sp, #152]
	ldr	x26, [sp, #200]
L1bb3f8:
	mov	x0, x26
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x22, x24
	b.ne	L1bb1f0
	add	x2, sp, #448
	add	x3, sp, #1056
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bb1b0
L1bb428:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	b	L1bb47c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
	b	L1bb46c
L1bb46c:
	cmp	w1, #1
	b.ne	L1bb68c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1bb47c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #320
	add	x3, sp, #776
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bb520
	ldr	x8, [sp, #336]
	ldr	x20, [x8]
L1bb4b4:
	mov	x22, #0
	adrp	x8, #2519040
	ldr	x21, [x8, #3928]  // sel containsObject:
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L1bb4c8:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1bb4e0
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1bb4e0:
	ldr	x8, [sp, #328]
	ldr	x2, [x8, x22, lsl #3]
	ldr	x0, [sp, #232]
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bb528
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	L1bb4c8
	add	x2, sp, #320
	add	x3, sp, #776
	mov	x0, x19
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bb4b4
L1bb520:
	mov	w20, #0
	b	L1bb52c
L1bb528:
	mov	w20, #1
L1bb52c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x19, [sp, #48]
	cbz	w20, L1bb564
L1bb554:
	ldr	x8, [sp, #72]
	add	x8, x8, #1
	str	x8, [sp, #72]
	b	L1bb570
L1bb564:
	ldp	x0, x1, [sp, #80]
	mov	x2, x19
	bl	imp_objc_msgSend
L1bb570:
	ldp	x8, x10, [sp, #120]
	add	x10, x10, #1
	cmp	x10, x8
	ldr	x20, [sp, #112]
	b.ne	L1badf0
	add	x2, sp, #256
	add	x3, sp, #648
	ldr	x0, [sp, #64]
	ldr	x1, [sp, #216]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1badc0
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	cbz	x8, L1bb614
	ldr	x21, [sp, #80]
	mov	x0, x21
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	ldr	x19, [sp, #64]
	cbz	x0, L1bb61c
	adrp	x8, #2543616
	ldr	x0, [x8, #2560]
	adrp	x8, #2519040
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x8, [sp, #72]
	str	x8, [sp]
	adrp	x2, #2383872  // str "hid %lu ad / LIVE / AI / hashtag item(s) from feed"
	add	x2, x2, #1984
	bl	imp_objc_msgSend
	mov	x19, x21
	b	L1bb61c
L1bb5f4:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	b	L1bb630
L1bb604:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x21, [sp, #80]
	b	L1bb61c
L1bb614:
	ldr	x21, [sp, #80]
	ldr	x19, [sp, #64]
L1bb61c:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
L1bb630:
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-96]
	adrp	x9, #2166784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bb688
	add	sp, sp, #1472
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1bb688:
	bl	imp___stack_chk_fail
L1bb68c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1bb694   
sub_1bb694:
	sub	sp, sp, #368
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #2166784
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2543616
	ldr	x0, [x8, #2568]
	adrp	x8, #2519040
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2519040
	ldr	x21, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2260992  // str "feature.hideAds"
	add	x2, x2, #480
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bba90
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2539520
	ldr	x1, [x8, #2168]  // sel isAds
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bbae4
	adrp	x0, #2007040
	add	x0, x0, #2731
	bl	imp_sel_registerName
	mov	x24, x0
	adrp	x8, #2519040
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L1bb760
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bbae4
L1bb760:
	adrp	x8, #2539520
	ldr	x1, [x8, #2176]  // sel promoteTagInfo
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2007040
	add	x0, x0, #2748
	bl	imp_sel_registerName
	mov	x25, x0
	mov	x0, x24
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L1bb7b0
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bba6c
L1bb7b0:
	mov	x0, x24
	bl	imp_objc_release
L1bb7b8:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	adrp	x8, #2383872  // str "i18nAnchors"
	add	x8, x8, #2016
	stp	q0, q0, [sp, #64]
	adrp	x9, #2383872  // str "anchorInfo"
	add	x9, x9, #2048
	adrp	x10, #2383872  // str "anchorModel"
	add	x10, x10, #2080
	stp	x8, x9, [sp, #104]
	str	x10, [sp, #120]
	adrp	x8, #2543616
	ldr	x0, [x8, #2592]
	adrp	x8, #2519040
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	w3, #3
	stp	x21, x19, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #128
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bb924
	ldr	x8, [sp, #48]
	ldr	x25, [x8]
	adrp	x8, #2519040
	adrp	x9, #2523136
L1bb854:
	mov	x19, #0
	ldr	x23, [x8, #2832]
	ldr	x26, [x9, #1664]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L1bb868:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1bb880
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1bb880:
	ldr	x8, [sp, #40]
	ldr	x27, [x8, x19, lsl #3]
	mov	x0, x27
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1bb8d4
	mov	x0, x22
	mov	x1, x26
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	sub_1bbd3c
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbnz	w28, #0, L1bb908
L1bb8d4:
	add	x19, x19, #1
	cmp	x21, x19
	b.ne	L1bb868
	add	x2, sp, #32
	add	x3, sp, #128
	mov	x0, x24
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2519040
	adrp	x9, #2523136
	cbnz	x0, L1bb854
	b	L1bb92c
L1bb908:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	w23, #1
	ldr	x19, [sp, #16]
	b	L1bbc54
L1bb924:
	adrp	x8, #2519040
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
L1bb92c:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2539520
	ldr	x2, [x8, #2184]  // sel author
	mov	x0, x22
	mov	x1, x23
	ldp	x21, x19, [sp, #8]
	bl	imp_objc_msgSend
	cbz	w0, L1bb9c0
	adrp	x8, #2523136
	ldr	x25, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2330624  // str "author"
	add	x2, x2, #448
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1bb9cc
	adrp	x0, #2338816  // str "uniqueID"
	add	x0, x0, #4032
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L1bb9cc
	adrp	x2, #2338816  // str "uniqueID"
	add	x2, x2, #4032
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L1bb9d0
L1bb9c0:
	mov	x23, #0
	mov	x24, #0
	b	L1bb9d0
L1bb9cc:
	mov	x23, #0
L1bb9d0:
	adrp	x8, #2543616
	ldr	x0, [x8, #2632]
	adrp	x8, #2519040
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	w0, L1bba78
	adrp	x8, #4771840
	ldr	x8, [x8, #2200]
	cmn	x8, #1
	b.ne	L1bbca0
L1bba0c:
	adrp	x8, #4771840
	ldr	x0, [x8, #2192]
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	tbz	w27, #0, L1bba78
	mov	x0, x23
	bl	imp_objc_release
L1bba6c:
	mov	x0, x24
	bl	imp_objc_release
	b	L1bbae4
L1bba78:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L1bba88:
	mov	x0, x22
	bl	imp_objc_release
L1bba90:
	adrp	x2, #2260992  // str "feature.hideLive"
	add	x2, x2, #512
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bbb6c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2539520
	ldr	x24, [x8, #2192]  // sel isLive
	adrp	x8, #2519040
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L1bbaf4
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L1bbaf4
L1bbae4:
	mov	x0, x22
	bl	imp_objc_release
L1bbaec:
	mov	w23, #1
	b	L1bbc54
L1bbaf4:
	adrp	x8, #2523136
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2383872  // str "awemeType"
	add	x2, x2, #2784
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2519040
	ldr	x25, [x8, #2824]  // sel integerValue
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bbb5c
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #101
	b.eq	L1bbaec
	b	L1bbb6c
L1bbb5c:
	mov	x0, x24
	bl	imp_objc_release
L1bbb64:
	mov	x0, x22
	bl	imp_objc_release
L1bbb6c:
	adrp	x2, #2260992  // str "feature.hideAI"
	add	x2, x2, #544
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bbbf0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2523136
	ldr	x23, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2383872  // str "aigcInfoModel"
	add	x2, x2, #2816
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L1bbbf8
	adrp	x2, #2383872  // str "createByAI"
	add	x2, x2, #2848
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bbc00
	mov	w23, #1
	b	L1bbc3c
L1bbbf0:
	mov	w23, #0
	b	L1bbc54
L1bbbf8:
	mov	w23, #0
	b	L1bbc44
L1bbc00:
	adrp	x2, #2383872  // str "aigcLabelType"
	add	x2, x2, #2880
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #2824]  // sel integerValue
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w23, gt
	mov	x0, x25
	bl	imp_objc_release
L1bbc3c:
	mov	x0, x24
	bl	imp_objc_release
L1bbc44:
	mov	x0, x22
	bl	imp_objc_release
L1bbc4c:
	mov	x0, x21
	bl	imp_objc_release
L1bbc54:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2166784
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bbcb8
	mov	x0, x23
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	add	sp, sp, #368
	ret
L1bbca0:
	adrp	x0, #4771840
	add	x0, x0, #2200
	adrp	x1, #2252800
	add	x1, x1, #1568
	bl	imp_dispatch_once
	b	L1bba0c
L1bbcb8:
	bl	imp___stack_chk_fail
	b	L1bbd1c
	b	L1bbd1c
	b	L1bbd08
	b	L1bbd1c
	b	L1bbd1c
	b	L1bbcdc
	b	L1bbd08
	b	L1bbd08
L1bbcdc:
	cmp	w1, #1
	b.ne	L1bbd34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1bbb64
	cmp	w1, #1
	b.ne	L1bbd34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	w23, #0
	b	L1bbc4c
L1bbd08:
	cmp	w1, #1
	b.ne	L1bbd34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1bb7b8
L1bbd1c:
	cmp	w1, #1
	b.ne	L1bbd34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldp	x21, x19, [sp, #8]
	b	L1bba88
L1bbd34:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1bbd3c   
sub_1bbd3c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #912
	adrp	x8, #2166784
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x23, #2543616
	ldr	x0, [x23, #2592]
	adrp	x8, #2519040
	ldr	x26, [x8, #2928]  // sel class
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2519040
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bbdb0
	mov	x0, x20
	b	L1bbde8
L1bbdb0:
	cbz	x20, L1bbddc
	str	x20, [sp, #680]
	ldr	x0, [x23, #2592]
	adrp	x8, #2519040
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #680
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1bbdec
L1bbddc:
	adrp	x8, #2166784
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
L1bbde8:
	bl	imp_objc_retain
L1bbdec:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	add	x3, sp, #552
	str	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bc2f4
	adrp	x9, #2519040
	ldr	x8, [sp, #224]
	adrp	x27, #2383872  // str "keyword"
	add	x27, x27, #2112
	ldr	x24, [x8]
	stp	x26, x22, [sp, #24]
	str	x20, [sp, #40]
	str	x24, [sp, #8]
L1bbe40:
	mov	x19, #0
	ldr	x8, [x9, #2768]
	str	x8, [sp, #104]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #16]
L1bbe58:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1bbe70
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1bbe70:
	ldr	x8, [sp, #216]
	str	x19, [sp, #48]
	ldr	x25, [x8, x19, lsl #3]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	adrp	x8, #2285568  // str "title"
	add	x8, x8, #4000
	stp	x27, x8, [sp, #344]
	adrp	x8, #2383872  // str "schema"
	add	x9, x8, #2144
	adrp	x8, #2355200  // str "url"
	add	x8, x8, #1856
	stp	x9, x8, [sp, #360]
	adrp	x8, #2383872  // str "extra"
	add	x9, x8, #2176
	adrp	x8, #2338816  // str "type"
	add	x8, x8, #192
	stp	x9, x8, [sp, #376]
	adrp	x8, #2383872  // str "anchorType"
	add	x9, x8, #2208
	nop
	add	x8, x8, #2240
	stp	x9, x8, [sp, #392]
	adrp	x8, #2383872  // str "componentKey"
	add	x9, x8, #2272
	adrp	x8, #2347008  // str "id"
	add	x8, x8, #3264
	stp	x9, x8, [sp, #408]
	ldr	x0, [x23, #2592]
	add	x2, sp, #344
	ldr	x1, [sp, #104]
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #144
	add	x3, sp, #424
	str	x0, [sp, #128]
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bc27c
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	str	x8, [sp, #136]
L1bbf28:
	mov	x22, #0
	adrp	x8, #2519040
	ldr	x9, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #2523136
	ldr	x10, [x8, #1664]  // sel valueForKey:
	nop
	ldr	x8, [x8, #456]
	stp	x9, x8, [sp, #72]
	adrp	x8, #2523136
	ldr	x9, [x8, #936]  // sel stringValue
	adrp	x8, #2519040
	ldr	x8, [x8, #2944]  // sel length
	stp	x8, x9, [sp, #88]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #112]
	adrp	x8, #2523136
	ldr	x8, [x8, #608]  // sel lowercaseString
	stp	x10, x8, [sp, #56]
	adrp	x20, #2543616
L1bbf78:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #136]
	cmp	x8, x9
	b.eq	L1bbf94
	ldr	x0, [sp, #128]
	bl	imp_objc_enumerationMutation
L1bbf94:
	ldr	x8, [sp, #152]
	ldr	x24, [x8, x22, lsl #3]
	ldr	x0, [x20, #2584]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bbfd4
	mov	x0, x25
	ldr	x1, [sp, #80]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L1bc004
L1bbfd4:
	mov	x0, x24
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	cbz	w0, L1bc010
	mov	x0, x25
	ldr	x1, [sp, #56]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
L1bc004:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L1bc014
L1bc010:
	mov	x24, #0
L1bc014:
	adrp	x8, #2539520
	ldr	x0, [x8, #2576]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bc05c
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x19
L1bc05c:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2539520
	ldr	x0, [x8, #2632]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1bc214
	mov	x0, x28
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	cbz	x0, L1bc214
	mov	x0, x28
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #304]
	adrp	x8, #2379776  // str "drama"
	add	x8, x8, #2304
	str	x8, [sp, #688]
	adrp	x8, #2379776  // str "playlet"
	add	x8, x8, #2336
	str	x8, [sp, #696]
	adrp	x8, #2379776  // str "pinedrama"
	add	x8, x8, #2368
	str	x8, [sp, #704]
	adrp	x8, #2379776  // str "tiktokminis"
	add	x8, x8, #2400
	str	x8, [sp, #712]
	adrp	x8, #2379776  // str "tiktok minis"
	add	x8, x8, #2432
	str	x8, [sp, #720]
	adrp	x8, #2379776  // str "minis://"
	add	x8, x8, #2464
	str	x8, [sp, #728]
	adrp	x8, #2379776  // str "shortseries"
	add	x8, x8, #2496
	str	x8, [sp, #736]
	adrp	x8, #2379776  // str "short_series"
	add	x8, x8, #2528
	str	x8, [sp, #744]
	adrp	x8, #2379776  // str "\u0441\u0435\u0440\u0438\u0430\u043b"
	add	x8, x8, #2560
	str	x8, [sp, #752]
	adrp	x8, #2379776  // str "\u043c\u0438\u043d\u0438-\u0441\u0435\u0440\u0438\u0430\u043b"
	add	x8, x8, #2592
	str	x8, [sp, #760]
	ldr	x0, [x23, #2592]
	add	x2, sp, #688
	ldr	x1, [sp, #104]
	mov	w3, #10
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #272
	sub	x3, x29, #224
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bc1e4
	ldr	x8, [sp, #288]
	ldr	x23, [x8]
L1bc178:
	mov	x26, #0
	adrp	x8, #2519040
	ldr	x19, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1bc18c:
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1bc1a4
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1bc1a4:
	ldr	x8, [sp, #280]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bc2c0
	add	x26, x26, #1
	cmp	x20, x26
	b.ne	L1bc18c
	add	x2, sp, #272
	sub	x3, x29, #224
	mov	x0, x27
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bc178
L1bc1e4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	adrp	x23, #2539520
	ldr	x26, [sp, #24]
	adrp	x27, #2379776  // str "keyword"
	add	x27, x27, #2112
	adrp	x20, #2539520
	b	L1bc21c
L1bc214:
	mov	x0, x28
	bl	imp_objc_release
L1bc21c:
	mov	x0, x28
	bl	imp_objc_release
	add	x22, x22, #1
	ldr	x8, [sp, #112]
	cmp	x22, x8
	b.ne	L1bbf78
	b	L1bc260
	cmp	w1, #1
	b.ne	L1bc350
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x24, #0
	ldr	x26, [sp, #24]
	adrp	x27, #2379776  // str "keyword"
	add	x27, x27, #2112
	adrp	x20, #2539520
	b	L1bc014
L1bc260:
	add	x2, sp, #144
	add	x3, sp, #424
	ldp	x1, x0, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldp	x22, x20, [sp, #32]
	cbnz	x0, L1bbf28
L1bc27c:
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x19, [sp, #48]
	add	x19, x19, #1
	ldp	x24, x8, [sp, #8]
	cmp	x19, x8
	b.ne	L1bbe58
	add	x2, sp, #208
	add	x3, sp, #552
	mov	x0, x22
	ldr	x1, [sp, #120]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	w19, #0
	adrp	x9, #2514944
	cbnz	x0, L1bbe40
	b	L1bc2f8
L1bc2c0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	w19, #1
	ldp	x22, x20, [sp, #32]
	b	L1bc2f8
L1bc2f4:
	mov	w19, #0
L1bc2f8:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2162688
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bc34c
	mov	x0, x19
	add	sp, sp, #912
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1bc34c:
	bl	imp___stack_chk_fail
L1bc350:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1bc358   
sub_1bc358:
	sub	sp, sp, #112
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	adrp	x8, #2162688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #2539520
	ldr	x19, [x8, #3216]
	adrp	x8, #2260992  // str "tiktok"
	add	x8, x8, #2592
	adrp	x9, #2379776  // str "pinedrama"
	add	x9, x9, #2368
	stp	x8, x9, [sp, #8]
	adrp	x8, #2379776  // str "pinedrama_official"
	add	x8, x8, #2624
	adrp	x9, #2379776  // str "tiktokminis"
	add	x9, x9, #2400
	stp	x8, x9, [sp, #24]
	adrp	x8, #2379776  // str "tiktok_minis"
	add	x8, x8, #2656
	adrp	x9, #2379776  // str "tiktokseries"
	add	x9, x9, #2688
	stp	x8, x9, [sp, #40]
	adrp	x8, #2379776  // str "tiktok_series"
	add	x8, x8, #2720
	adrp	x9, #2379776  // str "tiktokdrama"
	add	x9, x9, #2752
	stp	x8, x9, [sp, #56]
	adrp	x8, #2539520
	ldr	x0, [x8, #2592]
	adrp	x8, #2514944
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4767744
	ldr	x8, [x9, #2192]
	str	x0, [x9, #2192]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #2162688
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bc458
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	add	sp, sp, #112
	ret
L1bc458:
	bl	imp___stack_chk_fail

// @function 1bc45c   
sub_1bc45c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #672
	adrp	x8, #2162688
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2539520
	ldr	x0, [x8, #2568]
	adrp	x8, #2514944
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2514944
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2297856  // str "feed.blockedAuthors"
	add	x2, x2, #960
	str	x0, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x28, #2539520
	ldr	x0, [x28, #2592]
	adrp	x8, #2514944
	ldr	x1, [x8, #2928]  // sel class
	str	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2514944
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	str	x1, [sp, #232]
	bl	imp_objc_msgSend
	str	x19, [sp, #40]
	cbz	w0, L1bc550
	adrp	x8, #2514944
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1bc550
	adrp	x8, #2539520
	ldr	x0, [x8, #3216]
	adrp	x8, #2519040
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	cmp	x0, #0
	cset	w8, eq
	b	L1bc558
L1bc550:
	str	xzr, [sp, #72]
	mov	w8, #1
L1bc558:
	str	w8, [sp, #180]
	adrp	x8, #2514944
	ldr	x19, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2297856  // str "feed.hideMixes"
	add	x2, x2, #1120
	ldr	x20, [sp, #48]
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x2, #2273280  // str "feed.noRepeats"
	add	x2, x2, #4064
	mov	x0, x20
	mov	x1, x19
	bl	imp_objc_msgSend
	str	w0, [sp, #100]
	str	w21, [sp, #156]
	tbnz	w21, #0, L1bc5b0
	ldr	w8, [sp, #180]
	cbz	w8, L1bc5b0
	ldr	w8, [sp, #100]
	cbz	w8, L1bcc08
L1bc5b0:
	ldr	x0, [x28, #2592]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	w0, L1bcc08
	adrp	x8, #2514944
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x23
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	x0, L1bcc08
	ldr	w8, [sp, #100]
	cbz	w8, L1bc5f4
	bl	sub_1b9dc4
L1bc5f4:
	adrp	x0, #1581056
	add	x0, x0, #3913
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2539520
	ldr	x19, [x8, #2784]
	mov	x0, x23
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2519040
	ldr	x1, [x8, #288]  // sel arrayWithCapacity:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #272]
	mov	x0, x23
	bl	imp_objc_retain
	adrp	x8, #2514944
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #240
	add	x3, sp, #376
	str	x0, [sp, #184]
	str	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x23, [sp, #24]
	cbz	x0, L1bcc74
	stp	xzr, xzr, [sp, #56]
	str	xzr, [sp, #88]
	ldr	x8, [sp, #256]
	ldr	x22, [x8]
	stp	x20, x21, [sp, #112]
	str	x22, [sp, #104]
L1bc68c:
	mov	x23, #0
	adrp	x8, #2519040
	ldr	x8, [x8, #1664]  // sel valueForKey:
	str	x8, [sp, #216]
	adrp	x8, #2514944
	ldr	x8, [x8, #2768]  // sel arrayWithObjects:count:
	str	x8, [sp, #160]
	adrp	x8, #2519040
	ldr	x8, [x8, #608]  // sel lowercaseString
	str	x8, [sp, #80]
	adrp	x8, #2514944
	ldr	x24, [x8, #3928]  // sel containsObject:
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #192]
	stp	x25, x24, [sp, #128]
L1bc6d4:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L1bc6ec
	ldr	x0, [sp, #184]
	bl	imp_objc_enumerationMutation
L1bc6ec:
	ldr	x8, [sp, #248]
	ldr	x27, [x8, x23, lsl #3]
	mov	x0, x27
	ldr	x1, [sp, #232]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L1bcb58
	ldr	w8, [sp, #180]
	str	x27, [sp, #200]
	tbz	w8, #0, L1bc71c
	mov	x19, #0
	b	L1bc93c
L1bc71c:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [sp, #216]
	adrp	x2, #2326528  // str "author"
	add	x2, x2, #448
	str	x0, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
L1bc748:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #336]
	stp	q0, q0, [sp, #304]
	adrp	x8, #2334720  // str "uniqueID"
	add	x9, x8, #4032
	adrp	x8, #2330624  // str "customID"
	add	x8, x8, #416
	stp	x9, x8, [x29, #-248]
	adrp	x8, #2334720  // str "uniqueId"
	add	x8, x8, #4000
	stur	x8, [x29, #-232]
	mov	x26, x28
	ldr	x0, [x28, #2592]
	sub	x2, x29, #248
	ldr	x1, [sp, #160]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #304
	sub	x3, x29, #224
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bc8e8
	mov	x25, x23
	ldr	x8, [sp, #320]
	ldr	x23, [x8]
L1bc7bc:
	mov	x24, #0
	adrp	x8, #2514944
	ldr	x19, [x8, #2832]  // sel respondsToSelector:
	nop
	ldr	x21, [x8, #2944]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1bc7d8:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1bc7f0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L1bc7f0:
	ldr	x8, [sp, #312]
	ldr	x22, [x8, x24, lsl #3]
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bc844
	mov	x0, x27
	ldr	x1, [sp, #216]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L1bc848
	cmp	w1, #1
	b.ne	L1bcd34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1bc844:
	mov	x22, #0
L1bc848:
	adrp	x8, #2539520
	ldr	x0, [x8, #2632]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #232]
	bl	imp_objc_msgSend
	cbz	w0, L1bc87c
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbnz	x0, L1bc8b4
L1bc87c:
	mov	x0, x22
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x20, x24
	b.ne	L1bc7d8
	add	x2, sp, #304
	sub	x3, x29, #224
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bc7bc
	mov	x19, #0
	b	L1bc8d4
L1bc8b4:
	mov	x0, x22
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
L1bc8d4:
	ldp	x20, x21, [sp, #112]
	ldr	x22, [sp, #104]
	mov	x23, x25
	ldp	x25, x24, [sp, #128]
	b	L1bc8ec
L1bc8e8:
	mov	x19, #0
L1bc8ec:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	cbz	x19, L1bc934
	ldr	x0, [sp, #72]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x27, [sp, #200]
	mov	x28, x26
	cbz	w0, L1bc93c
	ldr	x8, [sp, #64]
	add	x8, x8, #1
	str	x8, [sp, #64]
	b	L1bcba8
L1bc934:
	ldr	x27, [sp, #200]
	mov	x28, x26
L1bc93c:
	ldr	w8, [sp, #156]
	cbz	w8, L1bcad4
	str	x19, [sp, #144]
	str	x23, [sp, #168]
	mov	x0, x27
	bl	imp_objc_retain
	mov	x22, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
	adrp	x8, #2379776  // str "mixInfo"
	add	x9, x8, #3104
	nop
	add	x8, x8, #3136
	stp	x9, x8, [x29, #-248]
	ldr	x0, [x28, #2592]
	sub	x2, x29, #248
	ldr	x1, [sp, #160]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #304
	sub	x3, x29, #224
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bcaa8
	ldr	x8, [sp, #320]
	ldr	x23, [x8]
L1bc9b8:
	mov	x24, #0
	adrp	x8, #2514944
	ldr	x28, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #2519040
	ldr	x19, [x8, #1664]  // sel valueForKey:
	nop
	ldr	x21, [x8, #3832]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1bc9dc:
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L1bc9f4
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1bc9f4:
	ldr	x8, [sp, #312]
	ldr	x26, [x8, x24, lsl #3]
	mov	x0, x26
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L1bca74
	mov	x0, x22
	mov	x1, x19
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L1bca78
	adrp	x8, #2539520
	ldr	x0, [x8, #3320]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	cmp	x26, x25
	b.eq	L1bca78
	b	L1bcb6c
	cmp	w1, #1
	b.ne	L1bcd34
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1bca74:
	mov	x26, #0
L1bca78:
	mov	x0, x26
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x20, x24
	b.ne	L1bc9dc
	add	x2, sp, #304
	sub	x3, x29, #224
	mov	x0, x27
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bc9b8
L1bcaa8:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x28, #2539520
	ldp	x20, x21, [sp, #112]
	ldr	x22, [sp, #104]
	ldr	x23, [sp, #168]
	ldp	x25, x24, [sp, #128]
	ldr	x27, [sp, #200]
	ldr	x19, [sp, #144]
L1bcad4:
	mov	x26, x19
	ldr	w8, [sp, #100]
	cbz	w8, L1bcb44
	mov	x0, x27
	bl	sub_1b9c94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L1bcb48
	adrp	x8, #4767744
	ldr	x0, [x8, #2136]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bcb48
	adrp	x8, #4767744
	ldr	x0, [x8, #2128]
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bcb48
	ldr	x8, [sp, #56]
	add	x8, x8, #1
	str	x8, [sp, #56]
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	b	L1bcbac
L1bcb44:
	mov	x19, #0
L1bcb48:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1bcb58:
	mov	x0, x21
	ldr	x1, [sp, #192]
	mov	x2, x27
	bl	imp_objc_msgSend
	b	L1bcbb0
L1bcb6c:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #88]
	add	x8, x8, #1
	str	x8, [sp, #88]
	adrp	x28, #2539520
	ldp	x20, x21, [sp, #112]
	ldr	x22, [sp, #104]
	ldr	x23, [sp, #168]
	ldp	x25, x24, [sp, #128]
	ldr	x19, [sp, #144]
L1bcba8:
	mov	x0, x19
L1bcbac:
	bl	imp_objc_release
L1bcbb0:
	add	x23, x23, #1
	cmp	x23, x25
	b.ne	L1bc6d4
	b	L1bcbe8
	cmp	w1, #1
	b.ne	L1bcd34
	mov	x19, x28
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x27, #0
	ldp	x20, x21, [sp, #112]
	ldr	x22, [sp, #104]
	ldp	x25, x24, [sp, #128]
	b	L1bc748
L1bcbe8:
	add	x2, sp, #240
	add	x3, sp, #376
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #208]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bc68c
	b	L1bcc7c
L1bcc08:
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
L1bcc14:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-96]
	adrp	x9, #2162688
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bcd30
	add	sp, sp, #672
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1bcc74:
	stp	xzr, xzr, [sp, #56]
	str	xzr, [sp, #88]
L1bcc7c:
	ldr	x22, [sp, #184]
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	ldr	x20, [sp, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x19, x0
	b.ne	L1bccb8
	ldr	x23, [sp, #24]
	b	L1bcd18
L1bccb8:
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	ldr	x23, [sp, #24]
	cbz	x0, L1bcd18
	adrp	x8, #4767744
	ldr	w9, [x8, #2208]
	add	w10, w9, #1
	str	w10, [x8, #2208]
	cmp	w9, #7
	b.gt	L1bcd14
	adrp	x8, #2539520
	ldr	x0, [x8, #2560]
	adrp	x8, #2514944
	ldr	x1, [x8, #2712]  // sel log:
	ldr	x9, [sp, #56]
	ldr	x8, [sp, #88]
	stp	x8, x9, [sp, #8]
	ldr	x8, [sp, #64]
	str	x8, [sp]
	adrp	x2, #2379776  // str "feed filter: authors %lu, mixes %lu, already seen %lu"
	add	x2, x2, #3072
	bl	imp_objc_msgSend
L1bcd14:
	str	x21, [sp, #184]
L1bcd18:
	ldr	x0, [sp, #184]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L1bcc14
L1bcd30:
	bl	imp___stack_chk_fail
L1bcd34:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1bcd3c   
sub_1bcd3c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldrb	w8, [x20, #32]
	adrp	x22, #2514944
	cbz	w8, L1bcdb4
	adrp	x0, #2379776  // str "diggNotice"
	add	x0, x0, #3488
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x1, [x22, #2832]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bcdb4
	adrp	x8, #2519040
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2379776  // str "diggNotice"
	add	x2, x2, #3488
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L1bceb0
L1bcdb4:
	ldrb	w8, [x20, #33]
	cbz	w8, L1bce08
	adrp	x0, #2379776  // str "commentNotice"
	add	x0, x0, #3520
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x1, [x22, #2832]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bce08
	adrp	x8, #2519040
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2379776  // str "commentNotice"
	add	x2, x2, #3520
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L1bceb0
L1bce08:
	ldrb	w8, [x20, #34]
	cbz	w8, L1bce5c
	adrp	x0, #2379776  // str "followNotice"
	add	x0, x0, #3552
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x1, [x22, #2832]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bce5c
	adrp	x8, #2519040
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2379776  // str "followNotice"
	add	x2, x2, #3552
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L1bceb0
L1bce5c:
	ldrb	w8, [x20, #35]
	cbz	w8, L1bcec0
	adrp	x0, #2379776  // str "atNotice"
	add	x0, x0, #3584
	bl	imp_NSSelectorFromString
	mov	x2, x0
	ldr	x1, [x22, #2832]
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bcec0
	adrp	x8, #2519040
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2379776  // str "atNotice"
	add	x2, x2, #3584
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1bcec0
L1bceb0:
	mov	w20, #1
	b	L1bcec4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L1bcec0:
	mov	w20, #0
L1bcec4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 1bd000   
sub_1bd000:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2539520
	ldr	x0, [x8, #496]
	adrp	x8, #2510848
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #4763648
	ldr	x8, [x9, #2224]
	str	x0, [x9, #2224]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 1beeb0   
sub_1beeb0:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #2154496
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2506752
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1befdc
	mov	x21, x0
	ldr	x8, [sp, #112]
	ldr	x25, [x8]
	adrp	x26, #2527232
	adrp	x27, #2506752
	adrp	x8, #2154496
	ldr	x8, [x8, #144]
	ldr	q1, [x8]
	ldr	q0, [x8, #16]
	stp	q0, q1, [sp, #16]
	ldr	q0, [x8, #32]
	str	q0, [sp]
L1bef48:
	mov	x28, #0
	ldr	x22, [x26, #2264]
	ldr	x23, [x27, #3712]
L1bef54:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1bef6c
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1bef6c:
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x28, lsl #3]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	q1, [sp, #32]
	ldr	q0, [sp, #16]
	stp	q1, q0, [sp, #48]
	ldr	q0, [sp]
	str	q0, [sp, #80]
	add	x2, sp, #48
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L1bef54
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1bef48
L1befdc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2154496
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bf01c
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L1bf01c:
	bl	imp___stack_chk_fail

// @function 1bf020   
sub_1bf020:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2150400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	str	x0, [sp, #8]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2502656
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bf160
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
L1bf09c:
	mov	x19, #0
	adrp	x8, #2502656
	ldr	x23, [x8, #3176]  // sel view
	adrp	x8, #2523136
	ldr	x24, [x8, #2312]  // sel origAlpha
	adrp	x8, #2506752
	ldr	x25, [x8, #32]  // sel setAlpha:
L1bf0b8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1bf0d0
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1bf0d0:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x19, lsl #3]
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	bl	imp_objc_release
	cbz	x27, L1bf134
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
L1bf134:
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L1bf0b8
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1bf09c
L1bf160:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #40]
	adrp	x8, #2506752
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldur	x8, [x29, #-112]
	adrp	x9, #2150400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bf1b8
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L1bf1b8:
	bl	imp___stack_chk_fail

// @function 1bf2cc   
sub_1bf2cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2531328
	ldr	x0, [x8, #496]
	adrp	x8, #2502656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2514944
	ldr	x1, [x8, #3416]  // sel floating
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1bf320   
sub_1bf320:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2531328
	ldr	x0, [x8, #496]
	adrp	x8, #2502656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2400]  // sel tiltPull
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 1bf384   
sub_1bf384:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L1bf39c
	ldp	x29, x30, [sp], #16
	ret
L1bf39c:
	adrp	x0, #1568768
	add	x0, x0, #1101
	bl	imp_objc_getClass
	adrp	x8, #2506752
	ldr	x1, [x8, #1312]  // sel sendEvent:
	adr	x2, #84
	nop
	adrp	x3, #4755456
	add	x3, x3, #2240
	bl	imp_MSHookMessageEx
	adrp	x0, #1568768
	add	x0, x0, #1115
	bl	imp_objc_getClass
	adrp	x8, #2523136
	ldr	x1, [x8, #2408]  // sel motionEnded:withEvent:
	adr	x2, #176
	nop
	adrp	x3, #4755456
	add	x3, x3, #2248
	bl	imp_MSHookMessageEx
	adrp	x0, #2150400
	ldr	x0, [x0, #808]
	adrp	x1, #2236416
	add	x1, x1, #1664
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_async

// @function 1bf404   
sub_1bf404:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4755456
	ldr	x8, [x8, #2240]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	adrp	x8, #2506752
	ldr	x1, [x8, #1328]  // sel type
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1bf474
	adrp	x8, #2523136
	ldr	x1, [x8, #2416]  // sel subtype
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #1
	b.ne	L1bf474
	bl	sub_1bf890
L1bf474:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1bf488   
sub_1bf488:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x2
	adrp	x8, #4755456
	ldr	x8, [x8, #2248]
	blr	x8
	cmp	x19, #1
	b.ne	L1bf4b8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_1bf890
L1bf4b8:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1bf4c4   
sub_1bf4c4:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2527232
	ldr	x0, [x8, #2568]
	adrp	x8, #2502656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2244608  // str "fun.zeroG"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	bl	sub_1bf6ac
	mov	x0, x19
	bl	imp_objc_release
	adrp	x25, #2527232
	ldr	x0, [x25, #2616]
	adrp	x8, #2502656
	ldr	x19, [x8, #2888]  // sel defaultCenter
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2215936
	nop
	ldr	x23, [x8, #160]
	adrp	x26, #2527232
	ldr	x0, [x26, #2984]
	adrp	x8, #2506752
	ldr	x20, [x8, #848]  // sel mainQueue
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2502656
	ldr	x21, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2236416
	add	x5, x5, #1696
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	x3, #0
	mov	x4, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2150400
	ldr	x8, [x8, #392]
	ldr	x23, [x8]
	ldr	x0, [x26, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x5, #2236416
	add	x5, x5, #1728
	mov	x0, x22
	mov	x1, x21
	mov	x2, x23
	mov	x3, #0
	mov	x4, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #2616]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2150400
	ldr	x8, [x8, #384]
	ldr	x22, [x8]
	ldr	x0, [x26, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x5, #2236416
	add	x5, x5, #1760
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function 1bf6ac   
sub_1bf6ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	eor	w8, w0, #0x1
	adrp	x19, #4755456
	ldr	x0, [x19, #2256]
	cbnz	x0, L1bf764
	tbnz	w8, #0, L1bf764
	adrp	x8, #2531328
	ldr	x0, [x8, #512]
	adrp	x8, #2502656
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x19, #2256]
	str	x0, [x19, #2256]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2256]
	adrp	x8, #2523136
	ldr	x1, [x8, #2432]  // sel isAccelerometerAvailable
	bl	imp_objc_msgSend
	cbz	w0, L1bf798
	ldr	x0, [x19, #2256]
	adrp	x8, #2523136
	ldr	x1, [x8, #2440]  // sel setAccelerometerUpdateInterval:
	adrp	x8, #1335296
	ldr	d0, [x8, #3232]
	bl	imp_objc_msgSend
	ldr	x19, [x19, #2256]
	adrp	x8, #2527232
	ldr	x0, [x8, #2984]
	adrp	x8, #2506752
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2456]  // sel startAccelerometerUpdatesToQueue:withHandler:
	adrp	x3, #2236416
	add	x3, x3, #1824
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	b	L1bf78c
L1bf764:
	cmp	x0, #0
	cset	w9, eq
	eor	w8, w8, #0x1
	orr	w8, w9, w8
	tbnz	w8, #0, L1bf798
	adrp	x8, #2523136
	ldr	x1, [x8, #2464]  // sel stopAccelerometerUpdates
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2256]
	str	xzr, [x19, #2256]
L1bf78c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1bf798:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1bf7a4   
sub_1bf7a4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2527232
	ldr	x0, [x8, #2568]
	adrp	x8, #2502656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2244608  // str "fun.zeroG"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	bl	sub_1bf6ac
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1bf7f8   
sub_1bf7f8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x19, #4755456
	ldr	x0, [x19, #2256]
	cbz	x0, L1bf830
	adrp	x8, #2523136
	ldr	x1, [x8, #2464]  // sel stopAccelerometerUpdates
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2256]
	str	xzr, [x19, #2256]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1bf830:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1bf83c   
sub_1bf83c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2527232
	ldr	x0, [x8, #2568]
	adrp	x8, #2502656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2244608  // str "fun.zeroG"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	bl	sub_1bf6ac
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 1bf890   
sub_1bf890:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_CACurrentMediaTime
	mov	v8.16b, v0.16b
	adrp	x23, #4755456
	ldr	d0, [x23, #2264]
	fsub	d0, d8, d0
	nop
	ldr	d1, #659200
	fcmp	d0, d1
	b.pl	L1bf8e4
L1bf8cc:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret
L1bf8e4:
	adrp	x24, #2531328
	ldr	x0, [x24, #496]
	adrp	x8, #2502656
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2514944
	ldr	x1, [x8, #3416]  // sel floating
	bl	imp_objc_msgSend
	cbz	w0, L1bf924
	mov	x0, x20
	bl	imp_objc_release
	b	L1bf96c
L1bf924:
	adrp	x8, #2527232
	ldr	x0, [x8, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2244608  // str "fun.zeroG"
	add	x2, x2, #608
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbz	w22, #0, L1bf8cc
L1bf96c:
	adrp	x8, #4755456
	ldr	x8, [x8, #2256]
	cbz	x8, L1bf9a8
	adrp	x8, #4755456
	ldr	d0, [x8, #2272]
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.mi	L1bf8cc
	adrp	x8, #4755456
	ldr	d0, [x8, #2280]
	fsub	d0, d8, d0
	nop
	ldr	d1, #658564
	fcmp	d0, d1
	b.gt	L1bf8cc
L1bf9a8:
	str	d8, [x23, #2264]
	ldr	x0, [x24, #496]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2424]  // sel toggle
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L1bfa10
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_end_catch
L1bfa10:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1bfa18   
sub_1bfa18:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L1bfaf8
	adrp	x8, #2523136
	ldr	x21, [x8, #2448]  // sel acceleration
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d9, d8, d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d8, d1
	fadd	d9, d9, d0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d8, d2
	fadd	d0, d9, d0
	fsqrt	d8, d0
	bl	imp_CACurrentMediaTime
	adrp	x8, #4755456
	ldr	d1, [x8, #2272]
	fcmp	d8, d1
	adrp	x9, #4755456
	b.gt	L1bfaf0
	ldr	d1, [x9, #2280]
	fsub	d1, d0, d1
	nop
	ldr	d2, #658236
	fcmp	d1, d2
	b.le	L1bfaf8
L1bfaf0:
	str	d8, [x8, #2272]
	str	d0, [x9, #2280]
L1bfaf8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 1bfb18   
sub_1bfb18:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #1584
	adrp	x8, #2150400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2527232
	ldr	x0, [x8, #3368]
	adrp	x8, #2506752
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2472]  // sel maximumFramesPerSecond
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #99
	b.le	L1bfb90
	mov	w21, #1
	b	L1bfd5c
L1bfb90:
	add	x19, sp, #288
	add	x0, sp, #288
	bl	imp_uname
	adrp	x8, #2527232
	ldr	x0, [x8, #2632]
	add	x2, x19, #1024
	adrp	x8, #2506752
	ldr	x1, [x8, #568]  // sel stringWithUTF8String:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	adrp	x8, #2367488  // str "iPhone14,2"
	add	x8, x8, #3968
	stp	q0, q0, [sp, #48]
	adrp	x9, #2367488  // str "iPhone14,3"
	add	x9, x9, #4000
	adrp	x10, #2367488  // str "iPhone15,2"
	add	x10, x10, #4032
	stp	x8, x9, [sp, #88]
	adrp	x8, #2367488  // str "iPhone15,3"
	add	x8, x8, #4064
	adrp	x9, #2371584  // str "iPhone16,1"
	add	x9, x9, #0
	stp	x10, x8, [sp, #104]
	adrp	x8, #2371584  // str "iPhone16,2"
	add	x8, x8, #32
	adrp	x10, #2371584  // str "iPhone17,1"
	add	x10, x10, #64
	stp	x9, x8, [sp, #120]
	adrp	x8, #2371584  // str "iPhone17,2"
	add	x8, x8, #96
	adrp	x9, #2371584  // str "iPhone18,"
	add	x9, x9, #128
	stp	x10, x8, [sp, #136]
	str	x9, [sp, #152]
	adrp	x8, #2527232
	ldr	x0, [x8, #2592]
	adrp	x8, #2502656
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #160
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bfd40
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	adrp	x8, #2506752
	adrp	x9, #2506752
	adrp	x10, #2502656
L1bfc84:
	mov	x21, #0
	ldr	x23, [x8, #520]
	ldr	x24, [x9, #528]
	ldr	x25, [x10, #2944]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L1bfc9c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1bfcb4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1bfcb4:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x21, lsl #3]
	mov	x0, x19
	mov	x1, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L1bfd0c
	mov	x0, x26
	mov	x1, x24
	adrp	x2, #2306048  // str ","
	add	x2, x2, #352
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bfd48
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x27, x0
	b.eq	L1bfd48
L1bfd0c:
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L1bfc9c
	add	x2, sp, #16
	add	x3, sp, #160
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2506752
	adrp	x9, #2506752
	adrp	x10, #2502656
	cbnz	x0, L1bfc84
L1bfd40:
	mov	w21, #0
	b	L1bfd4c
L1bfd48:
	mov	w21, #1
L1bfd4c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
L1bfd5c:
	ldur	x8, [x29, #-96]
	adrp	x9, #2150400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bfd98
	mov	x0, x21
	add	sp, sp, #1584
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1bfd98:
	bl	imp___stack_chk_fail

// @function 1bfd9c   
sub_1bfd9c:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L1bff50
	adrp	x8, #2527232
	ldr	x0, [x8, #2568]
	adrp	x8, #2502656
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2244608  // str "fun.proMotion"
	add	x2, x2, #1248
	bl	imp_objc_msgSend
	cbz	w0, L1bfdf0
	bl	sub_1bfb18
L1bfdf0:
	adrp	x20, #4755456
	strb	w0, [x20, #2288]
	mov	x0, x19
	bl	imp_objc_release
	ldrb	w8, [x20, #2288]
	cbz	w8, L1bff50
	adrp	x8, #2527232
	ldr	x0, [x8, #2624]
	adrp	x8, #2502656
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2506752
	ldr	x1, [x8, #448]  // sel infoDictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2527232
	ldr	x0, [x8, #2912]
	adrp	x8, #2502656
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1bfebc
	adrp	x8, #2527232
	ldr	x0, [x8, #2576]
	adrp	x8, #2502656
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2502656
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2371584  // str "CADisableMinimumFrameDurationOnPhone"
	add	x3, x3, #160
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1bfebc:
	mov	x0, x19
	bl	imp_objc_release
L1bfec4:
	adrp	x0, #1990656
	add	x0, x0, #652
	bl	imp_objc_getClass
	adrp	x8, #2502656
	ldr	x1, [x8, #2920]  // sel objectForInfoDictionaryKey:
	adr	x2, #164
	nop
	adrp	x3, #4755456
	add	x3, x3, #2296
	bl	imp_MSHookMessageEx
	adrp	x8, #2527232
	ldr	x19, [x8, #2560]
	nop
	ldr	x0, [x8, #3368]
	adrp	x8, #2506752
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2472]  // sel maximumFramesPerSecond
	bl	imp_objc_msgSend
	adrp	x8, #2502656
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2371584  // str "ProMotion: 120 Hz asked for (screen max %ld)"
	add	x2, x2, #192
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release
L1bff50:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret
	cmp	w1, #1
	b.ne	L1bff74
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1bfec4
L1bff74:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1bff7c   
sub_1bff7c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4755456
	ldrb	w8, [x8, #2288]
	cbz	w8, L1c001c
	adrp	x8, #2527232
	ldr	x0, [x8, #2624]
	adrp	x8, #2502656
	ldr	x1, [x8, #2912]  // sel mainBundle
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, x21
	b.eq	L1bffd8
	bl	imp_objc_release
	b	L1c001c
L1bffd8:
	adrp	x8, #2502656
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2371584  // str "CADisableMinimumFrameDurationOnPhone"
	add	x2, x2, #160
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1c001c
	adrp	x8, #2523136
	ldr	x0, [x8, #2576]
	adrp	x8, #2498560
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L1c0034
L1c001c:
	adrp	x8, #4751360
	ldr	x8, [x8, #2296]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
L1c0034:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
