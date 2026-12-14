// @function 1bcfc0 CLDZeroG +shared @16@0:8
CLDZeroG_class_shared_1bcfc0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	adrp	x8, #4767744
	ldr	x8, [x8, #2232]
	cmn	x8, #1
	b.ne	L1bcfe8
L1bcfd8:
	adrp	x8, #4767744
	ldr	x0, [x8, #2224]
	ldp	x29, x30, [sp], #16
	b	imp_objc_retainAutoreleaseReturnValue
L1bcfe8:
	adrp	x0, #4767744
	add	x0, x0, #2232
	adrp	x1, #2248704
	add	x1, x1, #1632
	bl	imp_dispatch_once
	b	L1bcfd8

// @function 1bd034 CLDZeroG -floating B16@0:8
CLDZeroG_floating_1bd034:
	ldr	x8, [x0, #8]
	cmp	x8, #0
	cset	w0, ne
	ret

// @function 1bd044 CLDZeroG -motionManager @16@0:8
CLDZeroG_motionManager_1bd044:
	ldr	x0, [x0, #32]
	b	imp_objc_retainAutoreleaseReturnValue

// @function 1bd04c CLDZeroG -toggle v16@0:8
CLDZeroG_toggle_1bd04c:
	adrp	x8, #2531328
	add	x8, x8, #2224
	adrp	x9, #2531328
	add	x9, x9, #2216
	ldr	x10, [x0, #8]
	cmp	x10, #0
	csel	x8, x8, x9, eq
	ldr	x1, [x8]
	b	imp_objc_msgSend

// @function 1bd070 CLDZeroG -lift v16@0:8
CLDZeroG_lift_1bd070:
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
	sub	sp, sp, #1568
	str	x0, [sp, #320]
	adrp	x8, #2158592
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #544]
	stp	q0, q0, [sp, #576]
	adrp	x8, #2535424
	ldr	x0, [x8, #2992]
	adrp	x8, #2514944
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2514944
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2510848
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #544
	add	x3, sp, #1120
	mov	x0, x22
	str	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1be240
	mov	x24, x0
	mov	x19, #0
	ldr	x8, [sp, #560]
	ldr	x21, [x8]
	adrp	x25, #2535424
	adrp	x26, #2514944
	str	x21, [sp, #296]
L1bd140:
	mov	x23, #0
	adrp	x8, #2510848
	ldr	x27, [x8, #2928]  // sel class
	nop
	ldr	x28, [x8, #2936]
	adrp	x8, #2514944
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x28, [sp, #304]
	stp	x27, x24, [sp, #328]
L1bd164:
	ldr	x8, [sp, #560]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L1bd17c
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L1bd17c:
	ldr	x8, [sp, #552]
	ldr	x20, [x8, x23, lsl #3]
	ldr	x0, [x25, #3000]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L1bd288
	mov	x21, x22
	movi	v0.16b, #0
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #480]
	mov	x0, x20
	ldr	x1, [sp, #304]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	add	x2, sp, #480
	add	x3, sp, #992
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bd26c
	mov	x28, x0
	ldr	x8, [sp, #496]
	ldr	x24, [x8]
L1bd1f0:
	mov	x25, #0
	ldr	x20, [x26, #968]
L1bd1f8:
	ldr	x8, [sp, #496]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L1bd210
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L1bd210:
	ldr	x8, [sp, #488]
	ldr	x22, [x8, x25, lsl #3]
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L1bd240
	mov	x0, x22
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x22
L1bd240:
	add	x25, x25, #1
	cmp	x25, x28
	b.lo	L1bd1f8
	add	x2, sp, #480
	add	x3, sp, #992
	mov	x0, x27
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x28, x0
	cbnz	x0, L1bd1f0
L1bd26c:
	mov	x0, x27
	bl	imp_objc_release
	mov	x22, x21
	ldr	x21, [sp, #296]
	ldp	x27, x24, [sp, #328]
	adrp	x25, #2535424
	ldr	x28, [sp, #312]
L1bd288:
	add	x23, x23, #1
	cmp	x23, x24
	b.lo	L1bd164
	add	x2, sp, #544
	add	x3, sp, #1120
	mov	x0, x22
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1bd140
	mov	x0, x22
	bl	imp_objc_release
	cbz	x19, L1be248
	adrp	x8, #2510848
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x19
	str	x1, [sp, #280]
	bl	imp_objc_msgSend
	ldr	x8, [sp, #320]
	stp	d2, d3, [x8, #64]
	fmul	d8, d2, d3
	adrp	x20, #2535424
	ldr	x0, [x20, #2784]
	adrp	x8, #2510848
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	str	x0, [sp, #16]
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x20, #2784]
	adrp	x8, #2514944
	ldr	x1, [x8, #1440]  // sel arrayWithObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	mov	w24, #0
	adrp	x8, #2510848
	ldr	x22, [x8, #3520]  // sel count
	nop
	ldr	d0, #668536
	nop
	fmul	d13, d8, d0
	ldr	d0, #668692
	fmul	d14, d8, d0
	nop
	ldr	d15, #668448
	nop
	ldr	d0, #669136
	str	d0, [sp, #24]
	nop
	ldr	d0, #668692
	str	d0, [sp, #8]
	stp	x23, x22, [sp, #40]
L1bd370:
	ldr	x20, [sp, #96]
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1bde8c
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x0, #140
	b.hs	L1bde8c
	str	w24, [sp, #68]
	adrp	x8, #2535424
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #448]
	mov	x0, x20
	bl	imp_objc_retain
	add	x2, sp, #416
	add	x3, sp, #864
	str	x0, [sp, #336]
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bde4c
	ldr	x8, [sp, #432]
	ldr	x25, [x8]
L1bd3f0:
	mov	x23, #0
	adrp	x8, #2510848
	ldr	x24, [x8, #2928]  // sel class
	adrp	x8, #2514944
	ldr	x27, [x8, #1464]  // sel isHidden
	nop
	ldr	x8, [x8, #1472]
	str	x8, [sp, #328]
	adrp	x8, #2514944
	ldr	x9, [x8, #520]  // sel hasPrefix:
	nop
	ldr	x8, [x8, #1544]
	stp	x8, x9, [sp, #304]
	adrp	x8, #2510848
	ldr	x9, [x8, #2984]  // sel layer
	adrp	x8, #2514944
	ldr	x8, [x8, #616]  // sel containsString:
	stp	x9, x8, [sp, #288]
	adrp	x8, #2514944
	ldr	x9, [x8, #184]  // sel sublayers
	adrp	x8, #2510848
	ldr	x10, [x8, #2768]  // sel arrayWithObjects:count:
	nop
	ldr	x8, [x8, #2936]
	stp	x8, x9, [sp, #248]
	adrp	x8, #2514944
	ldr	x9, [x8, #1536]  // sel backgroundColor
	nop
	ldr	x8, [x8, #1800]
	str	x8, [sp, #128]
	adrp	x8, #2523136
	ldr	x8, [x8, #2528]  // sel contents
	stp	x8, x9, [sp, #136]
	adrp	x8, #2514944
	ldr	x8, [x8, #1304]  // sel subviews
	str	x8, [sp, #272]
	adrp	x8, #2527232
	ldr	x8, [x8, #1208]  // sel snapshotViewAfterScreenUpdates:
	stp	x8, x10, [sp, #232]
	adrp	x8, #2510848
	ldr	x9, [x8, #3184]  // sel new
	adrp	x8, #2519040
	ldr	x8, [x8, #1576]  // sel setView:
	stp	x8, x9, [sp, #216]
	adrp	x8, #2531328
	ldr	x9, [x8, #2232]  // sel setSnap:
	nop
	ldr	x8, [x8, #2240]
	stp	x8, x9, [sp, #200]
	adrp	x8, #2510848
	ldr	x9, [x8, #3120]  // sel setFrame:
	adrp	x8, #2531328
	ldr	x8, [x8, #2248]  // sel setBase:
	stp	x8, x9, [sp, #184]
	adrp	x8, #2531328
	ldr	x9, [x8, #2256]  // sel setVel:
	adrp	x8, #2514944
	ldr	x8, [x8, #2200]  // sel setSpin:
	stp	x8, x9, [sp, #168]
	adrp	x8, #2519040
	ldr	x9, [x8, #1040]  // sel setRadius:
	adrp	x8, #2510848
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #152]
	cmp	x0, #1
	csinc	x22, x0, xzr, hi
	adrp	x8, #2514944
	ldr	x8, [x8, #1504]  // sel addObjectsFromArray:
	str	x8, [sp, #264]
L1bd504:
	ldr	x8, [sp, #432]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L1bd51c
	ldr	x0, [sp, #336]
	bl	imp_objc_enumerationMutation
L1bd51c:
	ldr	x8, [sp, #424]
	ldr	x28, [x8, x23, lsl #3]
	mov	x0, x28
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x28
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdaa4
	mov	x0, x28
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	fcmp	d0, d15
	b.mi	L1bdaa4
	ldr	x8, [sp, #320]
	ldr	x8, [x8, #16]
	cmp	x8, x28
	b.eq	L1bdaa4
	mov	x0, x26
	ldr	x1, [sp, #312]
	adrp	x2, #2260992  // str "CLDKonata"
	add	x2, x2, #2624
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdaa4
	mov	x0, x26
	ldr	x1, [sp, #312]
	adrp	x2, #2375680  // str "CLDFloat"
	add	x2, x2, #3616
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdaa4
	mov	x0, x28
	ldr	x20, [sp, #280]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #304]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	v10.16b, v0.16b
	mov	v11.16b, v1.16b
	mov	v8.16b, v2.16b
	mov	v9.16b, v3.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v4.16b, v0.16b
	mov	v5.16b, v1.16b
	mov	v6.16b, v2.16b
	mov	v7.16b, v3.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectIntersectsRect
	cbz	w0, L1bdaa4
	cmp	x28, x19
	b.eq	L1bda74
	mov	x0, x28
	bl	imp_objc_retain
	str	x0, [sp, #120]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	str	x21, [sp, #112]
	mov	x0, x21
	ldr	x20, [sp, #296]
	mov	x1, x20
	adrp	x2, #2375680  // str "AVPlayerLayer"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bd678
L1bd670:
	ldr	x0, [sp, #112]
	b	L1bd6b0
L1bd678:
	ldr	x21, [sp, #112]
	mov	x0, x21
	mov	x1, x20
	adrp	x2, #2375680  // str "MetalLayer"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bd6ac
	mov	x0, x21
	mov	x1, x20
	adrp	x2, #2375680  // str "AVSampleBuffer"
	add	x2, x2, #3744
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bd6bc
L1bd6ac:
	mov	x0, x21
L1bd6b0:
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	b	L1bdaa0
L1bd6bc:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #704]
	stp	q0, q0, [sp, #672]
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	add	x2, sp, #672
	add	x3, sp, #1424
	str	x21, [sp, #80]
	mov	x0, x21
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bd800
	ldr	x8, [sp, #688]
	ldr	x8, [x8]
	str	x8, [sp, #104]
	str	x25, [sp, #56]
L1bd72c:
	mov	x20, #0
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #88]
L1bd73c:
	ldr	x8, [sp, #688]
	ldr	x8, [x8]
	ldr	x9, [sp, #104]
	cmp	x8, x9
	b.eq	L1bd758
	ldr	x0, [sp, #80]
	bl	imp_objc_enumerationMutation
L1bd758:
	ldr	x8, [sp, #680]
	mov	x21, x20
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x25, [sp, #296]
	mov	x1, x25
	adrp	x2, #2375680  // str "AVPlayerLayer"
	add	x2, x2, #3680
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdabc
	mov	x0, x20
	mov	x1, x25
	adrp	x2, #2375680  // str "MetalLayer"
	add	x2, x2, #3712
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdabc
	mov	x0, x20
	mov	x1, x25
	adrp	x2, #2375680  // str "AVSampleBuffer"
	add	x2, x2, #3744
	bl	imp_objc_msgSend
	cbnz	w0, L1bdabc
	mov	x0, x20
	bl	imp_objc_release
	mov	x20, x21
	add	x20, x21, #1
	ldr	x8, [sp, #88]
	cmp	x8, x20
	b.ne	L1bd73c
	add	x2, sp, #672
	add	x3, sp, #1424
	ldr	x0, [sp, #80]
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x25, [sp, #56]
	cbnz	x0, L1bd72c
L1bd800:
	fmul	d12, d8, d9
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	fcmp	d13, d12
	b.le	L1bdae4
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x20, [sp, #120]
	mov	x0, x20
	bl	imp_objc_release
L1bd828:
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2535424
	ldr	x0, [x8, #2656]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x21, [sp, #248]
	mov	x1, x21
	bl	imp_objc_msgSend
	str	x20, [sp, #120]
	tbnz	w0, #0, L1bd8a8
	adrp	x8, #2535424
	ldr	x0, [x8, #2648]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bd8a8
	adrp	x8, #2535424
	ldr	x0, [x8, #3056]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	tbz	w0, #0, L1bdc80
L1bd8a8:
	mov	w20, #1
L1bd8ac:
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	fcmp	d12, d14
	b.pl	L1bda74
	fmov	d0, #6.00000000
	fcmp	d9, d0
	b.lt	L1bda74
	fmov	d0, #6.00000000
	fcmp	d8, d0
	b.lt	L1bda74
	cbz	w20, L1bda74
	ldr	x20, [sp, #120]
	mov	x0, x20
	ldr	x1, [sp, #232]
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, L1bda6c
	adrp	x8, #2539520
	ldr	x0, [x8, #504]
	ldr	x1, [sp, #224]
	bl	imp_objc_msgSend
	mov	x28, x0
	ldr	x1, [sp, #216]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #208]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #328]
	bl	imp_objc_msgSend
	mov	x0, x28
	ldr	x1, [sp, #200]
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #192]
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_objc_msgSend
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	v0.16b, v10.16b
	mov	v1.16b, v11.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v9.16b
	bl	imp_CGRectGetMidY
	mov	v1.16b, v0.16b
	mov	x0, x28
	ldr	x1, [sp, #184]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	w0, #6283
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	ldr	d1, [sp, #24]
	fdiv	d10, d0, d1
	mov	w0, #450
	bl	imp_arc4random_uniform
	add	w8, w0, #250
	ucvtf	d11, w8
	mov	v0.16b, v10.16b
	bl	imp___sincos_stret
	fmul	d2, d1, d11
	fmul	d1, d0, d11
	mov	x0, x28
	ldr	x1, [sp, #176]
	mov	v0.16b, v2.16b
	bl	imp_objc_msgSend
	mov	w0, #600
	bl	imp_arc4random_uniform
	ucvtf	d0, w0
	mov	x8, #4636737291354636288
	fmov	d1, x8
	fdiv	d0, d0, d1
	fmov	d1, #-3.00000000
	fadd	d0, d0, d1
	mov	x0, x28
	ldr	x1, [sp, #168]
	bl	imp_objc_msgSend
	fcmp	d8, d9
	fcsel	d0, d9, d8, mi
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fminnm	d0, d0, d1
	mov	x0, x28
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	ldr	x20, [sp, #40]
	mov	x0, x20
	ldr	x1, [sp, #152]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x28
	bl	imp_objc_release
	cmp	x20, #139
	b.hi	L1bde78
L1bda6c:
	mov	x0, x21
	b	L1bdaa0
L1bda74:
	mov	x0, x28
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #96]
	ldr	x1, [sp, #264]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
L1bdaa0:
	bl	imp_objc_release
L1bdaa4:
	mov	x0, x26
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x22
	b.ne	L1bd504
	b	L1bde34
L1bdabc:
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #80]
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x25, [sp, #56]
	b	L1bdaa4
L1bdae4:
	ldr	x0, [sp, #120]
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #608]
	stp	q0, q0, [sp, #640]
	adrp	x8, #2375680  // str "PlayerView"
	add	x8, x8, #3776
	str	x8, [sp, #1248]
	adrp	x8, #2326528  // str "RenderView"
	add	x8, x8, #3712
	str	x8, [sp, #1256]
	adrp	x8, #2375680  // str "PlaybackView"
	add	x8, x8, #3808
	str	x8, [sp, #1264]
	adrp	x8, #2375680  // str "PlayerContainerView"
	add	x8, x8, #3840
	str	x8, [sp, #1272]
	adrp	x8, #2375680  // str "PlayerLayerView"
	add	x8, x8, #3872
	str	x8, [sp, #1280]
	adrp	x8, #2375680  // str "CoverView"
	add	x8, x8, #3904
	str	x8, [sp, #1288]
	adrp	x8, #2535424
	ldr	x0, [x8, #2592]
	add	x2, sp, #1248
	ldr	x1, [sp, #240]
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #608
	add	x3, sp, #1296
	str	x0, [sp, #72]
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1bdc18
	ldr	x8, [sp, #624]
	ldr	x8, [x8]
	str	x8, [sp, #88]
L1bdb9c:
	mov	x20, #0
	adrp	x8, #2514944
	ldr	x8, [x8, #528]  // sel hasSuffix:
	str	x8, [sp, #104]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #80]
L1bdbb8:
	ldr	x8, [sp, #624]
	ldr	x8, [x8]
	ldr	x9, [sp, #88]
	cmp	x8, x9
	b.eq	L1bdbd4
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L1bdbd4:
	ldr	x8, [sp, #616]
	ldr	x2, [x8, x20, lsl #3]
	mov	x0, x21
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdc6c
	add	x20, x20, #1
	ldr	x8, [sp, #80]
	cmp	x8, x20
	b.ne	L1bdbb8
	add	x2, sp, #608
	add	x3, sp, #1296
	ldr	x0, [sp, #72]
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bdb9c
L1bdc18:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	adrp	x8, #2535424
	ldr	x0, [x8, #2648]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x20, [sp, #120]
	mov	x0, x20
	ldr	x1, [sp, #248]
	bl	imp_objc_msgSend
	str	w0, [sp, #104]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w8, [sp, #104]
	tbz	w8, #0, L1bd828
	b	L1bdaa4
L1bdc6c:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L1bd670
L1bdc80:
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x20, [sp, #296]
	mov	x1, x20
	adrp	x2, #2322432  // str "Avatar"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdd9c
	mov	x0, x21
	mov	x1, x20
	adrp	x2, #2375680  // str "Button"
	add	x2, x2, #3936
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdd9c
	mov	x0, x21
	mov	x1, x20
	adrp	x2, #2306048  // str "Label"
	add	x2, x2, #64
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdd9c
	mov	x0, x21
	mov	x1, x20
	adrp	x2, #2306048  // str "Icon"
	add	x2, x2, #160
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1bdd9c
	str	xzr, [sp, #1424]
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1bdd60
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x3, sp, #1424
	ldr	x1, [sp, #128]
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	d0, [sp, #1424]
	ldr	d1, [sp, #8]
	fcmp	d0, d1
	b.gt	L1bdd9c
L1bdd60:
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	cbz	x20, L1bddac
L1bdd9c:
	mov	w20, #1
L1bdda0:
	mov	x0, x21
	bl	imp_objc_release
	b	L1bd8ac
L1bddac:
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #272]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]
	ldr	x20, [sp, #48]
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L1bdddc
	mov	w20, #0
	b	L1bde28
L1bdddc:
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #288]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]
	ldr	x1, [sp, #256]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]
	mov	x1, x20
	bl	imp_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	ldr	x0, [sp, #104]
	bl	imp_objc_release
L1bde28:
	ldr	x0, [sp, #112]
	bl	imp_objc_release
	b	L1bdda0
L1bde34:
	add	x2, sp, #416
	add	x3, sp, #864
	ldp	x0, x1, [sp, #336]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1bd3f0
L1bde4c:
	ldr	x20, [sp, #336]
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	w24, [sp, #68]
	add	w24, w24, #1
	cmp	w24, #40
	ldp	x23, x22, [sp, #40]
	b.ne	L1bd370
	b	L1bde90
L1bde78:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	b	L1bde4c
L1bde8c:
	str	x20, [sp, #96]
L1bde90:
	mov	x0, x23
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L1be22c
	adrp	x8, #2535424
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #280]
	bl	imp_objc_msgSend
	adrp	x8, #2510848
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x20
	bl	imp_objc_msgSend
	ldr	x22, [sp, #320]
	ldr	x8, [x22, #16]
	str	x0, [x22, #16]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x22, #16]
	adrp	x8, #2514944
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	w2, #0
	bl	imp_objc_msgSend
	ldr	x0, [x22, #16]
	adrp	x8, #2510848
	ldr	x1, [x8, #2984]  // sel layer
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2514944
	ldr	x1, [x8, #240]  // sel setZPosition:
	nop
	ldr	d0, #665804
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x2, [x22, #16]
	adrp	x8, #2510848
	ldr	x21, [x8, #3032]  // sel addSubview:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	movi	v0.16b, #0
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #352]
	mov	x0, x23
	bl	imp_objc_retain
	add	x2, sp, #352
	add	x3, sp, #736
	str	x0, [sp, #328]
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1be054
	mov	x24, x0
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	str	x8, [sp, #336]
L1bdf84:
	mov	x23, #0
	adrp	x8, #2531328
	ldr	x25, [x8, #2264]  // sel snap
	adrp	x8, #2510848
	ldr	x26, [x8, #3176]  // sel view
	adrp	x8, #2514944
	ldr	x27, [x8, #32]  // sel setAlpha:
L1bdfa0:
	ldr	x8, [sp, #368]
	ldr	x8, [x8]
	ldr	x9, [sp, #336]
	cmp	x8, x9
	b.eq	L1bdfbc
	ldr	x0, [sp, #328]
	bl	imp_objc_enumerationMutation
L1bdfbc:
	ldr	x8, [sp, #360]
	ldr	x20, [x8, x23, lsl #3]
	ldr	x8, [sp, #320]
	ldr	x28, [x8, #16]
	mov	x0, x20
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x28
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	fmov	d0, xzr
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	add	x23, x23, #1
	cmp	x23, x24
	b.lo	L1bdfa0
	add	x2, sp, #352
	add	x3, sp, #736
	ldr	x0, [sp, #328]
	ldr	x1, [sp, #344]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L1bdf84
L1be054:
	ldr	x0, [sp, #328]
	bl	imp_objc_release
	ldr	x21, [sp, #320]
	add	x0, x21, #8
	ldr	x1, [sp, #16]
	bl	imp_objc_storeStrong
	mov	x20, x21
	ldr	x0, [x20, #32]!
	cbnz	x0, L1be0a0
	adrp	x8, #2535424
	ldr	x0, [x8, #512]
	adrp	x8, #2506752
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x20]
	str	x0, [x20]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20]
L1be0a0:
	adrp	x8, #2527232
	ldr	x1, [x8, #2272]  // sel isDeviceMotionAvailable
	bl	imp_objc_msgSend
	cbz	w0, L1be0d8
	ldr	x0, [x20]
	adrp	x8, #2527232
	ldr	x1, [x8, #2280]  // sel setDeviceMotionUpdateInterval:
	nop
	ldr	d0, #667680
	bl	imp_objc_msgSend
	ldr	x0, [x20]
	adrp	x8, #2527232
	ldr	x1, [x8, #2288]  // sel startDeviceMotionUpdates
	bl	imp_objc_msgSend
L1be0d8:
	str	xzr, [x21, #40]
	adrp	x8, #2531328
	ldr	x0, [x8, #3576]
	adrp	x8, #2514944
	ldr	x3, [x8, #1544]  // sel step:
	nop
	ldr	x1, [x8, #1592]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #24]
	str	x0, [x21, #24]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x0, [x8, #2568]
	adrp	x8, #2506752
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2510848
	ldr	x1, [x8, #2064]  // sel perfMode
	bl	imp_objc_msgSend
	mov	x22, x21
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x23, [sp, #40]
	cbz	w21, L1be17c
	mov	w8, #1114636288
	fmov	s1, w8
	fmov	s0, #30.00000000
	mov	v2.16b, v1.16b
	bl	imp_CAFrameRateRangeMake
	ldr	x0, [x22, #24]
	adrp	x8, #2514944
	ldr	x1, [x8, #816]  // sel setPreferredFrameRateRange:
	bl	imp_objc_msgSend
L1be17c:
	ldr	x20, [x22, #24]
	adrp	x8, #2531328
	ldr	x0, [x8, #3584]
	adrp	x8, #2514944
	ldr	x1, [x8, #1600]  // sel mainRunLoop
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2154496
	ldr	x8, [x8, #264]
	ldr	x3, [x8]
	adrp	x8, #2514944
	ldr	x1, [x8, #1608]  // sel addToRunLoop:forMode:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2510848
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2510848
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x20, [x8, #2560]
	ldr	x0, [sp, #328]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	adrp	x8, #2506752
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2371584  // str "zero-g: %lu views afloat"
	add	x2, x2, #3648
	mov	x0, x20
	bl	imp_objc_msgSend
L1be22c:
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x22, x19
L1be240:
	mov	x0, x22
	bl	imp_objc_release
L1be248:
	ldur	x8, [x29, #-160]
	adrp	x9, #2154496
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1be290
	add	sp, sp, #1568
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
L1be290:
	bl	imp___stack_chk_fail

// @function 1be294 CLDZeroG -screenChanged B16@0:8
CLDZeroG_screenChanged_1be294:
	sub	sp, sp, #400
	stp	d13, d12, [sp, #256]
	stp	d11, d10, [sp, #272]
	stp	d9, d8, [sp, #288]
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x20, x0
	adrp	x8, #2154496
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	ldr	x0, [x0, #16]
	adrp	x8, #2510848
	ldr	x1, [x8, #1408]  // sel superview
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	ldr	x0, [x20, #8]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2506752
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1be4b8
	mov	x22, #0
	mov	x19, #0
	ldr	x8, [sp, #64]
	ldr	x20, [x8]
	str	x21, [sp, #40]
L1be33c:
	str	x22, [sp, #8]
	mov	x24, #0
	adrp	x8, #2506752
	ldr	x22, [x8, #3176]  // sel view
	adrp	x8, #2510848
	ldr	x23, [x8, #1280]  // sel window
	adrp	x8, #2506752
	ldr	x9, [x8, #3008]  // sel bounds
	adrp	x8, #2510848
	ldr	x8, [x8, #1544]  // sel convertRect:toView:
	stp	x8, x9, [sp, #24]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	adrp	x8, #2527232
	ldr	x26, [x8, #2296]  // sel base
L1be378:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L1be390
	ldr	x0, [sp, #40]
	bl	imp_objc_enumerationMutation
L1be390:
	ldr	x8, [sp, #56]
	ldr	x28, [x8, x24, lsl #3]
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L1be458
	mov	x0, x27
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cbz	x21, L1be458
	mov	x0, x27
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x0, x27
	ldp	x2, x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	v9.16b, v1.16b
	mov	v10.16b, v2.16b
	mov	v11.16b, v3.16b
	bl	imp_CGRectGetMidX
	mov	v12.16b, v0.16b
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	fsub	d12, d12, d0
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	mov	v2.16b, v10.16b
	mov	v3.16b, v11.16b
	bl	imp_CGRectGetMidY
	mov	v8.16b, v0.16b
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	fsub	d1, d8, d1
	mov	v0.16b, v12.16b
	bl	imp_hypot
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	cset	w8, gt
	b	L1be45c
L1be458:
	mov	w8, #1
L1be45c:
	add	x19, x19, x8
	mov	x0, x27
	bl	imp_objc_release
	add	x24, x24, #1
	cmp	x25, x24
	b.ne	L1be378
	ldp	x1, x22, [sp]
	add	x22, x22, x25
	add	x2, sp, #48
	add	x3, sp, #112
	ldr	x21, [sp, #40]
	mov	x0, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1be33c
	mov	x0, x21
	bl	imp_objc_release
	add	x8, x19, x19, lsl #2
	lsl	x8, x8, #1
	cmp	x8, x22, lsl #2
	cset	w20, hs
	cbnz	x22, L1be4c4
	b	L1be4c0
L1be4b8:
	mov	x0, x21
	bl	imp_objc_release
L1be4c0:
	mov	w20, #0
L1be4c4:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2154496
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1be514
	mov	x0, x20
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	ldp	d13, d12, [sp, #256]
	add	sp, sp, #400
	ret
L1be514:
	bl	imp___stack_chk_fail

// @function 1be518 CLDZeroG -step: v24@0:8@16
CLDZeroG_step__1be518:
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
	sub	sp, sp, #768
	mov	x22, x0
	adrp	x8, #2154496
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, #2514944
	ldr	x1, [x8, #184]  // sel timestamp
	mov	x0, x2
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	ldp	d1, d0, [x22, #40]
	fsub	d2, d9, d1
	adrp	x8, #1339392
	ldr	d3, [x8, #3232]
	fminnm	d2, d2, d3
	fcmp	d1, #0.0
	nop
	ldr	d1, #666452
	fcsel	d8, d2, d1, ne
	str	d9, [x22, #40]
	fcmp	d0, #0.0
	b.le	L1be628
	fcmp	d9, d0
	b.lt	L1becbc
	str	xzr, [x22, #48]
	ldr	x0, [x22, #24]
	adrp	x8, #2510848
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x22, #24]
	str	xzr, [x22, #24]
	bl	imp_objc_release
	ldr	x0, [x22, #8]
	str	xzr, [x22, #8]
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2154496
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bed04
	adrp	x8, #2527232
	ldr	x1, [x8, #2224]  // sel lift
	mov	x0, x22
	add	sp, sp, #768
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
	b	imp_objc_msgSend
L1be628:
	ldr	x8, [x22, #56]
	add	x8, x8, #1
	str	x8, [x22, #56]
	mov	x9, #-3689348814741910324
	movk	x9, #52429
	mul	x8, x8, x9
	ror	x8, x8, #2
	mov	x9, #-3689348814741910324
	movk	x9, #3276, lsl #48
	cmp	x8, x9
	str	x22, [sp, #96]
	b.hi	L1be7dc
	adrp	x8, #2527232
	ldr	x1, [x8, #2304]  // sel screenChanged
	mov	x0, x22
	bl	imp_objc_msgSend
	cbz	w0, L1be7dc
	movi	v0.16b, #0
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #432]
	ldr	x0, [x22, #8]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2506752
	ldr	x20, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #432
	add	x3, sp, #624
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1be774
	mov	x21, x0
	ldr	x8, [sp, #448]
	ldr	x27, [x8]
L1be6b0:
	mov	x28, #0
	adrp	x8, #2506752
	ldr	x22, [x8, #3176]  // sel view
	adrp	x8, #2527232
	ldr	x23, [x8, #2312]  // sel origAlpha
	adrp	x8, #2510848
	ldr	x24, [x8, #32]  // sel setAlpha:
L1be6cc:
	ldr	x8, [sp, #448]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1be6e4
	mov	x0, x19
	bl	imp_objc_enumerationMutation
L1be6e4:
	ldr	x8, [sp, #440]
	ldr	x25, [x8, x28, lsl #3]
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	imp_objc_release
	cbz	x26, L1be748
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
L1be748:
	add	x28, x28, #1
	cmp	x28, x21
	b.lo	L1be6cc
	add	x2, sp, #432
	add	x3, sp, #624
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, x0
	cbnz	x0, L1be6b0
L1be774:
	mov	x0, x19
	bl	imp_objc_release
	ldr	x19, [sp, #96]
	ldr	x0, [x19, #16]
	adrp	x8, #2510848
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	ldr	x0, [x19, #16]
	str	xzr, [x19, #16]
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x0, [x8, #2784]
	adrp	x8, #2506752
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #8]
	str	x0, [x19, #8]
	mov	x0, x8
	bl	imp_objc_release
	nop
	ldr	d0, #663180
	fadd	d0, d9, d0
	str	d0, [x19, #48]
	b	L1becbc
L1be7dc:
	ldr	x0, [x22, #32]
	adrp	x8, #2527232
	ldr	x20, [x8, #2320]  // sel deviceMotion
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x21, #663552
	cbz	x0, L1be848
	ldr	x0, [x22, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2527232
	ldr	x1, [x8, #2328]  // sel gravity
	bl	imp_objc_msgSend
	ldr	d2, [x21, #1768]
	fmul	d10, d0, d2
	adrp	x8, #1339392
	ldr	d0, [x8, #3240]
	fmul	d11, d1, d0
	mov	x0, x20
	bl	imp_objc_release
	b	L1be850
L1be848:
	fmov	d10, xzr
	ldr	d11, [x21, #1768]
L1be850:
	mov	x0, x19
	bl	imp_objc_release
	nop
	ldr	d0, #663028
	mov	v1.16b, v8.16b
	bl	imp_pow
	str	d0, [sp, #88]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	ldr	x0, [x22, #8]
	bl	imp_objc_retain
	adrp	x8, #2506752
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #368
	add	x3, sp, #496
	str	x0, [sp, #16]
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #152]
	cbz	x0, L1becb4
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	str	x8, [sp, #80]
	fmul	d1, d8, d10
	fmul	d0, d8, d11
	stp	d0, d1, [sp, #64]
	nop
	ldr	d0, #662876
	mov	v1.16b, v8.16b
	bl	imp_pow
	str	d0, [sp, #56]
	nop
	ldr	d0, #663296
	str	d0, [sp, #168]
	nop
	ldr	d0, #665980
	str	d0, [sp, #48]
	adrp	x8, #1339392
	ldr	d0, [x8, #3248]
	str	d0, [sp, #40]
	nop
	ldr	d0, #663108
	str	d0, [sp, #24]
L1be904:
	mov	x23, #0
	adrp	x8, #2506752
	ldr	x19, [x8, #3176]  // sel view
	adrp	x8, #2510848
	ldr	x8, [x8, #1472]  // sel alpha
	str	x8, [sp, #32]
	adrp	x8, #2510848
	ldr	x8, [x8, #32]  // sel setAlpha:
	str	x8, [sp, #8]
	adrp	x8, #2527232
	ldr	x26, [x8, #2336]  // sel vel
	nop
	ldr	x27, [x8, #2344]
	nop
	ldr	x28, [x8, #2296]
	adrp	x8, #2514944
	ldr	x9, [x8, #1088]  // sel radius
	adrp	x8, #2527232
	ldr	x25, [x8, #2352]  // sel spin
	adrp	x8, #2510848
	ldr	x20, [x8, #2200]  // sel setSpin:
	adrp	x8, #2527232
	ldr	x8, [x8, #2256]  // sel setVel:
	stp	x8, x9, [sp, #136]
	adrp	x8, #2527232
	ldr	x9, [x8, #2360]  // sel setOff:
	nop
	ldr	x22, [x8, #2368]
	nop
	ldr	x8, [x8, #2376]
	stp	x8, x9, [sp, #120]
	adrp	x8, #2527232
	ldr	x9, [x8, #2264]  // sel snap
	adrp	x8, #2506752
	ldr	x8, [x8, #3712]  // sel setTransform:
	stp	x8, x9, [sp, #104]
	str	x19, [sp, #160]
L1be998:
	ldr	x8, [sp, #384]
	ldr	x8, [x8]
	ldr	x9, [sp, #80]
	cmp	x8, x9
	b.eq	L1be9b4
	ldr	x0, [sp, #16]
	bl	imp_objc_enumerationMutation
L1be9b4:
	ldr	x8, [sp, #376]
	ldr	x21, [x8, x23, lsl #3]
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L1bea3c
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldr	d0, [sp, #24]
	fcmp	d11, d0
	b.le	L1bea44
	mov	x0, x21
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, xzr
	ldr	x1, [sp, #8]
	bl	imp_objc_msgSend
L1bea3c:
	mov	x0, x24
	bl	imp_objc_release
L1bea44:
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	d1, [sp, #72]
	fadd	d0, d1, d0
	ldr	d9, [sp, #88]
	fmul	d12, d9, d0
	mov	x0, x21
	mov	x1, x26
	bl	imp_objc_msgSend
	ldr	d0, [sp, #64]
	fadd	d0, d0, d1
	fmul	d15, d9, d0
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d1, d8, d12
	fadd	d11, d0, d1
	mov	x0, x21
	mov	x1, x27
	bl	imp_objc_msgSend
	fmul	d0, d8, d15
	fadd	d10, d1, d0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	fadd	d9, d11, d0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	v14.16b, v1.16b
	mov	x0, x21
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	v13.16b, v0.16b
	fcmp	d9, d0
	b.pl	L1beb0c
	fsub	d0, d13, d9
	fadd	d11, d11, d0
	fabs	d0, d12
	ldr	d1, [sp, #168]
	fmul	d12, d0, d1
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d1, [sp, #48]
	fmul	d0, d0, d1
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
L1beb0c:
	ldr	x19, [sp, #96]
	fadd	d14, d10, d14
	ldr	d0, [x19, #64]
	fsub	d0, d0, d13
	fcmp	d9, d0
	b.le	L1beb5c
	fsub	d0, d9, d0
	fsub	d11, d11, d0
	fabs	d0, d12
	ldr	d9, [sp, #40]
	fmul	d12, d0, d9
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d1, [sp, #48]
	fmul	d0, d0, d1
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	b	L1beb60
L1beb5c:
	ldr	d9, [sp, #40]
L1beb60:
	fsub	d0, d13, d14
	fadd	d0, d10, d0
	fabs	d1, d15
	ldr	d2, [sp, #168]
	fmul	d1, d1, d2
	fcmp	d14, d13
	fcsel	d0, d0, d10, mi
	fcsel	d1, d1, d15, mi
	ldr	d2, [x19, #72]
	fsub	d2, d2, d13
	fsub	d3, d14, d2
	fsub	d3, d0, d3
	fabs	d4, d1
	fmul	d4, d4, d9
	fcmp	d14, d2
	fcsel	d13, d3, d0, gt
	fcsel	d1, d4, d1, gt
	mov	x0, x21
	ldr	x1, [sp, #136]
	mov	v0.16b, v12.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #128]
	mov	v0.16b, v11.16b
	mov	v1.16b, v13.16b
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	ldr	d1, [sp, #56]
	fmul	d0, d1, d0
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x25
	bl	imp_objc_msgSend
	fmul	d9, d8, d0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	fadd	d0, d9, d0
	mov	x0, x21
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	add	x8, sp, #272
	bl	imp_CGAffineTransformMakeRotation
	add	x8, sp, #224
	mov	v0.16b, v11.16b
	mov	v1.16b, v13.16b
	bl	imp_CGAffineTransformMakeTranslation
	add	x8, sp, #320
	add	x0, sp, #272
	add	x1, sp, #224
	bl	imp_CGAffineTransformConcat
	mov	x0, x21
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	q0, q1, [sp, #320]
	stp	q0, q1, [sp, #176]
	ldr	q0, [sp, #352]
	str	q0, [sp, #208]
	add	x2, sp, #176
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	add	x23, x23, #1
	ldp	x8, x19, [sp, #152]
	cmp	x23, x8
	b.lo	L1be998
	add	x2, sp, #368
	add	x3, sp, #496
	ldr	x0, [sp, #16]
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #152]
	cbnz	x0, L1be904
L1becb4:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
L1becbc:
	ldur	x8, [x29, #-160]
	adrp	x9, #2154496
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1bed04
	add	sp, sp, #768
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
L1bed04:
	bl	imp___stack_chk_fail

// @function 1bed08 CLDZeroG -land v16@0:8
CLDZeroG_land_1bed08:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #96]
	stp	x22, x21, [sp, #112]
	stp	x20, x19, [sp, #128]
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	mov	x20, x0
	str	xzr, [x0, #48]
	ldr	x0, [x0, #24]
	adrp	x8, #2510848
	ldr	x1, [x8, #1208]  // sel invalidate
	bl	imp_objc_msgSend
	ldr	x0, [x20, #24]
	str	xzr, [x20, #24]
	bl	imp_objc_release
	ldr	x0, [x20, #32]
	adrp	x8, #2527232
	ldr	x1, [x8, #2384]  // sel stopDeviceMotionUpdates
	bl	imp_objc_msgSend
	ldr	x0, [x20, #8]
	bl	imp_objc_retain
	mov	x21, x0
	ldr	x0, [x20, #16]
	bl	imp_objc_retain
	mov	x19, x0
	str	xzr, [x20, #8]
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x20, #16]
	str	xzr, [x20, #16]
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2510848
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2510848
	ldr	x1, [x8, #1752]  // sel impactOccurred
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x20, [x8, #2744]
	adrp	x22, #2154496
	ldr	x22, [x22, #768]
	str	x22, [sp, #56]
	nop
	ldr	d8, #661616
	str	d8, [sp, #64]
	adr	x8, #216
	nop
	adrp	x9, #2154496
	add	x9, x9, #2368
	stp	x8, x9, [sp, #72]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #88]
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #540
	nop
	adrp	x9, #2158592
	add	x9, x9, #1520
	stp	x8, x9, [sp, #24]
	stp	x0, x19, [sp, #40]
	adrp	x8, #2506752
	ldr	x22, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	nop
	ldr	d0, #661576
	nop
	ldr	d2, #664080
	nop
	ldr	d3, #661464
	fmov	d1, xzr
	add	x3, sp, #56
	add	x4, sp, #8
	mov	x0, x20
	mov	x1, x22
	mov	w2, #4
	bl	imp_objc_msgSend
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldp	x29, x30, [sp, #144]
	ldp	x20, x19, [sp, #128]
	ldp	x22, x21, [sp, #112]
	ldp	d9, d8, [sp, #96]
	add	sp, sp, #160
	ret

// @function 1bf1bc CLDZeroG -.cxx_destruct v16@0:8
CLDZeroG__cxx_destruct_1bf1bc:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #32
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0
	bl	imp_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeStrong

// @function 1bf204 CLDZeroG -tiltPull {CGPoint=dd}16@0:8
CLDZeroG_tiltPull_1bf204:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2523136
	ldr	x1, [x8, #2392]  // sel motionManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2523136
	ldr	x21, [x8, #2320]  // sel deviceMotion
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x22, #659456
	cbz	x0, L1bf298
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2523136
	ldr	x1, [x8, #2328]  // sel gravity
	bl	imp_objc_msgSend
	ldr	d2, [x22, #1768]
	fmul	d8, d0, d2
	adrp	x8, #1335296
	ldr	d0, [x8, #3240]
	fmul	d9, d1, d0
	mov	x0, x21
	bl	imp_objc_release
	b	L1bf2a0
L1bf298:
	fmov	d8, xzr
	ldr	d9, [x22, #1768]
L1bf2a0:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	ret
