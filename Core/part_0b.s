// @function b0d4c   
sub_b0d4c:
	cbz	x1, Lb0d54
	ret
Lb0d54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	adrp	x8, #3637248
	ldr	x0, [x8, #3248]
	adrp	x8, #3616768
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3616768
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b14d8   
sub_b14d8:
	sub	sp, sp, #192
	stp	d15, d14, [sp, #32]
	stp	d13, d12, [sp, #48]
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	str	x0, [sp, #16]
	ldr	x0, [x22, #32]
	adrp	x8, #3608576
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	ldr	x0, [x22, #32]
	adrp	x8, #3608576
	ldr	x25, [x8, #3240]  // sel textMuted
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3608576
	ldr	x27, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1765376
	ldr	d0, [x8, #1624]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	fmov	d0, #-4.00000000
	ldp	d1, d2, [x22, #40]
	fadd	d9, d1, d0
	fmov	d0, #-2.00000000
	fadd	d10, d2, d0
	adrp	x8, #3633152
	ldr	x0, [x8, #2696]
	adrp	x8, #3612672
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	adrp	x8, #1765376
	ldr	d1, [x8, #1632]
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3612672
	ldr	x24, [x8, #2256]  // sel setFill
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x19, #3633152
	ldr	x0, [x19, #3200]
	adrp	x8, #3616768
	ldr	x26, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d8, #2.00000000
	fmov	d12, #1.00000000
	fmov	d11, #7.00000000
	mov	x1, x26
	mov	v0.16b, v8.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	mov	v4.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3612672
	ldr	x23, [x8, #2264]  // sel fill
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x22, #32]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #1765376
	ldr	d0, [x8, #1656]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3612672
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	mov	x1, x26
	mov	v0.16b, v8.16b
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v10.16b
	mov	v4.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3612672
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	adrp	x8, #3612672
	ldr	x1, [x8, #2296]  // sel stroke
	str	x20, [sp, #8]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3200]
	adrp	x8, #3612672
	ldr	x27, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d9, #6.00000000
	fmov	d13, #3.50000000
	mov	x1, x27
	mov	v0.16b, v9.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	adrp	x8, #1765376
	ldr	d8, [x8, #1984]
	fmov	d0, #12.00000000
	fmov	d12, #6.50000000
	fmov	d14, #2.50000000
	mov	x1, x26
	mov	v1.16b, v12.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v14.16b
	mov	v4.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	fmov	d0, #20.00000000
	fmov	d2, #8.00000000
	mov	x1, x26
	mov	v1.16b, v12.16b
	mov	v3.16b, v14.16b
	str	d8, [sp]
	mov	v4.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	ldr	d0, [x22, #40]
	fmov	d1, #-9.50000000
	fadd	d0, d0, d1
	mov	x1, x27
	mov	v1.16b, v9.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	fmov	d0, #-11.00000000
	ldp	d2, d1, [x22, #40]
	fadd	d14, d1, d0
	fmov	d0, #-10.00000000
	fadd	d15, d2, d0
	ldr	x0, [x22, #32]
	adrp	x8, #3608576
	ldr	x1, [x8, #2960]  // sel surface2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	fmov	d12, #5.00000000
	mov	x1, x26
	mov	v0.16b, v12.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v15.16b
	mov	v3.16b, v11.16b
	mov	v4.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x25, #0
	ldr	x8, [x22, #56]
	cmp	x8, #0
	mov	w9, #4
	cinc	x20, x9, eq
	scvtf	d0, x20
	adrp	x9, #1769472
	ldr	d1, [x9, #768]
	nop
	ldr	d9, [x9, #776]
	adrp	x9, #1765376
	ldr	d11, [x9, #3632]
	fdiv	d15, d15, d0
	fadd	d13, d14, d1
	fmov	d8, #0.50000000
	fadd	d14, d14, d8
Lb18b4:
	scvtf	d0, x25
	fadd	d0, d0, d8
	fmul	d0, d15, d0
	fadd	d10, d0, d12
	cmp	x25, #2
	b.ne	Lb1904
	cbnz	x8, Lb1904
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3200]
	fmov	d0, #-3.00000000
	fadd	d0, d10, d0
	mov	x1, x26
	mov	v1.16b, v14.16b
	fmov	d2, #6.00000000
	mov	v3.16b, v2.16b
	fmov	d4, #2.00000000
	bl	imp_objc_msgSend
	b	Lb192c
Lb1904:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3200]
	fadd	d0, d10, d9
	mov	x1, x27
	mov	v1.16b, v13.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
Lb192c:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x25, x25, #1
	ldr	x8, [x22, #56]
	cmp	x20, x25
	b.ne	Lb18b4
	cmp	x8, #1
	b.le	Lb1a74
	cmp	x8, #2
	b.eq	Lb1974
	ldr	d0, [x22, #40]
	fmov	d1, #-13.00000000
	fadd	d12, d0, d1
Lb1974:
	ldr	x0, [sp, #24]
	mov	x1, x24
	bl	imp_objc_msgSend
	ldr	x0, [x19, #3200]
	fmov	d1, #12.50000000
	fmov	d2, #8.00000000
	mov	x1, x27
	mov	v0.16b, v12.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x22, #32]
	adrp	x8, #3608576
	ldr	x1, [x8, #3112]  // sel bg
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	adrp	x8, #1765376
	ldr	d0, [x8, #3672]
	fadd	d0, d12, d0
	adrp	x8, #3616768
	ldr	x22, [x8, #1672]  // sel bezierPathWithRect:
	fmov	d1, #14.00000000
	fmov	d8, #5.00000000
	mov	x1, x22
	ldr	d9, [sp]
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x19, #3200]
	fmov	d0, #1.50000000
	fadd	d0, d12, d0
	adrp	x8, #1769472
	ldr	d1, [x8, #784]
	mov	x1, x22
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lb1a74:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	ldp	d13, d12, [sp, #48]
	ldp	d15, d14, [sp, #32]
	add	sp, sp, #192
	b	imp_objc_release

// @function b2540   
sub_b2540:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x8, [x22, #40]
	cmp	x8, #2
	b.eq	Lb26e8
	cmp	x8, #1
	b.ne	Lb2874
	adrp	x26, #3629056
	ldr	x0, [x26, #3200]
	adrp	x8, #3612672
	ldr	x21, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d8, #1.00000000
	fmov	d1, #7.00000000
	fmov	d2, #28.00000000
	fmov	d3, #16.00000000
	fmov	d4, #8.00000000
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x22, #32]
	adrp	x8, #3604480
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1761280
	ldr	d0, [x8, #1632]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3608576
	ldr	x23, [x8, #2256]  // sel setFill
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3608576
	ldr	x22, [x8, #2264]  // sel fill
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x27, #3629056
	ldr	x0, [x27, #2696]
	adrp	x8, #3608576
	ldr	x24, [x8, #24]  // sel colorWithWhite:alpha:
	fmov	d1, #0.75000000
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3608576
	ldr	x1, [x8, #2272]  // sel setStroke
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3608576
	ldr	x1, [x8, #2288]  // sel setLineWidth:
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x8, #3608576
	ldr	x1, [x8, #2296]  // sel stroke
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x0, [x27, #2696]
	adrp	x8, #1761280
	ldr	d1, [x8, #1672]
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x26, #3200]
	fmov	d0, #4.00000000
	fmov	d2, #12.00000000
	fmov	d1, #10.00000000
	fmov	d4, #5.00000000
	mov	x1, x21
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	Lb2970
Lb26e8:
	adrp	x23, #3629056
	ldr	x0, [x23, #2696]
	adrp	x8, #3604480
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3608576
	ldr	x20, [x8, #2256]  // sel setFill
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x24, #3629056
	ldr	x0, [x24, #3200]
	adrp	x8, #3612672
	ldr	x1, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d0, #1.00000000
	fmov	d2, #28.00000000
	fmov	d4, #7.00000000
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3608576
	ldr	x21, [x8, #2264]  // sel fill
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x23, #2696]
	adrp	x8, #3608576
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	w25, #0
	adrp	x8, #3608576
	ldr	x22, [x8, #3680]  // sel bezierPathWithOvalInRect:
	mov	w26, #6
	orr	w27, wzr, #0x7
	fmov	d8, #3.50000000
Lb27b0:
	madd	w8, w25, w26, w27
	scvtf	d9, w8
	mov	w28, #7
Lb27bc:
	ldr	x0, [x24, #3200]
	scvtf	d0, w28
	mov	x1, x22
	mov	v1.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	add	w28, w28, #6
	cmp	w28, #25
	b.ne	Lb27bc
	add	w25, w25, #1
	cmp	w25, #3
	b.ne	Lb27b0
	adrp	x8, #3629056
	ldr	x0, [x8, #2640]
	adrp	x8, #3608576
	ldr	x1, [x8, #2680]  // sel colorFromHex:
	mov	w2, #6433
	movk	w2, #215, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #3200]
	fmov	d0, #21.00000000
	fmov	d1, #4.00000000
	fmov	d2, #5.00000000
	mov	x1, x22
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	b	Lb296c
Lb2874:
	ldr	x0, [x22, #32]
	adrp	x8, #3608576
	ldr	x21, [x8, #2256]  // sel setFill
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x25, #3629056
	ldr	x0, [x25, #3200]
	adrp	x8, #3612672
	ldr	x20, [x8, #776]  // sel bezierPathWithRoundedRect:cornerRadius:
	fmov	d0, #1.00000000
	fmov	d1, #7.00000000
	fmov	d2, #28.00000000
	fmov	d3, #16.00000000
	fmov	d4, #8.00000000
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3608576
	ldr	x23, [x8, #2264]  // sel fill
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x22, #32]
	adrp	x8, #3604480
	ldr	x1, [x8, #4024]  // sel colorWithAlphaComponent:
	adrp	x8, #1761280
	ldr	d0, [x8, #1656]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3629056
	ldr	x0, [x8, #2696]
	adrp	x8, #3608576
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #3200]
	fmov	d0, #4.00000000
	fmov	d2, #12.00000000
	fmov	d1, #10.00000000
	fmov	d4, #5.00000000
	mov	x1, x20
	mov	v3.16b, v1.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x23
Lb296c:
	bl	imp_objc_msgSend
Lb2970:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	b	imp_objc_release

// @function b31cc   
sub_b31cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3608576
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b3200   
sub_b3200:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	cbz	x1, Lb3248
	cmp	x1, #1
	b.ne	Lb3298
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3612672
	ldr	x1, [x8, #2104]  // sel enterTransferCode
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	b	imp_objc_release
Lb3248:
	adrp	x8, #3248128
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1757184
	ldr	d0, [x8, #1600]
	adr	x8, #100
	nop
	adrp	x9, #3252224
	add	x9, x9, #384
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x19, x8, #32
	add	x1, x0, #32
	mov	x0, x19
	bl	imp_objc_copyWeak
	add	x0, sp, #8
	bl	sub_2198b4
	mov	x0, x19
	bl	imp_objc_destroyWeak
Lb3298:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b32c0   
sub_b32c0:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x1
	adrp	x8, #3248128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	adrp	x8, #3624960
	ldr	x8, [x8, #2728]
	str	x8, [sp, #24]
	add	x19, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	str	x0, [sp, #32]
	tbz	w21, #0, Lb3360
	adrp	x0, #3395584  // str "\u0417\u0430\u043f\u0440\u043e\u0441 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d"
	add	x0, x0, #3456
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3395584  // str "\u0410\u0434\u043c\u0438\u043d\u044b SkyTok \u0443\u0432\u0438\u0434\u044f\u0442 \u0435\u0433\u043e \u0432 Telegram-\u0431\u043e\u0442\u0435. \u041a\u043e\u0433\u0434\u0430 \u043f\u0440\u0438\u0432\u044f\u0436\u0443\u0442, \u043f\u0440\u043e\u0441\u0442\u043e \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0435. \u0415\u0441\u043b\u0438 \u0436\u0434\u0430\u0442\u044c \u043d\u0435 \u0445\u043e\u0447\u0435\u0442\u0441\u044f, \u043d\u0430\u043f\u0438\u0448\u0438 \u0432 \u0431\u043e\u0442 @SkyTok_Robot."
	add	x0, x0, #3488
	bl	sub_38ac0
	mov	x23, x0
	str	wzr, [sp, #20]
	adrp	x22, #3379200  // str "paperplane"
	add	x22, x22, #160
	mov	w28, #1
	mov	x19, x0
	b	Lb338c
Lb3360:
	adrp	x0, #3354624  // str "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"
	add	x0, x0, #192
	bl	sub_38ac0
	mov	x23, x0
	mov	w28, #0
	adrp	x22, #3358720  // str "exclamationmark.triangle"
	add	x22, x22, #960
	mov	w8, #1
	str	w8, [sp, #20]
	mov	x21, x0
	mov	x19, x24
Lb338c:
	mov	x0, x23
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x0, #3354624  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #48]
	adrp	x20, #3624960
	ldr	x0, [x20, #2592]
	adrp	x8, #3600384
	ldr	x26, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x22, [sp, #40]
	ldr	x0, [x20, #2592]
	add	x2, sp, #40
	mov	x1, x26
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3317760
	add	x8, x8, #3184
	str	x8, [sp]
	ldp	x0, x20, [sp, #24]
	mov	x2, x20
	mov	x3, x21
	mov	x4, x19
	mov	x5, x27
	mov	x6, x26
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	cbz	w28, Lb3460
	mov	x0, x23
	bl	imp_objc_release
Lb3460:
	ldr	w8, [sp, #20]
	cbz	w8, Lb3470
	mov	x0, x23
	bl	imp_objc_release
Lb3470:
	cbz	w28, Lb347c
	mov	x0, x21
	bl	imp_objc_release
Lb347c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3248128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb34bc
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
Lb34bc:
	bl	imp___stack_chk_fail

// @function b34c0   
sub_b34c0:
	ret

// @function b34c4   
sub_b34c4:
	ret

// @function b38ac   
sub_b38ac:
	sub	sp, sp, #160
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3248128
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #72]
	ldr	x0, [x0, #32]
	adrp	x8, #3600384
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	sub	x22, x0, #1
	add	x20, x20, #40
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	cmp	x22, x19
	b.ne	Lb3980
	adrp	x0, #3375104  // str "\u0426\u0432\u0435\u0442 \u043d\u0438\u043a\u0430"
	add	x0, x0, #2048
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3608576
	ldr	x1, [x8, #3248]  // sel pickColorForKey:title:
	adrp	x2, #3366912  // str "_nickColor"
	add	x2, x2, #3616
	mov	x0, x21
	mov	x3, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #3248128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb3ba0
	mov	x0, x21
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	add	sp, sp, #160
	b	imp_objc_release
Lb3980:
	adrp	x8, #3612672
	ldr	x1, [x8, #2088]  // sel paletteHex
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3600384
	ldr	x21, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x24, #3624960
	adrp	x25, #3600384
	cbz	x0, Lb3a18
	ldr	x0, [x24, #2928]
	ldr	x1, [x25, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3608576
	ldr	x1, [x8, #3280]  // sel setNickGradientOn:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lb3a18:
	adrp	x8, #3366912  // str "color"
	add	x8, x8, #3648
	str	x8, [sp, #40]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, Lb3a40
	mov	w26, #0
	mov	x21, x19
	b	Lb3a64
Lb3a40:
	adrp	x8, #3624960
	ldr	x0, [x8, #3320]
	adrp	x8, #3604480
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	w26, #1
Lb3a64:
	adrp	x8, #3366912  // str "grad"
	add	x8, x8, #4064
	stp	x8, x21, [sp, #48]
	adrp	x8, #3624960
	ldr	x23, [x8, #2576]
	ldr	x0, [x24, #2928]
	ldr	x1, [x25, #2720]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3612672
	ldr	x1, [x8, #464]  // sel nickGradientOn
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
	adrp	x8, #3624960
	ldr	x0, [x8, #2584]
	adrp	x8, #3600384
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #56
	add	x3, sp, #40
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3248128
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1757184
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #184
	nop
	adrp	x9, #3252224
	add	x9, x9, #384
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #32
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_copyWeak
	mov	x1, sp
	mov	x0, x25
	bl	sub_219ed0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	w26, Lb3b5c
	mov	x0, x21
	bl	imp_objc_release
Lb3b5c:
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #72]
	adrp	x9, #3248128
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb3ba0
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	add	sp, sp, #160
	ret
Lb3ba0:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b3bbc   
sub_b3bbc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3608576
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b3ff8   
sub_b3ff8:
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
	adrp	x8, #3600384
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
	adrp	x8, #3600384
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

// @function b4228   
sub_b4228:
	tbz	w1, #0, Lb4230
	ret
Lb4230:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	w2, #0
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b45e0   
sub_b45e0:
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
	adrp	x8, #3600384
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
	adrp	x8, #3600384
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

// @function b46c0   
sub_b46c0:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	str	x0, [sp]
	adrp	x8, #3244032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3620864
	ldr	x0, [x8, #2784]
	adrp	x8, #3596288
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #3596288
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #80
	add	x3, sp, #160
	str	x0, [sp, #24]
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lb4844
	mov	x23, x0
	ldr	x8, [sp, #96]
	ldr	x20, [x8]
	adrp	x24, #3620864
Lb4768:
	mov	x19, #0
	adrp	x8, #3596288
	ldr	x25, [x8, #2720]  // sel shared
	adrp	x8, #3604480
	ldr	x26, [x8, #2712]  // sel isBadgeHidden:
	adrp	x8, #3596288
	ldr	x27, [x8, #3520]  // sel count
	nop
	ldr	x8, [x8, #3936]
	str	x8, [sp, #16]
Lb4790:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lb47a8
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
Lb47a8:
	ldr	x8, [sp, #88]
	ldr	x28, [x8, x19, lsl #3]
	ldr	x0, [x24, #2928]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x26
	mov	x2, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, Lb47e4
	mov	x0, x21
	bl	imp_objc_release
	b	Lb4814
Lb47e4:
	ldr	x0, [sp, #32]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x22, #28
	b.hi	Lb4814
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #16]
	mov	x2, x28
	bl	imp_objc_msgSend
Lb4814:
	add	x19, x19, #1
	cmp	x19, x23
	b.lo	Lb4790
	add	x2, sp, #80
	add	x3, sp, #160
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, Lb4768
	b	Lb4850
Lb4844:
	adrp	x8, #3596288
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #16]
Lb4850:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	adrp	x2, #3387392  // str "_v"
	add	x2, x2, #2528
	ldr	x19, [sp, #32]
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	adrp	x8, #3371008  // str "order"
	add	x8, x8, #2144
	stp	x8, x19, [sp, #144]
	adrp	x8, #3620864
	ldr	x0, [x8, #2584]
	adrp	x8, #3596288
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #152
	add	x3, sp, #144
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3244032
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	adrp	x8, #1753088
	ldr	d0, [x8, #1600]
	adr	x8, #216
	nop
	adrp	x9, #3248128
	add	x9, x9, #384
	str	d0, [sp, #48]
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x22, x8, #32
	ldr	x8, [sp]
	add	x21, x8, #32
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #40
	mov	x0, x23
	bl	sub_219ed0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3244032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb4974
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
Lb4974:
	bl	imp___stack_chk_fail
	b	Lb497c
Lb497c:
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b4994   
sub_b4994:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b4c40   
sub_b4c40:
	sub	sp, sp, #160
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x21, x0
	adrp	x8, #3244032
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	cmp	x1, #1
	b.eq	Lb4d04
	cbnz	x1, Lb4dc4
	add	x21, x21, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #3240]  // sel setGradFirst:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3244032
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x8, #1753088
	ldr	d0, [x8, #1600]
	str	d0, [sp, #56]
	adr	x8, #336
	nop
	adrp	x9, #3244032
	add	x9, x9, #2176
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3608576
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #48
	mov	x0, x19
	mov	w3, #0
	bl	imp_objc_msgSend
	b	Lb4db4
Lb4d04:
	adrp	x8, #3362816  // str "ownerGrad"
	add	x8, x8, #3904
	stur	x8, [x29, #-56]
	adrp	x8, #3620864
	ldr	x0, [x8, #3320]
	adrp	x8, #3600384
	ldr	x1, [x8, #3832]  // sel null
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-48]
	adrp	x8, #3620864
	ldr	x0, [x8, #2584]
	adrp	x8, #3596288
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #48
	sub	x3, x29, #56
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3244032
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1753088
	ldr	d0, [x8, #1600]
	adr	x8, #256
	nop
	adrp	x9, #3248128
	add	x9, x9, #384
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	add	x1, x21, #32
	mov	x0, x20
	bl	imp_objc_copyWeak
	add	x1, sp, #8
	mov	x0, x22
	bl	sub_219ed0
	mov	x0, x22
	bl	imp_objc_release
Lb4db4:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
Lb4dc4:
	ldur	x8, [x29, #-40]
	adrp	x9, #3244032
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb4df0
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	add	sp, sp, #160
	ret
Lb4df0:
	bl	imp___stack_chk_fail
	b	Lb4df8
Lb4df8:
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b4e10   
sub_b4e10:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3391488  // str "\u041f\u0435\u0440\u0432\u044b\u0439 \u0446\u0432\u0435\u0442 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442\u0430"
	add	x0, x0, #3712
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #3248]  // sel pickColorForKey:title:
	adrp	x2, #3362816  // str "_ownerGrad"
	add	x2, x2, #3840
	mov	x0, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b4e74   
sub_b4e74:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b5358   
sub_b5358:
	ret

// @function b535c   
sub_b535c:
	sub	sp, sp, #224
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x0
	cbz	x1, Lb5448
	cmp	x1, #1
	b.eq	Lb5544
	cmp	x1, #2
	b.ne	Lb55d4
	ldr	x19, [x20, #32]
	add	x21, x20, #40
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #3272]  // sel setGradBadge:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #3240]  // sel setGradFirst:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #768]
	str	x8, [sp, #104]
	adrp	x8, #1748992
	ldr	d0, [x8, #1600]
	str	d0, [sp, #112]
	adr	x8, #524
	nop
	adrp	x9, #3239936
	add	x9, x9, #2176
	stp	x8, x9, [sp, #120]
	add	x8, sp, #104
	add	x19, x8, #32
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3604480
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #104
	mov	x0, x20
	mov	w3, #0
	bl	imp_objc_msgSend
	b	Lb55c4
Lb5448:
	adrp	x8, #3616768
	ldr	x23, [x8, #2728]
	add	x26, x20, #40
	mov	x0, x26
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x0, #3346432  // str "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #896
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3346432  // str "\u0434\u043e 32 \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"
	add	x0, x0, #928
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x20, #32]
	adrp	x8, #3596288
	ldr	x1, [x8, #2504]  // sel title
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	adrp	x8, #1748992
	ldr	d0, [x8, #1600]
	str	d0, [sp, #64]
	adr	x8, #432
	nop
	adrp	x9, #3244032
	add	x9, x9, #608
	stp	x8, x9, [sp, #72]
	add	x8, sp, #56
	add	x19, x8, #40
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #3592192
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	add	x6, sp, #56
	mov	x0, x23
	mov	x2, x21
	mov	x3, x22
	mov	x4, x24
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [sp, #88]
	b	Lb55c4
Lb5544:
	add	x22, x20, #40
	mov	x0, x22
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1748992
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #1236
	nop
	adrp	x9, #3244032
	add	x9, x9, #1152
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x19, x8, #40
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_copyWeak
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3604480
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #8
	mov	x0, x21
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x20, [sp, #40]
Lb55c4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
Lb55d4:
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	add	sp, sp, #224
	ret
	b	Lb55f8
	b	Lb55f8
Lb55f8:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b5610   
sub_b5610:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3387392  // str "\u041f\u0435\u0440\u0432\u044b\u0439 \u0446\u0432\u0435\u0442 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442\u0430"
	add	x0, x0, #3712
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #3248]  // sel pickColorForKey:title:
	adrp	x2, #3358720  // str "_badgeGrad"
	add	x2, x2, #3936
	mov	x0, x19
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b5674   
sub_b5674:
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x24, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3616768
	ldr	x21, [x8, #2728]
	add	x23, x24, #40
	mov	x0, x23
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3346432  // str "\u041e\u043f\u0438\u0441\u0430\u043d\u0438\u0435"
	add	x0, x0, #448
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3346432  // str "\u0437\u0430 \u0447\u0442\u043e \u0432\u044b\u0434\u0430\u043d"
	add	x0, x0, #960
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x24, #32]
	adrp	x8, #3596288
	ldr	x1, [x8, #2664]  // sel desc
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1748992
	ldr	d0, [x8, #1600]
	adr	x8, #224
	nop
	str	d0, [sp, #16]
	adrp	x9, #3309568
	add	x9, x9, #2496
	stp	x8, x9, [sp, #24]
	ldr	x0, [x24, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	mov	x0, x26
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #48]
	add	x8, sp, #8
	add	x26, x8, #48
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_copyWeak
	adrp	x8, #3592192
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	add	x6, sp, #8
	mov	x0, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x22
	mov	x5, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	add	sp, sp, #144
	ret
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b57f8   
sub_b57f8:
	sub	sp, sp, #192
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x21, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3358720  // str "custom"
	add	x8, x8, #3968
	str	x8, [sp, #88]
	ldr	x0, [x21, #32]
	adrp	x8, #3596288
	ldr	x1, [x8, #2464]  // sel bid
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3358720  // str "title"
	add	x11, x8, #4000
	ldr	x8, [x21, #40]
	adrp	x9, #3334144  // str ""
	add	x9, x9, #2368
	cmp	x8, #0
	csel	x8, x9, x8, eq
	adrp	x10, #3358720  // str "desc"
	add	x10, x10, #4032
	stp	x11, x10, [sp, #40]
	cmp	x19, #0
	csel	x9, x9, x19, eq
	str	x8, [sp, #56]
	stp	x9, x0, [sp, #64]
	adrp	x25, #3616768
	ldr	x0, [x25, #2584]
	adrp	x8, #3592192
	ldr	x24, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #56
	add	x3, sp, #40
	mov	x1, x24
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
	ldr	x0, [x25, #2584]
	add	x2, sp, #80
	add	x3, sp, #72
	mov	x1, x24
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-80]
	ldr	x0, [x25, #2584]
	sub	x2, x29, #80
	add	x3, sp, #88
	mov	x1, x24
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1748992
	ldr	d0, [x8, #1600]
	adr	x8, #184
	nop
	adrp	x9, #3244032
	add	x9, x9, #384
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #32
	add	x1, x21, #48
	mov	x0, x24
	bl	imp_objc_copyWeak
	mov	x1, sp
	mov	x0, x25
	bl	sub_219ed0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #3239936
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb59c4
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	add	sp, sp, #192
	ret
Lb59c4:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b59e0   
sub_b59e0:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b5a40   
sub_b5a40:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3604480
	ldr	x1, [x8, #2144]  // sel pickCustomBadgePicture:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b5d88   
sub_b5d88:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x21, x1
	mov	x22, x0
	adrp	x23, #3239936
	ldr	x23, [x23, #768]
	str	x23, [sp, #96]
	adrp	x8, #1748992
	ldr	d8, [x8, #1600]
	adr	x8, #404
	nop
	adrp	x9, #3239936
	add	x9, x9, #2272
	str	d8, [sp, #104]
	stp	x8, x9, [sp, #112]
	add	x8, sp, #96
	add	x19, x8, #40
	add	x20, x0, #40
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_copyWeak
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	str	x0, [sp, #128]
	cmp	x21, #2
	b.eq	Lb5e2c
	cmp	x21, #1
	b.eq	Lb5e80
	cbnz	x21, Lb5ef8
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	add	x1, sp, #96
	bl	sub_1d0784
	mov	x0, x20
	b	Lb5e78
Lb5e2c:
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	str	x23, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #844
	nop
	adrp	x9, #3309568
	add	x9, x9, #1760
	stp	x8, x9, [sp, #24]
	add	x0, sp, #96
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x1, sp, #8
	mov	x0, x20
	bl	sub_1d0784
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
Lb5e78:
	bl	imp_objc_release
	b	Lb5ef8
Lb5e80:
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	str	x23, [sp, #48]
	str	d8, [sp, #56]
	adr	x8, #288
	nop
	adrp	x9, #3305472
	add	x9, x9, #4064
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x21, x8, #40
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_copyWeak
	add	x0, sp, #96
	bl	imp_objc_retain
	str	x0, [sp, #80]
	adrp	x8, #3604480
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #48
	mov	x0, x22
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
Lb5ef8:
	add	x0, sp, #96
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	d9, d8, [sp, #144]
	add	sp, sp, #224
	ret
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	Lb5f40
	mov	x20, x0
Lb5f40:
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b5f54   
sub_b5f54:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	add	x20, x0, #40
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3604480
	ldr	x1, [x8, #2160]  // sel publishCustomBadge:image:
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b5fb4   
sub_b5fb4:
	sub	sp, sp, #144
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #3239936
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3346432  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #480
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3383296  // str "png"
	add	x8, x8, #4032
	adrp	x9, #3383296  // str "webp"
	add	x9, x9, #4064
	adrp	x10, #3387392  // str "heic"
	add	x10, x10, #0
	stp	x8, x9, [sp, #48]
	adrp	x8, #3387392  // str "jpg"
	add	x8, x8, #32
	adrp	x9, #3387392  // str "jpeg"
	add	x9, x9, #64
	stp	x10, x8, [sp, #64]
	str	x9, [sp, #80]
	adrp	x8, #3612672
	ldr	x0, [x8, #2592]
	adrp	x8, #3588096
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3235840
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1744896
	ldr	d0, [x8, #1600]
	adr	x8, #140
	nop
	str	d0, [sp, #16]
	adrp	x9, #3305472
	add	x9, x9, #3328
	stp	x8, x9, [sp, #24]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x4, #0
	bl	sub_6403c
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-40]
	adrp	x9, #3235840
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb60f8
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	add	sp, sp, #144
	ret
Lb60f8:
	bl	imp___stack_chk_fail

// @function b60fc   
sub_b60fc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x2, x1
	mov	x19, x0
	adrp	x8, #3612672
	ldr	x20, [x8, #2664]
	nop
	ldr	x0, [x8, #2888]
	adrp	x8, #3596288
	ldr	x1, [x8, #352]  // sel dataWithContentsOfURL:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3588096
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, Lb6178
	ldr	x0, [x19, #32]
	ldr	x8, [x0, #16]
	mov	x1, x20
	blr	x8
Lb6178:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b618c   
sub_b618c:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3612672
	ldr	x0, [x8, #3872]
	adrp	x8, #3600384
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3342336  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #480
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3387392  // str "\u0443\u0431\u0438\u0440\u0430\u044e \u0444\u043e\u043d\u2026"
	add	x0, x0, #96
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #2168]  // sel setTitle:subtitle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	w0, #25
	mov	x1, #0
	bl	imp_dispatch_get_global_queue
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3235840
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1744896
	ldr	d0, [x8, #1600]
	adr	x8, #148
	nop
	adrp	x9, #3235840
	add	x9, x9, #2416
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	stp	x19, x21, [sp, #40]
	ldr	x0, [x20, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x1, sp, #8
	mov	x0, x22
	bl	imp_dispatch_async
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function b62ec   
sub_b62ec:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	ldr	x0, [x0, #32]
	bl	sub_447cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3235840
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1744896
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #124
	nop
	adrp	x9, #3235840
	add	x9, x9, #2416
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3235840
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function b63a8   
sub_b63a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldp	x8, x20, [x0, #32]
	cbz	x8, Lb6438
	mov	x19, x0
	adrp	x0, #3342336  // str "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0431\u0435\u0439\u0434\u0436\u0430"
	add	x0, x0, #480
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3387392  // str "\u0444\u043e\u043d \u0443\u0431\u0440\u0430\u043d"
	add	x0, x0, #160
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	ldr	x1, [x19, #32]
	ldr	x2, [x0, #16]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2
Lb6438:
	adrp	x0, #3387392  // str "\u041d\u0435 \u043d\u0430\u0448\u0451\u043b \u043e\u0431\u044a\u0435\u043a\u0442 \u043d\u0430 \u0444\u043e\u0442\u043e"
	add	x0, x0, #128
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3600384
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b6904   
sub_b6904:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3592192
	ldr	x20, [x8, #696]  // sel size
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	ldrb	w8, [x19, #48]
	cbz	w8, Lb6974
	ldr	d4, [x19, #40]
	fcmp	d8, d1
	fcsel	d0, d1, d8, mi
	fdiv	d3, d4, d0
	fmul	d2, d8, d3
	fsub	d0, d4, d2
	fmov	d5, #0.50000000
	fmul	d0, d0, d5
	fmul	d3, d1, d3
	fsub	d1, d4, d3
	fmul	d4, d1, d5
	b	Lb69a8
Lb6974:
	fcmp	d8, d1
	fcsel	d2, d8, d1, mi
	ldr	d0, [x19, #40]
	fdiv	d3, d0, d2
	fsub	d0, d8, d2
	fmov	d4, #-0.50000000
	fmul	d0, d0, d4
	fmul	d0, d0, d3
	fsub	d2, d1, d2
	fmul	d2, d2, d4
	fmul	d4, d2, d3
	fmul	d2, d8, d3
	fmul	d3, d1, d3
Lb69a8:
	ldr	x0, [x19, #32]
	adrp	x8, #3592192
	ldr	x1, [x8, #736]  // sel drawInRect:
	mov	v1.16b, v4.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function b69c8   
sub_b69c8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3596288
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b6cc8   
sub_b6cc8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	ldr	x20, [x0, #32]
	adrp	x8, #3235840
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1744896
	ldr	d0, [x8, #1600]
	adr	x8, #112
	nop
	adrp	x9, #3239936
	add	x9, x9, #384
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x19, x8, #32
	add	x1, x0, #40
	mov	x0, x19
	bl	imp_objc_copyWeak
	add	x3, sp, #8
	mov	x0, x20
	mov	w1, #0
	mov	x2, #0
	bl	sub_21b89c
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b6d60   
sub_b6d60:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3596288
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b6dc0   
sub_b6dc0:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x22, [x21, #32]
	adrp	x8, #3235840
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1744896
	ldr	d0, [x8, #1600]
	adr	x8, #124
	nop
	adrp	x9, #3239936
	add	x9, x9, #384
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	add	x1, x21, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	add	x3, sp, #8
	mov	x0, x22
	mov	w1, #1
	mov	x2, x19
	bl	sub_21b89c
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b6e78   
sub_b6e78:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3596288
	ldr	x1, [x8, #3256]  // sel socialDone:msg:
	mov	x2, x19
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b740c   
sub_b740c:
	ret

// @function b7410   
sub_b7410:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x2, x1
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3584000
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3608576
	ldr	x0, [x8, #2928]
	adrp	x8, #3584000
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3588096
	ldr	x1, [x8, #2632]  // sel nameForUID:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3596288
	ldr	x1, [x8, #608]  // sel ownerRecommend:name:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function b7ca0   
sub_b7ca0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	adrp	x8, #3608576
	ldr	x0, [x8, #2568]
	adrp	x8, #3584000
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	eor	w20, w20, #0x1
	ldr	x0, [x19, #32]
	adrp	x8, #3584000
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3383296  // str "sponsor.off."
	add	x0, x0, #448
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	mov	x0, x22
	mov	x2, x20
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3592192
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function b80b0   
sub_b80b0:
	ret

// @function b80b4   
sub_b80b4:
	cbz	x1, Lb80bc
	ret
Lb80bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x19, [x0, #32]
	adrp	x8, #3604480
	ldr	x0, [x8, #3248]
	adrp	x8, #3584000
	ldr	x1, [x8, #2840]  // sel generalPasteboard
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #2848]  // sel setString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b8234   
sub_b8234:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	adrp	x8, #3227648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #40]
	mov	x0, x1
	bl	sub_219578
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x8, [x8, #2728]
	str	x8, [sp, #8]
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	str	x0, [sp, #16]
	cbz	w20, Lb82cc
	adrp	x0, #3325952  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3379200  // str "\u0422\u0435\u043f\u0435\u0440\u044c \u0431\u0435\u0439\u0434\u0436\u0438 \u043c\u043e\u0436\u043d\u043e \u043c\u0435\u043d\u044f\u0442\u044c \u0438 \u043e\u0442\u0441\u044e\u0434\u0430."
	add	x0, x0, #800
	bl	sub_38ac0
	mov	x22, x0
	mov	w28, #0
	mov	w27, #1
	adrp	x21, #3379200  // str "checkmark.circle"
	add	x21, x21, #864
	b	Lb8304
Lb82cc:
	adrp	x0, #3379200  // str "\u041a\u043e\u0434 \u043d\u0435 \u043f\u043e\u0434\u043e\u0448\u0451\u043b"
	add	x0, x0, #768
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3379200  // str "\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439 \u043a\u043e\u0434 \u0446\u0435\u043b\u0438\u043a\u043e\u043c: \u0442\u043e\u043b\u044c\u043a\u043e \u0446\u0438\u0444\u0440\u044b \u0438 \u0431\u0443\u043a\u0432\u044b a\u2013f."
	add	x0, x0, #832
	bl	sub_38ac0
	mov	x22, x0
	mov	w27, #0
	mov	w28, #1
	adrp	x21, #3338240  // str "exclamationmark.triangle"
	add	x21, x21, #960
Lb8304:
	mov	x0, x22
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #3334144  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
	adrp	x19, #3604480
	ldr	x0, [x19, #2592]
	adrp	x8, #3579904
	ldr	x25, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #32
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x21, [sp, #24]
	ldr	x0, [x19, #2592]
	add	x2, sp, #24
	mov	x1, x25
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3297280
	add	x8, x8, #3472
	str	x8, [sp]
	ldp	x0, x19, [sp, #8]
	mov	x2, x19
	mov	x3, x20
	mov	x4, x24
	mov	x5, x26
	mov	x6, x25
	mov	x7, #-1
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cbnz	w28, Lb8420
	cbnz	w27, Lb842c
Lb83d0:
	cbnz	w28, Lb8438
Lb83d4:
	cbz	w27, Lb83e0
Lb83d8:
	mov	x0, x20
	bl	imp_objc_release
Lb83e0:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #40]
	adrp	x9, #3227648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb8448
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	add	sp, sp, #144
	ret
Lb8420:
	mov	x0, x22
	bl	imp_objc_release
	cbz	w27, Lb83d0
Lb842c:
	mov	x0, x22
	bl	imp_objc_release
	cbz	w28, Lb83d4
Lb8438:
	mov	x0, x20
	bl	imp_objc_release
	cbnz	w27, Lb83d8
	b	Lb83e0
Lb8448:
	bl	imp___stack_chk_fail

// @function b844c   
sub_b844c:
	ret

// @function b87ec   
sub_b87ec:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	str	x0, [sp]
	adrp	x8, #3227648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3604480
	ldr	x0, [x8, #3936]
	adrp	x8, #3592192
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3584000
	ldr	x1, [x8, #608]  // sel lowercaseString
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x0, [x8, #2736]
	adrp	x8, #3588096
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3379200  // str ",;\n"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3579904
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lb89dc
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
Lb8900:
	mov	x23, #0
	adrp	x8, #3584000
	ldr	x25, [x8, #2472]  // sel whitespaceCharacterSet
	adrp	x8, #3579904
	ldr	x26, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	nop
	ldr	x27, [x8, #2944]
	nop
	ldr	x28, [x8, #3936]
Lb8924:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lb893c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lb893c:
	ldr	x8, [sp, #40]
	ldr	x20, [x8, x23, lsl #3]
	adrp	x8, #3604480
	ldr	x0, [x8, #2736]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	Lb89a8
	ldr	x0, [sp, #24]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
Lb89a8:
	mov	x0, x20
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x24
	b.lo	Lb8924
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lb8900
Lb89dc:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3604480
	ldr	x0, [x8, #2568]
	adrp	x8, #3579904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3920]  // sel array
	ldr	x21, [sp, #24]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3379200  // str "sponsor.phrases"
	add	x3, x3, #896
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp]
	add	x0, x8, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3588096
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3227648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb8abc
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Lb8abc:
	bl	imp___stack_chk_fail

// @function b8cb4   
sub_b8cb4:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	str	x0, [sp]
	adrp	x8, #3227648
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3604480
	ldr	x0, [x8, #3936]
	adrp	x8, #3592192
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3584000
	ldr	x1, [x8, #608]  // sel lowercaseString
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3604480
	ldr	x0, [x8, #2736]
	adrp	x8, #3588096
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3379200  // str ",;\n"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3579904
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lb8ea4
	mov	x24, x0
	ldr	x8, [sp, #48]
	ldr	x21, [x8]
Lb8dc8:
	mov	x23, #0
	adrp	x8, #3584000
	ldr	x25, [x8, #2472]  // sel whitespaceCharacterSet
	adrp	x8, #3579904
	ldr	x26, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	nop
	ldr	x27, [x8, #2944]
	nop
	ldr	x28, [x8, #3936]
Lb8dec:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	Lb8e04
	mov	x0, x22
	bl	imp_objc_enumerationMutation
Lb8e04:
	ldr	x8, [sp, #40]
	ldr	x20, [x8, x23, lsl #3]
	adrp	x8, #3604480
	ldr	x0, [x8, #2736]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	Lb8e70
	ldr	x0, [sp, #24]
	mov	x1, x28
	mov	x2, x20
	bl	imp_objc_msgSend
Lb8e70:
	mov	x0, x20
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x24
	b.lo	Lb8dec
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, Lb8dc8
Lb8ea4:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3604480
	ldr	x0, [x8, #2568]
	adrp	x8, #3579904
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3920]  // sel array
	ldr	x21, [sp, #24]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3379200  // str "sponsor.extra"
	add	x3, x3, #480
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp]
	add	x0, x8, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3588096
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3227648
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb8f84
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Lb8f84:
	bl	imp___stack_chk_fail

// @function b92f8   
sub_b92f8:
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	cmp	x1, #2
	b.ne	Lb9358
	mov	x0, #0
	bl	sub_16872c
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	b	imp_objc_release
Lb9358:
	mov	x22, x1
	add	x21, x19, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3223552
	ldr	x8, [x8, #768]
	cbz	x22, Lb93cc
	str	x8, [sp]
	adrp	x8, #1732608
	ldr	d0, [x8, #1600]
	str	d0, [sp, #8]
	adr	x8, #464
	nop
	adrp	x9, #3223552
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x19, x8, #32
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3588096
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	mov	x2, sp
	mov	x0, x20
	mov	w3, #0
	bl	imp_objc_msgSend
	b	Lb9410
Lb93cc:
	str	x8, [sp, #40]
	adrp	x8, #1732608
	ldr	d0, [x8, #1600]
	str	d0, [sp, #48]
	adr	x8, #116
	nop
	adrp	x9, #3293184
	add	x9, x9, #1488
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x19, x8, #32
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x1, sp, #40
	mov	x0, x20
	bl	sub_1d0784
Lb9410:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret
	b	Lb9438
Lb9438:
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b9450   
sub_b9450:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	adrp	x8, #1732608
	ldr	d0, [x8, #1672]
	mov	x0, x1
	bl	imp_UIImageJPEGRepresentation
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3600384
	ldr	x21, [x8, #2792]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #3375104  // str "cld-comments-bg.jpg"
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3588096
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3579904
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_msgSend
	cbz	w0, Lb9518
	mov	x0, x21
	bl	sub_16872c
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
Lb9518:
	add	x0, x20, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function b9558   
sub_b9558:
	sub	sp, sp, #192
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #3223552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	add	x21, x0, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3358720  // str "\u0424\u043e\u043d \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u0432"
	add	x0, x0, #1344
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3375104  // str "jpg"
	add	x8, x8, #32
	adrp	x9, #3375104  // str "jpeg"
	add	x9, x9, #64
	adrp	x10, #3371008  // str "png"
	add	x10, x10, #4032
	stp	x8, x9, [sp, #48]
	adrp	x8, #3375104  // str "heic"
	add	x8, x8, #0
	adrp	x9, #3375104  // str "gif"
	add	x9, x9, #1312
	stp	x10, x8, [sp, #64]
	adrp	x8, #3371008  // str "webp"
	add	x8, x8, #4064
	adrp	x10, #3375104  // str "mp4"
	add	x10, x10, #1344
	stp	x9, x8, [sp, #80]
	adrp	x8, #3375104  // str "mov"
	add	x8, x8, #1376
	adrp	x9, #3375104  // str "m4v"
	add	x9, x9, #1408
	stp	x10, x8, [sp, #96]
	str	x9, [sp, #112]
	adrp	x8, #3600384
	ldr	x0, [x8, #2592]
	adrp	x8, #3575808
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #9
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3223552
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1732608
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #172
	nop
	adrp	x9, #3293184
	add	x9, x9, #2992
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #32
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_copyWeak
	add	x3, sp, #8
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	mov	x4, #0
	bl	sub_6403c
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-56]
	adrp	x9, #3223552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb96d4
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	add	sp, sp, #192
	ret
Lb96d4:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function b96f0   
sub_b96f0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	cbz	x1, Lb9714
	mov	x0, x1
	bl	sub_16872c
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
Lb9714:
	add	x0, x19, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function b9b28   
sub_b9b28:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	str	x0, [sp, #16]
	adrp	x8, #3223552
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3600384
	ldr	x0, [x8, #3936]
	adrp	x8, #3588096
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3600384
	ldr	x0, [x8, #2736]
	adrp	x8, #3584000
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3375104  // str " ,;\n\t@"
	add	x2, x2, #1536
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3579904
	ldr	x1, [x8, #608]  // sel lowercaseString
	str	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	str	x20, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3575808
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lb9cb4
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x22, #3575808
Lb9c38:
	mov	x20, #0
	adrp	x8, #3575808
	ldr	x26, [x8, #2944]  // sel length
	ldr	x27, [x22, #3936]
Lb9c48:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lb9c60
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lb9c60:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, Lb9c88
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
Lb9c88:
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	Lb9c48
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Lb9c38
Lb9cb4:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3600384
	ldr	x0, [x8, #2568]
	adrp	x8, #3575808
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #3920]  // sel array
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x19, [sp, #16]
	ldr	x3, [x19, #32]
	adrp	x8, #3575808
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3584000
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3223552
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lb9d94
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Lb9d94:
	bl	imp___stack_chk_fail

// @function ba03c   
sub_ba03c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3219456
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1728512
	ldr	d0, [x8, #1600]
	adr	x8, #100
	nop
	adrp	x9, #3223552
	add	x9, x9, #288
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x19, x8, #32
	add	x1, x0, #32
	mov	x0, x19
	bl	imp_objc_copyWeak
	add	x0, sp, #8
	bl	sub_1643e8
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ba0c4   
sub_ba0c4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cmp	x0, #4
	b.lo	Lba180
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #3219456
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1728512
	ldr	d0, [x8, #1600]
	adr	x8, #120
	nop
	adrp	x9, #3223552
	add	x9, x9, #1152
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #40
	add	x1, x20, #32
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x1, #3219456
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
Lba180:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function ba19c   
sub_ba19c:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x23, x0
	adrp	x8, #3596288
	ldr	x20, [x8, #2728]
	add	x24, x0, #40
	mov	x0, x24
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x0, #3371008  // str "\u041a\u043e\u0434\u043e\u0432\u043e\u0435 \u0441\u043b\u043e\u0432\u043e \u0434\u043b\u044f \u0441\u0431\u0440\u043e\u0441\u0430"
	add	x0, x0, #1568
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3371008  // str "\u0437\u0430\u043f\u043e\u043c\u043d\u0438 \u0435\u0433\u043e"
	add	x0, x0, #1600
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3219456
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1728512
	ldr	d0, [x8, #1600]
	adr	x8, #180
	nop
	str	d0, [sp, #8]
	adrp	x9, #3223552
	add	x9, x9, #608
	stp	x8, x9, [sp, #16]
	ldr	x0, [x23, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	x8, sp
	add	x23, x8, #40
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_copyWeak
	adrp	x8, #3571712
	ldr	x1, [x8, #3696]  // sel showTextFieldFrom:title:placeholder:text:onDone:
	mov	x6, sp
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	x4, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ba2c8   
sub_ba2c8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	bl	sub_15c2f0
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function ba308   
sub_ba308:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x20, x0
	adrp	x8, #3219456
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1728512
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #120
	nop
	adrp	x9, #3289088
	add	x9, x9, #3504
	stp	x8, x9, [sp, #24]
	str	x1, [sp, #56]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	add	x8, sp, #8
	add	x19, x8, #40
	add	x1, x20, #40
	mov	x0, x19
	bl	imp_objc_copyWeak
	add	x0, sp, #8
	bl	sub_1643d0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp__Unwind_Resume
	brk	#0x1

// @function ba3ac   
sub_ba3ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x8, [x0, #48]
	cbz	x8, Lba3f8
	mov	x0, #0
	mov	x1, #0
	bl	sub_15c2f0
	add	x0, x19, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
Lba3f8:
	ldr	x0, [x19, #32]
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x1

// @function ba718   
sub_ba718:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	str	x0, [sp, #16]
	adrp	x8, #3219456
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3596288
	ldr	x0, [x8, #3936]
	adrp	x8, #3584000
	ldr	x1, [x8, #2176]  // sel orderedSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3596288
	ldr	x0, [x8, #2736]
	adrp	x8, #3579904
	ldr	x1, [x8, #176]  // sel characterSetWithCharactersInString:
	adrp	x2, #3371008  // str " ,;\n\t#"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #3575808
	ldr	x1, [x8, #608]  // sel lowercaseString
	str	x19, [sp, #24]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	str	x20, [sp, #8]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3571712
	ldr	x24, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lba8a4
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
	adrp	x22, #3571712
Lba828:
	mov	x19, #0
	adrp	x8, #3571712
	ldr	x26, [x8, #2944]  // sel length
	ldr	x27, [x22, #3936]
Lba838:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	Lba850
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lba850:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x19, lsl #3]
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	x0, Lba878
	mov	x0, x21
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
Lba878:
	add	x19, x19, #1
	cmp	x19, x25
	b.lo	Lba838
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, Lba828
Lba8a4:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x19, #3596288
	ldr	x0, [x19, #2568]
	adrp	x8, #3571712
	ldr	x23, [x8, #2720]  // sel shared
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #3920]  // sel array
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #3313664  // str "feed.hashtags"
	add	x3, x3, #2592
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3571712
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, Lba964
	ldr	x0, [x19, #2568]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3313664  // str "feature.hashtagFilter"
	add	x3, x3, #2560
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
Lba964:
	ldr	x8, [sp, #16]
	add	x0, x8, #32
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3219456
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lba9d8
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
Lba9d8:
	bl	imp___stack_chk_fail

// @function bad50   
sub_bad50:
	ret

// @function bb950   
sub_bb950:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #2288]  // sel askFontRestart
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function bbab8   
sub_bbab8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3592192
	ldr	x0, [x8, #2568]
	adrp	x8, #3567616
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3567616
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #3309568  // str "feature.globalFont"
	add	x3, x3, #3040
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	add	x19, x20, #32
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3579904
	ldr	x1, [x8, #2288]  // sel askFontRestart
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function bbcc0   
sub_bbcc0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	w0, #0
	bl	imp_exit

// @function bbcd0   
sub_bbcd0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	w0, #0
	bl	imp_exit

// @function bbd94   
sub_bbd94:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3567616
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, Lbbe60
	adrp	x8, #3567616
	ldr	x1, [x8, #3816]  // sel presentedViewController
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, Lbbe3c
	ldr	w21, [x20, #40]
	bl	imp_objc_release
	cmp	w21, #11
	b.gt	Lbbe40
	ldr	w8, [x20, #40]
	add	w2, w8, #1
	adrp	x8, #3575808
	ldr	x1, [x8, #4088]  // sel askFontRestartWhenFree:
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Lbbe60
Lbbe3c:
	bl	imp_objc_release
Lbbe40:
	adrp	x8, #3575808
	ldr	x1, [x8, #3032]  // sel rebuild
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3579904
	ldr	x1, [x8, #2288]  // sel askFontRestart
	mov	x0, x19
	bl	imp_objc_msgSend
Lbbe60:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function bc690   
sub_bc690:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #2304]  // sel emojiIDs
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3563520
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, Lbc75c
	mov	x0, x19
	bl	sub_20e720
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lbc81c
	mov	x0, x21
	bl	sub_20ecc8
	cbz	w0, Lbc7e0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #2320]  // sel useEmoji:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x20
	b	Lbc8cc
Lbc75c:
	adrp	x8, #3588096
	ldr	x0, [x8, #2568]
	adrp	x8, #3563520
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x2, #3305472  // str ""
	add	x2, x2, #2368
	adrp	x3, #3305472  // str "emoji.font"
	add	x3, x3, #2336
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #3032]  // sel rebuild
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #2288]  // sel askFontRestart
	bl	imp_objc_msgSend
	mov	x0, x20
	b	Lbc8d4
Lbc7e0:
	adrp	x8, #3588096
	ldr	x0, [x8, #2776]
	adrp	x8, #3563520
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3567616
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x21
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lbc81c:
	adrp	x8, #3563520
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3330048  // str "custom"
	add	x2, x2, #3968
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	cbz	w23, Lbc8b4
	adrp	x8, #3211264
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1720320
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #176
	nop
	adrp	x9, #3211264
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x23, x8, #32
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_copyWeak
	adrp	x8, #3575808
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #8
	mov	x0, x22
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	b	Lbc8d0
Lbc8b4:
	adrp	x8, #3575808
	ldr	x1, [x8, #2328]  // sel downloadEmoji:
	mov	x0, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x22
Lbc8cc:
	bl	imp_objc_release
Lbc8d0:
	mov	x0, x21
Lbc8d4:
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	ret
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function bc910   
sub_bc910:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #3211264
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	add	x20, x0, #32
	mov	x0, x20
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Lbca58
	adrp	x0, #3362816  // str "\u0421\u0432\u043e\u0439 \u0448\u0440\u0438\u0444\u0442 \u044d\u043c\u043e\u0434\u0437\u0438"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3362816  // str "ttf"
	add	x8, x8, #1984
	adrp	x9, #3362816  // str "otf"
	add	x9, x9, #2848
	adrp	x10, #3362816  // str "ttc"
	add	x10, x10, #2880
	stp	x8, x9, [sp, #80]
	str	x10, [sp, #96]
	adrp	x8, #3588096
	ldr	x0, [x8, #2592]
	adrp	x8, #3563520
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #80
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x24, #3211264
	ldr	x24, [x24, #768]
	str	x24, [sp, #40]
	adrp	x8, #1720320
	ldr	d8, [x8, #1600]
	str	d8, [sp, #48]
	adr	x8, #240
	nop
	adrp	x9, #3280896
	add	x9, x9, #2992
	stp	x8, x9, [sp, #56]
	add	x8, sp, #40
	add	x22, x8, #32
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_copyWeak
	str	x24, [sp]
	str	d8, [sp, #8]
	adr	x8, #284
	nop
	adrp	x9, #3211264
	add	x9, x9, #2176
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x24, x8, #32
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_copyWeak
	add	x3, sp, #40
	mov	x4, sp
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	sub_6403c
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
Lbca58:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #3211264
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lbca94
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	d9, d8, [sp, #112]
	add	sp, sp, #192
	ret
Lbca94:
	bl	imp___stack_chk_fail
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_destroyWeak
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function bcab8   
sub_bcab8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x19, x0, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #2264]  // sel installEmojiFrom:name:downloaded:
	adrp	x3, #3330048  // str "custom"
	add	x3, x3, #3968
	mov	x2, x20
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function bcb14   
sub_bcb14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Lbcb5c
	adrp	x8, #3592192
	ldrsw	x8, [x8, #2580]
	strb	wzr, [x19, x8]
	adrp	x8, #3592192
	ldrsw	x8, [x8, #2576]
	mov	w9, #1
	strb	w9, [x19, x8]
	adrp	x8, #3575808
	ldr	x1, [x8, #2240]  // sel presentFontPicker
	mov	x0, x19
	bl	imp_objc_msgSend
Lbcb5c:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function bced4   
sub_bced4:
	sub	sp, sp, #192
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	mov	x24, x3
	mov	x20, x2
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #3588096
	ldr	x0, [x8, #2808]
	adrp	x8, #3563520
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lbd064
	adrp	x8, #3563520
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x22, #0
	cbz	x19, Lbd06c
	cbnz	x24, Lbd06c
	cmp	x23, #200
	b.ne	Lbd06c
	adrp	x8, #3588096
	ldr	x22, [x8, #2792]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	adrp	x2, #3362816  // str "emoji-dl.ttf"
	add	x2, x2, #2976
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3575808
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #3588096
	ldr	x0, [x25, #2776]
	adrp	x8, #3563520
	ldr	x23, [x8, #3864]  // sel defaultManager
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3567616
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2776]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #2360]  // sel moveItemAtURL:toURL:error:
	mov	x2, x19
	mov	x3, x22
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, Lbd05c
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, #0
Lbd05c:
	mov	w23, #200
	b	Lbd06c
Lbd064:
	mov	x23, #0
	mov	x22, #0
Lbd06c:
	adrp	x8, #3584000
	ldr	x24, [x8, #2560]
	ldr	x0, [x21, #32]
	adrp	x8, #3571712
	ldr	x1, [x8, #2352]  // sel host
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3301376  // str ""
	add	x8, x8, #2368
	adrp	x9, #3358720  // str " (next source)"
	add	x9, x9, #3040
	cmp	x22, #0
	csel	x8, x9, x8, eq
	adrp	x9, #3559424
	ldr	x1, [x9, #2712]  // sel log:
	stp	x23, x8, [sp, #8]
	str	x0, [sp]
	adrp	x2, #3358720  // str "emoji font: %@ \u2192 HTTP %ld%@"
	add	x2, x2, #3008
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #3207168
	ldr	x8, [x8, #768]
	str	x8, [sp, #32]
	adrp	x8, #1716224
	ldr	d0, [x8, #1600]
	adr	x8, #212
	nop
	adrp	x9, #3276800
	add	x9, x9, #3744
	str	d0, [sp, #40]
	stp	x8, x9, [sp, #48]
	add	x8, sp, #32
	add	x23, x8, #64
	add	x1, x21, #64
	mov	x0, x23
	bl	imp_objc_copyWeak
	str	x22, [sp, #64]
	ldr	x0, [x21, #40]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	ldr	x0, [x21, #48]
	bl	imp_objc_retain
	str	x0, [sp, #80]
	ldr	x8, [x21, #72]
	str	x8, [sp, #104]
	ldr	x0, [x21, #56]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #3207168
	ldr	x0, [x0, #808]
	add	x1, sp, #32
	bl	imp_dispatch_async
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	add	sp, sp, #192
	ret

// @function bd1b8   
sub_bd1b8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	add	x0, x0, #64
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x8, [x20, #32]
	cbz	x8, Lbd25c
	ldr	x21, [x20, #56]
	adrp	x0, #3346432  // str "\u0428\u0440\u0438\u0444\u0442 \u044d\u043c\u043e\u0434\u0437\u0438"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3358720  // str "\u0441\u043a\u0430\u0447\u0430\u043d"
	add	x0, x0, #3072
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x2, x3, [x20, #32]
	adrp	x8, #3571712
	ldr	x1, [x8, #2264]  // sel installEmojiFrom:name:downloaded:
	mov	x0, x19
	mov	w4, #1
	bl	imp_objc_msgSend
	b	Lbd27c
Lbd25c:
	ldp	x2, x3, [x20, #40]
	ldr	x8, [x20, #72]
	add	x4, x8, #1
	ldr	x5, [x20, #56]
	adrp	x8, #3571712
	ldr	x1, [x8, #2344]  // sel downloadEmoji:urls:index:hud:
	mov	x0, x19
	bl	imp_objc_msgSend
Lbd27c:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function bd294   
sub_bd294:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	add	x1, x19, #64
	add	x0, x20, #64
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function bd2dc   
sub_bd2dc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #64
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function bd8a4   
sub_bd8a4:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x19, x0
	ldrb	w8, [x0, #88]
	cbz	w8, Lbd8ec
	ldr	x0, [x19, #32]
	bl	sub_215de8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, Lbd8f0
	mov	x20, x22
	mov	x0, x22
	b	Lbd8f8
Lbd8ec:
	mov	x22, #0
Lbd8f0:
	mov	x20, #0
	ldr	x0, [x19, #32]
Lbd8f8:
	bl	sub_217b08
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lbd924
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	b	Lbd928
Lbd924:
	cbz	x20, Lbd95c
Lbd928:
	mov	x22, x19
	ldr	x2, [x22, #40]!
	adrp	x8, #3563520
	ldr	x1, [x8, #1992]  // sel writeToURL:atomically:
	mov	x0, x20
	mov	w3, #1
	bl	imp_objc_msgSend
	tbz	w0, #0, Lbd97c
Lbd948:
	ldr	x0, [x22]
	bl	sub_20ecc8
	mov	x23, x0
	mov	w24, #1
	b	Lbd984
Lbd95c:
	mov	x22, x19
	ldr	x3, [x22, #40]!
	ldp	x0, x2, [x22, #8]
	adrp	x8, #3571712
	ldr	x1, [x8, #2272]  // sel copyItemAtURL:toURL:error:
	mov	x4, #0
	bl	imp_objc_msgSend
	cbnz	w0, Lbd948
Lbd97c:
	mov	w24, #0
	mov	w23, #0
Lbd984:
	adrp	x8, #3207168
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1716224
	ldr	d0, [x8, #1600]
	adr	x8, #204
	nop
	adrp	x9, #3276800
	add	x9, x9, #3872
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	mov	x8, sp
	add	x22, x8, #64
	add	x1, x19, #80
	mov	x0, x22
	bl	imp_objc_copyWeak
	ldrb	w8, [x19, #88]
	strb	w8, [sp, #72]
	strb	w23, [sp, #73]
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	strb	w24, [sp, #74]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #72]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #3207168
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret

// @function bda64   
sub_bda64:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x0
	adrp	x8, #3207168
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	add	x0, x0, #64
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldrb	w8, [x20, #72]
	cbz	w8, Lbdb3c
	ldrb	w8, [x20, #73]
	ldr	x21, [x20, #32]
	cbz	w8, Lbdb08
	adrp	x0, #3346432  // str "\u0428\u0440\u0438\u0444\u0442 \u044d\u043c\u043e\u0434\u0437\u0438"
	add	x0, x0, #1376
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3358720  // str "\u0433\u043e\u0442\u043e\u0432"
	add	x0, x0, #3200
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	b	Lbdb34
Lbdb08:
	adrp	x0, #3358720  // str "\u0428\u0440\u0438\u0444\u0442 \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
Lbdb34:
	mov	x0, x22
	bl	imp_objc_release
Lbdb3c:
	cbz	x19, Lbdc84
	ldrb	w8, [x20, #74]
	cbz	w8, Lbdc84
	ldrb	w8, [x20, #73]
	cbz	w8, Lbdb68
	ldr	x2, [x20, #56]
	adrp	x8, #3571712
	ldr	x1, [x8, #2320]  // sel useEmoji:
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Lbdc84
Lbdb68:
	ldp	x0, x2, [x20, #40]
	adrp	x8, #3563520
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #3584000
	ldr	x21, [x8, #2728]
	adrp	x0, #3358720  // str "\u0428\u0440\u0438\u0444\u0442 \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442"
	add	x0, x0, #3232
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3358720  // str "\u0412 \u044d\u0442\u043e\u043c \u0444\u0430\u0439\u043b\u0435 iOS \u043d\u0435 \u043d\u0430\u0448\u043b\u0430 \u044d\u043c\u043e\u0434\u0437\u0438, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0443\u043c\u0435\u0435\u0442 \u0440\u0438\u0441\u043e\u0432\u0430\u0442\u044c. \u041d\u0443\u0436\u0435\u043d \u0446\u0432\u0435\u0442\u043d\u043e\u0439 \u0448\u0440\u0438\u0444\u0442 \u0444\u043e\u0440\u043c\u0430\u0442\u0430 sbix \u0438\u043b\u0438 COLR."
	add	x0, x0, #3264
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x0, #3313664  // str "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]
	adrp	x26, #3584000
	ldr	x0, [x26, #2592]
	adrp	x8, #3559424
	ldr	x24, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #16
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3317760  // str "exclamationmark.triangle"
	add	x8, x8, #960
	str	x8, [sp, #8]
	ldr	x0, [x26, #2592]
	add	x2, sp, #8
	mov	x1, x24
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #2776]  // sel showActionsFrom:title:subtitle:actions:symbols:destructive:onPick:
	adrp	x8, #3276800
	add	x8, x8, #3840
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
Lbdc84:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3207168
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lbdcc0
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
Lbdcc0:
	bl	imp___stack_chk_fail

// @function bdcc4   
sub_bdcc4:
	ret

// @function bdcc8   
sub_bdcc8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x0, [x19, #56]
	bl	imp_objc_retain
	ldr	x0, [x19, #64]
	bl	imp_objc_retain
	ldr	x0, [x19, #72]
	bl	imp_objc_retain
	add	x1, x19, #80
	add	x0, x20, #80
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function bdd20   
sub_bdd20:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #80
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #72]
	bl	imp_objc_release
	ldr	x0, [x19, #64]
	bl	imp_objc_release
	ldr	x0, [x19, #56]
	bl	imp_objc_release
	ldr	x0, [x19, #48]
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function bdea4   
sub_bdea4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	add	x21, x0, #32
	mov	x0, x21
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3207168
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1716224
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #124
	nop
	adrp	x9, #3207168
	add	x9, x9, #2176
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x20, x8, #32
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_copyWeak
	adrp	x8, #3571712
	ldr	x1, [x8, #1432]  // sel whenNoSheet:tries:
	add	x2, sp, #8
	mov	x0, x19
	mov	w3, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp__Unwind_Resume
	brk	#0x1

// @function bdf5c   
sub_bdf5c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3571712
	ldr	x1, [x8, #2376]  // sel showFontRestartSheet
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function be1f0   
sub_be1f0:
	cbz	x1, Lbe1f8
	ret
Lbe1f8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #3888]  // sel relaunchApp
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function be5f8   
sub_be5f8:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3559424
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #1716224
	ldr	d0, [x8, #792]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #3555328
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function be668   
sub_be668:
	ldr	x0, [x0, #32]
	adrp	x8, #3559424
	ldr	x1, [x8, #272]  // sel dismissViewControllerAnimated:completion:
	mov	w2, #0
	mov	x3, #0
	b	imp_objc_msgSend

// @function bea30   
sub_bea30:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3559424
	ldr	x1, [x8, #736]  // sel drawInRect:
	ldp	d0, d1, [x19, #48]
	ldp	d2, d3, [x19, #64]
	bl	imp_objc_msgSend
	ldr	x0, [x19, #40]
	adrp	x8, #3559424
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	ldp	d0, d1, [x19, #48]
	ldp	d2, d3, [x19, #64]
	mov	w0, #14
	bl	imp_UIRectFillUsingBlendMode
	ldr	x0, [x19, #32]
	adrp	x8, #3567616
	ldr	x1, [x8, #2424]  // sel drawInRect:blendMode:alpha:
	ldp	d0, d1, [x19, #48]
	ldp	d2, d3, [x19, #64]
	fmov	d4, #1.00000000
	mov	w2, #22
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function beaa0   
sub_beaa0:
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
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	ldrb	w8, [x20, #40]
	cbz	w8, Lbecdc
	str	x20, [sp]
	adrp	x8, #3563520
	ldr	x21, [x8, #920]  // sel bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:
	adrp	x8, #3559424
	ldr	x22, [x8, #2288]  // sel setLineWidth:
	nop
	ldr	x23, [x8, #2224]
	nop
	ldr	x24, [x8, #2296]
	fmov	d9, xzr
	mov	w27, #48
	adrp	x26, #3579904
	adrp	x8, #1712128
	ldr	d11, [x8, #2032]
	nop
	adrp	x9, #1716224
	ldr	d8, [x8, #1704]
	nop
	ldr	d0, [x9, #760]
	str	d0, [sp, #8]
	mov	x28, #4631952216750555136
	ldr	d10, [x8, #1928]
	fmov	d12, #1.00000000
	adrp	x20, #1716224
	add	x20, x20, #894
Lbeb4c:
	ldr	x0, [x26, #3200]
	fmul	d0, d9, d11
	fmov	d1, #24.00000000
	fdiv	d0, d0, d1
	fadd	d3, d0, d8
	ldr	d0, [sp, #8]
	fadd	d0, d9, d0
	fmul	d0, d0, d11
	fdiv	d0, d0, d1
	fadd	d4, d0, d8
	mov	x1, x21
	fmov	d0, #20.00000000
	mov	v1.16b, v0.16b
	mov	v2.16b, v10.16b
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x22
	fmov	d0, #7.00000000
	bl	imp_objc_msgSend
	fmov	d0, x28
	fdiv	d0, d9, d0
	fmov	d1, #6.00000000
	fmul	d13, d0, d1
	mov	v0.16b, v13.16b
	fmov	d1, #2.00000000
	bl	imp_fmod
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
	fabs	d0, d0
	fsub	d0, d12, d0
	fcvtzs	w8, d13
	cmp	w8, #4
	b.hi	Lbec04
	adr	x9, #28
	ldrb	w10, [x20, x8]
	add	x9, x9, x10, lsl #2
	fmov	d13, xzr
	mov	v14.16b, v0.16b
	mov	v15.16b, v12.16b
	br	x9
	fmov	d13, xzr
	mov	v14.16b, v12.16b
	b	Lbec3c
Lbec04:
	fmov	d14, xzr
	mov	v13.16b, v0.16b
	mov	v15.16b, v12.16b
	b	Lbec40
	fmov	d15, xzr
	mov	v13.16b, v0.16b
	mov	v14.16b, v12.16b
	b	Lbec40
	fmov	d15, xzr
	mov	v13.16b, v12.16b
	mov	v14.16b, v0.16b
	b	Lbec40
	fmov	d14, xzr
	mov	v13.16b, v12.16b
Lbec3c:
	mov	v15.16b, v0.16b
Lbec40:
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v0.16b, v15.16b
	mov	v1.16b, v14.16b
	mov	v2.16b, v13.16b
	mov	v3.16b, v12.16b
	bl	imp_CGContextSetRGBStrokeColor
	mov	x0, x25
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	fadd	d9, d9, d12
	subs	w27, w27, #1
	b.ne	Lbeb4c
	ldr	x8, [sp]
	ldr	x0, [x8, #32]
	cbz	x0, Lbed04
	adrp	x8, #3559424
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	ldr	x0, [x26, #3200]
	adrp	x8, #3559424
	ldr	x1, [x8, #3680]  // sel bezierPathWithOvalInRect:
	fmov	d0, #10.50000000
	fmov	d2, #19.00000000
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3559424
	ldr	x1, [x8, #2264]  // sel fill
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	b	Lbed04
Lbecdc:
	ldr	x0, [x20, #32]
	adrp	x8, #3559424
	ldr	x1, [x8, #2256]  // sel setFill
	bl	imp_objc_msgSend
	mov	x8, #4630826316843712512
	fmov	d2, x8
	fmov	d0, xzr
	fmov	d1, xzr
	mov	v3.16b, v2.16b
	bl	imp_UIRectFill
Lbed04:
	mov	x0, x19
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

// @function bed38   
sub_bed38:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3203072
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #3203072
	ldr	x8, [x8, #208]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	ldr	x8, [x0, #32]
	str	x8, [sp, #24]
	adrp	x8, #3203072
	ldr	x8, [x8, #216]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	adrp	x8, #3579904
	ldr	x0, [x8, #2696]
	adrp	x8, #3555328
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #32]
	adrp	x8, #3579904
	ldr	x0, [x8, #2584]
	adrp	x8, #3555328
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3559424
	ldr	x1, [x8, #3688]  // sel sizeWithAttributes:
	adrp	x19, #3325952  // str "Aa"
	add	x19, x19, #1536
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x8, #4633078116657397760
	fmov	d2, x8
	fsub	d0, d2, d0
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	mov	x8, #4630826316843712512
	fmov	d3, x8
	fsub	d1, d3, d1
	fmul	d1, d1, d2
	adrp	x8, #3559424
	ldr	x1, [x8, #3696]  // sel drawAtPoint:withAttributes:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #3203072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lbee5c
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret
Lbee5c:
	bl	imp___stack_chk_fail

// @function bee60   
sub_bee60:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x8, x1
	mov	x21, x0
	adrp	x9, #3203072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	str	x9, [sp, #24]
	adrp	x9, #3559424
	ldr	x1, [x9, #2224]  // sel CGContext
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x19, x0
	fmov	d0, #1.00000000
	fmov	d2, #24.00000000
	mov	v1.16b, v0.16b
	mov	v3.16b, v2.16b
	bl	imp_CGContextAddEllipseInRect
	mov	x0, x19
	bl	imp_CGContextClip
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x20, x0
	adrp	x25, #3579904
	ldr	x0, [x25, #2640]
	ldr	w2, [x21, #32]
	adrp	x8, #3559424
	ldr	x22, [x8, #2680]  // sel colorFromHex:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x23, x0
	adrp	x8, #3555328
	ldr	x24, [x8, #3136]  // sel CGColor
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [x25, #2640]
	ldr	w2, [x21, #36]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	str	x0, [sp, #16]
	adrp	x8, #3579904
	ldr	x0, [x8, #2592]
	adrp	x8, #3555328
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x22
	mov	x2, #0
	bl	imp_CGGradientCreateWithColors
	mov	x21, x0
	fmov	d2, #26.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x19
	mov	x1, x21
	mov	v3.16b, v2.16b
	mov	w2, #0
	bl	imp_CGContextDrawLinearGradient
	mov	x0, x21
	bl	imp_CGGradientRelease
	mov	x0, x20
	bl	imp_CGColorSpaceRelease
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3203072
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lbeff0
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret
Lbeff0:
	bl	imp___stack_chk_fail

// @function beff4   
sub_beff4:
	ldr	w0, [x0, #32]
	b	imp_close

// @function beffc   
sub_beffc:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #2304
	mov	x19, x0
	adrp	x8, #3198976
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_CFAbsoluteTimeGetCurrent
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fadd	d8, d0, d1
	bl	imp_CFAbsoluteTimeGetCurrent
	fcmp	d0, d8
	b.pl	Lbf210
	mov	w24, #0
	adrp	x8, #3551232
	ldr	x20, [x8, #2944]  // sel length
	adrp	x8, #3555328
	ldr	x8, [x8, #352]  // sel stringWithFormat:
	str	x8, [sp, #24]
	adrp	x8, #3563520
	ldr	x22, [x8, #2440]  // sel dataUsingEncoding:
	nop
	ldr	x23, [x8, #2448]
	adrp	x8, #1712128
	nop
	add	x21, sp, #112
	ldr	q0, [x8, #864]
	str	q0, [sp, #32]
Lbf08c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	w25, [x19, #64]
	add	x1, sp, #112
	mov	x0, x25
	mov	w2, #0
	bl	imp___darwin_check_fd_set_overflow
	cbz	w0, Lbf0d8
	sxtw	x8, w25
	mov	w9, #1
	lsl	w9, w9, w8
	lsr	x8, x8, #3
	and	x8, x8, #0x1ffffffffffffffc
	ldr	w10, [x21, x8]
	orr	w9, w10, w9
	str	w9, [x21, x8]
Lbf0d8:
	ldr	q0, [sp, #32]
	str	q0, [sp, #96]
	ldr	w8, [x19, #64]
	add	w0, w8, #1
	add	x1, sp, #112
	add	x4, sp, #96
	mov	x2, #0
	mov	x3, #0
	bl	imp_select
	cmp	w0, #1
	b.lt	Lbf1fc
	ldr	w0, [x19, #64]
	mov	x1, #0
	mov	x2, #0
	bl	imp_accept
	tbnz	w0, #31, Lbf210
	mov	x25, x0
	add	x1, sp, #240
	mov	w2, #2048
	mov	w3, #0
	bl	imp_recv
	adrp	x8, #3575808
	ldr	x26, [x8, #2632]
	ldp	x27, x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	stp	x27, x0, [sp]
	mov	x0, x26
	ldr	x1, [sp, #24]
	adrp	x2, #3350528  // str "HTTP/1.1 200 OK\r\nContent-Type: %@\r\nContent-Length: %lu\r\nContent-Disposition: attachment; filename=\"skytok-icon.mobileconfig\"\r\nConnection: close\r\n\r\n"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x22
	mov	w2, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x27, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	mov	w3, #0
	bl	imp_send
	ldr	x0, [x19, #40]
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x0, [x19, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x28
	mov	w3, #0
	bl	imp_send
	mov	x0, x25
	bl	imp_close
	add	w24, w24, #1
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
Lbf1fc:
	bl	imp_CFAbsoluteTimeGetCurrent
	cmp	w24, #2
	b.gt	Lbf210
	fcmp	d0, d8
	b.mi	Lbf08c
Lbf210:
	ldr	w0, [x19, #64]
	bl	imp_close
	adrp	x8, #3198976
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	adrp	x8, #1708032
	ldr	d0, [x8, #1600]
	adr	x8, #128
	nop
	str	d0, [sp, #56]
	adrp	x9, #3198976
	add	x9, x9, #3440
	stp	x8, x9, [sp, #64]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	ldr	x8, [x19, #56]
	stp	x0, x8, [sp, #80]
	adrp	x0, #3198976
	ldr	x0, [x0, #808]
	add	x1, sp, #48
	bl	imp_dispatch_async
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3198976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lbf2a8
	add	sp, sp, #2304
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
Lbf2a8:
	bl	imp___stack_chk_fail

// @function bf2ac   
sub_bf2ac:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	ldr	x8, [x19, #40]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #24]
	adrp	x8, #3563520
	ldr	x1, [x8, #2456]  // sel endBackgroundTask:
	bl	imp_objc_msgSend
	adrp	x8, #3198976
	ldr	x8, [x8, #424]
	ldr	x8, [x8]
	ldr	x9, [x19, #40]
	ldr	x9, [x9, #8]
	str	x8, [x9, #24]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function bf2fc   
sub_bf2fc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	ldr	x0, [x1, #32]
	bl	imp_objc_retain
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	add	x0, x20, #56
	ldr	x1, [x19, #56]
	mov	w2, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_assign

// @function bf340   
sub_bf340:
	stp	d11, d10, [sp, #-128]!
	stp	d9, d8, [sp, #16]
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	sub	sp, sp, #544
	mov	x20, x3
	mov	x21, x2
	mov	x19, x1
	adrp	x8, #3198976
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cmp	w19, #70
	b.gt	Lbfd3c
	ldr	x8, [x20]
	cmp	x8, #1900
	b.hi	Lbfd3c
	adrp	x8, #3551232
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #3563520
	ldr	x1, [x8, #2488]  // sel convertRect:toLayer:
	mov	x0, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	adrp	x8, #3563520
	ldr	x22, [x8, #2496]  // sel delegate
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3575808
	ldr	x0, [x8, #2744]
	adrp	x8, #3551232
	ldr	x24, [x8, #2928]  // sel class
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	str	x1, [sp, #136]
	bl	imp_objc_msgSend
	str	x24, [sp, #120]
	tbz	w0, #0, Lbf474
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	b	Lbf490
Lbf474:
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lbf490:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3575808
	ldr	x24, [x8, #2880]
	adrp	x8, #3555328
	ldr	x23, [x8, #192]  // sel name
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3551232
	ldr	x1, [x8, #2944]  // sel length
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	adrp	x8, #3575808
	str	x23, [sp, #96]
	cbz	x0, Lbf57c
	ldr	x22, [x8, #2632]
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3555328
	ldr	x26, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #3354624  // str " [%@]"
	add	x2, x2, #128
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	d11, [sp, #56]
	str	d10, [sp, #48]
	str	d9, [sp, #40]
	str	d8, [sp, #32]
	adrp	x8, #2613248
	add	x8, x8, #2508
	adrp	x2, #3354624  // str "%*sL %@%@ (%.0f,%.0f %.0fx%.0f)"
	add	x2, x2, #96
	stp	x25, x0, [sp, #16]
	stp	x19, x8, [sp]
	mov	x0, x24
	str	x26, [sp, #88]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	Lbf5c4
Lbf57c:
	adrp	x8, #3555328
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	d10, d11, [sp, #48]
	adrp	x8, #3293184  // str ""
	add	x8, x8, #2368
	stp	d8, d9, [sp, #32]
	adrp	x9, #2613248
	add	x9, x9, #2508
	adrp	x2, #3354624  // str "%*sL %@%@ (%.0f,%.0f %.0fx%.0f)"
	add	x2, x2, #96
	stp	x25, x8, [sp, #16]
	stp	x19, x9, [sp]
	mov	x0, x24
	str	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lbf5c4:
	mov	x0, x28
	bl	imp_objc_release
	adrp	x8, #3555328
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x23, #3555328
	ldr	x24, [sp, #120]
	cbz	w0, Lbf5fc
	ldr	x1, [x23, #1424]
	adrp	x2, #3346432  // str " HIDDEN"
	add	x2, x2, #2080
	mov	x0, x26
	bl	imp_objc_msgSend
Lbf5fc:
	adrp	x8, #3563520
	ldr	x22, [x8, #2504]  // sel opacity
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	s1, #1.00000000
	fcmp	s0, s1
	b.pl	Lbf648
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	fcvt	d0, s0
	adrp	x8, #3555328
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	d0, [sp]
	adrp	x2, #3354624  // str " op=%.2f"
	add	x2, x2, #160
	mov	x0, x26
	bl	imp_objc_msgSend
Lbf648:
	adrp	x8, #3555328
	ldr	x22, [x8, #1536]  // sel backgroundColor
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lbf6b8
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	fcmp	d0, #0.0
	b.le	Lbf6b8
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	sub_bfd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3555328
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	x0, [sp]
	adrp	x2, #3354624  // str " bg=%@"
	add	x2, x2, #192
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lbf6b8:
	adrp	x8, #3563520
	ldr	x22, [x8, #2512]  // sel borderWidth
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	Lbf72c
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3563520
	ldr	x1, [x8, #2520]  // sel borderColor
	mov	x0, x27
	bl	imp_objc_msgSend
	bl	sub_bfd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3555328
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	x0, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3354624  // str " border=%.1f/%@"
	add	x2, x2, #224
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lbf72c:
	adrp	x8, #3559424
	ldr	x22, [x8, #1080]  // sel cornerRadius
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	fcmp	d0, #0.0
	b.le	Lbf7a0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3563520
	ldr	x1, [x8, #2480]  // sel masksToBounds
	mov	x0, x27
	bl	imp_objc_msgSend
	adrp	x8, #3293184  // str ""
	add	x8, x8, #2368
	adrp	x9, #3350528  // str "c"
	add	x9, x9, #4032
	cmp	w0, #0
	csel	x8, x9, x8, ne
	adrp	x9, #3555328
	ldr	x1, [x9, #424]  // sel appendFormat:
	str	x8, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3350528  // str " r=%.0f%@"
	add	x2, x2, #4000
	mov	x0, x26
	bl	imp_objc_msgSend
Lbf7a0:
	adrp	x8, #3563520
	ldr	x1, [x8, #2528]  // sel contents
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, Lbf7d8
	ldr	x1, [x23, #1424]
	adrp	x2, #3354624  // str " CONTENTS"
	add	x2, x2, #256
	mov	x0, x26
	bl	imp_objc_msgSend
Lbf7d8:
	adrp	x8, #3575808
	ldr	x0, [x8, #3376]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, Lbf8ec
	mov	x0, x27
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3555328
	ldr	x22, [x8, #2000]  // sel path
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lbf838
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGPathGetBoundingBox
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	b	Lbf844
Lbf838:
	adrp	x8, #3198976
	ldr	x8, [x8, #168]
	ldp	d8, d9, [x8, #16]
Lbf844:
	adrp	x8, #3559424
	ldr	x1, [x8, #1424]  // sel fillColor
	mov	x0, x28
	bl	imp_objc_msgSend
	bl	sub_bfd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #2536]  // sel strokeColor
	mov	x0, x28
	bl	imp_objc_msgSend
	bl	sub_bfd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3563520
	ldr	x1, [x8, #2544]  // sel lineWidth
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	adrp	x8, #3563520
	ldr	x1, [x8, #2552]  // sel strokeEnd
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #3555328
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	d0, [sp, #40]
	str	d10, [sp, #32]
	stp	x22, x23, [sp, #16]
	str	d9, [sp, #8]
	str	d8, [sp]
	adrp	x2, #3354624  // str " path=%.0fx%.0f fill=%@ stroke=%@ lw=%.1f end=%.2f"
	add	x2, x2, #288
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
Lbf8ec:
	adrp	x8, #3575808
	ldr	x0, [x8, #2832]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	str	x26, [sp, #128]
	str	x25, [sp, #112]
	cbz	w0, Lbfa78
	str	x19, [sp, #72]
	adrp	x8, #3575808
	ldr	x0, [x8, #2784]
	adrp	x8, #3551232
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	adrp	x8, #3563520
	ldr	x1, [x8, #2560]  // sel colors
	str	x27, [sp, #80]
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x26, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #256
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lbfa14
	mov	x22, x0
	ldr	x8, [sp, #224]
	ldr	x24, [x8]
Lbf994:
	mov	x19, #0
	adrp	x8, #3551232
	ldr	x27, [x8, #3936]  // sel addObject:
Lbf9a0:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lbf9b8
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lbf9b8:
	ldr	x8, [sp, #216]
	ldr	x0, [x8, x19, lsl #3]
	bl	sub_bfd90
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	Lbf9a0
	add	x2, sp, #208
	sub	x3, x29, #256
	mov	x0, x23
	mov	x1, x26
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lbf994
Lbfa14:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #3354624  // str ","
	add	x2, x2, #352
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3555328
	ldr	x1, [x8, #424]  // sel appendFormat:
	str	x0, [sp]
	adrp	x2, #3354624  // str " colors=%@"
	add	x2, x2, #320
	ldr	x26, [sp, #128]
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldp	x19, x27, [sp, #72]
	ldr	x24, [sp, #120]
Lbfa78:
	adrp	x8, #3555328
	ldr	x22, [x8, #4040]  // sel mask
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, Lbfbf0
	mov	x0, x27
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3575808
	ldr	x0, [x8, #3376]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, Lbfb14
	adrp	x8, #3555328
	ldr	x22, [x8, #2000]  // sel path
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lbfb14
	mov	x24, x19
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_CGPathGetBoundingBox
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	b	Lbfb24
Lbfb14:
	mov	x24, x19
	adrp	x8, #3198976
	ldr	x8, [x8, #168]
	ldp	d8, d9, [x8, #16]
Lbfb24:
	ldr	x19, [sp, #96]
	mov	x0, x28
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbz	x0, Lbfc00
	adrp	x8, #3575808
	ldr	x22, [x8, #2632]
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp]
	adrp	x2, #3354624  // str "[%@]"
	add	x2, x2, #416
	mov	x0, x22
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x27
	mov	x27, x0
	adrp	x8, #3555328
	ldr	x22, [x8, #424]  // sel appendFormat:
	stp	d8, d9, [sp, #16]
	stp	x25, x0, [sp]
	adrp	x2, #3354624  // str " MASK=%@%@ path=%.0fx%.0f"
	add	x2, x2, #384
	ldr	x0, [sp, #128]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x0, x27
	mov	x27, x19
	bl	imp_objc_release
	mov	x0, x26
	ldr	x26, [sp, #128]
	bl	imp_objc_release
	b	Lbfc30
Lbfbf0:
	mov	x24, x19
	adrp	x8, #3555328
	ldr	x22, [x8, #424]  // sel appendFormat:
	b	Lbfc48
Lbfc00:
	adrp	x8, #3555328
	ldr	x22, [x8, #424]  // sel appendFormat:
	str	d9, [sp, #24]
	str	d8, [sp, #16]
	adrp	x8, #3293184  // str ""
	add	x8, x8, #2368
	stp	x25, x8, [sp]
	adrp	x2, #3354624  // str " MASK=%@%@ path=%.0fx%.0f"
	add	x2, x2, #384
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
Lbfc30:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
Lbfc48:
	str	x26, [sp]
	adrp	x2, #3301376  // str "%@\n"
	add	x2, x2, #448
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	ldr	x8, [x20]
	add	x8, x8, #1
	str	x8, [x20]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	adrp	x8, #3555328
	ldr	x1, [x8, #184]  // sel sublayers
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3551232
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lbfd24
	mov	x26, x0
	ldr	x8, [sp, #160]
	ldr	x19, [x8]
	add	w22, w24, #1
Lbfcc4:
	mov	x24, #0
Lbfcc8:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	Lbfce0
	mov	x0, x23
	bl	imp_objc_enumerationMutation
Lbfce0:
	ldr	x8, [sp, #152]
	ldr	x0, [x8, x24, lsl #3]
	mov	x1, x22
	mov	x2, x21
	mov	x3, x20
	bl	sub_bf340
	add	x24, x24, #1
	cmp	x24, x26
	b.lo	Lbfcc8
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x0, x23
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, Lbfcc4
Lbfd24:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
Lbfd3c:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #3198976
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lbfd8c
	add	sp, sp, #544
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #128
	ret
Lbfd8c:
	bl	imp___stack_chk_fail

// @function bfd90   
sub_bfd90:
	cbz	x0, Lbfe60
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x2, x0
	stp	xzr, xzr, [x29, #-32]
	stp	xzr, xzr, [sp, #32]
	adrp	x8, #3575808
	ldr	x0, [x8, #2696]
	adrp	x8, #3563520
	ldr	x1, [x8, #2568]  // sel colorWithCGColor:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3555328
	ldr	x1, [x8, #1808]  // sel getRed:green:blue:alpha:
	sub	x2, x29, #24
	sub	x3, x29, #32
	add	x4, sp, #40
	add	x5, sp, #32
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Lbfe6c
	adrp	x8, #3575808
	ldur	d0, [x29, #-24]
	adrp	x9, #1708032
	ldr	d1, [x9, #3168]
	fmul	d0, d0, d1
	fcvtas	x9, d0
	ldr	x0, [x8, #2632]
	ldur	d0, [x29, #-32]
	fmul	d0, d0, d1
	fcvtas	x8, d0
	ldr	d0, [sp, #40]
	fmul	d0, d0, d1
	fcvtas	x10, d0
	ldr	d0, [sp, #32]
	adrp	x11, #3555328
	ldr	x1, [x11, #352]  // sel stringWithFormat:
	str	d0, [sp, #24]
	stp	x8, x10, [sp, #8]
	str	x9, [sp]
	adrp	x2, #3354624  // str "%02X%02X%02X/%.2f"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	Lbfe74
Lbfe60:
	adrp	x0, #3293184  // str "-"
	add	x0, x0, #4000
	b	imp_objc_autoreleaseReturnValue
Lbfe6c:
	adrp	x0, #3297280  // str "?"
	add	x0, x0, #1152
Lbfe74:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue
