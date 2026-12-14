// @function 180528   
sub_180528:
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
	adrp	x8, #2760704
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 180578   
sub_180578:
	sub	sp, sp, #128
	stp	x24, x23, [sp, #64]
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	tbnz	x1, #63, L180670
	mov	x19, x2
	mov	x21, x1
	mov	x20, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2760704
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, x21
	b.le	L180670
	ldr	x0, [x20, #32]
	adrp	x8, #2760704
	ldr	x22, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, #40]
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x20, [x20, #48]
	adrp	x8, #2408448
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #917560
	adr	x8, #124
	nop
	adrp	x9, #2490368
	add	x9, x9, #1552
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	strb	w19, [sp, #56]
	stp	x23, x0, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x21, x0
	add	x1, sp, #8
	mov	x0, x20
	bl	sub_17f1f8
	bl	sub_179c90
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L180670:
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	add	sp, sp, #128
	ret

// @function 180688   
sub_180688:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2764800
	ldr	x23, [x8, #680]  // sel mutableCopy
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2764800
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2600960  // str "members"
	add	x2, x2, #1408
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2785280
	ldr	x0, [x8, #2592]
	adrp	x8, #2760704
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2760704
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L18075c
	adrp	x2, #2600960  // str "members"
	add	x2, x2, #1408
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	bl	imp_objc_release
	b	L180774
L18075c:
	adrp	x8, #2408448
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
L180774:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #2600960  // str "names"
	add	x2, x2, #1440
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2785280
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L1807f8
	adrp	x2, #2600960  // str "names"
	add	x2, x2, #1440
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	b	L180810
L1807f8:
	adrp	x8, #2408448
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
L180810:
	mov	x0, x27
	bl	imp_objc_release
	ldrb	w8, [x21, #48]
	adrp	x24, #2764800
	cbz	w8, L180868
	ldr	x2, [x21, #32]
	adrp	x8, #2760704
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L180860
	ldr	x2, [x21, #32]
	adrp	x8, #2760704
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldp	x3, x2, [x21, #32]
	ldr	x1, [x24, #656]
	mov	x0, x23
	bl	imp_objc_msgSend
L180860:
	ldrb	w8, [x21, #48]
	cbnz	w8, L180890
L180868:
	ldr	x2, [x21, #32]
	adrp	x8, #2764800
	ldr	x1, [x8, #3776]  // sel removeObject:
	mov	x0, x22
	bl	imp_objc_msgSend
	ldr	x2, [x21, #32]
	adrp	x8, #2764800
	ldr	x1, [x8, #1048]  // sel removeObjectForKey:
	mov	x0, x23
	bl	imp_objc_msgSend
L180890:
	ldr	x21, [x24, #656]
	adrp	x3, #2600960  // str "members"
	add	x3, x3, #1408
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x3, #2600960  // str "names"
	add	x3, x3, #1440
	mov	x0, x20
	mov	x1, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue

// @function 1808fc   
sub_1808fc:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #768
	adrp	x8, #2408448
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2785280
	ldr	x0, [x8, #2784]
	adrp	x8, #2760704
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]
	adrp	x1, #2600960  // str "peerID"
	add	x1, x1, #1984
	mov	x0, x22
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2785280
	ldr	x0, [x8, #2632]
	adrp	x8, #2760704
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2760704
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	adrp	x27, #2760704
	str	x22, [sp]
	cbz	w0, L1809c0
	adrp	x8, #2760704
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x26
	bl	imp_objc_msgSend
	cbnz	x0, L180b2c
L1809c0:
	adrp	x1, #2584576  // str "peerUser"
	add	x1, x1, #3936
	mov	x0, x22
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	adrp	x8, #2510848  // str "userID"
	add	x8, x8, #1760
	adrp	x9, #2506752  // str "uid"
	add	x9, x9, #2048
	stp	x8, x9, [x29, #-240]
	adrp	x8, #2785280
	ldr	x0, [x8, #2592]
	adrp	x8, #2760704
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #240
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [x27, #2776]
	add	x2, sp, #224
	sub	x3, x29, #224
	mov	x24, x1
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L180b14
	str	x26, [sp, #8]
	ldr	x8, [sp, #240]
	ldr	x27, [x8]
L180a4c:
	mov	x28, #0
	adrp	x8, #2760704
	ldr	x26, [x8, #2944]  // sel length
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L180a60:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L180a78
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L180a78:
	ldr	x8, [sp, #232]
	ldr	x1, [x8, x28, lsl #3]
	mov	x0, x19
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2785280
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L180ac8
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	cbnz	x0, L180b00
L180ac8:
	mov	x0, x25
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x22, x28
	b.ne	L180a60
	add	x2, sp, #224
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x24
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L180a4c
	ldr	x25, [sp, #8]
	b	L180b08
L180b00:
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L180b08:
	ldr	x22, [sp]
	adrp	x27, #2760704
	b	L180b18
L180b14:
	mov	x25, x26
L180b18:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x26, x25
L180b2c:
	adrp	x8, #2785280
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L180b78
	adrp	x8, #2760704
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x26
	bl	imp_objc_msgSend
	cbz	x0, L180b78
	adrp	x8, #2760704
	ldr	x1, [x8, #3936]  // sel addObject:
	ldr	x0, [sp, #48]
	mov	x2, x26
	bl	imp_objc_msgSend
L180b78:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	adrp	x1, #2580480  // str "conversation"
	add	x1, x1, #448
	mov	x0, x22
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x28, #2785280
	adrp	x24, #2764800
	cbz	x0, L180bb8
	mov	w25, #0
	mov	x20, x19
	b	L180bd4
L180bb8:
	ldr	x0, [x28, #3320]
	ldr	x1, [x24, #3832]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	w25, #1
L180bd4:
	str	x20, [sp, #464]
	cbz	x22, L180be4
	mov	w24, #0
	b	L180c00
L180be4:
	ldr	x0, [x28, #3320]
	ldr	x1, [x24, #3832]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	w24, #1
L180c00:
	str	x26, [sp, #8]
	str	x22, [sp, #472]
	adrp	x8, #2785280
	ldr	x0, [x8, #2592]
	adrp	x8, #2760704
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #464
	str	x1, [sp, #56]
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	cbz	w24, L180c40
	mov	x0, x22
	bl	imp_objc_release
L180c40:
	cbz	w25, L180c4c
	mov	x0, x20
	bl	imp_objc_release
L180c4c:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x27, #2776]
	add	x2, sp, #160
	add	x3, sp, #480
	ldr	x0, [sp, #40]
	str	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	cbz	x0, L180ec0
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	str	x8, [sp, #64]
L180c84:
	mov	x27, #0
	adrp	x8, #2764800
	ldr	x8, [x8, #3832]  // sel null
	str	x8, [sp, #72]
	adrp	x8, #2760704
	ldr	x9, [x8, #3912]  // sel stringByAppendingString:
	nop
	ldr	x8, [x8, #3928]
	stp	x8, x9, [sp, #24]
	adrp	x8, #2760704
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #16]
L180cb4:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	ldr	x9, [sp, #64]
	cmp	x8, x9
	b.eq	L180cd0
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L180cd0:
	ldr	x8, [sp, #168]
	ldr	x20, [x8, x27, lsl #3]
	ldr	x0, [x28, #3320]
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x20, x22
	b.eq	L180e90
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	adrp	x8, #2600960  // str "conversationID"
	add	x9, x8, #2016
	nop
	add	x8, x8, #2048
	stp	x9, x8, [sp, #296]
	adrp	x8, #2600960  // str "conversationIdentifier"
	add	x9, x8, #2080
	nop
	add	x8, x8, #2112
	stp	x9, x8, [sp, #312]
	adrp	x8, #2600960  // str "conversationShortID"
	add	x8, x8, #2144
	str	x8, [sp, #328]
	adrp	x8, #2785280
	ldr	x0, [x8, #2592]
	add	x2, sp, #296
	ldr	x1, [sp, #56]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x2, sp, #96
	add	x3, sp, #336
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L180e84
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
L180d80:
	mov	x26, #0
	adrp	x8, #2760704
	ldr	x28, [x8, #2944]  // sel length
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L180d94:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L180dac
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L180dac:
	ldr	x8, [sp, #104]
	ldr	x1, [x8, x26, lsl #3]
	mov	x0, x20
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2785280
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L180dfc
	mov	x0, x25
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L180e30
L180dfc:
	mov	x0, x25
	bl	imp_objc_release
	add	x26, x26, #1
	cmp	x24, x26
	b.ne	L180d94
	add	x2, sp, #96
	add	x3, sp, #336
	mov	x0, x22
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L180d80
	b	L180e84
L180e30:
	adrp	x0, #2600960  // str "c:"
	add	x0, x0, #2176
	ldr	x1, [sp, #32]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #24]
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L180e74
	ldr	x0, [sp, #48]
	ldr	x1, [sp, #16]
	mov	x2, x20
	bl	imp_objc_msgSend
L180e74:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L180e84:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x28, #2785280
L180e90:
	add	x27, x27, #1
	ldr	x8, [sp, #80]
	cmp	x27, x8
	b.lo	L180cb4
	add	x2, sp, #160
	add	x3, sp, #480
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #80]
	cbnz	x0, L180c84
L180ec0:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2408448
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L180f14
	ldr	x0, [sp, #48]
	add	sp, sp, #768
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L180f14:
	bl	imp___stack_chk_fail

// @function 180f18   
sub_180f18:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #528
	mov	x20, x1
	adrp	x8, #2408448
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x0, L181498
	adrp	x19, #5013504
	ldr	x0, [x19, #992]
	cbnz	x0, L180fd0
	adrp	x8, #2785280
	ldr	x0, [x8, #2912]
	adrp	x8, #2764800
	ldr	x1, [x8, #632]  // sel dictionary
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #992]
	str	x0, [x19, #992]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x0, [x8, #2784]
	adrp	x8, #2760704
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #5013504
	ldr	x8, [x9, #1000]
	str	x0, [x9, #1000]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #992]
L180fd0:
	adrp	x8, #2764800
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L181498
	stp	x20, x28, [sp, #8]
	adrp	x1, #2584576  // str "peerUser"
	add	x1, x1, #3936
	mov	x0, x28
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2596864  // str "customName"
	add	x8, x8, #2208
	adrp	x9, #2580480  // str "imDisplayName"
	add	x9, x9, #3872
	stp	x8, x9, [x29, #-256]
	adrp	x8, #2531328  // str "nickname"
	add	x8, x8, #3136
	adrp	x9, #2596864  // str "contactName"
	add	x9, x9, #2240
	stp	x8, x9, [x29, #-240]
	adrp	x8, #2781184
	ldr	x0, [x8, #2592]
	adrp	x8, #2756608
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	str	x1, [sp]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x19, #2781184
	cbz	x0, L181158
	ldr	x8, [sp, #112]
	ldr	x26, [x8]
L1810a0:
	mov	x23, #0
	adrp	x8, #2756608
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	nop
	ldr	x28, [x8, #2944]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L1810c4:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1810dc
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1810dc:
	ldr	x8, [sp, #104]
	ldr	x1, [x8, x23, lsl #3]
	mov	x0, x21
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L181128
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L181168
L181128:
	mov	x0, x22
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x20, x23
	b.ne	L1810c4
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x27
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1810a0
L181158:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x28, [sp, #16]
	b	L181178
L181168:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x28, [sp, #16]
	cbnz	x22, L1812f4
L181178:
	adrp	x1, #2576384  // str "conversation"
	add	x1, x1, #448
	mov	x0, x28
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #2523136  // str "title"
	add	x8, x8, #4000
	adrp	x9, #2510848  // str "name"
	add	x9, x9, #1792
	stp	x9, x8, [sp, #200]
	adrp	x8, #2596864  // str "displayName"
	add	x8, x8, #2272
	str	x8, [sp, #216]
	adrp	x8, #2781184
	ldr	x0, [x8, #2592]
	add	x2, sp, #200
	ldr	x1, [sp]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #32
	add	x3, sp, #224
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1812d0
	str	x21, [sp]
	ldr	x8, [sp, #48]
	ldr	x23, [x8]
L181208:
	mov	x20, #0
	adrp	x8, #2756608
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	nop
	ldr	x28, [x8, #2944]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L18122c:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L181244
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L181244:
	ldr	x8, [sp, #40]
	ldr	x1, [x8, x20, lsl #3]
	mov	x0, x27
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x19, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L181290
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	cbnz	x0, L1812c4
L181290:
	mov	x0, x22
	bl	imp_objc_release
	add	x20, x20, #1
	cmp	x21, x20
	b.ne	L18122c
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x0, x26
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L181208
	mov	x22, #0
L1812c4:
	ldr	x28, [sp, #16]
	ldr	x21, [sp]
	b	L1812e4
L1812d0:
	mov	x22, #0
	adrp	x8, #2756608
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
L1812e4:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L1812f4:
	adrp	x1, #2596864  // str "avatarURLList"
	add	x1, x1, #2304
	mov	x0, x21
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2781184
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L181390
	adrp	x8, #2756608
	ldr	x27, [x8, #3560]  // sel firstObject
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x19, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L18139c
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L1813a0
L181390:
	mov	x24, #0
	ldr	x20, [sp, #8]
	b	L1813ac
L18139c:
	mov	x24, #0
L1813a0:
	ldr	x20, [sp, #8]
	mov	x0, x26
	bl	imp_objc_release
L1813ac:
	adrp	x8, #2510848  // str "name"
	add	x8, x8, #1792
	str	x8, [sp, #168]
	cbz	x22, L1813c8
	mov	w19, #0
	mov	x25, x22
	b	L1813e4
L1813c8:
	adrp	x0, #2596864  // str "\u0427\u0430\u0442"
	add	x0, x0, #1856
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	w19, #1
L1813e4:
	adrp	x8, #2568192  // str "avatar"
	add	x8, x8, #832
	stp	x8, x25, [sp, #176]
	adrp	x8, #2498560  // str ""
	add	x8, x8, #2368
	cmp	x24, #0
	csel	x8, x8, x24, eq
	str	x8, [sp, #192]
	adrp	x8, #2781184
	ldr	x0, [x8, #2584]
	adrp	x8, #2756608
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #184
	add	x3, sp, #168
	mov	w4, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #5009408
	ldr	x0, [x8, #992]
	adrp	x8, #2760704
	ldr	x1, [x8, #656]  // sel setObject:forKeyedSubscript:
	mov	x2, x26
	mov	x3, x20
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	cbz	w19, L181460
	mov	x0, x25
	bl	imp_objc_release
L181460:
	adrp	x8, #5009408
	ldr	x0, [x8, #1000]
	adrp	x8, #2756608
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L181498:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2404352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1814e0
	add	sp, sp, #528
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1814e0:
	bl	imp___stack_chk_fail

// @function 1814e4   
sub_1814e4:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #496
	adrp	x8, #2404352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	adrp	x1, #2580480  // str "peerUser"
	add	x1, x1, #3936
	str	x0, [sp, #8]
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x8, #2596864  // str "customName"
	add	x8, x8, #2208
	adrp	x9, #2580480  // str "imDisplayName"
	add	x9, x9, #3872
	stp	x8, x9, [x29, #-256]
	adrp	x8, #2531328  // str "nickname"
	add	x8, x8, #3136
	adrp	x9, #2596864  // str "contactName"
	add	x9, x9, #2240
	stp	x8, x9, [x29, #-240]
	adrp	x8, #2781184
	ldr	x0, [x8, #2592]
	adrp	x8, #2756608
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	str	x1, [sp, #24]
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L181684
	ldr	x8, [sp, #112]
	ldr	x28, [x8]
	adrp	x8, #2756608
	adrp	x9, #2756608
	adrp	x10, #2756608
	adrp	x19, #2781184
L1815cc:
	mov	x23, #0
	ldr	x25, [x8, #2928]
	ldr	x26, [x9, #2936]
	ldr	x27, [x10, #2944]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L1815e4:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1815fc
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L1815fc:
	ldr	x8, [sp, #104]
	ldr	x1, [x8, x23, lsl #3]
	mov	x0, x20
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x19, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L181648
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, L1817e8
L181648:
	mov	x0, x24
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x22, x23
	b.ne	L1815e4
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x21
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2756608
	adrp	x9, #2756608
	adrp	x10, #2756608
	cbnz	x0, L1815cc
L181684:
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #2576384  // str "conversation"
	add	x1, x1, #448
	ldr	x0, [sp, #8]
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	adrp	x8, #2510848  // str "name"
	add	x8, x8, #1792
	adrp	x9, #2523136  // str "title"
	add	x9, x9, #4000
	stp	x8, x9, [sp, #168]
	adrp	x8, #2596864  // str "displayName"
	add	x8, x8, #2272
	str	x8, [sp, #184]
	adrp	x8, #2781184
	ldr	x0, [x8, #2592]
	add	x2, sp, #168
	ldr	x1, [sp, #24]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #32
	add	x3, sp, #192
	str	x0, [sp, #24]
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1817dc
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x8, #2756608
	adrp	x9, #2756608
	adrp	x10, #2756608
	adrp	x28, #2781184
L181728:
	mov	x22, #0
	ldr	x25, [x8, #2928]
	ldr	x26, [x9, #2936]
	ldr	x27, [x10, #2944]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L181740:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L181758
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L181758:
	ldr	x8, [sp, #40]
	ldr	x1, [x8, x22, lsl #3]
	mov	x0, x21
	bl	sub_181aa4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x28, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L1817a4
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	cbnz	x0, L1817e0
L1817a4:
	mov	x0, x24
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	L181740
	add	x2, sp, #32
	add	x3, sp, #192
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2756608
	adrp	x9, #2756608
	adrp	x10, #2756608
	cbnz	x0, L181728
L1817dc:
	mov	x24, #0
L1817e0:
	ldr	x0, [sp, #24]
	bl	imp_objc_release
L1817e8:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2404352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18183c
	mov	x0, x24
	add	sp, sp, #496
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L18183c:
	bl	imp___stack_chk_fail

// @function 181840   
sub_181840:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	mov	x20, x2
	mov	x21, x1
	adrp	x8, #2404352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	sub_181e64
	tbz	w0, #0, L1818a4
	mov	w24, #1
	b	L181a54
L1818a4:
	mov	x0, x20
	bl	sub_181fc8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L181a1c
	mov	x0, x19
	bl	sub_17e8dc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2760704
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2596864  // str "names"
	add	x2, x2, #1440
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2781184
	ldr	x0, [x8, #2584]
	adrp	x8, #2756608
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L181a24
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2764800
	ldr	x1, [x8, #32]  // sel allValues
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L181a38
	stp	x22, x20, [sp, #8]
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	adrp	x8, #2756608
	adrp	x24, #2498560  // str ""
	add	x24, x24, #2368
L181984:
	mov	x22, #0
	ldr	x25, [x8, #3512]
	cmp	x0, #1
	csinc	x20, x0, xzr, hi
L181994:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L1819ac
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1819ac:
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x22, lsl #3]
	bl	sub_181fc8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x0, #0
	csel	x2, x24, x0, eq
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w27, #0, L181a2c
	add	x22, x22, #1
	cmp	x20, x22
	b.ne	L181994
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2756608
	cbnz	x0, L181984
	mov	w24, #0
	b	L181a30
L181a1c:
	mov	w24, #0
	b	L181a4c
L181a24:
	mov	w24, #0
	b	L181a44
L181a2c:
	mov	w24, #1
L181a30:
	ldp	x22, x20, [sp, #8]
	b	L181a3c
L181a38:
	mov	w24, #0
L181a3c:
	mov	x0, x23
	bl	imp_objc_release
L181a44:
	mov	x0, x22
	bl	imp_objc_release
L181a4c:
	mov	x0, x21
	bl	imp_objc_release
L181a54:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2404352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L181aa0
	mov	x0, x24
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	ret
L181aa0:
	bl	imp___stack_chk_fail

// @function 181aa4   
sub_181aa4:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	mov	x20, x1
	adrp	x8, #2404352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L181d14
	adrp	x8, #2756608
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	x0, L181d14
	adrp	x8, #2781184
	ldr	x0, [x8, #2584]
	adrp	x8, #2756608
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L181b4c
	adrp	x8, #2756608
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L181db0
L181b4c:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x21, x0
	bl	imp_class_isMetaClass
	cbz	w0, L181b7c
	mov	x0, x19
	mov	x1, x22
	bl	imp_class_getClassMethod
	b	L181b88
L181b7c:
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
L181b88:
	mov	x23, x0
	cbz	x0, L181bf0
	mov	x0, x23
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L181d14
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
L181bcc:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L181d20
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L181d1c
	add	x8, x8, #1
	b	L181bcc
L181bf0:
	mov	x0, x21
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L181d14
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2756608
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2502656  // str "_"
	add	x0, x0, #416
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x0, x20, [sp, #64]
	adrp	x8, #2781184
	ldr	x0, [x8, #2592]
	adrp	x8, #2756608
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2756608
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L181d0c
	ldr	x8, [sp, #16]
	ldr	x26, [x8]
	adrp	x8, #2760704
L181c90:
	mov	x28, #0
	ldr	x24, [x8, #360]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L181ca0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L181cb8
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L181cb8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x28, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x21
	bl	imp_class_getInstanceVariable
	mov	x25, x0
	cbnz	x0, L181d38
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	L181ca0
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2760704
	cbnz	x0, L181c90
L181d0c:
	mov	x0, x22
	bl	imp_objc_release
L181d14:
	mov	x21, #0
	b	L181db8
L181d1c:
	cbz	x12, L181d28
L181d20:
	cmp	w11, #35
	b.ne	L181d6c
L181d28:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	b	L181dac
L181d38:
	mov	x0, x25
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L181e04
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L181e04
	mov	x0, x19
	mov	x1, x25
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	L181e08
L181d6c:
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
	b.eq	L181d14
	adrp	x8, #2760704
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
L181dac:
	mov	x29, x29
L181db0:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L181db8:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2404352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L181e14
	mov	x0, x21
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L181e04:
	mov	x21, #0
L181e08:
	mov	x0, x22
	bl	imp_objc_release
	b	L181db8
L181e14:
	bl	imp___stack_chk_fail
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
	b	L181e40
L181e40:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L181e5c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L181d14
L181e5c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 181e64   
sub_181e64:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x19, x0
	adrp	x8, #2404352
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	sub_179e94
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2756608
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L181f64
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
	adrp	x24, #2756608
L181efc:
	mov	x25, #0
	ldr	x22, [x24, #3928]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L181f0c:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L181f24
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L181f24:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x25, lsl #3]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	tbnz	w0, #0, L181f6c
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L181f0c
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L181efc
L181f64:
	mov	w21, #0
	b	L181f70
L181f6c:
	mov	w21, #1
L181f70:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2404352
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L181fc4
	mov	x0, x21
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L181fc4:
	bl	imp___stack_chk_fail

// @function 181fc8   
sub_181fc8:
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2781184
	ldr	x0, [x8, #2632]
	adrp	x8, #2756608
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L18214c
	adrp	x8, #2777088
	ldr	x0, [x8, #2880]
	adrp	x8, #2756608
	ldr	x1, [x8, #384]  // sel string
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2752512
	ldr	x20, [x8, #2944]  // sel length
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #910820
	adr	x8, #276
	nop
	adrp	x9, #2478080
	add	x9, x9, #1104
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x21, [sp, #40]
	adrp	x8, #2768896
	ldr	x23, [x8, #2416]  // sel enumerateSubstringsInRange:options:usingBlock:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x5, sp, #8
	mov	x0, x19
	mov	x1, x23
	mov	x2, #0
	mov	x3, x22
	mov	w4, #2
	bl	imp_objc_msgSend
	adrp	x8, #2777088
	ldr	x0, [x8, #2736]
	adrp	x8, #2752512
	ldr	x1, [x8, #3680]  // sel whitespaceAndNewlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2756608
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #1
	csel	x0, x24, xzr, hi
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L182150
L18214c:
	mov	x20, #0
L182150:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	add	sp, sp, #112
	b	imp_objc_autoreleaseReturnValue

// @function 182174   
sub_182174:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2760704
	ldr	x1, [x8, #600]  // sel characterAtIndex:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	w8, #-8234
	add	w8, w0, w8
	cmp	w8, #63
	mov	w9, #1
	lsl	x8, x9, x8
	and	x8, x8, #0xf000000000000007
	ccmp	x8, #0, #4, ls
	mov	w8, #-8206
	add	w8, w0, w8
	ccmp	w8, #2, #0, eq
	mov	w8, #65279
	ccmp	w0, w8, #4, hs
	b.ne	L1821e4
L1821d4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L1821e4:
	ldr	x0, [x20, #32]
	adrp	x8, #2756608
	ldr	x1, [x8, #1424]  // sel appendString:
	mov	x2, x19
	bl	imp_objc_msgSend
	b	L1821d4

// @function 1821fc   
sub_1821fc:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2400256
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #910368
	adr	x8, #96
	nop
	str	d0, [sp, #8]
	adrp	x9, #2400256
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	ldr	x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x0, #2400256
	ldr	x0, [x0, #808]
	mov	x1, sp
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 182284   
sub_182284:
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	b	sub_182290

// @function 182290   
sub_182290:
	sub	sp, sp, #496
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x19, x1
	adrp	x8, #2400256
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	cbz	x20, L1826bc
	add	x24, sp, #160
	adrp	x8, #2752512
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2498560  // str "\n"
	add	x2, x2, #1024
	str	x20, [sp]
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	bl	sub_17e7f4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2781184
	ldr	x19, [x8, #368]
	adrp	x0, #2592768  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u043f\u0430\u043f\u043a\u0443"
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #80]  // sel withTitle:
	mov	x0, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2752512
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L1823ac
	adrp	x8, #2772992
	ldr	x1, [x8, #128]  // sel subtitle:
	mov	x0, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
L1823ac:
	str	x19, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [x24, #32]
	str	q0, [x24, #16]
	str	q0, [sp, #160]
	mov	x0, x21
	bl	imp_objc_retain
	adrp	x8, #2752512
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #160
	add	x3, sp, #232
	stp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L182588
	mov	x26, x0
	ldr	x8, [sp, #176]
	ldr	x27, [x8]
	nop
	ldr	d8, #909896
L1823fc:
	mov	x28, #0
	adrp	x8, #2756608
	ldr	x22, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x8, #2772992
	ldr	x25, [x8, #160]  // sel option:chosen:stay:tap:
L182410:
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L182428
	ldr	x0, [sp, #24]
	bl	imp_objc_enumerationMutation
L182428:
	ldr	x8, [sp, #168]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x19
	mov	x1, x22
	adrp	x2, #2580480  // str "id"
	add	x2, x2, #3264
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	adrp	x2, #2506752  // str "name"
	add	x2, x2, #1792
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L182480
	mov	x0, x19
	bl	imp_objc_retain
	b	L182494
L182480:
	adrp	x0, #2592768  // str "\u041f\u0430\u043f\u043a\u0430"
	add	x0, x0, #2560
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L182494:
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x20
	bl	sub_181e64
	mov	x19, x0
	adrp	x8, #2400256
	ldr	x8, [x8, #768]
	str	x8, [sp, #88]
	str	d8, [sp, #96]
	adr	x9, #604
	nop
	adrp	x8, #2473984
	add	x8, x8, #2632
	stp	x9, x8, [sp, #104]
	str	x21, [sp, #120]
	strb	w0, [sp, #152]
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #128]
	mov	x0, x23
	bl	imp_objc_retain
	stp	x0, x24, [sp, #136]
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	add	x5, sp, #88
	ldr	x0, [sp, #32]
	mov	x1, x25
	mov	x2, x24
	mov	x3, x19
	mov	w4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x28, x26
	b.lo	L182410
	add	x2, sp, #160
	add	x3, sp, #232
	ldp	x1, x0, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L1823fc
L182588:
	ldr	x25, [sp, #24]
	mov	x0, x25
	bl	imp_objc_release
	adrp	x0, #2592768  // str "\u041d\u043e\u0432\u0430\u044f \u043f\u0430\u043f\u043a\u0430"
	add	x0, x0, #1280
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2400256
	ldr	x8, [x8, #768]
	str	x8, [sp, #40]
	nop
	ldr	d0, #909444
	adr	x8, #1764
	nop
	str	d0, [sp, #48]
	adrp	x9, #2400256
	add	x9, x9, #2944
	stp	x8, x9, [sp, #56]
	ldr	x21, [sp]
	str	x21, [sp, #72]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #80]
	adrp	x8, #2772992
	ldr	x22, [x8, #136]  // sel item:title:detail:tap:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x2, #2535424  // str "folder.badge.plus"
	add	x2, x2, #2240
	add	x5, sp, #40
	ldr	x24, [sp, #32]
	mov	x0, x24
	mov	x1, x22
	mov	x3, x19
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
	adrp	x0, #2514944  // str "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"
	add	x0, x0, #2816
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2772992
	ldr	x1, [x8, #112]  // sel quiet:tap:
	mov	x0, x24
	mov	x2, x19
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2772992
	ldr	x1, [x8, #120]  // sel show
	mov	x0, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L1826bc:
	mov	x0, x23
	bl	imp_objc_release
	ldur	x8, [x29, #-120]
	adrp	x9, #2400256
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L182700
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	add	sp, sp, #496
	ret
L182700:
	bl	imp___stack_chk_fail

// @function 182704   
sub_182704:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 182710   
sub_182710:
	ldr	x0, [x0, #32]
	ldr	x1, [x0, #16]
	br	x1

// @function 18271c   
sub_18271c:
	sub	sp, sp, #144
	stp	x24, x23, [sp, #80]
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stp	x29, x30, [sp, #128]
	add	x29, sp, #128
	mov	x20, x0
	adrp	x8, #2400256
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #909048
	adr	x8, #324
	nop
	adrp	x9, #2482176
	add	x9, x9, #1552
	str	d0, [sp, #32]
	stp	x8, x9, [sp, #40]
	ldrb	w8, [x0, #64]
	strb	w8, [sp, #72]
	ldp	x19, x0, [x0, #32]
	bl	imp_objc_retain
	str	x0, [sp, #56]
	ldr	x0, [x20, #48]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	add	x1, sp, #24
	mov	x0, x19
	bl	sub_17f1f8
	bl	sub_179c90
	adrp	x8, #2777088
	ldr	x21, [x8, #2632]
	ldrb	w8, [x20, #64]
	cbz	w8, L1827c0
	adrp	x0, #2592768  // str "\u0423\u0431\u0440\u0430\u043d\u043e \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u00ab"
	add	x0, x0, #2592
	bl	sub_38ac0
	mov	x19, x0
	mov	w23, #0
	mov	w22, #1
	b	L1827d8
L1827c0:
	adrp	x0, #2592768  // str "\u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e \u0432 \u043f\u0430\u043f\u043a\u0443 \u00ab"
	add	x0, x0, #1504
	bl	sub_38ac0
	mov	x19, x0
	mov	w22, #0
	mov	w23, #1
L1827d8:
	mov	x0, x19
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #56]
	adrp	x9, #2756608
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	stp	x0, x8, [sp]
	adrp	x2, #2592768  // str "%@%@\u00bb"
	add	x2, x2, #1472
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2777088
	ldr	x0, [x8, #3872]
	adrp	x8, #2764800
	ldr	x1, [x8, #1456]  // sel showInKeyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #1464]  // sel finishWithTitle:subtitle:
	mov	x2, x20
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	w23, L18285c
	mov	x0, x19
	bl	imp_objc_release
L18285c:
	cbz	w22, L182868
	mov	x0, x19
	bl	imp_objc_release
L182868:
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #128]
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	add	sp, sp, #144
	ret

// @function 182890   
sub_182890:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	mov	x22, x0
	adrp	x8, #2400256
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2756608
	ldr	x23, [x8, #680]  // sel mutableCopy
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #2756608
	ldr	x24, [x8, #456]  // sel objectForKeyedSubscript:
	adrp	x2, #2592768  // str "members"
	add	x2, x2, #1408
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2777088
	ldr	x0, [x8, #2592]
	adrp	x8, #2752512
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2752512
	ldr	x26, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L182978
	adrp	x2, #2592768  // str "members"
	add	x2, x2, #1408
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L182990
L182978:
	adrp	x8, #2400256
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x21, x0
L182990:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x2, #2592768  // str "names"
	add	x2, x2, #1440
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2777088
	ldr	x0, [x8, #2584]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	tbz	w0, #0, L182a14
	adrp	x2, #2592768  // str "names"
	add	x2, x2, #1440
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	b	L182a2c
L182a14:
	adrp	x8, #2400256
	ldr	x8, [x8, #784]
	ldr	x0, [x8]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
L182a2c:
	mov	x0, x27
	bl	imp_objc_release
	ldrb	w8, [x22, #48]
	cbz	w8, L182b08
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2752512
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L182c0c
	mov	x25, x0
	stp	x28, x20, [sp]
	ldr	x8, [sp, #112]
	ldr	x27, [x8]
L182a84:
	mov	x28, #0
	adrp	x8, #2756608
	ldr	x20, [x8, #3776]  // sel removeObject:
	nop
	ldr	x26, [x8, #1048]
L182a98:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L182ab0
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L182ab0:
	ldr	x8, [sp, #104]
	ldr	x19, [x8, x28, lsl #3]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	add	x28, x28, #1
	cmp	x28, x25
	b.lo	L182a98
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x24
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L182a84
	b	L182c08
L182b08:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	mov	x24, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L182c0c
	mov	x26, x0
	str	x22, [sp, #24]
	stp	x28, x20, [sp]
	ldr	x8, [sp, #48]
	ldr	x25, [x8]
L182b54:
	mov	x22, #0
	adrp	x8, #2752512
	ldr	x27, [x8, #3928]  // sel containsObject:
	nop
	ldr	x28, [x8, #3936]
	adrp	x8, #2756608
	ldr	x20, [x8, #656]  // sel setObject:forKeyedSubscript:
L182b70:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L182b88
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L182b88:
	ldr	x8, [sp, #40]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x21
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L182bdc
	mov	x0, x21
	mov	x1, x28
	mov	x2, x19
	bl	imp_objc_msgSend
	ldr	x8, [sp, #24]
	ldr	x8, [x8, #40]
	cmp	x8, #0
	adrp	x9, #2494464  // str ""
	add	x9, x9, #2368
	csel	x2, x9, x8, eq
	mov	x0, x23
	mov	x1, x20
	mov	x3, x19
	bl	imp_objc_msgSend
L182bdc:
	add	x22, x22, #1
	cmp	x22, x26
	b.lo	L182b70
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x24
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x26, x0
	cbnz	x0, L182b54
L182c08:
	ldp	x28, x20, [sp]
L182c0c:
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2756608
	ldr	x19, [x8, #656]  // sel setObject:forKeyedSubscript:
	adrp	x3, #2592768  // str "members"
	add	x3, x3, #1408
	mov	x0, x28
	mov	x1, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x3, #2592768  // str "names"
	add	x3, x3, #1440
	mov	x0, x28
	mov	x1, x19
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2400256
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L182ca0
	mov	x0, x28
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L182ca0:
	bl	imp___stack_chk_fail

// @function 182ca4   
sub_182ca4:
	ldp	x2, x3, [x0, #32]
	mov	x0, #0
	mov	x1, #0
	b	sub_17982c

// @function 182cb4   
sub_182cb4:
	sub	sp, sp, #288
	stp	d9, d8, [sp, #176]
	stp	x28, x27, [sp, #192]
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #5005312
	ldr	x8, [x23, #1016]
	cbz	x8, L182d30
	bl	imp_CACurrentMediaTime
	adrp	x8, #5005312
	ldr	d1, [x8, #1048]
	fsub	d0, d0, d1
	fmov	d1, #2.50000000
	fcmp	d0, d1
	b.gt	L182d30
	adrp	x25, #2797568
	ldr	x1, [x25, #3528]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L182d5c
L182d30:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	ldp	x28, x27, [sp, #192]
	ldp	d9, d8, [sp, #176]
	add	sp, sp, #288
	ret
L182d5c:
	adrp	x0, #2592768  // str "_TtC8TUXSwift13TUXMenuAction"
	add	x0, x0, #2624
	bl	imp_NSClassFromString
	mov	x28, x0
	adrp	x0, #2592768  // str "addAction:"
	add	x0, x0, #2656
	bl	imp_NSSelectorFromString
	mov	x24, x0
	adrp	x0, #2592768  // str "setTitle:"
	add	x0, x0, #2688
	bl	imp_NSSelectorFromString
	mov	x27, x0
	adrp	x0, #2592768  // str "setHandler:"
	add	x0, x0, #2720
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x0, #2592768  // str "setLeftImage:"
	add	x0, x0, #2752
	bl	imp_NSSelectorFromString
	cbz	x28, L182d30
	mov	x26, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	str	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L182d30
	adrp	x8, #2768896
	ldr	x22, [x8, #1232]  // sel instancesRespondToSelector:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x27
	bl	imp_objc_msgSend
	cbz	w0, L182d30
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L182d30
	str	x21, [sp, #40]
	ldr	x0, [x23, #1016]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #5005312
	ldr	x0, [x8, #1024]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x22, #5005312
	ldr	x0, [x22, #1032]
	bl	imp_objc_retain
	stp	x21, x0, [sp, #48]
	str	xzr, [x23, #1016]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x22, #1032]
	str	xzr, [x22, #1032]
	bl	imp_objc_release
	adrp	x8, #2752512
	ldr	x1, [x8, #3184]  // sel new
	mov	x0, x28
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x0, #2592768  // str "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u043f\u0430\u043f\u043a\u0443"
	add	x0, x0, #2336
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x23, x22
	bl	imp_objc_release
	mov	x0, x22
	ldr	x1, [sp, #72]
	mov	x2, x26
	bl	imp_objc_msgSend
	str	x22, [sp, #64]
	cbz	w0, L182f10
	adrp	x8, #2777088
	ldr	x0, [x8, #2664]
	adrp	x8, #2752512
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	adrp	x2, #2535424  // str "folder.badge.plus"
	add	x2, x2, #2240
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2764800
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #64]
	mov	x1, x26
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x23
	ldr	x23, [sp, #64]
	bl	imp_objc_release
L182f10:
	adrp	x8, #2400256
	ldr	x8, [x8, #768]
	str	x8, [sp, #120]
	nop
	ldr	d8, #907040
	str	d8, [sp, #128]
	adr	x8, #772
	nop
	adrp	x9, #2482176
	add	x9, x9, #1696
	stp	x8, x9, [sp, #136]
	ldr	x0, [sp, #48]
	bl	imp_objc_retain
	str	x0, [sp, #48]
	str	x0, [sp, #152]
	ldr	x0, [sp, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	str	x0, [sp, #160]
	adrp	x8, #2752512
	ldr	x1, [x8, #3992]  // sel copy
	add	x0, sp, #120
	str	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	ldr	x21, [sp, #40]
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2752512
	ldr	x1, [x8, #2944]  // sel length
	ldr	x23, [sp, #56]
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L183120
	mov	x0, x23
	bl	sub_1629b4
	mov	x22, x0
	mov	x0, x28
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x28, x0
	adrp	x8, #2592768  // str "\u041f\u0430\u0440\u043e\u043b\u044c \u043d\u0430 \u0447\u0430\u0442"
	add	x8, x8, #2816
	adrp	x9, #2592768  // str "\u0423\u0431\u0440\u0430\u0442\u044c \u043f\u0430\u0440\u043e\u043b\u044c \u0441 \u0447\u0430\u0442\u0430"
	add	x9, x9, #2784
	cmp	w22, #0
	csel	x0, x9, x8, ne
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #72]
	mov	x2, x26
	bl	imp_objc_msgSend
	cbz	w0, L18309c
	adrp	x8, #2772992
	ldr	x0, [x8, #2664]
	adrp	x8, #2580480  // str "lock"
	add	x8, x8, #3584
	adrp	x9, #2547712  // str "lock.open"
	add	x9, x9, #1728
	cmp	w22, #0
	csel	x2, x9, x8, ne
	adrp	x8, #2748416
	ldr	x1, [x8, #3080]  // sel systemImageNamed:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2760704
	ldr	x1, [x8, #2432]  // sel imageWithRenderingMode:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	mov	x1, x26
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L18309c:
	adrp	x8, #2396160
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	str	d8, [sp, #88]
	adr	x8, #556
	nop
	adrp	x9, #2478080
	add	x9, x9, #1744
	stp	x8, x9, [sp, #96]
	ldr	x23, [sp, #56]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #112]
	add	x0, sp, #80
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x28
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x24
	mov	x2, x28
	bl	imp_objc_msgSend
	add	x0, sp, #80
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L183120:
	mov	x21, x23
	ldr	x22, [x25, #3528]
	adrp	x8, #2772992
	ldr	x0, [x8, #2576]
	adrp	x8, #2748416
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	adrp	x0, #2588672  // str "reload"
	add	x0, x0, #2848
	bl	imp_NSSelectorFromString
	cbz	w20, L1831b8
	mov	x22, x0
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x20, x21
	ldr	x21, [sp, #64]
	ldr	x23, [sp, #48]
	ldr	x24, [sp, #32]
	cbz	w0, L1831ac
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
L1831ac:
	adrp	x8, #2588672  // str " (after it loaded)"
	add	x8, x8, #2912
	b	L1831d0
L1831b8:
	adrp	x8, #2490368  // str ""
	add	x8, x8, #2368
	mov	x20, x21
	ldr	x21, [sp, #64]
	ldr	x23, [sp, #48]
	ldr	x24, [sp, #32]
L1831d0:
	adrp	x9, #2772992
	ldr	x0, [x9, #2560]
	adrp	x9, #2748416
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2588672  // str "chat folders: \u00ab\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u043f\u0430\u043f\u043a\u0443\u00bb added to TikTok's menu%@"
	add	x2, x2, #2880
	bl	imp_objc_msgSend
	add	x0, sp, #120
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
	ldr	x0, [sp, #152]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	b	L182d30

// @function 18322c   
sub_18322c:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2396160
	ldr	x8, [x8, #768]
	str	x8, [sp]
	nop
	ldr	d0, #906204
	adr	x8, #100
	nop
	str	d0, [sp, #8]
	adrp	x9, #2396160
	add	x9, x9, #2944
	stp	x8, x9, [sp, #16]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	ldr	x0, [x19, #40]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x1, #2396160
	ldr	x1, [x1, #808]
	mov	x2, sp
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 1832cc   
sub_1832cc:
	ldp	x8, x1, [x0, #32]
	mov	x0, x8
	b	sub_182290

// @function 1832d8   
sub_1832d8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	mov	x0, #0
	mov	w1, #33792
	movk	w1, #6103, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2396160
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #906032
	adr	x8, #80
	nop
	str	d0, [sp, #16]
	adrp	x9, #2396160
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x1, #2396160
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 183364   
sub_183364:
	ldr	x0, [x0, #32]
	b	sub_164918

// @function 18336c   
sub_18336c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x1
	mov	x20, x0
	ldr	x21, [x0, #32]
	adrp	x8, #2768896
	ldr	x22, [x8, #168]  // sel indexPathForCell:
	mov	x0, x2
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2748416
	ldr	x21, [x8, #3584]  // sel item
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, #32]
	mov	x1, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cmp	x24, x20
	cset	w8, gt
	csinv	x0, x8, xzr, ge
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 183434   
sub_183434:
	sub	sp, sp, #208
	stp	d11, d10, [sp, #80]
	stp	d9, d8, [sp, #96]
	stp	x28, x27, [sp, #112]
	stp	x26, x25, [sp, #128]
	stp	x24, x23, [sp, #144]
	stp	x22, x21, [sp, #160]
	stp	x20, x19, [sp, #176]
	stp	x29, x30, [sp, #192]
	add	x29, sp, #192
	mov	x23, x1
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2772992
	ldr	x19, [x8, #2784]
	adrp	x8, #2748416
	ldr	x1, [x8, #2968]  // sel contentView
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x24, #2748416
	ldr	x1, [x24, #3520]  // sel count
	mov	x0, x21
	bl	imp_objc_msgSend
	stp	x23, x22, [sp]
	cbz	x0, L1836e4
	mov	x27, #0
	mov	x20, #0
	mov	w22, #0
	adrp	x8, #2748416
	ldr	x9, [x8, #3560]  // sel firstObject
	adrp	x8, #2752512
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x9, [sp, #64]
	adrp	x8, #2752512
	ldr	x9, [x8, #1536]  // sel backgroundColor
	adrp	x8, #2748416
	ldr	x10, [x8, #3136]  // sel CGColor
	nop
	ldr	x11, [x8, #3008]
	nop
	ldr	x8, [x8, #2928]
	str	x8, [sp, #56]
	adrp	x8, #2748416
	ldr	x8, [x8, #2936]  // sel isKindOfClass:
	stp	x10, x8, [sp, #40]
	adrp	x8, #2748416
	ldr	x8, [x8, #3600]  // sel text
	str	x8, [sp, #32]
	adrp	x8, #2748416
	ldr	x8, [x8, #2944]  // sel length
	stp	x11, x8, [sp, #16]
	adrp	x8, #2752512
	ldr	x19, [x8, #1304]  // sel subviews
	nop
	ldr	x26, [x8, #1504]
	adrp	x8, #1200128
	ldr	d9, [x8, #1840]
	fmov	d10, #20.00000000
	ldr	x25, [x24, #3520]
	mov	x24, x9
	mov	x23, x9
L183558:
	mov	x0, x21
	ldr	x1, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x21
	ldr	x1, [sp, #64]
	mov	x2, #0
	bl	imp_objc_msgSend
	cbnz	x27, L18361c
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L18361c
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	bl	imp_CGColorGetAlpha
	fcmp	d0, d9
	b.le	L183608
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	fcmp	d8, d10
	b.lt	L183618
	mov	x0, x28
	bl	imp_objc_retain
	mov	x27, x0
	b	L18361c
L183608:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
L183618:
	mov	x27, #0
L18361c:
	cbnz	x20, L183688
	adrp	x8, #2772992
	ldr	x0, [x8, #2656]
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	cbz	w0, L183684
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x24, L183684
	mov	x0, x28
	bl	imp_objc_retain
	mov	x20, x0
	b	L183688
L183684:
	mov	x20, #0
L183688:
	mov	x0, x28
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w22, #38
	b.hi	L1836ec
	add	w22, w22, #1
	mov	x24, x23
	cbnz	x0, L183558
	b	L1836ec
L1836e4:
	mov	x20, #0
	mov	x27, #0
L1836ec:
	ldr	x19, [sp]
	cbz	x19, L183700
	mov	x0, x20
	bl	imp_objc_retainAutorelease
	str	x0, [x19]
L183700:
	mov	x0, x27
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #8]
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #192]
	ldp	x20, x19, [sp, #176]
	ldp	x22, x21, [sp, #160]
	ldp	x24, x23, [sp, #144]
	ldp	x26, x25, [sp, #128]
	ldp	x28, x27, [sp, #112]
	ldp	d9, d8, [sp, #96]
	ldp	d11, d10, [sp, #80]
	add	sp, sp, #208
	ret

// @function 183758   
sub_183758:
	b	sub_179c90

// @function 183e14   
sub_183e14:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldp	x0, x20, [x0, #32]
	adrp	x8, #2752512
	ldr	x21, [x8, #2264]  // sel fill
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 184138   
sub_184138:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x1
	mov	x20, x0
	stp	xzr, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	xzr, xzr, [sp]
	adrp	x8, #2748416
	ldr	x21, [x8, #1808]  // sel getRed:green:blue:alpha:
	mov	x0, x1
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #40
	add	x3, sp, #32
	add	x4, sp, #24
	mov	x0, x20
	mov	x1, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	add	x2, sp, #16
	add	x3, sp, #8
	mov	x4, sp
	mov	x0, x19
	mov	x1, x21
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	d0, [sp, #40]
	ldp	d2, d1, [sp, #8]
	fsub	d0, d0, d1
	nop
	ldr	d1, #902548
	fmul	d1, d0, d1
	fmul	d0, d0, d1
	ldr	d1, [sp, #32]
	fsub	d1, d1, d2
	nop
	ldr	d2, #905484
	fmul	d2, d1, d2
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	ldr	d1, [sp, #24]
	ldr	d2, [sp]
	fsub	d1, d1, d2
	nop
	ldr	d2, #903748
	fmul	d2, d1, d2
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	fsqrt	d0, d0
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1843b8   
sub_1843b8:
	sub	sp, sp, #368
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	adrp	x8, #2392064
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x8, #4997120
	ldr	x0, [x8, #1096]
	adrp	x8, #2748416
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, #0
	cbz	x0, L1845b8
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
	adrp	x22, #2584576  // str "playbackState"
	add	x22, x22, #2944
	fmov	d8, #1.00000000
	adrp	x23, #2768896
L184454:
	mov	x20, #0
	adrp	x8, #2744320
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #32]
	adrp	x8, #2748416
	ldr	x9, [x8, #1280]  // sel window
	nop
	ldr	x8, [x8, #968]
	stp	x8, x9, [sp, #8]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
	str	x21, [sp, #24]
L18448c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1844a4
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L1844a4:
	ldr	x8, [sp, #56]
	ldr	x27, [x8, x20, lsl #3]
	mov	x0, x22
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x27
	bl	sub_18463c
	fcmp	d0, d8
	b.ne	L184590
	mov	x0, x27
	bl	sub_184764
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [x23, #2744]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	cbz	w0, L184574
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L184574
	mov	x21, x0
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x19
	mov	x19, x22
	mov	x22, x24
	mov	x24, x26
	mov	x26, x0
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x26
	mov	x26, x24
	mov	x24, x22
	mov	x22, x19
	mov	x19, x23
	adrp	x23, #2768896
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w25, #0, L1845d4
L184574:
	cbnz	x24, L184584
	mov	x0, x27
	bl	imp_objc_retain
	mov	x24, x0
L184584:
	mov	x0, x28
	bl	imp_objc_release
	ldr	x21, [sp, #24]
L184590:
	add	x20, x20, #1
	cmp	x21, x20
	b.ne	L18448c
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x26
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L184454
L1845b8:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x21, x0
	b	L1845f0
L1845d4:
	mov	x0, x27
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1845f0:
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2392064
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L184638
	mov	x0, x21
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	add	sp, sp, #368
	b	imp_objc_autoreleaseReturnValue
L184638:
	bl	imp___stack_chk_fail

// @function 18463c   
sub_18463c:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x2, x20
	bl	imp_objc_msgSend
	fmov	d8, #-1.00000000
	cbz	w0, L184720
	adrp	x8, #2744320
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L184710
	bl	imp_method_getTypeEncoding
	cbz	x0, L184710
	ldrsb	w8, [x0]
	cmp	w8, #80
	b.le	L1846d8
	sub	w9, w8, #99
	cmp	w9, #14
	b.hi	L184708
	adrp	x8, #1576960
	add	x8, x8, #3136
	adr	x10, #16
	ldrb	w11, [x8, x9]
	add	x10, x10, x11, lsl #2
	br	x10
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	L184720
L1846d8:
	cmp	w8, #66
	b.eq	L1846f4
	cmp	w8, #73
	b.eq	L1846f4
	cmp	w8, #76
	b.eq	L184710
	b	L184720
L1846f4:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	ucvtf	d8, w0
	b	L184720
L184708:
	cmp	w8, #81
	b.ne	L184720
L184710:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	scvtf	d8, x0
L184720:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcvt	d8, s0
	b	L184720
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	scvtf	d8, w0
	b	L184720

// @function 184764   
sub_184764:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #2392064
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L1849d4
	adrp	x8, #2744320
	ldr	x1, [x8, #2944]  // sel length
	adrp	x0, #2584576  // str "playerView"
	add	x0, x0, #2976
	bl	imp_objc_msgSend
	cbz	x0, L1849d4
	adrp	x8, #2768896
	ldr	x0, [x8, #2584]
	adrp	x8, #2744320
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L184804
	adrp	x8, #2744320
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2584576  // str "playerView"
	add	x2, x2, #2976
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L184a74
L184804:
	adrp	x0, #2584576  // str "playerView"
	add	x0, x0, #2976
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x19
	bl	imp_object_getClass
	mov	x20, x0
	bl	imp_class_isMetaClass
	cbz	w0, L184838
	mov	x0, x19
	mov	x1, x21
	bl	imp_class_getClassMethod
	b	L184844
L184838:
	mov	x0, x20
	mov	x1, x21
	bl	imp_class_getInstanceMethod
L184844:
	mov	x22, x0
	cbz	x0, L1848ac
	mov	x0, x22
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L1849d4
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-128]
	sub	x1, x29, #128
	mov	x0, x22
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #128
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L184888:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L1849e0
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L1849dc
	add	x8, x8, #1
	b	L184888
L1848ac:
	mov	x0, x20
	bl	imp_class_isMetaClass
	tbnz	w0, #0, L1849d4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2744320
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2490368  // str "_"
	add	x0, x0, #416
	adrp	x21, #2584576  // str "playerView"
	add	x21, x21, #2976
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stp	x0, x21, [sp, #64]
	adrp	x8, #2768896
	ldr	x0, [x8, #2592]
	adrp	x8, #2744320
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #64
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2744320
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1849cc
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, #2748416
L184954:
	mov	x27, #0
	ldr	x23, [x26, #360]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L184964:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L18497c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L18497c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceVariable
	mov	x24, x0
	cbnz	x0, L1849f8
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L184964
	mov	x2, sp
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L184954
L1849cc:
	mov	x0, x21
	bl	imp_objc_release
L1849d4:
	mov	x20, #0
	b	L184a7c
L1849dc:
	cbz	x12, L1849e8
L1849e0:
	cmp	w11, #35
	b.ne	L184a2c
L1849e8:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L184a70
L1849f8:
	mov	x0, x24
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L184ac0
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L184ac0
	mov	x0, x19
	mov	x1, x24
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	L184ac4
L184a2c:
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
	b.eq	L1849d4
	adrp	x8, #2748416
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2584576  // str "playerView"
	add	x2, x2, #2976
	mov	x0, x19
	bl	imp_objc_msgSend
L184a70:
	mov	x29, x29
L184a74:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
L184a7c:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2392064
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L184ad0
	mov	x0, x20
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L184ac0:
	mov	x20, #0
L184ac4:
	mov	x0, x21
	bl	imp_objc_release
	b	L184a7c
L184ad0:
	bl	imp___stack_chk_fail
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
	b	L184afc
L184afc:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L184b18
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1849d4
L184b18:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 184b20   
sub_184b20:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbnz	w0, #0, L184bc0
	adrp	x0, #2220032
	add	x0, x0, #60
	bl	imp_objc_getClass
	cbz	x0, L184bc0
	adrp	x0, #2220032
	add	x0, x0, #60
	bl	imp_objc_getClass
	adrp	x8, #2752512
	ldr	x1, [x8, #3400]  // sel play
	adr	x2, #116
	nop
	adrp	x3, #4997120
	add	x3, x3, #1104
	bl	imp_MSHookMessageEx
	adrp	x8, #2768896
	ldr	x0, [x8, #2976]
	adrp	x8, #2748416
	ldr	x1, [x8, #832]  // sel scheduledTimerWithTimeInterval:repeats:block:
	adrp	x3, #2473984
	add	x3, x3, #1856
	fmov	d0, #0.50000000
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #840]  // sel setTolerance:
	nop
	ldr	d0, #900048
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release
L184bc0:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 184bcc   
sub_184bcc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4997120
	ldr	x8, [x8, #1104]
	blr	x8
	adrp	x20, #4997120
	ldr	x0, [x20, #1096]
	cbnz	x0, L184c24
	adrp	x8, #2768896
	ldr	x0, [x8, #3640]
	adrp	x8, #2752512
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #1096]
	str	x0, [x20, #1096]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #1096]
L184c24:
	adrp	x8, #2744320
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend

// @function 184c3c   
sub_184c3c:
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
	sub	sp, sp, #624
	mov	x0, x1
	adrp	x8, #2392064
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x22, #4997120
	ldr	x0, [x22, #1096]
	adrp	x8, #2744320
	ldr	x1, [x8, #3520]  // sel count
	str	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbnz	x0, L184cb8
	adrp	x8, #4997120
	ldr	x0, [x8, #1112]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbz	x0, L185c94
L184cb8:
	adrp	x8, #4997120
	ldr	w9, [x8, #1120]
	add	w10, w9, #1
	str	w10, [x8, #1120]
	adrp	x23, #2768896
	adrp	x8, #2744320
	tbnz	w9, #0, L184cdc
	ldr	x19, [x8, #2720]
	b	L184d14
L184cdc:
	ldr	x0, [x23, #2568]
	ldr	x19, [x8, #2720]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w21, #0, L185c94
L184d14:
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2486272  // str "video.ambient"
	add	x2, x2, #640
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L184d78
	adrp	x8, #2748416
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w19, L184db4
L184d78:
	adrp	x8, #2768896
	ldr	x0, [x8, #2992]
	adrp	x8, #2748416
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L184dd8
L184db4:
	str	xzr, [sp, #32]
	str	xzr, [sp, #160]
	mov	x23, #0
	adrp	x8, #2748416
	ldr	x19, [x8, #3800]  // sel allObjects
	adrp	x8, #2744320
	ldr	x8, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	str	x8, [sp, #144]
	b	L18550c
L184dd8:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #384]
	ldr	x0, [x22, #1096]
	adrp	x8, #2748416
	ldr	x19, [x8, #3800]  // sel allObjects
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #352
	add	x3, sp, #480
	str	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1854d0
	stp	x19, xzr, [sp]
	str	xzr, [sp, #16]
	str	xzr, [sp, #112]
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	str	x8, [sp, #184]
	fmov	d12, #1.00000000
	fmov	d13, #4.00000000
	nop
	ldr	d14, #899080
	str	x22, [sp, #168]
L184e50:
	mov	x22, #0
	adrp	x8, #2744320
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #192]
	adrp	x8, #2748416
	ldr	x8, [x8, #1280]  // sel window
	str	x8, [sp, #176]
	adrp	x8, #2748416
	ldr	x9, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #968]
	stp	x8, x9, [sp, #152]
	adrp	x8, #2744320
	ldr	x21, [x8, #3008]  // sel bounds
	nop
	ldr	x9, [x8, #3176]
	adrp	x8, #2748416
	ldr	x10, [x8, #1552]  // sel isDescendantOfView:
	adrp	x8, #2744320
	ldr	x11, [x8, #3912]  // sel stringByAppendingString:
	adrp	x8, #2748416
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x9, [sp, #88]
	adrp	x8, #2744320
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #2760704
	ldr	x8, [x8, #328]  // sel animationKeys
	stp	x8, x9, [sp, #128]
	adrp	x8, #2748416
	ldr	x8, [x8, #1408]  // sel superview
	str	x8, [sp, #120]
	adrp	x8, #2748416
	ldr	x8, [x8, #3952]  // sel valueWithCGRect:
	stp	x10, x8, [sp, #72]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
	adrp	x8, #2748416
	ldr	x8, [x8, #4008]  // sel CGRectValue
	stp	x11, x8, [sp, #48]
L184ef4:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	ldr	x9, [sp, #184]
	cmp	x8, x9
	b.eq	L184f10
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
L184f10:
	ldr	x8, [sp, #360]
	ldr	x27, [x8, x22, lsl #3]
	mov	x0, x27
	bl	sub_184764
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2768896
	ldr	x0, [x8, #2744]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	cbz	w0, L184f84
	mov	x0, x25
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L184f7c
	mov	x0, x25
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	cbz	w0, L184f9c
L184f7c:
	mov	x0, x20
	bl	imp_objc_release
L184f84:
	mov	x0, x25
	bl	imp_objc_release
L184f8c:
	add	x22, x22, #1
	cmp	x22, x23
	b.ne	L184ef4
	b	L18548c
L184f9c:
	mov	x0, x25
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	w24, L184f84
	adrp	x0, #2584576  // str "playbackState"
	add	x0, x0, #2944
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x27
	bl	sub_18463c
	fcmp	d0, d12
	b.ne	L184f84
	mov	x0, x25
	bl	imp_objc_retain
	mov	x19, x0
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x28, x0
	cbz	x0, L185114
	mov	x28, x19
	cmp	x24, x19
	b.eq	L185114
	adrp	x8, #2744320
	ldr	x20, [x8, #1544]  // sel convertRect:toView:
	nop
	ldr	x26, [x8, #1408]
	str	x19, [sp, #64]
L185048:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v8.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectIntersection
	mov	v10.16b, v3.16b
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	fabd	d0, d9, d2
	fabs	d1, d8
	fcmp	d1, d13
	fccmp	d0, d13, #0, mi
	b.pl	L1850e0
	mov	x0, x24
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d3, d14
	fcmp	d10, d0
	b.ge	L185150
L1850e0:
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x28, L185110
	mov	x19, x28
	cmp	x28, x24
	b.ne	L185048
L185110:
	ldr	x19, [sp, #64]
L185114:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, #0
L185130:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2580480  // str "no full-screen block around the video"
	add	x8, x8, #3264
	str	x8, [sp, #112]
	b	L184f84
L185150:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	cbz	x19, L185130
	mov	x0, x19
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	sub_18792c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	str	x24, [sp, #24]
	mov	x0, x24
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L185244
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	ldr	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w25, #0, L18524c
	ldr	x0, [sp, #24]
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x0, #2580480  // str "covered by "
	add	x0, x0, #3296
	ldr	x1, [sp, #48]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	w25, #1
	str	x20, [sp, #112]
	b	L185464
L185244:
	mov	x0, x20
	bl	imp_objc_release
L18524c:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x0, x19
	ldr	x1, [sp, #88]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x19
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x24, x0
	cmp	x0, #0
	cset	w28, ne
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x24, #0
	cset	w26, eq
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L185378
	cbz	w26, L185378
L1852f0:
	mov	x0, x20
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	cmp	x26, #0
	cset	w24, ne
	mov	x0, x20
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	orr	w28, w28, w24
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	eor	w26, w28, #0x1
	cbz	x24, L185374
	mov	x20, x24
	tbnz	w26, #0, L1852f0
L185374:
	mov	x20, x24
L185378:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2785280
	ldr	x1, [x8, #3568]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2785280
	ldr	x20, [x8, #3568]
	adrp	x8, #2764800
	ldr	x0, [x8, #3360]
	ldr	x1, [sp, #80]
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x25
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x25
	bl	imp_objc_release
	cmp	x24, #0
	cset	w8, ne
	and	w8, w26, w8
	tbz	w8, #0, L18544c
	mov	x0, x24
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	v4.16b, v8.16b
	mov	v5.16b, v9.16b
	mov	v6.16b, v10.16b
	mov	v7.16b, v11.16b
	bl	imp_CGRectEqualToRect
	tbz	w0, #0, L18544c
	ldr	x0, [sp, #64]
	bl	imp_objc_retainAutorelease
	str	x0, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retainAutorelease
	str	x0, [sp, #8]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #32]
	mov	w25, #0
	b	L185464
L18544c:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	w25, #1
	adrp	x8, #2580480  // str "the video is moving"
	add	x8, x8, #3328
	str	x8, [sp, #112]
L185464:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #24]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	tbnz	w25, #0, L184f8c
	b	L185ce4
L18548c:
	add	x2, sp, #352
	add	x3, sp, #480
	ldr	x22, [sp, #168]
	mov	x0, x22
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L184e50
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #112]
	cbz	x22, L1854e8
	mov	x0, x22
	bl	sub_186638
	ldp	x19, x21, [sp]
	ldr	x20, [sp, #16]
	b	L1854d8
L1854d0:
	mov	x20, #0
	mov	x21, #0
L1854d8:
	str	xzr, [sp, #32]
L1854dc:
	mov	x0, x22
	bl	imp_objc_release
	b	L1854f4
L1854e8:
	str	xzr, [sp, #32]
	ldp	x19, x21, [sp]
	ldr	x20, [sp, #16]
L1854f4:
	mov	x0, x20
	bl	imp_objc_retain
	str	x0, [sp, #160]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x23, x0
L18550c:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	adrp	x8, #4993024
	ldr	x0, [x8, #1112]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	add	x2, sp, #224
	add	x3, sp, #352
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1855b4
	ldr	x8, [sp, #240]
	ldr	x20, [x8]
L185554:
	mov	x21, #0
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
L185560:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L185578
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L185578:
	ldr	x8, [sp, #232]
	ldr	x0, [x8, x21, lsl #3]
	cmp	x0, x23
	b.eq	L18558c
	bl	sub_1862e8
L18558c:
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	L185560
	add	x2, sp, #224
	add	x3, sp, #352
	mov	x0, x19
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L185554
L1855b4:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x8, [sp, #32]
	cbz	x8, L185c7c
	adrp	x8, #2744320
	ldr	x27, [x8, #1408]  // sel superview
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L185674
	mov	x19, x0
	adrp	x8, #2740224
	ldr	x20, [x8, #2928]  // sel class
	nop
	ldr	x22, [x8, #2936]
	adrp	x8, #2756608
	ldr	x24, [x8, #1808]  // sel isDragging
	nop
	ldr	x25, [x8, #1816]
	adrp	x26, #2764800
L18560c:
	ldr	x0, [x26, #2824]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18564c
	mov	x0, x19
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L185b18
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L185b18
L18564c:
	mov	x0, x19
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x21
	cbnz	x21, L18560c
L185674:
	adrp	x8, #4993024
	ldrb	w8, [x8, #1124]
	tbnz	w8, #0, L185c7c
	adrp	x8, #2744320
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x23
	str	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x19, #4993024
	ldr	x8, [x19, #1136]
	cbnz	x8, L1856c0
	adrp	x0, #2580480  // str "AWECommentPanelContainerView"
	add	x0, x0, #3360
	bl	imp_NSClassFromString
	str	x0, [x19, #1136]
L1856c0:
	adrp	x19, #4993024
	ldr	x8, [x19, #1144]
	cbnz	x8, L1856dc
	adrp	x0, #2580480  // str "TTKCommentPanelViewController"
	add	x0, x0, #3392
	bl	imp_NSClassFromString
	str	x0, [x19, #1144]
L1856dc:
	mov	x0, x20
	bl	sub_18792c
	str	x20, [sp, #152]
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x28, x0
	cbz	x0, L185780
	adrp	x8, #2740224
	ldr	x19, [x8, #2928]  // sel class
	adrp	x8, #2744320
	ldr	x21, [x8, #616]  // sel containsString:
	adrp	x8, #2748416
	ldr	x22, [x8, #2424]  // sel presentingViewController
	adrp	x24, #2580480  // str "CommentPanel"
	add	x24, x24, #3424
	mov	x25, x28
L185720:
	mov	x0, x25
	mov	x1, x19
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w26, #0, L185b34
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x25, x20
	cbnz	x20, L185720
L185780:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	adrp	x8, #2756608
	ldr	x1, [x8, #1800]  // sel childViewControllers
	str	x28, [sp, #136]
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #288
	add	x3, sp, #480
	str	x0, [sp, #184]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x27, [sp, #128]
	cbz	x0, L185910
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	str	x8, [sp, #200]
L1857d4:
	mov	x22, #0
	adrp	x8, #2740224
	ldr	x27, [x8, #2928]  // sel class
	adrp	x8, #2744320
	ldr	x28, [x8, #616]  // sel containsString:
	adrp	x8, #2740224
	ldr	x8, [x8, #3176]  // sel view
	str	x8, [sp, #192]
	adrp	x8, #2744320
	ldr	x8, [x8, #1464]  // sel isHidden
	str	x8, [sp, #168]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L185808:
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	ldr	x9, [sp, #200]
	cmp	x8, x9
	b.eq	L185824
	ldr	x0, [sp, #184]
	bl	imp_objc_enumerationMutation
L185824:
	ldr	x8, [sp, #296]
	ldr	x21, [x8, x22, lsl #3]
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x28
	adrp	x2, #2580480  // str "CommentPanel"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	cbz	w0, L1858e0
	mov	x0, x21
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L1858d8
	mov	x19, x0
	mov	x0, x21
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w21, #0, L1858e8
	b	L185b24
L1858d8:
	mov	x0, x20
	bl	imp_objc_release
L1858e0:
	mov	x0, x24
	bl	imp_objc_release
L1858e8:
	add	x22, x22, #1
	cmp	x25, x22
	b.ne	L185808
	add	x2, sp, #288
	add	x3, sp, #480
	ldr	x0, [sp, #184]
	ldr	x1, [sp, #144]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1857d4
L185910:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	ldr	x21, [sp, #152]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x28, [sp, #128]
	cbz	x0, L185a10
	adrp	x8, #2740224
	ldr	x22, [x8, #2984]  // sel layer
	adrp	x8, #2756608
	ldr	x25, [x8, #328]  // sel animationKeys
	mov	x24, x20
L18596c:
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x24, x21
	b.eq	L185a04
	mov	x0, x24
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbnz	x27, L185cfc
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x24, x21
	cbnz	x21, L18596c
L185a04:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x21, [sp, #152]
L185a10:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x22, x0
	cbz	x0, L185b64
	mov	x22, x20
	cmp	x20, x19
	b.eq	L185b64
	mov	w25, #0
	adrp	x8, #2740224
	ldr	x21, [x8, #3720]  // sel transform
	nop
	ldr	d8, #899008
	adrp	x8, #1273856
	ldr	d9, [x8, #1576]
	mov	x22, x20
L185a80:
	add	x8, sp, #480
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	ldr	d0, [sp, #480]
	fcmp	d0, d8
	b.mi	L185b64
	ldr	d1, [sp, #504]
	fcmp	d1, d8
	b.mi	L185b64
	fcmp	d0, d9
	cset	w24, gt
	fcmp	d1, d9
	cset	w26, gt
	mov	x0, x22
	mov	x1, x28
	bl	imp_objc_msgSend
	orr	w8, w24, w26
	orr	w25, w25, w8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	x24, L185af0
	mov	x22, x24
	cmp	x24, x19
	b.ne	L185a80
L185af0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	tbz	w25, #0, L185b7c
	mov	w8, #1
	str	w8, [sp, #128]
	b	L185d20
L185b18:
	mov	x0, x19
	bl	imp_objc_release
	b	L185c7c
L185b24:
	ldr	x0, [sp, #184]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	b	L185b40
L185b34:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
L185b40:
	bl	imp_objc_release
	ldr	x19, [sp, #152]
	mov	x0, x19
	bl	imp_objc_release
L185b50:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x23
	bl	sub_1862e8
	b	L185c7c
L185b64:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L185b7c:
	adrp	x8, #2740224
	ldr	x22, [x8, #3008]  // sel bounds
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2744320
	ldr	x21, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v15.16b, v2.16b
	mov	v12.16b, v3.16b
	mov	x0, x20
	bl	sub_18635c
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	imp_objc_msgSend
	fabd	d0, d9, d15
	fmov	d15, #4.00000000
	fcmp	d0, d15
	b.hi	L185c68
	mov	v14.16b, v2.16b
	mov	v13.16b, v3.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMinX
	fabs	d0, d0
	nop
	ldr	d1, #897280
	fadd	d1, d12, d1
	fcmp	d8, d1
	fccmp	d0, d15, #2, ge
	b.hi	L185c68
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v9.16b
	mov	v3.16b, v8.16b
	bl	imp_CGRectGetMinY
	fabs	d0, d0
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	b.hi	L185c68
	fabd	d0, d14, d9
	fcmp	d0, d15
	fabd	d0, d13, d8
	fccmp	d0, d15, #2, ls
	b.ls	L185d1c
L185c68:
	mov	x0, x19
	bl	sub_1862e8
	adrp	x0, #2580480  // str "player not in its place"
	add	x0, x0, #3008
	bl	sub_186638
L185c7c:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #160]
	bl	imp_objc_release
L185c94:
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2387968
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L186244
	add	sp, sp, #624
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
L185ce4:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	ldr	x22, [sp, #112]
	ldp	x19, x21, [sp]
	ldr	x20, [sp, #16]
	b	L1854dc
L185cfc:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x19, [sp, #152]
	b	L185b50
L185d1c:
	str	wzr, [sp, #128]
L185d20:
	adrp	x0, #2580480  // str "scaleMode"
	add	x0, x0, #3040
	bl	imp_NSSelectorFromString
	mov	x1, x0
	ldr	x0, [sp, #32]
	bl	sub_18463c
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.ge	L185f3c
	mov	x0, x20
	bl	imp_objc_retain
	adrp	x8, #2764800
	ldr	x21, [x8, #2784]
	adrp	x8, #2740224
	ldr	x1, [x8, #2984]  // sel layer
	str	x0, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cbz	x0, L185f20
	mov	w21, #0
	adrp	x8, #2740224
	ldr	x9, [x8, #3560]  // sel firstObject
	adrp	x8, #2744320
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x9, [sp, #192]
	adrp	x8, #2740224
	ldr	x9, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #176]
	adrp	x8, #2760704
	ldr	x8, [x8, #336]  // sel contentsGravity
	str	x8, [sp, #152]
	adrp	x8, #2387968
	ldr	x8, [x8, #952]
	ldr	x9, [x8]
	adrp	x8, #2740224
	ldr	x8, [x8, #3512]  // sel isEqualToString:
	str	x8, [sp, #168]
	adrp	x8, #2752512
	ldr	x8, [x8, #2528]  // sel contents
	stp	x8, x9, [sp, #136]
	adrp	x8, #2744320
	ldr	x27, [x8, #184]  // sel sublayers
	nop
	ldr	x28, [x8, #1504]
L185e14:
	mov	x0, x24
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	ldr	x1, [sp, #192]
	mov	x2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2768896
	ldr	x0, [x8, #48]
	ldr	x1, [sp, #184]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #176]
	bl	imp_objc_msgSend
	cbnz	w0, L186128
	mov	x0, x25
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #168]
	ldr	x2, [sp, #144]
	bl	imp_objc_msgSend
	tbz	w0, #0, L185eb4
	mov	x0, x25
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x26, L185ebc
	b	L18620c
L185eb4:
	mov	x0, x22
	bl	imp_objc_release
L185ebc:
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2387968
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	x0, #0
	csel	x2, x8, x0, eq
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	cmp	w21, #38
	b.hi	L185f20
	add	w21, w21, #1
	cbnz	x0, L185e14
L185f20:
	adrp	x8, #2756608
	ldr	x1, [x8, #1200]  // sel contentMode
	ldr	x0, [sp, #120]
	bl	imp_objc_msgSend
	cmp	x0, #2
	cset	w21, eq
	b	L186218
L185f3c:
	ldr	w8, [sp, #128]
	tbz	w8, #0, L186238
L185f44:
	adrp	x0, #2580480  // str "copyPixelBuffer"
	add	x0, x0, #3072
	bl	imp_NSSelectorFromString
	mov	x21, x0
	adrp	x8, #2740224
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	ldr	x0, [sp, #32]
	mov	x2, x21
	bl	imp_objc_msgSend
	cbz	w0, L185fa4
	ldr	x0, [sp, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	cbz	x0, L185fa4
	mov	x0, x21
	bl	imp_CVPixelBufferGetWidth
	mov	x22, x0
	mov	x0, x21
	bl	imp_CVPixelBufferGetHeight
	mov	w24, #0
	ucvtf	d10, x22
	ucvtf	d9, x0
	b	L185fb8
L185fa4:
	mov	x21, #0
	adrp	x8, #2387968
	ldr	x8, [x8, #176]
	ldp	d10, d9, [x8]
	mov	w24, #1
L185fb8:
	fmov	d11, #8.00000000
	fcmp	d10, d11
	b.pl	L186014
	adrp	x0, #2580480  // str "getVideoWidth"
	add	x0, x0, #3104
	bl	imp_NSSelectorFromString
	mov	x1, x0
	ldr	x0, [sp, #32]
	bl	sub_18463c
	mov	v8.16b, v0.16b
	adrp	x0, #2580480  // str "getVideoHeight"
	add	x0, x0, #3136
	bl	imp_NSSelectorFromString
	mov	x1, x0
	ldr	x0, [sp, #32]
	bl	sub_18463c
	fcmp	d8, d11
	cset	w8, gt
	fcmp	d0, d11
	cset	w9, gt
	tst	w8, w9
	fcsel	d10, d8, d10, ne
	fcsel	d9, d0, d9, ne
L186014:
	fcmp	d10, d11
	b.mi	L186110
	fcmp	d9, d11
	b.mi	L186110
	mov	x0, x20
	bl	sub_18635c
	fdiv	d4, d2, d10
	fdiv	d5, d3, d9
	fcmp	d4, d5
	fcsel	d4, d4, d5, mi
	fmul	d10, d10, d4
	fsub	d2, d2, d10
	fmov	d5, #0.50000000
	fmul	d2, d2, d5
	fadd	d11, d0, d2
	fmul	d9, d9, d4
	fsub	d0, d3, d9
	fmul	d0, d0, d5
	fadd	d12, d1, d0
	add	x0, sp, #216
	mov	x1, x20
	bl	imp_objc_initWeak
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	add	x0, sp, #208
	ldr	x1, [sp, #32]
	bl	imp_objc_initWeak
	adrp	x25, #2383872
	ldr	x25, [x25, #768]
	str	x25, [sp, #480]
	nop
	ldr	d8, #894380
	str	d8, [sp, #488]
	adr	x8, #1548
	nop
	adrp	x9, #2465792
	add	x9, x9, #1888
	stp	x8, x9, [sp, #496]
	add	x22, sp, #480
	add	x20, x22, #40
	add	x1, sp, #216
	mov	x0, x20
	bl	imp_objc_copyWeak
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	str	x0, [sp, #512]
	add	x22, x22, #48
	add	x1, sp, #208
	mov	x0, x22
	bl	imp_objc_copyWeak
	str	d11, [sp, #536]
	str	d12, [sp, #544]
	str	d10, [sp, #552]
	str	d9, [sp, #560]
	cbz	w24, L186168
	add	x21, sp, #480
	ldr	x8, [sp, #496]
	add	x0, sp, #480
	mov	x1, #0
	blr	x8
	b	L1861d0
L186110:
	tbnz	w24, #0, L18611c
	mov	x0, x21
	bl	imp_CVPixelBufferRelease
L18611c:
	mov	x0, x19
	bl	sub_1862e8
	b	L185c7c
L186128:
	adrp	x8, #2756608
	ldr	x1, [x8, #328]  // sel videoGravity
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2383872
	ldr	x8, [x8, #32]
	ldr	x2, [x8]
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	b	L186210
L186168:
	mov	w8, #1
	adrp	x9, #4988928
	strb	w8, [x9, #1124]
	adrp	x8, #4988928
	ldr	x8, [x8, #1168]
	cmn	x8, #1
	b.ne	L186248
L186184:
	adrp	x8, #4988928
	ldr	x24, [x8, #1160]
	str	x25, [sp, #288]
	adr	x8, #4392
	nop
	str	d8, [sp, #296]
	adrp	x9, #2449408
	add	x9, x9, #2016
	stp	x8, x9, [sp, #304]
	str	x21, [sp, #328]
	add	x0, sp, #480
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #320]
	add	x1, sp, #288
	mov	x0, x24
	bl	imp_dispatch_async
	ldr	x0, [sp, #320]
	bl	imp_objc_release
L1861d0:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #512]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #208
	bl	imp_objc_destroyWeak
	mov	x0, x19
	bl	imp_objc_release
	add	x0, sp, #216
	bl	imp_objc_destroyWeak
	b	L185c7c
L18620c:
	mov	w21, #1
L186210:
	mov	x0, x25
	bl	imp_objc_release
L186218:
	ldr	w22, [sp, #128]
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	eor	w8, w21, #0x1
	orr	w8, w22, w8
	tbnz	w8, #0, L185f44
L186238:
	mov	x0, x19
	bl	sub_1862e8
	b	L185c7c
L186244:
	bl	imp___stack_chk_fail
L186248:
	adrp	x0, #4988928
	add	x0, x0, #1168
	adrp	x1, #2465792
	add	x1, x1, #2000
	bl	imp_dispatch_once
	b	L186184
	mov	x19, x1
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x20
	bl	imp_objc_destroyWeak
	add	x0, sp, #208
	bl	imp_objc_destroyWeak
	add	x0, sp, #216
	bl	imp_objc_destroyWeak
	b	L1862c8
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
	b	L1862c0
L1862c0:
	mov	x19, x1
	mov	x21, x0
L1862c8:
	mov	x0, x21
	cmp	w19, #1
	b.ne	L1862e0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L185c94
L1862e0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1862e8   
sub_1862e8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x21, #2781184
	ldr	x1, [x21, #3560]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L186340
	adrp	x8, #2740224
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x21, #3560]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L186340:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 18635c   
sub_18635c:
	sub	sp, sp, #192
	stp	d11, d10, [sp, #64]
	stp	d9, d8, [sp, #80]
	stp	x28, x27, [sp, #96]
	stp	x26, x25, [sp, #112]
	stp	x24, x23, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2760704
	ldr	x0, [x8, #2784]
	adrp	x8, #2740224
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x19, #2736128
	ldr	x1, [x19, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L18657c
	mov	w22, #0
	adrp	x8, #2736128
	ldr	x9, [x8, #3560]  // sel firstObject
	adrp	x8, #2740224
	ldr	x8, [x8, #1032]  // sel removeObjectAtIndex:
	stp	x8, x9, [sp, #48]
	adrp	x8, #2736128
	ldr	x23, [x8, #2928]  // sel class
	adrp	x8, #2740224
	ldr	x9, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #616]
	stp	x8, x9, [sp, #24]
	adrp	x8, #2736128
	ldr	x10, [x8, #3512]  // sel isEqualToString:
	nop
	adrp	x9, #2736128
	ldr	x8, [x8, #2984]
	stp	x8, x10, [sp, #8]
	adrp	x8, #2740224
	ldr	x9, [x9, #2936]
	str	x9, [sp]
	ldr	x8, [x8, #1304]
	str	x8, [sp, #40]
	adrp	x8, #2740224
	ldr	x26, [x8, #1504]  // sel addObjectsFromArray:
	ldr	x25, [x19, #3520]
L18642c:
	mov	x0, x20
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	ldr	x1, [sp, #48]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x28
	mov	x1, x23
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x27, x21
	cmp	x28, x21
	b.eq	L18651c
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18651c
	mov	x0, x24
	ldr	x1, [sp, #24]
	adrp	x2, #2576384  // str "MetalView"
	add	x2, x2, #3456
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1865a8
	mov	x0, x24
	ldr	x1, [sp, #16]
	adrp	x2, #2576384  // str "MTKView"
	add	x2, x2, #3488
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1865a8
	mov	x0, x28
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2764800
	ldr	x0, [x8, #48]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp]
	bl	imp_objc_msgSend
	cbnz	w0, L1865a0
	mov	x0, x24
	ldr	x1, [sp, #24]
	adrp	x2, #2551808  // str "RenderView"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	tbnz	w21, #0, L1865a8
L18651c:
	mov	x0, x28
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x26
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w22, #58
	mov	x21, x27
	b.hi	L18657c
	add	w22, w22, #1
	cbnz	x0, L18642c
L18657c:
	adrp	x8, #2736128
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	b	L1865f0
L1865a0:
	mov	x0, x19
	bl	imp_objc_release
L1865a8:
	adrp	x8, #2736128
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x28
	bl	imp_objc_msgSend
	adrp	x8, #2740224
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x28
	mov	x21, x27
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L1865f0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	x24, x23, [sp, #128]
	ldp	x26, x25, [sp, #112]
	ldp	x28, x27, [sp, #96]
	ldp	d9, d8, [sp, #80]
	ldp	d11, d10, [sp, #64]
	add	sp, sp, #192
	ret

// @function 186638   
sub_186638:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	bl	imp_CACurrentMediaTime
	adrp	x8, #4988928
	ldr	d1, [x8, #1152]
	fsub	d1, d0, d1
	mov	x9, #4633641066610819072
	fmov	d2, x9
	fcmp	d1, d2
	b.mi	L186694
	str	d0, [x8, #1152]
	adrp	x8, #2760704
	ldr	x0, [x8, #2560]
	adrp	x8, #2736128
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #2576384  // str "ambient: no glow (%@)"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
L186694:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release

// @function 1866a8   
sub_1866a8:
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
	sub	sp, sp, #2, lsl #12
	sub	sp, sp, #1184
	mov	x24, x0
	adrp	x8, #2383872
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	add	x0, x24, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	ldr	x0, [x24, #32]
	bl	imp_objc_retain
	mov	x20, x0
	add	x0, x24, #48
	bl	imp_objc_loadWeakRetained
	mov	x22, x0
	cbz	x19, L186ddc
	cmp	x20, #0
	ccmp	x22, #0, #4, ne
	b.eq	L186ddc
	adrp	x8, #2740224
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbz	x23, L186ddc
	adrp	x25, #2740224
	cbnz	x21, L186964
	ldp	x23, x28, [x24, #56]
	ldp	d10, d11, [x24, #72]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x27, #0
	fmov	d0, #8.00000000
	fcmp	d10, d0
	b.mi	L186950
	fcmp	d11, d0
	b.mi	L186950
	adrp	x8, #2760704
	mov	x27, x0
	ldr	x0, [x8, #2936]
	adrp	x8, #2740224
	ldr	x1, [x8, #704]  // sel preferredFormat
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2740224
	ldr	x1, [x8, #712]  // sel setScale:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	adrp	x8, #2740224
	ldr	x1, [x8, #720]  // sel setOpaque:
	mov	x0, x25
	mov	w2, #1
	bl	imp_objc_msgSend
	fmov	d8, #24.00000000
	fmul	d0, d11, d8
	fdiv	d0, d0, d10
	frinta	d0, d0
	fmov	d1, #6.00000000
	fmaxnm	d9, d0, d1
	adrp	x8, #2760704
	ldr	x0, [x8, #2944]
	bl	imp_objc_alloc
	adrp	x8, #2740224
	ldr	x1, [x8, #728]  // sel initWithSize:format:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x26, x0
	adrp	x8, #2383872
	ldr	x8, [x8, #760]
	str	x8, [sp, #144]
	nop
	ldr	d0, #892628
	adr	x8, #4688
	nop
	str	d0, [sp, #152]
	adrp	x9, #2465792
	add	x9, x9, #1936
	stp	x8, x9, [sp, #160]
	mov	x8, #4627448617123184640
	str	x8, [sp, #184]
	str	d9, [sp, #192]
	stp	x23, x28, [sp, #200]
	stp	d10, d11, [sp, #216]
	str	x27, [sp, #72]
	mov	x0, x27
	bl	imp_objc_retain
	str	x0, [sp, #176]
	adrp	x8, #2740224
	ldr	x1, [x8, #744]  // sel imageWithActions:
	add	x2, sp, #144
	mov	x0, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	mov	x26, x0
	adrp	x8, #2740224
	ldr	x1, [x8, #2136]  // sel CGImage
	bl	imp_objc_msgSend
	mov	x27, x0
	str	wzr, [sp, #80]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x23, x0
	add	x0, sp, #80
	mov	w1, #1
	mov	w2, #1
	mov	w3, #8
	mov	w4, #4
	mov	x5, x23
	mov	w6, #5
	bl	imp_CGBitmapContextCreate
	mov	x28, x0
	mov	x0, x23
	bl	imp_CGColorSpaceRelease
	cmp	x27, #0
	ccmp	x28, #0, #4, ne
	b.eq	L186900
	fmov	d2, #1.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x28
	mov	v3.16b, v2.16b
	mov	x1, x27
	bl	imp_CGContextDrawImage
L186900:
	cbz	x28, L18690c
	mov	x0, x28
	bl	imp_CGContextRelease
L18690c:
	ldrb	w8, [sp, #80]
	ldrb	w9, [sp, #81]
	add	w8, w9, w8
	ldrb	w9, [sp, #82]
	add	w8, w8, w9
	cmp	w8, #9
	csel	x0, x26, xzr, hi
	bl	imp_objc_retain
	mov	x27, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #176]
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x25, #2740224
	ldr	x0, [sp, #72]
L186950:
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x21, x27
	cbz	x27, L186aa8
L186964:
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	ldr	x23, [x25, #2136]
	mov	x1, x23
	bl	imp_objc_msgSend
	fmov	d10, #1.00000000
	fmov	d12, xzr
	cbz	x0, L186b3c
	mov	x27, x0
	bl	imp_CGImageGetWidth
	mov	x26, x0
	mov	x0, x27
	bl	imp_CGImageGetHeight
	cmp	x26, #4
	b.lo	L186b3c
	mov	x25, x0
	cmp	x0, #6
	b.lo	L186b3c
	mul	x8, x25, x26
	cmp	x8, #2304
	b.hi	L186b3c
	str	x23, [sp, #72]
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x23, x0
	lsl	x4, x26, #2
	add	x0, sp, #144
	mov	x1, x26
	mov	x2, x25
	mov	w3, #8
	mov	x5, x23
	mov	w6, #16389
	bl	imp_CGBitmapContextCreate
	mov	x28, x0
	mov	x0, x23
	bl	imp_CGColorSpaceRelease
	cbz	x28, L186abc
	ucvtf	d2, x26
	ucvtf	d8, x25
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x28
	mov	v3.16b, v8.16b
	mov	x1, x27
	bl	imp_CGContextDrawImage
	mov	x0, x28
	bl	imp_CGContextRelease
	adrp	x8, #2383872
	ldr	x8, [x8, #768]
	str	x8, [sp, #80]
	nop
	ldr	d0, #892128
	adr	x8, #4300
	nop
	adrp	x9, #2465792
	add	x9, x9, #1968
	str	d0, [sp, #88]
	stp	x8, x9, [sp, #96]
	add	x8, sp, #144
	stp	x26, x8, [sp, #112]
	lsr	x23, x25, #1
	cbz	x23, L186ac8
	add	x26, sp, #80
	add	x0, sp, #80
	mov	x1, #0
	bl	sub_187b00
	cbz	w0, L186ad8
	mov	w27, #1
L186a74:
	cmp	x23, x27
	b.eq	L186ae4
	ldr	x8, [sp, #96]
	add	x0, sp, #80
	mov	x1, x27
	blr	x8
	add	x27, x27, #1
	tbnz	w0, #0, L186a74
	add	x26, sp, #80
	sub	x27, x27, #1
	cmp	x27, x23
	cset	w28, lo
	b	L186af0
L186aa8:
	mov	x0, x20
	bl	sub_1862e8
	adrp	x0, #2576384  // str "no frame of the video to take the colour from"
	add	x0, x0, #3168
	b	L186dd8
L186abc:
	fmov	d10, #1.00000000
	fmov	d12, xzr
	b	L186b38
L186ac8:
	mov	x27, #0
	mov	w28, #0
	add	x26, sp, #80
	b	L186af0
L186ad8:
	mov	x27, #0
	mov	w28, #1
	b	L186af0
L186ae4:
	mov	w28, #0
	add	x26, sp, #80
	mov	x27, x23
L186af0:
	fmov	d10, #1.00000000
	fmov	d12, xzr
L186af8:
	cmp	x25, x23
	b.ls	L186b30
	sub	x25, x25, #1
	ldr	x8, [sp, #96]
	mov	x0, x26
	mov	x1, x25
	blr	x8
	tbnz	w0, #0, L186af8
	cbz	w28, L186b30
	add	x8, x25, #1
	ucvtf	d0, x27
	fdiv	d12, d0, d8
	ucvtf	d0, x8
	fdiv	d10, d0, d8
L186b30:
	mov	x0, x26
	bl	imp_objc_release
L186b38:
	ldr	x23, [sp, #72]
L186b3c:
	ldp	d0, d1, [x24, #56]
	ldp	d2, d3, [x24, #72]
	fmul	d4, d12, d3
	fadd	d1, d1, d4
	fsub	d4, d10, d12
	fmul	d3, d4, d3
	adrp	x8, #2740224
	ldr	x1, [x8, #1544]  // sel convertRect:toView:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	v15.16b, v1.16b
	mov	v14.16b, v3.16b
	adrp	x8, #2736128
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v13.16b, v3.16b
	bl	imp_CGRectGetMinX
	mov	x8, #-4591419820104220672
	fmov	d1, x8
	fadd	d1, d13, d1
	fcmp	d14, d1
	b.pl	L186dbc
	nop
	ldr	d1, #891780
	fmul	d1, d13, d1
	fcmp	d14, d1
	b.lt	L186dc8
	nop
	ldr	d1, #894424
	fmul	d4, d8, d1
	fmul	d5, d13, d1
	str	d0, [sp, #32]
	mov	v1.16b, v15.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v14.16b
	bl	imp_CGRectInset
	str	d0, [sp, #72]
	stp	d2, d1, [sp, #48]
	str	d3, [sp, #40]
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidX
	str	d10, [sp, #64]
	mov	v10.16b, v0.16b
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	bl	imp_CGRectGetMidY
	mov	v5.16b, v0.16b
	ldp	d2, d1, [sp, #48]
	ldr	d3, [sp, #40]
	mov	v4.16b, v10.16b
	ldp	d10, d0, [sp, #64]
	bl	imp_CGRectContainsPoint
	tbz	w0, #0, L186dc8
	str	x23, [sp, #72]
	adrp	x23, #2781184
	ldr	x1, [x23, #3560]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbnz	x0, L186ce8
	adrp	x8, #2764800
	ldr	x0, [x8, #400]
	bl	imp_objc_alloc
	adrp	x8, #2736128
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x24, x0
	ldr	x1, [x23, #3560]
	mov	x0, x20
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	adrp	x23, #4988928
	ldr	x0, [x23, #1112]
	cbnz	x0, L186cd8
	adrp	x8, #2760704
	ldr	x0, [x8, #3640]
	adrp	x8, #2744320
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #1112]
	str	x0, [x23, #1112]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #1112]
L186cd8:
	adrp	x8, #2736128
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x20
	bl	imp_objc_msgSend
L186ce8:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x25, x0
	adrp	x23, #2740224
	ldr	x27, [x23, #1408]  // sel superview
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L186e50
	ldr	x26, [x23, #1408]
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	cmp	x23, x20
	b.eq	L186e58
L186d44:
	mov	x23, x25
	mov	x0, x25
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L186e48
	mov	x27, x0
	mov	x0, x25
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x26
	cmp	x23, x20
	b.ne	L186d44
	mov	x27, x26
	b	L186e58
L186dbc:
	mov	x0, x20
	bl	sub_1862e8
	b	L186ddc
L186dc8:
	mov	x0, x20
	bl	sub_1862e8
	adrp	x0, #2576384  // str "picture band not believable"
	add	x0, x0, #3200
L186dd8:
	bl	sub_186638
L186ddc:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2383872
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1872b4
	add	sp, sp, #2, lsl #12
	add	sp, sp, #1184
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
L186e48:
	mov	x28, #0
	mov	x27, x26
L186e50:
	mov	x0, x28
	bl	imp_objc_release
L186e58:
	mov	x0, x24
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cmp	x23, x20
	b.ne	L186ef4
	adrp	x8, #2740224
	ldr	x23, [x8, #1304]  // sel subviews
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2740224
	ldr	x27, [x8, #3840]  // sel indexOfObject:
	mov	x1, x27
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x28, x0
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x27
	mov	x2, x25
	bl	imp_objc_msgSend
	add	x27, x0, #1
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cmp	x28, x27
	b.eq	L186f0c
L186ef4:
	adrp	x8, #2752512
	ldr	x1, [x8, #1192]  // sel insertSubview:aboveSubview:
	mov	x0, x20
	mov	x2, x24
	mov	x3, x25
	bl	imp_objc_msgSend
L186f0c:
	adrp	x8, #2740224
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	v4.16b, v9.16b
	mov	v5.16b, v11.16b
	mov	v6.16b, v8.16b
	mov	v7.16b, v13.16b
	bl	imp_CGRectEqualToRect
	ldr	x23, [sp, #72]
	tbnz	w0, #0, L186f58
	adrp	x8, #2736128
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x24
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	bl	imp_objc_msgSend
L186f58:
	adrp	x8, #2752512
	ldr	x1, [x8, #448]  // sel setBand:
	mov	x0, x24
	ldr	d0, [sp, #32]
	mov	v1.16b, v15.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v14.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_retainAutorelease
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L1871c0
	mov	x23, x0
	add	x28, sp, #144
	add	x0, sp, #144
	mov	w1, #1024
	bl	imp_bzero
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x27, x0
	add	x0, sp, #144
	mov	w1, #16
	mov	w2, #16
	mov	w3, #8
	mov	w4, #64
	mov	x5, x27
	mov	w6, #16389
	bl	imp_CGBitmapContextCreate
	mov	x26, x0
	mov	x0, x27
	bl	imp_CGColorSpaceRelease
	cbz	x26, L1871f0
	mov	v10.16b, v9.16b
	mov	x0, x26
	mov	w1, #4
	bl	imp_CGContextSetInterpolationQuality
	fmov	d9, xzr
	fmov	d2, #16.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x0, x26
	mov	v3.16b, v2.16b
	mov	x1, x23
	bl	imp_CGContextDrawImage
	mov	x0, x26
	bl	imp_CGContextRelease
	mov	x8, #0
	nop
	ldr	d0, #891972
	nop
	ldr	d1, #890492
	nop
	ldr	d4, #892868
	nop
	ldr	d6, #890492
	nop
	ldr	d7, #890564
	fmov	d16, #1.00000000
	fmov	d5, xzr
	fmov	d2, xzr
	fmov	d3, xzr
L187050:
	add	x9, x28, x8
	ldr	b17, [x9]
	ucvtf	d17, d17
	fdiv	d17, d17, d0
	ldr	b18, [x9, #1]
	ucvtf	d18, d18
	fdiv	d18, d18, d0
	ldr	b19, [x9, #2]
	ucvtf	d19, d19
	fdiv	d19, d19, d0
	fcmp	d18, d19
	fcsel	d20, d19, d18, mi
	fcsel	d21, d18, d19, mi
	fcmp	d17, d20
	fcsel	d20, d20, d17, mi
	fcmp	d20, d1
	fmov	d22, xzr
	b.le	L1870a8
	fcmp	d17, d21
	fcsel	d21, d17, d21, mi
	fsub	d21, d20, d21
	fdiv	d22, d21, d20
L1870a8:
	fmul	d21, d22, d4
	fcmp	d20, d6
	fcsel	d20, d16, d7, gt
	fmul	d20, d20, d21
	fadd	d20, d20, d7
	fmul	d17, d17, d20
	fadd	d9, d9, d17
	fmul	d17, d18, d20
	fadd	d5, d5, d17
	fmul	d17, d19, d20
	fadd	d2, d2, d17
	fadd	d3, d3, d20
	add	x8, x8, #4
	cmp	x8, #1024
	b.ne	L187050
	fcmp	d3, #0.0
	b.ls	L1871c8
	adrp	x26, #2756608
	ldr	x0, [x26, #2696]
	fdiv	d0, d9, d3
	fdiv	d1, d5, d3
	adrp	x8, #2736128
	ldr	x1, [x8, #1816]  // sel colorWithRed:green:blue:alpha:
	fdiv	d2, d2, d3
	fmov	d9, #1.00000000
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	xzr, [sp, #80]
	stp	xzr, xzr, [sp, #128]
	adrp	x8, #2732032
	ldr	x1, [x8, #4048]  // sel getHue:saturation:brightness:alpha:
	add	x2, sp, #80
	add	x3, sp, #136
	add	x4, sp, #128
	mov	x5, #0
	bl	imp_objc_msgSend
	tbz	w0, #0, L1871d4
	ldr	d0, [sp, #136]
	fmov	d1, #1.25000000
	fmul	d0, d0, d1
	nop
	ldr	d1, #891456
	fadd	d0, d0, d1
	fmin	d1, d0, d9
	ldr	d0, [sp, #128]
	nop
	ldr	d2, #890140
	fmul	d0, d0, d2
	nop
	ldr	d2, #891416
	fadd	d0, d0, d2
	adrp	x8, #1183744
	ldr	d2, [x8, #1824]
	fmin	d0, d0, d2
	nop
	ldr	d2, #890344
	fmaxnm	d2, d0, d2
	stp	d2, d1, [sp, #128]
	ldr	x0, [x26, #2696]
	ldr	d0, [sp, #80]
	adrp	x8, #2732032
	ldr	x1, [x8, #4056]  // sel colorWithHue:saturation:brightness:alpha:
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	b	L1871dc
L1871c0:
	mov	x26, #0
	b	L1871f0
L1871c8:
	mov	x26, #0
	mov	v9.16b, v10.16b
	b	L1871ec
L1871d4:
	mov	x0, x23
	bl	imp_objc_retain
L1871dc:
	mov	x26, x0
	mov	v9.16b, v10.16b
	mov	x0, x23
	bl	imp_objc_release
L1871ec:
	ldr	d10, [sp, #64]
L1871f0:
	adrp	x8, #2752512
	ldr	x1, [x8, #320]  // sel offer:engine:
	mov	x0, x24
	mov	x2, x26
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	adrp	x8, #4984832
	ldr	w9, [x8, #1128]
	add	w10, w9, #1
	str	w10, [x8, #1128]
	cmp	w9, #2
	b.gt	L1872a0
	adrp	x8, #2756608
	ldr	x23, [x8, #2560]
	ldr	d0, [sp, #32]
	mov	v1.16b, v15.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v14.16b
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	v0.16b, v9.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v13.16b
	bl	imp_NSStringFromCGRect
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #2712]  // sel log:
	stp	d12, d10, [sp, #16]
	stp	x26, x0, [sp]
	adrp	x2, #2572288  // str "ambient: glow around %@ in %@ (picture rows %.2f\u2013%.2f)"
	add	x2, x2, #3232
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L1872a0:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	b	L186ddc
L1872b4:
	bl	imp___stack_chk_fail

// @function 1872b8   
sub_1872b8:
	sub	sp, sp, #256
	stp	d11, d10, [sp, #128]
	stp	d9, d8, [sp, #144]
	stp	x28, x27, [sp, #160]
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	stp	x29, x30, [sp, #240]
	add	x29, sp, #240
	mov	x19, x0
	bl	imp_objc_autoreleasePoolPush
	mov	x20, x0
	ldr	x21, [x19, #40]
	mov	x0, x21
	bl	imp_CVPixelBufferGetWidth
	mov	x23, x0
	mov	x0, x21
	bl	imp_CVPixelBufferGetHeight
	cmp	x23, #9
	ccmp	x0, #9, #0, hs
	b.hs	L187318
	mov	x22, #0
	b	L187858
L187318:
	mov	x24, x0
	mov	x0, x21
	bl	imp_CVPixelBufferGetPixelFormatType
	mov	w8, #12390
	movk	w8, #13362, lsl #16
	cmp	w0, w8
	mov	w8, #12406
	movk	w8, #13362, lsl #16
	ccmp	w0, w8, #4, ne
	mov	w8, #21057
	movk	w8, #16967, lsl #16
	ccmp	w0, w8, #4, ne
	fmov	d9, #24.00000000
	b.ne	L1873ac
	ucvtf	d10, x24
	fmul	d0, d10, d9
	ucvtf	d11, x23
	fdiv	d8, d0, d11
	fcvtas	x8, d8
	cmp	x8, #6
	mov	w9, #6
	csel	x25, x8, x9, hi
	cmp	x25, #96
	b.hi	L187750
	mov	x26, x0
	add	x8, x25, x25, lsl #1
	lsl	x0, x8, #5
	mov	w1, #1
	bl	imp_calloc
	mov	x22, x0
	cbz	x0, L187754
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferLockBaseAddress
	cbz	w0, L1873c4
	mov	x0, x22
	b	L18774c
L1873ac:
	mov	x22, #0
	ucvtf	d10, x24
	fmul	d0, d10, d9
	ucvtf	d11, x23
	fdiv	d8, d0, d11
	b	L187754
L1873c4:
	str	x22, [sp, #8]
	mov	w8, #21057
	movk	w8, #16967, lsl #16
	mov	x0, x21
	cmp	w26, w8
	b.ne	L18747c
	bl	imp_CVPixelBufferGetBaseAddress
	mov	x22, x0
	mov	x0, x21
	bl	imp_CVPixelBufferGetBytesPerRow
	cbz	x22, L187508
	mov	x8, #0
	lsl	x9, x25, #1
	lsl	x10, x23, #1
	mov	x11, #-6148914691236517206
	movk	x11, #43691
	mov	w12, #255
	ldr	x13, [sp, #8]
L18740c:
	mov	x14, #0
	mov	w15, #1
	bfi	x15, x8, #1, #63
	mul	x15, x15, x24
	udiv	x15, x15, x9
	madd	x15, x15, x0, x22
	mov	x16, x23
L187428:
	umulh	x17, x16, x11
	lsr	x17, x17, #3
	and	x17, x17, #0x1ffffffffffffffc
	add	x17, x15, x17
	add	x1, x13, x14
	ldrb	w2, [x17, #2]
	strb	w2, [x1]
	ldrb	w2, [x17, #1]
	strb	w2, [x1, #1]
	ldrb	w17, [x17]
	strb	w17, [x1, #2]
	strb	w12, [x1, #3]
	add	x16, x16, x10
	add	x14, x14, #4
	cmp	x14, #96
	b.ne	L187428
	add	x8, x8, #1
	add	x13, x13, #96
	cmp	x8, x25
	b.ne	L18740c
	b	L1876a0
L18747c:
	mov	x1, #0
	bl	imp_CVPixelBufferGetBaseAddressOfPlane
	mov	x27, x0
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferGetBaseAddressOfPlane
	mov	x28, x0
	mov	x0, x21
	mov	x1, #0
	bl	imp_CVPixelBufferGetBytesPerRowOfPlane
	str	x0, [sp, #16]
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferGetBytesPerRowOfPlane
	mov	x22, x0
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferGetWidthOfPlane
	str	x0, [sp]
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferGetHeightOfPlane
	ldr	x11, [sp]
	cmp	x27, #0
	cset	w8, eq
	cmp	x28, #0
	cset	w9, eq
	orr	w8, w8, w9
	cmp	x11, #2
	cset	w9, lo
	orr	w8, w8, w9
	cmp	x0, #2
	cset	w9, lo
	orr	w9, w8, w9
	tbz	w9, #0, L18751c
L187508:
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferUnlockBaseAddress
	ldr	x24, [sp, #8]
	b	L187748
L18751c:
	mov	x8, #0
	eor	w9, w9, #0x1
	lsl	x10, x25, #1
	sub	x11, x11, #1
	sub	x12, x0, #1
	lsl	x13, x23, #1
	fmov	d0, #-16.00000000
	adrp	x14, #1564672
	ldr	d1, [x14, #3072]
	nop
	ldr	d2, [x14, #3080]
	nop
	ldr	d3, [x14, #3088]
	mov	x14, #-6148914691236517206
	movk	x14, #43691
	adrp	x15, #1564672
	ldr	d4, [x15, #3096]
	mov	x15, #-4584664420663164928
	adrp	x16, #1564672
	ldr	d5, [x16, #3104]
	mov	w16, #12390
	movk	w16, #13362, lsl #16
	adrp	x17, #1564672
	ldr	d6, [x17, #3112]
	nop
	ldr	d7, #890592
	fmov	d16, xzr
	mov	w17, #255
	ldr	x0, [sp, #8]
L187590:
	mov	x1, #0
	mov	w2, #1
	bfi	x2, x8, #1, #63
	mul	x2, x2, x24
	udiv	x3, x2, x10
	ldr	x2, [sp, #16]
	mul	x2, x3, x2
	lsr	x4, x3, #1
	cmp	x12, x3, lsr #1
	csel	x3, x12, x4, lo
	mul	x3, x3, x22
	mov	x4, x23
L1875c0:
	umulh	x5, x4, x14
	add	x6, x2, x5, lsr #5
	lsr	x7, x5, #6
	ldr	b17, [x27, x6]
	cmp	x11, x5, lsr #6
	csel	x5, x11, x7, lo
	add	x5, x3, x5, lsl #1
	add	x5, x28, x5
	ldr	b18, [x5]
	ucvtf	d17, d17
	ucvtf	d18, d18
	fmov	d19, x15
	fadd	d18, d18, d19
	ldr	b20, [x5, #1]
	ucvtf	d20, d20
	fadd	d19, d20, d19
	fadd	d20, d17, d0
	fmul	d20, d20, d1
	fmul	d21, d18, d2
	fmul	d22, d19, d2
	cmp	w26, w16
	fcsel	d19, d19, d22, eq
	fcsel	d18, d18, d21, eq
	fcsel	d17, d17, d20, eq
	fmul	d20, d19, d3
	fadd	d20, d17, d20
	fmul	d21, d18, d4
	fadd	d21, d17, d21
	fmul	d19, d19, d5
	fadd	d19, d21, d19
	fmul	d18, d18, d6
	fadd	d17, d17, d18
	fmin	d18, d20, d7
	fmaxnm	d18, d18, d16
	fcvtzs	w5, d18
	fmin	d18, d19, d7
	fmaxnm	d18, d18, d16
	fcvtzs	w6, d18
	fmin	d17, d17, d7
	fmaxnm	d17, d17, d16
	fcvtzs	w7, d17
	add	x30, x0, x1
	strb	w5, [x30]
	strb	w6, [x30, #1]
	strb	w7, [x30, #2]
	strb	w17, [x30, #3]
	add	x4, x4, x13
	add	x1, x1, #4
	cmp	x1, #96
	b.ne	L1875c0
	add	x8, x8, #1
	cmp	x8, x25
	cset	w1, lo
	and	w1, w1, w9
	add	x0, x0, #96
	tbnz	w1, #0, L187590
L1876a0:
	mov	x0, x21
	mov	w1, #1
	bl	imp_CVPixelBufferUnlockBaseAddress
	bl	imp_CGColorSpaceCreateDeviceRGB
	mov	x23, x0
	ldr	x24, [sp, #8]
	mov	x0, x24
	mov	w1, #24
	mov	x2, x25
	mov	w3, #8
	mov	w4, #96
	mov	x5, x23
	mov	w6, #16389
	bl	imp_CGBitmapContextCreate
	mov	x22, x0
	mov	x0, x23
	bl	imp_CGColorSpaceRelease
	cbz	x22, L187748
	mov	x0, x22
	bl	imp_CGBitmapContextCreateImage
	mov	x23, x0
	mov	x0, x22
	bl	imp_CGContextRelease
	cbz	x23, L187748
	adrp	x8, #2756608
	ldr	x0, [x8, #2664]
	adrp	x8, #2740224
	ldr	x1, [x8, #680]  // sel imageWithCGImage:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_CGImageRelease
	mov	x0, x24
	bl	imp_free
	cbz	x22, L187754
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	b	L187850
L187748:
	mov	x0, x24
L18774c:
	bl	imp_free
L187750:
	mov	x22, #0
L187754:
	frinta	d0, d8
	fmov	d1, #6.00000000
	fmaxnm	d8, d0, d1
	adrp	x8, #2756608
	ldr	x0, [x8, #3464]
	adrp	x8, #2740224
	ldr	x1, [x8, #648]  // sel imageWithCVPixelBuffer:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fdiv	d0, d9, d11
	fdiv	d1, d8, d10
	add	x8, sp, #72
	bl	imp_CGAffineTransformMakeScale
	adrp	x8, #2752512
	ldr	x1, [x8, #344]  // sel imageByApplyingTransform:
	add	x2, sp, #72
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L187830
	adrp	x8, #4984832
	ldr	x8, [x8, #1184]
	cmn	x8, #1
	b.ne	L1878fc
L1877c8:
	adrp	x8, #4984832
	ldr	x0, [x8, #1176]
	adrp	x8, #2740224
	ldr	x1, [x8, #672]  // sel createCGImage:fromRect:
	fmov	d2, #24.00000000
	fmov	d0, xzr
	fmov	d1, xzr
	mov	x2, x23
	mov	v3.16b, v8.16b
	bl	imp_objc_msgSend
	cbz	x0, L187830
	mov	x24, x0
	adrp	x8, #2756608
	ldr	x0, [x8, #2664]
	adrp	x8, #2740224
	ldr	x1, [x8, #680]  // sel imageWithCGImage:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_CGImageRelease
	b	L187834
L187830:
	mov	x25, #0
L187834:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L187850:
	mov	x0, x22
	bl	imp_objc_release
L187858:
	mov	x0, x20
	bl	imp_objc_autoreleasePoolPop
	ldr	x0, [x19, #40]
	bl	imp_CVPixelBufferRelease
	adrp	x8, #2379776
	ldr	x8, [x8, #768]
	str	x8, [sp, #24]
	nop
	ldr	d0, #888264
	adr	x8, #152
	nop
	str	d0, [sp, #32]
	adrp	x9, #2379776
	add	x9, x9, #2560
	stp	x8, x9, [sp, #40]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	stp	x0, x22, [sp, #56]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2379776
	ldr	x0, [x0, #808]
	add	x1, sp, #24
	bl	imp_dispatch_async
	ldr	x0, [sp, #64]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #240]
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	ldp	d9, d8, [sp, #144]
	ldp	d11, d10, [sp, #128]
	add	sp, sp, #256
	ret
L1878fc:
	adrp	x0, #4984832
	add	x0, x0, #1184
	adrp	x1, #2461696
	add	x1, x1, #2032
	bl	imp_dispatch_once
	b	L1877c8

// @function 187914   
sub_187914:
	adrp	x8, #4984832
	strb	wzr, [x8, #1124]
	ldp	x8, x1, [x0, #32]
	ldr	x2, [x8, #16]
	mov	x0, x8
	br	x2

// @function 18792c   
sub_18792c:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2736128
	ldr	x1, [x8, #976]  // sel rootViewController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x21, #2732032
	ldr	x22, [x21, #3816]  // sel presentedViewController
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L187a44
	adrp	x8, #2736128
	ldr	x20, [x8, #1296]  // sel isBeingDismissed
	ldr	x21, [x21, #3816]
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w25, #0, L187a4c
L1879c0:
	mov	x23, x19
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L187a40
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x22, x21
	tbz	w24, #0, L1879c0
	b	L187a4c
L187a40:
	mov	x23, #0
L187a44:
	mov	x0, x23
	bl	imp_objc_release
L187a4c:
	mov	x0, x19
	bl	imp_objc_autorelease
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 187a70   
sub_187a70:
	stp	d11, d10, [sp, #-64]!
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	ldr	d0, [x0, #40]
	ldr	d1, [x0, #72]
	fdiv	d11, d0, d1
	ldp	d0, d1, [x0, #56]
	fneg	d0, d0
	fmul	d8, d11, d0
	fneg	d0, d1
	fmul	d9, d11, d0
	ldr	x0, [x0, #32]
	adrp	x8, #2732032
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x1, x20
	bl	imp_objc_msgSend
	fmul	d10, d11, d2
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	fmul	d3, d11, d3
	ldr	x0, [x19, #32]
	adrp	x8, #2744320
	ldr	x1, [x8, #1448]  // sel drawViewHierarchyInRect:afterScreenUpdates:
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	w2, #0
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	ldp	d11, d10, [sp], #64
	b	imp_objc_msgSend

// @function 187b00   
sub_187b00:
	ldr	x8, [x0, #32]
	cbz	x8, L187b50
	mov	x9, #0
	ldr	x10, [x0, #40]
	mul	x11, x8, x1
	add	x10, x10, x11, lsl #2
	add	x10, x10, #2
L187b1c:
	ldurb	w11, [x10, #-2]
	ldurb	w12, [x10, #-1]
	ldrb	w13, [x10]
	cmp	w12, w13
	csel	w12, w13, w12, lo
	cmp	w12, w11
	csel	w11, w12, w11, gt
	cmp	w11, #19
	b.ge	L187b58
	add	x9, x9, #1
	add	x10, x10, #4
	cmp	x9, x8
	b.lo	L187b1c
L187b50:
	mov	w0, #1
	ret
L187b58:
	mov	w0, #0
	ret

// @function 187b60   
sub_187b60:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, #0
	mov	w1, #17
	mov	w2, #0
	bl	imp_dispatch_queue_attr_make_with_qos_class
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x0, #2207744
	add	x0, x0, #3522
	mov	x1, x19
	bl	imp_dispatch_queue_create
	adrp	x9, #4984832
	ldr	x8, [x9, #1160]
	str	x0, [x9, #1160]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 187bbc   
sub_187bbc:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2379776
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	adrp	x8, #2756608
	ldr	x19, [x8, #3472]
	adrp	x8, #2379776
	ldr	x8, [x8, #1096]
	ldr	x8, [x8]
	str	x8, [sp, #8]
	adrp	x8, #2756608
	ldr	x0, [x8, #2576]
	adrp	x8, #2732032
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #16]
	adrp	x8, #2756608
	ldr	x0, [x8, #2584]
	adrp	x8, #2732032
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #16
	add	x3, sp, #8
	mov	w4, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2740224
	ldr	x1, [x8, #656]  // sel contextWithOptions:
	mov	x0, x19
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #4984832
	ldr	x8, [x9, #1176]
	str	x0, [x9, #1176]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x8, [sp, #24]
	adrp	x9, #2379776
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L187cb8
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
L187cb8:
	bl	imp___stack_chk_fail

// @function 187cbc   
sub_187cbc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L187e94
	adrp	x0, #2572288  // str "setWantsExtendedDynamicRangeContent:"
	add	x0, x0, #3552
	bl	imp_NSSelectorFromString
	mov	x19, x0
	adrp	x0, #2207744
	add	x0, x0, #60
	bl	imp_objc_getClass
	cbz	x0, L187d48
	adrp	x0, #2207744
	add	x0, x0, #60
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x0, #2572288  // str "setPreferSpdl4HDR:"
	add	x0, x0, #3584
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x20
	bl	imp_class_getInstanceMethod
	cbz	x0, L187d48
	adrp	x0, #2207744
	add	x0, x0, #60
	bl	imp_objc_getClass
	adrp	x8, #2752512
	ldr	x1, [x8, #352]  // sel setPreferSpdl4HDR:
	adr	x2, #368
	nop
	adrp	x3, #4984832
	add	x3, x3, #1192
	bl	imp_MSHookMessageEx
L187d48:
	adrp	x0, #2207744
	add	x0, x0, #3593
	bl	imp_objc_getClass
	cbz	x0, L187da4
	adrp	x0, #2207744
	add	x0, x0, #3593
	bl	imp_objc_getClass
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x1, [x8, #360]  // sel setEnablePlayHDRMode
	adr	x2, #460
	nop
	adrp	x3, #4984832
	add	x3, x3, #1200
	bl	imp_MSHookMessageEx
	adrp	x8, #2752512
	ldr	x1, [x8, #368]  // sel p_adjustBrightnessWhenPlayed
	adr	x2, #624
	nop
	adrp	x3, #4984832
	add	x3, x3, #1208
	mov	x0, x20
	bl	imp_MSHookMessageEx
L187da4:
	adrp	x8, #2760704
	ldr	x0, [x8, #408]
	adrp	x8, #2732032
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x1, x19
	bl	imp_class_getInstanceMethod
	adrp	x21, #2752512
	cbz	x0, L187df0
	adrp	x0, #2207744
	add	x0, x0, #3614
	bl	imp_objc_getClass
	ldr	x1, [x21, #376]
	adr	x2, #684
	nop
	adrp	x3, #4984832
	add	x3, x3, #1216
	bl	imp_MSHookMessageEx
L187df0:
	adrp	x8, #2756608
	ldr	x0, [x8, #3496]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x1, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L187e30
	adrp	x0, #2191360
	add	x0, x0, #844
	bl	imp_objc_getClass
	ldr	x1, [x21, #376]
	adr	x2, #772
	nop
	adrp	x3, #4984832
	add	x3, x3, #1224
	bl	imp_MSHookMessageEx
L187e30:
	adrp	x8, #2756608
	ldr	x0, [x8, #2648]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x0
	adrp	x0, #2572288  // str "setPreferredImageDynamicRange:"
	add	x0, x0, #3616
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L187e94
	adrp	x0, #2191360
	add	x0, x0, #600
	bl	imp_objc_getClass
	adrp	x8, #2752512
	ldr	x1, [x8, #384]  // sel setPreferredImageDynamicRange:
	adr	x2, #836
	nop
	adrp	x3, #4984832
	add	x3, x3, #1232
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_MSHookMessageEx
L187e94:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 187ea4   
sub_187ea4:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4984832
	ldr	x0, [x8, #1192]
	str	x0, [sp, #8]
	adrp	x8, #2756608
	ldr	x0, [x8, #2568]
	adrp	x8, #2732032
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2510848  // str "video.antiHDR"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	bic	w2, w19, w23
	mov	x0, x21
	mov	x1, x20
	ldr	x3, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function 187f3c   
sub_187f3c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2756608
	ldr	x0, [x8, #2568]
	adrp	x8, #2732032
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2510848  // str "video.antiHDR"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L187fdc
	adrp	x8, #4984832
	ldr	w9, [x8, #1240]
	add	w10, w9, #1
	str	w10, [x8, #1240]
	cmp	w9, #1
	b.gt	L187fcc
	adrp	x8, #2756608
	ldr	x0, [x8, #2560]
	adrp	x8, #2732032
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2572288  // str "anti-HDR: TikTok's HDR mode skipped"
	add	x2, x2, #3648
	bl	imp_objc_msgSend
L187fcc:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L187fdc:
	adrp	x8, #4984832
	ldr	x2, [x8, #1200]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 187ffc   
sub_187ffc:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2752512
	ldr	x0, [x8, #2568]
	adrp	x8, #2727936
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2506752  // str "video.antiHDR"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L188068
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L188068:
	adrp	x8, #4980736
	ldr	x2, [x8, #1208]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 188088   
sub_188088:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4980736
	ldr	x0, [x8, #1216]
	str	x0, [sp, #8]
	adrp	x8, #2752512
	ldr	x0, [x8, #2568]
	adrp	x8, #2727936
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2506752  // str "video.antiHDR"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	bic	w2, w19, w23
	mov	x0, x21
	mov	x1, x20
	ldr	x3, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function 188120   
sub_188120:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4980736
	ldr	x0, [x8, #1224]
	str	x0, [sp, #8]
	adrp	x8, #2752512
	ldr	x0, [x8, #2568]
	adrp	x8, #2727936
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2506752  // str "video.antiHDR"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	bic	w2, w19, w23
	mov	x0, x21
	mov	x1, x20
	ldr	x3, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function 1881b8   
sub_1881b8:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #4980736
	ldr	x0, [x8, #1232]
	str	x0, [sp, #8]
	adrp	x8, #2752512
	ldr	x0, [x8, #2568]
	adrp	x8, #2727936
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2506752  // str "video.antiHDR"
	add	x2, x2, #3168
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cmp	w23, #0
	csel	x2, xzr, x19, ne
	mov	x0, x21
	mov	x1, x20
	ldr	x3, [sp, #8]
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function 188254   
sub_188254:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L18835c
	adrp	x0, #2203648
	add	x0, x0, #60
	bl	imp_objc_getClass
	cbz	x0, L18835c
	mov	x19, x0
	adrp	x0, #2568192  // str "setAudioProcessor:"
	add	x0, x0, #3680
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L18835c
	mov	x20, x0
	adrp	x0, #2568192  // str "play"
	add	x0, x0, #3712
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L18835c
	mov	x0, x20
	bl	imp_method_getTypeEncoding
	cbz	x0, L188334
	mov	x19, x0
	adrp	x1, #2203648
	add	x1, x1, #3718
	bl	imp_strstr
	cbz	x0, L18833c
	adrp	x0, #2203648
	add	x0, x0, #60
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #392]  // sel setAudioProcessor:
	adr	x2, #120
	nop
	adrp	x3, #4980736
	add	x3, x3, #1248
	bl	imp_MSHookMessageEx
	adrp	x8, #2736128
	ldr	x1, [x8, #3400]  // sel play
	adr	x2, #372
	nop
	adrp	x3, #4980736
	add	x3, x3, #1256
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_MSHookMessageEx
L188334:
	adrp	x19, #1789952
	add	x19, x19, #3659
L18833c:
	adrp	x8, #2752512
	ldr	x0, [x8, #2560]
	adrp	x8, #2727936
	ldr	x1, [x8, #2712]  // sel log:
	str	x19, [sp]
	adrp	x2, #2568192  // str "sponsor sound: unknown player processor %s, not used"
	add	x2, x2, #3744
	bl	imp_objc_msgSend
L18835c:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 18836c   
sub_18836c:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2772992
	ldr	x22, [x8, #3576]
	adrp	x8, #2752512
	ldr	x0, [x8, #2576]
	adrp	x8, #2727936
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x23
	bl	imp_objc_release
	bl	sub_16fde8
	tbz	w0, #0, L188458
	mov	x0, x21
	bl	sub_16fa50
	mov	x22, x0
	adrp	x8, #4980736
	ldr	w9, [x8, #1264]
	add	w10, w9, #1
	str	w10, [x8, #1264]
	cmp	w9, #2
	b.gt	L188440
	adrp	x8, #2752512
	ldr	x0, [x8, #2560]
	cmp	x22, x21
	adrp	x8, #2568192  // str "set"
	add	x8, x8, #3840
	ccmp	x21, #0, #4, ne
	adrp	x9, #2568192  // str "in front of TikTok's"
	add	x9, x9, #3808
	csel	x8, x9, x8, ne
	adrp	x9, #2727936
	ldr	x1, [x9, #2712]  // sel log:
	str	x8, [sp]
	adrp	x2, #2568192  // str "sponsor sound: player audio processor %@"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
L188440:
	adrp	x8, #4980736
	ldr	x3, [x8, #1248]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	b	L18846c
L188458:
	adrp	x8, #4980736
	ldr	x3, [x8, #1248]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
L18846c:
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	br	x3

// @function 188484   
sub_188484:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	bl	sub_16fde8
	cbz	w0, L188538
	adrp	x22, #2772992
	ldr	x1, [x22, #3576]
	mov	x0, x20
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbnz	x21, L188538
	ldr	x21, [x22, #3576]
	adrp	x8, #2752512
	ldr	x0, [x8, #2576]
	adrp	x8, #2727936
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, #0
	bl	sub_16fa50
	cbz	x0, L188538
	mov	x21, x0
	adrp	x0, #2568192  // str "setAudioProcessor:"
	add	x0, x0, #3680
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
L188538:
	adrp	x8, #4980736
	ldr	x2, [x8, #1256]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 188558   
sub_188558:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2375680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	sub_3df60
	tbnz	w0, #0, L18872c
	adrp	x0, #2203648
	add	x0, x0, #3867
	bl	imp_objc_getClass
	cbz	x0, L18872c
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2568192  // str "showToolTipWithConfig:"
	add	x8, x8, #3872
	adrp	x9, #2568192  // str "dismissBubble"
	add	x9, x9, #3904
	stp	x8, x9, [sp, #72]
	adrp	x8, #2568192  // str "dismissBubbleWithResumePlay:"
	add	x8, x8, #3936
	adrp	x9, #2568192  // str "reset"
	add	x9, x9, #3968
	stp	x8, x9, [sp, #88]
	adrp	x8, #2752512
	ldr	x0, [x8, #2592]
	adrp	x8, #2727936
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #72
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2727936
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #104
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18868c
	ldr	x8, [sp, #16]
	ldr	x22, [x8]
L188624:
	mov	x23, #0
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L188630:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L188648
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L188648:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x23, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceMethod
	cbz	x0, L188724
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	L188630
	mov	x2, sp
	add	x3, sp, #104
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L188624
L18868c:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x0, #2203648
	add	x0, x0, #3867
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2748416
	ldr	x1, [x8, #400]  // sel showToolTipWithConfig:
	adr	x2, #184
	nop
	adrp	x3, #4980736
	add	x3, x3, #1272
	bl	imp_MSHookMessageEx
	adrp	x8, #2748416
	ldr	x1, [x8, #408]  // sel dismissBubble
	adr	x2, #640
	nop
	adrp	x3, #4980736
	add	x3, x3, #1280
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2748416
	ldr	x1, [x8, #416]  // sel dismissBubbleWithResumePlay:
	adr	x2, #684
	nop
	adrp	x3, #4980736
	add	x3, x3, #1288
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2748416
	ldr	x1, [x8, #424]  // sel reset
	adr	x2, #748
	nop
	adrp	x3, #4980736
	add	x3, x3, #1296
	mov	x0, x19
	bl	imp_MSHookMessageEx
	b	L18872c
L188724:
	mov	x0, x20
	bl	imp_objc_release
L18872c:
	ldur	x8, [x29, #-72]
	adrp	x9, #2375680
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L188760
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #320
	ret
L188760:
	bl	imp___stack_chk_fail

// @function 188764   
sub_188764:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #2203648
	add	x0, x0, #3970
	bl	imp_objc_getClass
	mov	x2, x0
	cbz	x0, L1888d0
	adrp	x8, #2727936
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	cbz	w0, L1888d0
	adrp	x8, #2732032
	ldr	x23, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2568192  // str "autoDismiss"
	add	x2, x2, #4000
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #856]  // sel boolValue
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x2, #2568192  // str "stayTime"
	add	x2, x2, #4032
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2732032
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #4980736
	ldr	w9, [x8, #1312]
	add	w10, w9, #1
	str	w10, [x8, #1312]
	cmp	w9, #2
	b.gt	L188870
	adrp	x8, #2752512
	ldr	x0, [x8, #2560]
	adrp	x8, #2727936
	ldr	x1, [x8, #2712]  // sel log:
	str	d8, [sp, #8]
	str	x22, [sp]
	adrp	x2, #2568192  // str "sticker bubble: autoDismiss=%d stay=%.1f s"
	add	x2, x2, #4064
	bl	imp_objc_msgSend
L188870:
	fmov	d0, #6.00000000
	fcmp	d8, d0
	cset	w8, pl
	eor	w9, w22, #0x1
	orr	w8, w9, w8
	tbnz	w8, #0, L1888d0
	adrp	x8, #2752512
	ldr	x0, [x8, #2576]
	adrp	x8, #2727936
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	fmov	d0, #6.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2736128
	ldr	x1, [x8, #760]  // sel setValue:forKey:
	adrp	x3, #2568192  // str "stayTime"
	add	x3, x3, #4032
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L1888d0:
	adrp	x0, #4980736
	add	x0, x0, #1304
	mov	x1, x21
	bl	imp_objc_storeWeak
	bl	imp_CACurrentMediaTime
	adrp	x8, #4980736
	str	d0, [x8, #1320]
	nop
	ldr	x8, [x8, #1272]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	blr	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release
	b	L18892c
	b	L18892c
L18892c:
	cmp	w1, #1
	b.ne	L188940
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L1888d0
L188940:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 188948   
sub_188948:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	adrp	x1, #2572288  // str "dismiss"
	add	x1, x1, #0
	bl	sub_188a58
	tbz	w0, #0, L188978
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L188978:
	adrp	x8, #4980736
	ldr	x2, [x8, #1280]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 188994   
sub_188994:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x1, #2572288  // str "dismiss+play"
	add	x1, x1, #64
	bl	sub_188a58
	tbz	w0, #0, L1889d0
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1889d0:
	adrp	x8, #4980736
	ldr	x3, [x8, #1288]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x3

// @function 1889f4   
sub_1889f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x0, #4980736
	add	x0, x0, #1304
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	bl	imp_objc_release
	cmp	x21, x20
	b.ne	L188a38
	adrp	x0, #4980736
	add	x0, x0, #1304
	mov	x1, #0
	bl	imp_objc_storeWeak
L188a38:
	adrp	x8, #4980736
	ldr	x2, [x8, #1296]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 188a58   
sub_188a58:
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x0, #4980736
	add	x0, x0, #1304
	bl	imp_objc_loadWeakRetained
	cmp	x0, x19
	b.eq	L188aa8
	bl	imp_objc_release
	b	L188acc
L188aa8:
	bl	imp_CACurrentMediaTime
	adrp	x24, #4980736
	ldr	d1, [x24, #1320]
	fsub	d8, d0, d1
	mov	x0, x19
	bl	imp_objc_release
	fmov	d0, #0.50000000
	fcmp	d8, d0
	b.le	L188b00
L188acc:
	mov	w21, #0
L188ad0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	d9, d8, [sp, #32]
	add	sp, sp, #112
	ret
L188b00:
	adrp	x8, #4980736
	ldr	w9, [x8, #1328]
	add	w10, w9, #1
	str	w10, [x8, #1328]
	cmp	w9, #3
	b.gt	L188c08
	adrp	x8, #2752512
	ldr	x0, [x8, #2968]
	adrp	x8, #2732032
	ldr	x1, [x8, #592]  // sel callStackSymbols
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2727936
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L188b70
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	sub	x22, x0, #2
	cmp	x22, #5
	b.ls	L188b74
	mov	w22, #6
	b	L188b74
L188b70:
	mov	x22, #0
L188b74:
	adrp	x8, #2752512
	ldr	x23, [x8, #2560]
	bl	imp_CACurrentMediaTime
	ldr	d1, [x24, #1320]
	fsub	d8, d0, d1
	adrp	x8, #2732032
	ldr	x1, [x8, #872]  // sel subarrayWithRange:
	mov	x0, x21
	mov	w2, #2
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2478080  // str " | "
	add	x2, x2, #1888
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp, #16]
	str	d8, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2572288  // str "sticker bubble: %@ %.2f s after showing \u2014 kept open (%@)"
	add	x2, x2, #32
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
L188c08:
	mov	w21, #1
	b	L188ad0

// @function 188d9c   
sub_188d9c:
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
	sub	sp, sp, #1440
	adrp	x8, #2375680
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2752512
	ldr	x0, [x8, #2568]
	adrp	x8, #2727936
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2502656  // str "feed.scrollAnim"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cmp	x21, #3
	csel	x8, x21, xzr, lo
	str	x8, [sp, #128]
	adrp	x8, #2727936
	ldr	x20, [x8, #3008]  // sel bounds
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fcmp	d3, d0
	b.mi	L189778
	adrp	x8, #2727936
	ldr	x1, [x8, #2984]  // sel layer
	mov	x0, x28
	str	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2736128
	ldr	x1, [x8, #1384]  // sel presentationLayer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2744320
	ldr	x22, [x8, #712]  // sel isTracking
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x19, #2744320
	tbnz	w0, #0, L188ec0
	ldr	x1, [x19, #1816]
	mov	x0, x28
	bl	imp_objc_msgSend
	tbz	w0, #0, L188ec8
L188ec0:
	mov	w21, #0
	b	L188f1c
L188ec8:
	mov	x0, x28
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2744320
	ldr	x1, [x8, #328]  // sel animationKeys
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w21, ne
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L188f1c:
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	tbz	w0, #0, L188f34
	mov	w19, #0
	b	L188f48
L188f34:
	ldr	x1, [x19, #1816]
	mov	x0, x28
	bl	imp_objc_msgSend
	orr	w8, w21, w0
	eor	w19, w8, #0x1
L188f48:
	cmp	x25, #0
	cset	w8, eq
	eor	w9, w21, #0x1
	orr	w8, w8, w9
	str	x25, [sp, #8]
	tbnz	w8, #0, L188f70
	mov	x0, x25
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L188f80
L188f70:
	adrp	x8, #2732032
	ldr	x1, [x8, #232]  // sel contentOffset
	mov	x0, x28
	bl	imp_objc_msgSend
L188f80:
	mov	v8.16b, v1.16b
	adrp	x21, #2752512
	ldr	x0, [x21, #2856]
	adrp	x8, #2732032
	ldr	x1, [x8, #216]  // sel begin
	bl	imp_objc_msgSend
	ldr	x0, [x21, #2856]
	adrp	x8, #2732032
	ldr	x1, [x8, #224]  // sel setDisableActions:
	mov	w2, #1
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	str	q0, [sp, #1280]
	str	q0, [sp, #1264]
	str	q0, [sp, #1248]
	str	q0, [sp, #1232]
	mov	x0, x28
	bl	sub_1899a4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #1232
	add	x3, sp, #1296
	str	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L189754
	mov	x25, x0
	ldr	x8, [sp, #1248]
	ldr	x26, [x8]
	ldr	x8, [sp, #128]
	cmp	x8, #0
	cset	w8, eq
	orr	w27, w8, w19
	add	x8, sp, #976
	add	x9, x8, #96
	add	x8, sp, #1104
	add	x8, x8, #96
	stp	x8, x9, [sp, #88]
	add	x8, sp, #176
	add	x8, x8, #96
	str	x8, [sp, #80]
	fmov	d14, #0.50000000
	adrp	x8, #1556480
	ldr	d15, [x8, #3152]
	fmov	d9, #1.00000000
	nop
	ldr	d0, #882284
	str	d0, [sp, #24]
	nop
	ldr	d0, #882280
	str	d0, [sp, #16]
	nop
	ldr	d0, #882236
	str	d0, [sp, #72]
	nop
	ldr	d0, #882240
	str	d0, [sp, #64]
	adrp	x8, #1556480
	ldr	d0, [x8, #3160]
	str	d0, [sp, #56]
	nop
	ldr	d0, #882136
	str	d0, [sp, #48]
	str	x28, [sp, #112]
L18908c:
	mov	x19, #0
	adrp	x8, #2732032
	ldr	x21, [x8, #56]  // sel center
	adrp	x8, #2740224
	ldr	x9, [x8, #1848]  // sel anchorPoint
	adrp	x8, #2736128
	ldr	x8, [x8, #3736]  // sel setAllowsEdgeAntialiasing:
	str	x8, [sp, #104]
	adrp	x8, #2723840
	ldr	x10, [x8, #3712]  // sel setTransform:
	adrp	x8, #2727936
	ldr	x8, [x8, #240]  // sel setZPosition:
	stp	x8, x9, [sp, #152]
	adrp	x8, #2736128
	ldr	x8, [x8, #3552]  // sel setOpacity:
	stp	x10, x8, [sp, #136]
	adrp	x8, #2723840
	ldr	x8, [x8, #3720]  // sel transform
	str	x8, [sp, #40]
	str	x21, [sp, #120]
L1890dc:
	ldr	x8, [sp, #1248]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	L1890f4
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L1890f4:
	ldr	x8, [sp, #1240]
	ldr	x22, [x8, x19, lsl #3]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	tbnz	w27, #0, L189180
	mov	v12.16b, v3.16b
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	fmul	d0, d3, d14
	fcmp	d12, d0
	b.mi	L189180
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v13.16b, v1.16b
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	fmul	d0, d12, d1
	fsub	d10, d13, d0
	mov	x0, x24
	bl	imp_objc_release
	fsub	d0, d10, d8
	fdiv	d10, d0, d12
	fabs	d13, d10
	fcmp	d13, d15
	fccmp	d13, d9, #0, pl
	b.lt	L189198
L189180:
	mov	x0, x22
	bl	sub_189c2c
L189188:
	add	x19, x19, #1
	cmp	x19, x25
	b.lo	L1890dc
	b	L189734
L189198:
	ldr	x8, [sp, #128]
	cmp	x8, #1
	b.ne	L189318
	fcmp	d10, #0.0
	b.pl	L189628
	fneg	d0, d10
	fmul	d1, d12, d0
	add	x8, sp, #1104
	fmov	d0, xzr
	fmov	d2, xzr
	bl	imp_CATransform3DMakeTranslation
	ldr	d0, [sp, #24]
	fmul	d0, d10, d0
	fadd	d0, d0, d9
	ldr	q1, [sp, #1168]
	ldr	q2, [sp, #1184]
	stp	q1, q2, [sp, #912]
	ldr	q1, [sp, #1200]
	ldr	q2, [sp, #1216]
	stp	q1, q2, [sp, #944]
	ldr	q1, [sp, #1104]
	ldr	q2, [sp, #1120]
	stp	q1, q2, [sp, #848]
	ldr	q1, [sp, #1136]
	ldr	q2, [sp, #1152]
	stp	q1, q2, [sp, #880]
	add	x8, sp, #976
	add	x0, sp, #848
	mov	v1.16b, v0.16b
	mov	v2.16b, v9.16b
	bl	imp_CATransform3DScale
	ldr	q0, [sp, #1040]
	ldr	q1, [sp, #1056]
	str	q0, [sp, #1168]
	str	q1, [sp, #1184]
	ldr	q0, [sp, #1072]
	ldr	q1, [sp, #1088]
	str	q0, [sp, #1200]
	str	q1, [sp, #1216]
	ldp	q0, q1, [sp, #976]
	str	q0, [sp, #1104]
	str	q1, [sp, #1120]
	ldp	q0, q1, [sp, #1008]
	str	q0, [sp, #1136]
	str	q1, [sp, #1152]
	ldr	q0, [sp, #1216]
	ldr	q1, [sp, #1200]
	stp	q1, q0, [sp, #816]
	ldr	q0, [sp, #1184]
	ldr	q1, [sp, #1168]
	stp	q1, q0, [sp, #784]
	ldr	q0, [sp, #1152]
	ldr	q1, [sp, #1136]
	stp	q1, q0, [sp, #752]
	ldr	q0, [sp, #1120]
	ldr	q1, [sp, #1104]
	stp	q1, q0, [sp, #720]
	mov	x0, x22
	ldr	x21, [sp, #168]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldp	q0, q1, [sp, #784]
	stp	q0, q1, [sp, #656]
	ldp	q0, q1, [sp, #816]
	stp	q0, q1, [sp, #688]
	ldp	q0, q1, [sp, #720]
	stp	q0, q1, [sp, #592]
	ldp	q0, q1, [sp, #752]
	stp	q0, q1, [sp, #624]
	add	x2, sp, #592
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	ldr	x21, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #152]
	fmov	d0, #-1.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	d0, [sp, #16]
	fmul	d0, d10, d0
	fcvt	s12, d0
	mov	x0, x22
	bl	sub_189dec
	mov	x29, x29
	b	L189608
L189318:
	fcmp	d10, #0.0
	fmov	d0, #-0.50000000
	fcsel	d11, d14, d0, mi
	fmul	d1, d12, d11
	adrp	x9, #2371584
	ldr	x9, [x9, #136]
	ldp	q0, q2, [x9, #32]
	stp	q0, q2, [sp, #880]
	ldr	q3, [x9, #64]
	str	q3, [sp, #912]
	ldr	x8, [x9, #80]
	str	x8, [sp, #928]
	ldp	q4, q5, [x9]
	stp	q4, q5, [sp, #848]
	ldp	q6, q7, [x9, #96]
	stp	q6, q7, [sp, #304]
	ldr	d16, [sp, #72]
	fmul	d16, d12, d16
	fmov	d17, #-1.00000000
	fdiv	d16, d17, d16
	stp	q0, q2, [sp, #1008]
	str	q3, [sp, #1040]
	str	x8, [sp, #1056]
	stp	q4, q5, [sp, #976]
	str	d16, [sp, #1064]
	ldr	x21, [sp, #96]
	stp	q6, q7, [x21]
	add	x8, sp, #1104
	add	x0, sp, #976
	fmov	d0, xzr
	fmov	d2, xzr
	bl	imp_CATransform3DTranslate
	ldr	q0, [sp, #1136]
	ldr	q1, [sp, #1152]
	stp	q0, q1, [sp, #880]
	ldr	q0, [sp, #1168]
	str	q0, [sp, #912]
	ldr	x8, [sp, #1184]
	ldr	x9, [sp, #1192]
	str	x8, [sp, #928]
	ldr	q0, [sp, #1104]
	ldr	q1, [sp, #1120]
	stp	q0, q1, [sp, #848]
	ldr	x24, [sp, #88]
	ldp	q1, q0, [x24]
	stp	q1, q0, [sp, #304]
	ldr	d0, [sp, #64]
	fmul	d0, d10, d0
	ldp	q1, q2, [sp, #880]
	stp	q1, q2, [sp, #1008]
	ldr	q1, [sp, #912]
	str	q1, [sp, #1040]
	ldp	q1, q2, [sp, #848]
	stp	q1, q2, [sp, #976]
	str	x8, [sp, #1056]
	str	x9, [sp, #1064]
	ldp	q1, q2, [sp, #304]
	stp	q1, q2, [x21]
	add	x8, sp, #1104
	add	x0, sp, #976
	fmov	d2, xzr
	fmov	d3, xzr
	mov	v1.16b, v9.16b
	bl	imp_CATransform3DRotate
	ldr	q0, [sp, #1136]
	ldr	q1, [sp, #1152]
	stp	q0, q1, [sp, #880]
	ldr	q0, [sp, #1168]
	str	q0, [sp, #912]
	ldr	x8, [sp, #1184]
	ldr	x9, [sp, #1192]
	str	x8, [sp, #928]
	ldr	q0, [sp, #1104]
	ldr	q1, [sp, #1120]
	stp	q0, q1, [sp, #848]
	ldp	q1, q0, [x24]
	stp	q1, q0, [sp, #304]
	fnmul	d1, d12, d11
	ldp	q0, q2, [sp, #880]
	stp	q0, q2, [sp, #1008]
	ldr	q0, [sp, #912]
	str	q0, [sp, #1040]
	ldp	q0, q2, [sp, #848]
	stp	q0, q2, [sp, #976]
	str	x8, [sp, #1056]
	str	x9, [sp, #1064]
	ldp	q0, q2, [sp, #304]
	stp	q0, q2, [x21]
	add	x8, sp, #1104
	add	x0, sp, #976
	fmov	d0, xzr
	fmov	d2, xzr
	bl	imp_CATransform3DTranslate
	ldr	q0, [sp, #1136]
	ldr	q1, [sp, #1152]
	stp	q0, q1, [sp, #880]
	ldr	q0, [sp, #1168]
	str	q0, [sp, #912]
	ldr	x8, [sp, #1184]
	ldr	x9, [sp, #1192]
	str	x8, [sp, #928]
	ldr	q0, [sp, #1104]
	ldr	q1, [sp, #1120]
	stp	q0, q1, [sp, #848]
	ldp	q1, q0, [x24]
	stp	q1, q0, [sp, #304]
	ldp	q0, q1, [sp, #880]
	stp	q0, q1, [sp, #1008]
	ldr	q0, [sp, #912]
	str	q0, [sp, #1040]
	ldp	q0, q1, [sp, #848]
	stp	q0, q1, [sp, #976]
	str	x8, [sp, #1056]
	str	x9, [sp, #1064]
	ldp	q0, q1, [sp, #304]
	stp	q0, q1, [x21]
	add	x8, sp, #1104
	add	x0, sp, #976
	ldr	d0, [sp, #56]
	mov	v1.16b, v0.16b
	mov	v2.16b, v9.16b
	bl	imp_CATransform3DScale
	ldr	x8, [sp, #1184]
	ldr	x28, [sp, #1192]
	str	x8, [sp, #928]
	ldr	q0, [sp, #1136]
	ldr	q1, [sp, #1152]
	stp	q0, q1, [sp, #880]
	ldr	q0, [sp, #1168]
	str	q0, [sp, #912]
	ldr	q0, [sp, #1104]
	ldr	q1, [sp, #1120]
	stp	q0, q1, [sp, #848]
	ldp	q1, q0, [x24]
	stp	q1, q0, [sp, #304]
	mov	x0, x22
	ldr	x21, [sp, #168]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #104]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldp	q0, q1, [sp, #880]
	stp	q0, q1, [sp, #208]
	ldr	q0, [sp, #912]
	str	q0, [sp, #240]
	ldr	x8, [sp, #928]
	ldp	q0, q1, [sp, #848]
	stp	q0, q1, [sp, #176]
	stp	x8, x28, [sp, #256]
	ldr	x28, [sp, #112]
	ldp	q1, q0, [sp, #304]
	ldr	x8, [sp, #80]
	stp	q1, q0, [x8]
	add	x2, sp, #176
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	mov	x1, x21
	ldr	x21, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, xzr
	ldr	x1, [sp, #152]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	d0, [sp, #48]
	fmul	d0, d13, d0
	fcvt	s12, d0
	mov	x0, x22
	bl	sub_189dec
	mov	x29, x29
L189608:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #144]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	b	L189188
L189628:
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L189658
	add	x8, sp, #464
	mov	x0, x24
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	b	L18966c
L189658:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #528]
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #464]
L18966c:
	add	x0, sp, #464
	bl	imp_CATransform3DIsIdentity
	mov	x28, x0
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w28, #0, L1896d8
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2371584
	ldr	x8, [x8, #136]
	ldp	q0, q1, [x8, #64]
	stp	q0, q1, [sp, #400]
	ldp	q0, q1, [x8, #96]
	stp	q0, q1, [sp, #432]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #336]
	ldp	q0, q1, [x8, #32]
	stp	q0, q1, [sp, #368]
	add	x2, sp, #336
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L1896d8:
	mov	x0, x22
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #152]
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	sub_189dec
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	s0, wzr
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	ldr	x28, [sp, #112]
	b	L189188
L189734:
	add	x2, sp, #1232
	add	x3, sp, #1296
	mov	x0, x23
	ldr	x1, [sp, #32]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L18908c
L189754:
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2748416
	ldr	x0, [x8, #2856]
	adrp	x8, #2727936
	ldr	x1, [x8, #248]  // sel commit
	bl	imp_objc_msgSend
	ldr	x0, [sp, #8]
	bl	imp_objc_release
L189778:
	mov	x0, x28
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2371584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1897c8
	add	sp, sp, #1440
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
L1897c8:
	bl	imp___stack_chk_fail

// @function 1897cc   
sub_1897cc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L1897ec
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L1897ec:
	adrp	x0, #2183168
	add	x0, x0, #346
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #3352]  // sel setContentOffset:
	adr	x2, #116
	nop
	adrp	x3, #4976640
	add	x3, x3, #1360
	bl	imp_MSHookMessageEx
	adrp	x8, #2727936
	ldr	x1, [x8, #264]  // sel setContentOffset:animated:
	adr	x2, #156
	nop
	adrp	x3, #4976640
	add	x3, x3, #1368
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2199552
	add	x0, x0, #4086
	bl	imp_objc_getClass
	cbnz	x0, L189854
	adrp	x0, #2203648
	add	x0, x0, #10
	bl	imp_objc_getClass
L189854:
	adrp	x8, #2727936
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #164
	nop
	adrp	x3, #4976640
	add	x3, x3, #1376
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx

// @function 189878   
sub_189878:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4976640
	ldr	x8, [x8, #1360]
	blr	x8
	mov	x0, x19
	mov	w1, #0
	bl	sub_189fcc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 1898bc   
sub_1898bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #4976640
	ldr	x8, [x8, #1368]
	blr	x8
	mov	x0, x19
	mov	w1, #1
	bl	sub_189fcc
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 189900   
sub_189900:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #4976640
	ldr	x8, [x8, #1376]
	blr	x8
	adrp	x8, #2748416
	ldr	x0, [x8, #2568]
	adrp	x8, #2723840
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2498560  // str "feed.scrollAnim"
	add	x2, x2, #1920
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	sub	x8, x21, #1
	cmp	x8, #1
	b.hi	L189980
	mov	x0, x19
	bl	sub_18a320
	cbz	w0, L189980
	mov	x0, x19
	bl	sub_188d9c
L189980:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_end_catch

// @function 1899a4   
sub_1899a4:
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
	adrp	x8, #2371584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2752512
	ldr	x0, [x8, #40]
	adrp	x8, #2723840
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2723840
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L189a30
	adrp	x8, #2727936
	ldr	x1, [x8, #1872]  // sel visibleCells
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L189a68
L189a30:
	adrp	x8, #2748416
	ldr	x0, [x8, #2688]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L189a74
	adrp	x8, #2727936
	ldr	x1, [x8, #1872]  // sel visibleCells
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
L189a68:
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	b	L189bdc
L189a74:
	adrp	x8, #2748416
	ldr	x0, [x8, #2784]
	adrp	x8, #2723840
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]
	adrp	x8, #2723840
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2727936
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L189bd4
	mov	x24, x0
	ldr	x8, [sp, #32]
	ldr	x23, [x8]
	fmov	d10, #2.00000000
	nop
	ldr	d11, #879488
L189b0c:
	mov	x20, #0
	adrp	x8, #2727936
	ldr	x25, [x8, #1464]  // sel isHidden
	nop
	ldr	x26, [x8, #160]
	adrp	x8, #2723840
	ldr	x27, [x8, #3936]  // sel addObject:
L189b28:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L189b40
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L189b40:
	ldr	x8, [sp, #24]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	mov	x1, x25
	bl	imp_objc_msgSend
	tbnz	w0, #0, L189ba8
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	fabd	d0, d3, d8
	fcmp	d0, d10
	b.pl	L189ba8
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d2, d11
	fcmp	d9, d0
	b.le	L189ba8
	ldr	x0, [sp, #8]
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
L189ba8:
	add	x20, x20, #1
	cmp	x20, x24
	b.lo	L189b28
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x22
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L189b0c
L189bd4:
	mov	x0, x22
	bl	imp_objc_release
L189bdc:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2371584
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L189c28
	ldr	x0, [sp, #8]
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
L189c28:
	bl	imp___stack_chk_fail

// @function 189c2c   
sub_189c2c:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2723840
	ldr	x20, [x8, #2984]  // sel layer
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L189c88
	adrp	x8, #2723840
	ldr	x1, [x8, #3720]  // sel transform
	add	x8, sp, #128
	mov	x0, x21
	bl	imp_objc_msgSend
	b	L189c9c
L189c88:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
L189c9c:
	add	x0, sp, #128
	bl	imp_CATransform3DIsIdentity
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbnz	w22, #0, L189d0c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2371584
	ldr	x8, [x8, #136]
	ldp	q0, q1, [x8, #64]
	stp	q0, q1, [sp, #64]
	ldp	q0, q1, [x8, #96]
	stp	q0, q1, [sp, #96]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldp	q0, q1, [x8, #32]
	stp	q0, q1, [sp, #32]
	adrp	x8, #2723840
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L189d0c:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2740224
	ldr	x1, [x8, #392]  // sel zPosition
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	fcmp	d8, #0.0
	b.eq	L189d74
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2727936
	ldr	x1, [x8, #240]  // sel setZPosition:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L189d74:
	adrp	x8, #2768896
	ldr	x1, [x8, #3584]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L189dc0
	adrp	x8, #2736128
	ldr	x1, [x8, #2504]  // sel opacity
	mov	x0, x20
	bl	imp_objc_msgSend
	fcmp	s0, #0.0
	b.eq	L189dc0
	adrp	x8, #2736128
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	mov	x0, x20
	bl	imp_objc_msgSend
L189dc0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	add	sp, sp, #336
	ret

// @function 189dec   
sub_189dec:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2768896
	ldr	x1, [x23, #3584]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L189e30
	mov	x20, x0
	adrp	x8, #2723840
	ldr	x21, [x8, #2984]  // sel layer
	b	L189ef8
L189e30:
	adrp	x8, #2748416
	ldr	x0, [x8, #3496]
	adrp	x8, #2723840
	ldr	x21, [x8, #2984]  // sel layer
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2748416
	ldr	x0, [x8, #2696]
	adrp	x8, #2723840
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x22, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2736128
	ldr	x1, [x8, #3552]  // sel setOpacity:
	fmov	s0, wzr
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2723840
	ldr	x1, [x8, #4088]  // sel setName:
	adrp	x2, #2568192  // str "cld.scrollShade"
	add	x2, x2, #96
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2727936
	ldr	x1, [x8, #240]  // sel setZPosition:
	nop
	ldr	d0, #879184
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x1, [x23, #3584]
	mov	x0, x19
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L189ef8:
	adrp	x8, #2732032
	ldr	x1, [x8, #208]  // sel superlayer
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cmp	x22, x23
	b.eq	L189f70
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2727936
	ldr	x1, [x8]  // sel addSublayer:
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L189f70:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2723840
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2723840
	ldr	x1, [x8, #3120]  // sel setFrame:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 189fcc   
sub_189fcc:
	sub	sp, sp, #288
	stp	x26, x25, [sp, #208]
	stp	x24, x23, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	mov	x20, x1
	adrp	x8, #2371584
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x25, #2744320
	ldr	x0, [x25, #2568]
	adrp	x8, #2719744
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2719744
	ldr	x22, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2494464  // str "feed.scrollAnim"
	add	x2, x2, #1920
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	sub	x8, x24, #1
	cmp	x8, #2
	b.lo	L18a134
	adrp	x21, #2764800
	ldr	x1, [x21, #3592]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L18a2e0
	ldr	x1, [x21, #3592]
	mov	x0, x19
	mov	x2, #0
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x19
	bl	sub_1899a4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2719744
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18a2d8
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x23, [x8]
L18a0dc:
	mov	x24, #0
L18a0e0:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	L18a0f8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L18a0f8:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x24, lsl #3]
	bl	sub_189c2c
	add	x24, x24, #1
	cmp	x24, x22
	b.lo	L18a0e0
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L18a0dc
	b	L18a2d8
L18a134:
	mov	x0, x19
	bl	sub_18a320
	cbz	w0, L18a2e0
	adrp	x8, #2764800
	ldr	x23, [x8, #3592]
	adrp	x8, #2744320
	ldr	x0, [x8, #2576]
	adrp	x8, #2719744
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x24
	bl	imp_objc_release
	tbnz	w20, #0, L18a194
	mov	x0, x19
	bl	sub_188d9c
L18a194:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x25, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2494464  // str "feed.scrollAnim"
	add	x2, x2, #1920
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	sub	x8, x22, #1
	cmp	x8, #1
	b.hi	L18a2d8
	adrp	x0, #4972544
	add	x0, x0, #1336
	mov	x1, x20
	bl	imp_objc_storeWeak
	bl	imp_CACurrentMediaTime
	nop
	ldr	d1, #878048
	fadd	d0, d0, d1
	adrp	x8, #4972544
	str	d0, [x8, #1344]
	adrp	x22, #4972544
	ldr	x8, [x22, #1352]
	cbnz	x8, L18a2d8
	adrp	x8, #2744320
	ldr	x21, [x8, #3576]
	adrp	x8, #2748416
	ldr	x0, [x8, #416]
	adrp	x8, #2719744
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2727936
	ldr	x3, [x8, #1584]  // sel tick:
	nop
	ldr	x1, [x8, #1592]
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x22, #1352]
	str	x0, [x22, #1352]
	mov	x0, x8
	bl	imp_objc_release
	mov	w8, #1114636288
	fmov	s0, w8
	mov	w8, #1123024896
	fmov	s1, w8
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x22, #1352]
	adrp	x8, #2727936
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
	ldr	x21, [x22, #1352]
	adrp	x8, #2744320
	ldr	x0, [x8, #3584]
	adrp	x8, #2727936
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2367488
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #2727936
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L18a2d8:
	mov	x0, x20
	bl	imp_objc_release
L18a2e0:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-72]
	adrp	x9, #2367488
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18a31c
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x24, x23, [sp, #224]
	ldp	x26, x25, [sp, #208]
	add	sp, sp, #288
	ret
L18a31c:
	bl	imp___stack_chk_fail

// @function 18a320   
sub_18a320:
	sub	sp, sp, #160
	stp	d11, d10, [sp, #32]
	stp	d9, d8, [sp, #48]
	stp	x28, x27, [sp, #64]
	stp	x26, x25, [sp, #80]
	stp	x24, x23, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2764800
	ldr	x1, [x24, #3600]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L18a384
	adrp	x8, #2723840
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x26, x0
	b	L18a444
L18a384:
	adrp	x8, #2719744
	ldr	x21, [x8, #3008]  // sel bounds
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v9.16b, v2.16b
	mov	v8.16b, v3.16b
	adrp	x8, #2723840
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cmp	x22, #0
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fccmp	d8, d0, #8, ne
	b.mi	L18a440
	adrp	x28, #2744320
	ldr	x0, [x28, #3368]
	adrp	x8, #2723840
	ldr	x25, [x8, #3960]  // sel mainScreen
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	nop
	ldr	d11, #877140
	fmul	d0, d3, d11
	fcmp	d8, d0
	b.mi	L18a438
	adrp	x8, #2723840
	ldr	x22, [x8, #168]  // sel contentSize
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fmov	d1, #1.00000000
	fadd	d1, d9, d1
	fcmp	d0, d1
	b.le	L18a480
L18a438:
	mov	x0, x23
	bl	imp_objc_release
L18a440:
	mov	w26, #0
L18a444:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x26
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	x24, x23, [sp, #96]
	ldp	x26, x25, [sp, #80]
	ldp	x28, x27, [sp, #64]
	ldp	d9, d8, [sp, #48]
	ldp	d11, d10, [sp, #32]
	add	sp, sp, #160
	ret
L18a480:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v1.16b
	fmov	d10, #1.50000000
	fmul	d8, d8, d10
	mov	x0, x23
	bl	imp_objc_release
	fcmp	d9, d8
	b.mi	L18a440
	adrp	x8, #2719744
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	str	x1, [sp, #24]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2723840
	ldr	x23, [x8, #616]  // sel containsString:
	adrp	x2, #2531328  // str "Feed"
	add	x2, x2, #1824
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L18a538
	adrp	x2, #2564096  // str "Table"
	add	x2, x2, #128
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18a530
	adrp	x2, #2564096  // str "Collection"
	add	x2, x2, #160
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18a530
	adrp	x2, #2564096  // str "Scroll"
	add	x2, x2, #192
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L18a538
L18a530:
	mov	w26, #1
	b	L18a648
L18a538:
	adrp	x8, #2740224
	ldr	x1, [x8, #432]  // sel isPagingEnabled
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L18a5e4
	str	x27, [sp, #8]
	adrp	x8, #2723840
	ldr	x26, [x8, #1592]  // sel nextResponder
	mov	x0, x19
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L18a5ec
	mov	x27, x0
	str	x23, [sp]
	str	x22, [sp, #16]
	adrp	x8, #2719744
	ldr	x23, [x8, #2936]  // sel isKindOfClass:
	adrp	x22, #2744320
L18a588:
	ldr	x0, [x22, #3104]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	w0, L18a5f8
	mov	x0, x27
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	mov	x27, x28
	cbnz	x28, L18a588
	mov	w26, #0
	ldp	x27, x22, [sp, #8]
	adrp	x28, #2744320
	ldr	x23, [sp]
	b	L18a648
L18a5e4:
	mov	w26, #0
	b	L18a648
L18a5ec:
	mov	w26, #0
	ldr	x27, [sp, #8]
	b	L18a648
L18a5f8:
	mov	x0, x27
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2531328  // str "Feed"
	add	x2, x2, #1824
	ldr	x22, [sp]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x23
	mov	x23, x22
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldp	x27, x22, [sp, #8]
	adrp	x28, #2744320
L18a648:
	adrp	x2, #2535424  // str "Comment"
	add	x2, x2, #1024
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18a690
	adrp	x2, #2531328  // str "Profile"
	add	x2, x2, #2400
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18a690
	adrp	x2, #2531328  // str "Live"
	add	x2, x2, #1952
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	w0, L18a694
L18a690:
	mov	w26, #0
L18a694:
	ldr	x0, [x28, #3368]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	v8.16b, v3.16b
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2723840
	ldr	x25, [x8, #1408]  // sel superview
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	cbz	x0, L18a7b0
	cbz	w26, L18a7b0
	stp	x27, x22, [sp, #8]
	adrp	x8, #2719744
	ldr	x27, [x8, #2936]  // sel isKindOfClass:
	fmul	d9, d8, d11
	adrp	x22, #2744320
	mov	x23, x28
L18a700:
	ldr	x0, [x22, #2824]
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x23
	mov	x1, x27
	bl	imp_objc_msgSend
	cbz	w0, L18a744
	mov	x0, x23
	bl	imp_objc_retain
	mov	x28, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	fcmp	d3, d9
	b.ge	L18a74c
	mov	w26, #1
	b	L18a778
L18a744:
	mov	w26, #1
	b	L18a780
L18a74c:
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	v8.16b, v1.16b
	mov	x0, x28
	mov	x1, x21
	bl	imp_objc_msgSend
	fmul	d0, d3, d10
	fcmp	d8, d0
	mov	w8, #1
	csel	w26, w8, wzr, le
L18a778:
	mov	x0, x28
	bl	imp_objc_release
L18a780:
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x28, L18a7ac
	mov	x23, x28
	tbnz	w26, #0, L18a700
L18a7ac:
	ldr	x27, [sp, #8]
L18a7b0:
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x21, [x24, #3600]
	adrp	x8, #2744320
	ldr	x0, [x8, #2576]
	adrp	x8, #2719744
	ldr	x1, [x8, #2728]  // sel numberWithBool:
	mov	x2, x26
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
	b	L18a444

// @function 18a808   
sub_18a808:
	mov	w0, #0
	ret

// @function 18abb0   
sub_18abb0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #2744320
	ldr	x0, [x8, #2608]
	bl	imp_objc_alloc_init
	adrp	x9, #4972544
	ldr	x8, [x9, #1384]
	str	x0, [x9, #1384]
	mov	x0, x8
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 18b3bc   
sub_18b3bc:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #4968448
	ldr	x8, [x8, #1488]
	cmn	x8, #1
	b.ne	L18b468
L18b3dc:
	adrp	x8, #4968448
	ldr	x8, [x8, #1472]
	adrp	x20, #4968448
	ldr	x9, [x20, #1480]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.eq	L18b454
	adrp	x9, #2363392
	ldr	x9, [x9, #1016]
	ldr	x0, [x9]
	adrp	x1, #2195456
	add	x1, x1, #4046
	blr	x8
	cbz	x0, L18b454
	mov	x19, x0
	str	wzr, [sp, #12]
	ldr	x8, [x20, #1480]
	add	x1, sp, #12
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	imp_CFRelease
	cmp	w20, #0
	cset	w8, eq
	ldr	w9, [sp, #12]
	and	w9, w9, #0x6
	cmp	w9, #2
	cset	w9, eq
	orr	w0, w8, w9
	b	L18b458
L18b454:
	mov	w0, #1
L18b458:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret
L18b468:
	adrp	x0, #4968448
	add	x0, x0, #1488
	adrp	x1, #2445312
	add	x1, x1, #3424
	bl	imp_dispatch_once
	b	L18b3dc

// @function 18c22c   
sub_18c22c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #432
	mov	x19, x1
	adrp	x8, #2359296
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2711552
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18c430
	ldr	x8, [sp, #112]
	ldr	x24, [x8]
	adrp	x22, #1773568
	add	x22, x22, #2508
	str	x19, [sp, #24]
	str	x24, [sp, #8]
L18c2c4:
	mov	x27, #0
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	str	x25, [sp, #16]
L18c2d4:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L18c2ec
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L18c2ec:
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_NSClassFromString
	cbz	x0, L18c3ec
	mov	x23, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x24, x0
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18c3dc
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
L18c338:
	mov	x26, #0
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L18c344:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L18c35c
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L18c35c:
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x26, lsl #3]
	bl	imp_NSSelectorFromString
	mov	x25, x0
	mov	x0, x23
	mov	x1, x25
	mov	w2, #64
	mov	x3, x22
	bl	sub_192d68
	cbz	w0, L18c39c
	mov	x0, x23
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L18c41c
L18c39c:
	add	x26, x26, #1
	cmp	x19, x26
	b.ne	L18c344
	b	L18c3c0
	cmp	w1, #1
	b.ne	L18c48c
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18c39c
L18c3c0:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x24
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L18c338
L18c3dc:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x25, x19, [sp, #16]
	ldr	x24, [sp, #8]
L18c3ec:
	add	x27, x27, #1
	cmp	x27, x25
	b.ne	L18c2d4
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, #0
	cbnz	x0, L18c2c4
	b	L18c434
L18c41c:
	mov	x25, x0
	mov	x0, x24
	bl	imp_objc_release
	ldr	x19, [sp, #24]
	b	L18c434
L18c430:
	mov	x25, #0
L18c434:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2359296
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18c488
	mov	x0, x25
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L18c488:
	bl	imp___stack_chk_fail
L18c48c:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18c494   
sub_18c494:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L18c5a0
	adrp	x8, #2711552
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18c5a0
	adrp	x8, #2715648
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2736128
	ldr	x0, [x8, #2632]
	adrp	x8, #2711552
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2711552
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L18c54c
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18c54c
	mov	x0, x21
	bl	imp_objc_retain
	b	L18c588
L18c54c:
	adrp	x8, #2736128
	ldr	x0, [x8, #2576]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L18c598
	adrp	x8, #2715648
	ldr	x1, [x8, #936]  // sel stringValue
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18c588:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L18c5a4
L18c598:
	mov	x0, x21
	bl	imp_objc_release
L18c5a0:
	mov	x22, #0
L18c5a4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L18c5e0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18c5a0
L18c5e0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18c850   
sub_18c850:
	ldr	x0, [x0, #32]
	adrp	x8, #2732032
	ldr	x1, [x8, #576]  // sel handleAccountSwitchIfNeeded
	b	imp_objc_msgSend

// @function 18e45c   
sub_18e45c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #512
	adrp	x8, #2351104
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	cbz	x0, L18e894
	adrp	x8, #2727936
	ldr	x0, [x8, #2632]
	adrp	x8, #2703360
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2703360
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18e4ec
	adrp	x8, #2703360
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cmp	x0, #0
	csel	x0, xzr, x19, eq
	bl	imp_objc_retain
	b	L18e528
L18e4ec:
	adrp	x8, #2727936
	ldr	x0, [x8, #2792]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18e530
	adrp	x8, #2715648
	ldr	x1, [x8, #4064]  // sel absoluteString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18e528:
	mov	x22, x0
	b	L18e8c8
L18e530:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	adrp	x8, #2506752  // str "originURLList"
	add	x8, x8, #1728
	adrp	x9, #2510848  // str "urlList"
	add	x9, x9, #2144
	stp	x8, x9, [x29, #-256]
	adrp	x8, #2506752  // str "URLList"
	add	x8, x8, #608
	adrp	x9, #2560000  // str "urls"
	add	x9, x9, #3488
	stp	x8, x9, [x29, #-240]
	adrp	x8, #2727936
	ldr	x0, [x8, #2592]
	adrp	x8, #2703360
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2703360
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18e754
	ldr	x8, [sp, #128]
	adrp	x9, #2707456
	ldr	x27, [x8]
	adrp	x8, #2703360
	adrp	x10, #2703360
	adrp	x11, #2703360
	adrp	x12, #2715648
	stp	x20, x23, [sp]
L18e5d0:
	mov	x26, #0
	ldr	x25, [x9, #1664]
	ldr	x9, [x8, #3520]
	ldr	x8, [x10, #3560]
	stp	x8, x9, [sp, #32]
	ldr	x9, [x11, #2944]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
	ldr	x8, [x12, #4064]
	stp	x8, x9, [sp, #16]
L18e5f8:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L18e610
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L18e610:
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x19
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	adrp	x8, #2727936
	ldr	x0, [x8, #2592]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18e6ec
	mov	x0, x28
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	cbz	x0, L18e6ec
	mov	x0, x28
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2727936
	ldr	x0, [x8, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18e6b0
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	cbnz	x0, L18e8a4
L18e6b0:
	adrp	x8, #2727936
	ldr	x0, [x8, #2792]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18e6e4
	mov	x0, x20
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	b	L18e8a8
L18e6e4:
	mov	x0, x20
	bl	imp_objc_release
L18e6ec:
	mov	x0, x28
	bl	imp_objc_release
L18e6f4:
	add	x26, x26, #1
	cmp	x23, x26
	b.ne	L18e5f8
	b	L18e71c
	b	L18e708
L18e708:
	cmp	w1, #1
	b.ne	L18e910
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18e6f4
L18e71c:
	add	x2, sp, #112
	sub	x3, x29, #224
	mov	x0, x24
	ldr	x23, [sp, #8]
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x20, [sp]
	adrp	x9, #2707456
	adrp	x8, #2703360
	adrp	x10, #2703360
	adrp	x11, #2703360
	adrp	x12, #2715648
	cbnz	x0, L18e5d0
L18e754:
	mov	x0, x24
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	adrp	x8, #2560000  // str "URI"
	add	x8, x8, #3520
	stp	q0, q0, [sp, #48]
	adrp	x9, #2560000  // str "uri"
	add	x9, x9, #3552
	adrp	x10, #2539520  // str "url"
	add	x10, x10, #1856
	stp	x8, x9, [sp, #176]
	adrp	x8, #2498560  // str "URL"
	add	x8, x8, #96
	stp	x10, x8, [sp, #192]
	adrp	x8, #2727936
	ldr	x0, [x8, #2592]
	add	x2, sp, #176
	mov	x1, x20
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #48
	add	x3, sp, #208
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18e88c
	ldr	x8, [sp, #64]
	ldr	x25, [x8]
	adrp	x8, #2703360
	adrp	x9, #2707456
	adrp	x20, #2506752  // str "http"
	add	x20, x20, #640
L18e7e4:
	mov	x27, x23
	mov	x28, #0
	ldr	x23, [x8, #2944]
	ldr	x24, [x9, #520]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L18e7fc:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L18e814
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L18e814:
	ldr	x8, [sp, #56]
	ldr	x1, [x8, x28, lsl #3]
	mov	x0, x19
	bl	sub_18c494
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	cbz	x0, L18e850
	mov	x0, x22
	mov	x1, x24
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18e89c
L18e850:
	mov	x0, x22
	bl	imp_objc_release
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	L18e7fc
	add	x2, sp, #48
	add	x3, sp, #208
	mov	x0, x21
	mov	x23, x27
	mov	x1, x27
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2703360
	adrp	x9, #2707456
	cbnz	x0, L18e7e4
L18e88c:
	mov	x0, x21
	bl	imp_objc_release
L18e894:
	mov	x22, #0
	b	L18e8c8
L18e89c:
	mov	x0, x21
	b	L18e8c4
L18e8a4:
	mov	x0, x20
L18e8a8:
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x24
L18e8c4:
	bl	imp_objc_release
L18e8c8:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2351104
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18e90c
	mov	x0, x22
	add	sp, sp, #512
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L18e90c:
	bl	imp___stack_chk_fail
L18e910:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18e918   
sub_18e918:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	cbz	x19, L18ea3c
	adrp	x8, #2703360
	ldr	x22, [x8, #2944]  // sel length
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18ea3c
	adrp	x8, #2707456
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x25, #2727936
	ldr	x0, [x25, #2576]
	adrp	x8, #2703360
	ldr	x23, [x8, #2928]  // sel class
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2703360
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L18e9c4
	mov	x0, x21
	bl	imp_objc_retain
	b	L18ea24
L18e9c4:
	adrp	x8, #2727936
	ldr	x0, [x8, #2632]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L18ea34
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L18ea34
	ldr	x22, [x25, #2576]
	adrp	x8, #2707456
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x21
	bl	imp_objc_msgSend
	adrp	x8, #2703360
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L18ea24:
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L18ea40
L18ea34:
	mov	x0, x21
	bl	imp_objc_release
L18ea3c:
	mov	x22, #0
L18ea40:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	b	imp_objc_autoreleaseReturnValue
	cmp	w1, #1
	b.ne	L18ea80
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L18ea3c
L18ea80:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 18fc88   
sub_18fc88:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #2719744
	ldr	x1, [x9, #768]  // sel captureFavoriteItems:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 18fc9c   
sub_18fc9c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2715648
	ldr	x1, [x8, #3368]  // sel valueForKeyPath:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
L18fce4:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #0
	b	L18fce4

// @function 18fd18   
sub_18fd18:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	adrp	x8, #2347008
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2723840
	ldr	x0, [x8, #2592]
	adrp	x8, #2699264
	ldr	x20, [x8, #2928]  // sel class
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2699264
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18fe70
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2699264
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L18fe8c
	str	x19, [sp]
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x8, #2703360
	adrp	x28, #2723840
	adrp	x24, #2502656  // str "http"
	add	x24, x24, #640
L18fdd8:
	mov	x23, #0
	ldr	x25, [x8, #520]
	cmp	x0, #1
	csinc	x19, x0, xzr, hi
L18fde8:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L18fe00
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L18fe00:
	ldr	x8, [sp, #24]
	ldr	x26, [x8, x23, lsl #3]
	ldr	x0, [x28, #2632]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L18fe3c
	mov	x0, x26
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L18fe78
L18fe3c:
	add	x23, x23, #1
	cmp	x19, x23
	b.ne	L18fde8
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2703360
	cbnz	x0, L18fdd8
	mov	x20, #0
	b	L18fe84
L18fe70:
	mov	x20, #0
	b	L18fe98
L18fe78:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x20, x0
L18fe84:
	ldr	x19, [sp]
	b	L18fe90
L18fe8c:
	mov	x20, #0
L18fe90:
	mov	x0, x21
	bl	imp_objc_release
L18fe98:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2347008
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L18fedc
	mov	x0, x20
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	b	imp_objc_autoreleaseReturnValue
L18fedc:
	bl	imp___stack_chk_fail
