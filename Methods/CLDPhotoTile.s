// @function 58f6c CLDPhotoTile -initWithNumber: @24@0:8Q16
CLDPhotoTile_initWithNumber__58f6c:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #432
	mov	x20, x2
	adrp	x8, #3620864
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #4001792
	ldr	x8, [x8, #1336]
	stp	x0, x8, [x29, #-232]
	adrp	x8, #3973120
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	adrp	x8, #3620864
	ldr	x8, [x8, #168]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	sub	x0, x29, #232
	bl	imp_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, L59ba0
	adrp	x8, #3997696
	ldr	x0, [x8, #2640]
	adrp	x8, #3973120
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stur	x0, [x29, #-248]
	adrp	x8, #3973120
	ldr	x25, [x8, #2984]  // sel layer
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	stur	x20, [x29, #-240]
	mov	x20, x0
	adrp	x8, #3969024
	ldr	x24, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #14.00000000
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3616768
	ldr	x8, [x8, #840]
	ldr	x20, [x8]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3969024
	ldr	x20, [x8, #4016]  // sel setClipsToBounds:
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	sub_58c6c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x0, [x8, #2648]
	adrp	x8, #3969024
	ldr	x21, [x8, #3184]  // sel new
	mov	x1, x21
	str	x21, [sp, #264]
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldrsw	x23, [x8, #2372]
	ldr	x8, [x19, x23]
	str	x0, [x19, x23]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x23]
	adrp	x8, #3969024
	ldr	x1, [x8, #3016]  // sel setContentMode:
	stur	x1, [x29, #-256]
	mov	w2, #2
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3973120
	ldr	x26, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x23]
	adrp	x8, #3969024
	ldr	x20, [x8, #3200]  // sel setTranslatesAutoresizingMaskIntoConstraints:
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x23]
	adrp	x8, #3969024
	ldr	x22, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x0, [x8, #2744]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldrsw	x21, [x8, #2376]
	ldr	x8, [x19, x21]
	str	x0, [x19, x21]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d8, #12.00000000
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3128]  // sel setBorderWidth:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x0, [x8, #2696]
	adrp	x8, #3973120
	ldr	x24, [x8, #104]  // sel whiteColor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x0, [x19, x21]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3144]  // sel setBorderColor:
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [x19, x21]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x21]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x0, [x8, #2648]
	bl	imp_objc_alloc
	mov	x25, x0
	adrp	x8, #3993600
	ldr	x26, [x8, #2664]
	nop
	ldr	x0, [x8, #2840]
	adrp	x8, #3973120
	ldr	x1, [x8, #8]  // sel configurationWithPointSize:weight:
	fmov	d0, #11.00000000
	mov	w2, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3973120
	ldr	x1, [x8, #16]  // sel systemImageNamed:withConfiguration:
	adrp	x2, #3723264  // str "checkmark"
	add	x2, x2, #256
	mov	x0, x26
	mov	x3, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3088]  // sel initWithImage:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldrsw	x28, [x8, #2380]
	ldr	x8, [x19, x28]
	str	x0, [x19, x28]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3969024
	ldr	x1, [x8, #3112]  // sel bg
	ldur	x27, [x29, #-248]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x19, x28]
	adrp	x8, #3969024
	ldr	x1, [x8, #3104]  // sel setTintColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x19, x28]
	ldur	x1, [x29, #-256]
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [x19, x28]
	mov	x1, x20
	mov	x25, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x19, x21]
	ldr	x2, [x19, x28]
	mov	x1, x22
	mov	x20, x22
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #264]
	bl	imp_objc_msgSend
	adrp	x8, #3997696
	ldrsw	x26, [x8, #2384]
	ldr	x8, [x19, x26]
	str	x0, [x19, x26]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #3993600
	ldr	x0, [x8, #2632]
	adrp	x8, #3973120
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stur	x1, [x29, #-256]
	ldur	x8, [x29, #-240]
	str	x8, [sp]
	adrp	x2, #3735552  // str "%lu"
	add	x2, x2, #2304
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #3969024
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3616768
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	adrp	x8, #3969024
	ldr	x1, [x8, #3232]  // sel bodyFontOfSize:weight:
	mov	x0, x27
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #3969024
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x27, #3993600
	ldr	x0, [x27, #2696]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #3969024
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #3973120
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #2125824
	ldr	d1, [x8, #1624]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, x26]
	adrp	x8, #3973120
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, x26]
	adrp	x8, #3973120
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #1.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	ldr	x0, [x19, x26]
	mov	x1, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, x26]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x8, [x8, #2712]
	str	x8, [sp, #200]
	ldr	x0, [x19, x23]
	adrp	x8, #3969024
	ldr	x22, [x8, #3344]  // sel leadingAnchor
	mov	x1, x22
	str	x22, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #264]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #256]
	adrp	x8, #3969024
	ldr	x25, [x8, #3392]  // sel constraintEqualToAnchor:
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]
	stur	x0, [x29, #-216]
	ldr	x0, [x19, x23]
	adrp	x8, #3969024
	ldr	x20, [x8, #3360]  // sel trailingAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #240]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #232]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]
	stur	x0, [x29, #-208]
	ldr	x0, [x19, x23]
	adrp	x8, #3969024
	ldr	x22, [x8, #3328]  // sel topAnchor
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #216]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #208]
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]
	stur	x0, [x29, #-200]
	ldr	x0, [x19, x23]
	adrp	x8, #3969024
	ldr	x27, [x8, #3352]  // sel bottomAnchor
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #184]
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #176]
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]
	stur	x0, [x29, #-192]
	ldr	x0, [x19, x21]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #160]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #152]
	adrp	x8, #3969024
	ldr	x23, [x8, #3336]  // sel constraintEqualToAnchor:constant:
	fmov	d0, #7.00000000
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]
	stur	x0, [x29, #-184]
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #136]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #128]
	fmov	d0, #-7.00000000
	mov	x0, x22
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]
	stur	x0, [x29, #-176]
	ldr	x0, [x19, x21]
	adrp	x8, #3969024
	ldr	x1, [x8, #3400]  // sel widthAnchor
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	adrp	x8, #3969024
	ldr	x20, [x8, #3376]  // sel constraintEqualToConstant:
	fmov	d8, #24.00000000
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	stur	x0, [x29, #-168]
	ldr	x0, [x19, x21]
	adrp	x8, #3969024
	ldr	x24, [x8, #3368]  // sel heightAnchor
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x1, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]
	stur	x0, [x29, #-160]
	ldr	x0, [x19, x28]
	adrp	x8, #3969024
	ldr	x20, [x8, #3384]  // sel centerXAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #72]
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #64]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]
	stur	x0, [x29, #-152]
	ldr	x0, [x19, x28]
	adrp	x8, #3969024
	ldr	x20, [x8, #3408]  // sel centerYAnchor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #40]
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]
	mov	x0, x22
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	stur	x0, [x29, #-144]
	ldr	x0, [x19, x26]
	ldr	x20, [sp, #112]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #16]
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #9.00000000
	mov	x0, x22
	mov	x1, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-136]
	ldr	x0, [x19, x26]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, #-6.00000000
	mov	x0, x20
	mov	x1, x23
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-128]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3977216
	ldr	x1, [x8, #1832]  // sel constraintEqualToAnchor:multiplier:
	adrp	x8, #2129920
	ldr	d0, [x8, #576]
	mov	x0, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-120]
	adrp	x8, #3993600
	ldr	x0, [x8, #2592]
	adrp	x8, #3969024
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #216
	mov	w3, #13
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3416]  // sel activateConstraints:
	ldr	x0, [sp, #200]
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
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
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #144]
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
	ldr	x0, [sp, #208]
	bl	imp_objc_release
	ldr	x0, [sp, #216]
	bl	imp_objc_release
	ldr	x0, [sp, #224]
	bl	imp_objc_release
	ldr	x0, [sp, #232]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #256]
	bl	imp_objc_release
	ldr	x0, [sp, #264]
	bl	imp_objc_release
	adrp	x8, #3977216
	ldr	x1, [x8, #1560]  // sel setIsAccessibilityElement:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3993600
	ldr	x20, [x8, #2632]
	adrp	x0, #3735552  // str "\u0424\u043e\u0442\u043e %lu"
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldur	x8, [x29, #-240]
	str	x8, [sp]
	mov	x0, x20
	ldur	x1, [x29, #-256]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3969024
	ldr	x1, [x8, #3624]  // sel setAccessibilityLabel:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3977216
	ldr	x1, [x8, #1840]  // sel applyPicked:animated:
	mov	x0, x19
	mov	w2, #0
	mov	w3, #0
	bl	imp_objc_msgSend
	ldur	x0, [x29, #-248]
	bl	imp_objc_release
L59ba0:
	ldur	x8, [x29, #-112]
	adrp	x9, #3616768
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L59be0
	mov	x0, x19
	add	sp, sp, #432
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L59be0:
	bl	imp___stack_chk_fail

// @function 59be4 CLDPhotoTile -applyPicked:animated: v24@0:8B16B20
CLDPhotoTile_applyPicked_animated__59be4:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x3
	mov	x21, x2
	mov	x22, x0
	adrp	x8, #3997696
	ldrsw	x8, [x8, #2388]
	strb	w2, [x0, x8]
	adrp	x8, #3993600
	ldr	x0, [x8, #2640]
	adrp	x8, #3969024
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #3616768
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #2125824
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #220
	nop
	adrp	x9, #3682304
	add	x9, x9, #1152
	stp	x8, x9, [sp, #24]
	str	x22, [sp, #40]
	strb	w21, [sp, #56]
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #48]
	adrp	x8, #3616768
	ldr	x8, [x8, #352]
	ldr	x8, [x8]
	adrp	x9, #3616768
	ldr	x9, [x9, #368]
	ldr	x9, [x9]
	cmp	w21, #0
	csel	x9, x9, xzr, ne
	orr	x2, x9, x8
	adrp	x8, #3977216
	ldr	x1, [x8, #1824]  // sel setAccessibilityTraits:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbz	w20, #0, L59ce8
	adrp	x8, #3993600
	ldr	x0, [x8, #2744]
	adrp	x8, #3969024
	ldr	x1, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	adrp	x8, #2125824
	ldr	d0, [x8, #1632]
	nop
	ldr	d2, [x8, #2008]
	nop
	ldr	d3, [x8, #1576]
	add	x20, sp, #8
	fmov	d1, xzr
	add	x3, sp, #8
	mov	w2, #6
	mov	x4, #0
	bl	imp_objc_msgSend
	b	L59cf4
L59ce8:
	add	x20, sp, #8
	add	x0, sp, #8
	bl	sub_59d20
L59cf4:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 5a0c8 CLDPhotoTile -.cxx_destruct v16@0:8
CLDPhotoTile__cxx_destruct_5a0c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2384]
	add	x0, x0, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2380]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2376]
	add	x0, x19, x8
	mov	x1, #0
	bl	imp_objc_storeStrong
	adrp	x8, #3993600
	ldrsw	x8, [x8, #2372]
	add	x0, x19, x8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong
