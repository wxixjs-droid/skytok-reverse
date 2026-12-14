// @function 143a2c CLDBadgeCard +showList: v24@0:8@16
CLDBadgeCard_class_showList__143a2c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #464
	mov	x0, x2
	adrp	x8, #2658304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L143d4c
	movi	v0.16b, #0
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	adrp	x8, #3035136
	ldr	x0, [x8, #2992]
	adrp	x8, #3014656
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x24
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L143d44
	mov	x25, x0
	str	x21, [sp]
	mov	x20, #0
	ldr	x8, [sp, #144]
	ldr	x21, [x8]
	adrp	x27, #3035136
	adrp	x26, #3014656
	stp	x21, x24, [sp, #8]
L143b08:
	mov	x23, #0
	adrp	x8, #3010560
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x9, [x8, #2936]
	adrp	x8, #3014656
	ldr	x8, [x8, #1520]  // sel activationState
	stp	x8, x9, [sp, #48]
	adrp	x8, #3014656
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #24]
	str	x25, [sp, #40]
L143b38:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L143b50
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L143b50:
	ldr	x8, [sp, #136]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbz	w0, L143c60
	mov	x0, x19
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbnz	x0, L143c60
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x19
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L143c4c
	mov	x19, x0
	ldr	x8, [sp, #80]
	ldr	x24, [x8]
L143bd0:
	mov	x25, #0
	ldr	x27, [x26, #968]
L143bd8:
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L143bf0
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L143bf0:
	ldr	x8, [sp, #72]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L143c20
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L143c20:
	add	x25, x25, #1
	cmp	x25, x19
	b.lo	L143bd8
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x28
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L143bd0
L143c4c:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x21, x24, [sp, #8]
	ldp	x28, x25, [sp, #32]
	adrp	x27, #3035136
L143c60:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L143b38
	add	x2, sp, #128
	sub	x3, x29, #224
	mov	x0, x24
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L143b08
	mov	x0, x24
	bl	imp_objc_release
	ldr	x21, [sp]
	cbz	x20, L143d4c
	adrp	x8, #3035136
	ldr	x0, [x8, #3152]
	adrp	x8, #3010560
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3039232
	ldr	x0, [x8, #168]
	bl	imp_objc_alloc
	mov	x19, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #3022848
	ldr	x1, [x8, #2128]  // sel initWithDefs:frame:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #3014656
	ldr	x1, [x8, #1232]  // sel layoutIfNeeded
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #3022848
	ldr	x1, [x8, #2136]  // sel present
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	b	L143d48
L143d44:
	mov	x0, x24
L143d48:
	bl	imp_objc_release
L143d4c:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2658304
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L143d8c
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L143d8c:
	bl	imp___stack_chk_fail

// @function 143d90 CLDBadgeCard +showBadges:startingAt: v32@0:8@16Q24
CLDBadgeCard_class_showBadges_startingAt__143d90:
	stp	d9, d8, [sp, #-112]!
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	sub	sp, sp, #560
	mov	x20, x3
	mov	x0, x2
	adrp	x8, #2658304
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #3010560
	ldr	x21, [x8, #3520]  // sel count
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	x0, L144124
	add	x22, sp, #208
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	sub	x8, x0, #1
	cmp	x8, x20
	csel	x2, x20, x8, hi
	adrp	x8, #3010560
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-128]
	adrp	x8, #3035136
	ldr	x0, [x8, #2592]
	adrp	x8, #3010560
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #128
	mov	w3, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [x22, #32]
	stp	q0, q0, [x22]
	adrp	x8, #3035136
	ldr	x0, [x8, #2992]
	adrp	x8, #3014656
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #256
	mov	x0, x24
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L14412c
	mov	x25, x0
	str	x21, [sp, #8]
	mov	x20, #0
	ldr	x8, [sp, #224]
	ldr	x21, [x8]
	adrp	x27, #3035136
	adrp	x26, #3014656
	stp	x21, x24, [sp, #16]
L143eec:
	mov	x23, #0
	adrp	x8, #3010560
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x9, [x8, #2936]
	adrp	x8, #3014656
	ldr	x8, [x8, #1520]  // sel activationState
	stp	x8, x9, [sp, #56]
	adrp	x8, #3014656
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #32]
	str	x25, [sp, #48]
L143f1c:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L143f34
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L143f34:
	ldr	x8, [sp, #216]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x27, #3000]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	cbz	w0, L144044
	mov	x0, x19
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	cbnz	x0, L144044
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x19
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L144030
	mov	x19, x0
	ldr	x8, [sp, #160]
	ldr	x24, [x8]
L143fb4:
	mov	x25, #0
	ldr	x27, [x26, #968]
L143fbc:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L143fd4
	mov	x0, x28
	bl	imp_objc_enumerationMutation
L143fd4:
	ldr	x8, [sp, #152]
	ldr	x21, [x8, x25, lsl #3]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L144004
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
L144004:
	add	x25, x25, #1
	cmp	x25, x19
	b.lo	L143fbc
	add	x2, sp, #144
	add	x3, sp, #272
	mov	x0, x28
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L143fb4
L144030:
	mov	x0, x28
	bl	imp_objc_release
	ldp	x21, x24, [sp, #16]
	ldp	x28, x25, [sp, #40]
	adrp	x27, #3031040
L144044:
	add	x23, x23, #1
	cmp	x23, x25
	b.lo	L143f1c
	add	x2, sp, #208
	sub	x3, x29, #256
	mov	x0, x24
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L143eec
	mov	x0, x24
	bl	imp_objc_release
	cbz	x20, L144610
	adrp	x8, #3006464
	ldr	x1, [x8, #3560]  // sel firstObject
	ldr	x0, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #3031040
	ldr	x0, [x8, #2648]
	adrp	x8, #3006464
	ldr	x25, [x8, #3184]  // sel new
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x1, x21
	bl	sub_13e374
	adrp	x8, #3006464
	ldr	x1, [x8, #3592]  // sel image
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x26, #3031040
	adrp	x28, #3010560
	str	x19, [sp, #56]
	cbz	x0, L144100
	adrp	x8, #3010560
	ldr	x1, [x8, #256]  // sel tag
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #2
	b.ne	L144138
L144100:
	adrp	x8, #3018752
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	b	L1442c8
L144124:
	mov	x21, x19
	b	L144614
L14412c:
	mov	x0, x24
	bl	imp_objc_release
	b	L144614
L144138:
	mov	x27, #4636455816377925632
	fmov	d8, x27
	mov	x0, x21
	mov	v0.16b, v8.16b
	bl	sub_13d1e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x0, #0
	csel	x0, x24, x0, eq
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [x26, #2640]
	adrp	x8, #3010560
	ldr	x1, [x8, #2672]  // sel c1
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x24, [x28, #2680]
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x26, [x26, #2640]
	adrp	x8, #3018752
	ldr	x1, [x8, #1800]  // sel c2
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3031040
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #3010560
	ldr	x1, [x8, #3672]  // sel initWithSize:
	mov	v0.16b, v8.16b
	mov	v1.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2654208
	ldr	x8, [x8, #760]
	str	x8, [sp, #72]
	adrp	x8, #1163264
	ldr	d0, [x8, #1776]
	str	d0, [sp, #80]
	adr	x8, #1092
	nop
	adrp	x9, #2732032
	add	x9, x9, #816
	stp	x8, x9, [sp, #88]
	dup	v0.2d, x27
	stur	q0, [sp, #128]
	stp	x23, x19, [sp, #104]
	str	x24, [sp, #120]
	adrp	x8, #3010560
	ldr	x23, [x8, #744]  // sel imageWithActions:
	mov	x0, x24
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #72
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #3018752
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L1442c8:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #3031040
	ldr	x0, [x8, #2784]
	adrp	x8, #3006464
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #3010560
	ldr	x26, [x8, #2656]  // sel grantedAt
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	adrp	x22, #3006464
	cbz	x19, L14443c
	adrp	x8, #3031040
	ldr	x0, [x8, #2864]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #3031040
	ldr	x0, [x8, #3392]
	adrp	x8, #3014656
	ldr	x1, [x8, #120]  // sel localeWithLocaleIdentifier:
	adrp	x2, #2764800  // str "ru_RU"
	add	x2, x2, #3008
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #128]  // sel setLocale:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #3010560
	ldr	x1, [x8, #296]  // sel setDateFormat:
	adrp	x2, #2830336  // str "d MMMM yyyy"
	add	x2, x2, #2176
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x0, #2830336  // str "\u0412\u044b\u0434\u0430\u043d: "
	add	x0, x0, #2400
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #344]  // sel stringFromDate:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	mov	x0, x19
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x28
	mov	x28, x0
	ldr	x1, [x22, #3936]
	mov	x0, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x28, x23
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x23, #3031040
	b	L14447c
L14443c:
	adrp	x8, #3018752
	ldr	x1, [x8, #712]  // sel external
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x23, #3031040
	cbz	w0, L144484
	adrp	x0, #2830336  // str "\u0417\u043d\u0430\u0447\u043e\u043a \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043c\u043e\u0434\u0430"
	add	x0, x0, #2240
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [x22, #3936]
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
L14447c:
	mov	x0, x25
	bl	imp_objc_release
L144484:
	adrp	x8, #3010560
	ldr	x1, [x8, #2464]  // sel bid
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	adrp	x2, #2785280  // str "supporter"
	add	x2, x2, #1088
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	w25, L1444f4
	adrp	x0, #2830336  // str "\u0412\u043c\u0435\u0441\u0442\u0435 \u0441 \u043d\u0438\u043c \u2014 \u0440\u0430\u043c\u043a\u0430 \u00ab\u0410\u043d\u0433\u0435\u043b\u044c\u0441\u043a\u043e\u0435 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435\u00bb."
	add	x0, x0, #2432
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [x22, #3936]
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
L1444f4:
	adrp	x8, #3031040
	ldr	x25, [x8, #3552]
	ldr	x19, [x23, #2640]
	adrp	x8, #3010560
	ldr	x1, [x8, #2672]  // sel c1
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x28, #2680]
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #3010560
	ldr	x1, [x8, #2504]  // sel title
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #3010560
	ldr	x28, [x8, #2664]  // sel desc
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #3006464
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L144588
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	b	L144594
L144588:
	adrp	x0, #2830336  // str "\u041a\u0430\u0441\u0442\u043e\u043c\u043d\u044b\u0439 \u0431\u0435\u0439\u0434\u0436 SkyTok."
	add	x0, x0, #2336
	bl	sub_38ac0
L144594:
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #3014656
	ldr	x1, [x8, #1328]  // sel showWithIcon:tint:title:body:details:
	mov	x0, x25
	ldr	x23, [sp, #64]
	mov	x2, x23
	mov	x3, x26
	mov	x4, x27
	mov	x5, x28
	mov	x6, x24
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L144610:
	ldr	x21, [sp, #8]
L144614:
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #2654208
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L144658
	add	sp, sp, #560
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	d9, d8, [sp], #112
	ret
L144658:
	bl	imp___stack_chk_fail
