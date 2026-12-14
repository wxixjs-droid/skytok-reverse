// @function c00c4   
sub_c00c4:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3571712
	ldr	x0, [x8, #3416]
	adrp	x8, #3547136
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	adrp	x9, #3608576
	ldr	x8, [x9, #3920]
	str	x0, [x9, #3920]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function c1b6c   
sub_c1b6c:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #32]
	stp	x28, x27, [sp, #48]
	stp	x26, x25, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x2
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #3547136
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x24, #3346432  // str "h"
	add	x24, x24, #864
	mov	x0, x27
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3543040
	ldr	x25, [x8, #2824]  // sel integerValue
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	mov	x26, x19
	bl	imp_objc_release
	ldr	x20, [x19, #32]
	cmp	x20, #0
	cset	w9, ne
	cmp	x23, #0
	cset	w8, ne
	and	w19, w8, w9
	cmp	x23, x20
	cset	w8, le
	eor	w10, w19, #0x1
	orr	w8, w8, w10
	cmp	x24, #0
	cset	w10, ne
	and	w21, w10, w9
	cmp	x24, x20
	cset	w9, le
	eor	w10, w21, #0x1
	orr	w9, w9, w10
	cmp	w8, w9
	b.eq	Lc1c88
	cmp	w8, #0
	mov	x8, #-1
	cneg	x25, x8, eq
	b	Lc1f44
Lc1c88:
	ldr	x8, [x26, #40]
	cbz	x8, Lc1d60
	str	x26, [sp, #8]
	adrp	x26, #3346432  // str "f"
	add	x26, x26, #896
	str	x27, [sp, #24]
	mov	x0, x27
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	str	x0, [sp]
	mov	x0, x27
	bl	imp_objc_release
	str	x28, [sp, #16]
	mov	x0, x28
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	ldr	x26, [sp, #8]
	bl	imp_objc_release
	ldr	x8, [x26, #40]
	ldr	x10, [sp]
	cmp	x10, #49
	cset	w9, gt
	sub	x10, x10, #1
	cmp	x10, #31
	cset	w10, lo
	cmp	x25, #49
	cset	w11, gt
	sub	x12, x25, #1
	cmp	x12, #31
	cset	w12, lo
	cmp	x8, #1
	csel	w8, w9, w10, eq
	csel	w9, w11, w12, eq
	cmp	w8, #0
	mov	x10, #-1
	cneg	x25, x10, eq
	cmp	w8, w9
	b.eq	Lc1d68
	ldp	x28, x27, [sp, #16]
	b	Lc1f44
Lc1d60:
	mov	x8, x20
	b	Lc1d70
Lc1d68:
	ldr	x8, [x26, #32]
	ldp	x28, x27, [sp, #16]
Lc1d70:
	cmp	x24, x20
	cset	w10, gt
	cmp	x23, x20
	cset	w9, gt
	and	w10, w21, w10
	tbnz	w10, #0, Lc1dac
	and	w9, w19, w9
	tbnz	w9, #0, Lc1dac
	cmp	x23, x24
	b.eq	Lc1dac
	cbz	x8, Lc1dac
	cmp	x23, x24
	mov	x8, #-1
	cneg	x25, x8, le
	b	Lc1f44
Lc1dac:
	adrp	x23, #3346432  // str "r"
	add	x23, x23, #800
	mov	x0, x27
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3547136
	ldr	x25, [x8, #648]  // sel doubleValue
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x22
	bl	imp_objc_release
	ldr	x8, [x26, #48]
	adrp	x19, #3567616
	cmp	x8, #2
	b.ne	Lc1e68
	ldr	x0, [x19, #2576]
	adrp	x8, #3543040
	ldr	x21, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #2576]
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	b	Lc1f14
Lc1e68:
	ldr	x0, [x19, #2576]
	cmp	x8, #1
	b.ne	Lc1ee0
	ldr	d0, [x26, #56]
	fabd	d0, d8, d0
	adrp	x8, #3543040
	ldr	x22, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x19, #2576]
	ldr	d0, [x26, #56]
	fabd	d0, d9, d0
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x23
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	b	Lc1f40
Lc1ee0:
	adrp	x8, #3543040
	ldr	x21, [x8, #2744]  // sel numberWithDouble:
	mov	x1, x21
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #2576]
	mov	x1, x21
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
Lc1f14:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #504]  // sel compare:
	mov	x0, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
Lc1f40:
	bl	imp_objc_release
Lc1f44:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #144
	ret

// @function c3690   
sub_c3690:
	ldp	x8, x3, [x0, #32]
	adrp	x9, #3547136
	ldr	x1, [x9, #2792]  // sel fetchPhoto:of:saved:
	mov	x0, x8
	mov	x2, #0
	mov	x4, #0
	b	imp_objc_msgSend

// @function c36ac   
sub_c36ac:
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #3182592
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1691648
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #80
	nop
	adrp	x9, #3182592
	add	x9, x9, #3024
	stp	x8, x9, [sp, #24]
	str	x1, [sp, #56]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	ldr	x8, [x19, #40]
	stp	x0, x8, [sp, #40]
	adrp	x0, #3182592
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret

// @function c3728   
sub_c3728:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x8, [x0, #48]
	cmp	x8, #2
	b.ne	Lc37bc
	ldr	x0, [x19, #40]
	adrp	x8, #3547136
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3338240  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u00ab\u0424\u043e\u0442\u043e\u00bb"
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3547136
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	adrp	x8, #3547136
	ldr	x1, [x8, #2800]  // sel finishBusy
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend
Lc37bc:
	ldr	x0, [x19, #32]
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x1

// @function c3a18   
sub_c3a18:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #3182592
	ldr	x21, [x21, #768]
	str	x21, [sp, #96]
	adrp	x8, #1691648
	ldr	d8, [x8, #1600]
	str	d8, [sp, #104]
	adr	x8, #292
	nop
	adrp	x9, #3256320
	add	x9, x9, #176
	stp	x8, x9, [sp, #112]
	ldp	x8, x0, [x20, #32]
	str	x8, [sp, #128]
	ldr	x8, [x20, #48]
	str	x8, [sp, #144]
	bl	imp_objc_retain
	str	x0, [sp, #136]
	ldr	x8, [x20, #56]
	str	x8, [sp, #152]
	cbz	x19, Lc3b3c
	adrp	x8, #3559424
	ldr	x0, [x8, #3968]
	adrp	x8, #3547136
	ldr	x1, [x8, #2824]  // sel sharedPhotoLibrary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x21, [sp, #56]
	str	d8, [sp, #64]
	adr	x8, #376
	nop
	adrp	x9, #3182592
	add	x9, x9, #2368
	stp	x8, x9, [sp, #72]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	x21, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #384
	nop
	adrp	x9, #3256320
	add	x9, x9, #320
	stp	x8, x9, [sp, #24]
	add	x8, sp, #96
	str	x8, [sp, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3547136
	ldr	x1, [x8, #2848]  // sel performChanges:completionHandler:
	add	x2, sp, #56
	add	x3, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x20, [sp, #88]
	b	Lc3b4c
Lc3b3c:
	add	x20, sp, #96
	add	x0, sp, #96
	mov	w1, #0
	bl	sub_c3b7c
Lc3b4c:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	d9, d8, [sp, #160]
	add	sp, sp, #224
	ret

// @function c3b7c   
sub_c3b7c:
	sub	sp, sp, #112
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3182592
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1691648
	ldr	d0, [x8, #1600]
	str	d0, [sp, #16]
	adr	x8, #96
	nop
	adrp	x9, #3256320
	add	x9, x9, #128
	stp	x8, x9, [sp, #24]
	ldr	x8, [x0, #32]
	str	x8, [sp, #40]
	ldp	x0, x8, [x0, #40]
	str	x8, [sp, #56]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x8, [x20, #56]
	str	x8, [sp, #64]
	strb	w19, [sp, #72]
	adrp	x0, #3182592
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	add	sp, sp, #112
	ret

// @function c3c0c   
sub_c3c0c:
	ldp	x8, x9, [x0, #48]
	add	x2, x8, #1
	ldp	x8, x3, [x0, #32]
	ldrb	w10, [x0, #64]
	add	x4, x9, x10
	adrp	x9, #3547136
	ldr	x1, [x9, #2792]  // sel fetchPhoto:of:saved:
	mov	x0, x8
	b	imp_objc_msgSend

// @function c3c30   
sub_c3c30:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3559424
	ldr	x8, [x8, #3976]
	ldr	x2, [x0, #32]
	adrp	x9, #3547136
	ldr	x1, [x9, #2832]  // sel creationRequestForAssetFromImage:
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	ldp	x29, x30, [sp], #16
	b	imp_objc_unsafeClaimAutoreleasedReturnValue

// @function c3c60   
sub_c3c60:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	cbz	w1, Lc3c9c
	ldr	x0, [x19, #32]
	ldr	x2, [x0, #16]
	mov	w1, #1
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	br	x2
Lc3c9c:
	adrp	x8, #3559424
	ldr	x20, [x8, #2560]
	adrp	x8, #3538944
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3534848
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3338240  // str "photos: image save failed (%@), trying the plain way"
	add	x2, x2, #1952
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3182592
	ldr	x8, [x8, #768]
	str	x8, [sp, #16]
	adrp	x8, #1691648
	ldr	d0, [x8, #1600]
	adr	x8, #100
	nop
	str	d0, [sp, #24]
	adrp	x9, #3256320
	add	x9, x9, #272
	stp	x8, x9, [sp, #32]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #3182592
	ldr	x0, [x0, #808]
	add	x1, sp, #16
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function c3d5c   
sub_c3d5c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #3559424
	ldr	x19, [x8, #3952]
	adrp	x8, #3182592
	ldr	x8, [x8, #768]
	ldp	x20, x0, [x0, #32]
	str	x8, [sp, #8]
	adrp	x8, #1691648
	ldr	d0, [x8, #1600]
	adr	x8, #80
	nop
	str	d0, [sp, #16]
	adrp	x9, #3256320
	add	x9, x9, #224
	stp	x8, x9, [sp, #24]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3547136
	ldr	x1, [x8, #2840]  // sel save:done:
	add	x3, sp, #8
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function c3ddc   
sub_c3ddc:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	br	x2

// @function c4018   
sub_c4018:
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x3
	mov	x20, x2
	mov	x22, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3555328
	ldr	x0, [x8, #2808]
	adrp	x8, #3530752
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3530752
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lc40a8
	adrp	x8, #3530752
	ldr	x1, [x8, #3960]  // sel statusCode
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	b	Lc40ac
Lc40a8:
	mov	x24, #0
Lc40ac:
	mov	x23, #0
	cbz	x19, Lc40f8
	cmp	x24, #399
	b.gt	Lc40f8
	adrp	x8, #3555328
	ldr	x0, [x8, #2664]
	adrp	x8, #3530752
	ldr	x1, [x8, #3968]  // sel imageWithData:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, Lc40f8
	ldr	x0, [x22, #32]
	ldr	x8, [x0, #16]
	mov	x1, x23
	blr	x8
	b	Lc4168
Lc40f8:
	adrp	x8, #3555328
	ldr	x25, [x8, #2560]
	adrp	x8, #3534848
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3272704  // str ""
	add	x8, x8, #2368
	cmp	x0, #0
	csel	x8, x8, x0, eq
	adrp	x9, #3530752
	ldr	x1, [x9, #2712]  // sel log:
	stp	x24, x8, [sp]
	adrp	x2, #3334144  // str "photo: %ld %@ \u2014 next url"
	add	x2, x2, #1984
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldp	x2, x8, [x22, #48]
	add	x3, x8, #1
	ldp	x4, x0, [x22, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2856]  // sel fetchURLs:index:done:
	bl	imp_objc_msgSend
Lc4168:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function c41a0   
sub_c41a0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #7
	bl	imp__Block_object_assign
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_retain

// @function c42bc   
sub_c42bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	d0, [x19, #40]
	adrp	x8, #3543040
	ldr	x1, [x8, #2816]  // sel setProgress:
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function c48e0   
sub_c48e0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3555328
	ldr	x21, [x8, #2632]
	adrp	x0, #3334144  // str "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b %ld"
	add	x0, x0, #2048
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x8, [x19, #40]
	adrp	x9, #3534848
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x8, [sp]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2800]  // sel finishBusy
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_msgSend

// @function c49a8   
sub_c49a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3334144  // str "\u041e\u0448\u0438\u0431\u043a\u0430 \u0444\u0430\u0439\u043b\u0430"
	add	x0, x0, #2112
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2800]  // sel finishBusy
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function c4ae8   
sub_c4ae8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3334144  // str "\u041e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"
	add	x0, x0, #2208
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2800]  // sel finishBusy
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function c4bf4   
sub_c4bf4:
	sub	sp, sp, #144
	stp	d9, d8, [sp, #64]
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x21, x0
	adrp	x8, #3178496
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #56]
	ldr	x0, [x0, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #3276800  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3334144  // str "\u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435, \u043a\u0443\u0434\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x21, #32]
	adrp	x8, #3543040
	ldr	x1, [x8, #2800]  // sel finishBusy
	bl	imp_objc_msgSend
	adrp	x8, #3555328
	ldr	x0, [x8, #3416]
	adrp	x8, #3534848
	ldr	x1, [x8, #984]  // sel topViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, Lc4eb8
	adrp	x8, #3555328
	ldr	x0, [x8, #3920]
	bl	imp_objc_alloc
	mov	x20, x0
	ldr	x8, [x21, #40]
	str	x8, [sp, #48]
	adrp	x8, #3555328
	ldr	x0, [x8, #2592]
	adrp	x8, #3530752
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #48
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3543040
	ldr	x1, [x8, #2072]  // sel initWithActivityItems:applicationActivities:
	mov	x0, x20
	mov	x2, x22
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3178496
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	adrp	x8, #1687552
	ldr	d0, [x8, #1600]
	adr	x8, #456
	nop
	str	d0, [sp, #16]
	adrp	x9, #3252224
	add	x9, x9, #464
	stp	x8, x9, [sp, #24]
	ldr	x0, [x21, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x8, #3543040
	ldr	x1, [x8, #2928]  // sel setCompletionWithItemsHandler:
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3530752
	ldr	x23, [x8, #3176]  // sel view
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3538944
	ldr	x21, [x8, #2448]  // sel popoverPresentationController
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2472]  // sel setSourceView:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3530752
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMidX
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxY
	mov	v9.16b, v0.16b
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2480]  // sel setSourceRect:
	fmov	d2, #1.00000000
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v3.16b, v2.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3555328
	ldr	x0, [x8, #3728]
	adrp	x8, #3538944
	ldr	x1, [x8, #3200]  // sel present:from:
	mov	x2, x20
	mov	x3, x19
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	b	Lc4ed4
Lc4eb8:
	adrp	x8, #3555328
	ldr	x0, [x8, #2560]
	adrp	x8, #3530752
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3334144  // str "audio: no presenter"
	add	x2, x2, #2272
	bl	imp_objc_msgSend
Lc4ed4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #56]
	adrp	x9, #3178496
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc4f10
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	d9, d8, [sp, #64]
	add	sp, sp, #144
	ret
Lc4f10:
	bl	imp___stack_chk_fail

// @function c4f14   
sub_c4f14:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3555328
	ldr	x0, [x8, #2776]
	adrp	x8, #3530752
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3534848
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function c5060   
sub_c5060:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	x0, [x0, #32]
	cbz	x0, Lc513c
	adrp	x8, #3551232
	ldr	x20, [x8, #2560]
	adrp	x8, #3530752
	ldr	x1, [x8, #808]  // sel localizedDescription
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3330048  // str "save video failed: %@"
	add	x2, x2, #2336
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	x0, [x8, #3968]
	adrp	x8, #3538944
	ldr	x1, [x8, #2936]  // sel authorizationStatusForAccessLevel:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x21, x0
	ldr	x0, [x19, #40]!
	adrp	x8, #3538944
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3330048  // str "\u00ab\u0424\u043e\u0442\u043e\u00bb \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b\u0438 \u0432\u0438\u0434\u0435\u043e"
	add	x8, x8, #2368
	adrp	x9, #3330048  // str "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u00ab\u0424\u043e\u0442\u043e\u00bb"
	add	x9, x9, #1856
	cmp	x21, #2
	csel	x0, x9, x8, eq
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #1472]  // sel failWithTitle:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	b	Lc51a8
Lc513c:
	ldr	x0, [x19, #40]!
	adrp	x8, #3538944
	ldr	x1, [x8, #2736]  // sel hud
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #3272704  // str "\u0413\u043e\u0442\u043e\u0432\u043e"
	add	x0, x0, #736
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x0, #3330048  // str "\u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u00ab\u0424\u043e\u0442\u043e\u00bb"
	add	x0, x0, #2304
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x0, x20
	mov	x2, x21
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lc51a8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x19]
	adrp	x8, #3538944
	ldr	x1, [x8, #2800]  // sel finishBusy
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_msgSend

// @function c52f8   
sub_c52f8:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #3174400
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	ldr	x0, [x0, #32]
	adrp	x8, #3530752
	ldr	x21, [x8, #2000]  // sel path
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_UIVideoAtPathIsCompatibleWithSavedPhotosAlbum
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, Lc53b0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x19, #40]
	adrp	x8, #3538944
	ldr	x2, [x8, #2944]  // sel videoDone:didFinishSavingWithError:contextInfo:
	mov	x3, #0
	bl	imp_UISaveVideoAtPathToSavedPhotosAlbum
	ldr	x8, [sp, #24]
	adrp	x9, #3174400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc54a0
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	b	imp_objc_release
Lc53b0:
	ldp	x0, x20, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3551232
	ldr	x21, [x8, #3168]
	adrp	x8, #3174400
	ldr	x8, [x8, #240]
	ldr	x8, [x8]
	adrp	x9, #3330048  // str "incompatible"
	add	x9, x9, #2400
	stp	x8, x9, [sp, #8]
	adrp	x8, #3551232
	ldr	x0, [x8, #2584]
	adrp	x8, #3526656
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2952]  // sel errorWithDomain:code:userInfo:
	adrp	x2, #3276800  // str "skytok"
	add	x2, x2, #2496
	mov	x0, x21
	mov	w3, #1
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2944]  // sel videoDone:didFinishSavingWithError:contextInfo:
	mov	x0, x20
	mov	x2, x19
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #3174400
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lc54a0
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
Lc54a0:
	bl	imp___stack_chk_fail

// @function c54a4   
sub_c54a4:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x19, x0
	adrp	x8, #3551232
	ldr	x0, [x8, #3968]
	adrp	x8, #3538944
	ldr	x1, [x8, #2824]  // sel sharedPhotoLibrary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #3174400
	ldr	x21, [x21, #768]
	str	x21, [sp, #56]
	adrp	x8, #1683456
	ldr	d8, [x8, #1600]
	adr	x8, #172
	nop
	str	d8, [sp, #64]
	adrp	x9, #3174400
	add	x9, x9, #2368
	stp	x8, x9, [sp, #72]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #88]
	str	x21, [sp]
	str	d8, [sp, #8]
	adr	x8, #176
	nop
	adrp	x9, #3248128
	add	x9, x9, #512
	stp	x8, x9, [sp, #16]
	ldr	x8, [x19, #40]
	str	x8, [sp, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x19, #48]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	adrp	x8, #3538944
	ldr	x1, [x8, #2848]  // sel performChanges:completionHandler:
	add	x2, sp, #56
	mov	x3, sp
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret

// @function c55a0   
sub_c55a0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #3551232
	ldr	x8, [x8, #3992]
	ldr	x2, [x0, #32]
	adrp	x9, #3538944
	ldr	x1, [x9, #2960]  // sel creationRequestForAssetFromVideoAtFileURL:
	mov	x0, x8
	bl	imp_objc_msgSend
	mov	x29, x29
	ldp	x29, x30, [sp], #16
	b	imp_objc_unsafeClaimAutoreleasedReturnValue

// @function c55d0   
sub_c55d0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	cbz	w1, Lc563c
	ldp	x20, x0, [x19, #32]
	adrp	x8, #3530752
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2944]  // sel videoDone:didFinishSavingWithError:contextInfo:
	mov	x0, x20
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_objc_release
Lc563c:
	adrp	x8, #3551232
	ldr	x20, [x8, #2560]
	adrp	x8, #3530752
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3526656
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #3330048  // str "photos: video save failed (%@) \u2014 UIKit fallback"
	add	x2, x2, #2432
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	ldr	x1, [x19, #48]
	adrp	x0, #3174400
	ldr	x0, [x0, #808]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	b	imp_dispatch_async

// @function c56a4   
sub_c56a4:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	cmp	x1, #2
	b.ne	Lc5718
	adrp	x8, #3174400
	ldr	x8, [x8, #768]
	str	x8, [sp]
	adrp	x8, #1683456
	ldr	d0, [x8, #1600]
	adr	x8, #96
	nop
	adrp	x9, #3174400
	add	x9, x9, #2944
	str	d0, [sp, #8]
	stp	x8, x9, [sp, #16]
	ldp	x8, x0, [x0, #32]
	str	x8, [sp, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #3174400
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret
Lc5718:
	ldr	x0, [x0, #48]
	ldr	x1, [x0, #16]
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	br	x1

// @function c572c   
sub_c572c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldp	x19, x0, [x0, #32]
	adrp	x8, #3530752
	ldr	x1, [x8, #2000]  // sel path
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3551232
	ldr	x0, [x8, #3168]
	adrp	x8, #3538944
	ldr	x1, [x8, #2952]  // sel errorWithDomain:code:userInfo:
	adrp	x2, #3276800  // str "skytok"
	add	x2, x2, #2496
	mov	w3, #2
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3538944
	ldr	x1, [x8, #2944]  // sel videoDone:didFinishSavingWithError:contextInfo:
	mov	x0, x19
	mov	x2, x20
	mov	x3, x21
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function c6d44   
sub_c6d44:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	bl	imp_objc_retain
	cbz	x0, Lc6ea4
	mov	x27, x0
	mov	w26, #0
	adrp	x8, #3522560
	ldr	x19, [x8, #2928]  // sel class
	adrp	x8, #3526656
	ldr	x21, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x22, [x8, #616]
	adrp	x23, #3325952  // str "ACC"
	add	x23, x23, #2560
	nop
	ldr	x24, [x8, #1408]
	adrp	x25, #3325952  // str "CKE"
	add	x25, x25, #2592
Lc6da0:
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc6e88
	mov	x0, x28
	mov	x1, x21
	mov	x2, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc6e88
	mov	x0, x28
	mov	x1, x22
	adrp	x2, #3325952  // str "Studio"
	add	x2, x2, #2624
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc6e88
	mov	x0, x28
	mov	x1, x22
	adrp	x2, #3325952  // str "TextSticker"
	add	x2, x2, #2656
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc6e88
	mov	x0, x28
	mov	x1, x22
	adrp	x2, #3325952  // str "TextEditor"
	add	x2, x2, #2688
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc6e88
	mov	x0, x28
	mov	x1, x22
	adrp	x2, #3325952  // str "CoverText"
	add	x2, x2, #2720
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lc6e88
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	w28, #0
	cbz	x20, Lc6e98
	add	w8, w26, #1
	mov	x27, x20
	cmp	w26, #13
	mov	x26, x8
	b.lo	Lc6da0
	b	Lc6e98
Lc6e88:
	mov	x0, x28
	bl	imp_objc_release
	mov	w28, #1
	mov	x20, x27
Lc6e98:
	mov	x0, x20
	bl	imp_objc_release
	b	Lc6ea8
Lc6ea4:
	mov	w28, #0
Lc6ea8:
	mov	x0, x28
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function c8584   
sub_c8584:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, Lc85c4
	adrp	x8, #3538944
	ldr	x0, [x8, #4008]
	ldr	x2, [x20, #32]
	adrp	x8, #3526656
	ldr	x1, [x8, #3032]  // sel finish:of:
	mov	x3, x19
	bl	imp_objc_msgSend
	b	Lc85f4
Lc85c4:
	ldr	x0, [x20, #32]
	adrp	x8, #3526656
	ldr	x1, [x8, #3008]  // sel ghost
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3518464
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
Lc85f4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function c95d8   
sub_c95d8:
	ldr	x0, [x0, #32]
	adrp	x8, #3514368
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function c95e8   
sub_c95e8:
	ldr	x0, [x0, #32]
	adrp	x8, #3514368
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function ca574   
sub_ca574:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #3530752
	ldr	x0, [x8, #2616]
	adrp	x8, #3506176
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #32]
	adrp	x8, #3518464
	ldr	x22, [x8, #3328]  // sel began:
	adrp	x8, #3153920
	ldr	x8, [x8, #640]
	ldr	x4, [x8]
	adrp	x8, #3514368
	ldr	x21, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x1, x21
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x8, #3153920
	ldr	x8, [x8, #664]
	ldr	x4, [x8]
	mov	x0, x20
	mov	x1, x21
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x8, #3514368
	ldr	x23, [x8, #1568]  // sel changed:
	adrp	x8, #3153920
	ldr	x8, [x8, #648]
	ldr	x4, [x8]
	mov	x0, x20
	mov	x1, x21
	mov	x3, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x8, #3153920
	ldr	x8, [x8, #672]
	ldr	x4, [x8]
	mov	x0, x20
	mov	x1, x21
	mov	x3, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x8, #3518464
	ldr	x24, [x8, #3336]  // sel ended:
	adrp	x8, #3153920
	ldr	x8, [x8, #656]
	ldr	x4, [x8]
	mov	x0, x20
	mov	x1, x21
	mov	x3, x24
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x8, #3153920
	ldr	x8, [x8, #680]
	ldr	x4, [x8]
	mov	x0, x20
	mov	x1, x21
	mov	x3, x24
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x4, #3309568  // str "YYTextViewTextDidBeginEditingNotification"
	add	x4, x4, #2944
	mov	x0, x20
	mov	x1, x21
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x4, #3309568  // str "YYTextViewTextDidChangeNotification"
	add	x4, x4, #2976
	mov	x0, x20
	mov	x1, x21
	mov	x3, x23
	mov	x5, #0
	bl	imp_objc_msgSend
	ldr	x2, [x19, #32]
	adrp	x4, #3309568  // str "YYTextViewTextDidEndEditingNotification"
	add	x4, x4, #3008
	mov	x0, x20
	mov	x1, x21
	mov	x3, x24
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function ca718   
sub_ca718:
	ret

// @function ca71c   
sub_ca71c:
	ret

// @function cbe2c   
sub_cbe2c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #3563520
	ldr	x19, [x8, #3936]
	str	xzr, [x8, #3936]
	adrp	x20, #3563520
	ldr	x0, [x20, #3952]
	adrp	x8, #3506176
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x20, #3952]
	str	xzr, [x20, #3952]
	bl	imp_objc_release
	cbz	x19, Lcc068
	adrp	x26, #3526656
	ldr	x0, [x26, #2856]
	adrp	x8, #3506176
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x26, #2856]
	adrp	x8, #3506176
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #3514368
	ldr	x1, [x8, #3368]  // sel bar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #3514368
	ldr	x1, [x8, #3352]  // sel native
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #3502080
	adrp	x25, #3506176
	cbz	x0, Lcbf90
	ldr	x21, [x27, #2984]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [x25, #4040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3392]  // sel emptyMask
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x23, x24
	b.ne	Lcbf90
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lcbf90:
	adrp	x8, #3514368
	ldr	x1, [x8, #3416]  // sel floating
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, Lcc048
	ldr	x22, [x27, #2984]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [x25, #4040]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3514368
	ldr	x1, [x8, #3432]  // sel floatMask
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	cmp	x24, x25
	b.ne	Lcc048
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #4064]  // sel setMask:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
Lcc048:
	ldr	x0, [x26, #2856]
	adrp	x8, #3502080
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
Lcc068:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function cc088   
sub_cc088:
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x20, x1
	adrp	x8, #3145728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3688]  // sel blinking
	bl	imp_objc_msgSend
	cmp	w0, w20
	b.eq	Lcc538
	adrp	x8, #3510272
	ldr	x1, [x8, #3696]  // sel setBlinking:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w20, #0, Lcc500
	adrp	x8, #3522560
	ldr	x0, [x8, #3384]
	adrp	x8, #3502080
	ldr	x1, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x2, #3301376  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, #3522560
	ldr	x0, [x21, #2576]
	adrp	x8, #3497984
	ldr	x22, [x8, #2736]  // sel numberWithInt:
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #80]
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #88]
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #96]
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #104]
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #112]
	adrp	x8, #3522560
	ldr	x0, [x8, #2592]
	adrp	x8, #3497984
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	str	x1, [sp]
	add	x2, sp, #80
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3506176
	ldr	x1, [x8]  // sel setValues:
	mov	x0, x20
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #40]
	ldr	x0, [x21, #2576]
	adrp	x8, #3497984
	ldr	x26, [x8, #2744]  // sel numberWithDouble:
	adrp	x8, #1654784
	ldr	d0, [x8, #3448]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #48]
	ldr	x0, [x21, #2576]
	adrp	x8, #1949696
	ldr	d0, [x8, #1824]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #56]
	ldr	x0, [x21, #2576]
	adrp	x8, #1949696
	ldr	d0, [x8, #1832]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #64]
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #72]
	adrp	x8, #3522560
	ldr	x0, [x8, #2592]
	add	x2, sp, #40
	ldr	x28, [sp]
	mov	x1, x28
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3312]  // sel setKeyTimes:
	mov	x0, x20
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	nop
	ldr	x0, [x21, #3704]
	adrp	x8, #3145728
	ldr	x8, [x8, #1000]
	ldr	x24, [x8]
	adrp	x8, #3506176
	ldr	x25, [x8, #3080]  // sel functionWithName:
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #8]
	ldr	x0, [x21, #3704]
	adrp	x8, #3145728
	ldr	x8, [x8, #984]
	ldr	x26, [x8]
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]
	ldr	x0, [x21, #3704]
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #24]
	ldr	x0, [x21, #3704]
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #32]
	adrp	x8, #3522560
	ldr	x0, [x8, #2592]
	add	x2, sp, #8
	mov	x1, x28
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3704]  // sel setTimingFunctions:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3506176
	ldr	x1, [x8, #8]  // sel setDuration:
	adrp	x8, #1654784
	ldr	d0, [x8, #2016]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3506176
	ldr	x1, [x8, #16]  // sel setRepeatCount:
	mov	w8, #2139095040
	fmov	s0, w8
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x20, Lcc4c0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x21, x0
	fmov	s0, #15.00000000
	fmov	s1, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	adrp	x8, #3506176
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
Lcc4c0:
	adrp	x8, #3510272
	ldr	x1, [x8, #3368]  // sel bar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #24]  // sel addAnimation:forKey:
	adrp	x3, #3301376  // str "cld.blink"
	add	x3, x3, #3104
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	b	Lcc530
Lcc500:
	adrp	x8, #3510272
	ldr	x1, [x8, #3368]  // sel bar
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #4072]  // sel removeAnimationForKey:
	adrp	x2, #3301376  // str "cld.blink"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
Lcc530:
	mov	x0, x20
	bl	imp_objc_release
Lcc538:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #3145728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lcc578
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	x28, x27, [sp, #128]
	add	sp, sp, #224
	ret
Lcc578:
	bl	imp___stack_chk_fail

// @function cc6a8   
sub_cc6a8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3510272
	ldr	x1, [x8, #3360]  // sel isFirstResponder
	bl	imp_objc_msgSend
	cbz	w0, Lcc6dc
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_cc6e8
Lcc6dc:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function cc6e8   
sub_cc6e8:
	sub	sp, sp, #400
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	adrp	x8, #3145728
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #3522560
	ldr	x0, [x8, #2568]
	adrp	x8, #3497984
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3497984
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #3239936  // str "typing.caret"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, Lcc790
	adrp	x8, #3502080
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w20, Lccd94
Lcc790:
	adrp	x8, #3502080
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cbz	x19, Lccd94
	mov	x0, x26
	bl	sub_c6d44
	tbnz	w0, #0, Lccd94
	adrp	x8, #3510272
	ldr	x19, [x8, #3072]  // sel isSecureTextEntry
	adrp	x8, #3497984
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, Lcc7f0
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lccd94
Lcc7f0:
	adrp	x20, #3559424
	ldr	x0, [x20, #3936]
	adrp	x8, #3510272
	ldr	x1, [x8, #3344]  // sel input
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, x26
	b.eq	Lccab4
	mov	x0, x19
	bl	imp_objc_release
Lcc820:
	bl	sub_cbe2c
	adrp	x20, #3522560
	ldr	x0, [x20, #2784]
	adrp	x8, #3502080
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w21, #0
	adrp	x8, #3497984
	ldr	x22, [x8, #3520]  // sel count
	nop
	ldr	x23, [x8, #3920]
	nop
	ldr	x24, [x8, #2776]
	adrp	x25, #3502080
	adrp	x27, #3497984
	str	x26, [sp, #40]
	stp	x23, x22, [sp, #8]
Lcc874:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, Lccdd8
	str	w21, [sp, #36]
	ldr	x0, [x20, #2784]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lcca74
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	stp	x19, x8, [sp, #56]
	str	x24, [sp, #24]
Lcc8e0:
	mov	x28, #0
	adrp	x8, #3497984
	ldr	x22, [x8, #2928]  // sel class
	ldr	x24, [x25, #616]
	ldr	x23, [x27, #3512]
	nop
	ldr	x8, [x8, #2936]
	str	x8, [sp, #48]
	adrp	x8, #3502080
	ldr	x19, [x8, #1304]  // sel subviews
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
	nop
	ldr	x27, [x8, #1504]
Lcc918:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	Lcc934
	ldr	x0, [sp, #56]
	bl	imp_objc_enumerationMutation
Lcc934:
	ldr	x8, [sp, #88]
	ldr	x21, [x8, x28, lsl #3]
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	adrp	x2, #3301376  // str "CursorView"
	add	x2, x2, #3072
	bl	imp_objc_msgSend
	cbz	w0, Lcc984
	mov	x0, x25
	mov	x1, x24
	adrp	x2, #3248128  // str "CLD"
	add	x2, x2, #768
	bl	imp_objc_msgSend
	tbz	w0, #0, Lccae4
Lcc984:
	mov	x0, x25
	mov	x1, x23
	adrp	x2, #3301376  // str "UITextSelectionView"
	add	x2, x2, #3136
	bl	imp_objc_msgSend
	cbz	w0, Lcca04
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x1, #2953216
	add	x1, x1, #2022
	bl	imp_class_getInstanceVariable
	cbz	x0, Lcc9d4
	mov	x1, x0
	mov	x0, x21
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Lcc9d8
Lcc9d4:
	mov	x20, #0
Lcc9d8:
	adrp	x8, #3522560
	ldr	x0, [x8, #2744]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lccaf0
	mov	x0, x20
	bl	imp_objc_release
Lcca04:
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #72]
	mov	x1, x27
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	Lcc918
	add	x2, sp, #80
	add	x3, sp, #144
	ldr	x19, [sp, #56]
	mov	x0, x19
	ldr	x24, [sp, #24]
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x25, #3502080
	adrp	x27, #3497984
	cbnz	x0, Lcc8e0
Lcca74:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	w21, [sp, #36]
	add	w21, w21, #1
	ldr	x8, [sp, #72]
	mov	x19, x8
	cmp	w21, #7
	ldr	x26, [sp, #40]
	adrp	x20, #3522560
	ldp	x23, x22, [sp, #8]
	b.ne	Lcc874
	mov	x20, #0
	mov	x19, x8
	b	Lccb10
Lccab4:
	ldr	x0, [x20, #3936]
	adrp	x8, #3510272
	ldr	x1, [x8, #3352]  // sel native
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cbnz	x20, Lccd94
	b	Lcc820
Lccae4:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
Lccaf0:
	mov	x0, x25
	bl	imp_objc_release
	ldr	x19, [sp, #56]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x26, [sp, #40]
Lccb10:
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, Lccd8c
	adrp	x8, #3522560
	ldr	x0, [x8, #4032]
	adrp	x8, #3497984
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3712]  // sel setInput:
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #3510272
	ldr	x1, [x8, #3720]  // sel setNative:
	mov	x0, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x25, #3522560
	ldr	x0, [x25, #3496]
	adrp	x8, #3497984
	ldr	x19, [x8, #2984]  // sel layer
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3728]  // sel setBar:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3522560
	ldr	x0, [x8, #3368]
	adrp	x8, #3502080
	ldr	x1, [x8, #3960]  // sel mainScreen
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #1968]  // sel scale
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #3510272
	ldr	x23, [x8, #3368]  // sel bar
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #2152]  // sel setContentsScale:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3736]  // sel setAllowsEdgeAntialiasing:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x25, #3496]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3744]  // sel setEmptyMask:
	mov	x0, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3145728
	ldr	x8, [x8, #160]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	adrp	x8, #3502080
	ldr	x1, [x8, #1792]  // sel setTarget:
	mov	x0, x21
	bl	imp_objc_msgSend
	bl	imp_CACurrentMediaTime
	adrp	x8, #3510272
	ldr	x1, [x8, #3448]  // sel setLastNativeShown:
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	sub_cd2f4
	mov	x2, x0
	adrp	x8, #3510272
	ldr	x1, [x8, #3752]  // sel setLastLen:
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #3559424
	ldr	x22, [x8, #3936]
	str	x21, [x8, #3936]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #3559424
	str	xzr, [x8, #3944]
	adrp	x8, #3522560
	ldr	x21, [x8, #3576]
	nop
	ldr	x0, [x8, #4040]
	adrp	x8, #3497984
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3506176
	ldr	x3, [x8, #1584]  // sel tick:
	nop
	ldr	x1, [x8, #1592]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x21, #3559424
	ldr	x8, [x21, #3952]
	str	x0, [x21, #3952]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x21, [x21, #3952]
	adrp	x8, #3522560
	ldr	x0, [x8, #3584]
	adrp	x8, #3506176
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3145728
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #3506176
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
Lccd8c:
	mov	x0, x20
	bl	imp_objc_release
Lccd94:
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #3145728
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lccde0
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	add	sp, sp, #400
	ret
Lccdd8:
	mov	x20, #0
	b	Lccb10
Lccde0:
	bl	imp___stack_chk_fail

// @function ccde4   
sub_ccde4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #3510272
	ldr	x1, [x8, #3360]  // sel isFirstResponder
	bl	imp_objc_msgSend
	cbz	w0, Lcce30
	adrp	x8, #3559424
	ldr	x0, [x8, #3936]
	adrp	x8, #3510272
	ldr	x1, [x8, #3352]  // sel native
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, Lcce3c
Lcce30:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lcce3c:
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_cc6e8

// @function cd148   
sub_cd148:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, Lcd160
	ldp	x29, x30, [sp], #16
	ret
Lcd160:
	adrp	x0, #3141632
	ldr	x0, [x0, #808]
	adrp	x1, #3215360
	add	x1, x1, #656
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_async

// @function cd178   
sub_cd178:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #3518464
	ldr	x0, [x8, #2616]
	adrp	x8, #3493888
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3518464
	ldr	x0, [x8, #4024]
	adrp	x8, #3493888
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #3506176
	ldr	x22, [x8, #3328]  // sel began:
	adrp	x8, #3141632
	ldr	x8, [x8, #640]
	ldr	x4, [x8]
	adrp	x8, #3502080
	ldr	x21, [x8, #840]  // sel addObserver:selector:name:object:
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3141632
	ldr	x8, [x8, #664]
	ldr	x4, [x8]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x22, [x8, #1568]  // sel changed:
	adrp	x8, #3141632
	ldr	x8, [x8, #648]
	ldr	x4, [x8]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3141632
	ldr	x8, [x8, #672]
	ldr	x4, [x8]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3506176
	ldr	x22, [x8, #3336]  // sel ended:
	adrp	x8, #3141632
	ldr	x8, [x8, #656]
	ldr	x4, [x8]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3141632
	ldr	x8, [x8, #680]
	ldr	x4, [x8]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x3, x22
	mov	x5, #0
	bl	imp_objc_msgSend
	adrp	x8, #3506176
	ldr	x3, [x8, #3680]  // sel background:
	adrp	x8, #3141632
	ldr	x8, [x8, #392]
	ldr	x4, [x8]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function cd2f4   
sub_cd2f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3493888
	ldr	x20, [x8, #3600]  // sel text
	nop
	ldr	x1, [x8, #2832]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, Lcd344
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	Lcd348
Lcd344:
	mov	x20, #0
Lcd348:
	adrp	x8, #3518464
	ldr	x0, [x8, #2632]
	adrp	x8, #3493888
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3493888
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, Lcd38c
	adrp	x8, #3493888
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	Lcd390
Lcd38c:
	mov	x21, #0
Lcd390:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function cd3b4   
sub_cd3b4:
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
	sub	sp, sp, #544
	mov	v9.16b, v0.16b
	mov	x20, x1
	adrp	x8, #3141632
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, Lce0a4
	cbz	x20, Lce0a4
	adrp	x8, #3493888
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fmov	d8, #1.00000000
	fcmp	d2, d8
	b.mi	Lce0a4
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d3, d8
	b.mi	Lce0a4
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	fadd	d0, d2, d2
	fcvtpu	x21, d0
	fadd	d0, d3, d3
	fcvtpu	x23, d0
	mul	x0, x21, x23
	mov	w8, #1392
	movk	w8, #3, lsl #16
	cmp	x0, x8
	b.hi	Lce0a4
	mov	v10.16b, v2.16b
	mov	w1, #4
	bl	imp_calloc
	cbz	x0, Lce0a4
	mov	x24, x0
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x22, x0
	lsl	x4, x21, #2
	mov	x0, x24
	mov	x1, x21
	mov	x2, x23
	mov	w3, #8
	mov	x5, x22
	mov	w6, #16385
	bl	imp_CGBitmapContextCreate
	mov	x25, x0
	mov	x0, x22
	bl	imp_CGColorSpaceRelease
	cbz	x25, Lce08c
	str	x19, [sp, #24]
	ucvtf	d1, x23
	fmov	d0, xzr
	mov	x0, x25
	bl	imp_CGContextTranslateCTM
	fmov	d0, #2.00000000
	fmov	d1, #-2.00000000
	mov	x0, x25
	bl	imp_CGContextScaleCTM
	mov	x0, x25
	bl	imp_UIGraphicsPushContext
	adrp	x8, #3493888
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x20
	str	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3506176
	ldr	x1, [x8, #3784]  // sel renderInContext:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	bl	imp_UIGraphicsPopContext
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	umulh	x9, x21, x8
	lsr	x9, x9, #1
	add	x9, x9, #1
	umulh	x8, x23, x8
	lsr	x8, x8, #1
	mov	w10, #24
	orr	x11, xzr, #0x18
	madd	x8, x8, x10, x11
	mul	x0, x8, x9
	bl	imp_malloc
	mov	x22, x0
	cmp	x0, #0
	mov	x19, #0
	ccmp	x23, #2, #0, ne
	b.lo	Lcd644
	add	x8, x24, x21, lsl #2
	add	x8, x8, #7
	add	x9, x21, x21, lsl #1
	lsl	x9, x9, #2
	mov	w10, #1
	fmov	d0, #0.50000000
	adrp	x11, #1650688
	ldr	d1, [x11, #3168]
	mov	w11, #24
Lcd598:
	cmp	x21, #2
	b.lo	Lcd634
	ucvtf	d2, x10
	fmul	d2, d2, d0
	mov	x12, x8
	mov	w13, #1
Lcd5b0:
	ldrb	w14, [x12]
	cmp	w14, #90
	b.lo	Lcd624
	ucvtf	d3, w14
	fdiv	d3, d3, d1
	ucvtf	d4, x13
	fmul	d4, d4, d0
	ldur	b5, [x12, #-3]
	ucvtf	d5, d5
	fdiv	d5, d5, d3
	fmin	d5, d5, d1
	fcvtzs	w15, d5
	ldur	b5, [x12, #-2]
	ucvtf	d5, d5
	fdiv	d5, d5, d3
	fmin	d5, d5, d1
	fcvtzs	w16, d5
	ldur	b5, [x12, #-1]
	ucvtf	d5, d5
	fdiv	d3, d5, d3
	fmin	d3, d3, d1
	fcvtzs	w17, d3
	madd	x0, x19, x11, x22
	stp	d4, d2, [x0]
	strb	w15, [x0, #16]
	strb	w16, [x0, #17]
	add	x19, x19, #1
	strb	w17, [x0, #18]
	strb	w14, [x0, #19]
Lcd624:
	add	x13, x13, #3
	add	x12, x12, #12
	cmp	x13, x21
	b.lo	Lcd5b0
Lcd634:
	add	x10, x10, #3
	add	x8, x8, x9
	cmp	x10, x23
	b.lo	Lcd598
Lcd644:
	mov	x0, x25
	bl	imp_CGContextRelease
	mov	x0, x24
	bl	imp_free
	cbz	x22, Lce098
	cbz	x19, Lce098
	adrp	x8, #3497984
	ldr	x1, [x8, #1408]  // sel superview
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3497984
	ldr	x1, [x8, #160]  // sel frame
	str	x20, [sp, #16]
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3497984
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x21
	ldr	x20, [sp, #24]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	v12.16b, v1.16b
	mov	v13.16b, v2.16b
	mov	v14.16b, v3.16b
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #3518464
	ldr	x0, [x8, #3496]
	ldr	x21, [sp, #344]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3493888
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	v0.16b, v11.16b
	mov	v1.16b, v12.16b
	fmov	d12, #1.00000000
	mov	v2.16b, v13.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	adrp	x8, #3502080
	ldr	x1, [x8, #1752]  // sel setMasksToBounds:
	mov	x0, x23
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3497984
	ldr	x1, [x8]  // sel addSublayer:
	stp	x1, x23, [sp, #328]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	v8.16b, v12.16b
	cmp	x19, #321
	b.lo	Lcd760
	ucvtf	d0, x19
	mov	x8, #4644337115725824000
	fmov	d1, x8
	fdiv	d8, d1, d0
Lcd760:
	fmov	d0, #0.25000000
	fmaxnm	d0, d9, d0
	adrp	x8, #1654784
	ldr	d1, [x8, #88]
	fdiv	d1, d1, d0
	str	d1, [sp, #312]
	adrp	x8, #1650688
	ldr	d1, [x8, #2952]
	fdiv	d1, d10, d1
	nop
	ldr	d2, [x8, #1648]
	str	d2, [sp]
	fadd	d1, d1, d2
	nop
	ldr	d2, [x8, #1664]
	fmin	d1, d1, d2
	fdiv	d0, d1, d0
	str	d0, [sp, #304]
	bl	imp_CACurrentMediaTime
	adrp	x8, #3502080
	ldr	x1, [x8, #712]  // sel convertTime:fromLayer:
	ldr	x0, [sp, #336]
	mov	x2, #0
	bl	imp_objc_msgSend
	str	d0, [sp, #296]
	adrp	x20, #3518464
	ldr	x0, [x20, #2856]
	adrp	x8, #3497984
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x20, #2856]
	adrp	x8, #3497984
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, #0
	adrp	x8, #3502080
	ldr	x9, [x8, #1168]  // sel setBounds:
	adrp	x8, #3493888
	ldr	x8, [x8, #2992]  // sel setCornerRadius:
	stp	x8, x9, [sp, #280]
	adrp	x8, #3506176
	ldr	x9, [x8, #3648]  // sel setPosition:
	adrp	x8, #3497984
	ldr	x8, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	stp	x8, x9, [sp, #264]
	adrp	x8, #3493888
	ldr	x9, [x8, #3136]  // sel CGColor
	nop
	ldr	x8, [x8, #2976]
	stp	x8, x9, [sp, #248]
	adrp	x8, #3506176
	ldr	x8, [x8, #3552]  // sel setOpacity:
	str	x8, [sp, #240]
	fmaxnm	d0, d10, d12
	str	d0, [sp, #232]
	adrp	x8, #3497984
	ldr	x9, [x8, #4088]  // sel animationWithKeyPath:
	adrp	x8, #3506176
	ldr	x10, [x8, #3792]  // sel position
	nop
	ldr	x8, [x8, #3800]
	stp	x8, x10, [sp, #216]
	adrp	x8, #3502080
	ldr	x8, [x8, #728]  // sel setFromValue:
	stp	x8, x9, [sp, #400]
	adrp	x8, #3502080
	ldr	x12, [x8, #736]  // sel setToValue:
	adrp	x8, #3506176
	ldr	x13, [x8, #3256]  // sel functionWithControlPoints::::
	adrp	x8, #3502080
	adrp	x9, #3493888
	adrp	x10, #3493888
	adrp	x11, #3493888
	ldr	x8, [x8, #3088]
	stp	x8, x13, [sp, #200]
	ldr	x13, [x9, #2736]
	ldr	x8, [x10, #2744]
	stp	x8, x12, [sp, #384]
	ldr	x8, [x11, #2768]
	stp	x8, x13, [sp, #184]
	adrp	x8, #3502080
	adrp	x9, #3506176
	adrp	x10, #3506176
	adrp	x11, #3506176
	adrp	x12, #3497984
	adrp	x13, #3502080
	adrp	x14, #3502080
	adrp	x15, #3502080
	fmov	d14, xzr
	adrp	x16, #1945600
	ldr	d0, [x16, #1848]
	str	d0, [sp, #40]
	adrp	x16, #1650688
	ldr	d0, [x16, #3168]
	str	d0, [sp, #32]
	nop
	ldr	d0, [x16, #2008]
	str	d0, [sp, #176]
	adrp	x16, #1945600
	ldr	d0, [x16, #1856]
	str	d0, [sp, #168]
	adrp	x16, #1650688
	ldr	d0, [x16, #2344]
	str	d0, [sp, #160]
	adrp	x16, #1654784
	ldr	d0, [x16, #568]
	str	d0, [sp, #152]
	adrp	x16, #1945600
	ldr	s0, [x16, #1728]
	str	s0, [sp, #148]
	adrp	x16, #1650688
	ldr	s0, [x16, #2056]
	str	s0, [sp, #144]
	nop
	ldr	s0, [x16, #2420]
	str	s0, [sp, #140]
	nop
	ldr	d0, [x16, #1672]
	str	d0, [sp, #128]
	adrp	x16, #3141632
	ldr	x16, [x16, #896]
	ldr	x8, [x8]
	str	x8, [sp, #120]
	ldr	x8, [x9, #3312]
	str	x8, [sp, #112]
	ldr	x9, [x10, #3264]
	ldr	x8, [x11, #3272]
	stp	x8, x9, [sp, #96]
	ldr	x9, [x12, #2040]
	ldr	x8, [x13, #8]
	stp	x8, x9, [sp, #80]
	ldr	x9, [x16]
	ldr	x8, [x14, #752]
	stp	x8, x9, [sp, #64]
	ldr	x9, [x15, #744]
	adrp	x8, #3502080
	ldr	x8, [x8, #24]  // sel addAnimation:forKey:
	stp	x8, x9, [sp, #48]
	str	x22, [sp, #8]
	add	x21, x22, #18
	str	d8, [sp, #320]
	adrp	x28, #3518464
Lcd99c:
	fcmp	d8, d12
	b.pl	Lcd9c0
	mov	w0, #10000
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	ldr	d1, [sp, #40]
	fdiv	d0, d0, d1
	fcmp	d0, d8
	b.gt	Lcdfd4
Lcd9c0:
	ldur	d13, [x21, #-18]
	ldur	d9, [x21, #-10]
	ldur	b11, [x21, #-2]
	ldur	b10, [x21, #-1]
	ldr	b8, [x21]
	mov	w0, #100
	bl	imp_arc4random_uniform
	cmp	w0, #25
	str	x20, [sp, #376]
	str	x21, [sp, #352]
	b.hi	Lcda24
	and	w8, w0, #0xff
	mov	w9, #43691
	movk	w9, #43690, lsl #16
	umull	x9, w8, w9
	lsr	x9, x9, #33
	add	w9, w9, w9, lsl #1
	sub	w8, w8, w9
	adrp	x9, #1945600
	add	x9, x9, #1864
	mov	w10, #24
	umaddl	x8, w8, w10, x9
	ldp	d15, d10, [x8]
	ldr	d11, [x8, #16]
	b	Lcda40
Lcda24:
	ucvtf	d0, d11
	ldr	d1, [sp, #32]
	fdiv	d15, d0, d1
	ucvtf	d0, d10
	fdiv	d10, d0, d1
	ucvtf	d0, d8
	fdiv	d11, d0, d1
Lcda40:
	adrp	x8, #3518464
	ldr	x0, [x8, #3496]
	ldr	x1, [sp, #344]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w0, #50
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	mov	x8, #4636737291354636288
	fmov	d8, x8
	fdiv	d0, d0, d8
	ldr	d1, [sp, #176]
	fadd	d0, d0, d1
	ldr	d1, [sp, #168]
	fmul	d12, d0, d1
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x20
	ldr	x1, [sp, #288]
	mov	v2.16b, v12.16b
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d0, d12, d0
	mov	x0, x20
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #272]
	mov	v0.16b, v13.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
	adrp	x8, #3518464
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #264]
	mov	v0.16b, v15.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	fmov	d12, #1.00000000
	mov	v3.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	fmov	s0, wzr
	mov	x0, x20
	mov	x21, x20
	str	x20, [sp, #368]
	ldr	x1, [sp, #240]
	bl	imp_objc_msgSend
	ldr	d0, [sp, #232]
	fdiv	d11, d13, d0
	ldr	d0, [sp, #304]
	fmul	d10, d0, d11
	mov	w0, #60
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	ldr	d1, [sp, #160]
	fdiv	d0, d0, d1
	fadd	d10, d10, d0
	mov	w0, #45
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d8
	ldr	d1, [sp, #152]
	fadd	d0, d0, d1
	ldr	d1, [sp, #312]
	fmul	d15, d1, d0
	mov	w0, #34
	bl	imp_arc4random_uniform
	add	w8, w0, #10
	ucvtf	d0, w8
	fmov	d1, #10.00000000
	fmul	d1, d11, d1
	fadd	d8, d1, d0
	mov	w0, #22
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	fmov	d1, #-14.00000000
	fadd	d11, d0, d1
	adrp	x8, #3518464
	ldr	x0, [x8, #3480]
	ldr	x22, [sp, #408]
	mov	x1, x22
	adrp	x2, #3297280  // str "position"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x20, #3518464
	ldr	x23, [x20, #3360]
	mov	x0, x21
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x24, [sp, #216]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	ldr	x1, [sp, #400]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, #3360]
	fadd	d0, d13, d8
	fadd	d1, d9, d11
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x25, [sp, #360]
	mov	x0, x25
	ldr	x1, [sp, #392]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3518464
	ldr	x0, [x8, #3704]
	ldr	x1, [sp, #208]
	ldp	s1, s0, [sp, #144]
	ldr	s2, [sp, #140]
	fmov	s3, #1.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	ldr	x1, [sp, #200]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3518464
	ldr	x0, [x8, #3384]
	mov	x1, x22
	adrp	x2, #3297280  // str "opacity"
	add	x2, x2, #2784
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x28, #2576]
	ldr	x20, [sp, #192]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-184]
	ldr	x0, [x28, #2576]
	ldr	x22, [sp, #384]
	mov	x1, x22
	ldr	d0, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-176]
	ldr	x0, [x28, #2576]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-168]
	adrp	x8, #3518464
	ldr	x0, [x8, #2592]
	sub	x2, x29, #184
	ldr	x21, [sp, #184]
	mov	x1, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	ldr	x1, [sp, #120]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #2576]
	mov	x1, x20
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-208]
	ldr	x0, [x28, #2576]
	adrp	x8, #1650688
	ldr	d9, [x8, #1632]
	mov	x1, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-200]
	ldr	x0, [x28, #2576]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-192]
	adrp	x8, #3518464
	ldr	x0, [x8, #2592]
	sub	x2, x29, #208
	mov	x1, x21
	mov	x22, x21
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	ldr	x1, [sp, #112]
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3518464
	ldr	x0, [x8, #3480]
	ldr	x1, [sp, #408]
	adrp	x2, #3297280  // str "transform.scale"
	add	x2, x2, #2912
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x28, #2576]
	mov	x1, x20
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	ldr	x1, [sp, #400]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x28, #2576]
	ldr	x1, [sp, #384]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	ldr	x1, [sp, #392]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #3518464
	ldr	x0, [x8, #4016]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x21, [sp, #360]
	stp	x21, x24, [x29, #-232]
	stur	x26, [x29, #-216]
	adrp	x8, #3518464
	ldr	x0, [x8, #2592]
	sub	x2, x29, #232
	mov	x1, x22
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	ldr	x1, [sp, #96]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	ldr	d0, [sp, #296]
	fadd	d0, d0, d10
	mov	x0, x23
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #80]
	mov	v0.16b, v15.16b
	bl	imp_objc_msgSend
	mov	x0, x23
	ldp	x1, x2, [sp, #64]
	bl	imp_objc_msgSend
	mov	x0, x23
	ldr	x1, [sp, #56]
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x20, [sp, #368]
	mov	x0, x20
	ldr	x1, [sp, #48]
	mov	x2, x23
	adrp	x3, #3297280  // str "cld.dust"
	add	x3, x3, #3200
	bl	imp_objc_msgSend
	ldp	x1, x0, [sp, #328]
	mov	x2, x20
	bl	imp_objc_msgSend
	fadd	d0, d10, d15
	fcmp	d14, d0
	fcsel	d14, d0, d14, mi
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	d8, [sp, #320]
	ldr	x20, [sp, #376]
	ldr	x21, [sp, #352]
Lcdfd4:
	add	x20, x20, #1
	add	x21, x21, #24
	cmp	x20, x19
	b.lo	Lcd99c
	adrp	x8, #3518464
	ldr	x0, [x8, #2856]
	adrp	x8, #3497984
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x0, [sp, #8]
	bl	imp_free
	ldr	d0, [sp]
	fadd	d0, d14, d0
	adrp	x8, #1646592
	ldr	d1, [x8, #2424]
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	mov	x0, #0
	bl	imp_dispatch_time
	mov	x21, x0
	adrp	x8, #3137536
	ldr	x8, [x8, #768]
	str	x8, [sp, #416]
	adrp	x8, #1646592
	ldr	d0, [x8, #1600]
	adr	x8, #200
	nop
	str	d0, [sp, #424]
	adrp	x9, #3137536
	add	x9, x9, #2368
	stp	x8, x9, [sp, #432]
	ldr	x0, [sp, #336]
	str	x0, [sp, #448]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x1, #3137536
	ldr	x1, [x1, #808]
	add	x2, sp, #416
	mov	x0, x21
	bl	imp_dispatch_after
	ldr	x0, [sp, #448]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldp	x20, x19, [sp, #16]
	b	Lce0a4
Lce08c:
	mov	x0, x24
	bl	imp_free
	b	Lce0a4
Lce098:
	mov	x0, x22
	bl	imp_free
	ldr	x19, [sp, #24]
Lce0a4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #3137536
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lce0fc
	add	sp, sp, #544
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
Lce0fc:
	bl	imp___stack_chk_fail

// @function ce100   
sub_ce100:
	ldr	x0, [x0, #32]
	adrp	x8, #3497984
	ldr	x1, [x8, #192]  // sel removeFromSuperlayer
	b	imp_objc_msgSend

// @function ce110   
sub_ce110:
	stp	d9, d8, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	v8.16b, v0.16b
	bl	imp_CFAbsoluteTimeGetCurrent
	fadd	d0, d0, d8
	adrp	x8, #3551232
	str	d0, [x8, #3960]
	ldp	x29, x30, [sp, #16]
	ldp	d9, d8, [sp], #32
	ret

// @function ce13c   
sub_ce13c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x0, #3551232
	add	x0, x0, #3968
	bl	imp_objc_loadWeakRetained
	ldp	x29, x30, [sp], #16
	b	imp_objc_autoreleaseReturnValue

// @function ce158   
sub_ce158:
	sub	sp, sp, #304
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #3137536
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	sub_3df60
	tbnz	w0, #0, Lce738
	adrp	x0, #2945024
	add	x0, x0, #2065
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #3808]  // sel clientMarkConversationAsRead:sendToServer:
	adr	x2, #1484
	nop
	adrp	x3, #3551232
	add	x3, x3, #3976
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3816]  // sel clientMarkConversationAsRead:tillMessagePullIndex:serverMessageID:sendToServer:
	adr	x2, #1600
	nop
	adrp	x3, #3551232
	add	x3, x3, #3984
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3824]  // sel clientMarkAllConversationsAsReadWithSendToServer:
	adr	x2, #1736
	nop
	adrp	x3, #3551232
	add	x3, x3, #3992
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3832]  // sel clientBatchMarkConversationsAsRead:sendToServer:
	adr	x2, #1824
	nop
	adrp	x3, #3551232
	add	x3, x3, #4000
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3840]  // sel p_clientUpdateReadIndexWithEntry:context:currentReadIndex:currentContentReadIndex:oldFakeUnreadCount:sendToServer:
	adr	x2, #1936
	nop
	adrp	x3, #3551232
	add	x3, x3, #4008
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3848]  // sel p_clientBatchUpdateReadIndexWithUpdate:context:cidToOldFakeUnreadCountMap:sendToServer:
	adr	x2, #2116
	nop
	adrp	x3, #3551232
	add	x3, x3, #4016
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3856]  // sel p_sendBatchMarkReadRequestWithUpdate:context:cidToOldFakeUnreadCountMap:
	adr	x2, #2292
	nop
	adrp	x3, #3551232
	add	x3, x3, #4024
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2094
	bl	imp_objc_getClass
	adrp	x8, #3502080
	ldr	x19, [x8, #3864]  // sel sendInputStatusWithConversationID:inputStatus:
	adr	x2, #2424
	nop
	adrp	x3, #3551232
	add	x3, x3, #4032
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2116
	bl	imp_objc_getClass
	adr	x2, #2508
	nop
	adrp	x3, #3551232
	add	x3, x3, #4040
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2139
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #3872]  // sel p_enableReportOnlineStatus
	adr	x2, #2580
	nop
	adrp	x3, #3551232
	add	x3, x3, #4048
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3880]  // sel p_reportOnlineIfNeededWithScene:
	adr	x2, #2632
	nop
	adrp	x3, #3551232
	add	x3, x3, #4056
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3888]  // sel p_reportActivityStatusIfNeededWithParams:
	adr	x2, #2704
	nop
	adrp	x3, #3551232
	add	x3, x3, #4064
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3896]  // sel p_reportActivityStatusWithParams:
	adr	x2, #2784
	nop
	adrp	x3, #3551232
	add	x3, x3, #4072
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3904]  // sel reportActivityStatusForRegularIfNeeded
	adr	x2, #2864
	nop
	adrp	x3, #3551232
	add	x3, x3, #4080
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3912]  // sel reportActivityStatusForColdLaunchIfNeeded
	adr	x2, #2908
	nop
	adrp	x3, #3551232
	add	x3, x3, #4088
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3920]  // sel reportActivityStatusForSwitchAccountIfNeeded
	adr	x2, #2952
	nop
	adrp	x3, #3555328
	add	x3, x3, #0
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2172
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #3502080
	ldr	x1, [x8, #3928]  // sel requestReportCurrentUserActivityStatusWithType:sceneType:onCompletion:
	adr	x2, #2980
	nop
	adrp	x3, #3555328
	add	x3, x3, #8
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2212
	bl	imp_objc_getClass
	bl	imp_object_getClass
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #3936]  // sel reportStoryViewedWithStoryID:uid:completion:
	adr	x2, #3068
	nop
	adrp	x3, #3555328
	add	x3, x3, #16
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3944]  // sel reportStoryViewedWithStoryID:uid:unlocked:completion:
	adr	x2, #3236
	nop
	adrp	x3, #3555328
	add	x3, x3, #24
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2235
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #3952]  // sel p_shouldReportProfileView
	adr	x2, #3412
	nop
	adrp	x3, #3555328
	add	x3, x3, #32
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3960]  // sel p_shouldReportHasVeiwedProfileForUser:
	adr	x2, #3464
	nop
	adrp	x3, #3555328
	add	x3, x3, #40
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #3968]  // sel reportProfileView
	adr	x2, #3548
	nop
	adrp	x3, #3555328
	add	x3, x3, #48
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2258
	bl	imp_objc_getClass
	bl	imp_object_getClass
	adrp	x8, #3502080
	ldr	x1, [x8, #3976]  // sel p_createIMMessageFromContentDict:msgType:contentPb:scene:isViolatedMessage:isRecalled:
	adr	x2, #3584
	nop
	adrp	x3, #3555328
	add	x3, x3, #56
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2280
	bl	imp_objc_getClass
	adrp	x8, #3502080
	ldr	x1, [x8, #3984]  // sel setRecalled:
	adr	x2, #4256
	nop
	adrp	x3, #3555328
	add	x3, x3, #64
	bl	imp_MSHookMessageEx
	adrp	x19, #2945024
	add	x19, x19, #2293
	mov	x0, x19
	bl	imp_objc_getClass
	adrp	x8, #3502080
	ldr	x1, [x8, #3992]  // sel localMarkMessageAsRecalledWithMessageID:conversationID:recallUID:completion:
	adr	x2, #4440
	nop
	adrp	x3, #3555328
	add	x3, x3, #72
	bl	imp_MSHookMessageEx
	adrp	x0, #2945024
	add	x0, x0, #2311
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #4000]  // sel configWithCellViewModel:
	adr	x2, #5056
	nop
	adrp	x3, #3555328
	add	x3, x3, #80
	bl	imp_MSHookMessageEx
	adrp	x8, #3493888
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #5128
	nop
	adrp	x3, #3555328
	add	x3, x3, #88
	mov	x0, x20
	bl	imp_MSHookMessageEx
	mov	x0, x19
	bl	imp_objc_getClass
	mov	x19, x0
	cmp	x0, #0
	cset	w23, ne
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	adrp	x8, #3293184  // str "permanentlyClearRecalledContentForMessageID:conversationID:"
	add	x8, x8, #3264
	stp	q0, q0, [sp, #32]
	adrp	x9, #3293184  // str "p_permanentlyClearRecalledContentOnWriteQueue:conversationID:"
	add	x9, x9, #3296
	adrp	x10, #3293184  // str "scanAndCleanupRecalledMessages"
	add	x10, x10, #3328
	stp	x8, x9, [sp, #64]
	str	x10, [sp, #80]
	adrp	x8, #3514368
	ldr	x0, [x8, #2592]
	adrp	x8, #3489792
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3489792
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #88
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Lce67c
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
Lce5fc:
	mov	x25, #0
Lce600:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	Lce618
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lce618:
	cbz	x19, Lce64c
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, Lce64c
	bl	imp_method_getTypeEncoding
	cbz	x0, Lce64c
	ldrb	w8, [x0]
	cmp	w8, #118
	b.eq	Lce650
Lce64c:
	mov	w23, #0
Lce650:
	add	x25, x25, #1
	cmp	x25, x22
	b.lo	Lce600
	mov	x2, sp
	add	x3, sp, #88
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, Lce5fc
Lce67c:
	mov	x0, x20
	bl	imp_objc_release
	tbz	w23, #0, Lce6f8
	adrp	x0, #2945024
	add	x0, x0, #2293
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #3502080
	ldr	x1, [x8, #4008]  // sel permanentlyClearRecalledContentForMessageID:conversationID:
	adr	x2, #4856
	nop
	adrp	x3, #3555328
	add	x3, x3, #96
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #4016]  // sel p_permanentlyClearRecalledContentOnWriteQueue:conversationID:
	adr	x2, #5048
	nop
	adrp	x3, #3555328
	add	x3, x3, #104
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #3502080
	ldr	x1, [x8, #4024]  // sel scanAndCleanupRecalledMessages
	adr	x2, #5184
	nop
	adrp	x3, #3555328
	add	x3, x3, #112
	mov	x0, x19
	bl	imp_MSHookMessageEx
	b	Lce714
Lce6f8:
	adrp	x8, #3514368
	ldr	x0, [x8, #2560]
	adrp	x8, #3489792
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3293184  // str "deleted: no recall cleanup to stop in this TikTok"
	add	x2, x2, #3360
	bl	imp_objc_msgSend
Lce714:
	mov	x0, #0
	mov	w1, #37888
	movk	w1, #30517, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #3137536
	ldr	x1, [x1, #808]
	adrp	x2, #3211264
	add	x2, x2, #688
	bl	imp_dispatch_after
Lce738:
	ldur	x8, [x29, #-72]
	adrp	x9, #3137536
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Lce76c
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	add	sp, sp, #304
	ret
Lce76c:
	bl	imp___stack_chk_fail

// @function ce770   
sub_ce770:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x3
	mov	x19, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #3551232
	add	x0, x0, #3968
	mov	x1, x21
	bl	imp_objc_storeWeak
	cbz	w22, Lce7c8
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lce7d0
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfdfc
Lce7c8:
	mov	w3, #0
	b	Lce7d4
Lce7d0:
	mov	w3, #1
Lce7d4:
	adrp	x8, #3551232
	ldr	x8, [x8, #3976]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function ce800   
sub_ce800:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x24, x5
	mov	x19, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x0, #3551232
	add	x0, x0, #3968
	mov	x1, x23
	bl	imp_objc_storeWeak
	cbz	w24, Lce864
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lce86c
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfdfc
Lce864:
	mov	w5, #0
	b	Lce870
Lce86c:
	mov	w5, #1
Lce870:
	adrp	x8, #3551232
	ldr	x8, [x8, #3984]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	mov	x3, x20
	mov	x4, x19
	blr	x8
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function ce8a8   
sub_ce8a8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3551232
	add	x0, x0, #3968
	mov	x1, x20
	bl	imp_objc_storeWeak
	cbz	w21, Lce8f4
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lce8fc
	adrp	x0, #3293184  // str "read all"
	add	x0, x0, #3424
	bl	sub_cfdfc
Lce8f4:
	mov	w2, #0
	b	Lce900
Lce8fc:
	mov	w2, #1
Lce900:
	adrp	x8, #3551232
	ldr	x3, [x8, #3992]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3

// @function ce920   
sub_ce920:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x22, x3
	mov	x19, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #3551232
	add	x0, x0, #3968
	mov	x1, x21
	bl	imp_objc_storeWeak
	cbz	w22, Lce978
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lce980
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfdfc
Lce978:
	mov	w3, #0
	b	Lce984
Lce980:
	mov	w3, #1
Lce984:
	adrp	x8, #3551232
	ldr	x8, [x8, #4000]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function ce9b0   
sub_ce9b0:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x26, x7
	mov	x19, x6
	mov	x20, x5
	mov	x22, x4
	mov	x24, x3
	mov	x23, x1
	mov	x25, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x0, #3551232
	add	x0, x0, #3968
	mov	x1, x25
	bl	imp_objc_storeWeak
	cbz	w26, Lcea2c
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lcea34
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfdfc
Lcea2c:
	mov	w7, #0
	b	Lcea38
Lcea34:
	mov	w7, #1
Lcea38:
	adrp	x8, #3551232
	ldr	x8, [x8, #4008]
	mov	x0, x25
	mov	x1, x23
	mov	x2, x21
	mov	x3, x24
	mov	x4, x22
	mov	x5, x20
	mov	x6, x19
	blr	x8
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_release

// @function cea84   
sub_cea84:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x24, x5
	mov	x23, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #3551232
	add	x0, x0, #3968
	mov	x1, x22
	bl	imp_objc_storeWeak
	cbz	w24, Lceb00
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lceb08
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfdfc
Lceb00:
	mov	w5, #0
	b	Lceb0c
Lceb08:
	mov	w5, #1
Lceb0c:
	adrp	x8, #3551232
	ldr	x8, [x8, #4016]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blr	x8
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function ceb54   
sub_ceb54:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x23, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #3280896  // str "read"
	add	x0, x0, #768
	bl	sub_cfcb0
	cbz	w0, Lcebbc
	adrp	x0, #3293184  // str "read batch"
	add	x0, x0, #3456
	bl	sub_cfdfc
	b	Lcebdc
Lcebbc:
	adrp	x8, #3551232
	ldr	x8, [x8, #4024]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blr	x8
Lcebdc:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function cec04   
sub_cec04:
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
	adrp	x0, #3280896  // str "typing"
	add	x0, x0, #800
	bl	sub_cfcb0
	cbz	w0, Lcec4c
	adrp	x0, #3280896  // str "typing"
	add	x0, x0, #800
	bl	sub_cfdfc
	b	Lcec68
Lcec4c:
	adrp	x8, #3551232
	ldr	x8, [x8, #4032]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
Lcec68:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function cec7c   
sub_cec7c:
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
	adrp	x0, #3280896  // str "typing"
	add	x0, x0, #800
	bl	sub_cfcb0
	cbz	w0, Lcecc4
	adrp	x0, #3280896  // str "typing"
	add	x0, x0, #800
	bl	sub_cfdfc
	b	Lcece0
Lcecc4:
	adrp	x8, #3551232
	ldr	x8, [x8, #4040]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blr	x8
Lcece0:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function cecf4   
sub_cecf4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	tbz	w0, #0, Lced28
	mov	w0, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lced28:
	adrp	x8, #3551232
	ldr	x2, [x8, #4048]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function ced44   
sub_ced44:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	cbz	w0, Lced88
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	sub_cfdfc
Lced88:
	adrp	x8, #3551232
	ldr	x3, [x8, #4056]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3

// @function cedac   
sub_cedac:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	cbz	w0, Lcedf0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfdfc
	b	Lcee08
Lcedf0:
	adrp	x8, #3551232
	ldr	x8, [x8, #4064]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
Lcee08:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function cee1c   
sub_cee1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	cbz	w0, Lcee60
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfdfc
	b	Lcee78
Lcee60:
	adrp	x8, #3551232
	ldr	x8, [x8, #4072]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
Lcee78:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function cee8c   
sub_cee8c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	tbz	w0, #0, Lceebc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lceebc:
	adrp	x8, #3551232
	ldr	x2, [x8, #4080]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function ceed8   
sub_ceed8:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	tbz	w0, #0, Lcef08
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lcef08:
	adrp	x8, #3551232
	ldr	x2, [x8, #4088]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function cef24   
sub_cef24:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	tbz	w0, #0, Lcef54
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lcef54:
	adrp	x8, #3555328
	ldr	x2, [x8]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function cef70   
sub_cef70:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x3
	mov	x21, x2
	mov	x22, x1
	mov	x23, x0
	mov	x0, x4
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3280896  // str "online"
	add	x0, x0, #832
	bl	sub_cfcb0
	cbz	w0, Lcefc0
	adrp	x0, #3293184  // str "online (request)"
	add	x0, x0, #3488
	bl	sub_cfdfc
	b	Lcefe0
Lcefc0:
	adrp	x8, #3555328
	ldr	x8, [x8, #8]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	mov	x3, x20
	mov	x4, x19
	blr	x8
Lcefe0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function ceff8   
sub_ceff8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x22, x4
	mov	x20, x3
	mov	x21, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	sub_df66c
Lcf048:
	adrp	x0, #3276800  // str "story"
	add	x0, x0, #864
	bl	sub_cfcb0
	cbz	w0, Lcf068
	adrp	x0, #3289088  // str "story view"
	add	x0, x0, #3520
	bl	sub_cfdfc
	b	Lcf088
Lcf068:
	adrp	x8, #3551232
	ldr	x8, [x8, #16]
	mov	x0, x23
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x22
	blr	x8
Lcf088:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lcf048

// @function cf0bc   
sub_cf0bc:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x24, x5
	mov	x21, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	sub_df66c
Lcf11c:
	adrp	x0, #3276800  // str "story"
	add	x0, x0, #864
	bl	sub_cfcb0
	cbz	w0, Lcf13c
	adrp	x0, #3289088  // str "story view"
	add	x0, x0, #3520
	bl	sub_cfdfc
	b	Lcf160
Lcf13c:
	adrp	x8, #3551232
	ldr	x8, [x8, #24]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	mov	x5, x24
	blr	x8
Lcf160:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lcf11c

// @function cf19c   
sub_cf19c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3276800  // str "profile"
	add	x0, x0, #896
	bl	sub_cfcb0
	tbz	w0, #0, Lcf1d0
	mov	w0, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
Lcf1d0:
	adrp	x8, #3551232
	ldr	x2, [x8, #32]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function cf1ec   
sub_cf1ec:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #3276800  // str "profile"
	add	x0, x0, #896
	bl	sub_cfcb0
	tbz	w0, #0, Lcf228
	mov	w20, #0
	b	Lcf244
Lcf228:
	adrp	x8, #3551232
	ldr	x8, [x8, #40]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x20, x0
Lcf244:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function cf260   
sub_cf260:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #3276800  // str "profile"
	add	x0, x0, #896
	bl	sub_cfcb0
	cbz	w0, Lcf298
	adrp	x0, #3289088  // str "profile visit"
	add	x0, x0, #3552
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_cfdfc
Lcf298:
	adrp	x8, #3551232
	ldr	x2, [x8, #48]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function cf2b4   
sub_cf2b4:
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x23, x7
	mov	x26, x6
	mov	x21, x5
	mov	x20, x4
	mov	x22, x3
	mov	x24, x1
	mov	x25, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	cbz	w23, Lcf448
	tbnz	w26, #0, Lcf448
	adrp	x8, #3510272
	ldr	x0, [x8, #2568]
	adrp	x8, #3485696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	tbz	w28, #0, Lcf448
	adrp	x8, #3551232
	ldr	x8, [x8, #56]
	mov	x0, x25
	mov	x1, x24
	mov	x2, x19
	mov	x3, x22
	mov	x4, x20
	mov	x5, x21
	mov	w6, #0
	mov	w7, #0
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2584]
	adrp	x8, #3485696
	ldr	x27, [x8, #2928]  // sel class
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #3485696
	ldr	x28, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Lcf484
	adrp	x8, #3485696
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, Lcf484
	mov	x0, x26
	bl	sub_cfeac
	cbz	x26, Lcf484
	cbz	w0, Lcf484
	mov	x0, x26
	bl	sub_d00cc
	cbz	w0, Lcf484
	adrp	x8, #3551232
	ldr	w9, [x8, #128]
	add	w10, w9, #1
	str	w10, [x8, #128]
	cmp	w9, #4
	b.gt	Lcf434
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	str	x22, [sp]
	adrp	x2, #3289088  // str "deleted: kept a message the sender took back (type %lld)"
	add	x2, x2, #3584
	bl	imp_objc_msgSend
Lcf434:
	mov	x0, x26
	bl	sub_d0234
	mov	x0, x26
	bl	imp_objc_retain
	b	Lcf534
Lcf448:
	adrp	x8, #3551232
	ldr	x8, [x8, #56]
	mov	x0, x25
	mov	x1, x24
	mov	x2, x19
	mov	x3, x22
	mov	x4, x20
	mov	x5, x21
	mov	x6, x26
	mov	x7, x23
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	Lcf540
Lcf484:
	adrp	x8, #3551232
	ldr	w9, [x8, #132]
	add	w10, w9, #1
	str	w10, [x8, #132]
	cmp	w9, #4
	b.gt	Lcf500
	adrp	x8, #3510272
	ldr	x8, [x8, #2560]
	str	x8, [sp, #24]
	adrp	x8, #3510272
	ldr	x0, [x8, #2584]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, Lcf4e0
	adrp	x8, #3485696
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	b	Lcf4e4
Lcf4e0:
	mov	x0, #0
Lcf4e4:
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	stp	x22, x0, [sp]
	adrp	x2, #3289088  // str "deleted: no content to keep (type %lld, dict keys %lu)"
	add	x2, x2, #3616
	ldr	x0, [sp, #24]
	bl	imp_objc_msgSend
Lcf500:
	adrp	x8, #3551232
	ldr	x8, [x8, #56]
	mov	x0, x25
	mov	x1, x24
	mov	x2, x19
	mov	x3, x22
	mov	x4, x20
	mov	x5, x21
	mov	w6, #0
	mov	x7, x23
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
Lcf534:
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
Lcf540:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	add	sp, sp, #128
	b	imp_objc_autoreleaseReturnValue

// @function cf57c   
sub_cf57c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	cbz	w2, Lcf638
	adrp	x8, #3510272
	ldr	x0, [x8, #2568]
	adrp	x8, #3485696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, Lcf638
	mov	x0, x20
	bl	sub_d00cc
	cbz	w0, Lcf638
	mov	x0, x20
	bl	sub_cfeac
	cbz	w0, Lcf638
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3289088  // str "deleted: kept a message unsent while the chat was open"
	add	x2, x2, #3808
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	sub_d0234
	adrp	x8, #3551232
	ldr	x3, [x8, #64]
	mov	x0, x20
	mov	x1, x19
	mov	w2, #0
	b	Lcf64c
Lcf638:
	adrp	x8, #3551232
	ldr	x3, [x8, #64]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
Lcf64c:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x3

// @function cf660   
sub_cf660:
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
	mov	x24, x0
	mov	x0, x5
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2568]
	adrp	x8, #3485696
	ldr	x26, [x8, #2720]  // sel shared
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x25
	bl	imp_objc_release
	cbz	w27, Lcf794
	mov	x0, x24
	mov	x1, x23
	mov	w2, #4
	mov	x3, x20
	bl	sub_d0a30
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2928]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3489792
	ldr	x1, [x8, #688]  // sel currentUID
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3485696
	ldr	x28, [x8, #2944]  // sel length
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, Lcf784
	mov	x0, x26
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, Lcf784
	adrp	x8, #3485696
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, Lcf7e0
Lcf784:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
Lcf794:
	adrp	x8, #3551232
	ldr	x8, [x8, #72]
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	mov	x3, x21
	mov	x4, x20
	mov	x5, x19
	blr	x8
Lcf7b8:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	add	sp, sp, #160
	ret
Lcf7e0:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #2
	mov	x3, x22
	bl	sub_d0a30
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x27, x0
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	x0, Lcf860
	adrp	x8, #3133440
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	adrp	x8, #1642496
	ldr	d0, [x8, #1600]
	str	d0, [sp, #32]
	adr	x8, #5000
	nop
	adrp	x9, #3133440
	add	x9, x9, #2368
	stp	x8, x9, [sp, #40]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #56]
	adrp	x0, #3133440
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldr	x0, [sp, #56]
	bl	imp_objc_release
Lcf860:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x8, #3551232
	ldr	w9, [x8, #144]
	add	w10, w9, #1
	str	w10, [x8, #144]
	cmp	w9, #4
	b.gt	Lcf8b0
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3231744  // str "?"
	add	x8, x8, #1152
	cmp	x27, #0
	csel	x8, x8, x27, eq
	adrp	x9, #3485696
	ldr	x1, [x9, #2712]  // sel log:
	stp	x25, x8, [sp]
	adrp	x2, #3289088  // str "deleted: recall by %@ of %@ \u2014 not marked, kept as it was"
	add	x2, x2, #3840
	bl	imp_objc_msgSend
Lcf8b0:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	b	Lcf7b8
	b	Lcf8d8
	b	Lcf8d8
	b	Lcf8d8
Lcf8d8:
	cmp	w1, #1
	b.ne	Lcf8ec
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lcf794
Lcf8ec:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function cf8f4   
sub_cf8f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3551232
	ldr	x8, [x8, #80]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x0, x21
	bl	sub_d0cc0
Lcf938:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	Lcf938

// @function cf958   
sub_cf958:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #3551232
	ldr	x8, [x8, #88]
	blr	x8
	mov	x0, x19
	bl	sub_d0cc0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function cf998   
sub_cf998:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2568]
	adrp	x8, #3485696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, Lcfa48
	adrp	x8, #3551232
	ldr	w9, [x8, #148]
	add	w10, w9, #1
	str	w10, [x8, #148]
	cmp	w9, #2
	b.gt	Lcfa34
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3289088  // str "deleted: TikTok's wipe of a recalled message skipped"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
Lcfa34:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
Lcfa48:
	adrp	x8, #3551232
	ldr	x4, [x8, #96]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x4

// @function cfa74   
sub_cfa74:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2568]
	adrp	x8, #3485696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbz	w24, #0, Lcfaf0
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
Lcfaf0:
	adrp	x8, #3551232
	ldr	x4, [x8, #104]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x4

// @function cfb1c   
sub_cfb1c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2568]
	adrp	x8, #3485696
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.keepDeleted"
	add	x2, x2, #672
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, Lcfbbc
	adrp	x8, #3551232
	ldr	w9, [x8, #152]
	add	w10, w9, #1
	str	w10, [x8, #152]
	cmp	w9, #2
	b.gt	Lcfbac
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #3289088  // str "deleted: TikTok's recalled-message cleanup skipped"
	add	x2, x2, #3968
	bl	imp_objc_msgSend
Lcfbac:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
Lcfbbc:
	adrp	x8, #3551232
	ldr	x2, [x8, #112]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function cfbdc   
sub_cfbdc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x0, #3289088  // str "TTNetworkManager"
	add	x0, x0, #4000
	bl	imp_NSClassFromString
	mov	x19, x0
	adrp	x8, #3497984
	ldr	x21, [x8, #4048]  // sel shareInstance
	adrp	x8, #3485696
	ldr	x20, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, Lcfc38
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	Lcfc3c
Lcfc38:
	mov	x19, #0
Lcfc3c:
	adrp	x0, #3289088  // str "addRequestFilterBlock:"
	add	x0, x0, #4032
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, Lcfc80
	adrp	x2, #3207168
	add	x2, x2, #752
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x2, #3293184  // str "ghost: video-view filter installed"
	add	x2, x2, #96
	b	Lcfc88
Lcfc80:
	adrp	x2, #3289088  // str "ghost: no TTNet request filter \u2014 video views stay visible"
	add	x2, x2, #4064
Lcfc88:
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function cfcb0   
sub_cfcb0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #3547136
	ldr	d1, [x8, #3960]
	fcmp	d0, d1
	b.mi	Lcfdb0
	adrp	x23, #3510272
	ldr	x0, [x23, #2568]
	adrp	x8, #3485696
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #3227648  // str "feature.ghost"
	add	x2, x2, #576
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, Lcfdb0
	ldr	x0, [x23, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #3276800  // str "ghost."
	add	x0, x0, #1152
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, Lcfdb8
	adrp	x8, #3489792
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	b	Lcfdd4
Lcfdb0:
	mov	w21, #0
	b	Lcfddc
Lcfdb8:
	adrp	x8, #3485696
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #3276800  // str "views"
	add	x2, x2, #928
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w21, w0, #0x1
Lcfdd4:
	mov	x0, x20
	bl	imp_objc_release
Lcfddc:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function cfdfc   
sub_cfdfc:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #3551232
	ldr	x0, [x20, #120]
	cbnz	x0, Lcfe50
	adrp	x8, #3510272
	ldr	x0, [x8, #3096]
	adrp	x8, #3489792
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #120]
	str	x0, [x20, #120]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #120]
Lcfe50:
	adrp	x8, #3485696
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, Lcfe98
	ldr	x0, [x20, #120]
	adrp	x8, #3485696
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3510272
	ldr	x0, [x8, #2560]
	adrp	x8, #3485696
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #3289088  // str "ghost: %@ not sent"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
Lcfe98:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function cfeac   
sub_cfeac:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #3133440
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	adrp	x8, #3231744  // str "text"
	add	x8, x8, #1984
	stp	q0, q0, [sp, #48]
	adrp	x9, #3289088  // str "content"
	add	x9, x9, #3648
	adrp	x10, #3289088  // str "contentDict"
	add	x10, x10, #3680
	stp	x8, x9, [sp, #88]
	str	x10, [sp, #104]
	adrp	x8, #3510272
	ldr	x0, [x8, #2592]
	adrp	x8, #3485696
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #88
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #3485696
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #112
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, Ld0068
	ldr	x8, [sp, #32]
	adrp	x9, #3485696
	adrp	x10, #3485696
	ldr	x27, [x8]
	adrp	x8, #3485696
	adrp	x11, #3485696
Lcff70:
	mov	x21, #0
	ldr	x22, [x9, #2928]
	ldr	x23, [x10, #2936]
	ldr	x24, [x8, #2944]
	ldr	x25, [x11, #3520]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
Lcff8c:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	Lcffa4
	mov	x0, x20
	bl	imp_objc_enumerationMutation
Lcffa4:
	ldr	x8, [sp, #24]
	ldr	x1, [x8, x21, lsl #3]
	mov	x0, x19
	bl	sub_d0438
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3510272
	ldr	x0, [x8, #2632]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Lcfff4
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	x0, Ld0070
Lcfff4:
	adrp	x8, #3510272
	ldr	x0, [x8, #2584]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, Ld0028
	mov	x0, x26
	mov	x1, x25
	bl	imp_objc_msgSend
	cbnz	x0, Ld0070
Ld0028:
	mov	x0, x26
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x28, x21
	b.ne	Lcff8c
	add	x2, sp, #16
	add	x3, sp, #112
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #3481600
	adrp	x10, #3481600
	adrp	x8, #3481600
	adrp	x11, #3481600
	cbnz	x0, Lcff70
Ld0068:
	mov	w21, #0
	b	Ld007c
Ld0070:
	mov	x0, x26
	bl	imp_objc_release
	mov	w21, #1
Ld007c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #3129344
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	Ld00c8
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	ret
Ld00c8:
	bl	imp___stack_chk_fail
