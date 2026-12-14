// @function 1607cc   
sub_1607cc:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	ldr	x0, [x0, #32]
	adrp	x8, #2539520
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2891776
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #48]
	add	sp, sp, #64
	ret

// @function 161028   
sub_161028:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2912256
	ldr	x0, [x8, #2568]
	adrp	x8, #2887680
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2662400  // str "privacy.lockBio"
	add	x2, x2, #3328
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L16109c
	adrp	x8, #2891776
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1610dc
L16109c:
	adrp	x8, #2916352
	ldr	x0, [x8, #240]
	adrp	x8, #2887680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	str	xzr, [sp, #8]
	adrp	x8, #2904064
	ldr	x1, [x8, #2832]  // sel canEvaluatePolicy:error:
	add	x3, sp, #8
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	b	L1610e0
L1610dc:
	mov	w20, #0
L1610e0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	add	sp, sp, #64
	ret

// @function 16134c   
sub_16134c:
	ldp	x8, x2, [x0, #32]
	adrp	x9, #2904064
	ldr	x1, [x9, #3160]  // sel submit:
	mov	x0, x8
	b	imp_objc_msgSend

// @function 1618bc   
sub_1618bc:
	ldr	x0, [x0, #32]
	adrp	x8, #2904064
	ldr	x1, [x8, #3072]  // sel showMode:
	mov	w2, #1
	b	imp_objc_msgSend

// @function 161a50   
sub_161a50:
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
	adrp	x8, #2535424
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #1043384
	adr	x8, #124
	nop
	adrp	x9, #2605056
	add	x9, x9, #2848
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	add	x8, sp, #8
	add	x22, x8, #40
	add	x1, x20, #32
	mov	x0, x22
	bl	imp_objc_copyWeak
	strb	w19, [sp, #56]
	str	x21, [sp, #40]
	mov	x0, x21
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2535424
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret

// @function 161b08   
sub_161b08:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #3232]  // sel setBioAsking:
	mov	w2, #0
	bl	imp_objc_msgSend
	cbz	x19, L161d30
	adrp	x8, #2891776
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L161d30
	ldrb	w8, [x20, #48]
	cbz	w8, L161b74
	adrp	x8, #2887680
	ldr	x1, [x8, #2864]  // sel mode
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L161c5c
L161b74:
	ldr	x0, [x20, #32]
	cbz	x0, L161d30
	adrp	x8, #2891776
	ldr	x21, [x8, #1952]  // sel code
	mov	x1, x21
	bl	imp_objc_msgSend
	cmn	x0, #2
	b.eq	L161d30
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmn	x0, #3
	b.eq	L161d30
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	cmn	x0, #4
	b.eq	L161d30
	adrp	x8, #2912256
	ldr	x22, [x8, #2560]
	adrp	x8, #2916352
	ldr	x0, [x8, #240]
	adrp	x8, #2887680
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x23, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #2832]  // sel canEvaluatePolicy:error:
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #2840]  // sel biometryType
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2719744  // str "Face ID"
	add	x8, x8, #2400
	adrp	x9, #2662400  // str "Touch ID"
	add	x9, x9, #3168
	cmp	x0, #1
	csel	x0, x9, x8, eq
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	imp_objc_msgSend
	adrp	x8, #2887680
	ldr	x1, [x8, #2712]  // sel log:
	stp	x24, x0, [sp]
	adrp	x2, #2719744  // str "lock: %@ refused (%ld)"
	add	x2, x2, #3360
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	b	L161d30
L161c5c:
	adrp	x8, #2912256
	ldr	x0, [x8, #3240]
	adrp	x8, #2887680
	ldr	x20, [x8, #3184]  // sel new
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2891776
	ldr	x1, [x8, #2768]  // sel notificationOccurred:
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2912256
	ldr	x21, [x8, #2560]
	adrp	x8, #2916352
	ldr	x0, [x8, #240]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x1, [x8, #2832]  // sel canEvaluatePolicy:error:
	mov	w2, #1
	mov	x3, #0
	bl	imp_objc_msgSend
	adrp	x8, #2904064
	ldr	x1, [x8, #2840]  // sel biometryType
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2719744  // str "Face ID"
	add	x8, x8, #2400
	adrp	x9, #2662400  // str "Touch ID"
	add	x9, x9, #3168
	cmp	x0, #1
	csel	x0, x9, x8, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2887680
	ldr	x1, [x8, #2712]  // sel log:
	str	x22, [sp]
	adrp	x2, #2719744  // str "lock: unlocked by %@"
	add	x2, x2, #3328
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x1, [x8, #3176]  // sel closeUnlocked:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
L161d30:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 162174   
sub_162174:
	ldr	x0, [x0, #32]
	adrp	x8, #2899968
	ldr	x1, [x8, #3152]  // sel fillDots
	b	imp_objc_msgSend

// @function 16236c   
sub_16236c:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2887680
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	bl	imp_objc_msgSend
	adrp	x8, #1421312
	ldr	d0, [x8, #1360]
	add	x8, sp, #48
	mov	v1.16b, v0.16b
	bl	imp_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
	adrp	x8, #2883584
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	add	sp, sp, #128
	ret

// @function 1623dc   
sub_1623dc:
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x19, x0
	adrp	x8, #2531328
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	ldr	x0, [x0, #32]
	adrp	x8, #2883584
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2953216
	ldr	x0, [x8, #1344]
	ldr	x9, [x19, #32]
	cmp	x0, x9
	b.ne	L162440
	str	xzr, [x8, #1344]
	bl	imp_objc_release
L162440:
	adrp	x8, #2953216
	ldrb	w9, [x8, #1472]
	cmp	w9, #1
	b.ne	L162550
	str	x19, [sp, #8]
	strb	wzr, [x8, #1472]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2953216
	ldr	x0, [x8, #1504]
	adrp	x8, #2887680
	ldr	x1, [x8, #3800]  // sel allObjects
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2883584
	ldr	x21, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L162530
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x27, [x8]
	adrp	x28, #2891776
	adrp	x26, #2883584
L1624b8:
	mov	x19, #0
	ldr	x23, [x28, #3400]
	ldr	x24, [x26, #2832]
L1624c4:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1624dc
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L1624dc:
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	cbz	w0, L162504
	mov	x0, x25
	mov	x1, x23
	bl	imp_objc_msgSend
L162504:
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L1624c4
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L1624b8
L162530:
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2953216
	ldr	x0, [x8, #1504]
	adrp	x8, #2887680
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	ldr	x19, [sp, #8]
L162550:
	ldr	x0, [x19, #40]
	cbz	x0, L162560
	ldr	x8, [x0, #16]
	blr	x8
L162560:
	ldur	x8, [x29, #-96]
	adrp	x9, #2531328
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L162598
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #320
	ret
L162598:
	bl	imp___stack_chk_fail

// @function 1629b4   
sub_1629b4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L162a34
	bl	sub_162a54
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2887680
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L162a38
L162a34:
	mov	w20, #0
L162a38:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 162a54   
sub_162a54:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2908160
	ldr	x0, [x8, #2568]
	adrp	x8, #2883584
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2715648  // str "privacy.lockedChats"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x0, [x8, #2592]
	adrp	x8, #2883584
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	adrp	x8, #2531328
	ldr	x8, [x8, #776]
	ldr	x8, [x8]
	cmp	w0, #0
	csel	x0, x20, x8, ne
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 162b04   
sub_162b04:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	bl	sub_3df60
	tbz	w0, #0, L162b34
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L162b34:
	adrp	x0, #2359296
	add	x0, x0, #27
	bl	imp_objc_getClass
	cbz	x0, L162b94
	adrp	x0, #2359296
	add	x0, x0, #27
	bl	imp_objc_getClass
	mov	x19, x0
	bl	imp_object_getClass
	adrp	x8, #2899968
	ldr	x1, [x8, #3272]  // sel authorizationStatusForEntityType:
	adr	x2, #1012
	nop
	adrp	x3, #2953216
	add	x3, x3, #1352
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3280]  // sel requestAccessForEntityType:completionHandler:
	adr	x2, #1148
	nop
	adrp	x3, #2953216
	add	x3, x3, #1360
	mov	x0, x19
	bl	imp_MSHookMessageEx
L162b94:
	adrp	x0, #2359296
	add	x0, x0, #42
	bl	imp_objc_getClass
	cbz	x0, L162cd8
	adrp	x0, #2359296
	add	x0, x0, #42
	bl	imp_objc_getClass
	mov	x19, x0
	bl	imp_object_getClass
	mov	x20, x0
	adrp	x8, #2899968
	ldr	x21, [x8, #3288]  // sel authorizationStatus
	adr	x2, #1268
	nop
	adrp	x3, #2953216
	add	x3, x3, #1368
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adr	x2, #1388
	nop
	adrp	x3, #2953216
	add	x3, x3, #1376
	mov	x0, x19
	mov	x1, x21
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3296]  // sel locationServicesEnabled
	adr	x2, #1496
	nop
	adrp	x3, #2953216
	add	x3, x3, #1384
	mov	x0, x20
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3304]  // sel startUpdatingLocation
	adr	x2, #1608
	nop
	adrp	x3, #2953216
	add	x3, x3, #1392
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3312]  // sel requestLocation
	adr	x2, #1716
	nop
	adrp	x3, #2953216
	add	x3, x3, #1400
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3320]  // sel startMonitoringSignificantLocationChanges
	adr	x2, #1824
	nop
	adrp	x3, #2953216
	add	x3, x3, #1408
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3328]  // sel requestWhenInUseAuthorization
	adr	x2, #1932
	nop
	adrp	x3, #2953216
	add	x3, x3, #1416
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3336]  // sel requestAlwaysAuthorization
	adr	x2, #2040
	nop
	adrp	x3, #2953216
	add	x3, x3, #1424
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2899968
	ldr	x1, [x8, #3344]  // sel location
	adr	x2, #2148
	nop
	adrp	x3, #2953216
	add	x3, x3, #1432
	mov	x0, x19
	bl	imp_MSHookMessageEx
L162cd8:
	adrp	x0, #1949696
	add	x0, x0, #1101
	bl	imp_objc_getClass
	adrp	x8, #2899968
	ldr	x1, [x8, #3352]  // sel canOpenURL:
	adr	x2, #2248
	nop
	adrp	x3, #2953216
	add	x3, x3, #1440
	bl	imp_MSHookMessageEx
	adrp	x0, #1949696
	add	x0, x0, #2308
	bl	imp_objc_getClass
	cbz	x0, L162d38
	adrp	x0, #1949696
	add	x0, x0, #2308
	bl	imp_objc_getClass
	adrp	x8, #2887680
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #2584
	nop
	adrp	x3, #2953216
	add	x3, x3, #1448
	bl	imp_MSHookMessageEx
L162d38:
	adrp	x0, #2359296
	add	x0, x0, #60
	bl	imp_objc_getClass
	cbz	x0, L162d78
	adrp	x0, #2359296
	add	x0, x0, #60
	bl	imp_objc_getClass
	adrp	x8, #2891776
	ldr	x19, [x8, #3400]  // sel play
	adr	x2, #3532
	nop
	adrp	x3, #2953216
	add	x3, x3, #1456
	mov	x1, x19
	bl	imp_MSHookMessageEx
	b	L162d80
L162d78:
	adrp	x8, #2891776
	ldr	x19, [x8, #3400]  // sel play
L162d80:
	adrp	x0, #2359296
	add	x0, x0, #74
	bl	imp_objc_getClass
	adr	x2, #3624
	nop
	adrp	x3, #2953216
	add	x3, x3, #1464
	mov	x1, x19
	bl	imp_MSHookMessageEx
	bl	sub_163bd0
	cbz	w0, L162db8
	adrp	x8, #2953216
	mov	w9, #1
	strb	w9, [x8, #1472]
L162db8:
	adrp	x8, #2908160
	ldr	x0, [x8, #2616]
	adrp	x8, #2883584
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2531328
	ldr	x8, [x8, #392]
	ldr	x22, [x8]
	adrp	x24, #2908160
	ldr	x0, [x24, #2984]
	adrp	x8, #2887680
	ldr	x20, [x8, #848]  // sel mainQueue
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2883584
	ldr	x21, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2609152
	add	x5, x5, #3824
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x8, [x8, #408]
	ldr	x22, [x8]
	ldr	x0, [x24, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x5, #2609152
	add	x5, x5, #3856
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x8, [x8, #384]
	ldr	x22, [x8]
	ldr	x0, [x24, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x5, #2609152
	add	x5, x5, #3888
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	x3, #0
	mov	x4, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2531328
	ldr	x8, [x8, #696]
	ldr	x22, [x8]
	ldr	x0, [x24, #2984]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x5, #2609152
	add	x5, x5, #3920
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
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 162f54   
sub_162f54:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	adrp	x8, #2908160
	ldr	x0, [x8, #2568]
	adrp	x8, #2883584
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2666496  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	tbz	w23, #0, L162fd0
	mov	w0, #2
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L162fd0:
	adrp	x8, #2953216
	ldr	x3, [x8, #1352]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	br	x3

// @function 162ff8   
sub_162ff8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	mov	x0, x3
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w24, L163084
	cbz	x19, L1630a0
	ldr	x8, [x19, #16]
	mov	x0, x19
	mov	w1, #0
	mov	x2, #0
	blr	x8
	b	L1630a0
L163084:
	adrp	x8, #2949120
	ldr	x8, [x8, #1360]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	blr	x8
L1630a0:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 1630b8   
sub_1630b8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L163128
	mov	w0, #2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L163128:
	adrp	x8, #2949120
	ldr	x2, [x8, #1368]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 163148   
sub_163148:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1631b8
	mov	w0, #2
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1631b8:
	adrp	x8, #2949120
	ldr	x2, [x8, #1376]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 1631d8   
sub_1631d8:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L163248
	mov	w0, #0
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L163248:
	adrp	x8, #2949120
	ldr	x2, [x8, #1384]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 163268   
sub_163268:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1632d4
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1632d4:
	adrp	x8, #2949120
	ldr	x2, [x8, #1392]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 1632f4   
sub_1632f4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L163360
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L163360:
	adrp	x8, #2949120
	ldr	x2, [x8, #1400]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 163380   
sub_163380:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L1633ec
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L1633ec:
	adrp	x8, #2949120
	ldr	x2, [x8, #1408]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 16340c   
sub_16340c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L163478
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L163478:
	adrp	x8, #2949120
	ldr	x2, [x8, #1416]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 163498   
sub_163498:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L163504
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L163504:
	adrp	x8, #2949120
	ldr	x2, [x8, #1424]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	br	x2

// @function 163524   
sub_163524:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x1
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	tbz	w22, #0, L163588
	mov	x0, #0
	b	L1635a4
L163588:
	adrp	x8, #2949120
	ldr	x8, [x8, #1432]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1635a4:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_autoreleaseReturnValue

// @function 1635b4   
sub_1635b4:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2662400  // str "privacy.protect"
	add	x2, x2, #3104
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L1636e4
	adrp	x8, #2895872
	ldr	x23, [x8, #1000]  // sel scheme
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L1636dc
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2949120
	ldr	x8, [x8, #1528]
	cmn	x8, #1
	b.ne	L163724
L16367c:
	adrp	x8, #2949120
	ldr	x24, [x8, #1520]
	adrp	x8, #2883584
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbnz	w24, L1636e4
	mov	w20, #0
	b	L163700
L1636dc:
	mov	x0, x22
	bl	imp_objc_release
L1636e4:
	adrp	x8, #2949120
	ldr	x8, [x8, #1440]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blr	x8
	mov	x20, x0
L163700:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret
L163724:
	adrp	x0, #2949120
	add	x0, x0, #1528
	adrp	x1, #2605056
	add	x1, x1, #4000
	bl	imp_dispatch_once
	b	L16367c

// @function 16373c   
sub_16373c:
	sub	sp, sp, #224
	stp	d9, d8, [sp, #128]
	stp	x26, x25, [sp, #144]
	stp	x24, x23, [sp, #160]
	stp	x22, x21, [sp, #176]
	stp	x20, x19, [sp, #192]
	stp	x29, x30, [sp, #208]
	add	x29, sp, #208
	mov	x21, x0
	adrp	x8, #2949120
	ldr	x8, [x8, #1448]
	blr	x8
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2711552  // str "privacy.lockedChats"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x0, [x8, #2592]
	adrp	x8, #2879488
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L163aa0
	adrp	x8, #2879488
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L163aa0
	bl	sub_15be94
	tbz	w0, #0, L163aa0
	mov	x0, x21
	bl	sub_164f2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L163a98
	adrp	x8, #2879488
	ldr	x22, [x8, #3928]  // sel containsObject:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	tbz	w0, #0, L163a98
	adrp	x8, #2883584
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	mov	x0, x21
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	cbnz	x23, L163a98
	adrp	x8, #2949120
	ldr	x0, [x8, #1488]
	mov	x1, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L163a98
	sub	x0, x29, #88
	mov	x1, x21
	bl	imp_objc_initWeak
	adrp	x8, #2904064
	ldr	x0, [x8, #2744]
	bl	imp_objc_alloc
	mov	x22, x0
	sub	x0, x29, #88
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	adrp	x8, #2879488
	ldr	x21, [x8, #3176]  // sel view
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3008]  // sel bounds
	bl	imp_objc_msgSend
	adrp	x8, #2879488
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	x0, [x8, #2696]
	adrp	x8, #2879488
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	mov	x0, x22
	mov	w2, #18
	bl	imp_objc_msgSend
	sub	x0, x29, #88
	bl	imp_objc_loadWeakRetained
	mov	x23, x0
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x25, #2527232
	ldr	x25, [x25, #768]
	str	x25, [sp, #64]
	nop
	ldr	d8, #1035456
	str	d8, [sp, #72]
	adr	x8, #6532
	nop
	adrp	x9, #2596864
	add	x9, x9, #512
	stp	x8, x9, [sp, #80]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #96]
	add	x8, sp, #64
	add	x21, x8, #48
	sub	x1, x29, #88
	mov	x0, x21
	bl	imp_objc_copyWeak
	mov	x0, x20
	bl	imp_objc_retain
	mov	x24, x0
	str	x0, [sp, #104]
	str	x25, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #6668
	nop
	adrp	x9, #2531328
	add	x9, x9, #1152
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x22, x8, #40
	sub	x1, x29, #88
	mov	x0, x22
	bl	imp_objc_copyWeak
	mov	x0, x23
	bl	imp_objc_retain
	mov	x23, x0
	str	x0, [sp, #48]
	add	x2, sp, #64
	add	x3, sp, #16
	mov	x0, #0
	mov	w1, #1
	mov	x4, #0
	bl	sub_1644a0
	adrp	x8, #2949120
	ldr	w9, [x8, #1536]
	add	w10, w9, #1
	str	w10, [x8, #1536]
	cmp	w9, #2
	b.gt	L163a60
	adrp	x8, #2904064
	ldr	x0, [x8, #2560]
	adrp	x8, #2879488
	ldr	x1, [x8, #2712]  // sel log:
	str	x24, [sp]
	adrp	x2, #2715648  // str "lock: chat with @%@ asked for the password"
	add	x2, x2, #0
	bl	imp_objc_msgSend
L163a60:
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	sub	x0, x29, #88
	bl	imp_objc_destroyWeak
L163a98:
	mov	x0, x20
	bl	imp_objc_release
L163aa0:
	mov	x0, x19
	bl	imp_objc_release
L163aa8:
	ldp	x29, x30, [sp, #208]
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x24, x23, [sp, #160]
	ldp	x26, x25, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #224
	ret
	b	L163acc
L163acc:
	mov	x20, x1
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_destroyWeak
	mov	x0, x21
	bl	imp_objc_destroyWeak
	b	L163af0
	mov	x20, x1
	mov	x19, x0
L163af0:
	sub	x0, x29, #88
	bl	imp_objc_destroyWeak
	b	L163b08
	b	L163b00
L163b00:
	mov	x20, x1
	mov	x19, x0
L163b08:
	mov	x0, x19
	cmp	w20, #1
	b.ne	L163b20
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L163aa8
L163b20:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 163b28   
sub_163b28:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2949120
	ldrb	w8, [x8, #1472]
	cmp	w8, #1
	b.ne	L163b9c
	adrp	x20, #2949120
	ldr	x0, [x20, #1504]
	cbnz	x0, L163b84
	adrp	x8, #2904064
	ldr	x0, [x8, #3640]
	adrp	x8, #2887680
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #1504]
	str	x0, [x20, #1504]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #1504]
L163b84:
	adrp	x8, #2879488
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_msgSend
L163b9c:
	adrp	x8, #2949120
	ldr	x2, [x8, #1456]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	br	x2

// @function 163bb4   
sub_163bb4:
	adrp	x8, #2949120
	ldrb	w8, [x8, #1472]
	tbz	w8, #0, L163bc4
	ret
L163bc4:
	adrp	x8, #2949120
	ldr	x2, [x8, #1464]
	br	x2

// @function 163bd0   
sub_163bd0:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	adrp	x8, #2904064
	ldr	x0, [x8, #2568]
	adrp	x8, #2879488
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2711552  // str "privacy.lock"
	add	x2, x2, #2272
	bl	imp_objc_msgSend
	cbz	w0, L163c20
	bl	sub_15be94
	mov	x20, x0
	b	L163c24
L163c20:
	mov	w20, #0
L163c24:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 163c3c   
sub_163c3c:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	imp_CFAbsoluteTimeGetCurrent
	adrp	x8, #2949120
	str	d0, [x8, #1480]
	ldp	x29, x30, [sp], #16
	ret

// @function 163c58   
sub_163c58:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x20, #2949120
	ldr	d0, [x20, #1480]
	fcmp	d0, #0.0
	b.le	L163cc0
	bl	imp_CFAbsoluteTimeGetCurrent
	ldr	d1, [x20, #1480]
	fsub	d0, d0, d1
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	b.le	L163cc0
	adrp	x8, #2949120
	ldr	x0, [x8, #1488]
	adrp	x8, #2883584
	ldr	x1, [x8, #376]  // sel removeAllObjects
	bl	imp_objc_msgSend
	bl	sub_163bd0
	cbz	w0, L163cc4
	bl	sub_163cd4
	b	L163cc4
L163cc0:
	bl	sub_163bd0
L163cc4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 163cd4   
sub_163cd4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2949120
	ldrb	w9, [x8, #1472]
	tbz	w9, #0, L163d00
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
L163d00:
	mov	w9, #1
	strb	w9, [x8, #1472]
	bl	sub_1843b8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L163d94
	adrp	x8, #2895872
	ldr	x20, [x8, #3376]  // sel pause
	adrp	x8, #2879488
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L163d94
	adrp	x21, #2949120
	ldr	x0, [x21, #1504]
	cbnz	x0, L163d78
	adrp	x8, #2904064
	ldr	x0, [x8, #3640]
	adrp	x8, #2887680
	ldr	x1, [x8, #2328]  // sel weakObjectsHashTable
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, #1504]
	str	x0, [x21, #1504]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x21, #1504]
L163d78:
	adrp	x8, #2879488
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
L163d94:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 163da8   
sub_163da8:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #544
	mov	x0, x1
	adrp	x8, #2527232
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x19, #2949120
	ldrb	w8, [x19, #1496]
	adrp	x20, #2949120
	adrp	x21, #2949120
	cmp	w8, #1
	b.ne	L163e2c
	ldr	d0, [x21, #1480]
	fcmp	d0, #0.0
	b.le	L163e64
	bl	imp_CFAbsoluteTimeGetCurrent
	ldr	d1, [x21, #1480]
	fsub	d0, d0, d1
	str	xzr, [x21, #1480]
	mov	x8, #4633641066610819072
	fmov	d1, x8
	fcmp	d0, d1
	b.gt	L163e30
	b	L163e68
L163e2c:
	str	xzr, [x21, #1480]
L163e30:
	bl	sub_163bd0
	cbz	w0, L163e68
	mov	x0, #0
	mov	w1, #0
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	sub_1644a0
	ldr	x8, [x20, #1344]
	cbz	x8, L163e78
	mov	w8, #1
	strb	w8, [x19, #1496]
	b	L1642d4
L163e64:
	str	xzr, [x21, #1480]
L163e68:
	mov	w8, #1
	strb	w8, [x19, #1496]
	ldr	x8, [x20, #1344]
	cbnz	x8, L1642d4
L163e78:
	str	x22, [sp]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #240]
	adrp	x8, #2904064
	ldr	x0, [x8, #2992]
	adrp	x8, #2883584
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2883584
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #208
	sub	x3, x29, #224
	str	x20, [sp, #32]
	mov	x0, x20
	str	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1642c8
	mov	x20, x0
	ldr	x8, [sp, #224]
	adrp	x21, #2904064
	ldr	x22, [x8]
	str	x22, [sp, #8]
L163f04:
	mov	x23, #0
	adrp	x8, #2879488
	ldr	x25, [x8, #2928]  // sel class
	nop
	ldr	x8, [x8, #2936]
	str	x8, [sp, #136]
	adrp	x8, #2883584
	ldr	x8, [x8, #960]  // sel windows
	stp	x8, x20, [sp, #16]
L163f28:
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L163f40
	ldr	x0, [sp, #32]
	bl	imp_objc_enumerationMutation
L163f40:
	ldr	x8, [sp, #216]
	ldr	x19, [x8, x23, lsl #3]
	ldr	x0, [x21, #3000]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, L16429c
	str	x23, [sp, #40]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x19
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #144
	add	x3, sp, #272
	str	x0, [sp, #104]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L164284
	mov	x19, x0
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	str	x8, [sp, #112]
L163fb8:
	mov	x21, #0
	adrp	x8, #2883584
	ldr	x9, [x8, #976]  // sel rootViewController
	adrp	x8, #2879488
	ldr	x27, [x8, #3816]  // sel presentedViewController
	adrp	x8, #2883584
	ldr	x10, [x8, #2920]  // sel navigationController
	adrp	x8, #2895872
	ldr	x8, [x8, #3384]  // sel visibleViewController
	stp	x8, x9, [sp, #120]
	adrp	x8, #2883584
	ldr	x24, [x8, #616]  // sel containsString:
	nop
	ldr	x8, [x8, #2112]
	stp	x8, x10, [sp, #88]
	adrp	x8, #2879488
	ldr	x9, [x8, #2720]  // sel shared
	nop
	ldr	x8, [x8, #2800]
	stp	x8, x9, [sp, #72]
	adrp	x8, #2875392
	ldr	x9, [x8, #3928]  // sel containsObject:
	adrp	x8, #2879488
	ldr	x8, [x8, #2928]  // sel popViewControllerAnimated:
	stp	x8, x9, [sp, #56]
L16401c:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	ldr	x9, [sp, #112]
	cmp	x8, x9
	b.eq	L164038
	ldr	x0, [sp, #104]
	bl	imp_objc_enumerationMutation
L164038:
	ldr	x8, [sp, #152]
	ldr	x0, [x8, x21, lsl #3]
	ldr	x1, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L1640c0
	adrp	x8, #2875392
	ldr	x20, [x8, #3816]  // sel presentedViewController
	mov	x1, x27
L16407c:
	mov	x22, x28
	mov	x0, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	mov	x1, x20
	cbnz	x22, L16407c
L1640c0:
	adrp	x8, #2899968
	ldr	x0, [x8, #3008]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, L1640f0
	mov	x0, x28
	bl	imp_objc_retain
	b	L164104
L1640f0:
	mov	x0, x28
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L164104:
	mov	x22, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	adrp	x2, #2711552  // str "MessageListViewController"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	cbz	w0, L164238
	mov	x0, x23
	ldr	x1, [sp, #88]
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	cbnz	x20, L164240
	adrp	x8, #2899968
	ldr	x0, [x8, #2568]
	ldr	x1, [sp, #80]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #72]
	adrp	x2, #2707456  // str "privacy.lockedChats"
	add	x2, x2, #3392
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x23
	bl	sub_164f2c
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L164230
	adrp	x8, #2945024
	ldr	x0, [x8, #1488]
	ldr	x1, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	tbnz	w0, #0, L164230
	adrp	x8, #2899968
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	cbz	w0, L164230
	mov	x0, x26
	ldr	x1, [sp, #64]
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L164230
	mov	x0, x22
	ldr	x1, [sp, #56]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
L164230:
	mov	x0, x20
	bl	imp_objc_release
L164238:
	mov	x0, x26
	bl	imp_objc_release
L164240:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x19
	b.lo	L16401c
	add	x2, sp, #144
	add	x3, sp, #272
	ldr	x0, [sp, #104]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x19, x0
	cbnz	x0, L163fb8
L164284:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	ldr	x20, [sp, #24]
	adrp	x21, #2899968
	ldr	x22, [sp, #8]
	ldr	x23, [sp, #40]
L16429c:
	add	x23, x23, #1
	cmp	x23, x20
	b.lo	L163f28
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #48]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x20, x0
	cbnz	x0, L163f04
L1642c8:
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x22, [sp]
L1642d4:
	mov	x0, x22
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2523136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L164314
	add	sp, sp, #544
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L164314:
	bl	imp___stack_chk_fail

// @function 164318   
sub_164318:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x22, #2945024
	ldrb	w8, [x22, #1497]
	tbnz	w8, #0, L1643bc
	adrp	x8, #2887680
	ldr	x1, [x8, #3040]  // sel object
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2904064
	ldr	x0, [x8, #232]
	adrp	x8, #2875392
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w21, #0, L1643bc
	mov	w8, #1
	strb	w8, [x22, #1497]
	bl	sub_163bd0
	cbz	w0, L1643bc
	mov	x0, #0
	mov	w1, #0
	mov	x2, #0
	mov	x3, #0
	mov	x4, #0
	bl	sub_1644a0
L1643bc:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1643d0   
sub_1643d0:
	mov	x2, x0
	mov	x0, #0
	mov	w1, #1
	mov	x3, #0
	mov	x4, #0
	b	sub_1644a0

// @function 1643e8   
sub_1643e8:
	sub	sp, sp, #128
	stp	d9, d8, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	bl	imp_objc_retain
	adrp	x19, #2523136
	ldr	x19, [x19, #768]
	str	x19, [sp, #40]
	nop
	ldr	d8, #1032752
	str	d8, [sp, #48]
	adr	x8, #1236
	nop
	adrp	x9, #2588672
	add	x9, x9, #2752
	stp	x8, x9, [sp, #56]
	bl	imp_objc_retain
	str	x0, [sp, #72]
	str	x19, [sp]
	adr	x8, #1228
	nop
	str	d8, [sp, #8]
	adrp	x9, #2600960
	add	x9, x9, #3952
	stp	x8, x9, [sp, #16]
	str	x0, [sp, #32]
	bl	imp_objc_retain
	mov	x19, x0
	add	x3, sp, #40
	mov	x4, sp
	mov	w0, #1
	mov	w1, #1
	mov	x2, #0
	bl	sub_1644a0
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	d9, d8, [sp, #80]
	add	sp, sp, #128
	ret

// @function 1644a0   
sub_1644a0:
	sub	sp, sp, #496
	stp	x28, x27, [sp, #400]
	stp	x26, x25, [sp, #416]
	stp	x24, x23, [sp, #432]
	stp	x22, x21, [sp, #448]
	stp	x20, x19, [sp, #464]
	stp	x29, x30, [sp, #480]
	add	x29, sp, #480
	mov	x21, x4
	mov	x20, x3
	mov	x23, x1
	mov	x19, x0
	adrp	x8, #2523136
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x26, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2945024
	ldr	x8, [x8, #1344]
	cbnz	x8, L164898
	movi	v0.16b, #0
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	adrp	x8, #2899968
	ldr	x0, [x8, #2992]
	adrp	x8, #2879488
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #952]  // sel connectedScenes
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2875392
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #192
	sub	x3, x29, #224
	mov	x0, x25
	str	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L164890
	str	w23, [sp, #4]
	stp	x19, x21, [sp, #8]
	stp	x26, x24, [sp, #24]
	mov	x22, #0
	ldr	x8, [sp, #208]
	ldr	x19, [x8]
	adrp	x8, #2875392
	adrp	x9, #2875392
	adrp	x10, #2879488
	adrp	x20, #2899968
L1645a8:
	mov	x21, #0
	ldr	x27, [x8, #2928]
	ldr	x28, [x9, #2936]
	ldr	x23, [x10, #1520]
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L1645c0:
	ldr	x8, [sp, #208]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L1645d8
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L1645d8:
	ldr	x8, [sp, #200]
	ldr	x24, [x8, x21, lsl #3]
	ldr	x0, [x20, #3000]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x24
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L164628
	mov	x0, x24
	bl	imp_objc_retain
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x24
	cbz	x0, L164660
L164628:
	add	x21, x21, #1
	cmp	x26, x21
	b.ne	L1645c0
	add	x2, sp, #192
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp, #40]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2875392
	adrp	x9, #2875392
	adrp	x10, #2879488
	cbnz	x0, L1645a8
	b	L164664
L164660:
	mov	x22, x24
L164664:
	mov	x0, x25
	bl	imp_objc_release
	ldp	x26, x24, [sp, #24]
	ldp	x19, x21, [sp, #8]
	ldr	w20, [sp, #4]
	cbz	x22, L164898
	adrp	x8, #2904064
	ldr	x0, [x8, #232]
	bl	imp_objc_alloc
	adrp	x8, #2883584
	ldr	x1, [x8, #384]  // sel initWithWindowScene:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2523136
	ldr	x8, [x8, #712]
	ldr	d0, [x8]
	adrp	x8, #1413120
	ldr	d1, [x8, #1368]
	fadd	d0, d0, d1
	adrp	x8, #2883584
	ldr	x1, [x8, #392]  // sel setWindowLevel:
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x1, [x8, #3392]  // sel setCancellable:
	mov	x0, x25
	mov	x2, x20
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x1, [x8, #3088]  // sel setMode:
	mov	x0, x25
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x1, [x8, #3400]  // sel setUnlocked:
	mov	x0, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x1, [x8, #3408]  // sel setCancelled:
	mov	x0, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x1, [x8, #3216]  // sel setCreated:
	mov	x0, x25
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x8, #2887680
	ldr	x1, [x8, #4080]  // sel build
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x8, #2875392
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x25
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2883584
	ldr	x1, [x8, #416]  // sel makeKeyAndVisible
	mov	x0, x25
	bl	imp_objc_msgSend
	adrp	x0, #2945024
	add	x0, x0, #1344
	mov	x1, x25
	bl	imp_objc_storeStrong
	cbnz	x19, L164880
	bl	sub_163cd4
	bl	sub_161028
	cbz	w0, L164880
	add	x0, sp, #184
	mov	x1, x25
	bl	imp_objc_initWeak
	add	x19, sp, #152
	stp	xzr, x19, [sp, #152]
	nop
	ldr	d0, #1032536
	str	d0, [sp, #168]
	str	wzr, [sp, #176]
	add	x20, sp, #104
	stp	xzr, x20, [sp, #104]
	nop
	ldr	d0, #1032056
	adr	x8, #3368
	nop
	adr	x9, #3400
	nop
	str	d0, [sp, #120]
	stp	x8, x9, [sp, #128]
	adrp	x8, #2523136
	ldr	x8, [x8, #768]
	str	x8, [sp, #48]
	nop
	ldr	d0, #1031788
	adr	x8, #3372
	nop
	adrp	x9, #2600960
	add	x9, x9, #4032
	str	xzr, [sp, #144]
	stp	x8, x9, [sp, #64]
	add	x8, sp, #48
	add	x23, x8, #48
	str	d0, [sp, #56]
	add	x1, sp, #184
	mov	x0, x23
	bl	imp_objc_copyWeak
	stp	x19, x20, [sp, #80]
	add	x0, sp, #48
	bl	imp_objc_retainBlock
	ldr	x9, [sp, #112]
	ldr	x8, [x9, #40]
	str	x0, [x9, #40]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #37760
	movk	w1, #5340, lsl #16
	bl	imp_dispatch_time
	adrp	x1, #2523136
	ldr	x1, [x1, #808]
	add	x2, sp, #48
	bl	imp_dispatch_after
	add	x0, sp, #48
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_destroyWeak
	add	x0, sp, #104
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [sp, #144]
	bl	imp_objc_release
	add	x0, sp, #152
	mov	w1, #8
	bl	imp__Block_object_dispose
	add	x0, sp, #184
	bl	imp_objc_destroyWeak
L164880:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x22
	b	L164894
L164890:
	mov	x0, x25
L164894:
	bl	imp_objc_release
L164898:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2523136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1648e8
	ldp	x29, x30, [sp, #480]
	ldp	x20, x19, [sp, #464]
	ldp	x22, x21, [sp, #448]
	ldp	x24, x23, [sp, #432]
	ldp	x26, x25, [sp, #416]
	ldp	x28, x27, [sp, #400]
	add	sp, sp, #496
	ret
L1648e8:
	bl	imp___stack_chk_fail

// @function 1648ec   
sub_1648ec:
	ldr	x0, [x0, #32]
	cbz	x0, L164900
	ldr	x2, [x0, #16]
	mov	x1, #0
	br	x2
L164900:
	ret

// @function 164904   
sub_164904:
	ldr	x0, [x0, #32]
	cbz	x0, L164914
	ldr	x2, [x0, #16]
	br	x2
L164914:
	ret

// @function 164918   
sub_164918:
	sub	sp, sp, #192
	stp	d9, d8, [sp, #128]
	stp	x22, x21, [sp, #144]
	stp	x20, x19, [sp, #160]
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2879488
	ldr	x1, [x8, #608]  // sel lowercaseString
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L164aa0
	bl	sub_162a54
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2875392
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x22, #2523136
	ldr	x22, [x22, #768]
	str	x22, [sp, #88]
	nop
	ldr	d8, #1031320
	str	d8, [sp, #96]
	adr	x8, #272
	nop
	adrp	x9, #2523136
	add	x9, x9, #3584
	stp	x8, x9, [sp, #104]
	mov	x0, x19
	bl	imp_objc_retain
	str	x0, [sp, #120]
	cbz	w21, L164a20
	str	x22, [sp, #48]
	str	d8, [sp, #56]
	adr	x8, #584
	nop
	adrp	x9, #2588672
	add	x9, x9, #2752
	stp	x8, x9, [sp, #64]
	add	x0, sp, #88
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #80]
	add	x2, sp, #48
	mov	x0, #0
	mov	w1, #1
	mov	x3, #0
	mov	x4, #0
	bl	sub_1644a0
	ldr	x0, [sp, #80]
	b	L164a84
L164a20:
	bl	sub_15be94
	cbz	w0, L164a3c
	add	x21, sp, #88
	add	x0, sp, #88
	mov	w1, #1
	bl	sub_164ac0
	b	L164a88
L164a3c:
	str	x22, [sp, #8]
	str	d8, [sp, #16]
	adr	x8, #496
	nop
	adrp	x9, #2600960
	add	x9, x9, #3952
	stp	x8, x9, [sp, #24]
	add	x0, sp, #88
	bl	imp_objc_retain
	mov	x21, x0
	str	x0, [sp, #40]
	add	x4, sp, #8
	mov	w0, #1
	mov	w1, #1
	mov	x2, #0
	mov	x3, #0
	bl	sub_1644a0
	ldr	x0, [sp, #40]
L164a84:
	bl	imp_objc_release
L164a88:
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L164aa0:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #176]
	ldp	x20, x19, [sp, #160]
	ldp	x22, x21, [sp, #144]
	ldp	d9, d8, [sp, #128]
	add	sp, sp, #192
	ret

// @function 164ac0   
sub_164ac0:
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x21, x1
	mov	x19, x0
	bl	sub_162a54
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #680]  // sel mutableCopy
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x2, [x19, #32]
	adrp	x8, #2879488
	ldr	x22, [x8, #3776]  // sel removeObject:
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x24, #2875392
	cbz	w21, L164b38
	ldr	x2, [x19, #32]
	ldr	x1, [x24, #3936]
	mov	x0, x20
	bl	imp_objc_msgSend
L164b38:
	adrp	x8, #2899968
	ldr	x0, [x8, #2568]
	adrp	x8, #2875392
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2707456  // str "privacy.lockedChats"
	add	x3, x3, #3392
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x23, #2945024
	ldr	x0, [x23, #1488]
	cbz	w21, L164bd0
	cbnz	x0, L164bb8
	adrp	x8, #2899968
	ldr	x0, [x8, #3096]
	adrp	x8, #2879488
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, #1488]
	str	x0, [x23, #1488]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x23, #1488]
L164bb8:
	ldr	x2, [x19, #32]
	ldr	x1, [x24, #3936]
	bl	imp_objc_msgSend
	adrp	x8, #2707456  // str "under the password"
	add	x8, x8, #3456
	b	L164be4
L164bd0:
	ldr	x2, [x19, #32]
	mov	x1, x22
	bl	imp_objc_msgSend
	adrp	x8, #2707456  // str "without the password"
	add	x8, x8, #3488
L164be4:
	adrp	x9, #2899968
	ldr	x0, [x9, #2560]
	ldr	x9, [x19, #32]
	adrp	x10, #2875392
	ldr	x1, [x10, #2712]  // sel log:
	stp	x9, x8, [sp]
	adrp	x2, #2707456  // str "lock: chat with @%@ %@"
	add	x2, x2, #3424
	bl	imp_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	add	sp, sp, #80
	b	imp_objc_release

// @function 164c24   
sub_164c24:
	ldr	x0, [x0, #32]
	ldr	x2, [x0, #16]
	mov	w1, #0
	br	x2

// @function 164c34   
sub_164c34:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L164d04
	adrp	x24, #2899968
	ldr	x0, [x24, #2568]
	adrp	x8, #2875392
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2707456  // str "privacy.lock"
	add	x2, x2, #2272
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, #0
	bl	sub_15c2f0
	tbnz	w23, #0, L164cf4
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2792]  // sel setBool:forKey:
	adrp	x3, #2707456  // str "privacy.lock"
	add	x3, x3, #2272
	mov	w2, #0
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L164cf4:
	ldr	x0, [x20, #32]
	ldr	x8, [x0, #16]
	mov	w1, #1
	blr	x8
L164d04:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 164d1c   
sub_164d1c:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	adrp	x8, #2523136
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #2523136
	ldr	x8, [x8, #1248]
	ldr	x8, [x8]
	adrp	x9, #2523136
	ldr	x9, [x9, #1256]
	ldr	x9, [x9]
	adrp	x10, #2523136
	ldr	x10, [x10, #1240]
	ldr	x10, [x10]
	stp	x8, x10, [sp, #8]
	adrp	x8, #2707456  // str "skytok.lock"
	add	x8, x8, #3552
	stp	x9, x8, [sp, #32]
	adrp	x8, #2523136
	ldr	x8, [x8, #1192]
	ldr	x8, [x8]
	adrp	x9, #2707456  // str "lock"
	add	x9, x9, #3584
	str	x8, [sp, #24]
	str	x9, [sp, #48]
	adrp	x8, #2899968
	ldr	x0, [x8, #2584]
	adrp	x8, #2875392
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #32
	add	x3, sp, #8
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldur	x8, [x29, #-8]
	adrp	x9, #2523136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L164dd4
	ldp	x29, x30, [sp, #64]
	add	sp, sp, #80
	b	imp_objc_autoreleaseReturnValue
L164dd4:
	bl	imp___stack_chk_fail

// @function 164dd8   
sub_164dd8:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	adrp	x8, #2523136
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	adrp	x8, #2899968
	ldr	x19, [x8, #3216]
	adrp	x8, #2678784  // str "http"
	add	x8, x8, #640
	adrp	x9, #2707456  // str "https"
	add	x9, x9, #3680
	stp	x8, x9, [sp, #8]
	adrp	x8, #2707456  // str "tel"
	add	x8, x8, #3712
	adrp	x9, #2707456  // str "telprompt"
	add	x9, x9, #3744
	stp	x8, x9, [sp, #24]
	adrp	x8, #2707456  // str "mailto"
	add	x8, x8, #3776
	adrp	x9, #2707456  // str "sms"
	add	x9, x9, #3808
	stp	x8, x9, [sp, #40]
	adrp	x8, #2707456  // str "facetime"
	add	x8, x8, #3840
	adrp	x9, #2707456  // str "itms"
	add	x9, x9, #3872
	stp	x8, x9, [sp, #56]
	adrp	x8, #2707456  // str "itms-apps"
	add	x8, x8, #3904
	adrp	x9, #2707456  // str "itms-appss"
	add	x9, x9, #3936
	stp	x8, x9, [sp, #72]
	adrp	x8, #2707456  // str "app-settings"
	add	x8, x8, #3968
	adrp	x9, #2621440  // str "tiktok"
	add	x9, x9, #2592
	stp	x8, x9, [sp, #88]
	adrp	x8, #2707456  // str "snssdk1233"
	add	x8, x8, #4000
	adrp	x9, #2707456  // str "snssdk1180"
	add	x9, x9, #4032
	stp	x8, x9, [sp, #104]
	adrp	x8, #2707456  // str "musically"
	add	x8, x8, #4064
	adrp	x9, #2625536  // str "skytok"
	add	x9, x9, #2496
	stp	x8, x9, [sp, #120]
	adrp	x8, #2899968
	ldr	x0, [x8, #2592]
	adrp	x8, #2875392
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #2344]  // sel setWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2945024
	ldr	x8, [x9, #1520]
	str	x0, [x9, #1520]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-24]
	adrp	x9, #2523136
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L164f28
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	add	sp, sp, #176
	ret
L164f28:
	bl	imp___stack_chk_fail

// @function 164f2c   
sub_164f2c:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #560
	adrp	x8, #2523136
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2711552  // str "viewModel.chat.peerUser"
	add	x8, x8, #32
	adrp	x9, #2711552  // str "chatModel.peerUser"
	add	x9, x9, #64
	stp	x8, x9, [x29, #-144]
	adrp	x8, #2711552  // str "conversation.peerUser"
	add	x8, x8, #96
	adrp	x9, #2711552  // str "viewModel.conversationModel.peerUser"
	add	x9, x9, #128
	stp	x8, x9, [x29, #-128]
	adrp	x8, #2711552  // str "chat.peerUser"
	add	x8, x8, #160
	adrp	x9, #2711552  // str "viewModel.peerUser"
	add	x9, x9, #192
	stp	x8, x9, [x29, #-112]
	adrp	x22, #2899968
	ldr	x0, [x22, #2592]
	adrp	x8, #2875392
	ldr	x23, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #144
	mov	x1, x23
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2875392
	ldr	x25, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #144
	add	x3, sp, #368
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1652a8
	ldr	x8, [sp, #160]
	adrp	x26, #2691072  // str "uniqueID"
	add	x26, x26, #4032
	adrp	x9, #2887680
	ldr	x27, [x8]
	adrp	x28, #2686976  // str "customID"
	add	x28, x28, #416
	stp	x20, x19, [sp, #32]
	stp	x23, x27, [sp, #8]
	str	x25, [sp, #56]
L165024:
	mov	x21, #0
	ldr	x8, [x9, #3368]
	str	x8, [sp, #64]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #48]
L16503c:
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L165054
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L165054:
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x21, lsl #3]
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L165214
	mov	x24, x0
	str	x21, [sp, #24]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	stp	x26, x28, [sp, #216]
	adrp	x8, #2691072  // str "uniqueId"
	add	x8, x8, #4000
	str	x8, [sp, #232]
	ldr	x0, [x22, #2592]
	add	x2, sp, #216
	mov	x1, x23
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #80
	add	x3, sp, #240
	str	x0, [sp, #72]
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1651e4
	ldr	x8, [sp, #96]
	ldr	x20, [x8]
L1650d8:
	mov	x22, #0
	adrp	x8, #2871296
	ldr	x26, [x8, #2832]  // sel respondsToSelector:
	adrp	x8, #2875392
	ldr	x27, [x8, #1664]  // sel valueForKey:
	adrp	x8, #2871296
	ldr	x28, [x8, #2928]  // sel class
	nop
	ldr	x21, [x8, #2936]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
	nop
	ldr	x23, [x8, #2944]
L16510c:
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L165124
	ldr	x0, [sp, #72]
	bl	imp_objc_enumerationMutation
L165124:
	ldr	x8, [sp, #88]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x19
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	cbz	w0, L165178
	mov	x0, x24
	mov	x1, x27
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L16517c
	cmp	w1, #1
	b.ne	L165304
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
L165178:
	mov	x19, #0
L16517c:
	adrp	x8, #2895872
	ldr	x0, [x8, #2632]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1651b0
	mov	x0, x19
	mov	x1, x23
	bl	imp_objc_msgSend
	cbnz	x0, L16526c
L1651b0:
	mov	x0, x19
	bl	imp_objc_release
	add	x22, x22, #1
	cmp	x25, x22
	b.ne	L16510c
	add	x2, sp, #80
	add	x3, sp, #240
	ldr	x0, [sp, #72]
	ldr	x25, [sp, #56]
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1650d8
L1651e4:
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x20, x19, [sp, #32]
	adrp	x22, #2895872
	ldp	x23, x27, [sp, #8]
	adrp	x26, #2691072  // str "uniqueID"
	add	x26, x26, #4032
	adrp	x28, #2686976  // str "customID"
	add	x28, x28, #416
	ldr	x21, [sp, #24]
L165214:
	add	x21, x21, #1
	ldr	x8, [sp, #48]
	cmp	x21, x8
	b.ne	L16503c
	b	L165244
	cmp	w1, #1
	b.ne	L165304
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldp	x20, x19, [sp, #32]
	ldr	x27, [sp, #16]
	b	L165214
L165244:
	add	x2, sp, #144
	add	x3, sp, #368
	mov	x0, x20
	mov	x1, x25
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x21, #0
	adrp	x9, #2887680
	cbnz	x0, L165024
	b	L1652ac
L16526c:
	adrp	x8, #2875392
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	ldp	x20, x19, [sp, #32]
	b	L1652ac
L1652a8:
	mov	x21, #0
L1652ac:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2519040
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L165300
	mov	x0, x21
	add	sp, sp, #560
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L165300:
	bl	imp___stack_chk_fail
L165304:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 16530c   
sub_16530c:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2875392
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	add	x0, x19, #48
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2875392
	ldr	x21, [x8, #2112]  // sel viewDidAppear:
	adrp	x8, #2895872
	ldr	x0, [x8, #2576]
	adrp	x8, #2871296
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
	mov	x0, x20
	bl	imp_objc_release
	adrp	x20, #2940928
	ldr	x0, [x20, #1488]
	cbnz	x0, L1653c8
	adrp	x8, #2895872
	ldr	x0, [x8, #3096]
	adrp	x8, #2875392
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #1488]
	str	x0, [x20, #1488]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #1488]
L1653c8:
	ldr	x2, [x19, #40]
	adrp	x8, #2871296
	ldr	x1, [x8, #3936]  // sel addObject:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_msgSend

// @function 1653e4   
sub_1653e4:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2920]  // sel navigationController
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #2928]  // sel popViewControllerAnimated:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, #0
	mov	w1, #17920
	movk	w1, #9155, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2519040
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #1028564
	adr	x8, #84
	nop
	str	d0, [sp, #16]
	adrp	x9, #2519040
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	ldr	x0, [x19, #32]
	bl	imp_objc_retain
	str	x0, [sp, #40]
	adrp	x1, #2519040
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 1654c4   
sub_1654c4:
	ldr	x0, [x0, #32]
	adrp	x8, #2875392
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	b	imp_objc_msgSend

// @function 1654d4   
sub_1654d4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x1, #40]
	bl	imp_objc_retainBlock
	str	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 1654fc   
sub_1654fc:
	ldr	x0, [x0, #40]
	b	imp_objc_release

// @function 165504   
sub_165504:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x20, x0
	add	x0, x0, #48
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	cbz	x0, L1655d0
	adrp	x8, #2875392
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1655d0
	adrp	x8, #2895872
	ldr	x0, [x8, #2992]
	adrp	x8, #2875392
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x22, L1655c0
	ldr	x8, [x20, #32]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	add	w10, w9, #1
	str	w10, [x8, #24]
	cmp	w9, #18
	b.gt	L1655d0
	mov	x0, #0
	mov	w1, #45696
	movk	w1, #3814, lsl #16
	bl	imp_dispatch_time
	ldr	x8, [x20, #40]
	ldr	x8, [x8, #8]
	ldr	x2, [x8, #40]
	adrp	x1, #2519040
	ldr	x1, [x1, #808]
	bl	imp_dispatch_after
	b	L1655d0
L1655c0:
	adrp	x8, #2887680
	ldr	x1, [x8, #3032]  // sel bioTapped
	mov	x0, x19
	bl	imp_objc_msgSend
L1655d0:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 1655e4   
sub_1655e4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x1
	mov	x20, x0
	add	x0, x0, #32
	ldr	x1, [x1, #32]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x0, x20, #40
	ldr	x1, [x19, #40]
	mov	w2, #8
	bl	imp__Block_object_assign
	add	x1, x19, #48
	add	x0, x20, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_copyWeak

// @function 16562c   
sub_16562c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	add	x0, x0, #48
	bl	imp_objc_destroyWeak
	ldr	x0, [x19, #40]
	mov	w1, #8
	bl	imp__Block_object_dispose
	ldr	x0, [x19, #32]
	mov	w1, #8
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp__Block_object_dispose

// @function 165664   
sub_165664:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_3df60
	tbz	w0, #0, L16567c
	ldp	x29, x30, [sp], #16
	ret
L16567c:
	adrp	x0, #2519040
	ldr	x0, [x0, #808]
	adrp	x1, #2596864
	add	x1, x1, #4080
	ldp	x29, x30, [sp], #16
	b	imp_dispatch_async

// @function 165694   
sub_165694:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x0, #2707456  // str "AWEVideoPlayerController"
	add	x0, x0, #256
	adrp	x19, #2707456  // str "setPlaybackRate:"
	add	x19, x19, #288
	mov	x1, x19
	bl	sub_16572c
	adrp	x0, #2707456  // str "IESOwnPlayerWrapper"
	add	x0, x0, #320
	mov	x1, x19
	bl	sub_16572c
	adrp	x0, #2707456  // str "TTVideoEnginePlayer"
	add	x0, x0, #352
	adrp	x19, #2707456  // str "setPlaybackSpeed:"
	add	x19, x19, #384
	mov	x1, x19
	bl	sub_16572c
	adrp	x0, #2707456  // str "TTVideoEngine"
	add	x0, x0, #416
	mov	x1, x19
	bl	sub_16572c
	adrp	x8, #2895872
	ldr	x0, [x8, #2560]
	adrp	x8, #2940928
	adrp	x9, #2871296
	ldr	x1, [x9, #2712]  // sel log:
	ldr	w8, [x8, #1544]
	str	x8, [sp]
	adrp	x2, #2707456  // str "speed: %d player(s) hooked"
	add	x2, x2, #448
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 16572c   
sub_16572c:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]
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
	adrp	x25, #2940928
	ldr	w8, [x25, #1544]
	cmp	w8, #5
	b.gt	L165874
	mov	x0, x19
	bl	imp_NSClassFromString
	mov	x21, x0
	mov	x0, x20
	bl	imp_NSSelectorFromString
	cbz	x21, L165874
	mov	x23, x0
	adrp	x8, #2879488
	ldr	x22, [x8, #3400]  // sel play
	mov	x0, x21
	mov	x1, x23
	bl	imp_class_getInstanceMethod
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_class_getInstanceMethod
	cbz	x24, L165874
	cbz	x0, L165874
	str	xzr, [sp, #24]
	add	x26, sp, #24
	add	x2, sp, #24
	mov	x0, x24
	mov	w1, #2
	mov	w3, #8
	bl	imp_method_getArgumentType
	ldrb	w8, [sp, #24]
	orr	w9, w8, #0x2
	cmp	w9, #102
	b.ne	L165850
	ldrsw	x9, [x25, #1544]
	add	w10, w9, #1
	str	w10, [x25, #1544]
	adrp	x10, #2940928
	add	x10, x10, #1552
	mov	w11, #48
	madd	x24, x9, x11, x10
	stp	x21, x23, [x24]
	strb	w8, [x24, #24]
	str	x22, [x24, #32]
	adr	x9, #384
	nop
	adr	x10, #272
	nop
	cmp	w8, #102
	csel	x2, x10, x9, eq
	mov	x0, x21
	mov	x1, x23
	bl	sub_1658a0
	str	x0, [x24, #16]
	adr	x2, #448
	nop
	mov	x0, x21
	mov	x1, x22
	bl	sub_1658a0
	str	x0, [x24, #40]
	b	L165874
L165850:
	adrp	x8, #2895872
	ldr	x0, [x8, #2560]
	adrp	x8, #2871296
	ldr	x1, [x8, #2712]  // sel log:
	stp	x20, x26, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2707456  // str "speed: %@ -%@ takes '%s' \u2014 not hooked"
	add	x2, x2, #480
	bl	imp_objc_msgSend
L165874:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	add	sp, sp, #112
	ret

// @function 1658a0   
sub_1658a0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x2
	mov	x22, x1
	mov	x23, x0
	bl	imp_class_getInstanceMethod
	mov	x20, x0
	bl	imp_method_getImplementation
	mov	x21, x0
	mov	x0, x20
	bl	imp_method_getTypeEncoding
	mov	x3, x0
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	bl	imp_class_addMethod
	tbz	w0, #0, L165908
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L165908:
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_method_setImplementation

// @function 165924   
sub_165924:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_165bd8
	mov	x21, x0
	fcvt	d0, s8
	mov	x0, x20
	bl	sub_165c98
	cbz	x21, L165974
	ldr	x8, [x21, #16]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	blr	x8
L165974:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 16598c   
sub_16598c:
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	v8.16b, v0.16b
	mov	x19, x1
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_165bd8
	mov	x21, x0
	mov	x0, x20
	mov	v0.16b, v8.16b
	bl	sub_165c98
	cbz	x21, L1659dc
	ldr	x8, [x21, #16]
	mov	x0, x20
	mov	x1, x19
	mov	v0.16b, v8.16b
	blr	x8
L1659dc:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	imp_objc_release

// @function 1659f4   
sub_1659f4:
	stp	d9, d8, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	bl	sub_165bd8
	cbz	x0, L165b34
	mov	x21, x0
	ldr	x8, [x0, #40]
	mov	x0, x19
	mov	x1, x20
	blr	x8
	adrp	x8, #2916352
	ldr	x20, [x8, #3272]
	adrp	x8, #2895872
	ldr	x22, [x8, #2576]
	bl	imp_CACurrentMediaTime
	adrp	x8, #2871296
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_retain
	mov	x20, x0
	bl	sub_165e48
	mov	v8.16b, v0.16b
	adrp	x8, #2895872
	ldr	x0, [x8, #2568]
	adrp	x8, #2871296
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2654208  // str "speed.remember"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	cbz	w23, L165b98
	fmov	d0, #-1.00000000
	fadd	d0, d8, d0
	fabs	d0, d0
	nop
	ldr	d1, #1027000
	fcmp	d0, d1
	b.mi	L165b98
	adrp	x22, #2920448
	add	x22, x22, #488
	ldr	x23, [x22]
	mov	x0, x22
	blr	x23
	mov	w8, #1
	strb	w8, [x0]
	ldrb	w9, [x21, #24]
	ldr	x8, [x21, #16]
	cmp	w9, #102
	b.ne	L165b7c
	ldr	x1, [x21, #8]
	fcvt	s0, d8
	mov	x0, x20
	blr	x8
	b	L165b8c
L165b34:
	adrp	x8, #2916352
	ldr	x21, [x8, #3272]
	adrp	x8, #2895872
	ldr	x20, [x8, #2576]
	bl	imp_CACurrentMediaTime
	adrp	x8, #2871296
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L165b98
L165b7c:
	ldr	x1, [x21, #8]
	mov	x0, x20
	mov	v0.16b, v8.16b
	blr	x8
L165b8c:
	mov	x0, x22
	blr	x23
	strb	wzr, [x0]
L165b98:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	d9, d8, [sp], #80
	b	imp_objc_release
	cmp	w1, #1
	b.ne	L165bd0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L165b8c
L165bd0:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 165bd8   
sub_165bd8:
	stp	x26, x25, [sp, #-80]!
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x23, #2940928
	ldr	w8, [x23, #1544]
	cmp	w8, #1
	b.lt	L165c70
	mov	x24, #0
	mov	x20, #0
	adrp	x8, #2871296
	ldr	x21, [x8, #2936]  // sel isKindOfClass:
	adrp	x8, #2887680
	ldr	x22, [x8, #3416]  // sel isSubclassOfClass:
	adrp	x25, #2940928
	add	x25, x25, #1552
L165c28:
	ldr	x2, [x25]
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L165c58
	cbz	x20, L165c54
	ldr	x0, [x25]
	ldr	x2, [x20]
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L165c58
L165c54:
	mov	x20, x25
L165c58:
	add	x24, x24, #1
	ldrsw	x8, [x23, #1544]
	add	x25, x25, #48
	cmp	x24, x8
	b.lt	L165c28
	b	L165c74
L165c70:
	mov	x20, #0
L165c74:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x26, x25, [sp], #80
	ret

// @function 165c98   
sub_165c98:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v0.16b
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2920448
	add	x0, x0, #488
	ldr	x8, [x0]
	blr	x8
	ldrb	w8, [x0]
	tbnz	w8, #0, L165e28
	adrp	x23, #2895872
	ldr	x0, [x23, #2568]
	adrp	x8, #2871296
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2654208  // str "speed.remember"
	add	x2, x2, #224
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	fmov	d0, #4.00000000
	fcmp	d8, d0
	fmov	d0, #0.25000000
	fccmp	d8, d0, #8, le
	ccmp	w22, #0, #4, pl
	b.eq	L165e28
	adrp	x8, #2916352
	ldr	x1, [x8, #3272]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L165e20
	bl	imp_CACurrentMediaTime
	mov	v9.16b, v0.16b
	adrp	x8, #2875392
	ldr	x1, [x8, #648]  // sel doubleValue
	mov	x0, x20
	bl	imp_objc_msgSend
	fsub	d0, d9, d0
	nop
	ldr	d1, #1026220
	fcmp	d0, d1
	b.mi	L165e20
	bl	sub_165e48
	fabd	d0, d8, d0
	nop
	ldr	d1, #1026324
	fcmp	d0, d1
	b.mi	L165e20
	ldr	x0, [x23, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2895872
	ldr	x0, [x8, #2576]
	adrp	x8, #2871296
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #920]  // sel setQuietObject:forKey:
	adrp	x3, #2707456  // str "speed.last"
	add	x3, x3, #512
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2895872
	ldr	x0, [x8, #2560]
	adrp	x8, #2871296
	ldr	x1, [x8, #2712]  // sel log:
	str	d8, [sp]
	adrp	x2, #2707456  // str "speed: remembered %.2f\u00d7"
	add	x2, x2, #544
	bl	imp_objc_msgSend
L165e20:
	mov	x0, x20
	bl	imp_objc_release
L165e28:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #96
	b	imp_objc_release

// @function 165e48   
sub_165e48:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2895872
	ldr	x0, [x8, #2568]
	adrp	x8, #2871296
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2707456  // str "speed.last"
	add	x2, x2, #512
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2875392
	ldr	x20, [x8, #648]  // sel doubleValue
	adrp	x8, #2871296
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	fmov	d8, #1.00000000
	mov	v0.16b, v8.16b
	cbz	w0, L165ed4
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
L165ed4:
	fmov	d1, #4.00000000
	fcmp	d0, d1
	fmov	d1, #0.25000000
	fccmp	d0, d1, #8, ls
	fcsel	d8, d0, d8, ge
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret

// @function 165f04   
sub_165f04:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbnz	w0, #0, L165f9c
	adrp	x0, #2347008
	add	x0, x0, #693
	bl	imp_objc_getClass
	cbz	x0, L165f9c
	adrp	x0, #2347008
	add	x0, x0, #693
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2879488
	ldr	x1, [x8, #96]  // sel updateWithModel:
	adr	x2, #104
	nop
	adrp	x3, #2940928
	add	x3, x3, #1840
	bl	imp_MSHookMessageEx
	adrp	x8, #2875392
	ldr	x1, [x8, #1192]  // sel layoutSubviews
	adr	x2, #220
	nop
	adrp	x3, #2940928
	add	x3, x3, #1848
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x8, #2887680
	ldr	x1, [x8, #3424]  // sel buttonClicked:
	adr	x2, #252
	nop
	adrp	x3, #2940928
	add	x3, x3, #1856
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_MSHookMessageEx
L165f9c:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 165fa8   
sub_165fa8:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2940928
	ldr	x8, [x8, #1840]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	adrp	x8, #2519040
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #1025632
	adr	x8, #324
	nop
	str	d0, [sp, #16]
	adrp	x9, #2519040
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2514944
	ldr	x0, [x0, #808]
	add	x1, sp, #8
	bl	imp_dispatch_async
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 166038   
sub_166038:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2936832
	ldr	x8, [x8, #1848]
	blr	x8
	mov	x0, x19
	bl	sub_16614c
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_end_catch

// @function 166078   
sub_166078:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	adrp	x8, #2936832
	ldr	x8, [x8, #1856]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, #0
	mov	w1, #17920
	movk	w1, #9155, lsl #16
	bl	imp_dispatch_time
	mov	x20, x0
	adrp	x8, #2514944
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #1025400
	adr	x8, #5092
	nop
	str	d0, [sp, #16]
	adrp	x9, #2514944
	add	x9, x9, #2368
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x1, #2514944
	ldr	x1, [x1, #808]
	add	x2, sp, #8
	mov	x0, x20
	bl	imp_dispatch_after
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 166128   
sub_166128:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #32]
	bl	sub_16614c
	ldp	x29, x30, [sp], #16
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp], #16
	b	imp_objc_end_catch

// @function 16614c   
sub_16614c:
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
	sub	sp, sp, #576
	adrp	x8, #2514944
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2891776
	ldr	x0, [x8, #2568]
	adrp	x8, #2867200
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2867200
	ldr	x19, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2629632  // str "story.likeCount"
	add	x2, x2, #0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x20, L166200
	adrp	x8, #2871296
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbz	w21, #0, L166278
L166200:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x24, #2867200
	adrp	x23, #2867200
	adrp	x25, #2867200
	str	x0, [sp, #80]
	cbz	x0, L16633c
	adrp	x8, #2867200
	ldr	x1, [x8, #2944]  // sel length
	adrp	x0, #2625536  // str "model"
	add	x0, x0, #2880
	bl	imp_objc_msgSend
	cbz	x0, L16633c
	adrp	x8, #2891776
	ldr	x0, [x8, #2584]
	ldr	x1, [x23, #2928]
	bl	imp_objc_msgSend
	mov	x2, x0
	ldr	x1, [x25, #2936]
	mov	x0, x27
	bl	imp_objc_msgSend
	cbz	w0, L166288
	adrp	x2, #2625536  // str "model"
	add	x2, x2, #2880
	mov	x0, x27
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	b	L166520
L166278:
	mov	x0, x26
	mov	x1, #0
	bl	sub_166dd4
	b	L166d24
L166288:
	adrp	x0, #2625536  // str "model"
	add	x0, x0, #2880
	bl	imp_NSSelectorFromString
	mov	x21, x0
	mov	x0, x27
	bl	imp_object_getClass
	mov	x19, x0
	bl	imp_class_isMetaClass
	cbz	w0, L1662bc
	mov	x0, x27
	mov	x1, x21
	bl	imp_class_getClassMethod
	b	L1662c8
L1662bc:
	mov	x0, x19
	mov	x1, x21
	bl	imp_class_getInstanceMethod
L1662c8:
	mov	x20, x0
	cbz	x0, L166330
	mov	x0, x20
	bl	imp_method_getNumberOfArguments
	cmp	w0, #2
	b.ne	L16633c
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-208]
	sub	x1, x29, #208
	mov	x0, x20
	mov	w2, #32
	bl	imp_method_getReturnType
	sub	x8, x29, #208
	mov	w9, #1
	mov	x10, #-4611474908973580288
	movk	x10, #68, lsl #16
	movk	x10, #4, lsl #48
L16630c:
	ldrb	w11, [x8]
	sub	w12, w11, #64
	cmp	w12, #50
	b.hi	L16647c
	lsl	x13, x9, x12
	tst	x13, x10
	b.eq	L166478
	add	x8, x8, #1
	b	L16630c
L166330:
	mov	x0, x19
	bl	imp_class_isMetaClass
	tbz	w0, #0, L166344
L16633c:
	mov	x19, #0
	b	L166528
L166344:
	str	x26, [sp, #8]
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-176]
	stp	q0, q0, [x29, #-208]
	adrp	x8, #2867200
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2613248  // str "_"
	add	x0, x0, #416
	adrp	x21, #2625536  // str "model"
	add	x21, x21, #2880
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stp	x0, x21, [x29, #-256]
	adrp	x8, #2891776
	ldr	x0, [x8, #2592]
	adrp	x8, #2867200
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #256
	mov	w3, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	ldr	x22, [x24, #2776]
	sub	x2, x29, #208
	add	x3, sp, #320
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L166458
	ldur	x8, [x29, #-192]
	ldr	x25, [x8]
	adrp	x26, #2871296
L1663e0:
	mov	x27, #0
	ldr	x23, [x26, #360]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L1663f0:
	ldur	x8, [x29, #-192]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	L166408
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L166408:
	ldur	x8, [x29, #-200]
	ldr	x0, [x8, x27, lsl #3]
	bl	imp_objc_retainAutorelease
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x1, x0
	mov	x0, x19
	bl	imp_class_getInstanceVariable
	mov	x20, x0
	cbnz	x0, L166494
	add	x27, x27, #1
	cmp	x28, x27
	b.ne	L1663f0
	sub	x2, x29, #208
	add	x3, sp, #320
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L1663e0
L166458:
	mov	x0, x21
	bl	imp_objc_release
L166460:
	mov	x19, #0
	ldr	x26, [sp, #8]
	ldr	x27, [sp, #80]
	adrp	x23, #2867200
	adrp	x25, #2867200
	b	L166528
L166478:
	cbz	x12, L166484
L16647c:
	cmp	w11, #35
	b.ne	L1664d8
L166484:
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	b	L16651c
L166494:
	mov	x0, x20
	ldr	x26, [sp, #8]
	ldr	x27, [sp, #80]
	adrp	x23, #2867200
	adrp	x25, #2867200
	bl	imp_ivar_getTypeEncoding
	cbz	x0, L166d70
	ldrb	w8, [x0]
	cmp	w8, #64
	b.ne	L166d70
	mov	x0, x27
	mov	x1, x20
	bl	imp_object_getIvar
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L166d74
L1664d8:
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
	b.eq	L16633c
	adrp	x8, #2871296
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2625536  // str "model"
	add	x2, x2, #2880
	mov	x0, x27
	bl	imp_objc_msgSend
L16651c:
	mov	x29, x29
L166520:
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
L166528:
	mov	x0, x27
	bl	imp_objc_release
	adrp	x1, #2703360  // str "diggCount"
	add	x1, x1, #576
	mov	x0, x19
	bl	sub_167274
	mov	x1, x0
	mov	x0, x27
	bl	sub_166dd4
	adrp	x1, #2703360  // str "shareCount"
	add	x1, x1, #608
	str	x19, [sp, #72]
	mov	x0, x19
	bl	sub_167274
	mov	x28, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	adrp	x8, #2871296
	ldr	x21, [x8, #1408]  // sel superview
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #1304]  // sel subviews
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	bl	imp_objc_release
	ldr	x1, [x24, #2776]
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x22
	str	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L1668f4
	adrp	x24, #2871296
	adrp	x9, #2871296
	ldr	x8, [sp, #144]
	adrp	x10, #2871296
	adrp	x11, #2867200
	ldr	x8, [x8]
	str	x8, [sp, #120]
	stp	x26, x22, [sp, #8]
	stp	x21, x28, [sp, #24]
L1665f4:
	mov	x19, #0
	ldr	x12, [x23, #2928]
	ldr	x8, [x25, #2936]
	stp	x8, x12, [sp, #96]
	ldr	x12, [x24, #1856]
	ldr	x8, [x9, #608]
	stp	x8, x12, [sp, #56]
	ldr	x9, [x10, #1864]
	cmp	x0, #1
	csinc	x8, x0, xzr, hi
	str	x8, [sp, #112]
	ldr	x8, [x11, #2768]
	stp	x8, x9, [sp, #40]
L166628:
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]
	cmp	x8, x9
	b.eq	L166644
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L166644:
	ldr	x8, [sp, #136]
	ldr	x20, [x8, x19, lsl #3]
	cmp	x20, x27
	b.eq	L166870
	adrp	x8, #2891776
	ldr	x0, [x8, #3056]
	ldr	x1, [sp, #104]
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x20
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	cbz	w0, L166870
	mov	x0, x20
	bl	imp_objc_retain
	mov	x28, x0
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x24, [sp, #56]
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	adrp	x27, #2609152  // str ""
	add	x27, x27, #2368
	csel	x0, x27, x0, eq
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x28
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cmp	x0, #0
	csel	x0, x27, x0, eq
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [x29, #-176]
	stp	q0, q0, [x29, #-208]
	adrp	x8, #2703360  // str "share"
	add	x9, x8, #704
	nop
	add	x8, x8, #736
	stp	x9, x8, [x29, #-256]
	adrp	x8, #2703360  // str "\u043e\u0442\u043f\u0440\u0430\u0432"
	add	x9, x8, #768
	nop
	add	x8, x8, #800
	stp	x9, x8, [x29, #-240]
	adrp	x8, #2703360  // str "\u043f\u043e\u0434\u0456\u043b"
	add	x9, x8, #832
	nop
	add	x8, x8, #864
	stp	x9, x8, [x29, #-224]
	adrp	x8, #2891776
	ldr	x0, [x8, #2592]
	sub	x2, x29, #256
	ldr	x1, [sp, #40]
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	sub	x2, x29, #208
	add	x3, sp, #320
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L166840
	ldur	x8, [x29, #-192]
	ldr	x27, [x8]
L1667b0:
	mov	x25, #0
	adrp	x8, #2871296
	ldr	x20, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L1667c4:
	ldur	x8, [x29, #-192]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L1667dc
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L1667dc:
	ldur	x8, [x29, #-200]
	ldr	x26, [x8, x25, lsl #3]
	mov	x0, x22
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1668b0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1668b0
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	L1667c4
	sub	x2, x29, #208
	add	x3, sp, #320
	mov	x0, x24
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x26, [sp, #8]
	adrp	x23, #2867200
	adrp	x25, #2867200
	cbnz	x0, L1667b0
L166840:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	ldr	x27, [sp, #80]
	ldp	x21, x28, [sp, #24]
	ldr	x22, [sp, #16]
	adrp	x24, #2871296
L166870:
	add	x19, x19, #1
	ldr	x8, [sp, #112]
	cmp	x19, x8
	b.ne	L166628
	add	x2, sp, #128
	add	x3, sp, #192
	mov	x0, x22
	ldr	x1, [sp, #88]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x11, #2867200
	adrp	x10, #2871296
	adrp	x9, #2871296
	mov	w20, #0
	cbnz	x0, L1665f4
	b	L1668f8
L1668b0:
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x28
	ldr	x28, [sp, #32]
	mov	x1, x28
	bl	sub_166dd4
	mov	w20, #1
	ldp	x26, x22, [sp, #8]
	ldr	x27, [sp, #80]
	ldr	x21, [sp, #24]
	b	L1668f8
L1668f4:
	mov	w20, #0
L1668f8:
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #2912256
	ldr	x1, [x25, #3280]
	mov	x0, x27
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x27
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L166b90
	cmp	x28, #1
	b.lt	L166b90
	cbnz	w20, L166b90
	adrp	x8, #2871296
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L166b90
	cbz	x19, L166990
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cmp	x20, x23
	b.eq	L166ba8
L166990:
	adrp	x8, #2871296
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x19
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x0, [x8, #2656]
	adrp	x8, #2867200
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2871296
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x0, [x8, #3112]
	adrp	x8, #2514944
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2871296
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x20, #2891776
	ldr	x0, [x20, #2696]
	adrp	x8, #2871296
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [x20, #2696]
	adrp	x8, #2867200
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x20, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2867200
	ldr	x19, [x8, #2984]  // sel layer
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1400832
	ldr	s0, [x8, #1600]
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #1.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x23
	mov	x2, x24
	bl	imp_objc_msgSend
	ldr	x1, [x25, #3280]
	mov	x0, x27
	mov	x2, x24
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L166bac
L166b90:
	adrp	x8, #2867200
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x19
	mov	w2, #1
	bl	imp_objc_msgSend
	b	L166d0c
L166ba8:
	mov	x24, x19
L166bac:
	mov	x0, x28
	bl	sub_1673c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2703360  // str "\u2197 "
	add	x0, x0, #640
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	tbnz	w21, #0, L166c4c
	adrp	x8, #2867200
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x24
	mov	x2, x19
	bl	imp_objc_msgSend
	adrp	x8, #2871296
	ldr	x1, [x8, #3336]  // sel sizeToFit
	mov	x0, x24
	bl	imp_objc_msgSend
L166c4c:
	adrp	x8, #2867200
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x24
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2871296
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	bl	imp_CGRectGetMinX
	mov	v8.16b, v0.16b
	adrp	x8, #2867200
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x24
	bl	imp_objc_msgSend
	fmov	d0, #-0.50000000
	fmul	d0, d2, d0
	fadd	d0, d8, d0
	fmov	d1, #-6.00000000
	fadd	d0, d0, d1
	frinta	d8, d0
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMidY
	frinta	d9, d0
	adrp	x8, #2875392
	ldr	x1, [x8, #56]  // sel center
	mov	x0, x24
	bl	imp_objc_msgSend
	fcmp	d1, d9
	b.ne	L166ce8
	fcmp	d0, d8
	b.eq	L166d00
L166ce8:
	adrp	x8, #2871296
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x24
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
L166d00:
	mov	x0, x19
	bl	imp_objc_release
	mov	x19, x24
L166d0c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
L166d24:
	mov	x0, x26
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2514944
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L166d80
	add	sp, sp, #576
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
L166d70:
	mov	x19, #0
L166d74:
	mov	x0, x21
	bl	imp_objc_release
	b	L166528
L166d80:
	bl	imp___stack_chk_fail
	b	L166db0
	b	L166db0
	b	L166da8
	b	L166da8
	b	L166db0
	b	L166da8
	b	L166da8
	b	L166db0
	b	L166da8
L166da8:
	str	x26, [sp, #8]
	b	L166db0
L166db0:
	mov	x8, x1
	mov	x2, x0
	cmp	w8, #1
	b.ne	L166dcc
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L166460
L166dcc:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 166dd4   
sub_166dd4:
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
	mov	x22, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2871296
	ldr	x21, [x8, #1408]  // sel superview
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x27, #2912256
	ldr	x1, [x27, #3288]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cmp	x22, #1
	b.lt	L166e88
	cbz	x20, L166e88
	adrp	x8, #2871296
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, L166e80
	adrp	x8, #2871296
	ldr	x1, [x8, #1464]  // sel isHidden
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L166ed8
L166e80:
	mov	x0, x24
	bl	imp_objc_release
L166e88:
	adrp	x8, #2867200
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x23
	mov	w2, #1
	bl	imp_objc_msgSend
L166e9c:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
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
L166ed8:
	adrp	x8, #2871296
	ldr	x1, [x8, #1472]  // sel alpha
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	nop
	ldr	d0, #1021816
	fcmp	d8, d0
	b.mi	L166e88
	cbz	x23, L166f2c
	mov	x0, x23
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	imp_objc_release
	cmp	x21, x20
	b.eq	L167140
L166f2c:
	adrp	x8, #2871296
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x0, [x8, #2656]
	adrp	x8, #2867200
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2871296
	ldr	x1, [x8, #40]  // sel setUserInteractionEnabled:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2867200
	ldr	x1, [x8, #3040]  // sel setTextAlignment:
	mov	x0, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x8, #2891776
	ldr	x0, [x8, #3112]
	adrp	x8, #2514944
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2871296
	ldr	x1, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d0, #12.00000000
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3056]  // sel setFont:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x24, #2891776
	ldr	x0, [x24, #2696]
	adrp	x8, #2871296
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x24, #2696]
	adrp	x8, #2863104
	ldr	x1, [x8, #4008]  // sel blackColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retainAutorelease
	mov	x24, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3136]  // sel CGColor
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2863104
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #1712]  // sel setShadowColor:
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #1720]  // sel setShadowOpacity:
	adrp	x8, #1396736
	ldr	s0, [x8, #1600]
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #1728]  // sel setShadowRadius:
	fmov	d0, #2.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #1736]  // sel setShadowOffset:
	fmov	d1, #1.00000000
	fmov	d0, xzr
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2863104
	ldr	x1, [x8, #3032]  // sel addSubview:
	mov	x0, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	ldr	x1, [x27, #3288]
	mov	x0, x19
	mov	x2, x21
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	b	L167144
L167140:
	mov	x21, x23
L167144:
	mov	x0, x22
	bl	sub_1673c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3600]  // sel text
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w24, #0, L1671b8
	adrp	x8, #2863104
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	adrp	x8, #2867200
	ldr	x1, [x8, #3336]  // sel sizeToFit
	mov	x0, x21
	bl	imp_objc_msgSend
L1671b8:
	adrp	x8, #2863104
	ldr	x1, [x8, #3160]  // sel setHidden:
	mov	x0, x21
	mov	w2, #0
	bl	imp_objc_msgSend
	adrp	x8, #2867200
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	v10.16b, v1.16b
	mov	v11.16b, v2.16b
	mov	v12.16b, v3.16b
	bl	imp_CGRectGetMidX
	frinta	d8, d0
	mov	v0.16b, v9.16b
	mov	v1.16b, v10.16b
	mov	v2.16b, v11.16b
	mov	v3.16b, v12.16b
	bl	imp_CGRectGetMaxY
	mov	v9.16b, v0.16b
	adrp	x8, #2863104
	ldr	x1, [x8, #3008]  // sel bounds
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d0, #0.50000000
	fmul	d0, d3, d0
	fadd	d0, d9, d0
	frinta	d9, d0
	adrp	x8, #2871296
	ldr	x1, [x8, #56]  // sel center
	mov	x0, x21
	bl	imp_objc_msgSend
	fcmp	d0, d8
	b.ne	L16724c
	fcmp	d1, d9
	b.eq	L167264
L16724c:
	adrp	x8, #2867200
	ldr	x1, [x8, #200]  // sel setCenter:
	mov	x0, x21
	mov	v0.16b, v8.16b
	mov	v1.16b, v9.16b
	bl	imp_objc_msgSend
L167264:
	mov	x0, x22
	bl	imp_objc_release
	mov	x23, x21
	b	L166e9c

// @function 167274   
sub_167274:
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
	adrp	x8, #2879488
	ldr	x2, [x8, #3432]  // sel statistics
	adrp	x8, #2863104
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L1672e8
	adrp	x8, #2867200
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2699264  // str "statistics"
	add	x2, x2, #672
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	L1672ec
L1672e8:
	mov	x22, #0
L1672ec:
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x2, x0
	mov	x0, x22
	mov	x1, x21
	bl	imp_objc_msgSend
	cbz	w0, L16732c
	adrp	x8, #2867200
	ldr	x1, [x8, #1664]  // sel valueForKey:
	mov	x0, x22
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	L167330
L16732c:
	mov	x23, #0
L167330:
	adrp	x8, #2875392
	ldr	x24, [x8, #4032]  // sel longLongValue
	mov	x0, x23
	mov	x1, x21
	mov	x2, x24
	bl	imp_objc_msgSend
	cbz	w0, L167360
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x21, x0
	b	L167364
L167360:
	mov	x21, #-1
L167364:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L167374:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
	b	L1673a0
L1673a0:
	cmp	w1, #1
	b.ne	L1673b8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #-1
	b	L167374
L1673b8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 1673c0   
sub_1673c0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	w8, #16960
	movk	w8, #15, lsl #16
	cmp	x0, x8
	b.lt	L16740c
	adrp	x8, #2887680
	scvtf	d0, x0
	ldr	x0, [x8, #2632]
	adrp	x8, #1400832
	ldr	d1, [x8, #1384]
	fdiv	d0, d0, d1
	adrp	x8, #2867200
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #2699264  // str "%.1fM"
	add	x2, x2, #896
	b	L167498
L16740c:
	mov	w8, #10000
	cmp	x0, x8
	b.lt	L167448
	adrp	x8, #2887680
	scvtf	d0, x0
	ldr	x0, [x8, #2632]
	nop
	ldr	d1, #1021184
	fdiv	d0, d0, d1
	adrp	x8, #2867200
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #2699264  // str "%.0fK"
	add	x2, x2, #928
	b	L167498
L167448:
	adrp	x8, #2887680
	ldr	x8, [x8, #2632]
	cmp	x0, #1000
	b.lt	L167480
	scvtf	d0, x0
	nop
	ldr	d1, #1021128
	fdiv	d0, d0, d1
	adrp	x9, #2867200
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	d0, [sp]
	adrp	x2, #2699264  // str "%.1fK"
	add	x2, x2, #960
	b	L167494
L167480:
	adrp	x9, #2867200
	ldr	x1, [x9, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2666496  // str "%lld"
	add	x2, x2, #3872
L167494:
	mov	x0, x8
L167498:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	b	imp_objc_autoreleaseReturnValue

// @function 1674b0   
sub_1674b0:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	ldr	x0, [x0, #32]
	bl	sub_16614c
	ldp	x29, x30, [sp], #16
	ret
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp], #16
	b	imp_objc_end_catch

// @function 167f98   
sub_167f98:
	sub	sp, sp, #320
	stp	d13, d12, [sp, #176]
	stp	d11, d10, [sp, #192]
	stp	d9, d8, [sp, #208]
	stp	x28, x27, [sp, #224]
	stp	x26, x25, [sp, #240]
	stp	x24, x23, [sp, #256]
	stp	x22, x21, [sp, #272]
	stp	x20, x19, [sp, #288]
	stp	x29, x30, [sp, #304]
	add	x29, sp, #304
	mov	x25, x0
	adrp	x8, #2510848
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	ldr	x0, [x0, #32]
	mov	x1, #0
	bl	imp_CGImageSourceCreateWithURL
	cbz	x0, L168138
	mov	x20, x0
	bl	imp_CGImageSourceGetCount
	mov	x22, x0
	adrp	x8, #2510848
	ldr	x8, [x8, #1072]
	ldr	x8, [x8]
	str	x8, [sp, #112]
	adrp	x24, #2883584
	ldr	x0, [x24, #2576]
	adrp	x8, #2859008
	ldr	x21, [x8, #2728]  // sel numberWithBool:
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #136]
	adrp	x8, #2506752
	ldr	x8, [x8, #1088]
	ldr	x8, [x8]
	str	x8, [sp, #120]
	ldr	x0, [x24, #2576]
	ldr	d0, [x25, #48]
	nop
	ldr	d1, #1017500
	fminnm	d0, d0, d1
	adrp	x8, #2859008
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #144]
	adrp	x8, #2506752
	ldr	x8, [x8, #1080]
	ldr	x8, [x8]
	str	x8, [sp, #128]
	ldr	x0, [x24, #2576]
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #152]
	adrp	x8, #2883584
	ldr	x0, [x8, #2584]
	adrp	x8, #2859008
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	add	x2, sp, #136
	add	x3, sp, #112
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	cmp	x22, #2
	b.lo	L168140
	adrp	x8, #2883584
	ldr	x0, [x8, #2784]
	adrp	x8, #2859008
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cmp	x22, #151
	str	x25, [sp, #8]
	b.lo	L168188
	add	x8, x22, #149
	mov	x9, #14855
	movk	x9, #41069, lsl #16
	movk	x9, #1747, lsl #32
	movk	x9, #27962, lsl #48
	umulh	x8, x8, x9
	lsr	x21, x8, #6
	b	L16818c
L168138:
	mov	x19, #0
	b	L168404
L168140:
	mov	x0, x20
	mov	x1, #0
	mov	x2, x27
	bl	imp_CGImageSourceCreateThumbnailAtIndex
	cbz	x0, L1683dc
	mov	x22, x0
	adrp	x8, #2883584
	ldr	x0, [x8, #2664]
	adrp	x8, #2867200
	ldr	x1, [x8, #680]  // sel imageWithCGImage:
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_CGImageRelease
	b	L1683f4
L168188:
	mov	w21, #1
L16818c:
	mov	x24, #0
	adrp	x8, #2867200
	ldr	x9, [x8, #680]  // sel imageWithCGImage:
	adrp	x8, #2859008
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #40]
	adrp	x8, #2506752
	ldr	x8, [x8, #1048]
	ldr	x8, [x8]
	str	x8, [sp, #32]
	adrp	x8, #2863104
	adrp	x9, #2506752
	ldr	x9, [x9, #1064]
	ldr	x28, [x8, #456]
	ldr	x8, [x9]
	str	x8, [sp, #16]
	adrp	x8, #2863104
	ldr	x8, [x8, #648]  // sel doubleValue
	str	x8, [sp, #56]
	ucvtf	d11, x21
	fmov	d9, xzr
	nop
	ldr	d12, #1017180
	nop
	ldr	d10, #1017228
	str	x27, [sp, #24]
L1681f4:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x27
	bl	imp_CGImageSourceCreateThumbnailAtIndex
	cbz	x0, L168390
	mov	x23, x0
	mov	x19, x22
	adrp	x8, #2883584
	ldr	x0, [x8, #2664]
	ldr	x1, [sp, #48]
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x22, x26
	mov	x0, x26
	ldr	x1, [sp, #40]
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_CGImageRelease
	mov	x0, x20
	mov	x1, x24
	mov	x2, #0
	bl	imp_CGImageSourceCopyPropertiesAtIndex
	mov	x23, x0
	mov	x1, x28
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	cbz	x0, L168294
	mov	x0, x26
	bl	imp_objc_retain
	mov	x25, x0
	b	L1682ec
L168294:
	mov	x0, x23
	mov	x1, x28
	ldr	x2, [sp, #16]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, L1682c0
	mov	x0, x27
	bl	imp_objc_retain
	b	L1682dc
L1682c0:
	mov	x0, x23
	mov	x1, x28
	adrp	x2, #2695168  // str "{WebP}"
	add	x2, x2, #992
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L1682dc:
	mov	x25, x0
	mov	x0, x27
	bl	imp_objc_release
	ldr	x27, [sp, #24]
L1682ec:
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2695168  // str "UnclampedDelayTime"
	add	x2, x2, #1024
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	fcmp	d0, #0.0
	b.ne	L168360
	mov	x0, x25
	mov	x1, x28
	adrp	x2, #2695168  // str "DelayTime"
	add	x2, x2, #1056
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x1, [sp, #56]
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	ldr	x27, [sp, #24]
	bl	imp_objc_release
L168360:
	mov	x0, x26
	bl	imp_objc_release
	fcmp	d8, d12
	fcsel	d0, d8, d10, gt
	fmul	d0, d0, d11
	fadd	d9, d9, d0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x26, x22
	mov	x22, x19
L168390:
	add	x24, x24, x21
	cmp	x24, x22
	b.lo	L1681f4
	adrp	x8, #2859008
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x26
	bl	imp_objc_msgSend
	cbz	x0, L1683e4
	adrp	x8, #2883584
	ldr	x0, [x8, #2664]
	fmax	d0, d9, d10
	adrp	x8, #2875392
	ldr	x1, [x8, #3560]  // sel animatedImageWithImages:duration:
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	L1683e8
L1683dc:
	mov	x19, #0
	b	L1683f4
L1683e4:
	mov	x19, #0
L1683e8:
	ldr	x25, [sp, #8]
	mov	x0, x26
	bl	imp_objc_release
L1683f4:
	mov	x0, x20
	bl	imp_CFRelease
	mov	x0, x27
	bl	imp_objc_release
L168404:
	adrp	x8, #2506752
	ldr	x8, [x8, #768]
	str	x8, [sp, #64]
	nop
	ldr	d0, #1016364
	adr	x8, #172
	nop
	adrp	x9, #2510848
	add	x9, x9, #1152
	str	d0, [sp, #72]
	stp	x8, x9, [sp, #80]
	add	x8, sp, #64
	add	x20, x8, #40
	add	x1, x25, #40
	mov	x0, x20
	bl	imp_objc_copyWeak
	str	x19, [sp, #96]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2506752
	ldr	x0, [x0, #808]
	add	x1, sp, #64
	bl	imp_dispatch_async
	ldr	x0, [sp, #96]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_destroyWeak
	ldur	x8, [x29, #-144]
	adrp	x9, #2506752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1684c0
	ldp	x29, x30, [sp, #304]
	ldp	x20, x19, [sp, #288]
	ldp	x22, x21, [sp, #272]
	ldp	x24, x23, [sp, #256]
	ldp	x26, x25, [sp, #240]
	ldp	x28, x27, [sp, #224]
	ldp	d9, d8, [sp, #208]
	ldp	d11, d10, [sp, #192]
	ldp	d13, d12, [sp, #176]
	add	sp, sp, #320
	ret
L1684c0:
	bl	imp___stack_chk_fail

// @function 1684c4   
sub_1684c4:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	ldr	x19, [x0, #32]
	add	x0, x0, #40
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #3592]  // sel image
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #3536]  // sel setImage:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	imp_objc_release

// @function 16872c   
sub_16872c:
	sub	sp, sp, #352
	stp	x28, x27, [sp, #256]
	stp	x26, x25, [sp, #272]
	stp	x24, x23, [sp, #288]
	stp	x22, x21, [sp, #304]
	stp	x20, x19, [sp, #320]
	stp	x29, x30, [sp, #336]
	add	x29, sp, #336
	adrp	x8, #2506752
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	imp_objc_retain
	str	x0, [sp, #32]
	adrp	x0, #2625536  // str "background"
	add	x0, x0, #288
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	adrp	x28, #2883584
	ldr	x0, [x28, #2776]
	adrp	x8, #2859008
	ldr	x21, [x8, #3864]  // sel defaultManager
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #2488]  // sel contentsOfDirectoryAtURL:includingPropertiesForKeys:options:error:
	str	x19, [sp, #24]
	mov	x2, x19
	mov	x3, #0
	mov	x4, #0
	mov	x5, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2859008
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L168898
	mov	x24, x0
	ldr	x8, [sp, #64]
	ldr	x20, [x8]
L168810:
	mov	x19, #0
	adrp	x8, #2863104
	ldr	x25, [x8, #2328]  // sel removeItemAtURL:error:
L16881c:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	L168834
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L168834:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x19, lsl #3]
	ldr	x0, [x28, #2776]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x27
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x24
	b.lo	L16881c
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x24, x0
	cbnz	x0, L168810
L168898:
	mov	x0, x22
	bl	imp_objc_release
	ldr	x19, [sp, #32]
	cbz	x19, L16892c
	adrp	x8, #2867200
	ldr	x22, [x8, #2504]  // sel pathExtension
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2863104
	ldr	x25, [x8, #608]  // sel lowercaseString
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2944]  // sel length
	bl	imp_objc_msgSend
	cbz	x0, L168970
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	b	L168978
L16892c:
	adrp	x8, #2883584
	ldr	x0, [x8, #2568]
	adrp	x8, #2859008
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2641920  // str "comments.bg"
	add	x3, x3, #1376
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x25, #0
	ldr	x20, [sp, #24]
	b	L168b3c
L168970:
	adrp	x22, #2658304  // str "jpg"
	add	x22, x22, #32
L168978:
	ldr	x20, [sp, #24]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2883584
	ldr	x23, [x8, #2632]
	nop
	ldr	x0, [x8, #2872]
	adrp	x8, #2863104
	ldr	x1, [x8, #336]  // sel date
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #640]  // sel timeIntervalSince1970
	bl	imp_objc_msgSend
	adrp	x8, #2863104
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x22, [sp, #8]
	str	d0, [sp]
	adrp	x2, #2695168  // str "comments-%.0f.%@"
	add	x2, x2, #1088
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2863104
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x0, x20
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2875392
	ldr	x1, [x8, #3568]  // sel startAccessingSecurityScopedResource
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x25, x0
	ldr	x0, [x28, #2776]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	xzr, [sp, #40]
	adrp	x8, #2871296
	ldr	x1, [x8, #2272]  // sel copyItemAtURL:toURL:error:
	add	x4, sp, #40
	mov	x2, x19
	mov	x3, x24
	bl	imp_objc_msgSend
	ldr	x0, [sp, #40]
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x26
	bl	imp_objc_release
	cbz	w25, L168a84
	adrp	x8, #2875392
	ldr	x1, [x8, #3576]  // sel stopAccessingSecurityScopedResource
	mov	x0, x19
	bl	imp_objc_msgSend
L168a84:
	cbz	x21, L168ad8
	adrp	x8, #2883584
	ldr	x25, [x8, #2560]
	adrp	x8, #2863104
	ldr	x1, [x8, #808]  // sel localizedDescription
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2695168  // str "comments bg: copy failed %@"
	add	x2, x2, #1120
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x25, #0
	b	L168b24
L168ad8:
	adrp	x8, #2883584
	ldr	x0, [x8, #2568]
	adrp	x8, #2859008
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	adrp	x3, #2641920  // str "comments.bg"
	add	x3, x3, #1376
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_retain
	mov	x25, x0
L168b24:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L168b3c:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2506752
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L168b90
	mov	x0, x25
	ldp	x29, x30, [sp, #336]
	ldp	x20, x19, [sp, #320]
	ldp	x22, x21, [sp, #304]
	ldp	x24, x23, [sp, #288]
	ldp	x26, x25, [sp, #272]
	ldp	x28, x27, [sp, #256]
	add	sp, sp, #352
	b	imp_objc_autoreleaseReturnValue
L168b90:
	bl	imp___stack_chk_fail

// @function 168b94   
sub_168b94:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	bl	sub_3df60
	tbnz	w0, #0, L168ce8
	adrp	x0, #2334720
	add	x0, x0, #854
	bl	imp_objc_getClass
	cbz	x0, L168ce8
	adrp	x0, #2334720
	add	x0, x0, #854
	bl	imp_objc_getClass
	adrp	x8, #2863104
	ldr	x1, [x8, #136]  // sel viewDidLayoutSubviews
	adr	x2, #296
	nop
	adrp	x3, #2928640
	add	x3, x3, #1864
	bl	imp_MSHookMessageEx
	adrp	x0, #2318336
	add	x0, x0, #3628
	bl	imp_objc_getClass
	adrp	x8, #2863104
	ldr	x19, [x8, #1192]  // sel layoutSubviews
	adr	x2, #1412
	nop
	adrp	x3, #2928640
	add	x3, x3, #1872
	mov	x1, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2318336
	add	x0, x0, #3652
	bl	imp_objc_getClass
	adr	x2, #1636
	nop
	adrp	x3, #2928640
	add	x3, x3, #1880
	mov	x1, x19
	bl	imp_MSHookMessageEx
	bl	sub_1694a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, #2928640
	strb	w8, [x9, #1888]
	bl	imp_objc_release
	adrp	x8, #2883584
	ldr	x0, [x8, #2616]
	adrp	x8, #2859008
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2572288
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #2883584
	ldr	x0, [x8, #2984]
	adrp	x8, #2863104
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2588672
	add	x5, x5, #16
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
L168ce8:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 168cf8   
sub_168cf8:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	mov	x19, x0
	adrp	x8, #2928640
	ldr	x8, [x8, #1864]
	blr	x8
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	w1, #8
	bl	sub_169644
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x21, #2904064
	ldr	x1, [x21, #3296]
	mov	x0, x22
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]
	bl	sub_1694a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x23, L1690d4
	cbz	x24, L1690d4
	adrp	x20, #2859008
	ldr	x8, [sp, #72]
	cbnz	x8, L168e00
	adrp	x8, #2887680
	ldr	x0, [x8, #272]
	bl	imp_objc_alloc
	mov	x19, x0
	ldr	x1, [x20, #3008]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2859008
	ldr	x1, [x8, #2952]  // sel initWithFrame:
	mov	x0, x19
	bl	imp_objc_msgSend
	str	x0, [sp, #72]
	adrp	x8, #2859008
	ldr	x1, [x8, #3024]  // sel setAutoresizingMask:
	ldr	x0, [sp, #72]
	mov	w2, #18
	bl	imp_objc_msgSend
	ldr	x1, [x21, #3296]
	mov	x0, x22
	ldr	x2, [sp, #72]
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
L168e00:
	adrp	x8, #2863104
	ldr	x1, [x8, #1408]  // sel superview
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	imp_objc_release
	cmp	x19, x23
	b.eq	L168e40
	adrp	x8, #2867200
	ldr	x1, [x8, #1016]  // sel insertSubview:atIndex:
	mov	x0, x23
	ldr	x2, [sp, #72]
	mov	x3, #0
	bl	imp_objc_msgSend
L168e40:
	ldr	x1, [x20, #3008]
	mov	x0, x23
	bl	imp_objc_msgSend
	adrp	x8, #2859008
	ldr	x1, [x8, #3120]  // sel setFrame:
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	adrp	x8, #2875392
	ldr	x1, [x8, #3584]  // sel loadURL:
	ldr	x0, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	stp	x24, x23, [sp]
	str	x22, [sp, #16]
	adrp	x8, #2883584
	ldr	x19, [x8, #2784]
	adrp	x8, #2863104
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x23
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2871296
	ldr	x1, [x8, #2152]  // sel arrayWithArray:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	imp_objc_release
	mov	w22, #0
	adrp	x8, #2859008
	ldr	x25, [x8, #3520]  // sel count
	nop
	ldr	x26, [x8, #3560]
	adrp	x8, #2863104
	ldr	x27, [x8, #1032]  // sel removeObjectAtIndex:
	adrp	x8, #2859008
	ldr	x28, [x8, #2928]  // sel class
	nop
	adrp	x9, #2863104
	ldr	x21, [x8, #2936]
	nop
	adrp	x10, #2859008
	ldr	x12, [x9, #616]
	adrp	x9, #2859008
	adrp	x11, #2863104
	ldr	x8, [x8, #3280]
	stp	x8, x12, [sp, #40]
	ldr	x12, [x10, #2976]
	ldr	x8, [x9, #2728]
	stp	x8, x12, [sp, #24]
	ldr	x8, [x11, #1504]
	str	x8, [sp, #56]
L168f28:
	mov	x0, x24
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	w22, #79
	b.hi	L1690e8
	cbz	x0, L1690e8
	mov	x0, x24
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x27
	mov	x2, #0
	bl	imp_objc_msgSend
	ldr	x8, [sp, #72]
	cmp	x19, x8
	b.eq	L1690c4
	adrp	x8, #2883584
	ldr	x0, [x8, #2824]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L168fd4
	mov	x0, x19
	mov	x1, x28
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #48]
	adrp	x2, #2695168  // str "Passthrough"
	add	x2, x2, #1152
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	w20, L169094
L168fd4:
	adrp	x8, #2904064
	ldr	x1, [x8, #3304]
	mov	x0, x19
	bl	imp_objc_getAssociatedObject
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbnz	x20, L169070
	adrp	x8, #2883584
	ldr	x0, [x8, #2696]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	ldr	x1, [sp, #32]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2899968
	ldr	x23, [x8, #3304]
	adrp	x8, #2879488
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #24]
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	mov	w3, #1
	bl	imp_objc_setAssociatedObject
	mov	x0, x20
	bl	imp_objc_release
L169070:
	adrp	x8, #2883584
	ldr	x0, [x8, #40]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1690c4
L169094:
	mov	x0, x19
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x24
	ldr	x1, [sp, #56]
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
L1690c4:
	mov	x0, x19
	bl	imp_objc_release
	add	w22, w22, #1
	b	L168f28
L1690d4:
	adrp	x8, #2859008
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	ldr	x0, [sp, #72]
	bl	imp_objc_msgSend
	b	L1690f8
L1690e8:
	mov	x0, x24
	bl	imp_objc_release
	ldp	x23, x22, [sp, #8]
	ldr	x24, [sp]
L1690f8:
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	b	imp_objc_release
	b	L169148
	b	L169148
	b	L169148
	b	L169148
	b	L169148
L169148:
	cmp	w1, #1
	b.ne	L169174
	bl	imp_objc_begin_catch
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	add	sp, sp, #176
	b	imp_objc_end_catch
L169174:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 16917c   
sub_16917c:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	adrp	x8, #2924544
	ldr	x8, [x8, #1872]
	blr	x8
	adrp	x8, #2924544
	ldrb	w8, [x8, #1888]
	cbz	w8, L16926c
	adrp	x24, #2879488
	ldr	x20, [x24, #2696]
	adrp	x8, #2854912
	ldr	x21, [x8, #3280]  // sel clearColor
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2854912
	ldr	x23, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [x24, #2696]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2968]  // sel contentView
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L16926c:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 169280   
sub_169280:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x21, x0
	adrp	x8, #2924544
	ldr	x8, [x8, #1880]
	blr	x8
	adrp	x8, #2924544
	ldrb	w8, [x8, #1888]
	cbz	w8, L1693b8
	adrp	x8, #2879488
	ldr	x0, [x8, #2696]
	adrp	x8, #2854912
	ldr	x20, [x8, #3280]  // sel clearColor
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2854912
	ldr	x19, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2859008
	ldr	x22, [x8, #1408]  // sel superview
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbz	x0, L16947c
	mov	x21, x0
	mov	w27, #0
	adrp	x8, #2854912
	ldr	x23, [x8, #2928]  // sel class
	nop
	ldr	x24, [x8, #2936]
	adrp	x28, #2879488
	adrp	x26, #2879488
L16933c:
	ldr	x0, [x28, #3064]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	tbnz	w0, #0, L1693d4
	ldr	x0, [x26, #3072]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x24
	bl	imp_objc_msgSend
	cbnz	w0, L1693d4
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	x25, L169480
	add	w8, w27, #1
	mov	x21, x25
	cmp	w27, #2
	mov	x27, x8
	b.lo	L16933c
	b	L169480
L1693b8:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret
L1693d4:
	adrp	x23, #2879488
	ldr	x0, [x23, #2696]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2854912
	ldr	x22, [x8, #2968]  // sel contentView
	nop
	ldr	x1, [x8, #2832]
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L169474
	ldr	x0, [x23, #2696]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
L169474:
	mov	x25, x21
	b	L169480
L16947c:
	mov	x25, #0
L169480:
	mov	x0, x25
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_release

// @function 1694a0   
sub_1694a0:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x8, #2879488
	ldr	x0, [x8, #2568]
	adrp	x8, #2854912
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2637824  // str "comments.bg"
	add	x2, x2, #1376
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x0, [x8, #2632]
	adrp	x8, #2854912
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	w0, L1695f4
	adrp	x8, #2854912
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x19
	bl	imp_objc_msgSend
	cbz	x0, L1695f4
	adrp	x0, #2621440  // str "background"
	add	x0, x0, #288
	bl	sub_20ce8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #1960]  // sel URLByAppendingPathComponent:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x0, [x8, #2776]
	adrp	x8, #2854912
	ldr	x1, [x8, #3864]  // sel defaultManager
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2000]  // sel path
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #2008]  // sel fileExistsAtPath:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	cmp	w0, #0
	csel	x0, x21, xzr, ne
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L1695f8
L1695f4:
	mov	x20, #0
L1695f8:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_autoreleaseReturnValue

// @function 169618   
sub_169618:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	bl	sub_1694a0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, #2924544
	strb	w8, [x9, #1888]
	ldp	x29, x30, [sp], #16
	b	imp_objc_release

// @function 169644   
sub_169644:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	mov	x20, x1
	adrp	x8, #2502656
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	bl	imp_NSStringFromClass
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #616]  // sel containsString:
	adrp	x2, #2691072  // str "CommentArchContainer"
	add	x2, x2, #1184
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L1696d0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	b	L1697b4
L1696d0:
	subs	w20, w20, #1
	b.lt	L1697a4
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2859008
	ldr	x1, [x8, #1304]  // sel subviews
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2854912
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16979c
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
L169728:
	mov	x25, #0
	cmp	x0, #1
	csinc	x26, x0, xzr, hi
L169734:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L16974c
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L16974c:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x25, lsl #3]
	mov	x1, x20
	bl	sub_169644
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbnz	x0, L1697ac
	mov	x0, x23
	bl	imp_objc_release
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	L169734
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L169728
L16979c:
	mov	x0, x21
	bl	imp_objc_release
L1697a4:
	mov	x23, #0
	b	L1697b4
L1697ac:
	mov	x0, x21
	bl	imp_objc_release
L1697b4:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2502656
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L1697f8
	mov	x0, x23
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	b	imp_objc_autoreleaseReturnValue
L1697f8:
	bl	imp___stack_chk_fail

// @function 169854   
sub_169854:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L169874
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L169874:
	adrp	x0, #2322432
	add	x0, x0, #3547
	bl	imp_objc_getClass
	adrp	x8, #2871296
	ldr	x1, [x8, #3592]  // sel containerWillDisplay
	adr	x2, #124
	nop
	adrp	x3, #2924544
	add	x3, x3, #1896
	bl	imp_MSHookMessageEx
	adrp	x0, #2314240
	add	x0, x0, #2549
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #2160]  // sel setValue:
	adr	x2, #1624
	nop
	adrp	x3, #2924544
	add	x3, x3, #1904
	bl	imp_MSHookMessageEx
	adrp	x8, #2871296
	ldr	x1, [x8, #624]  // sel setValue:animated:
	adr	x2, #1640
	nop
	adrp	x3, #2924544
	add	x3, x3, #1912
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2502656
	ldr	x0, [x0, #808]
	adrp	x1, #2584576
	add	x1, x1, #48
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_async

// @function 169904   
sub_169904:
	sub	sp, sp, #416
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	x19, x0
	adrp	x8, #2502656
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	adrp	x8, #2924544
	ldr	x8, [x8, #1896]
	blr	x8
	adrp	x24, #2879488
	ldr	x0, [x24, #2568]
	adrp	x8, #2854912
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2854912
	ldr	x22, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2637824  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w23, L169e5c
	adrp	x8, #2859008
	ldr	x1, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2678784  // str "viewModel"
	add	x2, x2, #3584
	mov	x0, x19
	str	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #2613248  // str "model"
	add	x2, x2, #2880
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	str	x0, [sp, #40]
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2637824  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x19, [sp, #40]
	cmp	x19, #0
	cset	w8, eq
	eor	w9, w22, #0x1
	orr	w8, w8, w9
	tbnz	w8, #0, L169e44
	mov	x20, #0
	adrp	x2, #2691072  // str "music"
	add	x2, x2, #1216
	mov	x0, x19
	ldr	x21, [sp, #48]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2691072  // str "video"
	add	x2, x2, #1248
	mov	x0, x19
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	adrp	x2, #2691072  // str "playURL"
	add	x2, x2, #1280
	stp	x25, x20, [sp, #8]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2658304  // str "URLList"
	add	x2, x2, #608
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2854912
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x24
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L169ba8
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	adrp	x8, #2854912
	adrp	x9, #2854912
	adrp	x10, #2859008
	adrp	x20, #2879488
	adrp	x26, #2658304  // str "http"
	add	x26, x26, #640
L169b08:
	mov	x25, #0
	ldr	x27, [x8, #2928]
	ldr	x28, [x9, #2936]
	ldr	x22, [x10, #520]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L169b20:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L169b38
	mov	x0, x24
	bl	imp_objc_enumerationMutation
L169b38:
	ldr	x8, [sp, #104]
	ldr	x21, [x8, x25, lsl #3]
	ldr	x0, [x20, #2632]
	mov	x1, x27
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x21
	mov	x1, x28
	bl	imp_objc_msgSend
	cbz	w0, L169b74
	mov	x0, x21
	mov	x1, x22
	mov	x2, x26
	bl	imp_objc_msgSend
	cbnz	w0, L169bb0
L169b74:
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	L169b20
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x24
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x8, #2854912
	adrp	x9, #2854912
	adrp	x10, #2859008
	cbnz	x0, L169b08
L169ba8:
	mov	x25, #0
	b	L169bbc
L169bb0:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x25, x0
L169bbc:
	mov	x0, x24
	bl	imp_objc_release
L169bc4:
	adrp	x2, #2691072  // str "duration"
	add	x2, x2, #1312
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	nop
	ldr	d1, #1010996
	fdiv	d8, d0, d1
	mov	x0, x21
	bl	imp_objc_release
L169c04:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x0, #2924544
	add	x0, x0, #1944
	mov	x1, x25
	bl	imp_objc_storeStrong
	adrp	x8, #2924544
	str	d8, [x8, #1960]
	adrp	x8, #2899968
	mov	x9, #-4616189618054758400
	str	x9, [x8, #3312]
	adrp	x8, #2924544
	str	xzr, [x8, #1968]
	ldr	x25, [sp, #8]
	cbz	x23, L169e20
	adrp	x20, #2924544
	ldr	x0, [x20, #1928]
	adrp	x8, #2854912
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	cbnz	x0, L169e1c
	adrp	x19, #2924544
	ldr	x0, [x19, #1936]
	adrp	x8, #2854912
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L169e20
	ldr	x8, [x20, #1928]
	cbnz	x8, L169cf0
	adrp	x8, #2879488
	ldr	x0, [x8, #2768]
	adrp	x8, #2854912
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x20, #1928]
	str	x0, [x20, #1928]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #1928]
	adrp	x8, #2854912
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #12
	bl	imp_objc_msgSend
	adrp	x8, #2879488
	ldr	x0, [x8, #3096]
	adrp	x8, #2859008
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #1936]
	str	x0, [x19, #1936]
	mov	x0, x8
	bl	imp_objc_release
L169cf0:
	ldr	x0, [x19, #1936]
	adrp	x8, #2854912
	ldr	x1, [x8, #3936]  // sel addObject:
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2879488
	ldr	x21, [x8, #2952]
	nop
	ldr	x0, [x8, #2792]
	adrp	x8, #2854912
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2859008
	ldr	x1, [x8, #760]  // sel requestWithURL:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2859008
	ldr	x1, [x8, #784]  // sel setValue:forHTTPHeaderField:
	adrp	x2, #2658304  // str "com.ss.iphone.ugc.Ame/TikTok"
	add	x2, x2, #1440
	adrp	x3, #2658304  // str "User-Agent"
	add	x3, x3, #1408
	mov	x0, x24
	bl	imp_objc_msgSend
	adrp	x8, #2879488
	ldr	x0, [x8, #2800]
	adrp	x8, #2854912
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2502656
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #1009816
	str	d0, [sp, #64]
	adr	x8, #976
	nop
	adrp	x9, #2584576
	add	x9, x9, #112
	stp	x8, x9, [sp, #72]
	mov	x0, x23
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #2871296
	ldr	x1, [x8, #3616]  // sel downloadTaskWithRequest:completionHandler:
	add	x3, sp, #56
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x24
L169e1c:
	bl	imp_objc_release
L169e20:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [sp, #32]
	bl	imp_objc_release
L169e38:
	ldr	x0, [sp, #16]
	bl	imp_objc_release
	ldr	x19, [sp, #40]
L169e44:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
L169e5c:
	ldur	x8, [x29, #-112]
	adrp	x9, #2502656
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L169e98
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	add	sp, sp, #416
	ret
L169e98:
	bl	imp___stack_chk_fail
	b	L169ed8
	cmp	w1, #1
	b.ne	L169ef0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	fmov	d8, xzr
	b	L169c04
	str	x20, [sp, #16]
	cmp	w1, #1
	b.ne	L169ef0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L169e38
	b	L169ed8
	b	L169ef0
L169ed8:
	cmp	w1, #1
	b.ne	L169ef0
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x25, #0
	b	L169bc4
L169ef0:
	cmp	w1, #1
	b.ne	L169f04
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L169e5c
L169f04:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 169f0c   
sub_169f0c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2924544
	ldr	x8, [x8, #1904]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_16acd4

// @function 169f38   
sub_169f38:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2924544
	ldr	x8, [x8, #1912]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_16acd4

// @function 169f64   
sub_169f64:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #2879488
	ldr	x0, [x23, #2568]
	adrp	x8, #2854912
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2854912
	ldr	x20, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2637824  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2924544
	strb	w22, [x8, #1920]
	cbz	w22, L16a010
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #2637824  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2580480
	add	x1, x1, #192
	mov	x0, x20
	bl	sub_1707f8
L16a010:
	adrp	x8, #2875392
	ldr	x0, [x8, #2616]
	adrp	x8, #2850816
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2564096
	nop
	ldr	x20, [x8, #160]
	adrp	x8, #2875392
	ldr	x0, [x8, #2984]
	adrp	x8, #2854912
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	adrp	x5, #2580480
	add	x5, x5, #80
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
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release

// @function 16a0a8   
sub_16a0a8:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x23, #2875392
	ldr	x0, [x23, #2568]
	adrp	x8, #2850816
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2850816
	ldr	x20, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2633728  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2920448
	ldrb	w9, [x8, #1920]
	cmp	w9, w21
	b.ne	L16a128
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret
L16a128:
	strb	w21, [x8, #1920]
	ldr	x0, [x23, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #2633728  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x1, #2580480
	add	x1, x1, #192
	mov	x0, x20
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	sub_1707f8

// @function 16a180   
sub_16a180:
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
	sub	sp, sp, #368
	mov	x21, x3
	mov	x20, x2
	mov	x22, x0
	adrp	x8, #2498560
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3600]  // sel expectedContentLength
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x25, #0
	cbz	x19, L16aaec
	cbnz	x21, L16aaec
	cmp	x0, #2048, lsl #12
	b.ge	L16aaec
	str	x20, [sp, #152]
	adrp	x8, #2875392
	ldr	x23, [x8, #2792]
	bl	imp_NSTemporaryDirectory
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2875392
	ldr	x25, [x8, #2632]
	ldr	x0, [x22, #32]
	adrp	x8, #2854912
	ldr	x1, [x8, #3648]  // sel hash
	bl	imp_objc_msgSend
	adrp	x8, #2854912
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x0, [sp]
	adrp	x2, #2686976  // str "cld-beat-%lu.m4a"
	add	x2, x2, #1344
	mov	x0, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #3856]  // sel stringByAppendingPathComponent:
	mov	x0, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2863104
	ldr	x1, [x8, #2184]  // sel fileURLWithPath:
	mov	x0, x23
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x25, #2875392
	ldr	x0, [x25, #2776]
	adrp	x8, #2850816
	ldr	x26, [x8, #3864]  // sel defaultManager
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2328]  // sel removeItemAtURL:error:
	str	x1, [sp, #136]
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	ldr	x0, [x25, #2776]
	str	x26, [sp, #144]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2360]  // sel moveItemAtURL:toURL:error:
	mov	x2, x19
	mov	x3, x23
	mov	x4, #0
	bl	imp_objc_msgSend
	mov	x26, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x25, #0
	cbz	w26, L16aae0
	str	x22, [sp, #96]
	adrp	x8, #2875392
	ldr	x0, [x8, #3984]
	adrp	x8, #2863104
	ldr	x1, [x8, #2896]  // sel URLAssetWithURL:options:
	mov	x2, x23
	mov	x3, #0
	str	x23, [sp, #112]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x8, #2498560
	ldr	x8, [x8, #72]
	ldr	x2, [x8]
	adrp	x8, #2863104
	ldr	x1, [x8, #2904]  // sel tracksWithMediaType:
	str	x0, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x24
	bl	imp_objc_release
	cbz	x27, L16a79c
	str	x27, [sp, #80]
	adrp	x8, #2879488
	ldr	x0, [x8, #280]
	str	xzr, [sp, #232]
	adrp	x8, #2867200
	ldr	x1, [x8, #3624]  // sel assetReaderWithAsset:error:
	add	x3, sp, #232
	ldr	x2, [sp, #128]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #232]
	bl	imp_objc_retain
	str	x0, [sp, #64]
	str	x22, [sp, #104]
	cbz	x22, L16a7b8
	adrp	x8, #2498560
	ldr	x8, [x8, #24]
	ldr	x8, [x8]
	str	x8, [sp, #240]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	adrp	x8, #2863104
	ldr	x1, [x8, #448]  // sel numberWithUnsignedInt:
	mov	w2, #25453
	movk	w2, #27760, lsl #16
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2498560
	ldr	x8, [x8, #96]
	stur	x0, [x29, #-216]
	ldr	x8, [x8]
	str	x8, [sp, #248]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	adrp	x8, #2850816
	ldr	x24, [x8, #2736]  // sel numberWithInt:
	mov	x1, x24
	mov	w2, #8000
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	str	x0, [sp, #120]
	stur	x0, [x29, #-208]
	adrp	x8, #2498560
	ldr	x8, [x8, #88]
	ldr	x8, [x8]
	str	x8, [sp, #256]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x27, x0
	stur	x0, [x29, #-200]
	adrp	x8, #2498560
	ldr	x8, [x8, #40]
	ldr	x8, [x8]
	str	x8, [sp, #264]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	mov	x1, x24
	mov	w2, #16
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x28, x0
	adrp	x8, #2498560
	ldr	x8, [x8, #56]
	stur	x0, [x29, #-192]
	ldr	x8, [x8]
	str	x8, [sp, #272]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	adrp	x8, #2850816
	ldr	x26, [x8, #2728]  // sel numberWithBool:
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x25, x0
	stur	x0, [x29, #-184]
	adrp	x8, #2498560
	ldr	x8, [x8, #48]
	ldr	x8, [x8]
	str	x8, [sp, #280]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x24, x0
	stur	x0, [x29, #-176]
	adrp	x8, #2498560
	ldr	x8, [x8, #64]
	ldr	x8, [x8]
	str	x8, [sp, #288]
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	mov	x1, x26
	mov	w2, #0
	bl	imp_objc_msgSend
	bl	imp_objc_retain
	mov	x26, x0
	stur	x0, [x29, #-168]
	adrp	x8, #2875392
	ldr	x0, [x8, #2584]
	adrp	x8, #2850816
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #216
	add	x3, sp, #240
	mov	w4, #7
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2879488
	ldr	x0, [x8, #288]
	adrp	x8, #2867200
	ldr	x1, [x8, #3632]  // sel assetReaderTrackOutputWithTrack:outputSettings:
	ldr	x2, [sp, #80]
	str	x22, [sp, #16]
	mov	x3, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3640]  // sel canAddOutput:
	ldr	x0, [sp, #104]
	str	x2, [sp, #120]
	bl	imp_objc_msgSend
	cbz	w0, L16a7b0
	adrp	x8, #2867200
	ldr	x1, [x8, #3648]  // sel addOutput:
	ldr	x0, [sp, #104]
	ldr	x2, [sp, #120]
	bl	imp_objc_msgSend
	adrp	x8, #2867200
	ldr	x1, [x8, #3656]  // sel startReading
	ldr	x0, [sp, #104]
	bl	imp_objc_msgSend
	cbz	w0, L16a7b0
	adrp	x8, #2875392
	ldr	x0, [x8, #3944]
	adrp	x8, #2863104
	ldr	x1, [x8, #2400]  // sel data
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	w26, #0
	adrp	x8, #2867200
	ldr	x8, [x8, #3664]  // sel copyNextSampleBuffer
	str	x8, [sp, #88]
	adrp	x8, #2850816
	ldr	x20, [x8, #2944]  // sel length
	fmov	d8, xzr
	mov	x22, #4539628424389459968
	adrp	x8, #1384448
	ldr	d9, [x8, #1728]
L16a694:
	ldr	x0, [sp, #120]
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x28, x0
	cbz	x0, L16a77c
	mov	x0, x28
	bl	imp_CMSampleBufferGetDataBuffer
	stp	xzr, xzr, [sp, #216]
	cbz	x0, L16a758
	add	x3, sp, #224
	add	x4, sp, #216
	mov	x1, #0
	mov	x2, #0
	bl	imp_CMBlockBufferGetDataPointer
	cbnz	w0, L16a758
	ldr	x8, [sp, #224]
	cmp	x8, #2
	b.lo	L16a758
	mov	x25, #0
	ldr	x23, [sp, #216]
	adrp	x9, #2863104
	ldr	x24, [x9, #2408]  // sel appendBytes:length:
L16a6ec:
	ldrsh	w9, [x23, x25, lsl #1]
	scvtf	d0, w9
	fmov	d1, x22
	fmul	d0, d0, d1
	fmul	d0, d0, d0
	fadd	d8, d8, d0
	add	w26, w26, #1
	cmp	w26, #256
	b.ne	L16a74c
	mov	x8, #4571153621781053440
	fmov	d0, x8
	fmul	d0, d8, d0
	fadd	d0, d0, d9
	bl	imp_log10
	fcvt	s0, d0
	str	s0, [sp, #212]
	add	x2, sp, #212
	mov	x0, x27
	mov	x1, x24
	mov	w3, #4
	bl	imp_objc_msgSend
	mov	w26, #0
	fmov	d8, xzr
	ldr	x8, [sp, #224]
L16a74c:
	add	x25, x25, #1
	cmp	x25, x8, lsr #1
	b.lo	L16a6ec
L16a758:
	mov	x0, x28
	ldr	x23, [sp, #112]
	bl	imp_CFRelease
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	w8, #30004
	cmp	x0, x8
	b.lo	L16a694
L16a77c:
	mov	x0, x27
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x24, x0
	cmp	x0, #64
	b.hs	L16a7d0
	mov	x25, #0
	b	L16aa64
L16a79c:
	mov	x25, #0
	ldr	x22, [sp, #96]
	adrp	x24, #2875392
	ldr	x26, [sp, #144]
	b	L16aaa0
L16a7b0:
	mov	x25, #0
	b	L16aa6c
L16a7b8:
	mov	x25, #0
	adrp	x24, #2875392
	ldr	x26, [sp, #144]
	ldr	x27, [sp, #80]
	ldr	x22, [sp, #64]
	b	L16aa8c
L16a7d0:
	mov	x0, x27
	bl	imp_objc_retainAutorelease
	adrp	x8, #2863104
	ldr	x1, [x8, #2448]  // sel bytes
	bl	imp_objc_msgSend
	str	x0, [sp, #24]
	adrp	x22, #2875392
	ldr	x0, [x22, #2784]
	adrp	x8, #2850816
	ldr	x25, [x8, #3920]  // sel array
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]
	ldr	x0, [x22, #2784]
	mov	x1, x25
	bl	imp_objc_msgSend
	lsr	x26, x24, #2
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]
	adrp	x8, #2850816
	ldr	x8, [x8, #2744]  // sel numberWithDouble:
	str	x8, [sp, #88]
	adrp	x8, #2850816
	ldr	x8, [x8, #3936]  // sel addObject:
	str	x8, [sp, #72]
	cmp	x26, #2
	mov	w8, #2
	csel	x12, x26, x8, hi
	fmov	d0, #-1.00000000
	mov	x28, #-23
	mov	w25, #1
	fmov	s10, wzr
	mov	x13, #4643211215818981376
	adrp	x8, #1388544
	ldr	d12, [x8, #1392]
	nop
	ldr	d1, #1007460
	str	d1, [sp, #48]
	nop
	ldr	d14, #1008592
	nop
	ldr	d1, #1008416
	str	d1, [sp, #56]
	ldr	x11, [sp, #24]
	mov	x22, x11
L16a890:
	mov	x9, #0
	mov	w8, #0
	add	x10, x11, x25, lsl #2
	ldp	s2, s1, [x10, #-4]
	fsub	s1, s1, s2
	fmov	d3, xzr
	fmov	d2, xzr
L16a8ac:
	add	x10, x28, x9
	cmp	x10, #1
	ccmp	x10, x26, #0, ge
	b.ge	L16a8e0
	add	x10, x22, x9, lsl #2
	ldp	s5, s4, [x10, #-96]
	fsub	s4, s4, s5
	fmaxnm	s4, s4, s10
	fcvt	d4, s4
	fadd	d3, d3, d4
	fmul	d4, d4, d4
	fadd	d2, d2, d4
	add	w8, w8, #1
L16a8e0:
	add	x9, x9, #1
	cmp	x9, #49
	b.ne	L16a8ac
	cmp	w8, #1
	ucvtf	d4, x25
	csinc	w8, w8, wzr, gt
	fmov	d5, x13
	fmul	d4, d4, d5
	fdiv	d8, d4, d12
	fsub	d4, d8, d0
	fcmp	d4, d14
	b.lt	L16aa04
	fmaxnm	s1, s1, s10
	fcvt	d11, s1
	ldr	d1, [sp, #56]
	fcmp	d11, d1
	b.le	L16aa04
	scvtf	d1, w8
	fdiv	d13, d3, d1
	fdiv	d1, d2, d1
	fmul	d2, d13, d13
	fsub	d1, d1, d2
	fmov	d2, xzr
	fmaxnm	d1, d1, d2
	fsqrt	d15, d1
	ldr	d1, [sp, #48]
	fmul	d1, d15, d1
	fadd	d1, d13, d1
	fcmp	d1, d11
	b.pl	L16aa04
	mov	x20, x21
	mov	x21, x27
	mov	x27, x12
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #88]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2875392
	ldr	x0, [x8, #2576]
	fmov	d0, #3.00000000
	fmul	d0, d15, d0
	fadd	d0, d13, d0
	fadd	d0, d0, d9
	fdiv	d0, d11, d0
	fmov	d1, #1.00000000
	fmin	d0, d0, d1
	ldr	x1, [sp, #88]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [sp, #32]
	ldr	x1, [sp, #72]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldr	x11, [sp, #24]
	mov	x12, x27
	mov	x27, x21
	mov	x21, x20
	mov	x13, #4643211215818981376
L16aa04:
	add	x25, x25, #1
	add	x22, x22, #4
	add	x28, x28, #1
	cmp	x25, x12
	b.ne	L16a890
	adrp	x8, #2879488
	ldr	x0, [x8, #296]
	adrp	x8, #2850816
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	mov	x25, x0
	adrp	x8, #2867200
	ldr	x1, [x8, #3672]  // sel setTimes:
	ldr	x2, [sp, #40]
	bl	imp_objc_msgSend
	adrp	x8, #2867200
	ldr	x1, [x8, #3680]  // sel setPower:
	mov	x0, x25
	ldr	x2, [sp, #32]
	bl	imp_objc_msgSend
	ldr	x0, [sp, #32]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
L16aa64:
	mov	x0, x27
	bl	imp_objc_release
L16aa6c:
	adrp	x24, #2875392
	ldr	x26, [sp, #144]
	ldr	x27, [sp, #80]
	ldr	x22, [sp, #64]
	ldr	x0, [sp, #120]
	bl	imp_objc_release
	ldr	x0, [sp, #16]
	bl	imp_objc_release
L16aa8c:
	ldr	x0, [sp, #104]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x22, [sp, #96]
L16aaa0:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
L16aab0:
	ldr	x0, [x24, #2776]
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #136]
	mov	x2, x23
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L16aae0:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x20, [sp, #152]
L16aaec:
	adrp	x8, #2498560
	ldr	x8, [x8, #768]
	str	x8, [sp, #160]
	nop
	ldr	d0, #1006404
	adr	x8, #256
	nop
	str	d0, [sp, #168]
	adrp	x9, #2498560
	add	x9, x9, #2944
	stp	x8, x9, [sp, #176]
	ldr	x0, [x22, #32]
	bl	imp_objc_retain
	stp	x0, x25, [sp, #192]
	mov	x0, x25
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x0, #2498560
	ldr	x0, [x0, #808]
	add	x1, sp, #160
	bl	imp_dispatch_async
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2498560
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16abb8
	add	sp, sp, #368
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
L16abb8:
	bl	imp___stack_chk_fail
	b	L16abc8
	b	L16abcc
	b	L16abc8
L16abc8:
	mov	x20, x21
L16abcc:
	cmp	w1, #1
	b.ne	L16abf8
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x25, #0
	ldr	x22, [sp, #96]
	ldr	x23, [sp, #112]
	adrp	x24, #2875392
	ldr	x26, [sp, #144]
	mov	x21, x20
	b	L16aab0
L16abf8:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 16ac00   
sub_16ac00:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	adrp	x8, #2920448
	ldr	x0, [x8, #1936]
	ldr	x2, [x19, #32]
	adrp	x8, #2854912
	ldr	x1, [x8, #3776]  // sel removeObject:
	bl	imp_objc_msgSend
	ldr	x2, [x19, #40]
	cbz	x2, L16acc4
	adrp	x8, #2920448
	ldr	x0, [x8, #1928]
	ldr	x3, [x19, #32]
	adrp	x8, #2850816
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	bl	imp_objc_msgSend
	adrp	x8, #2920448
	ldr	w9, [x8, #1976]
	add	w10, w9, #1
	str	w10, [x8, #1976]
	cmp	w9, #3
	b.gt	L16acc4
	adrp	x8, #2875392
	ldr	x20, [x8, #2560]
	ldr	x0, [x19, #40]
	adrp	x8, #2867200
	ldr	x1, [x8, #3608]  // sel times
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	adrp	x8, #2850816
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp]
	adrp	x2, #2686976  // str "beat: %lu beats found"
	add	x2, x2, #1376
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	b	imp_objc_release
L16acc4:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	add	sp, sp, #48
	ret

// @function 16acd4   
sub_16acd4:
	sub	sp, sp, #176
	stp	d11, d10, [sp, #48]
	stp	d9, d8, [sp, #64]
	stp	x28, x27, [sp, #80]
	stp	x26, x25, [sp, #96]
	stp	x24, x23, [sp, #112]
	stp	x22, x21, [sp, #128]
	stp	x20, x19, [sp, #144]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2875392
	ldr	x0, [x24, #2568]
	adrp	x8, #2850816
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2850816
	ldr	x21, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2633728  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	imp_objc_release
	adrp	x25, #2920448
	ldr	d0, [x25, #1960]
	fcmp	d0, #0.0
	ccmp	w23, #0, #4, hi
	b.eq	L16b19c
	adrp	x8, #2854912
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	imp_objc_release
	cbz	x22, L16b19c
	bl	imp_CACurrentMediaTime
	adrp	x8, #2920448
	ldr	d1, [x8, #1984]
	fsub	d0, d0, d1
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.mi	L16b19c
	adrp	x8, #2867200
	ldr	x1, [x8, #680]  // sel maximumValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2867200
	ldr	x22, [x8, #688]  // sel minimumValue
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	fsub	s10, s8, s0
	fcmp	s10, #0.0
	b.ls	L16b19c
	adrp	x8, #2859008
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	ldr	d11, [x25, #1960]
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2633728  // str "vibe.beat"
	add	x2, x2, #352
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L16b19c
	adrp	x8, #2920448
	ldr	x2, [x8, #1944]
	cbz	x2, L16b19c
	adrp	x8, #2920448
	ldr	x0, [x8, #1928]
	adrp	x8, #2850816
	ldr	x1, [x8, #2800]  // sel objectForKey:
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2867200
	ldr	x21, [x8, #3608]  // sel times
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2850816
	ldr	x22, [x8, #3520]  // sel count
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	imp_objc_release
	cbz	x24, L16b194
	fsub	s0, s8, s9
	fdiv	s0, s0, s10
	fcvt	d0, s0
	fmul	d9, d11, d0
	adrp	x8, #2895872
	ldr	d0, [x8, #3312]
	fcmp	d0, #0.0
	b.mi	L16b0b8
	fcmp	d0, d9
	b.gt	L16b0b8
	fsub	d0, d9, d0
	nop
	ldr	d1, #1005452
	fcmp	d0, d1
	b.gt	L16b0b8
	adrp	x26, #2920448
	ldr	x23, [x26, #1968]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x23, x0
	b.hs	L16b0b0
	adrp	x8, #2850816
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2854912
	ldr	x24, [x8, #648]  // sel doubleValue
	nop
	ldr	x9, [x8, #944]
	nop
	ldr	x8, [x8, #1024]
	stp	x8, x9, [sp, #32]
	adrp	x8, #2854912
	ldr	x9, [x8, #2376]  // sel initWithStyle:
	adrp	x8, #2867200
	ldr	x8, [x8, #3688]  // sel power
	str	x8, [sp, #24]
	adrp	x8, #2867200
	ldr	x8, [x8, #3696]  // sel impactOccurredWithIntensity:
	stp	x9, x8, [sp, #8]
	nop
	ldr	d10, #1005328
L16af54:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	ldr	x2, [x26, #1968]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
	fcmp	d8, d9
	b.hi	L16b18c
	adrp	x8, #2875392
	ldr	x0, [x8, #2992]
	ldr	x1, [sp, #40]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #32]
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x25
	bl	imp_objc_release
	cbnz	x27, L16b07c
	adrp	x8, #2920448
	ldr	x28, [x8, #1952]
	cbnz	x28, L16b020
	adrp	x8, #2875392
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	ldr	x1, [sp, #8]
	mov	w2, #1
	bl	imp_objc_msgSend
	adrp	x25, #2916352
	ldr	x8, [x25, #1952]
	str	x0, [x25, #1952]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x28, [x25, #1952]
L16b020:
	mov	x0, x20
	ldr	x1, [sp, #24]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x2, [x26, #1968]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	fmaxnm	d0, d8, d10
	mov	x0, x28
	ldr	x1, [sp, #16]
	bl	imp_objc_msgSend
L16b07c:
	ldr	x8, [x26, #1968]
	add	x25, x8, #1
	str	x25, [x26, #1968]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x25, x0
	b.lo	L16af54
L16b0b0:
	mov	x0, x28
	b	L16b188
L16b0b8:
	adrp	x28, #2916352
	str	xzr, [x28, #1968]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	x0, L16b184
	adrp	x8, #2846720
	ldr	x23, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2850816
	ldr	x25, [x8, #648]  // sel doubleValue
L16b0f4:
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x2, [x28, #1968]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	fcmp	d8, d9
	b.pl	L16b18c
	ldr	x8, [x28, #1968]
	add	x26, x8, #1
	str	x26, [x28, #1968]
	mov	x0, x20
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.lo	L16b0f4
L16b184:
	mov	x0, x24
L16b188:
	bl	imp_objc_release
L16b18c:
	adrp	x8, #2891776
	str	d9, [x8, #3312]
L16b194:
	mov	x0, x20
	bl	imp_objc_release
L16b19c:
	mov	x0, x19
	ldp	x29, x30, [sp, #160]
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	d9, d8, [sp, #64]
	ldp	d11, d10, [sp, #48]
	add	sp, sp, #176
	b	imp_objc_release

// @function 16b1c8   
sub_16b1c8:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	v8.16b, v0.16b
	bl	imp_CACurrentMediaTime
	adrp	x8, #2916352
	str	d0, [x8, #1984]
	adrp	x8, #2871296
	ldr	x0, [x8, #2992]
	adrp	x8, #2850816
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #1024]  // sel applicationState
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	cbz	x20, L16b234
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret
L16b234:
	adrp	x20, #2916352
	ldr	x0, [x20, #1952]
	cbz	x0, L16b24c
	adrp	x8, #2863104
	ldr	x19, [x8, #3704]  // sel prepare
	b	L16b290
L16b24c:
	adrp	x8, #2871296
	ldr	x0, [x8, #3152]
	bl	imp_objc_alloc
	adrp	x8, #2850816
	ldr	x1, [x8, #2376]  // sel initWithStyle:
	mov	w2, #1
	bl	imp_objc_msgSend
	ldr	x8, [x20, #1952]
	str	x0, [x20, #1952]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x20, #1952]
	adrp	x8, #2863104
	ldr	x19, [x8, #3704]  // sel prepare
	mov	x1, x19
	bl	imp_objc_msgSend
	ldr	x0, [x20, #1952]
L16b290:
	adrp	x8, #2863104
	ldr	x1, [x8, #3696]  // sel impactOccurredWithIntensity:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	ldr	x0, [x20, #1952]
	mov	x1, x19
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_objc_msgSend

// @function 16b2b8   
sub_16b2b8:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2494464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	adrp	x9, #2682880  // str "rubup"
	add	x9, x9, #1408
	stur	x8, [x29, #-8]
	adrp	x8, #2682880  // str "musordrop"
	add	x8, x8, #1440
	adrp	x10, #2682880  // str "natriavpn"
	add	x10, x10, #1472
	stp	x9, x8, [sp]
	str	x10, [sp, #16]
	adrp	x8, #2871296
	ldr	x0, [x8, #2592]
	adrp	x8, #2846720
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	mov	x2, sp
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	ldur	x8, [x29, #-8]
	adrp	x9, #2494464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16b33c
	ldp	x29, x30, [sp, #32]
	add	sp, sp, #48
	b	imp_objc_autoreleaseReturnValue
L16b33c:
	bl	imp___stack_chk_fail

// @function 16b340   
sub_16b340:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x19, x0
	adrp	x8, #2494464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	adrp	x8, #2682880  // str "rubup"
	add	x8, x8, #1408
	adrp	x9, #2682880  // str "Rubup"
	add	x9, x9, #1504
	adrp	x10, #2682880  // str "musordrop"
	add	x10, x10, #1440
	stp	x8, x10, [sp, #8]
	adrp	x8, #2682880  // str "Musor Drop"
	add	x8, x8, #1536
	stp	x9, x8, [sp, #32]
	adrp	x8, #2682880  // str "natriavpn"
	add	x8, x8, #1472
	adrp	x9, #2682880  // str "Natria VPN"
	add	x9, x9, #1568
	str	x8, [sp, #24]
	str	x9, [sp, #48]
	adrp	x8, #2871296
	ldr	x20, [x8, #2584]
	adrp	x8, #2846720
	ldr	x21, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #32
	add	x3, sp, #8
	mov	x0, x20
	mov	x1, x21
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #456]  // sel objectForKeyedSubscript:
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cmp	x0, #0
	csel	x0, x19, x0, eq
	bl	imp_objc_retainAutoreleaseReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldur	x8, [x29, #-40]
	adrp	x9, #2494464
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16b458
	mov	x0, x19
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
L16b458:
	bl	imp___stack_chk_fail

// @function 16b56c   
sub_16b56c:
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	v8.16b, v0.16b
	adrp	x0, #2916352
	add	x0, x0, #2080
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2863104
	ldr	x20, [x8, #3736]  // sel seekToTime:completion:
	adrp	x8, #2846720
	ldr	x21, [x8, #2832]  // sel respondsToSelector:
	mov	x1, x21
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L16b654
	adrp	x8, #2846720
	ldr	x1, [x8, #3176]  // sel view
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #1280]  // sel window
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	cbz	x23, L16b654
	mov	x0, x19
	bl	imp_object_getClass
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	str	xzr, [sp, #8]
	cbz	x0, L16b6c8
	add	x2, sp, #8
	mov	w1, #2
	mov	w3, #8
	bl	imp_method_getArgumentType
	ldrb	w8, [sp, #8]
	cmp	w8, #100
	b.eq	L16b6f0
	cmp	w8, #102
	b.ne	L16b6c8
	fcvt	s0, d8
	mov	x0, x19
	mov	x1, x20
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L16b704
L16b654:
	bl	sub_1843b8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x0, #2682880  // str "setCurrentPlaybackTime:complete:"
	add	x0, x0, #1632
	bl	imp_NSSelectorFromString
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	cbz	w0, L16b6a0
	mov	x0, x20
	mov	x1, x22
	mov	v0.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
	b	L16b6bc
L16b6a0:
	adrp	x8, #2871296
	ldr	x0, [x8, #2560]
	adrp	x8, #2846720
	ldr	x1, [x8, #2712]  // sel log:
	adrp	x2, #2682880  // str "sponsor: no feed controller to seek"
	add	x2, x2, #1664
	bl	imp_objc_msgSend
L16b6bc:
	mov	x0, x20
	bl	imp_objc_release
	b	L16b704
L16b6c8:
	adrp	x8, #2871296
	ldr	x0, [x8, #2560]
	adrp	x8, #2846720
	ldr	x1, [x8, #2712]  // sel log:
	add	x8, sp, #8
	str	x8, [sp]
	adrp	x2, #2682880  // str "sponsor: seekToTime takes '%s' \u2014 skipped"
	add	x2, x2, #1696
	bl	imp_objc_msgSend
	b	L16b704
L16b6f0:
	mov	x0, x19
	mov	x1, x20
	mov	v0.16b, v8.16b
	mov	x2, #0
	bl	imp_objc_msgSend
L16b704:
	mov	x0, x19
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #96
	ret
	cmp	w1, #1
	b.ne	L16b750
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L16b704
	cmp	w1, #1
	b.ne	L16b750
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L16b6bc
L16b750:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 16b7e0   
sub_16b7e0:
	ldr	x0, [x0, #32]
	adrp	x8, #2850816
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	b	imp_objc_msgSend

// @function 16b7f4   
sub_16b7f4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2850816
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	adrp	x8, #2916352
	ldr	x0, [x8, #2000]
	ldr	x9, [x19, #32]
	cmp	x0, x9
	b.eq	L16b834
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L16b834:
	str	xzr, [x8, #2000]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 16b864   
sub_16b864:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	bl	sub_3df60
	tbz	w0, #0, L16b884
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L16b884:
	adrp	x0, #2322432
	add	x0, x0, #1048
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #2112]  // sel viewDidAppear:
	adr	x2, #196
	nop
	adrp	x3, #2916352
	add	x3, x3, #2008
	bl	imp_MSHookMessageEx
	adrp	x8, #2863104
	ldr	x1, [x8, #3728]  // sel viewWillLayoutSubviews
	adr	x2, #220
	nop
	adrp	x3, #2916352
	add	x3, x3, #2016
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2314240
	add	x0, x0, #3547
	bl	imp_objc_getClass
	adrp	x8, #2863104
	ldr	x1, [x8, #3592]  // sel containerWillDisplay
	adr	x2, #264
	nop
	adrp	x3, #2916352
	add	x3, x3, #2024
	bl	imp_MSHookMessageEx
	adrp	x0, #2306048
	add	x0, x0, #2549
	bl	imp_objc_getClass
	mov	x19, x0
	adrp	x8, #2854912
	ldr	x1, [x8, #2160]  // sel setValue:
	adr	x2, #2304
	nop
	adrp	x3, #2916352
	add	x3, x3, #2032
	bl	imp_MSHookMessageEx
	adrp	x8, #2863104
	ldr	x1, [x8, #624]  // sel setValue:animated:
	adr	x2, #2320
	nop
	adrp	x3, #2916352
	add	x3, x3, #2040
	mov	x0, x19
	bl	imp_MSHookMessageEx
	adrp	x0, #2494464
	ldr	x0, [x0, #808]
	adrp	x1, #2576384
	add	x1, x1, #224
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_dispatch_async

// @function 16b960   
sub_16b960:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x8, [x8, #2008]
	blr	x8
	adrp	x0, #2916352
	add	x0, x0, #2080
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeWeak

// @function 16b994   
sub_16b994:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2916352
	ldr	x8, [x8, #2016]
	blr	x8
	adrp	x0, #2916352
	add	x0, x0, #2080
	bl	imp_objc_loadWeakRetained
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L16b9d4
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
L16b9d4:
	adrp	x0, #2916352
	add	x0, x0, #2080
	mov	x1, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_storeWeak

// @function 16b9ec   
sub_16b9ec:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]
	stp	x26, x25, [sp, #320]
	stp	x24, x23, [sp, #336]
	stp	x22, x21, [sp, #352]
	stp	x20, x19, [sp, #368]
	stp	x29, x30, [sp, #384]
	add	x29, sp, #384
	mov	x19, x0
	adrp	x8, #2494464
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2916352
	ldr	x8, [x8, #2024]
	blr	x8
	adrp	x24, #2871296
	ldr	x0, [x24, #2568]
	adrp	x8, #2846720
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2846720
	ldr	x23, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2617344  // str "sponsor.skip"
	add	x2, x2, #1856
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L16c138
	adrp	x8, #2850816
	ldr	x22, [x8, #1664]  // sel valueForKey:
	adrp	x2, #2670592  // str "viewModel"
	add	x2, x2, #3584
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x2, #2605056  // str "model"
	add	x2, x2, #2880
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	bl	imp_objc_retain
	mov	x20, x0
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2617344  // str "sponsor.skip"
	add	x2, x2, #1856
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	cmp	x20, #0
	cset	w8, eq
	eor	w9, w23, #0x1
	orr	w8, w8, w9
	tbnz	w8, #0, L16c120
	adrp	x2, #2682880  // str "awemeId"
	add	x2, x2, #1728
	mov	x0, x20
	mov	x1, x22
	str	x26, [sp, #48]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2871296
	ldr	x0, [x8, #2632]
	adrp	x8, #2846720
	ldr	x1, [x8, #2928]  // sel class
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	bl	imp_objc_msgSend
	tbz	w0, #0, L16bb64
	mov	x0, x23
	bl	imp_objc_retain
	b	L16bb7c
L16bb64:
	adrp	x8, #2850816
	ldr	x1, [x8, #1904]  // sel description
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
L16bb7c:
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
L16bb88:
	adrp	x8, #2846720
	ldr	x1, [x8, #2944]  // sel length
	mov	x0, x21
	bl	imp_objc_msgSend
	cbz	x0, L16c118
	adrp	x8, #2916352
	ldr	x0, [x8, #2056]
	adrp	x8, #2846720
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	mov	x2, x21
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16bbc0
	bl	sub_17075c
	bl	sub_172cec
L16bbc0:
	adrp	x0, #2916352
	add	x0, x0, #2056
	mov	x1, x21
	bl	imp_objc_storeStrong
	adrp	x8, #2916352
	ldr	x0, [x8, #2064]
	str	xzr, [x8, #2064]
	bl	imp_objc_release
	adrp	x8, #2871296
	ldr	x0, [x8, #3096]
	adrp	x8, #2850816
	ldr	x1, [x8, #1528]  // sel set
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2916352
	ldr	x8, [x9, #1992]
	str	x0, [x9, #1992]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x2, #2682880  // str "video"
	add	x2, x2, #1248
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x2, #2682880  // str "duration"
	add	x2, x2, #1312
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #648]  // sel doubleValue
	bl	imp_objc_msgSend
	nop
	ldr	d1, #1002700
	fdiv	d0, d0, d1
	adrp	x8, #2916352
	str	d0, [x8, #2088]
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
L16bc7c:
	adrp	x19, #2916352
	ldr	x0, [x19, #2072]
	cbnz	x0, L16bcc4
	adrp	x8, #2871296
	ldr	x0, [x8, #2768]
	adrp	x8, #2846720
	ldr	x1, [x8, #3184]  // sel new
	bl	imp_objc_msgSend
	ldr	x8, [x19, #2072]
	str	x0, [x19, #2072]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #2072]
	adrp	x8, #2846720
	ldr	x1, [x8, #3832]  // sel setCountLimit:
	mov	w2, #40
	bl	imp_objc_msgSend
	ldr	x0, [x19, #2072]
L16bcc4:
	adrp	x8, #2846720
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x24, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, L16bcfc
	adrp	x0, #2916352
	add	x0, x0, #2064
	mov	x1, x24
	bl	imp_objc_storeStrong
	b	L16c110
L16bcfc:
	adrp	x2, #2682880  // str "video"
	add	x2, x2, #1248
	mov	x0, x20
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x2, #2682880  // str "cla"
	add	x2, x2, #1760
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x2, #2682880  // str "captionList"
	add	x2, x2, #1792
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
L16bd64:
	adrp	x8, #2871296
	ldr	x0, [x8, #2592]
	adrp	x8, #2846720
	ldr	x25, [x8, #2928]  // sel class
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2846720
	ldr	x24, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L16c108
	adrp	x8, #2846720
	ldr	x1, [x8, #3520]  // sel count
	mov	x0, x23
	bl	imp_objc_msgSend
	cbz	x0, L16c108
	movi	v0.16b, #0
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x23
	bl	imp_objc_retain
	mov	x27, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #96
	add	x3, sp, #160
	str	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	stp	x21, x25, [sp, #24]
	str	x24, [sp, #40]
	cbz	x0, L16beb4
	ldr	x8, [sp, #112]
	ldr	x21, [x8]
	adrp	x8, #2850816
	stp	x23, x19, [sp, #8]
L16bdfc:
	mov	x19, #0
	ldr	x24, [x8, #856]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
L16be0c:
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	L16be24
	mov	x0, x27
	bl	imp_objc_enumerationMutation
L16be24:
	ldr	x8, [sp, #104]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	mov	x1, x22
	adrp	x2, #2682880  // str "isOriginalCaption"
	add	x2, x2, #1824
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	tbnz	w23, #0, L16bec4
L16be64:
	add	x19, x19, #1
	cmp	x28, x19
	ldr	x26, [sp, #48]
	b.ne	L16be0c
	b	L16be8c
	cmp	w1, #1
	b.ne	L16c1f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L16be64
L16be8c:
	add	x2, sp, #96
	add	x3, sp, #160
	mov	x0, x27
	ldr	x1, [sp]
	mov	w4, #16
	bl	imp_objc_msgSend
	ldp	x23, x19, [sp, #8]
	ldp	x25, x24, [sp, #32]
	adrp	x8, #2850816
	cbnz	x0, L16bdfc
L16beb4:
	mov	x0, x27
	bl	imp_objc_release
	ldr	x21, [sp, #24]
	b	L16beec
L16bec4:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x28, x0
	mov	x0, x27
	bl	imp_objc_release
	ldp	x24, x26, [sp, #40]
	ldp	x19, x21, [sp, #16]
	ldr	x23, [sp, #8]
	ldr	x25, [sp, #32]
	cbnz	x28, L16bf08
L16beec:
	adrp	x8, #2846720
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
L16bf08:
	mov	x27, #0
	adrp	x2, #2682880  // str "url"
	add	x2, x2, #1856
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	adrp	x8, #2871296
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L16bf6c
	adrp	x8, #2850816
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2650112  // str "http"
	add	x2, x2, #640
	mov	x0, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16bfec
L16bf6c:
	adrp	x2, #2654208  // str "urlList"
	add	x2, x2, #2144
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2871296
	ldr	x0, [x8, #2592]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L16bfd0
	adrp	x8, #2846720
	ldr	x1, [x8, #3560]  // sel firstObject
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	L16bfd4
L16bfd0:
	mov	x24, #0
L16bfd4:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x27, x24
L16bfe8:
	ldr	x24, [sp, #40]
L16bfec:
	adrp	x8, #2871296
	ldr	x0, [x8, #2632]
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	imp_objc_msgSend
	cbz	w0, L16c0f8
	adrp	x8, #2846720
	ldr	x1, [x8, #520]  // sel hasPrefix:
	adrp	x2, #2646016  // str "http"
	add	x2, x2, #640
	mov	x0, x27
	bl	imp_objc_msgSend
	tbz	w0, #0, L16c0f8
	adrp	x8, #2867200
	ldr	x0, [x8, #2800]
	adrp	x8, #2842624
	ldr	x1, [x8, #3952]  // sel sharedSession
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2867200
	ldr	x0, [x8, #2792]
	adrp	x8, #2842624
	ldr	x1, [x8, #3944]  // sel URLWithString:
	mov	x2, x27
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2490368
	ldr	x8, [x8, #768]
	str	x8, [sp, #56]
	nop
	ldr	d0, #1000896
	str	d0, [sp, #64]
	adr	x8, #2064
	nop
	adrp	x9, #2490368
	add	x9, x9, #3280
	stp	x8, x9, [sp, #72]
	mov	x0, x21
	bl	imp_objc_retain
	str	x0, [sp, #88]
	adrp	x8, #2842624
	ldr	x1, [x8, #3976]  // sel dataTaskWithURL:completionHandler:
	add	x3, sp, #56
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #3984]  // sel resume
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #88]
	bl	imp_objc_release
L16c0f8:
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x28
	bl	imp_objc_release
L16c108:
	mov	x0, x23
	bl	imp_objc_release
L16c110:
	mov	x0, x19
	bl	imp_objc_release
L16c118:
	mov	x0, x21
	bl	imp_objc_release
L16c120:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
L16c138:
	ldur	x8, [x29, #-96]
	adrp	x9, #2490368
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16c170
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	add	sp, sp, #400
	ret
L16c170:
	bl	imp___stack_chk_fail
	b	L16c1f4
	b	L16c17c
L16c17c:
	cmp	w1, #1
	b.ne	L16c1f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	ldr	x26, [sp, #48]
	ldp	x21, x25, [sp, #24]
	b	L16bfe8
	cmp	w1, #1
	b.ne	L16c1f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x23, #0
	ldr	x26, [sp, #48]
	b	L16bd64
	b	L16c1f4
	cmp	w1, #1
	b.ne	L16c1f4
	bl	imp_objc_begin_catch
	adrp	x8, #2912256
	str	xzr, [x8, #2088]
	bl	imp_objc_end_catch
	ldr	x26, [sp, #48]
	b	L16bc7c
	cmp	w1, #1
	b.ne	L16c1f4
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	mov	x21, #0
	ldr	x26, [sp, #48]
	b	L16bb88
L16c1f4:
	cmp	w1, #1
	b.ne	L16c208
	bl	imp_objc_begin_catch
	bl	imp_objc_end_catch
	b	L16c138
L16c208:
	bl	imp__Unwind_Resume
	brk	#0x1

// @function 16c210   
sub_16c210:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2912256
	ldr	x8, [x8, #2032]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_16e4b8

// @function 16c23c   
sub_16c23c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	adrp	x8, #2912256
	ldr	x8, [x8, #2040]
	blr	x8
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	sub_16e4b8

// @function 16c268   
sub_16c268:
	sub	sp, sp, #96
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x19, #2572288
	add	x19, x19, #288
	mov	x0, x19
	bl	sub_16c3c0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2912256
	ldr	x8, [x9, #2048]
	str	x0, [x9, #2048]
	mov	x0, x8
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x0, [x8, #2568]
	adrp	x8, #2842624
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2613248  // str "sponsor.skip"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L16c2f0
	bl	sub_16c6f4
L16c2f0:
	adrp	x8, #2867200
	ldr	x0, [x8, #2616]
	adrp	x8, #2842624
	ldr	x1, [x8, #2888]  // sel defaultCenter
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2555904
	nop
	ldr	x21, [x8, #160]
	adrp	x8, #2867200
	ldr	x0, [x8, #2984]
	adrp	x8, #2846720
	ldr	x1, [x8, #848]  // sel mainQueue
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2490368
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #1000180
	adr	x8, #1252
	nop
	adrp	x9, #2564096
	add	x9, x9, #3640
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	str	x19, [sp, #40]
	adrp	x8, #2842624
	ldr	x1, [x8, #2904]  // sel addObserverForName:object:queue:usingBlock:
	add	x5, sp, #8
	mov	x0, x20
	mov	x2, x21
	mov	x3, #0
	mov	x4, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	add	sp, sp, #96
	ret

// @function 16c3c0   
sub_16c3c0:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	adrp	x8, #2867200
	ldr	x19, [x8, #2632]
	adrp	x24, #2867200
	ldr	x0, [x24, #2568]
	adrp	x8, #2842624
	ldr	x20, [x8, #2720]  // sel shared
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2842624
	ldr	x22, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2613248  // str "sponsor.skip"
	add	x2, x2, #1856
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [x24, #2568]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x2, #2621440  // str "sponsor.speech"
	add	x2, x2, #3648
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	bl	sub_16c4e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #3904]  // sel componentsJoinedByString:
	adrp	x2, #2588672  // str "|"
	add	x2, x2, #128
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	stp	x21, x0, [sp, #8]
	str	x23, [sp]
	adrp	x2, #2678784  // str "%d|%d|%@"
	add	x2, x2, #1600
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_autoreleaseReturnValue

// @function 16c4e4   
sub_16c4e4:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2490368
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, #2867200
	ldr	x0, [x8, #2568]
	adrp	x8, #2842624
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2641920  // str "sponsor.phrases"
	add	x2, x2, #896
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x0, [x8, #2784]
	adrp	x8, #2842624
	ldr	x1, [x8, #3920]  // sel array
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]
	adrp	x8, #2867200
	ldr	x0, [x8, #2592]
	adrp	x8, #2842624
	ldr	x21, [x8, #2928]  // sel class
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2842624
	ldr	x22, [x8, #2936]  // sel isKindOfClass:
	mov	x0, x19
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L16c6ac
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	str	x19, [sp, #8]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x23, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	str	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16c6a0
	mov	x25, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x24, #2867200
L16c5fc:
	mov	x20, #0
	adrp	x8, #2842624
	ldr	x26, [x8, #2944]  // sel length
	nop
	ldr	x27, [x8, #3936]
L16c610:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L16c628
	mov	x0, x23
	bl	imp_objc_enumerationMutation
L16c628:
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	ldr	x0, [x24, #2632]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	imp_objc_msgSend
	cbz	w0, L16c674
	mov	x0, x28
	mov	x1, x26
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L16c674
	ldr	x0, [sp, #24]
	mov	x1, x27
	mov	x2, x28
	bl	imp_objc_msgSend
L16c674:
	add	x20, x20, #1
	cmp	x20, x25
	b.lo	L16c610
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x23
	ldr	x1, [sp, #16]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x25, x0
	cbnz	x0, L16c5fc
L16c6a0:
	mov	x0, x23
	bl	imp_objc_release
	ldr	x19, [sp, #8]
L16c6ac:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2490368
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16c6f0
	ldr	x0, [sp, #24]
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	add	sp, sp, #336
	b	imp_objc_autoreleaseReturnValue
L16c6f0:
	bl	imp___stack_chk_fail

// @function 16c6f4   
sub_16c6f4:
	stp	x24, x23, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	adrp	x24, #2867200
	ldr	x0, [x24, #2568]
	adrp	x8, #2842624
	ldr	x19, [x8, #2720]  // sel shared
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2842624
	ldr	x20, [x8, #2784]  // sel boolForKey:
	adrp	x22, #2613248  // str "sponsor.skip"
	add	x22, x22, #1856
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x1, #2572288
	add	x1, x1, #416
	adrp	x2, #2572288
	add	x2, x2, #480
	mov	x0, x23
	bl	sub_16fecc
	ldr	x0, [x24, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L16c7d4
	ldr	x0, [x24, #2568]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x2, #2621440  // str "sponsor.speech"
	add	x2, x2, #3648
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	mov	w22, #1
	b	L16c7d8
L16c7d4:
	mov	w20, #0
L16c7d8:
	bl	sub_16c4e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x2, #2572288
	add	x2, x2, #544
	mov	x0, x20
	mov	x1, x21
	bl	sub_172324
	mov	x0, x21
	bl	imp_objc_release
	cbz	w22, L16c820
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	b	imp_objc_release
L16c820:
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x24, x23, [sp], #64
	ret

// @function 16c834   
sub_16c834:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	ldr	x0, [x0, #32]
	ldr	x8, [x0, #16]
	blr	x8
	mov	x20, x0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2912256
	ldr	x2, [x8, #2048]
	adrp	x8, #2842624
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16c888
	adrp	x0, #2912256
	add	x0, x0, #2048
	mov	x1, x20
	bl	imp_objc_storeStrong
	bl	sub_16c6f4
L16c888:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 16c898   
sub_16c898:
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
	sub	sp, sp, #928
	mov	x19, x3
	mov	x20, x2
	mov	x23, x0
	adrp	x8, #2490368
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	adrp	x8, #2842624
	ldr	x19, [x8, #2944]  // sel length
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	cbz	x0, L16d68c
	mov	x0, x21
	mov	x1, x19
	bl	imp_objc_msgSend
	lsr	x8, x0, #7
	cmp	x8, #3124
	b.hi	L16d68c
	adrp	x8, #2867200
	ldr	x0, [x8, #2632]
	bl	imp_objc_alloc
	adrp	x8, #2846720
	ldr	x1, [x8, #408]  // sel initWithData:encoding:
	mov	x2, x21
	mov	w3, #4
	bl	imp_objc_msgSend
	cbz	x0, L16d68c
	str	x19, [sp, #176]
	stp	x23, x22, [sp, #24]
	stp	x20, x21, [sp, #40]
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2867200
	ldr	x0, [x8, #2784]
	adrp	x8, #2842624
	ldr	x1, [x8, #3920]  // sel array
	str	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]
	movi	v0.16b, #0
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #768]
	adrp	x8, #2867200
	ldr	x0, [x8, #2736]
	adrp	x8, #2854912
	ldr	x1, [x8, #3288]  // sel newlineCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #3896]  // sel componentsSeparatedByCharactersInSet:
	str	x20, [sp, #72]
	mov	x0, x20
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2842624
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #736
	add	x3, sp, #456
	str	x20, [sp, #168]
	mov	x0, x20
	str	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #200]
	mov	x26, #0
	cbz	x0, L16cd3c
	ldr	x8, [sp, #752]
	ldr	x8, [x8]
	str	x8, [sp, #192]
	ldr	x20, [sp, #176]
L16ca28:
	mov	x27, #0
	adrp	x8, #2846720
	ldr	x28, [x8, #2472]  // sel whitespaceCharacterSet
	adrp	x8, #2842624
	ldr	x24, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	adrp	x8, #2846720
	ldr	x25, [x8, #536]  // sel rangeOfString:
	adrp	x8, #2842624
	ldr	x9, [x8, #3184]  // sel new
	adrp	x8, #2846720
	ldr	x8, [x8, #624]  // sel substringToIndex:
	stp	x8, x9, [sp, #152]
	adrp	x8, #2859008
	ldr	x9, [x8, #3760]  // sel setStart:
	adrp	x8, #2846720
	ldr	x8, [x8, #544]  // sel substringFromIndex:
	stp	x8, x9, [sp, #136]
	adrp	x8, #2842624
	ldr	x9, [x8, #3552]  // sel componentsSeparatedByString:
	nop
	ldr	x8, [x8, #3560]
	stp	x8, x9, [sp, #120]
	adrp	x8, #2859008
	ldr	x9, [x8, #3768]  // sel setEnd:
	adrp	x8, #2842624
	ldr	x8, [x8, #3192]  // sel setText:
	str	x8, [sp, #184]
	adrp	x8, #2842624
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x9, [sp, #104]
	adrp	x8, #2842624
	ldr	x19, [x8, #3600]  // sel text
	adrp	x8, #2846720
	ldr	x8, [x8, #352]  // sel stringWithFormat:
	str	x8, [sp, #88]
L16cab4:
	mov	x22, x19
	ldr	x8, [sp, #752]
	ldr	x8, [x8]
	ldr	x9, [sp, #192]
	cmp	x8, x9
	b.eq	L16cad4
	ldr	x0, [sp, #168]
	bl	imp_objc_enumerationMutation
L16cad4:
	ldr	x8, [sp, #744]
	ldr	x19, [x8, x27, lsl #3]
	adrp	x8, #2867200
	ldr	x0, [x8, #2736]
	mov	x1, x28
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x25
	adrp	x2, #2678784  // str "-->"
	add	x2, x2, #3296
	bl	imp_objc_msgSend
	mov	x8, #9223372036854775807
	cmp	x0, x8
	b.ne	L16cbe8
	mov	x0, x23
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x19, x22
	cbz	x0, L16cce0
	cbz	x26, L16cd04
	mov	x0, x26
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L16ccec
	adrp	x8, #2867200
	ldr	x19, [x8, #2632]
	mov	x0, x26
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stp	x0, x23, [sp]
	mov	x0, x19
	ldr	x1, [sp, #88]
	adrp	x2, #2588672  // str "%@ %@"
	add	x2, x2, #992
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #184]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x0, x19
	mov	x19, x22
	bl	imp_objc_release
	mov	x0, x20
	ldr	x20, [sp, #176]
	bl	imp_objc_release
	b	L16ccfc
L16cbe8:
	mov	x21, x0
	adrp	x8, #2871296
	ldr	x0, [x8, #304]
	ldr	x1, [sp, #160]
	bl	imp_objc_msgSend
	mov	x19, x0
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x23
	ldr	x1, [sp, #152]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	bl	sub_16e2b0
	mov	x0, x19
	ldr	x1, [sp, #144]
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	add	x2, x21, #3
	mov	x0, x23
	ldr	x1, [sp, #136]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #128]
	adrp	x2, #2646016  // str " "
	add	x2, x2, #1280
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #120]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x0, #0
	csel	x0, x21, x0, eq
	bl	sub_16e2b0
	mov	x0, x19
	ldr	x1, [sp, #112]
	bl	imp_objc_msgSend
	mov	x0, x20
	ldr	x20, [sp, #176]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x19
	ldr	x1, [sp, #184]
	adrp	x2, #2584576  // str ""
	add	x2, x2, #2368
	bl	imp_objc_msgSend
	ldp	x0, x1, [sp, #96]
	mov	x2, x19
	bl	imp_objc_msgSend
	mov	x26, x19
	mov	x19, x22
	b	L16ccfc
L16cce0:
	mov	x21, x26
	mov	x26, #0
	b	L16ccfc
L16ccec:
	mov	x0, x26
	ldr	x1, [sp, #184]
	mov	x2, x23
	bl	imp_objc_msgSend
L16ccfc:
	mov	x0, x21
	bl	imp_objc_release
L16cd04:
	mov	x0, x23
	bl	imp_objc_release
	add	x27, x27, #1
	ldr	x8, [sp, #200]
	cmp	x27, x8
	b.lo	L16cab4
	add	x2, sp, #736
	add	x3, sp, #456
	ldr	x0, [sp, #168]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	str	x0, [sp, #200]
	cbnz	x0, L16ca28
L16cd3c:
	ldr	x0, [sp, #168]
	bl	imp_objc_release
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldr	x0, [sp, #96]
	bl	imp_objc_retain
	str	x0, [sp, #104]
	adrp	x8, #2867200
	ldr	x0, [x8, #2568]
	adrp	x8, #2842624
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #2800]  // sel objectForKey:
	adrp	x2, #2641920  // str "sponsor.extra"
	add	x2, x2, #480
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	bl	imp_objc_release
	adrp	x8, #2867200
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]
	adrp	x8, #2867200
	ldr	x0, [x8, #2592]
	adrp	x8, #2842624
	ldr	x19, [x8, #2928]  // sel class
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	adrp	x8, #2842624
	ldr	x20, [x8, #2936]  // sel isKindOfClass:
	str	x21, [sp, #56]
	mov	x0, x21
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L16cf28
	movi	v0.16b, #0
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	ldr	x0, [sp, #56]
	bl	imp_objc_retain
	add	x2, sp, #320
	add	x3, sp, #736
	str	x0, [sp, #192]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16cf20
	mov	x23, x0
	ldr	x8, [sp, #336]
	ldr	x27, [x8]
L16ce38:
	mov	x21, #0
	adrp	x8, #2846720
	ldr	x26, [x8, #608]  // sel lowercaseString
	adrp	x8, #2850816
	ldr	x28, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x8, #2842624
	ldr	x25, [x8, #3936]  // sel addObject:
L16ce54:
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L16ce6c
	ldr	x0, [sp, #192]
	bl	imp_objc_enumerationMutation
L16ce6c:
	ldr	x8, [sp, #328]
	ldr	x22, [x8, x21, lsl #3]
	adrp	x8, #2867200
	ldr	x0, [x8, #2632]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x2, x0
	mov	x0, x22
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	w0, L16cef4
	mov	x0, x22
	mov	x1, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x28
	adrp	x2, #2641920  // str "\u0451"
	add	x2, x2, #3648
	adrp	x3, #2641920  // str "\u0435"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	mov	x1, x25
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
L16cef4:
	add	x21, x21, #1
	cmp	x21, x23
	b.lo	L16ce54
	add	x2, sp, #320
	add	x3, sp, #736
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L16ce38
L16cf20:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
L16cf28:
	movi	v0.16b, #0
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	bl	sub_16c4e4
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	add	x2, sp, #256
	add	x3, sp, #608
	str	x0, [sp, #192]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16d030
	mov	x22, x0
	ldr	x8, [sp, #272]
	ldr	x27, [x8]
	adrp	x20, #2641920  // str "\u0451"
	add	x20, x20, #3648
	adrp	x21, #2641920  // str "\u0435"
	add	x21, x21, #3680
L16cf78:
	mov	x19, #0
	adrp	x8, #2846720
	ldr	x23, [x8, #608]  // sel lowercaseString
	adrp	x8, #2850816
	ldr	x24, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x8, #2842624
	ldr	x25, [x8, #3936]  // sel addObject:
L16cf94:
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	L16cfac
	ldr	x0, [sp, #192]
	bl	imp_objc_enumerationMutation
L16cfac:
	ldr	x8, [sp, #264]
	ldr	x0, [x8, x19, lsl #3]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	x2, x20
	mov	x3, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [sp, #200]
	mov	x1, x25
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x0, x28
	bl	imp_objc_release
	add	x19, x19, #1
	cmp	x19, x22
	b.lo	L16cf94
	add	x2, sp, #256
	add	x3, sp, #608
	ldr	x0, [sp, #192]
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L16cf78
L16d030:
	ldr	x0, [sp, #192]
	bl	imp_objc_release
	adrp	x8, #2863104
	ldr	x0, [x8, #2784]
	ldr	x1, [sp, #64]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]
	adrp	x8, #2838528
	ldr	x25, [x8, #3520]  // sel count
	ldr	x27, [sp, #104]
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cbz	x0, L16d76c
	mov	x26, #0
	adrp	x8, #2838528
	ldr	x20, [x8, #3632]  // sel objectAtIndexedSubscript:
	nop
	ldr	x19, [x8, #3600]
	adrp	x8, #2854912
	ldr	x8, [x8, #3744]  // sel start
	str	x8, [sp, #192]
	adrp	x8, #2854912
	ldr	x23, [x8, #3752]  // sel end
	adrp	x8, #2838528
	adrp	x9, #2838528
	fmov	d10, #4.00000000
	adrp	x10, #1376256
	fmov	d11, #2.50000000
	adrp	x11, #2842624
	ldr	x12, [x11, #608]  // sel lowercaseString
	fmov	d12, #-5.00000000
	adrp	x11, #2846720
	ldr	x11, [x11, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	stp	x11, x12, [sp, #88]
	ldr	x8, [x8, #2768]
	str	x8, [sp, #160]
	ldr	x11, [x9, #2744]
	adrp	x8, #2838528
	ldr	x8, [x8, #3936]  // sel addObject:
	stp	x8, x11, [sp, #112]
	ldr	d13, [x10, #1312]
	stp	x23, x19, [sp, #176]
	str	x25, [sp, #168]
L16d0e8:
	mov	x0, x27
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #200]
	bl	sub_16d8cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	cbz	x28, L16d52c
	mov	x0, x27
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x27
	mov	x1, x20
	mov	x2, x26
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x21
	bl	imp_objc_release
	cbz	x26, L16d430
	sub	x21, x26, #1
	mov	x0, x27
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	imp_objc_msgSend
	fadd	d1, d9, d12
	fcmp	d0, d1
	b.le	L16d3c4
	mov	x0, x27
	mov	x1, x20
	str	x21, [sp, #144]
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]
	ldr	x1, [sp, #96]
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x1, [sp, #88]
	adrp	x2, #2637824  // str "\u0451"
	add	x2, x2, #3648
	adrp	x3, #2637824  // str "\u0435"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	adrp	x8, #2674688  // str "\u043a\u0441\u0442\u0430\u0442\u0438"
	add	x9, x8, #2496
	nop
	add	x8, x8, #2528
	stp	x9, x8, [x29, #-184]
	adrp	x8, #2674688  // str "\u0440\u0435\u043a\u043b\u0430\u043c"
	add	x9, x8, #2560
	nop
	add	x8, x8, #2592
	stp	x9, x8, [x29, #-168]
	adrp	x8, #2674688  // str "\u0438\u043d\u0442\u0435\u0433\u0440\u0430\u0446\u0438"
	add	x8, x8, #2624
	stur	x8, [x29, #-152]
	adrp	x8, #2863104
	ldr	x0, [x8, #2592]
	sub	x2, x29, #184
	ldr	x1, [sp, #160]
	mov	w3, #5
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #384
	add	x3, sp, #456
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16d33c
	ldr	x8, [sp, #400]
	ldr	x19, [x8]
L16d2d0:
	mov	x27, #0
	adrp	x8, #2842624
	ldr	x23, [x8, #616]  // sel containsString:
	cmp	x0, #1
	csinc	x24, x0, xzr, hi
L16d2e4:
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L16d2fc
	mov	x0, x25
	bl	imp_objc_enumerationMutation
L16d2fc:
	ldr	x8, [sp, #392]
	ldr	x2, [x8, x27, lsl #3]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16d3cc
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	L16d2e4
	add	x2, sp, #384
	add	x3, sp, #456
	mov	x0, x25
	ldr	x1, [sp, #80]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L16d2d0
L16d33c:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x27, [sp, #104]
	mov	x0, x27
	mov	x1, x20
	ldr	x24, [sp, #144]
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x19, [sp, #184]
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	sub_16dcd0
	mov	x25, x0
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x23, [sp, #176]
	cbnz	w25, L16d400
	b	L16d430
L16d3c4:
	mov	x0, x22
	b	L16d42c
L16d3cc:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldr	x0, [sp, #128]
	bl	imp_objc_release
	ldr	x0, [sp, #136]
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	ldr	x27, [sp, #104]
	ldp	x23, x19, [sp, #176]
	ldr	x24, [sp, #144]
L16d400:
	mov	x0, x27
	mov	x1, x20
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x21
L16d42c:
	bl	imp_objc_release
L16d430:
	add	x22, x26, #1
	mov	x0, x27
	ldr	x25, [sp, #168]
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x22, x0
	b.hs	L16d484
	mov	x0, x27
	mov	x1, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fsub	d0, d0, d8
	fcmp	d0, d10
	b.le	L16d550
L16d47c:
	mov	x0, x24
	bl	imp_objc_release
L16d484:
	fsub	d0, d8, d9
	fcmp	d0, d11
	b.lt	L16d52c
	adrp	x21, #2863104
	ldr	x0, [x21, #2576]
	ldr	x22, [sp, #120]
	mov	x1, x22
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #584]
	ldr	x0, [x21, #2576]
	mov	x1, x22
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #592]
	str	x28, [sp, #600]
	adrp	x8, #2863104
	ldr	x0, [x8, #2592]
	add	x2, sp, #584
	ldr	x1, [sp, #160]
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #152]
	ldr	x1, [sp, #112]
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	ldr	x19, [sp, #184]
	bl	imp_objc_release
L16d52c:
	mov	x0, x28
	bl	imp_objc_release
	add	x26, x26, #1
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x26, x0
	b.lo	L16d0e8
	b	L16d76c
L16d550:
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d0, d9
L16d560:
	fcmp	d0, d13
	b.gt	L16d47c
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #200]
	bl	sub_16d8cc
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L16d5ac
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	b	L16d5ec
L16d5ac:
	mov	x0, x24
	mov	x1, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	sub_16dcd0
	mov	x19, x0
	mov	x0, x25
	ldr	x25, [sp, #168]
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	tbz	w19, #0, L16d684
L16d5ec:
	mov	x0, x24
	ldr	x23, [sp, #176]
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x24
	bl	imp_objc_release
	add	x21, x26, #2
	mov	x0, x27
	mov	x1, x25
	bl	imp_objc_msgSend
	cmp	x21, x0
	b.hs	L16d670
	mov	x0, x27
	mov	x1, x20
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x1, [sp, #192]
	bl	imp_objc_msgSend
	fsub	d0, d0, d8
	fcmp	d0, d10
	ldr	x19, [sp, #184]
	b.gt	L16d67c
	add	x22, x22, #1
	mov	x0, x24
	mov	x1, x23
	bl	imp_objc_msgSend
	fsub	d0, d0, d9
	add	x26, x26, #1
	b	L16d560
L16d670:
	add	x26, x26, #1
	ldr	x19, [sp, #184]
	b	L16d484
L16d67c:
	mov	x26, x22
	b	L16d47c
L16d684:
	ldp	x23, x19, [sp, #176]
	b	L16d47c
L16d68c:
	adrp	x8, #2486272
	ldr	x8, [x8, #776]
	ldr	x0, [x8]
	bl	imp_objc_retain
	mov	x19, x0
L16d6a0:
	adrp	x8, #2486272
	ldr	x8, [x8, #768]
	str	x8, [sp, #208]
	nop
	ldr	d0, #995216
	str	d0, [sp, #216]
	adr	x8, #240
	nop
	adrp	x9, #2486272
	add	x9, x9, #2944
	stp	x8, x9, [sp, #224]
	str	x19, [sp, #240]
	ldr	x0, [x23, #32]
	bl	imp_objc_retain
	str	x0, [sp, #248]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x0, #2486272
	ldr	x0, [x0, #808]
	add	x1, sp, #208
	bl	imp_dispatch_async
	ldr	x0, [sp, #248]
	bl	imp_objc_release
	ldr	x0, [sp, #240]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2486272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16d7a4
	add	sp, sp, #928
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
L16d76c:
	ldr	x0, [sp, #200]
	bl	imp_objc_release
	ldr	x0, [sp, #56]
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x27
	bl	imp_objc_release
	ldr	x0, [sp, #72]
	bl	imp_objc_release
	ldp	x20, x21, [sp, #40]
	ldp	x23, x22, [sp, #24]
	ldr	x19, [sp, #152]
	b	L16d6a0
L16d7a4:
	bl	imp___stack_chk_fail

// @function 16d7a8   
sub_16d7a8:
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x0, [x8, #2072]
	ldp	x2, x3, [x19, #32]
	adrp	x8, #2838528
	ldr	x1, [x8, #2848]  // sel setObject:forKey:
	bl	imp_objc_msgSend
	adrp	x8, #2908160
	ldr	x0, [x8, #2056]
	ldr	x2, [x19, #40]
	adrp	x8, #2838528
	ldr	x1, [x8, #3512]  // sel isEqualToString:
	bl	imp_objc_msgSend
	cbz	w0, L16d808
	ldr	x1, [x19, #32]
	adrp	x0, #2908160
	add	x0, x0, #2064
	bl	imp_objc_storeStrong
L16d808:
	ldr	x0, [x19, #32]
	adrp	x8, #2838528
	ldr	x20, [x8, #3520]  // sel count
	mov	x1, x20
	bl	imp_objc_msgSend
	cbz	x0, L16d8b4
	adrp	x8, #2863104
	ldr	x21, [x8, #2560]
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x20, x0
	ldp	x0, x23, [x19, #32]
	adrp	x8, #2838528
	ldr	x1, [x8, #3560]  // sel firstObject
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #3632]  // sel objectAtIndexedSubscript:
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #2712]  // sel log:
	stp	x23, x0, [sp, #8]
	str	x20, [sp]
	adrp	x2, #2674688  // str "sponsor: %lu block(s) in %@ (%@)"
	add	x2, x2, #1888
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	b	imp_objc_release
L16d8b4:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret

// @function 16d8cc   
sub_16d8cc:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	sub	sp, sp, #672
	mov	x20, x0
	adrp	x8, #2486272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2842624
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #2637824  // str "\u0451"
	add	x2, x2, #3648
	adrp	x3, #2637824  // str "\u0435"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2908160
	ldr	x8, [x8, #2104]
	cmn	x8, #1
	b.ne	L16dcb4
L16d968:
	adrp	x8, #2908160
	ldr	x0, [x8, #2096]
	bl	imp_objc_retain
	mov	x21, x0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #176]
	adrp	x8, #2674688  // str "rubup"
	add	x8, x8, #1408
	stp	q0, q0, [sp, #208]
	adrp	x9, #2674688  // str "musordrop"
	add	x9, x9, #1440
	adrp	x10, #2674688  // str "natriavpn"
	add	x10, x10, #1472
	stp	x8, x9, [x29, #-120]
	stur	x10, [x29, #-104]
	adrp	x8, #2863104
	ldr	x0, [x8, #2592]
	adrp	x8, #2838528
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #120
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2838528
	ldr	x23, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #176
	sub	x3, x29, #248
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16db44
	ldr	x8, [sp, #192]
	ldr	x24, [x8]
	adrp	x8, #2842624
	adrp	x27, #2842624
	stp	x19, x21, [sp, #32]
	str	x24, [sp, #8]
L16da04:
	mov	x19, #0
	ldr	x26, [x8, #456]
	cmp	x0, #1
	csinc	x28, x0, xzr, hi
	stp	x28, x26, [sp, #16]
L16da18:
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L16da30
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L16da30:
	ldr	x8, [sp, #184]
	ldr	x25, [x8, x19, lsl #3]
	mov	x0, x25
	bl	sub_16de90
	cbz	w0, L16db14
	movi	v0.16b, #0
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	x0, x21
	mov	x1, x26
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	add	x2, sp, #112
	add	x3, sp, #376
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16db00
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
L16da8c:
	mov	x28, x23
	mov	x21, #0
	ldr	x27, [x27, #616]
	cmp	x0, #1
	csinc	x23, x0, xzr, hi
L16daa0:
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L16dab8
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L16dab8:
	ldr	x8, [sp, #120]
	ldr	x2, [x8, x21, lsl #3]
	mov	x0, x20
	mov	x1, x27
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16dc28
	add	x21, x21, #1
	cmp	x23, x21
	b.ne	L16daa0
	add	x2, sp, #112
	add	x3, sp, #376
	mov	x0, x26
	mov	x23, x28
	mov	x1, x28
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x27, #2842624
	cbnz	x0, L16da8c
L16db00:
	mov	x0, x26
	bl	imp_objc_release
	ldr	x21, [sp, #40]
	ldp	x24, x28, [sp, #8]
	ldr	x26, [sp, #24]
L16db14:
	add	x19, x19, #1
	cmp	x19, x28
	b.ne	L16da18
	add	x2, sp, #176
	sub	x3, x29, #248
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	ldr	x19, [sp, #32]
	adrp	x8, #2842624
	cbnz	x0, L16da04
L16db44:
	mov	x0, x22
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	mov	x0, x19
	bl	imp_objc_retain
	mov	x22, x0
	add	x2, sp, #48
	add	x3, sp, #248
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16dcac
	stp	x19, x21, [sp, #32]
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
	adrp	x9, #2838528
	adrp	x8, #2842624
L16db90:
	mov	x28, #0
	ldr	x24, [x9, #2944]
	mov	x27, x8
	ldr	x25, [x8, #616]
	cmp	x0, #1
	csinc	x21, x0, xzr, hi
L16dba8:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	L16dbc0
	mov	x0, x22
	bl	imp_objc_enumerationMutation
L16dbc0:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x28, lsl #3]
	mov	x0, x26
	mov	x1, x24
	bl	imp_objc_msgSend
	cmp	x0, #3
	b.lo	L16dbf0
	mov	x0, x20
	mov	x1, x25
	mov	x2, x26
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16dc40
L16dbf0:
	add	x28, x28, #1
	cmp	x21, x28
	b.ne	L16dba8
	add	x2, sp, #48
	add	x3, sp, #248
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2838528
	mov	x8, x27
	cbnz	x0, L16db90
	mov	x23, #0
	b	L16dc4c
L16dc28:
	mov	x0, x25
	bl	imp_objc_retain
	mov	x23, x0
	mov	x0, x26
	bl	imp_objc_release
	b	L16dc4c
L16dc40:
	mov	x0, x26
	bl	imp_objc_retain
	mov	x23, x0
L16dc4c:
	ldp	x19, x21, [sp, #32]
L16dc50:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-96]
	adrp	x9, #2486272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16dccc
	mov	x0, x23
	add	sp, sp, #672
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	b	imp_objc_autoreleaseReturnValue
L16dcac:
	mov	x23, #0
	b	L16dc50
L16dcb4:
	adrp	x0, #2908160
	add	x0, x0, #2104
	adrp	x1, #2568192
	add	x1, x1, #320
	bl	imp_dispatch_once
	b	L16d968
L16dccc:
	bl	imp___stack_chk_fail

// @function 16dcd0   
sub_16dcd0:
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]
	stp	x26, x25, [sp, #224]
	stp	x24, x23, [sp, #240]
	stp	x22, x21, [sp, #256]
	stp	x20, x19, [sp, #272]
	stp	x29, x30, [sp, #288]
	add	x29, sp, #288
	adrp	x8, #2486272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2908160
	ldr	x8, [x8, #2120]
	cmn	x8, #1
	b.ne	L16de74
L16dd18:
	adrp	x8, #2842624
	ldr	x1, [x8, #608]  // sel lowercaseString
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x2, #2637824  // str "\u0451"
	add	x2, x2, #3648
	adrp	x3, #2637824  // str "\u0435"
	add	x3, x3, #3680
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	adrp	x8, #2908160
	ldr	x0, [x8, #2112]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2838528
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16de14
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
	adrp	x25, #2842624
L16ddac:
	mov	x26, #0
	ldr	x23, [x25, #616]
	cmp	x0, #1
	csinc	x27, x0, xzr, hi
L16ddbc:
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	L16ddd4
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L16ddd4:
	ldr	x8, [sp, #8]
	ldr	x2, [x8, x26, lsl #3]
	mov	x0, x20
	mov	x1, x23
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16de1c
	add	x26, x26, #1
	cmp	x27, x26
	b.ne	L16ddbc
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbnz	x0, L16ddac
L16de14:
	mov	w22, #0
	b	L16de20
L16de1c:
	mov	w22, #1
L16de20:
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-88]
	adrp	x9, #2486272
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16de8c
	mov	x0, x22
	ldp	x29, x30, [sp, #288]
	ldp	x20, x19, [sp, #272]
	ldp	x22, x21, [sp, #256]
	ldp	x24, x23, [sp, #240]
	ldp	x26, x25, [sp, #224]
	ldp	x28, x27, [sp, #208]
	add	sp, sp, #304
	ret
L16de74:
	adrp	x0, #2908160
	add	x0, x0, #2120
	adrp	x1, #2568192
	add	x1, x1, #352
	bl	imp_dispatch_once
	b	L16dd18
L16de8c:
	bl	imp___stack_chk_fail

// @function 16de90   
sub_16de90:
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	adrp	x8, #2863104
	ldr	x19, [x8, #2568]
	adrp	x8, #2838528
	ldr	x20, [x8, #2720]  // sel shared
	bl	imp_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #3912]  // sel stringByAppendingString:
	adrp	x0, #2637824  // str "sponsor.off."
	add	x0, x0, #448
	mov	x2, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2838528
	ldr	x1, [x8, #2800]  // sel objectForKey:
	mov	x0, x20
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	cbz	x19, L16df48
	adrp	x8, #2842624
	ldr	x1, [x8, #856]  // sel boolValue
	mov	x0, x19
	bl	imp_objc_msgSend
	eor	w20, w0, #0x1
	b	L16df4c
L16df48:
	mov	w20, #1
L16df4c:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret

// @function 16df68   
sub_16df68:
	sub	sp, sp, #288
	stp	x28, x27, [sp, #224]
	stp	x22, x21, [sp, #240]
	stp	x20, x19, [sp, #256]
	stp	x29, x30, [sp, #272]
	add	x29, sp, #272
	adrp	x8, #2486272
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, #2674688  // str "rubup"
	add	x8, x8, #1408
	stur	x8, [x29, #-104]
	adrp	x9, #2674688  // str "rub up"
	add	x9, x9, #1920
	stp	x8, x9, [sp, #104]
	adrp	x8, #2674688  // str "\u0440\u0443\u0431\u0430\u043f"
	add	x8, x8, #1952
	adrp	x9, #2674688  // str "\u0440\u0443\u0431 \u0430\u043f"
	add	x9, x9, #1984
	stp	x8, x9, [sp, #120]
	adrp	x8, #2674688  // str "\u0440\u0430\u0431\u0430\u043f"
	add	x8, x8, #2016
	adrp	x9, #2674688  // str "\u0440\u0443\u0431\u0430\u0431"
	add	x9, x9, #2048
	stp	x8, x9, [sp, #136]
	adrp	x8, #2674688  // str "\u0440\u0443\u0431\u0430\u043f\u0435"
	add	x8, x8, #2080
	adrp	x9, #2674688  // str "\u0440\u0443\u0431\u0430\u043f\u0430"
	add	x9, x9, #2112
	stp	x8, x9, [sp, #152]
	adrp	x22, #2863104
	ldr	x0, [x22, #2592]
	adrp	x8, #2838528
	ldr	x20, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #104
	mov	x1, x20
	mov	w3, #8
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	stur	x0, [x29, #-80]
	adrp	x8, #2670592  // str "musordrop"
	add	x8, x8, #1440
	stur	x8, [x29, #-96]
	adrp	x9, #2670592  // str "musor drop"
	add	x9, x9, #2144
	adrp	x10, #2670592  // str "\u043c\u0443\u0441\u043e\u0440 \u0434\u0440\u043e\u043f"
	add	x10, x10, #2176
	stp	x9, x8, [sp, #56]
	adrp	x8, #2670592  // str "\u043c\u0443\u0441\u043e\u0440\u0434\u0440\u043e\u043f"
	add	x8, x8, #2208
	adrp	x9, #2670592  // str "\u043c\u0443\u0441\u043e\u0440 \u0434\u0440\u0430\u043f"
	add	x9, x9, #2240
	stp	x10, x8, [sp, #72]
	adrp	x8, #2670592  // str "\u043c\u0443\u0441\u043e\u0440\u043d\u044b\u0439 \u0434\u0440\u043e\u043f"
	add	x8, x8, #2272
	stp	x9, x8, [sp, #88]
	ldr	x0, [x22, #2592]
	add	x2, sp, #56
	mov	x1, x20
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-72]
	adrp	x8, #2670592  // str "natriavpn"
	add	x8, x8, #1472
	adrp	x9, #2670592  // str "natria"
	add	x9, x9, #2304
	stur	x8, [x29, #-88]
	adrp	x8, #2670592  // str "\u043d\u0430\u0442\u0440\u0438\u044f \u0432\u043f\u043d"
	add	x8, x8, #2336
	adrp	x10, #2670592  // str "\u043d\u0430\u0442\u0440\u0438\u044f vpn"
	add	x10, x10, #2368
	stp	x9, x8, [sp, #8]
	adrp	x8, #2670592  // str "\u043d\u0430\u0442\u0440\u0438\u0430 \u0432\u043f\u043d"
	add	x8, x8, #2400
	adrp	x9, #2670592  // str "\u043d\u0430\u0442\u0440\u0438\u0439 \u0432\u043f\u043d"
	add	x9, x9, #2432
	stp	x10, x8, [sp, #24]
	adrp	x8, #2670592  // str "\u043d\u0430\u0442\u0440\u0438\u044f\u0432\u043f\u043d"
	add	x8, x8, #2464
	stp	x9, x8, [sp, #40]
	ldr	x0, [x22, #2592]
	add	x2, sp, #8
	mov	x1, x20
	mov	w3, #6
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-64]
	adrp	x8, #2859008
	ldr	x0, [x8, #2584]
	adrp	x8, #2834432
	ldr	x1, [x8, #2752]  // sel dictionaryWithObjects:forKeys:count:
	sub	x2, x29, #80
	sub	x3, x29, #104
	mov	w4, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2904064
	ldr	x8, [x9, #2096]
	str	x0, [x9, #2096]
	mov	x0, x8
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-56]
	adrp	x9, #2482176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16e168
	ldp	x29, x30, [sp, #272]
	ldp	x20, x19, [sp, #256]
	ldp	x22, x21, [sp, #240]
	ldp	x28, x27, [sp, #224]
	add	sp, sp, #288
	ret
L16e168:
	bl	imp___stack_chk_fail

// @function 16e16c   
sub_16e16c:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]
	add	x29, sp, #176
	adrp	x8, #2482176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	adrp	x8, #2670592  // str "\u043f\u0440\u043e\u043c\u043e\u043a\u043e\u0434"
	add	x8, x8, #2656
	adrp	x9, #2670592  // str "\u043f\u0440\u043e\u043c\u043e \u043a\u043e\u0434"
	add	x9, x9, #2688
	stp	x8, x9, [sp, #8]
	adrp	x8, #2670592  // str "\u0441\u0441\u044b\u043b\u043a"
	add	x8, x8, #2720
	adrp	x9, #2670592  // str "\u0441\u043a\u0438\u0434\u043a"
	add	x9, x9, #2752
	stp	x8, x9, [sp, #24]
	adrp	x8, #2670592  // str "\u0431\u043e\u043d\u0443\u0441"
	add	x8, x8, #2784
	adrp	x9, #2670592  // str "\u043a\u0435\u0439\u0441"
	add	x9, x9, #2816
	stp	x8, x9, [sp, #40]
	adrp	x8, #2670592  // str "\u0434\u0440\u043e\u043f"
	add	x8, x8, #2848
	adrp	x9, #2670592  // str "\u0432\u043f\u043d"
	add	x9, x9, #2880
	stp	x8, x9, [sp, #56]
	adrp	x8, #2670592  // str "vpn"
	add	x8, x8, #2912
	adrp	x9, #2670592  // str "\u0440\u0435\u0433\u0438\u0441\u0442\u0440"
	add	x9, x9, #2944
	stp	x8, x9, [sp, #72]
	adrp	x8, #2670592  // str "\u043e\u043f\u0438\u0441\u0430\u043d\u0438"
	add	x8, x8, #2976
	adrp	x9, #2670592  // str "\u043f\u0435\u0440\u0435\u0445\u043e\u0434"
	add	x9, x9, #3008
	stp	x8, x9, [sp, #88]
	adrp	x8, #2670592  // str "\u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d"
	add	x8, x8, #3040
	adrp	x9, #2670592  // str "\u043f\u043e\u0434\u043f\u0438\u0441\u043a"
	add	x9, x9, #3072
	stp	x8, x9, [sp, #104]
	adrp	x8, #2670592  // str "\u0434\u0435\u043f\u043e\u0437\u0438\u0442"
	add	x8, x8, #3104
	adrp	x9, #2670592  // str "\u043f\u043e\u043f\u043e\u043b\u043d"
	add	x9, x9, #3136
	stp	x8, x9, [sp, #120]
	adrp	x8, #2670592  // str "\u0432\u044b\u0438\u0433\u0440"
	add	x8, x8, #3168
	adrp	x9, #2670592  // str "\u0448\u0430\u043d\u0441"
	add	x9, x9, #3200
	stp	x8, x9, [sp, #136]
	adrp	x8, #2670592  // str "\u0441\u0430\u0439\u0442"
	add	x8, x8, #3232
	adrp	x9, #2670592  // str "\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438"
	add	x9, x9, #3264
	stp	x8, x9, [sp, #152]
	adrp	x8, #2859008
	ldr	x0, [x8, #2592]
	adrp	x8, #2834432
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	add	x2, sp, #8
	mov	w3, #20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	adrp	x9, #2904064
	ldr	x8, [x9, #2112]
	str	x0, [x9, #2112]
	mov	x0, x8
	bl	imp_objc_release
	ldur	x8, [x29, #-8]
	adrp	x9, #2482176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16e2ac
	ldp	x29, x30, [sp, #176]
	add	sp, sp, #192
	ret
L16e2ac:
	bl	imp___stack_chk_fail

// @function 16e2b0   
sub_16e2b0:
	sub	sp, sp, #336
	stp	d9, d8, [sp, #224]
	stp	x28, x27, [sp, #240]
	stp	x26, x25, [sp, #256]
	stp	x24, x23, [sp, #272]
	stp	x22, x21, [sp, #288]
	stp	x20, x19, [sp, #304]
	stp	x29, x30, [sp, #320]
	add	x29, sp, #320
	adrp	x8, #2482176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2859008
	ldr	x0, [x8, #2736]
	adrp	x8, #2838528
	ldr	x1, [x8, #2472]  // sel whitespaceCharacterSet
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3688]  // sel stringByTrimmingCharactersInSet:
	str	x19, [sp]
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3552]  // sel componentsSeparatedByString:
	adrp	x2, #2580480  // str ":"
	add	x2, x2, #1760
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	movi	v0.16b, #0
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x22
	bl	imp_objc_retain
	mov	x20, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #16
	add	x3, sp, #80
	str	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16e458
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x28, [x8]
	fmov	d8, xzr
	mov	x19, #4633641066610819072
	adrp	x23, #2637824  // str ","
	add	x23, x23, #352
	adrp	x24, #2600960  // str "."
	add	x24, x24, #2752
L16e3bc:
	mov	x21, #0
	adrp	x8, #2842624
	ldr	x25, [x8, #496]  // sel stringByReplacingOccurrencesOfString:withString:
	adrp	x8, #2838528
	ldr	x26, [x8, #648]  // sel doubleValue
L16e3d0:
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L16e3e8
	mov	x0, x20
	bl	imp_objc_enumerationMutation
L16e3e8:
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x21, lsl #3]
	fmov	d0, x19
	fmul	d8, d8, d0
	mov	x1, x25
	mov	x2, x23
	mov	x3, x24
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x26
	bl	imp_objc_msgSend
	fadd	d8, d8, d0
	mov	x0, x27
	bl	imp_objc_release
	add	x21, x21, #1
	cmp	x21, x22
	b.lo	L16e3d0
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x20
	ldr	x1, [sp, #8]
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x22, x0
	cbnz	x0, L16e3bc
	b	L16e45c
L16e458:
	fmov	d8, xzr
L16e45c:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldr	x0, [sp]
	bl	imp_objc_release
	ldur	x8, [x29, #-112]
	adrp	x9, #2482176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16e4b4
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #320]
	ldp	x20, x19, [sp, #304]
	ldp	x22, x21, [sp, #288]
	ldp	x24, x23, [sp, #272]
	ldp	x26, x25, [sp, #256]
	ldp	x28, x27, [sp, #240]
	ldp	d9, d8, [sp, #224]
	add	sp, sp, #336
	ret
L16e4b4:
	bl	imp___stack_chk_fail

// @function 16e4b8   
sub_16e4b8:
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
	adrp	x8, #2482176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2859008
	ldr	x0, [x8, #2568]
	adrp	x8, #2834432
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2605056  // str "sponsor.skip"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L16e894
	adrp	x21, #2904064
	ldr	x0, [x21, #2064]
	adrp	x8, #2834432
	ldr	x1, [x8, #3520]  // sel count
	bl	imp_objc_msgSend
	cbz	x0, L16e894
	adrp	x22, #2904064
	ldr	d0, [x22, #2088]
	fcmp	d0, #0.0
	b.ls	L16e894
	adrp	x8, #2838528
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	imp_objc_release
	cbz	x20, L16e894
	adrp	x8, #2850816
	ldr	x1, [x8, #680]  // sel maximumValue
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	adrp	x8, #2850816
	ldr	x20, [x8, #688]  // sel minimumValue
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fsub	s10, s8, s0
	fcmp	s10, #0.0
	b.ls	L16e894
	adrp	x8, #2850816
	ldr	x1, [x8, #712]  // sel isTracking
	mov	x0, x19
	bl	imp_objc_msgSend
	tbnz	w0, #0, L16e894
	adrp	x8, #2842624
	ldr	x1, [x8, #2208]  // sel value
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	ldr	d11, [x22, #2088]
	bl	imp_CACurrentMediaTime
	adrp	x8, #2904064
	ldr	d1, [x8, #2128]
	fsub	d0, d0, d1
	fmov	d1, #1.50000000
	fcmp	d0, d1
	b.mi	L16e894
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x0, [x21, #2064]
	bl	imp_objc_retain
	mov	x26, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	str	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16e88c
	fsub	s0, s8, s9
	fdiv	s0, s0, s10
	fcvt	d0, s0
	fmul	d10, d11, d0
	ldr	x8, [sp, #64]
	ldr	x22, [x8]
	adrp	x9, #2834432
	adrp	x10, #2838528
	adrp	x11, #2834432
	adrp	x12, #2834432
	fmov	d11, #-0.25000000
	nop
	ldr	d12, #993728
L16e684:
	mov	x20, #0
	ldr	x21, [x9, #3632]
	ldr	x24, [x10, #648]
	ldr	x9, [x11, #2744]
	ldr	x8, [x12, #3928]
	stp	x8, x9, [sp, #32]
	cmp	x0, #1
	csinc	x25, x0, xzr, hi
L16e6a4:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	L16e6bc
	mov	x0, x26
	bl	imp_objc_enumerationMutation
L16e6bc:
	ldr	x8, [sp, #56]
	ldr	x23, [x8, x20, lsl #3]
	mov	x0, x23
	mov	x1, x21
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x23
	mov	x1, x21
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v9.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	fadd	d0, d8, d11
	fadd	d1, d9, d12
	fcmp	d10, d0
	fccmp	d10, d1, #0, ge
	b.pl	L16e780
	adrp	x8, #2904064
	ldr	x27, [x8, #1992]
	adrp	x8, #2859008
	ldr	x0, [x8, #2576]
	ldr	x1, [sp, #40]
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	ldr	x1, [sp, #32]
	mov	x2, x28
	bl	imp_objc_msgSend
	mov	x27, x0
	mov	x0, x28
	bl	imp_objc_release
	tbz	w27, #0, L16e7bc
L16e780:
	add	x20, x20, #1
	cmp	x25, x20
	b.ne	L16e6a4
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x26
	ldr	x1, [sp, #24]
	mov	w4, #16
	bl	imp_objc_msgSend
	adrp	x9, #2834432
	adrp	x10, #2838528
	adrp	x11, #2834432
	adrp	x12, #2834432
	cbnz	x0, L16e684
	b	L16e88c
L16e7bc:
	bl	imp_CACurrentMediaTime
	adrp	x8, #2904064
	str	d0, [x8, #2128]
	nop
	ldr	d0, #991148
	fadd	d0, d9, d0
	adrp	x8, #2904064
	ldr	d1, [x8, #2088]
	nop
	ldr	d2, #993688
	fadd	d1, d1, d2
	fcmp	d0, d1
	fcsel	d0, d0, d1, mi
	bl	sub_16b56c
	mov	x0, x23
	mov	x1, x21
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	v0.16b, v8.16b
	mov	x1, x22
	bl	sub_16e8e4
	mov	x0, x22
	bl	imp_objc_release
	adrp	x8, #2904064
	ldr	w9, [x8, #2136]
	add	w10, w9, #1
	str	w10, [x8, #2136]
	cmp	w9, #5
	b.gt	L16e88c
	adrp	x8, #2859008
	ldr	x22, [x8, #2560]
	mov	x0, x23
	mov	x1, x21
	mov	w2, #2
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #2712]  // sel log:
	str	x0, [sp, #16]
	stp	d8, d9, [sp]
	adrp	x2, #2670592  // str "sponsor: skipped %.1f\u2013%.1f s (%@)"
	add	x2, x2, #3328
	mov	x0, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	bl	imp_objc_release
L16e88c:
	mov	x0, x26
	bl	imp_objc_release
L16e894:
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-144]
	adrp	x9, #2482176
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16e8e0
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
L16e8e0:
	bl	imp___stack_chk_fail

// @function 16e8e4   
sub_16e8e4:
	sub	sp, sp, #368
	stp	d11, d10, [sp, #240]
	stp	d9, d8, [sp, #256]
	stp	x28, x27, [sp, #272]
	stp	x26, x25, [sp, #288]
	stp	x24, x23, [sp, #304]
	stp	x22, x21, [sp, #320]
	stp	x20, x19, [sp, #336]
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	mov	v8.16b, v0.16b
	mov	x20, x0
	adrp	x8, #2482176
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	mov	x0, x1
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #1280]  // sel window
	mov	x0, x20
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, L16effc
	adrp	x8, #2904064
	ldr	x0, [x8, #2000]
	adrp	x8, #2838528
	ldr	x1, [x8, #1248]  // sel removeFromSuperview
	bl	imp_objc_msgSend
	adrp	x8, #2863104
	ldr	x0, [x8, #312]
	adrp	x8, #2834432
	ldr	x22, [x8, #3184]  // sel new
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	adrp	x8, #2850816
	ldr	x1, [x8, #3776]  // sel setBackTo:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	adrp	x27, #2859008
	ldr	x0, [x27, #2696]
	adrp	x8, #2838528
	ldr	x1, [x8, #24]  // sel colorWithWhite:alpha:
	nop
	ldr	d0, #990476
	nop
	ldr	d1, #991772
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #2976]  // sel setBackgroundColor:
	mov	x0, x21
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2834432
	ldr	x23, [x8, #2984]  // sel layer
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #2992]  // sel setCornerRadius:
	fmov	d0, #18.00000000
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2482176
	ldr	x8, [x8, #840]
	ldr	x24, [x8]
	mov	x0, x21
	mov	x1, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3000]  // sel setCornerCurve:
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2859008
	ldr	x0, [x8, #2656]
	mov	x1, x22
	bl	imp_objc_msgSend
	mov	x22, x0
	adrp	x8, #2859008
	ldr	x24, [x8, #2632]
	adrp	x0, #2670592  // str "\u0411\u0430\u043d\u043d\u0435\u0440 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d \u00b7 %@"
	add	x0, x0, #3360
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2670592  // str "rubup"
	add	x8, x8, #1408
	adrp	x9, #2670592  // str "musordrop"
	add	x9, x9, #1440
	adrp	x10, #2670592  // str "natriavpn"
	add	x10, x10, #1472
	stp	x8, x9, [x29, #-152]
	stur	x10, [x29, #-136]
	adrp	x8, #2859008
	ldr	x0, [x8, #2592]
	adrp	x8, #2834432
	ldr	x1, [x8, #2768]  // sel arrayWithObjects:count:
	sub	x2, x29, #152
	mov	w3, #3
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x2, x19
	bl	imp_objc_msgSend
	cbz	w0, L16eafc
	mov	x0, x19
	bl	sub_16b340
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	w28, #1
	b	L16eb04
L16eafc:
	mov	w28, #0
	mov	x26, x19
L16eb04:
	adrp	x8, #2838528
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x26, [sp]
	mov	x0, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3192]  // sel setText:
	mov	x0, x22
	mov	x2, x24
	bl	imp_objc_msgSend
	mov	x0, x24
	bl	imp_objc_release
	cbz	w28, L16eb50
	mov	x0, x26
	bl	imp_objc_release
L16eb50:
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	adrp	x28, #2859008
	ldr	x0, [x28, #3112]
	adrp	x8, #2482176
	ldr	x8, [x8, #536]
	ldr	d1, [x8]
	adrp	x8, #2838528
	ldr	x25, [x8, #1632]  // sel systemFontOfSize:weight:
	fmov	d8, #13.00000000
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2834432
	ldr	x24, [x8, #3056]  // sel setFont:
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	ldr	x0, [x27, #2696]
	adrp	x8, #2838528
	ldr	x1, [x8, #104]  // sel whiteColor
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3072]  // sel setTextColor:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
	adrp	x8, #2859008
	ldr	x0, [x8, #2848]
	adrp	x8, #2838528
	ldr	x1, [x8, #48]  // sel buttonWithType:
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x0, #2670592  // str "\u0412\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f"
	add	x0, x0, #3392
	bl	sub_38ac0
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #56]  // sel setTitle:forState:
	mov	x0, x23
	mov	x2, x26
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	ldr	x0, [x28, #3112]
	adrp	x8, #2482176
	ldr	x8, [x8, #496]
	ldr	d1, [x8]
	mov	x1, x25
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #64]  // sel titleLabel
	mov	x0, x23
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x24
	mov	x2, x25
	bl	imp_objc_msgSend
	mov	x0, x26
	bl	imp_objc_release
	mov	x0, x25
	bl	imp_objc_release
	adrp	x8, #2859008
	ldr	x0, [x8, #2640]
	adrp	x8, #2834432
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2834432
	ldr	x1, [x8, #3096]  // sel accentBright
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #112]  // sel setTitleColor:forState:
	mov	x0, x23
	mov	x2, x25
	mov	x3, #0
	bl	imp_objc_msgSend
	mov	x0, x25
	bl	imp_objc_release
	mov	x0, x24
	bl	imp_objc_release
	adrp	x8, #2846720
	ldr	x3, [x8, #3600]  // sel back
	adrp	x8, #2838528
	ldr	x1, [x8, #80]  // sel addTarget:action:forControlEvents:
	mov	x0, x23
	mov	x2, x21
	mov	w4, #64
	bl	imp_objc_msgSend
	adrp	x8, #2838528
	ldr	x24, [x8, #3336]  // sel sizeToFit
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	adrp	x8, #2834432
	ldr	x24, [x8, #3008]  // sel bounds
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v8.16b, v2.16b
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fadd	d0, d8, d2
	mov	x8, #4630826316843712512
	fmov	d1, x8
	fadd	d8, d0, d1
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	fsub	d0, d2, d8
	fmov	d1, #0.50000000
	fmul	d9, d0, d1
	mov	x0, x20
	mov	x1, x24
	bl	imp_objc_msgSend
	mov	v10.16b, v3.16b
	adrp	x8, #2838528
	ldr	x1, [x8, #144]  // sel safeAreaInsets
	mov	x0, x20
	bl	imp_objc_msgSend
	fsub	d0, d10, d2
	mov	x8, #-4585227370616586240
	fmov	d1, x8
	fadd	d1, d0, d1
	adrp	x8, #2834432
	ldr	x25, [x8, #3120]  // sel setFrame:
	mov	x8, #4630263366890291200
	fmov	d10, x8
	mov	x0, x21
	mov	x1, x25
	mov	v0.16b, v9.16b
	mov	v2.16b, v8.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	mov	x0, x22
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d0, #14.00000000
	fmov	d1, xzr
	mov	x0, x22
	mov	x1, x25
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2838528
	ldr	x1, [x8, #160]  // sel frame
	mov	x0, x22
	bl	imp_objc_msgSend
	bl	imp_CGRectGetMaxX
	fmov	d1, #10.00000000
	fadd	d8, d0, d1
	mov	x0, x23
	mov	x1, x24
	bl	imp_objc_msgSend
	fmov	d1, xzr
	mov	x0, x23
	mov	x1, x25
	mov	v0.16b, v8.16b
	mov	v3.16b, v10.16b
	bl	imp_objc_msgSend
	adrp	x8, #2834432
	ldr	x24, [x8, #3032]  // sel addSubview:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x0, x21
	mov	x1, x24
	mov	x2, x23
	bl	imp_objc_msgSend
	adrp	x8, #2838528
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, xzr
	mov	x0, x21
	bl	imp_objc_msgSend
	fmov	d1, #12.00000000
	add	x8, sp, #152
	fmov	d0, xzr
	bl	imp_CGAffineTransformMakeTranslation
	ldur	q0, [sp, #152]
	ldur	q1, [sp, #168]
	stp	q0, q1, [sp, #96]
	ldur	q0, [sp, #184]
	str	q0, [sp, #128]
	adrp	x8, #2834432
	ldr	x1, [x8, #3712]  // sel setTransform:
	add	x2, sp, #96
	mov	x0, x21
	bl	imp_objc_msgSend
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	bl	imp_objc_msgSend
	adrp	x0, #2904064
	add	x0, x0, #2000
	mov	x1, x21
	bl	imp_objc_storeStrong
	adrp	x8, #2859008
	ldr	x24, [x8, #2744]
	adrp	x26, #2482176
	ldr	x26, [x26, #768]
	str	x26, [sp, #56]
	nop
	ldr	d8, #988992
	adr	x8, #332
	nop
	adrp	x9, #2482176
	add	x9, x9, #2368
	str	d8, [sp, #64]
	stp	x8, x9, [sp, #72]
	str	x21, [sp, #88]
	adrp	x8, #2834432
	ldr	x25, [x8, #3728]  // sel animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	nop
	ldr	d0, #989216
	nop
	ldr	d2, #988936
	fmov	d1, xzr
	fmov	d3, xzr
	add	x3, sp, #56
	mov	x0, x24
	mov	x1, x25
	mov	x2, #0
	mov	x4, #0
	bl	imp_objc_msgSend
	sub	x0, x29, #152
	mov	x1, x21
	bl	imp_objc_initWeak
	mov	x0, #0
	mov	x1, #61952
	movk	x1, #10757, lsl #16
	movk	x1, #1, lsl #32
	bl	imp_dispatch_time
	mov	x24, x0
	str	x26, [sp, #16]
	str	d8, [sp, #24]
	adr	x8, #292
	nop
	adrp	x9, #2482176
	add	x9, x9, #2176
	stp	x8, x9, [sp, #32]
	add	x8, sp, #16
	add	x25, x8, #32
	sub	x1, x29, #152
	mov	x0, x25
	bl	imp_objc_copyWeak
	adrp	x1, #2482176
	ldr	x1, [x1, #808]
	add	x2, sp, #16
	mov	x0, x24
	bl	imp_dispatch_after
	mov	x0, x25
	bl	imp_objc_destroyWeak
	sub	x0, x29, #152
	bl	imp_objc_destroyWeak
	ldr	x0, [sp, #88]
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x22
	bl	imp_objc_release
L16effc:
	mov	x0, x20
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-128]
	adrp	x9, #2478080
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16f04c
	ldp	x29, x30, [sp, #352]
	ldp	x20, x19, [sp, #336]
	ldp	x22, x21, [sp, #320]
	ldp	x24, x23, [sp, #304]
	ldp	x26, x25, [sp, #288]
	ldp	x28, x27, [sp, #272]
	ldp	d9, d8, [sp, #256]
	ldp	d11, d10, [sp, #240]
	add	sp, sp, #368
	ret
L16f04c:
	bl	imp___stack_chk_fail

// @function 16f050   
sub_16f050:
	sub	sp, sp, #80
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2834432
	ldr	x1, [x8, #32]  // sel setAlpha:
	fmov	d0, #1.00000000
	bl	imp_objc_msgSend
	ldr	x0, [x19, #32]
	adrp	x8, #2478080
	ldr	x8, [x8, #144]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	adrp	x8, #2830336
	ldr	x1, [x8, #3712]  // sel setTransform:
	mov	x2, sp
	bl	imp_objc_msgSend
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	add	sp, sp, #80
	ret

// @function 16f0b4   
sub_16f0b4:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	add	x0, x0, #32
	bl	imp_objc_loadWeakRetained
	mov	x19, x0
	adrp	x8, #2846720
	ldr	x1, [x8, #3720]  // sel hideNow
	bl	imp_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_objc_release

// @function 16f0e8   
sub_16f0e8:
	mov	x0, x1
	b	sub_16de90

// @function 16f0f0   
sub_16f0f0:
	sub	sp, sp, #416
	stp	d15, d14, [sp, #256]
	stp	d13, d12, [sp, #272]
	stp	d11, d10, [sp, #288]
	stp	d9, d8, [sp, #304]
	stp	x28, x27, [sp, #320]
	stp	x26, x25, [sp, #336]
	stp	x24, x23, [sp, #352]
	stp	x22, x21, [sp, #368]
	stp	x20, x19, [sp, #384]
	stp	x29, x30, [sp, #400]
	add	x29, sp, #400
	mov	v8.16b, v1.16b
	mov	v11.16b, v0.16b
	mov	x0, x1
	adrp	x8, #2478080
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x8, #2854912
	ldr	x0, [x8, #2568]
	adrp	x8, #2830336
	ldr	x1, [x8, #2720]  // sel shared
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2600960  // str "sponsor.skip"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w21, L16f4a0
	mov	x0, x19
	bl	sub_16de90
	cbz	w0, L16f4a0
	bl	sub_1843b8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #2666496  // str "currentPlaybackTime"
	add	x1, x1, #3424
	bl	sub_16f97c
	mov	v9.16b, v0.16b
	adrp	x1, #2666496  // str "duration"
	add	x1, x1, #1312
	mov	x0, x20
	bl	sub_16f97c
	fcmp	d9, #0.0
	b.mi	L16f498
	mov	v10.16b, v0.16b
	fsub	d0, d9, d8
	fmov	d1, xzr
	fmaxnm	d13, d0, d1
	adrp	x8, #2899968
	ldr	x21, [x8, #1992]
	adrp	x8, #2854912
	ldr	x0, [x8, #2576]
	frinta	d8, d13
	adrp	x8, #2830336
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v8.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x21
	mov	x2, x22
	bl	imp_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	imp_objc_release
	tbnz	w21, #0, L16f498
	str	d8, [sp, #32]
	str	x20, [sp, #40]
	fadd	d0, d9, d11
	nop
	ldr	d1, #988444
	fadd	d14, d0, d1
	movi	v0.16b, #0
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	adrp	x8, #2899968
	ldr	x0, [x8, #2064]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16f378
	mov	x23, x0
	ldr	x8, [sp, #64]
	ldr	x28, [x8]
	fmov	d0, #-3.00000000
	fadd	d15, d13, d0
	nop
	ldr	d8, #988376
L16f2a4:
	mov	x20, #0
	adrp	x8, #2830336
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2834432
	ldr	x25, [x8, #648]  // sel doubleValue
L16f2b8:
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L16f2d0
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L16f2d0:
	ldr	x8, [sp, #56]
	ldr	x26, [x8, x20, lsl #3]
	mov	x0, x26
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x26
	bl	imp_objc_release
	fcmp	d12, d14
	fccmp	d11, d14, #2, gt
	fccmp	d11, d15, #8, ls
	fadd	d0, d12, d8
	fcsel	d14, d14, d0, lt
	add	x20, x20, #1
	cmp	x20, x23
	b.lo	L16f2b8
	add	x2, sp, #48
	add	x3, sp, #112
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L16f2a4
L16f378:
	mov	x0, x21
	bl	imp_objc_release
	nop
	ldr	d0, #990708
	fadd	d0, d10, d0
	fcmp	d14, d0
	fcsel	d0, d14, d0, mi
	fcmp	d10, #0.0
	fcsel	d10, d0, d14, gt
	nop
	ldr	d0, #988088
	fadd	d0, d9, d0
	fcmp	d10, d0
	ldr	x20, [sp, #40]
	ldr	d8, [sp, #32]
	b.ls	L16f498
	bl	imp_CACurrentMediaTime
	adrp	x8, #2899968
	str	d0, [x8, #2128]
	mov	v0.16b, v10.16b
	bl	sub_16b56c
	adrp	x0, #2899968
	add	x0, x0, #2080
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, L16f408
	mov	x0, x22
	bl	imp_objc_retain
	mov	x23, x0
	b	L16f448
L16f408:
	adrp	x8, #2854912
	ldr	x0, [x8, #2992]
	adrp	x8, #2834432
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #240]  // sel keyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	imp_objc_release
L16f448:
	mov	x0, x22
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	mov	x0, x23
	mov	v0.16b, v8.16b
	mov	x1, x19
	bl	sub_16e8e4
	adrp	x8, #2854912
	ldr	x0, [x8, #2560]
	adrp	x8, #2830336
	ldr	x1, [x8, #2712]  // sel log:
	str	d10, [sp, #16]
	str	d13, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2666496  // str "sponsor: heard %@ at %.1f s, skipped to %.1f s"
	add	x2, x2, #3456
	bl	imp_objc_msgSend
	mov	x0, x23
	bl	imp_objc_release
L16f498:
	mov	x0, x20
	bl	imp_objc_release
L16f4a0:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2478080
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16f4f8
	ldp	x29, x30, [sp, #400]
	ldp	x20, x19, [sp, #384]
	ldp	x22, x21, [sp, #368]
	ldp	x24, x23, [sp, #352]
	ldp	x26, x25, [sp, #336]
	ldp	x28, x27, [sp, #320]
	ldp	d9, d8, [sp, #304]
	ldp	d11, d10, [sp, #288]
	ldp	d13, d12, [sp, #272]
	ldp	d15, d14, [sp, #256]
	add	sp, sp, #416
	ret
L16f4f8:
	bl	imp___stack_chk_fail

// @function 16f4fc   
sub_16f4fc:
	sub	sp, sp, #400
	stp	d15, d14, [sp, #240]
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
	mov	x0, x1
	adrp	x8, #2478080
	ldr	x8, [x8, #800]
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	imp_objc_retain
	bl	imp_objc_retain
	mov	x19, x0
	adrp	x24, #2854912
	ldr	x0, [x24, #2568]
	adrp	x8, #2830336
	ldr	x21, [x8, #2720]  // sel shared
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #2784]  // sel boolForKey:
	adrp	x2, #2600960  // str "sponsor.skip"
	add	x2, x2, #1856
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	imp_objc_release
	cbz	w22, L16f920
	bl	sub_1843b8
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x1, #2666496  // str "currentPlaybackTime"
	add	x1, x1, #3424
	bl	sub_16f97c
	mov	v8.16b, v0.16b
	adrp	x1, #2666496  // str "duration"
	add	x1, x1, #1312
	mov	x0, x20
	bl	sub_16f97c
	fcmp	d8, #0.0
	b.mi	L16f918
	mov	v10.16b, v0.16b
	bl	imp_CACurrentMediaTime
	adrp	x8, #2899968
	ldr	d1, [x8, #2128]
	fsub	d0, d0, d1
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.mi	L16f918
	fmov	d0, #-1.50000000
	fadd	d0, d8, d0
	fmov	d1, xzr
	fmaxnm	d0, d0, d1
	adrp	x8, #2899968
	ldr	x22, [x8, #1992]
	adrp	x8, #2854912
	ldr	x0, [x8, #2576]
	frinta	d9, d0
	adrp	x8, #2830336
	ldr	x1, [x8, #2744]  // sel numberWithDouble:
	mov	v0.16b, v9.16b
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #3928]  // sel containsObject:
	mov	x0, x22
	mov	x2, x23
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x23
	bl	imp_objc_release
	tbnz	w22, #0, L16f918
	str	x20, [sp, #24]
	ldr	x0, [x24, #2568]
	mov	x1, x21
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #2808]  // sel integerForKey:
	adrp	x2, #2609152  // str "sponsor.phraseSkip"
	add	x2, x2, #3776
	bl	imp_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	imp_objc_release
	sub	x8, x22, #5
	cmp	x8, #55
	mov	w8, #15
	csel	x8, x8, x22, hi
	scvtf	d0, x8
	fadd	d13, d8, d0
	movi	v0.16b, #0
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	adrp	x8, #2899968
	ldr	x0, [x8, #2064]
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x22, [x8, #2776]  // sel countByEnumeratingWithState:objects:count:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	cbz	x0, L16f7d0
	mov	x23, x0
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	fmov	d0, #1.00000000
	fadd	d14, d8, d0
	nop
	ldr	d15, #987264
L16f6fc:
	mov	x20, #0
	adrp	x8, #2830336
	ldr	x24, [x8, #3632]  // sel objectAtIndexedSubscript:
	adrp	x8, #2834432
	ldr	x25, [x8, #648]  // sel doubleValue
L16f710:
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	L16f728
	mov	x0, x21
	bl	imp_objc_enumerationMutation
L16f728:
	ldr	x8, [sp, #40]
	ldr	x26, [x8, x20, lsl #3]
	mov	x0, x26
	mov	x1, x24
	mov	x2, #0
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v11.16b, v0.16b
	mov	x0, x27
	bl	imp_objc_release
	mov	x0, x26
	mov	x1, x24
	mov	w2, #1
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	imp_objc_msgSend
	mov	v12.16b, v0.16b
	mov	x0, x26
	bl	imp_objc_release
	fadd	d0, d12, d15
	fcmp	d13, d0
	fccmp	d12, d8, #4, mi
	fccmp	d11, d14, #2, gt
	fcsel	d13, d0, d13, ls
	add	x20, x20, #1
	cmp	x20, x23
	b.lo	L16f710
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16
	bl	imp_objc_msgSend
	mov	x23, x0
	cbnz	x0, L16f6fc
L16f7d0:
	mov	x0, x21
	bl	imp_objc_release
	nop
	ldr	d0, #989596
	fadd	d0, d10, d0
	fcmp	d13, d0
	fcsel	d0, d13, d0, mi
	fcmp	d10, #0.0
	fcsel	d10, d0, d13, gt
	fmov	d0, #0.50000000
	fadd	d0, d8, d0
	fcmp	d10, d0
	ldr	x20, [sp, #24]
	adrp	x21, #2899968
	b.ls	L16f918
	bl	imp_CACurrentMediaTime
	str	d0, [x21, #2128]
	mov	v0.16b, v10.16b
	bl	sub_16b56c
	adrp	x0, #2899968
	add	x0, x0, #2080
	bl	imp_objc_loadWeakRetained
	mov	x21, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #3176]  // sel view
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, L16f858
	mov	x0, x23
	bl	imp_objc_retain
	mov	x22, x0
	b	L16f898
L16f858:
	adrp	x8, #2854912
	ldr	x0, [x8, #2992]
	adrp	x8, #2834432
	ldr	x1, [x8, #944]  // sel sharedApplication
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x8, #2838528
	ldr	x1, [x8, #240]  // sel keyWindow
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	bl	imp_objc_release
L16f898:
	mov	x0, x23
	bl	imp_objc_release
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2854912
	ldr	x0, [x8, #2632]
	adrp	x8, #2834432
	ldr	x1, [x8, #352]  // sel stringWithFormat:
	str	x19, [sp]
	adrp	x2, #2666496  // str "\u00ab%@\u00bb"
	add	x2, x2, #3488
	bl	imp_objc_msgSend
	mov	x29, x29
	bl	imp_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	v0.16b, v9.16b
	mov	x1, x21
	bl	sub_16e8e4
	mov	x0, x21
	bl	imp_objc_release
	adrp	x8, #2854912
	ldr	x0, [x8, #2560]
	adrp	x8, #2830336
	ldr	x1, [x8, #2712]  // sel log:
	stp	d8, d10, [sp, #8]
	str	x19, [sp]
	adrp	x2, #2666496  // str "sponsor: phrase \u00ab%@\u00bb at %.1f s, skipped to %.1f s"
	add	x2, x2, #3520
	bl	imp_objc_msgSend
	mov	x0, x22
	bl	imp_objc_release
L16f918:
	mov	x0, x20
	bl	imp_objc_release
L16f920:
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	ldur	x8, [x29, #-160]
	adrp	x9, #2478080
	ldr	x9, [x9, #800]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	L16f978
	ldp	x29, x30, [sp, #384]
	ldp	x20, x19, [sp, #368]
	ldp	x22, x21, [sp, #352]
	ldp	x24, x23, [sp, #336]
	ldp	x26, x25, [sp, #320]
	ldp	x28, x27, [sp, #304]
	ldp	d9, d8, [sp, #288]
	ldp	d11, d10, [sp, #272]
	ldp	d13, d12, [sp, #256]
	ldp	d15, d14, [sp, #240]
	add	sp, sp, #400
	ret
L16f978:
	bl	imp___stack_chk_fail

// @function 16f97c   
sub_16f97c:
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x20, x1
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	imp_NSSelectorFromString
	mov	x20, x0
	adrp	x8, #2830336
	ldr	x1, [x8, #2832]  // sel respondsToSelector:
	mov	x0, x19
	mov	x2, x20
	bl	imp_objc_msgSend
	cbz	w0, L16fa18
	adrp	x8, #2830336
	ldr	x1, [x8, #2928]  // sel class
	mov	x0, x19
	bl	imp_objc_msgSend
	mov	x1, x20
	bl	imp_class_getInstanceMethod
	str	xzr, [sp, #8]
	fmov	d8, #-1.00000000
	cbz	x0, L16fa1c
	add	x1, sp, #8
	mov	w2, #8
	bl	imp_method_getReturnType
	ldrb	w8, [sp, #8]
	cmp	w8, #102
	b.eq	L16fa3c
	cmp	w8, #100
	b.ne	L16fa1c
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	mov	v8.16b, v0.16b
	b	L16fa1c
L16fa18:
	fmov	d8, #-1.00000000
L16fa1c:
	mov	x0, x19
	bl	imp_objc_release
	mov	v0.16b, v8.16b
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	d9, d8, [sp, #16]
	add	sp, sp, #64
	ret
L16fa3c:
	mov	x0, x19
	mov	x1, x20
	bl	imp_objc_msgSend
	fcvt	d8, s0
	b	L16fa1c

// @function 16fa50   
sub_16fa50:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	cbz	x0, L16fa80
	ldr	x8, [x19, #32]
	cbz	x8, L16fa80
	ldr	x8, [x19, #8]
	adr	x9, #164
	nop
	cmp	x8, x9
	b.eq	L16fb04
L16fa80:
	mov	w0, #1
	mov	w1, #104
	bl	imp_calloc
	cbz	x0, L16fb04
	adr	x8, #608
	nop
	adr	x9, #124
	nop
	adr	x10, #696
	nop
	adr	x11, #740
	nop
	stp	x8, x9, [x0]
	stp	x10, x11, [x0, #16]
	str	x0, [x0, #32]
	mov	w8, #22868
	movk	w8, #21323, lsl #16
	str	w8, [x0, #40]
	cbz	x19, L16fae8
	add	x8, x0, #56
	ldp	q0, q1, [x19]
	ldr	x9, [x19, #32]
	str	x9, [x0, #88]
	stur	q1, [x0, #72]
	stur	q0, [x0, #56]
	str	x8, [x0, #48]
L16fae8:
	add	x8, x0, #96
	mov	w9, #44100
	stlr	w9, [x8]
	add	x8, x0, #100
	mov	w9, #2
	stlr	w9, [x8]
	b	L16fb08
L16fb04:
	mov	x0, x19
L16fb08:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 16fb14   
sub_16fb14:
	stp	x28, x27, [sp, #-96]!
	stp	x26, x25, [sp, #16]
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	cbz	x0, L16fcd4
	mov	x21, x0
	ldr	w8, [x0, #40]
	mov	w9, #22868
	movk	w9, #21323, lsl #16
	cmp	w8, w9
	b.ne	L16fcd4
	mov	x19, x2
	mov	x20, x1
	ldr	x9, [x21, #48]
	cbz	x9, L16fb74
	ldr	x8, [x9, #8]
	cbz	x8, L16fb74
	ldr	x0, [x9, #32]
	mov	x1, x20
	mov	x2, x19
	blr	x8
L16fb74:
	ldr	w25, [x21, #96]
	ldr	w24, [x21, #100]
	cbz	x20, L16fcd4
	sub	w8, w19, #1
	lsr	w8, w8, #15
	cbnz	w8, L16fcd4
	cbz	w25, L16fcd4
	adrp	x8, #2899968
	ldrb	w8, [x8, #2144]
	tbz	w8, #0, L16fcd4
	mov	w8, #-8000
	add	w8, w25, w8
	mov	w9, #52928
	movk	w9, #2, lsl #16
	cmp	w8, w9
	b.hi	L16fcd4
	ldr	x8, [x20]
	cbz	x8, L16fcd4
	bl	imp_mach_absolute_time
	mov	x22, x0
	adrp	x8, #5005312
	ldr	x27, [x8, #2464]
	adrp	x26, #5005312
	cmp	x27, x21
	b.eq	L16fc50
	adrp	x8, #5005312
	ldr	w8, [x8, #2476]
	cbnz	w8, L16fbf8
	adrp	x23, #5005312
	add	x23, x23, #2472
	mov	x0, x23
	bl	imp_mach_timebase_info
	ldr	w8, [x23, #4]
L16fbf8:
	ldr	x9, [x26, #2480]
	cbz	x27, L16fc34
	sub	x9, x22, x9
	adrp	x10, #5005312
	ldr	w10, [x10, #2472]
	mul	x9, x9, x10
	mov	w8, w8
	udiv	x8, x9, x8
	mov	w9, #25855
	movk	w9, #7629, lsl #16
	cmp	x8, x9
	b.hi	L16fc34
	adrp	x8, #5005312
	ldrb	w8, [x8, #2488]
	tbnz	w8, #0, L16fcd4
L16fc34:
	adrp	x8, #5005312
	add	x8, x8, #2464
	stlr	x21, [x8]
	adrp	x8, #5005312
	add	x8, x8, #2488
	mov	w9, #1
	stlrb	w9, [x8]
L16fc50:
	str	x22, [x26, #2480]
	adrp	x8, #2899968
	str	w25, [x8, #2160]
	ldr	x8, [x20]
	cmp	w24, #2
	b.lt	L16fc70
	ldr	x9, [x20, #8]
	b	L16fc74
L16fc70:
	mov	x9, #0
L16fc74:
	adrp	x10, #2899968
	ldr	x10, [x10, #2152]
	mov	w11, w19
	adrp	x12, #2899968
	add	x12, x12, #2164
	fmov	s0, #0.50000000
	mov	x13, x9
	mov	x14, x10
L16fc94:
	ldr	s1, [x8]
	cbz	x9, L16fca8
	ldr	s2, [x13]
	fadd	s1, s1, s2
	fmul	s1, s1, s0
L16fca8:
	and	x15, x14, #0x7ffff
	str	s1, [x12, x15, lsl #2]
	add	x14, x14, #1
	add	x13, x13, #4
	add	x8, x8, #4
	subs	x11, x11, #1
	b.ne	L16fc94
	add	x8, x10, w19, sxtw
	adrp	x9, #2899968
	add	x9, x9, #2152
	stlr	x8, [x9]
L16fcd4:
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	ldp	x26, x25, [sp, #16]
	ldp	x28, x27, [sp], #96
	ret

// @function 16fcf0   
sub_16fcf0:
	cbz	x0, L16fd54
	ldr	w8, [x0, #40]
	mov	w9, #22868
	movk	w9, #21323, lsl #16
	cmp	w8, w9
	b.ne	L16fd54
	mov	w8, #-8000
	add	w8, w1, w8
	mov	w9, #52928
	movk	w9, #2, lsl #16
	cmp	w8, w9
	b.hi	L16fd28
	add	x8, x0, #96
	stlr	w1, [x8]
L16fd28:
	sub	w8, w2, #1
	cmp	w8, #7
	b.hi	L16fd3c
	add	x8, x0, #100
	stlr	w2, [x8]
L16fd3c:
	ldr	x8, [x0, #48]
	cbz	x8, L16fd54
	ldr	x4, [x8]
	cbz	x4, L16fd54
	ldr	x0, [x8, #32]
	br	x4
L16fd54:
	ret

// @function 16fd58   
sub_16fd58:
	cbz	x0, L16fd88
	ldr	w8, [x0, #40]
	mov	w9, #22868
	movk	w9, #21323, lsl #16
	cmp	w8, w9
	b.ne	L16fd88
	ldr	x8, [x0, #48]
	cbz	x8, L16fd88
	ldr	x1, [x8, #16]
	cbz	x1, L16fd88
	ldr	x0, [x8, #32]
	br	x1
L16fd88:
	ret

// @function 16fd8c   
sub_16fd8c:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	cbz	x0, L16fddc
	mov	x19, x0
	ldr	w8, [x0, #40]
	mov	w9, #22868
	movk	w9, #21323, lsl #16
	cmp	w8, w9
	b.ne	L16fddc
	ldr	x8, [x19, #48]
	cbz	x8, L16fdcc
	ldr	x9, [x8, #24]
	cbz	x9, L16fdcc
	ldr	x0, [x8, #32]
	blr	x9
L16fdcc:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	imp_free
L16fddc:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

// @function 16fde8   
sub_16fde8:
	adrp	x8, #2899968
	ldrb	w8, [x8, #2144]
	and	w0, w8, #0x1
	ret

// @function 16fdf8   
sub_16fdf8:
	adrp	x8, #2899968
	add	x8, x8, #2152
	ldar	x10, [x8]
	adrp	x8, #2899968
	ldr	w11, [x8, #2160]
	cbz	x3, L16fe14
	str	w11, [x3]
L16fe14:
	mov	x8, #0
	cbz	x0, L16fe88
	cbz	x1, L16fe88
	cbz	x2, L16fe88
	cbz	w11, L16fe88
	ldr	x9, [x0]
	subs	x8, x10, x9
	b.lo	L16fe3c
	cmp	x8, #64, lsl #12
	b.ls	L16fe4c
L16fe3c:
	subs	x8, x10, x11, lsr #1
	csel	x9, xzr, x8, lo
	str	x9, [x0]
	sub	x8, x10, x9
L16fe4c:
	cmp	x8, x2
	csel	x8, x2, x8, hi
	cbz	x8, L16fe80
	adrp	x10, #2899968
	add	x10, x10, #2164
	mov	x11, x9
	mov	x12, x8
L16fe68:
	and	x13, x11, #0x7ffff
	ldr	w13, [x10, x13, lsl #2]
	str	w13, [x1], #4
	add	x11, x11, #1
	subs	x12, x12, #1
	b.ne	L16fe68
L16fe80:
	add	x9, x8, x9
	str	x9, [x0]
L16fe88:
	mov	x0, x8
	ret

// @function 16fe90   
sub_16fe90:
	adrp	x8, #4997120
	add	x8, x8, #2164
	stlrb	w0, [x8]
	adrp	x8, #4997120
	ldrb	w8, [x8, #2165]
	adrp	x9, #4997120
	ldrb	w9, [x9, #2166]
	orr	w8, w9, w8
	cmp	w8, #0
	cset	w8, ne
	orr	w8, w8, w0
	adrp	x9, #2899968
	add	x9, x9, #2144
	stlrb	w8, [x9]
	ret

// @function 16fecc   
sub_16fecc:
	sub	sp, sp, #112
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	stp	x29, x30, [sp, #96]
	add	x29, sp, #96
	mov	x21, x2
	mov	x19, x0
	mov	x0, x1
	bl	imp_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x21, x0
	adrp	x8, #5005312
	ldr	x8, [x8, #2496]
	cmn	x8, #1
	b.ne	L16ffa4
L16ff10:
	adrp	x8, #4997120
	ldr	x22, [x8, #2168]
	adrp	x8, #2478080
	ldr	x8, [x8, #768]
	str	x8, [sp, #8]
	nop
	ldr	d0, #984856
	adr	x8, #144
	nop
	adrp	x9, #2560000
	add	x9, x9, #608
	str	d0, [sp, #16]
	stp	x8, x9, [sp, #24]
	stp	x21, x20, [sp, #40]
	strb	w19, [sp, #56]
	mov	x0, x20
	bl	imp_objc_retain
	mov	x19, x0
	mov	x0, x21
	bl	imp_objc_retain
	mov	x20, x0
	add	x1, sp, #8
	mov	x0, x22
	bl	imp_dispatch_async
	ldr	x0, [sp, #48]
	bl	imp_objc_release
	ldr	x0, [sp, #40]
	bl	imp_objc_release
	mov	x0, x19
	bl	imp_objc_release
	mov	x0, x20
	bl	imp_objc_release
	ldp	x29, x30, [sp, #96]
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	add	sp, sp, #112
	ret
L16ffa4:
	adrp	x0, #5005312
	add	x0, x0, #2496
	adrp	x1, #2560000
	add	x1, x1, #720
	bl	imp_dispatch_once
	b	L16ff10

// @function 16ffbc   
sub_16ffbc:
	stp	d9, d8, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	mov	x19, x0
	ldr	x0, [x0, #32]
	adrp	x8, #2830336
	ldr	x20, [x8, #3992]  // sel copy
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x9, #4997120
	ldr	x8, [x9, #2176]
	str	x0, [x9, #2176]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x0, [x19, #40]
	mov	x1, x20
	bl	imp_objc_msgSend
	adrp	x9, #4993024
	ldr	x8, [x9, #2184]
	str	x0, [x9, #2184]
	mov	x0, x8
	bl	imp_objc_release
	ldrb	w8, [x19, #48]
	adrp	x9, #4993024
	strb	w8, [x9, #2165]
	nop
	ldrb	w9, [x9, #2166]
	orr	w8, w9, w8
	tst	w8, #0xff
	b.eq	L170040
	mov	w8, #1
	b	L170050
L170040:
	adrp	x8, #4993024
	add	x8, x8, #2164
	ldarb	w8, [x8]
	and	w8, w8, #0x1
L170050:
	adrp	x9, #2895872
	add	x9, x9, #2144
	stlrb	w8, [x9]
	ldrb	w8, [x19, #48]
	adrp	x20, #4993024
	ldr	x0, [x20, #2192]
	cbz	w8, L1700ec
	cbnz	x0, L1700ec
	adrp	x8, #4993024
	ldr	x3, [x8, #2168]
	adrp	x0, #2473984
	ldr	x0, [x0, #816]
	mov	x1, #0
	mov	x2, #0
	bl	imp_dispatch_source_create
	ldr	x8, [x20, #2192]
	str	x0, [x20, #2192]
	mov	x0, x8
	bl	imp_objc_release
	ldr	x19, [x20, #2192]
	mov	x0, #0
	mov	x1, #0
	bl	imp_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #57600
	movk	w2, #1525, lsl #16
	mov	w3, #11520
	movk	w3, #305, lsl #16
	bl	imp_dispatch_source_set_timer
	ldr	x0, [x20, #2192]
	adrp	x1, #2555904
	add	x1, x1, #576
	bl	imp_dispatch_source_set_event_handler
	ldr	x0, [x20, #2192]
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	b	imp_dispatch_resume
L1700ec:
	cbnz	w8, L170148
	cbz	x0, L170148
	bl	imp_dispatch_source_cancel
	ldr	x0, [x20, #2192]
	str	xzr, [x20, #2192]
	bl	imp_objc_release
	adrp	x8, #5001216
	ldr	w8, [x8, #2408]
	cmp	w8, #0
	mov	w9, #44100
	csel	w8, w9, w8, eq
	ucvtf	d8, w8
	adrp	x19, #4993024
	add	x19, x19, #2200
	ldr	x0, [x19, #8376]
	bl	imp_free
	add	x0, x19, #8
	mov	w1, #8392
	bl	imp_bzero
	adrp	x8, #1363968
	ldr	d0, [x8, #1392]
	fdiv	d0, d8, d0
	str	d0, [x19]
L170148:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	d9, d8, [sp], #48
	ret
