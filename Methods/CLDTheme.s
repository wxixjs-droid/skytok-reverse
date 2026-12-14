// @function 41aa0 CLDTheme +shared @16@0:8
CLDTheme_class_shared_41aa0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4128768
	ldr	x8, [x8, #3800]
	cmn	x8, #1
	b.ne	L41ac8
L41ab8:
	adrp	x8, #4128768
	ldr	x0, [x8, #3792]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L41ac8:
	adrp	x0, #4128768
	add	x0, x0, #3800
	adrp	x1, #3780608
	add	x1, x1, #976
	bl	imp_dispatch_once
	b	L41ab8

// @function 41b14 CLDTheme -mode q16@0:8
CLDTheme_mode_41b14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4091904
	ldr	x0, [x8, #2568]
	adrp	x8, #4067328
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2864]  // sel mode
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 41b68 CLDTheme -accent q16@0:8
CLDTheme_accent_41b68:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4091904
	ldr	x0, [x8, #2568]
	adrp	x8, #4067328
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2816]  // sel accent
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 41bbc CLDTheme -usesBlur B16@0:8
CLDTheme_usesBlur_41bbc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4091904
	ldr	x0, [x8, #2568]
	adrp	x8, #4067328
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3809280  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #1
	cset	w0, eq
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 41c1c CLDTheme -design q16@0:8
CLDTheme_design_41c1c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4091904
	ldr	x0, [x8, #2568]
	adrp	x8, #4067328
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3809280  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #3
	csel	x0, x20, xzr, lo
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 41c7c CLDTheme -designName @16@0:8
CLDTheme_designName_41c7c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4091904
	ldr	x0, [x8, #2568]
	adrp	x8, #4067328
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3809280  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #3
	csel	x8, x20, xzr, lo
	cmp	x8, #1
	b.eq	L41cec
	cmp	x8, #2
	b.ne	L41cf8
	adrp	x0, #3829760  // str "Nothing UI"
	add	x0, x0, #3808
	b	L41d00
L41cec:
	adrp	x0, #3829760  // str "Liquid Glass"
	add	x0, x0, #3776
	b	L41d00
L41cf8:
	adrp	x0, #3829760  // str "Material 3"
	add	x0, x0, #3840
L41d00:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 41d0c CLDTheme -nothingLight B16@0:8
CLDTheme_nothingLight_41d0c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4091904
	ldr	x0, [x8, #2568]
	adrp	x8, #4067328
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3809280  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x20, #2
	b.ne	L41d6c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_41d7c
L41d6c:
	mov	w0, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 42080 CLDTheme -nothingRed @16@0:8
CLDTheme_nothingRed_42080:
	adrp	x8, #4087808
	ldr	x0, [x8, #2640]
	adrp	x8, #4067328
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	w2, #6433
	movk	w2, #215, lsl #16
	b	imp_objc_msgSend

// @function 4209c CLDTheme -controlOn @16@0:8
CLDTheme_controlOn_4209c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4087808
	ldr	x0, [x8, #2568]
	adrp	x8, #4063232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3805184  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4063232
	add	x8, x8, #3064
	adrp	x9, #4063232
	add	x9, x9, #3096
	cmp	x21, #2
	csel	x8, x8, x9, eq
	ldr	x1, [x8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 4212c CLDTheme -controlOnFg @16@0:8
CLDTheme_controlOnFg_4212c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x24, #4087808
	ldr	x0, [x24, #2568]
	adrp	x8, #4063232
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4063232
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3805184  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.eq	L421e4
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3805184  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L421e4
	adrp	x8, #4087808
	ldr	x0, [x8, #2696]
	adrp	x8, #4067328
	ldr	x1, [x8, #104]  // sel whiteColor
	b	L421f0
L421e4:
	adrp	x8, #4063232
	ldr	x1, [x8, #3112]  // sel bg
	mov	x0, x19
L421f0:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 42210 CLDTheme +hasNativeGlass B16@0:8
CLDTheme_class_hasNativeGlass_42210:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #3825664  // str "UIGlassEffect"
	add	x0, x0, #3872
	bl	imp_NSClassFromString
	cmp	x0, #0
	cset	w0, ne
	ldp	x29, x30, [sp], #16
	ret

// @function 42234 CLDTheme +glassEffectTint:clear:interactive: @32@0:8@16B24B28
CLDTheme_class_glassEffectTint_clear_interactive__42234:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x4
	mov	x20, x3
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3825664  // str "UIGlassEffect"
	add	x0, x0, #3872
	bl	imp_NSClassFromString
	cbz	x0, L42348
	mov	x24, x0
	adrp	x0, #3825664  // str "effectWithStyle:"
	add	x0, x0, #3904
	bl	imp_NSSelectorFromString
	mov	x22, x0
	adrp	x8, #4063232
	ldr	x23, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L422bc
	mov	x0, x24
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L422cc
L422bc:
	adrp	x8, #4063232
	ldr	x1, [x8, #3184]  // sel new
	mov	x0, x24
	bl	imp_objc_msgSend
L422cc:
	mov	x22, x0
	adrp	x0, #3825664  // str "setInteractive:"
	add	x0, x0, #3936
	bl	imp_NSSelectorFromString
	mov	x25, x0
	adrp	x0, #3825664  // str "setTintColor:"
	add	x0, x0, #3968
	bl	imp_NSSelectorFromString
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x25
	bl	imp_objc_msgSend
	cbz	w0, L42314
	mov	x0, x22
	mov	x1, x25
	mov	x2, x21
	bl	imp_objc_msgSend
L42314:
	cbz	x19, L4233c
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L4233c
	mov	x0, x22
	mov	x1, x24
	mov	x2, x19
	bl	imp_objc_msgSend
L4233c:
	cbnz	x22, L42374
	mov	x0, x22
	bl	imp_objc_release
L42348:
	adrp	x8, #4087808
	ldr	x0, [x8, #3440]
	cmp	w20, #0
	mov	w8, #16
	cinc	x2, x8, eq
	adrp	x8, #4071424
	ldr	x1, [x8, #472]  // sel effectWithStyle:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
L42374:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_autorelease
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 423a0 CLDTheme +dotMatrixText:height:color: @40@0:8@16d24@32
CLDTheme_class_dotMatrixText_height_color__423a0:
	sub	sp, sp, #352
	stp	d11, d10, [sp, #224]
	stp	d9, d8, [sp, #240]
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x3
	mov	v8.16b, v0.16b
	mov	x0, x2
	adrp	x8, #3710976
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	fmov	d0, #4.00000000
	fcmp	d8, d0
	ccmp	x0, #0, #4, pl
	b.ne	L42420
	mov	x27, #0
	b	L427f0
L42420:
	adrp	x8, #4124672
	ldr	x8, [x8, #3816]
	cmn	x8, #1
	b.ne	L42844
L42430:
	stp	xzr, xzr, [sp, #144]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp, #128]
	adrp	x8, #4067328
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	add	x2, sp, #152
	add	x3, sp, #144
	add	x4, sp, #136
	add	x5, sp, #128
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #4087808
	ldr	x0, [x8, #2632]
	ldp	d1, d0, [sp, #144]
	ldp	d3, d2, [sp, #128]
	adrp	x8, #4067328
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	d2, d3, [sp, #32]
	stp	d0, d1, [sp, #16]
	str	d8, [sp, #8]
	str	x19, [sp]
	adrp	x2, #3825664  // str "%@|%.1f|%.2f%.2f%.2f%.2f"
	add	x2, x2, #4000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4124672
	ldr	x0, [x8, #3808]
	adrp	x8, #4063232
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L424d4
	mov	x0, x22
	bl	imp_objc_retain
	mov	x27, x0
	b	L427e0
L424d4:
	adrp	x8, #4087808
	ldr	x0, [x8, #3112]
	adrp	x8, #3710976
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #4067328
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #12.50000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3710976
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	stur	x0, [x29, #-152]
	adrp	x9, #3710976
	ldr	x9, [x9, #216]
	ldr	x9, [x9]
	stp	x8, x9, [sp, #160]
	adrp	x8, #4087808
	ldr	x0, [x8, #2696]
	adrp	x8, #4067328
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-144]
	adrp	x8, #3710976
	ldr	x8, [x8, #224]
	ldr	x8, [x8]
	str	x8, [sp, #176]
	adrp	x8, #4087808
	ldr	x0, [x8, #2576]
	adrp	x8, #4063232
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #2220032
	ldr	d0, [x8, #1984]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-136]
	adrp	x8, #4087808
	ldr	x0, [x8, #2584]
	adrp	x8, #4063232
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #152
	add	x3, sp, #160
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	mov	x0, x19
	mov	x2, x24
	bl	imp_objc_msgSend
	fcvtps	w8, d0
	cmp	w8, #1198
	b.hi	L427cc
	add	w25, w8, #2
	sxtw	x26, w25
	mov	w8, #13
	smull	x0, w25, w8
	mov	w1, #1
	bl	imp_calloc
	mov	x28, x0
	bl	imp_CGColorSpaceCreateDeviceGray
	mov	x27, x0
	mov	x0, x28
	mov	x1, x26
	mov	w2, #13
	mov	w3, #8
	mov	x4, x26
	mov	x5, x27
	mov	w6, #0
	bl	imp_CGBitmapContextCreate
	mov	x26, x0
	mov	x0, x27
	bl	imp_CGColorSpaceRelease
	cbz	x26, L427c4
	mov	x0, x26
	bl	imp_UIGraphicsPushContext
	fmov	d9, #13.00000000
	fmov	d0, xzr
	mov	x0, x26
	mov	v1.16b, v9.16b
	bl	imp_CGContextTranslateCTM
	fmov	d10, #1.00000000
	fmov	d1, #-1.00000000
	mov	x0, x26
	mov	v0.16b, v10.16b
	bl	imp_CGContextScaleCTM
	mov	x0, x26
	mov	w1, #1
	bl	imp_CGContextSetShouldAntialias
	adrp	x8, #4071424
	ldr	x1, [x8, #480]  // sel lineHeight
	str	x23, [sp, #56]
	mov	x0, x23
	bl	imp_objc_msgSend
	fsub	d0, d9, d0
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fadd	d1, d0, d1
	adrp	x8, #4067328
	ldr	x1, [x8, #3696]  // sel drawAtPoint:withAttributes:
	mov	x0, x19
	mov	v0.16b, v10.16b
	mov	x2, x24
	bl	imp_objc_msgSend
	bl	imp_UIGraphicsPopContext
	mov	x0, x26
	bl	imp_CGContextRelease
	adrp	x8, #4087808
	ldr	x0, [x8, #2936]
	adrp	x8, #4067328
	ldr	x1, [x8, #704]  // sel preferredFormat
	fdiv	d9, d8, d9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #4067328
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #4087808
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	scvtf	d0, w25
	fmul	d0, d9, d0
	adrp	x8, #4067328
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v1.16b, v8.16b
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x23, x28
	mov	x28, x0
	adrp	x8, #3710976
	ldr	x8, [x8, #760]
	str	x8, [sp, #64]
	adrp	x8, #2220032
	ldr	d0, [x8, #1776]
	str	d0, [sp, #72]
	adr	x8, #380
	nop
	adrp	x9, #3776512
	add	x9, x9, #1040
	stp	x8, x9, [sp, #80]
	mov	x0, x20
	bl	imp_objc_retain
	str	w25, [sp, #120]
	stp	x0, x23, [sp, #96]
	str	d9, [sp, #112]
	adrp	x8, #4067328
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #64
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_free
	cbz	x27, L427ac
	adrp	x8, #4124672
	ldr	x0, [x8, #3808]
	adrp	x8, #4063232
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x2, x27
	mov	x3, x21
	bl	imp_objc_msgSend
L427ac:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x23, [sp, #56]
	b	L427d0
L427c4:
	mov	x0, x28
	bl	imp_free
L427cc:
	mov	x27, #0
L427d0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L427e0:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L427f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3710976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L4285c
	mov	x0, x27
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	ldp	d9, d8, [sp, #240]
	ldp	d11, d10, [sp, #224]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L42844:
	adrp	x0, #4124672
	add	x0, x0, #3816
	adrp	x1, #3776512
	add	x1, x1, #1008
	bl	imp_dispatch_once
	b	L42430
L4285c:
	bl	imp___stack_chk_fail

// @function 429d8 CLDTheme +styled: @24@0:8@16
CLDTheme_class_styled__429d8:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x0, x2
	adrp	x8, #3710976
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #4087808
	ldr	x0, [x8, #2632]
	adrp	x8, #4063232
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L42a90
	adrp	x8, #4087808
	ldr	x0, [x8, #2568]
	adrp	x8, #4063232
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3805184  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	sub	x8, x22, #1
	cmp	x8, #2
	b.lo	L42aa0
L42a90:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	b	L42c08
L42aa0:
	adrp	x8, #4087808
	ldr	x0, [x8, #2640]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4071424
	ldr	x1, [x8, #488]  // sel designName
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #3825664  // str "Material 3"
	add	x8, x8, #3840
	adrp	x9, #3825664  // str "Material You"
	add	x9, x9, #4032
	stp	x8, x9, [sp, #64]
	adrp	x8, #3825664  // str "Material"
	add	x8, x8, #4064
	adrp	x9, #3829760  // str "M3"
	add	x9, x9, #0
	stp	x8, x9, [sp, #80]
	adrp	x8, #4087808
	ldr	x0, [x8, #2592]
	adrp	x8, #4063232
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #4063232
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #96
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L42bec
	mov	x23, x0
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x27, #4071424
L42b68:
	mov	x28, #0
	ldr	x24, [x27, #496]
L42b70:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L42b88
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L42b88:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x24
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	add	x28, x28, #1
	mov	x19, x25
	cmp	x28, x23
	b.lo	L42b70
	mov	x2, sp
	add	x3, sp, #96
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x19, x25
	cbnz	x0, L42b68
	mov	x19, x25
L42bec:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
L42c08:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_autorelease
	ldur	x8, [x29, #-96]
	adrp	x9, #3710976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L42c50
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L42c50:
	bl	imp___stack_chk_fail

// @function 42c54 CLDTheme +accentSaturation d16@0:8
CLDTheme_class_accentSaturation_42c54:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4087808
	ldr	x0, [x8, #2568]
	adrp	x8, #4063232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3805184  // str "accent.saturation"
	add	x2, x2, #1568
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4067328
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #4063232
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L42cec
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	fmov	d1, #2.00000000
	fmin	d8, d0, d1
	b	L42cf0
L42cec:
	fmov	d8, #1.00000000
L42cf0:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 42d0c CLDTheme +adjustSaturation:by: @32@0:8@16d24
CLDTheme_class_adjustSaturation_by__42d0c:
	sub	sp, sp, #80
	stp	d9, d8, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	v8.16b, v0.16b
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L42da8
	fmov	d9, #1.00000000
	fcmp	d8, d9
	b.eq	L42da8
	stp	xzr, xzr, [sp, #16]
	mov	x8, #4607182418800017408
	stp	x8, xzr, [sp]
	adrp	x8, #4063232
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #24
	add	x3, sp, #16
	add	x4, sp, #8
	mov	x5, sp
	mov	x0, x19
	bl	imp_objc_msgSend
	tbz	w0, #0, L42da8
	adrp	x8, #4087808
	ldr	x0, [x8, #2696]
	ldp	d1, d0, [sp, #16]
	fmul	d1, d1, d8
	fmov	d2, xzr
	fmaxnm	d1, d1, d2
	fmin	d1, d1, d9
	ldp	d3, d2, [sp]
	adrp	x8, #4063232
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L42db0
L42da8:
	mov	x0, x19
	bl	imp_objc_retain
L42db0:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_autorelease
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #80
	ret

// @function 42ddc CLDTheme -bg @16@0:8
CLDTheme_bg_42ddc:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #4087808
	ldr	x0, [x8, #2568]
	adrp	x8, #4063232
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3805184  // str "design.style"
	add	x2, x2, #1120
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4087808
	ldr	x20, [x8, #2640]
	cmp	x21, #2
	b.ne	L42e5c
	bl	sub_41d7c
	cmp	w0, #0
	mov	w8, #62194
	movk	w8, #242, lsl #16
	csel	w2, w8, wzr, ne
	b	L42e78
L42e5c:
	adrp	x8, #4063232
	ldr	x1, [x8, #2816]  // sel accent
	mov	x0, x19
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #20]
L42e78:
	adrp	x8, #4067328
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 43140 CLDTheme -surface @16@0:8
CLDTheme_surface_43140:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x24, #4083712
	ldr	x0, [x24, #2568]
	adrp	x8, #4059136
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4059136
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L431dc
	adrp	x8, #4083712
	ldr	x19, [x8, #2640]
	bl	sub_41d7c
	cmp	w0, #0
	mov	w8, #3855
	movk	w8, #15, lsl #16
	mov	w9, #16777215
	csel	w2, w9, w8, ne
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	b	L4326c
L431dc:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L4323c
	adrp	x8, #4083712
	ldr	x0, [x8, #2696]
	adrp	x8, #4063232
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2215936
	ldr	d1, [x8, #3048]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	b	L43270
L4323c:
	adrp	x8, #4083712
	ldr	x20, [x8, #2640]
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	mov	x0, x19
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #24]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x20
L4326c:
	bl	imp_objc_msgSend
L43270:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 43290 CLDTheme -surface2 @16@0:8
CLDTheme_surface2_43290:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x24, #4083712
	ldr	x0, [x24, #2568]
	adrp	x8, #4059136
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4059136
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L43330
	adrp	x8, #4083712
	ldr	x19, [x8, #2640]
	bl	sub_41d7c
	cmp	w0, #0
	mov	w8, #7196
	movk	w8, #28, lsl #16
	mov	w9, #59624
	movk	w9, #232, lsl #16
	csel	w2, w9, w8, ne
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	b	L433c0
L43330:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L43390
	adrp	x8, #4083712
	ldr	x0, [x8, #2696]
	adrp	x8, #4063232
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2215936
	ldr	d1, [x8, #3136]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	b	L433c4
L43390:
	adrp	x8, #4083712
	ldr	x20, [x8, #2640]
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	mov	x0, x19
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #28]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x20
L433c0:
	bl	imp_objc_msgSend
L433c4:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 433e4 CLDTheme -accentBright @16@0:8
CLDTheme_accentBright_433e4:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x21, #4083712
	ldr	x19, [x21, #2640]
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #8]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #2640]
	adrp	x8, #4067328
	ldr	x1, [x8, #504]  // sel accentSaturation
	bl	imp_objc_msgSend
	adrp	x8, #4067328
	ldr	x1, [x8, #512]  // sel adjustSaturation:by:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 43484 CLDTheme -accentPillBg @16@0:8
CLDTheme_accentPillBg_43484:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x21, #4083712
	ldr	x19, [x21, #2640]
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #12]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #2640]
	adrp	x8, #4067328
	ldr	x1, [x8, #504]  // sel accentSaturation
	bl	imp_objc_msgSend
	adrp	x8, #4067328
	ldr	x1, [x8, #512]  // sel adjustSaturation:by:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 43524 CLDTheme -accentPillFg @16@0:8
CLDTheme_accentPillFg_43524:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x21, #4083712
	ldr	x19, [x21, #2640]
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #16]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, #2640]
	adrp	x8, #4067328
	ldr	x1, [x8, #504]  // sel accentSaturation
	bl	imp_objc_msgSend
	adrp	x8, #4067328
	ldr	x1, [x8, #512]  // sel adjustSaturation:by:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue

// @function 435c4 CLDTheme -glow @16@0:8
CLDTheme_glow_435c4:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	adrp	x24, #4083712
	ldr	x0, [x24, #2568]
	adrp	x8, #4059136
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4059136
	ldr	x20, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L43654
	adrp	x8, #4083712
	ldr	x0, [x8, #2696]
	adrp	x8, #4059136
	ldr	x1, [x8, #3280]  // sel clearColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L436fc
L43654:
	adrp	x8, #4083712
	ldr	x22, [x8, #2640]
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	mov	x0, x21
	bl	imp_objc_msgSend
	add	x8, sp, #8
	bl	sub_42ea4
	ldr	w2, [sp, #8]
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x24, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	cset	w20, eq
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2215936
	add	x8, x8, #3312
	ldr	d0, [x8, w20, uxtw #3]
	adrp	x8, #4059136
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
L436fc:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 43718 CLDTheme -themed B16@0:8
CLDTheme_themed_43718:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #4059136
	ldr	x1, [x8, #2816]  // sel accent
	bl	imp_objc_msgSend
	cmp	x0, #6
	b.ne	L43754
	bl	sub_43768
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w19, ne
	bl	imp_objc_release
	b	L43758
L43754:
	mov	w19, #0
L43758:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 4380c CLDTheme -textPrimary @16@0:8
CLDTheme_textPrimary_4380c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x24, #4083712
	ldr	x0, [x24, #2568]
	adrp	x8, #4059136
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4059136
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L438a8
	adrp	x8, #4083712
	ldr	x19, [x8, #2640]
	bl	sub_41d7c
	cmp	w0, #0
	mov	w8, #62965
	movk	w8, #245, lsl #16
	mov	w9, #2570
	movk	w9, #10, lsl #16
	csel	w2, w9, w8, ne
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	b	L43944
L438a8:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #4083712
	ldr	x20, [x8, #2640]
	cmp	x21, #1
	b.ne	L43900
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x20
	mov	w2, #16777215
	b	L43944
L43900:
	mov	w21, #62446
	movk	w21, #236, lsl #16
	adrp	x8, #4067328
	ldr	x1, [x8, #520]  // sel themed
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L43934
	adrp	x0, #3825664  // str "onSurface"
	add	x0, x0, #32
	mov	w1, #62446
	movk	w1, #236, lsl #16
	bl	sub_43964
	mov	x21, x0
L43934:
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x20
	mov	x2, x21
L43944:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 43a04 CLDTheme -textMuted @16@0:8
CLDTheme_textMuted_43a04:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x24, #4083712
	ldr	x0, [x24, #2568]
	adrp	x8, #4059136
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4059136
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L43aa0
	adrp	x8, #4083712
	ldr	x19, [x8, #2640]
	bl	sub_41d7c
	cmp	w0, #0
	mov	w8, #36494
	movk	w8, #142, lsl #16
	mov	w9, #28270
	movk	w9, #110, lsl #16
	csel	w2, w9, w8, ne
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x19
	b	L43b4c
L43aa0:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L43b00
	adrp	x8, #4083712
	ldr	x0, [x8, #2696]
	adrp	x8, #4063232
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2215936
	ldr	d1, [x8, #1904]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	b	L43b50
L43b00:
	mov	w21, #45734
	movk	w21, #159, lsl #16
	adrp	x8, #4083712
	ldr	x20, [x8, #2640]
	adrp	x8, #4067328
	ldr	x1, [x8, #520]  // sel themed
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L43b3c
	adrp	x0, #3825664  // str "onSurfaceVariant"
	add	x0, x0, #64
	mov	w1, #45734
	movk	w1, #159, lsl #16
	bl	sub_43964
	mov	x21, x0
L43b3c:
	adrp	x8, #4063232
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	x0, x20
	mov	x2, x21
L43b4c:
	bl	imp_objc_msgSend
L43b50:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 43b6c CLDTheme -hairline @16@0:8
CLDTheme_hairline_43b6c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x24, #4083712
	ldr	x0, [x24, #2568]
	adrp	x8, #4059136
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4059136
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L43c0c
	bl	sub_41d7c
	mov	x8, x0
	adrp	x9, #4083712
	ldr	x0, [x9, #2696]
	adrp	x9, #4063232
	ldr	x1, [x9, #24]  // sel colorWithWhite:alpha:
	tbz	w8, #0, L43c70
	adrp	x8, #2215936
	ldr	d1, [x8, #3160]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L43d50
L43c0c:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3801088  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L43c88
	adrp	x8, #4083712
	ldr	x0, [x8, #2696]
	adrp	x8, #4063232
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2215936
	ldr	d1, [x8, #3144]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L43d50
L43c70:
	adrp	x8, #2215936
	ldr	d1, [x8, #3152]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L43d50
L43c88:
	mov	w8, #16777215
	str	w8, [sp, #12]
	mov	x8, #20972
	movk	x8, #7864, lsl #16
	movk	x8, #60293, lsl #32
	movk	x8, #16305, lsl #48
	str	x8, [sp]
	adrp	x8, #4067328
	ldr	x1, [x8, #520]  // sel themed
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L43d2c
	bl	sub_43768
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #4063232
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3825664  // str "outline"
	add	x2, x2, #96
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x1, sp, #12
	mov	x2, sp
	bl	sub_43d70
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbz	w21, L43d2c
	adrp	x8, #4083712
	ldr	x0, [x8, #2640]
	ldr	w2, [sp, #12]
	ldr	d0, [sp]
	adrp	x8, #4067328
	ldr	x1, [x8, #528]  // sel colorFromHex:alpha:
	bl	imp_objc_msgSend
	b	L43d4c
L43d2c:
	adrp	x8, #4083712
	ldr	x0, [x8, #2696]
	adrp	x8, #4063232
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2215936
	ldr	d1, [x8, #3048]
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
L43d4c:
	mov	x29, x29
L43d50:
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_autorelease
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	ret

// @function 4412c CLDTheme -cardRadius d16@0:8
CLDTheme_cardRadius_4412c:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x24, #4079616
	ldr	x0, [x24, #2568]
	adrp	x8, #4055040
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4055040
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3796992  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L441a0
	fmov	d8, #18.00000000
	b	L44278
L441a0:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3796992  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L441e4
	fmov	d8, #30.00000000
	b	L44278
L441e4:
	adrp	x8, #4063232
	ldr	x1, [x8, #520]  // sel themed
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L44234
	bl	sub_43768
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3821568  // str "card"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L44238
L44234:
	mov	x19, #0
L44238:
	adrp	x8, #4059136
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #4055040
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L4426c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	L44270
L4426c:
	fmov	d8, #26.00000000
L44270:
	mov	x0, x19
	bl	imp_objc_release
L44278:
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret

// @function 44294 CLDTheme -groupRadius d16@0:8
CLDTheme_groupRadius_44294:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x24, #4079616
	ldr	x0, [x24, #2568]
	adrp	x8, #4055040
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #4055040
	ldr	x21, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3796992  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, #2
	b.ne	L44308
	fmov	d8, #12.00000000
	b	L443e0
L44308:
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #3796992  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #1
	b.ne	L4434c
	fmov	d8, #22.00000000
	b	L443e0
L4434c:
	adrp	x8, #4063232
	ldr	x1, [x8, #520]  // sel themed
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L4439c
	bl	sub_43768
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #4059136
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #3821568  // str "group"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	b	L443a0
L4439c:
	mov	x19, #0
L443a0:
	adrp	x8, #4059136
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #4055040
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L443d4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	L443d8
L443d4:
	fmov	d8, #18.00000000
L443d8:
	mov	x0, x19
	bl	imp_objc_release
L443e0:
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	ret

// @function 44414 CLDTheme -displayFontOfSize:weight: @32@0:8d16d24
CLDTheme_displayFontOfSize_weight__44414:
	stp	d9, d8, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v9.16b, v1.16b
	mov	v8.16b, v0.16b
	bl	sub_d4ae8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L4445c
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	b	L445e0
L4445c:
	adrp	x25, #4079616
	ldr	x0, [x25, #3112]
	adrp	x8, #4059136
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x26, #4079616
	ldr	x0, [x26, #2568]
	adrp	x8, #4055040
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #4055040
	ldr	x22, [x8, #2808]  // sel integerForKey:
	adrp	x2, #3796992  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, #2
	b.ne	L44508
	adrp	x8, #3702784
	ldr	x8, [x8, #536]
	ldr	x0, [x25, #3112]
	ldr	d0, [x8]
	fcmp	d0, d9
	fcsel	d1, d9, d0, gt
	adrp	x8, #4059136
	ldr	x1, [x8, #3736]  // sel monospacedSystemFontOfSize:weight:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L4454c
L44508:
	ldr	x0, [x26, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #3796992  // str "design.style"
	add	x2, x2, #1120
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #1
	b.ne	L44554
	mov	x0, x20
	bl	imp_objc_retain
L4454c:
	mov	x21, x0
	b	L445d8
L44554:
	adrp	x8, #4059136
	ldr	x1, [x8, #1624]  // sel fontDescriptor
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3702784
	ldr	x8, [x8, #464]
	ldr	x2, [x8]
	adrp	x8, #4063232
	ldr	x1, [x8, #536]  // sel fontDescriptorWithDesign:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L445c4
	ldr	x0, [x25, #3112]
	adrp	x8, #4063232
	ldr	x1, [x8, #544]  // sel fontWithDescriptor:size:
	mov	x2, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L445cc
L445c4:
	mov	x0, x20
	bl	imp_objc_retain
L445cc:
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
L445d8:
	mov	x0, x20
	bl	imp_objc_release
L445e0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_autorelease
	mov	x0, x21
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	d9, d8, [sp], #96
	ret

// @function 44610 CLDTheme -bodyFontOfSize:weight: @32@0:8d16d24
CLDTheme_bodyFontOfSize_weight__44610:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v1.16b
	mov	v9.16b, v0.16b
	bl	sub_d4ae8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L44648
	mov	x0, x19
	bl	imp_objc_retain
	b	L4466c
L44648:
	adrp	x8, #4079616
	ldr	x0, [x8, #3112]
	adrp	x8, #4059136
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	mov	v0.16b, v9.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L4466c:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 4468c CLDTheme +colorFromHex: @20@0:8I16
CLDTheme_class_colorFromHex__4468c:
	adrp	x8, #4063232
	ldr	x1, [x8, #528]  // sel colorFromHex:alpha:
	fmov	d0, #1.00000000
	b	imp_objc_msgSend

// @function 4469c CLDTheme +colorFromHex:alpha: @28@0:8I16d20
CLDTheme_class_colorFromHex_alpha__4469c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v0.16b
	mov	x19, x2
	adrp	x8, #4079616
	ldr	x0, [x8, #2696]
	bl	imp_objc_alloc
	ubfx	w8, w19, #16, #8
	ucvtf	d0, w8
	adrp	x8, #2211840
	ldr	d2, [x8, #3168]
	fdiv	d0, d0, d2
	ubfx	w8, w19, #8, #8
	ucvtf	d1, w8
	fdiv	d1, d1, d2
	and	w8, w19, #0xff
	ucvtf	d3, w8
	adrp	x8, #4063232
	ldr	x1, [x8, #552]  // sel initWithRed:green:blue:alpha:
	fdiv	d2, d3, d2
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_autoreleaseReturnValue
